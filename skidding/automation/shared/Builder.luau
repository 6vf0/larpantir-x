local attributes
do
	local names = {
		Strength = "Strength",
		Fortitude = "Fortitude",
		Agility = "Agility",
		Intelligence = "Intelligence",
		Willpower = "Willpower",
		Charisma = "Charisma",
		["Heavy Wep."] = "WeaponHeavy",
		["Medium Wep."] = "WeaponMedium",
		["Light Wep."] = "WeaponLight",
		Flamecharm = "ElementFire",
		Frostdraw = "ElementIce",
		Thundercall = "ElementLightning",
		Galebreathe = "ElementWind",
		Shadowcast = "ElementShadow",
		Ironsing = "ElementMetal",
		Bloodrend = "ElementBlood",
	}

	local function normalizeName(name)
		if not name or name == "" then
			return ""
		end
		local normalized = name:lower():gsub("%s*%[.-%]%s*", " "):gsub("^%d+", ""):gsub("z%w+divider", "")
		return (normalized:gsub("[^%a%d]", ""))
	end

	local function attributeName(name)
		if not name then
			return nil
		end
		if names[name] then
			return names[name]
		end
		local normalized = normalizeName(name)
		for label, attribute in pairs(names) do
			if normalizeName(label) == normalized or normalizeName(attribute) == normalized then
				return attribute
			end
		end
		return nil
	end

	local function attributeValue(data, attribute)
		return tonumber(data["Stat" .. attribute]) or 0
	end

	attributes = {
		normalizeName = normalizeName,
		attributeName = attributeName,
		attributeValue = attributeValue,
	}
end

local function targets(dependencies)
	local builder = dependencies.builder
	local getData = dependencies.getData
	local attributeName = dependencies.attributeName
	local attributeValue = dependencies.attributeValue

	local function attributeTargets(self, data)
		local config = self.build_config
		if not config then
			return nil
		end
		local preShrine = config.preShrine or {}
		if not data or not builder.shrined then
			return preShrine
		end
		local attributes = config.attributes
		if not attributes or not next(attributes) then
			return preShrine
		end
		return attributes
	end

	local function missingFor(self, name)
		if not self.build_config then
			return 0
		end
		local data = getData()
		if not data then
			return 0
		end
		local targets = self:_attribute_targets(data)
		if not targets then
			return 0
		end
		local target = tonumber(targets[name]) or 0
		if target <= 0 then
			return 0
		end
		local attribute = attributeName(name)
		if not attribute then
			return 0
		end
		return math.max(0, target - attributeValue(data, attribute))
	end

	local function shrineReady(self)
		if not self.build_config then
			return false, 0
		end
		local data = getData()
		if not data then
			return false, 0
		end
		local remaining = 0
		local total = 0
		for name, value in pairs(self.build_config.preShrine or {}) do
			local target = tonumber(value) or 0
			if target > 0 then
				local attribute = attributeName(name)
				if attribute then
					total += target
					remaining += math.max(0, target - attributeValue(data, attribute))
				end
			end
		end
		if total == 0 then
			return false, 0
		end
		return remaining == 0, remaining
	end

	local function finished(self)
		if not self.build_config or not self.shrined then
			return false, 0
		end
		local data = getData()
		if not data then
			return false, 0
		end
		local total = 0
		local remaining = 0
		for name, value in pairs(self.build_config.attributes or {}) do
			local target = tonumber(value) or 0
			if target > 0 then
				local attribute = attributeName(name)
				if attribute then
					total += target
					remaining += math.max(0, target - attributeValue(data, attribute))
				end
			end
		end
		if total == 0 then
			return false, 0
		end
		return remaining == 0, remaining
	end

	return {
		_attribute_targets = attributeTargets,
		missing_for = missingFor,
		shrine_ready = shrineReady,
		finished = finished,
	}
end

local function lifecycle(dependencies)
	local hub = dependencies.hub
	local scheduler = dependencies.scheduler
	local logger = dependencies.logger
	local shrinePrompt = dependencies.shrinePrompt

	local function build(self)
		if self.running then
			return true
		end
		if not self:ensure_config() then
			return false
		end
		self.running = true
		local maid = hub.maid
		maid.auto_builder = scheduler.spawn(function()
			while self.running and scheduler.wait(0.1) do
				xpcall(function()
					self:talent_handler()
				end, logger.warn)
			end
		end)
		return true
	end

	local function putPoints(self)
		if self.points_running then
			return true
		end
		if not self:ensure_config() then
			return false
		end
		self.points_running = true
		self.logged_targets = false
		local maid = hub.maid
		maid.auto_builder_attributes = scheduler.spawn(function()
			while self.points_running and scheduler.wait(2) do
				xpcall(function()
					self:shrine_check()
					self:spend_points()
				end, logger.warn)
			end
		end)
		return true
	end

	local function killswitch(self)
		self.running = false
		hub.maid:clean_task("auto_builder")
	end

	local function pointsKillswitch(self)
		self.points_running = false
		hub.maid:clean_task("auto_builder_attributes")
		if shrinePrompt.current then
			shrinePrompt.current:Destroy()
			shrinePrompt.current = nil
		end
	end

	return {
		build = build,
		put_points = putPoints,
		killswitch = killswitch,
		points_killswitch = pointsKillswitch,
	}
end

local buildData
do
	local function flattenAttributes(attributes)
		if not attributes then
			return {}
		end
		local flattened = {}
		for _, group in ipairs({ "weapon", "attunement", "base" }) do
			for name, value in pairs(attributes[group] or {}) do
				flattened[name] = value
			end
		end
		return flattened
	end

	local function normalizeBuild(build)
		if not build then
			return nil
		end
		return {
			talents = build.talents or {},
			mantras = build.mantras or {},
			attributes = flattenAttributes(build.attributes),
			preShrine = flattenAttributes(build.preShrine),
			stats = build.stats or {},
		}
	end

	local function meetsRequirements(talent, attributes)
		if not talent or not attributes then
			return false
		end
		if talent.requirements and talent.requirements.stats then
			for name, required in pairs(talent.requirements.stats) do
				if (attributes[name] or 0) < required then
					return false
				end
			end
			return true
		end
		if talent.reqs then
			for _, group in ipairs({ "base", "weapon", "attunement" }) do
				for name, required in pairs(talent.reqs[group] or {}) do
					if required > 0 and (attributes[name] or 0) < required then
						return false
					end
				end
			end
			return true
		end
		return false
	end

	buildData = {
		flattenAttributes = flattenAttributes,
		normalizeBuild = normalizeBuild,
		meetsRequirements = meetsRequirements,
	}
end

local function buildRequests(dependencies)
	local request = dependencies.request
	local services = dependencies.services

	local function get(url)
		local response = request({
			Url = url,
			Method = "GET",
			Headers = {
				["Content-Type"] = "application/json",
				Accept = "application/json",
				Origin = "https://deepwoken.co",
				Referer = "https://deepwoken.co/builder",
				["Sec-Fetch-Site"] = "same-origin",
				["Sec-Fetch-Mode"] = "cors",
				["Sec-Fetch-Dest"] = "empty",
			},
		})
		if not response or response.StatusCode ~= 200 or not response.Body then
			return nil
		end
		local http = services.HttpService
		local decode = http.JSONDecode
		return decode(http, response.Body)
	end

	local function fetchBuild(id)
		if not id then
			return nil
		end
		return get("https://new.deepwoken.co/api/proxy/builds/" .. id)
	end

	local function fetchDefinitions()
		return get("https://new.deepwoken.co/api/proxy/get?type=all")
	end

	return {
		fetchBuild = fetchBuild,
		fetchDefinitions = fetchDefinitions,
	}
end

local configuration
do
	local BuildData = buildData
	local BuildRequests = buildRequests
	configuration = function(dependencies)
		local builder = dependencies.builder
		local options = dependencies.options
		local persistent = dependencies.persistentData
		local scheduler = dependencies.scheduler
		local logger = dependencies.logger
		local print = dependencies.print
		local requests = BuildRequests(dependencies)

		local function getBuildUrl()
			if builder.url_override and builder.url_override ~= "" then
				return builder.url_override
			end
			local url = options.auto_builder_url and options.auto_builder_url.Value
			if url and url ~= "" then
				return url
			end
			return persistent:get("auto_builder_url", "")
		end

		local function extractBuildId(url)
			if not url then
				return nil
			end
			return url:match("id=([%w%d]+)")
		end

		local function importBuild()
			local url = getBuildUrl()
			local id = extractBuildId(url)
			if not id then
				return
			end
			local build = requests.fetchBuild(id)
			if not build then
				return
			end
			builder.build_config = BuildData.normalizeBuild(build)
			builder.build_config.preShrine_talents = {}
			builder.build_config.postShrine_talents = {}
			builder.loaded_url = url
			local definitions = requests.fetchDefinitions()
			if not definitions or not builder.build_config then
				return
			end
			local talents = {}
			for _, talent in ipairs(definitions.talents or {}) do
				if talent and talent.name then
					talents[talent.name:lower()] = talent
				end
			end
			for _, name in ipairs(builder.build_config.talents or {}) do
				local talent = talents[name:lower()]
				if not talent then
					continue
				end
				local requiresPreShrine = BuildData.meetsRequirements(talent, builder.build_config.preShrine)
					and not BuildData.meetsRequirements(talent, builder.build_config.attributes)
				local selected = requiresPreShrine and builder.build_config.preShrine_talents
					or builder.build_config.postShrine_talents
				local cleaned = name:gsub(" [HVY]", ""):gsub(" [LHT]", ""):gsub(" [MED]", "")
				table.insert(selected, cleaned)
			end
		end

		local function ensureConfig(self)
			if not self.build_config or self.loaded_url ~= getBuildUrl() then
				for _ = 1, 3 do
					importBuild()
					if self.build_config then
						break
					end
					scheduler.wait(1.5)
				end
				if self.build_config then
					local id = extractBuildId(self.loaded_url) or "?"
					print("[auto builder] loaded build " .. tostring(self.loaded_url))
					logger:notify("Auto Builder: using build " .. id)
				end
			end
			return not not self.build_config
		end

		return {
			getBuildUrl = getBuildUrl,
			extractBuildId = extractBuildId,
			importBuild = importBuild,
			ensure_config = ensureConfig,
		}
	end
end

local function playerData(dependencies)
	local replication = dependencies.dataReplication
	local services = dependencies.services
	local scheduler = dependencies.scheduler

	local function isPlayerData(value)
		return typeof(value) == "table" and typeof(value.StatStrength) == "number"
	end

	local function getData()
		for attempt = 1, 2 do
			local ok, data = pcall(function()
				return replication.GetData()
			end)
			if ok and isPlayerData(data) then
				return data
			end
			local requests = services.ReplicatedStorage:FindFirstChild("Requests")
			local get = requests and requests:FindFirstChild("Get")
			if get then
				ok, data = pcall(function()
					return get:InvokeServer()
				end)
				if ok and isPlayerData(data) then
					return data
				end
			end
			if attempt < 2 then
				scheduler.wait(0.2)
			end
		end
		return nil
	end

	local function availablePoints(data)
		return (tonumber(data.AvailableAttributePoints) or 0)
			+ (tonumber(data.FullAttributePoints) or 0)
			+ (tonumber(data.FreeAttributePoints) or 0)
	end

	local function getChoice()
		local data = getData()
		if not data then
			return nil
		end
		local special = data.SpecialChoice
		if special and special.Type and special.Selection and #special.Selection > 0 then
			return special.Selection, special.Type, true
		end
		local talent = data.TalentChoice
		if talent and talent.Type and talent.Selection and #talent.Selection > 0 then
			return talent.Selection, talent.Type, false
		end
		return nil
	end

	return {
		isPlayerData = isPlayerData,
		getData = getData,
		availablePoints = availablePoints,
		getChoice = getChoice,
	}
end

local function shrine(dependencies)
	local persistent = dependencies.persistentData
	local shrinePrompt = dependencies.shrinePrompt
	local library = dependencies.library
	local toggles = dependencies.toggles
	local services = dependencies.services
	local Instance = dependencies.Instance
	local UDim2 = dependencies.UDim2
	local Vector2 = dependencies.Vector2
	local Color3 = dependencies.Color3

	local function shrineCheck(self)
		if self.shrined or persistent:get("auto_progress", false) then
			return
		end
		if not self:shrine_ready() then
			return
		end
		self:manual_shrine()
	end

	local function manualShrine(self)
		if shrinePrompt.current then
			return
		end
		pcall(function()
			library:Notify("Please click this button when you have shrined and finished up.", 9000000000)
		end)
		shrinePrompt.current = Instance.new("TextButton", services.CoreGui.RobloxGui)
		shrinePrompt.current.Size = UDim2.fromOffset(200, 50)
		shrinePrompt.current.Position = UDim2.fromScale(0.1, 0.5)
		shrinePrompt.current.AnchorPoint = Vector2.new(0.5, 0.5)
		shrinePrompt.current.BackgroundTransparency = 0.5
		shrinePrompt.current.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		shrinePrompt.current.TextColor3 = Color3.fromRGB(255, 255, 255)
		shrinePrompt.current.Text = "I have shrined."
		shrinePrompt.current.Activated:Connect(function()
			self.shrined = true
			self.logged_targets = false
			pcall(function()
				toggles.auto_builder_shrined:SetValue(true)
			end)
			shrinePrompt.current:Destroy()
			shrinePrompt.current = nil
		end)
	end

	return {
		shrine_check = shrineCheck,
		manual_shrine = manualShrine,
	}
end

local function investAttribute(dependencies)
	local services = dependencies.services
	local increaseAttribute

	return function(attribute)
		if not increaseAttribute then
			local requests = services.ReplicatedStorage:FindFirstChild("Requests")
			increaseAttribute = requests and requests:FindFirstChild("IncreaseAttribute")
		end
		if not increaseAttribute then
			return false
		end
		local ok = pcall(function()
			increaseAttribute:InvokeServer(attribute)
		end)
		return ok
	end
end

local function spendPoints(dependencies)
	local getData = dependencies.getData
	local availablePoints = dependencies.availablePoints
	local attributeName = dependencies.attributeName
	local attributeValue = dependencies.attributeValue
	local investAttribute = dependencies.investAttribute
	local scheduler = dependencies.scheduler
	local print = dependencies.print

	return function(self)
		if not self.build_config then
			return
		end
		local data = getData()
		if not data then
			return
		end
		local targets = self:_attribute_targets(data)
		if not targets or not next(targets) then
			return
		end
		local points = availablePoints(data)
		local attributes = {}
		for label, value in pairs(targets) do
			local request = attributeName(label)
			if not request then
				continue
			end
			local target = tonumber(value) or 0
			table.insert(attributes, {
				label = label,
				request = request,
				target = target,
				misses = 0,
				budget = math.max(0, target - attributeValue(data, request)),
			})
		end
		table.sort(attributes, function(left, right)
			return left.request < right.request
		end)
		if not self.logged_targets then
			self.logged_targets = true
			local lines = {}
			for _, attribute in ipairs(attributes) do
				table.insert(
					lines,
					string.format(
						"    %s -> %s  now %i, target %i, budget %i",
						attribute.label,
						attribute.request,
						attributeValue(data, attribute.request),
						attribute.target,
						attribute.budget
					)
				)
			end
			print(
				string.format(
					"[auto builder] %s spread from %s | %i points to spend\n%s",
					if self.shrined then "POST shrine" else "PRE shrine",
					tostring(self.loaded_url),
					points,
					table.concat(lines, "\n")
				)
			)
		end
		if points <= 0 then
			return
		end
		local progressed = true
		while progressed do
			progressed = false
			for _, attribute in ipairs(attributes) do
				if not self.points_running or availablePoints(data) <= 0 then
					return
				end
				if attribute.misses >= 2 or not (attribute.budget > 0) then
					continue
				end
				if not (attributeValue(data, attribute.request) < attribute.target) then
					continue
				end
				local before = attributeValue(data, attribute.request)
				if not investAttribute(attribute.request) then
					return
				end
				attribute.budget -= 1
				scheduler.wait(0.35)
				data = getData() or data
				if attributeValue(data, attribute.request) > before then
					print(
						string.format(
							"[auto builder] %s %i -> %i (target %i)",
							attribute.request,
							before,
							attributeValue(data, attribute.request),
							attribute.target
						)
					)
					attribute.misses = 0
					progressed = true
				else
					attribute.misses += 1
				end
			end
		end
	end
end

local function talentCards(dependencies)
	local services = dependencies.services
	local builder = dependencies.builder
	local describeCard = dependencies.describeCard

	local function chooseTalent(card)
		dependencies.emitSignal(card.MouseButton1Click, card)
		dependencies.notifySound("Talent chosen: " .. card.Name)
	end

	local function chooseFavour(card)
		local favour = dependencies.game.ReplicatedStorage.Requests.Cards.FavourCard
		local invoke = favour.InvokeServer
		if invoke(favour, card.Name) then
			dependencies.notifySound("Favour card chosen: " .. card.Name)
		end
	end

	local function pickCard(card, special)
		local requests = services.ReplicatedStorage:FindFirstChild("Requests")
		local choice = requests and requests:FindFirstChild("TalentChoice")
		if not choice then
			return false
		end
		local ok = pcall(function()
			local invoke = choice.InvokeServer
			invoke(choice, card.Name, special == true)
		end)
		if ok then
			dependencies.notifySound("Talent chosen: " .. tostring(describeCard(card)))
		end
		return ok
	end

	local function talentDecision(card)
		local title = card:FindFirstChild("Title")
		local name = title and title.Text ~= "" and title.Text or card.Name
		if not builder._wants(name) then
			return false
		end
		builder._choose_talent(card)
		return true
	end

	return {
		_choose_talent = chooseTalent,
		_choose_favour = chooseFavour,
		_pick_card = pickCard,
		_talent_decision = talentDecision,
	}
end

local function traitRank(name)
	local traits = {
		vitality = true,
		songchant = true,
		erudition = true,
		proficiency = true,
	}
	local ranks = {
		{ "vi", 6 },
		{ "v", 5 },
		{ "iv", 4 },
		{ "iii", 3 },
		{ "ii", 2 },
		{ "i", 1 },
	}
	local lower = name:lower()
	for trait in pairs(traits) do
		local position = lower:find(trait, 1, true)
		if position then
			local suffix = lower:sub(position + #trait)
			for _, rank in ipairs(ranks) do
				if suffix:sub(1, #rank[1]) == rank[1] then
					return trait, rank[2]
				end
			end
		end
	end
	return nil, nil
end

local function talentPreferences(dependencies)
	local builder = dependencies.builder
	local normalizeName = dependencies.normalizeName
	local traitRank = dependencies.traitRank

	return function(identifier, displayName)
		if not identifier or not builder.build_config then
			return false
		end
		local name = normalizeName(displayName or identifier)
		if name:find("vitality") or name:find("songchant") or name:find("erudition") or name:find("proficiency") then
			local numerals = { "i", "ii", "iii", "iv", "v", "vi" }
			local trait, rank = traitRank(name)
			local traits = builder.build_config.stats and builder.build_config.stats.traits
			if trait and rank and traits then
				local key = trait:gsub("^%l", string.upper)
				if traits[key] then
					local target = tonumber(traits[key])
					local level = tonumber(rank)
					if target > 0 and numerals[target]:match(numerals[level]) or tonumber(traits[key]) > level then
						return true
					end
				end
			end
		end
		if name ~= "" then
			for _, mantra in ipairs(builder.build_config.mantras) do
				if normalizeName(mantra) == name then
					return true
				end
			end
		end
		for _, talent in ipairs(builder.build_config.preShrine_talents) do
			if identifier:lower() == talent:lower() then
				return true
			end
		end
		for _, talent in ipairs(builder.build_config.postShrine_talents) do
			if identifier:lower() == talent:lower() then
				return true
			end
		end
		return false
	end
end

local mantraNames = {
	["Adrenaline:Agility"] = "Adrenaline Surge",
	["AngelSlash:Starkindred"] = "Celestial Assault",
	["Antiair:Contractor"] = "Equalizer",
	["Arc:Ice"] = "Glacial Arc",
	["Astral:WeaponLight"] = "Ceaseless Slashes",
	["Astral:Wind"] = "Astral Wind",
	["Attract:Shadow"] = "Shadow Vortex",
	["Barrage:Dawnwalker"] = "Blinding Dawn",
	["Barrage:Intelligence"] = "Ether Barrage",
	["Barrage:Metal"] = "Metal Gatling",
	["Barrage:Strength"] = "Rapid Punches",
	["Beam:Arcwarder"] = "Arc Beam",
	["Beam:Blindseer"] = "Sightless Beam",
	["Beam:Blood"] = "Scarlet Cannon",
	["Beam:Fire"] = "Flare Volley",
	["Beam:Ice"] = "Ice Beam",
	["Beam:Lightning"] = "Lightning Beam",
	["Beam:Soul"] = "Soul Beam",
	["Blade:Authority"] = "Hidden Blade",
	["Blade:Blood"] = "Bloodedge",
	["Blade:Fadetrimmer"] = "Precision Cuts",
	["Blade:Fire"] = "Fire Blade",
	["Blade:Ice"] = "Ice Blade",
	["Blade:Lightning"] = "Lightning Blade",
	["Blade:Metal"] = "Metal Armament",
	["Blade:Saintsworn"] = "Blade of Saints",
	["Blade:Shadow"] = "Dark Blade",
	["Blade:Wind"] = "Wind Blade",
	["Blast:Wind"] = "Air Force",
	["Blind:Fire"] = "Flame Blind",
	["Brace:Fortitude"] = "Brace",
	["Bringer:Shadow"] = "Shade Bringer",
	["Bringer:WeaponHeavy"] = "Onslaught",
	["Carve:Ice"] = "Ice Carve",
	["Carve:Lightning"] = "Electro Carve",
	["Carve:Wind"] = "Wind Carve",
	["Cauldron:Intelligence"] = "Summon Cauldron",
	["Choke:Blood"] = "Soulflare Siphon",
	["Choke:Charisma"] = "Dread Whisper",
	["Choke:Fire"] = "Flame Grab",
	["Choke:Ice"] = "Frost Grab",
	["Choke:Lightning"] = "Jolt Grab",
	["Choke:Metal"] = "Iron Hug",
	["Choke:Saltchemist"] = "Lethal Injection",
	["Choke:Shadow"] = "Clutching Shadow",
	["Choke:Strength"] = "Throw",
	["Cloak:Lightning"] = "Lightning Cloak",
	["Clones:Lightning"] = "Lightning Clones",
	["Clutch:Blood"] = "Vein Tendrils",
	["Clutch:Fire"] = "Flame of Denial",
	["Conjure:Blood"] = "Crucifixion",
	["Counter:Illusion"] = "Illusory Counter",
	["Dagger:Blood"] = "Crimson Rain",
	["Dagger:Ice"] = "Ice Daggers",
	["Dagger:Lightning"] = "Fleeting Sparks",
	["Dagger:Shadow"] = "Shadow Seekers",
	["Dash:Agility"] = "Dash",
	["Dash:Metal"] = "Metal Fakeout",
	["Dash:Soulbreaker"] = "Rhythm Advance",
	["Dash:WeaponLight"] = "Rapid Slashes",
	["Dash:WeaponMedium"] = "Slice 'n' Dice",
	["Dawn:Dawnwalker"] = "Radiant Dawn",
	["Devour:Shadow"] = "Shade Devour",
	["Dice:Ice"] = "Warden's Blades",
	["Disguise:Illusion"] = "Disguise",
	["DownAir:Blood"] = "Vicious Descent",
	["DownAir:Ice"] = "Crystal Impale",
	["DownAir:Lightning"] = "Tempest Blitz",
	["Encircle:Shadow"] = "Encircle",
	["Eruption:Blood"] = "Scarlet Cyclone",
	["Eruption:Fire"] = "Fire Eruption",
	["Eruption:Ice"] = "Ice Eruption",
	["Eruption:Lightning"] = "Lightning Strike",
	["Eruption:Metal"] = "Metal Eruption",
	["Eruption:Shadow"] = "Shadow Eruption",
	["Eruption:Wind"] = "Tornado",
	["Exhaustion:Willpower"] = "Exhaustion Strike",
	["Fissure:Ice"] = "Ice Fissure",
	["Forge:Authority"] = "Grand Warden's Axe",
	["Forge:Blood"] = "Blood Orb",
	["Forge:Fire"] = "Fire Forge",
	["Forge:Ice"] = "Ice Forge",
	["Forge:Lightning"] = "Storm Blades",
	["Forge:Wind"] = "Wind Forge",
	["Gaze:Willpower"] = "Gaze",
	["Glare:Willpower"] = "Glare",
	["Graceful:Fire"] = "Graceful Flame",
	["GroupHeal:Blindseer"] = "Mindsoothe",
	["Gun:Fire"] = "Fire Gun",
	["Gun:Metal"] = "Firing Line",
	["Gun:Shadow"] = "Shadow Gun",
	["Gun:Wind"] = "Wind Gun",
	["HeavenlyStrike:Wind"] = "Heavenly Wind",
	["HeavyKick:Dawnwalker"] = "Radiant Kick",
	["HeavyKick:Strength"] = "Skyshatter Kick",
	["HeavyKick:Wind"] = "Tornado Kick",
	["Judgement:Blood"] = "Bloodtide Ritual",
	["Judgement:Contractor"] = "Judgement",
	["Kick:Arcwarder"] = "Arc Wave",
	["Kick:Blightsurger"] = "Warp Kick",
	["Kick:Chainwarden"] = "Restrain",
	["Kick:Fire"] = "Flashfire Sweep",
	["Kick:Jetstriker"] = "Jet Kick",
	["Kick:Lightning"] = "Thunder Kick",
	["Kick:Metal"] = "Metal Kick",
	["Kick:Soulbreaker"] = "Tacet Kick",
	["Kick:Wind"] = "Twister Kicks",
	["Laser:Ice"] = "Ice Lasers",
	["Leap:Blightsurger"] = "Skycrash",
	["Leap:Fire"] = "Flame Leap",
	["Leap:Intelligence"] = "Neural Pathway",
	["Leap:Strength"] = "Strong Leap",
	["Leap:WeaponLight"] = "Karita Leap",
	["Leech:Linkstrider"] = "Parasitic Leech",
	["Mirror:Illusion"] = "Mirror Illusion",
	["Palm:Bladeharper"] = "Palm Strike",
	["Palm:Fire"] = "Fire Palm",
	["Palm:Lightning"] = "Lightning Impact",
	["Palm:Metal"] = "Iron Quills",
	["Palm:Shadow"] = "Shadow Meteor",
	["Palm:WeaponLight"] = "Karita Divebomb",
	["Palm:Wind"] = "Gale Punch",
	["Pierce:Blood"] = "Blood Stakes",
	["Pierce:Ice"] = "Ice Lance",
	["Pierce:Metal"] = "Metal Ball",
	["Pierce:Wind"] = "Gale Lunge",
	["Pillar:Ice"] = "Ice Spikes",
	["Pillar:Metal"] = "Metal Rampart",
	["Pillar:Wind"] = "Pillars of Erisia",
	["Prediction:Intelligence"] = "Prediction",
	["Push:Chainwarden"] = "Impel",
	["Push:Ice"] = "Ice Cubes",
	["Rally:Authority"] = "Glorious Charge",
	["Rally:Fortitude"] = "Rally",
	["RapidArms:Agility"] = "Twinstrikes",
	["RapidArms:Bladeharper"] = "Decimate",
	["RapidArms:Fire"] = "Relentless Flames",
	["RapidArms:Starkindred"] = "Sinister Halo",
	["Reel:Chainwarden"] = "Rupture",
	["Reel:Contractor"] = "Lord's Slice",
	["Reinforce:Arcwarder"] = "Arc Suit",
	["Reinforce:Fortitude"] = "Reinforce",
	["Reinforce:Ice"] = "Iceberg",
	["Reinforce:Metal"] = "Iron Skin",
	["Repulsion:Fire"] = "Flame Repulsion",
	["Restraint:Blood"] = "Bloodcurdle",
	["Restraint:Ice"] = "Ice Chain",
	["Restraint:Shadow"] = "Shadow Chains",
	["Revenge:Agility"] = "Revenge",
	["Revenge:WeaponHeavy"] = "Punishment",
	["Revenge:WeaponMedium"] = "Twincleave",
	["RisingSlash:Fire"] = "Rising Flame",
	["RisingSlash:Ice"] = "Rising Frost",
	["RisingSlash:Lightning"] = "Rising Thunder",
	["RisingSlash:Shadow"] = "Rising Shadow",
	["RisingSlash:Wind"] = "Rising Wind",
	["Roar:Shadow"] = "Shadow Roar",
	["SilenceField:Blindseer"] = "Tranquil Circle",
	["SilenceField:Shadow"] = "Devouring Eye",
	["Sing:Charisma"] = "Sing",
	["Skate:Ice"] = "Ice Skate",
	["SkyArrow:Fire"] = "Flame Sentinel",
	["SkyArrow:Lightning"] = "Bolt Piercer",
	["SkyArrow:Metal"] = "Metal Rain",
	["Slash:Shadow"] = "Umbral Slash",
	["Smash:Ice"] = "Ice Smash",
	["Smash:Metal"] = "Iron Slam",
	["Squad:Fire"] = "Burning Servants",
	["Squad:Ice"] = "Frozen Servants",
	["Squad:Illusion"] = "Illusory Servants",
	["Stream:Lightning"] = "Lightning Stream",
	["Stream:Metal"] = "Chain Pull",
	["Strike:Blightsurger"] = "Sovereign Drive",
	["Strike:Blood"] = "Razor Blitz",
	["Strike:Fadetrimmer"] = "Close Shave",
	["Strike:Fire"] = "Flame Assault",
	["Strike:Fortitude"] = "Shoulder Bash",
	["Strike:Jetstriker"] = "Fake Strike",
	["Strike:Lightning"] = "Lightning Assault",
	["Strike:Metal"] = "Oxidizing Rush",
	["Strike:Shadow"] = "Shadow Assault",
	["Strike:Soulbreaker"] = "Ardour Slicer",
	["Strike:WeaponMedium"] = "Prominence Draw",
	["Strike:Wind"] = "Wind Passage",
	["StrongPunch:Blood"] = "Veinbreaker",
	["StrongPunch:Fire"] = "Ash Slam",
	["StrongPunch:Metal"] = "Rocket Lance",
	["StrongPunch:Shadow"] = "Eclipse Kick",
	["StrongPunch:Strength"] = "Strong Left",
	["StrongPunch:WeaponHeavy"] = "Pressure Blast",
	["StrongPunch:WeaponMedium"] = "Master's Flourish",
	["Sustain:Linkstrider"] = "Symbiotic Sustain",
	["Swap:Lightning"] = "Spark Swap",
	["Taunt:Charisma"] = "Taunt",
	["Toss:Blood"] = "Sanguine Dive",
	["Toss:Bonekeeper"] = "Brachial Spear",
	["Toss:Crocco"] = "Beast Burrow",
	["Toss:Draggo"] = "Dread Breath",
	["Toss:Enforcer"] = "Enforcer Pull",
	["Toss:Fire"] = "Flame Ballista",
	["Toss:Ice"] = "Ice Flock",
	["Toss:Lightning"] = "Grand Javelin",
	["Toss:MechaSharko"] = "Mecha Gatling",
	["Toss:Metal"] = "Needle Barrage",
	["Toss:Sharko"] = "Coral Spear",
	["Toss:Squibbo"] = "Abyssal Ridge",
	["Toss:Strength"] = "Table Flip",
	["Toss:Terrapod"] = "Whirling Blade",
	["Toss:Wind"] = "Champion's Whirlthrow",
	["Trap:Fire"] = "Searing Snare",
	["Trap:Metal"] = "Caltrops",
	["Trap:Wind"] = "Galetrap",
	["Turret:Metal"] = "Metal Turret",
	["UpSmash:Blood"] = "Crimson Surge",
	["UpSmash:Ice"] = "Crystal Knee",
	["UpSmash:Shadow"] = "Shade Step",
	["UpSmash:WeaponMedium"] = "Flashdraw Strike",
	["UpSmash:Wind"] = "Updraft",
	["Wave:Lightning"] = "Emotion Wave",
	["Whip:Fire"] = "Flaming Scourge",
	["Wings:Starkindred"] = "Ascension",
	["Wisp:Blood"] = "Blood Wisp",
	["Wisp:Fire"] = "Flame Wisp",
	["Wisp:Ice"] = "Frost Wisp",
	["Wisp:Lightning"] = "Thunder Wisp",
	["Wisp:Metal"] = "Metal Wisp",
	["Wisp:Shadow"] = "Shade Wisp",
	["Wisp:Wind"] = "Gale Wisp",
	["Zone:Shadow"] = "Permafrost Prison",
}

local function cardDescription(dependencies)
	local function isMystery(card)
		return card.Mystery == true
	end

	local function describeCard(card)
		if isMystery(card) then
			return (dependencies.cardNames and dependencies.cardNames[card.Name])
				or card.MantraName
				or card.RichName
				or card.Name
		end
		return card.MantraName
			or card.RichName
			or (dependencies.cardNames and dependencies.cardNames[card.Name])
			or card.Name
	end

	return {
		isMystery = isMystery,
		describeCard = describeCard,
	}
end

local function mantraTargets(dependencies)
	local builder = dependencies.builder
	local attributeName = dependencies.attributeName
	local attributeValue = dependencies.attributeValue

	local function desiredElements()
		local config = builder.build_config
		if not config then
			return {}
		end
		local elements = {}
		for _, targets in ipairs({ config.preShrine or {}, config.attributes or {} }) do
			for label, value in pairs(targets) do
				if (tonumber(value) or 0) > 0 then
					local attribute = attributeName(label)
					if attribute and attribute:find("^Element") then
						local element = attribute:gsub("^Element", "")
						elements[element] = attribute
					end
				end
			end
		end
		return elements
	end

	local function hasMantra(data, element)
		for _, mantra in pairs(data.Mantras or {}) do
			if typeof(mantra) == "table" and mantra.Element == element then
				return true
			elseif typeof(mantra) == "string" and mantra:match(":(%w+)$") == element then
				return true
			end
		end
		return false
	end

	local function elementPriorities(data)
		if not dependencies.PriorityEnabledBruh then
			return
		end
		local priorities = {}
		if not data then
			return priorities
		end
		local targets = builder:_attribute_targets(data)
		if not targets then
			return priorities
		end
		for label, value in pairs(targets) do
			local attribute = attributeName(label)
			if not attribute or not attribute:find("^Element") then
				continue
			end
			local element = attribute:gsub("^Element", "")
			priorities[element] = math.max(0, (tonumber(value) or 0) - attributeValue(data, attribute))
		end
		return priorities
	end

	return {
		desiredElements = desiredElements,
		hasMantra = hasMantra,
		elementPriorities = elementPriorities,
	}
end

local function selectMantra(dependencies)
	local elementPriorities = dependencies.elementPriorities

	return function(choices, data, accepts)
		local priorities = elementPriorities(data)
		local bestScore = -1
		local selected
		for _, card in ipairs(choices) do
			if not accepts(card) then
				continue
			end
			local score = card.Element and priorities[card.Element] or 0
			if bestScore < score then
				bestScore = score
				selected = card
			end
		end
		return selected
	end
end

local strainMantra
do
	local trainingMantras = {
		Charisma = { ["Taunt:Charisma"] = true },
		Lightning = { ["Beam:Lightning"] = true, ["Blade:Lightning"] = true },
		Metal = { ["Eruption:Metal"] = true, ["Toss:Metal"] = true },
		Blood = { ["Forge:Blood"] = true },
		Shadow = { ["Blade:Shadow"] = true, ["Choke:Shadow"] = true },
		Fire = { ["Squad:Fire"] = true, ["Blade:Fire"] = true },
		Wind = { ["HeavyKick:Wind"] = true, ["Blade:Wind"] = true },
		Ice = { ["Squad:Ice"] = true, ["Beam:Ice"] = true, ["Dice:Ice"] = true },
	}

	strainMantra = function(dependencies)
		local desiredElements = dependencies.desiredElements
		local getData = dependencies.getData
		local hasMantra = dependencies.hasMantra
		local selectMantra = dependencies.selectMantra

		return function(self, choices)
			local desired = desiredElements()
			if not next(desired) then
				return nil
			end
			local data = getData()
			if not data then
				return nil
			end
			local training = data.AttributeTrainingMet or {}
			local function needsElement(element)
				if not element then
					return element
				end
				local attribute = desired[element]
				if not attribute then
					return attribute
				end
				return not training[attribute] and not hasMantra(data, element)
			end
			local function acceptsCard(card)
				if not card.Element then
					return false
				end
				local candidates = trainingMantras[card.Element]
				if not candidates or not candidates[card.Name] then
					return false
				end
				return needsElement(card.Element) == true
			end
			return selectMantra(choices, data, acceptsCard)
		end
	end
end

local talentHandler
do
	local fallbackExclusions = {
		"Risky Moves",
		"Observation",
		"Safety Dance",
		"Neuroplasticity",
		"Return to the Dark Ages",
		"Eruption Path: Lava Serpent",
		"The Final Act",
		"Orbital Ice",
		"Fists of Fortitude",
		"Singularity",
		"Sightless Still",
		"Million Ton Piercer",
		"Ether Overdrive",
		"Bulldozer",
		"Dazing Finisher",
		"Wraith Path: Twisted Puppets",
		"Azure Flames",
		"Everchanging Aegis",
	}

	talentHandler = function(dependencies)
		local getChoice = dependencies.getChoice
		local describeCard = dependencies.describeCard
		local desiredElements = dependencies.desiredElements
		local getData = dependencies.getData
		local selectMantra = dependencies.selectMantra

		return function(self)
			local playerGui = dependencies.localPlayer.instance.PlayerGui
			local deck = playerGui:FindFirstChild("BackpackGui")
			if deck then
				deck = deck:FindFirstChild("LeftFrame").DeckFrame
			end
			local prompt = playerGui:FindFirstChild("ChoicePrompt")
			local choices, _, special = getChoice()
			if choices then
				local picked = false
				local strained = self:strain_mantra(choices)
				if strained then
					picked = self._pick_card(strained, special)
				end
				if not picked then
					for _, card in ipairs(choices) do
						if self._wants(card.Name, describeCard(card)) then
							picked = self._pick_card(card, special)
							if picked then
								break
							end
						end
					end
				end
				if not picked then
					for _, card in ipairs(choices) do
						if card.Name == "Fold" then
							picked = self._pick_card(card, special)
							break
						end
					end
				end
				if not picked then
					local desired = desiredElements()
					local data = getData()
					local function acceptsMantra(card)
						if table.find(fallbackExclusions, card.Name) then
							return false
						end
						return card.Type == "Mantra" and card.Element ~= nil and desired[card.Element] ~= nil
					end
					local selected = selectMantra(choices, data, acceptsMantra)
					if not selected then
						for _, card in ipairs(choices) do
							if not table.find(fallbackExclusions, card.Name) then
								selected = card
								break
							end
						end
					end
					if selected then
						self._pick_card(selected, special)
					end
				end
			end
			if deck and deck.Visible then
				for _, card in ipairs(deck.TalentScroll:GetChildren()) do
					if not card:IsA("TextButton") then
						continue
					end
					self._talent_decision(card)
				end
			end
			if prompt then
				local scroll = prompt:FindFirstChild("ScrollingFrame", true)
				if scroll then
					for _, entry in ipairs(scroll:GetChildren()) do
						local card = entry:FindFirstChild("CardFrame")
						if card then
							self._talent_decision(card)
						end
					end
				end
			end
		end
	end
end

local function notifySound(dependencies)
	local recent = {}

	return function(message)
		if recent[message] then
			return
		end
		recent[message] = true
		dependencies.scheduler.delay(10, function()
			recent[message] = nil
		end)
		return dependencies.logger:long_notify_sound(message)
	end
end

local createBuilder
do
	local Attributes = attributes
	local Targets = targets
	local Configuration = configuration
	local PlayerData = playerData
	local Shrine = shrine
	local InvestAttribute = investAttribute
	local SpendPoints = spendPoints
	local TalentCards = talentCards
	local TraitRank = traitRank
	local TalentPreferences = talentPreferences
	local CardDescription = cardDescription
	local MantraTargets = mantraTargets
	local SelectMantra = selectMantra
	local StrainMantra = strainMantra
	local TalentHandler = talentHandler
	local Lifecycle = lifecycle
	local NotifySound = notifySound
	createBuilder = function(dependencies)
		local requireModule = dependencies.requireModule
		local replication = requireModule(dependencies.services.ReplicatedStorage.Info.DataReplication)
		local builder = {
			running = false,
			points_running = false,
			shrined = false,
		}
		local environment = dependencies.environment
		environment.long_notify_sound = NotifySound(dependencies)
		local context = setmetatable({
			builder = builder,
			dataReplication = replication,
			shrinePrompt = {},
			normalizeName = Attributes.normalizeName,
			attributeName = Attributes.attributeName,
			attributeValue = Attributes.attributeValue,
			traitRank = TraitRank,
		}, {
			__index = function(_, name)
				if name == "notifySound" then
					return environment.long_notify_sound
				end
				return dependencies[name]
			end,
		})
		local playerData = PlayerData(context)
		context.getData = playerData.getData
		context.getChoice = playerData.getChoice
		context.availablePoints = playerData.availablePoints
		context.investAttribute = InvestAttribute(context)
		builder.ensure_config = Configuration(context).ensure_config
		for name, method in pairs(Targets(context)) do
			builder[name] = method
		end
		for name, method in pairs(Shrine(context)) do
			builder[name] = method
		end
		builder.spend_points = SpendPoints(context)
		pcall(function()
			context.cardNames = requireModule("a20a26436768f82b97c592ef2")
		end)
		context.describeCard = CardDescription(context).describeCard
		local mantraTargets = MantraTargets(context)
		context.desiredElements = mantraTargets.desiredElements
		context.hasMantra = mantraTargets.hasMantra
		context.elementPriorities = mantraTargets.elementPriorities
		context.selectMantra = SelectMantra(context)
		builder.strain_mantra = StrainMantra(context)
		for name, method in pairs(TalentCards(context)) do
			builder[name] = method
		end
		builder._wants = TalentPreferences(context)
		builder.talent_handler = TalentHandler(context)
		for name, method in pairs(Lifecycle(context)) do
			builder[name] = method
		end
		return builder
	end
end

return {
	attributes = attributes,
	targets = targets,
	lifecycle = lifecycle,
	buildData = buildData,
	buildRequests = buildRequests,
	configuration = configuration,
	playerData = playerData,
	shrine = shrine,
	investAttribute = investAttribute,
	spendPoints = spendPoints,
	talentCards = talentCards,
	traitRank = traitRank,
	talentPreferences = talentPreferences,
	mantraNames = mantraNames,
	cardDescription = cardDescription,
	mantraTargets = mantraTargets,
	selectMantra = selectMantra,
	strainMantra = strainMantra,
	talentHandler = talentHandler,
	notifySound = notifySound,
	createBuilder = createBuilder,
}
