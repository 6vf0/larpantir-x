local runtime = require("./shared/Runtime")

local function state(dependencies, progression)
	local persistent = dependencies.persistentData
	local current = setmetatable({}, {
		__index = function(_, key)
			return progression.internal_state[key]
		end,
		__newindex = function(_, key, value)
			progression.internal_state[key] = value
		end,
		__call = function(command)
			if command == "wipe" then
				progression.internal_state = { state = "NULL", data = {} }
			end
		end,
	})

	local function setState(_, state)
		local internal = progression.internal_state
		internal.state = state
		progression.internal_state = internal
		persistent:set("auto_progression_internal", progression.internal_state)
	end

	local function setData(_, data)
		local internal = progression.internal_state
		internal.data = data
		progression.internal_state = internal
		persistent:set("auto_progression_internal", progression.internal_state)
	end

	return {
		current = current,
		set_state = setState,
		set_data = setData,
		read_state = function()
			return progression.current.state
		end,
		read_data = function()
			return progression.current.data
		end,
	}
end

local function playerNearby(dependencies)
	local player = dependencies.localPlayer
	local services = dependencies.services

	return function()
		for _, other in services.Players:GetPlayers() do
			if other == player.instance or not other.Character then
				continue
			end
			if not other.Character:FindFirstChild("HumanoidRootPart") then
				continue
			end
			if (player.root_part.Position - other.Character:GetPivot().Position).Magnitude <= 400 then
				return true
			end
		end
		return false
	end
end

local function serverHop(dependencies)
	local player = dependencies.localPlayer
	local serverUtility = dependencies.serverUtility
	local scheduler = dependencies.scheduler

	return function()
		if player.character then
			local axe = player.character:FindFirstChild("Lumber Axe")
			if axe then
				axe.Parent = player.instance.Backpack
				scheduler.wait(0.4)
			end
		end
		local slot = player.instance:GetAttribute("DataSlot")
		serverUtility:hop(slot, true, true)
	end
end

local function farmSelection(dependencies)
	local builder = dependencies.builder
	local options = dependencies.options
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock
	local automation = dependencies.automation
	local persistent = dependencies.persistentData

	local function farmTag(self)
		if not builder.build_config then
			local started = clock()
			repeat
				scheduler.wait(0.5)
			until builder.build_config or clock() - started >= 15
		end

		local data = self:read_data()
		local method = data and data.farm_method
		if not method then
			method = options.auto_progress_method and options.auto_progress_method.Value
		end
		return if method == "Ferryman" then "auto_ferryman" else "auto_saramed"
	end

	local function otherFarmTag(self)
		return if self:farm_tag() == "auto_ferryman" then "auto_saramed" else "auto_ferryman"
	end

	local function setFarm(self, enabled)
		local tag = self:farm_tag()
		if enabled then
			automation:set(self:other_farm_tag(), false)
		end
		automation:set(tag, enabled)
	end

	local function persistFarm(self, enabled)
		local tag = self:farm_tag()
		if enabled then
			persistent:set(self:other_farm_tag(), false)
		end
		persistent:set(tag, enabled)
	end

	return {
		farm_tag = farmTag,
		other_farm_tag = otherFarmTag,
		set_farm = setFarm,
		persist_farm = persistFarm,
	}
end

local function healAtCampfire(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock
	local workspace = dependencies.workspace
	local persistent = dependencies.persistentData

	local function equipCampfirePit()
		local equipped = player.character and player.character:FindFirstChild("Campfire Pit")
		if equipped then
			return equipped
		end
		local pit = player.instance.Backpack:FindFirstChild("Campfire Pit")
		if not pit or not player.character then
			return nil
		end
		pit.Parent = player.character
		local started = clock()
		repeat
			scheduler.wait()
		until player.character and player.character:FindFirstChild("Campfire Pit") or clock() - started >= 3
		return player.character and player.character:FindFirstChild("Campfire Pit")
	end

	return function()
		local pit = equipCampfirePit()
		if pit then
			pcall(function()
				pit:Activate()
			end)
			scheduler.wait(1)
		end
		local started = clock()
		repeat
			scheduler.wait(0.3)
			local destructibles = workspace:FindFirstChild("Destructibles")
			local distance = math.huge
			local nearest
			if destructibles then
				for _, campfire in destructibles:GetChildren() do
					if not campfire.Name:match("Campfire") then
						continue
					end
					local origin = campfire:IsA("Model") and campfire:GetPivot() or campfire
					local separation = (origin.Position - player.root_part.Position).Magnitude
					if separation < distance then
						distance = separation
						nearest = campfire
					end
				end
			end
			if nearest then
				local prompt = nearest:IsA("Model") and nearest:FindFirstChildWhichIsA("ProximityPrompt", true)
				prompt = prompt or nearest:FindFirstChildWhichIsA("ProximityPrompt")
				if prompt then
					pcall(function()
						dependencies.activatePrompt(prompt)
					end)
				end
			end
		until player.humanoid and player.humanoid.Health >= player.humanoid.MaxHealth * 0.89
			or clock() - started >= 60
			or not persistent:get("auto_progress", false)
	end
end

local function equipment(dependencies)
	local player = dependencies.localPlayer
	local builder = dependencies.builder
	local scheduler = dependencies.scheduler

	local function hasAnkleWeightsEquipped()
		local character = player.character
		if not character then
			return false
		end
		local leg = character:FindFirstChild("Left Leg")
		if not leg then
			return false
		end
		return leg:FindFirstChild("AnkleWeight") ~= nil
	end

	local function equipAnkleWeights(self)
		if self:has_ankle_weights_equipped() then
			return
		end
		if builder:missing_for("Agility") <= 0 then
			return
		end
		local character = player.character
		if not character then
			return
		end
		local backpack = player.instance:FindFirstChild("Backpack")
		local weights = backpack and backpack:FindFirstChild("Ankle Weights")
		weights = weights or character:FindFirstChild("Ankle Weights")
		if not weights then
			return
		end
		pcall(function()
			player.humanoid:EquipTool(weights)
			weights:Activate()
			scheduler.wait(0.2)
			player.humanoid:UnequipTools()
		end)
	end

	return {
		has_ankle_weights_equipped = hasAnkleWeightsEquipped,
		equip_ankle_weights = equipAnkleWeights,
	}
end

local function progressChecks(dependencies)
	local player = dependencies.localPlayer
	local services = dependencies.services
	local game = dependencies.game
	local requireModule = dependencies.requireModule
	local trialRestriction = dependencies.TrialRestrictionBruh

	local function power()
		local character = player.character
		if not character then
			return nil
		end
		local total = 0
		for name, value in character:GetAttributes() do
			if typeof(value) == "number" and name:match("Stat") then
				total += value
			end
		end
		local level = 0
		for _ = 1, 20 do
			if total <= 15 then
				break
			end
			total -= 15
			level += 1
		end
		return math.min(20, math.max(1, level))
	end

	local function pointsAwaiting()
		local success, data = pcall(function()
			return requireModule(services.ReplicatedStorage.Info.DataReplication).GetData()
		end)
		if not success or not data then
			return 0
		end
		return tonumber(data.AttributePoints) or 0
	end

	local function shouldDoTrial(self)
		if trialRestriction then
			return false
		end
		local origin
		pcall(function()
			origin = game:GetService("ReplicatedStorage").Requests.Get:InvokeServer().Origin
		end)
		if origin == "Deepbound" then
			return false
		end
		local level = self:power()
		if not level then
			return false
		end
		return level <= 1
	end

	return {
		power = power,
		points_awaiting = pointsAwaiting,
		should_do_trial = shouldDoTrial,
	}
end

local function hitNearestMob(dependencies)
	local player = dependencies.localPlayer
	local services = dependencies.services
	local workspace = dependencies.workspace
	local Vector3 = dependencies.Vector3
	local CFrame = dependencies.CFrame
	local Tween = dependencies.Tween
	local features = dependencies.features
	local scheduler = dependencies.scheduler

	return function()
		local live = workspace:FindFirstChild("Live")
		if not live or not player.character or not player.root_part then
			return
		end
		local trainingPosition = Vector3.new(-6985, 336, 3060)
		if (player.root_part.Position - trainingPosition).Magnitude > 150 then
			return
		end
		local playerCharacters = {}
		for _, other in services.Players:GetPlayers() do
			if other.Character then
				playerCharacters[other.Character] = true
			end
		end
		local nearest
		local distance = math.huge
		for _, mob in live:GetChildren() do
			if not mob:IsA("Model") or mob == player.character or playerCharacters[mob] then
				continue
			end
			if services.Players:GetPlayerFromCharacter(mob) or mob.Name:find("Brutus") then
				continue
			end
			local root = mob:FindFirstChild("HumanoidRootPart") or mob.PrimaryPart
			if not root then
				continue
			end
			local humanoid = mob:FindFirstChildOfClass("Humanoid")
			if not humanoid or humanoid.Health <= 0 then
				continue
			end
			local separation = (root.Position - player.root_part.Position).Magnitude
			if separation < distance then
				nearest = mob
				distance = separation
			end
		end
		if not nearest then
			return
		end
		local targetRoot = nearest:FindFirstChild("HumanoidRootPart") or nearest.PrimaryPart
		pcall(function()
			local handler = player.character:FindFirstChild("CharacterHandler")
			if handler then
				handler.Requests.DrawWeapon:FireServer(true)
			end
		end)
		Tween.new(targetRoot.CFrame, true, 200).wait()
		player.root_part.CFrame = targetRoot.CFrame
		for _ = 1, 2 do
			player.root_part.CFrame = targetRoot.CFrame
			features.m1_hold.held = true
			scheduler.wait(0.3)
			features.m1_hold.held = false
			scheduler.wait(0.3)
		end
		Tween.new(CFrame.new(trainingPosition), true, 200).wait()
		player.root_part.CFrame = CFrame.new(trainingPosition)
	end
end

local function trainFortitude(dependencies)
	local toggles = dependencies.toggles
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock
	local builder = dependencies.builder
	local persistent = dependencies.persistentData
	local Tween = dependencies.Tween
	local CFrame = dependencies.CFrame

	return function(self)
		toggles.noclip:SetValue(true)
		toggles.knocked_ownership:SetValue(true)
		toggles.jesus:SetValue(true)
		local monitor = scheduler.spawn(function()
			while scheduler.wait() do
				if self.player_near() then
					self.server_hop()
				end
			end
		end)
		self:equip_ankle_weights()
		Tween.new(CFrame.new(-6985, 336, 3060), true, 200).wait()
		self:hit_nearest_mob_once()
		if self:points_awaiting() <= 0 then
			return
		end
		toggles.auto_brutus:SetValue(true)
		local started = clock()
		repeat
			self:equip_ankle_weights()
			scheduler.wait(1)
		until self:points_awaiting() <= 0
			or builder:missing_for("Fortitude") <= 0
			or clock() - started >= 120
			or not persistent:get("auto_progress", false)
		toggles.auto_brutus:SetValue(false)
		if not persistent:get("auto_progress", false) then
			return
		end
		self:equip_ankle_weights()
		Tween.new(CFrame.new(-6698, 914, 3576), true, 200).wait()
		self:heal_at_campfire()
		return monitor
	end
end

local function trainingPlan(dependencies)
	local builder = dependencies.builder
	local serverUtility = dependencies.serverUtility
	local player = dependencies.localPlayer
	local fortitudeRestriction = dependencies.FortitudeRestrictionBruh

	return function(self, force)
		if self:farm_tag() ~= "auto_ferryman" or fortitudeRestriction then
			return false
		end
		local missing = builder:missing_for("Fortitude")
		if not force and missing <= 0 then
			return false
		end
		if self:points_awaiting() <= 0 then
			return false
		end
		self:persist_farm(false)
		self:set_state("DOING_AUTO_BRUTUS")
		local rejoin = serverUtility.rejoin
		rejoin(serverUtility, player.instance:GetAttribute("DataSlot") or "A")
		return true
	end
end

local function importBuild(dependencies)
	local persistent = dependencies.persistentData
	local services = dependencies.services

	return function(self)
		local url = persistent:get("auto_progress_url", "")
		if url == "" then
			return false
		end
		local requests = services.ReplicatedStorage:FindFirstChild("Requests")
		local buildMaker = requests and requests:FindFirstChild("BuildMaker")
		local import = buildMaker and buildMaker:FindFirstChild("ImportBuild")
		if not import then
			return false
		end
		local success = pcall(function()
			return import:InvokeServer(url)
		end)
		if success then
			self:unlock_attributes()
		end
		return success
	end
end

local function unlockAttributes(dependencies)
	local services = dependencies.services
	local scheduler = dependencies.scheduler
	local requireGameModule = dependencies.requireGameModule

	return function()
		local requests = services.ReplicatedStorage:FindFirstChild("Requests")
		if not requests then
			return false
		end
		local lockAttribute = requests:FindFirstChild("LockAttribute")
		local limitAttribute = requests:FindFirstChild("LimitAttribute")
		if not lockAttribute and not limitAttribute then
			return false
		end
		local data
		pcall(function()
			data = requireGameModule(services.ReplicatedStorage.Info.DataReplication).GetData()
		end)
		local locked = data and data.LockedAttributes or {}
		local limits = data and data.AttributeLimits or {}
		for _, attribute in
			{
				"Strength",
				"Fortitude",
				"Agility",
				"Intelligence",
				"Willpower",
				"Charisma",
				"WeaponHeavy",
				"WeaponMedium",
				"WeaponLight",
				"ElementFire",
				"ElementIce",
				"ElementLightning",
				"ElementWind",
				"ElementShadow",
				"ElementMetal",
				"ElementBlood",
			}
		do
			if lockAttribute and locked[attribute] then
				pcall(function()
					lockAttribute:InvokeServer(attribute, false)
				end)
				scheduler.wait(0.05)
			end
			if limitAttribute and limits[attribute] then
				pcall(function()
					limitAttribute:InvokeServer(attribute, true)
				end)
				scheduler.wait(0.05)
			end
		end
		return true
	end
end

local function manualShrine(dependencies)
	local player = dependencies.localPlayer
	local persistent = dependencies.persistentData
	local serverUtility = dependencies.serverUtility
	local UDim2 = dependencies.UDim2
	local Vector2 = dependencies.Vector2
	local Color3 = dependencies.Color3

	return function(self)
		dependencies.library:Notify("Please click this button when you have shrined and finished up.", 9000000000)
		local button = dependencies.Instance.new("TextButton", dependencies.services.CoreGui.RobloxGui)
		button.Size = UDim2.fromOffset(200, 50)
		button.Position = UDim2.fromScale(0.1, 0.5)
		button.AnchorPoint = Vector2.new(0.5, 0.5)
		button.BackgroundTransparency = 0.5
		button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		button.TextColor3 = Color3.fromRGB(255, 255, 255)
		button.Text = "I have shrined."
		button.Activated:Wait()
		local data = self:read_data()
		data.shrined = true
		self:set_data(data)
		self:set_state("DOING_AUTO_FERRYMAN")
		local saved = persistent:get("auto_progression_internal", {})
		dependencies.logger.log(
			string.format("[auto progression] shrined saved as %s", tostring(saved.data and saved.data.shrined))
		)
		dependencies.print(
			string.format("[auto progression] shrined saved as %s", tostring(saved.data and saved.data.shrined))
		)
		self:set_farm(true)
		local rejoin = serverUtility.rejoin
		rejoin(serverUtility, player.instance:GetAttribute("DataSlot") or "A")
	end
end

local function watchers(dependencies)
	local persistent = dependencies.persistentData
	local scheduler = dependencies.scheduler
	local builder = dependencies.builder
	local player = dependencies.localPlayer
	local watchers = {}

	function watchers.ferryman(self)
		while persistent:get("auto_progress", false) and self:read_state() == "DOING_AUTO_FERRYMAN" do
			scheduler.wait(3)
			if self:farm_tag() ~= "auto_ferryman" then
				break
			end
			local baseline = self:read_data().ferryman_baseline or 0
			local rounds = persistent:get("ferryman_rounds_completed", 0)
			if rounds - baseline >= 2 then
				local data = self:read_data()
				data.ferryman_baseline = persistent:get("ferryman_rounds_completed", 0)
				self:set_data(data)
				self:maybe_train_fortitude(false)
			end
		end
		self.ferryman_watch_started = false
	end

	function watchers.shrine(self)
		while persistent:get("auto_progress", false) and self:read_state() == "DOING_AUTO_FERRYMAN" do
			scheduler.wait(3)
			if builder.shrined then
				break
			end
			if builder:shrine_ready() then
				self:set_farm(false)
				player.instance:Kick("Ready for shrine. Please manually use your shrines & grab what you need.")
				self:set_state("WAITING_MANUAL_SHRINE")
				break
			end
		end
		self.shrine_watch_started = false
	end

	return watchers
end

local start
do
	local createWatchers = watchers
	start = function(dependencies)
		local player = dependencies.localPlayer
		local persistent = dependencies.persistentData
		local builder = dependencies.builder
		local scheduler = dependencies.scheduler
		local logger = dependencies.logger
		local print = dependencies.print
		local clock = dependencies.clock
		local locations = dependencies.locations
		local requireModule = dependencies.requireModule
		local watchers = createWatchers(dependencies)

		local function afterCharacterCreation(self)
			repeat
				scheduler.wait(1)
			until player.character and player.character.Parent and player.character.Parent.Name == "Live"
				or not persistent:get("auto_progress", false)
			if not persistent:get("auto_progress", false) then
				return
			end
			self:import_build()
			if self:should_do_trial() then
				requireModule("ab657fbe37fca380efabb9edc")()
			else
				self:set_state("DOING_AUTO_FERRYMAN")
				self:set_farm(true)
			end
		end

		return function(self)
			local state = self:read_state()
			local data = self:read_data()
			logger.log("[auto progression] starting with state: " .. state)
			if dependencies.flags.auto_progress_shrined and not data.shrined then
				data.shrined = true
				self:set_data(data)
			end
			builder.shrined = data.shrined == true
			print(string.format("[auto progression] state %s | shrined %s", state, tostring(builder.shrined)))
			self:unlock_attributes()
			scheduler.spawn(function()
				if state == "JUST_STARTED" or state == "WAITING_MANUAL_SHRINE" then
					return
				end
				builder.url_override = persistent:get("auto_progress_url", "")
				builder:build()
				builder:put_points()
			end)
			if locations.prepareRealm and state == "DOING_AUTO_FERRYMAN" then
				self:persist_farm(true)
				requireModule("a89e0153aa08d915c33a0d52c")()
				return true
			end
			if state == "JUST_STARTED" then
				local creator = dependencies.workspace:FindFirstChild("CharacterCreator")
				local parent = player.character and player.character.Parent
				local loaded = player.instance:GetAttribute("GameLoaded")
				if creator and parent == creator or loaded == "CharacterCreation" then
					self:set_state("WAITING_ON_TRIAL_OF_ONE")
					logger:long_notify_sound("Please create your character.")
					local waited = 0
					repeat
						scheduler.wait(1)
						waited += 1
						if waited % 10 == 0 then
							print(
								string.format(
									"[auto progression] waiting on character | parent %s | GameLoaded %s",
									tostring(
										player.character and player.character.Parent and player.character.Parent.Name
									),
									tostring(player.instance:GetAttribute("GameLoaded"))
								)
							)
						end
					until player.character
							and player.character.Parent
							and player.character.Parent.Name == "Live"
						or not persistent:get("auto_progress", false)
					if not persistent:get("auto_progress", false) then
						return true
					end
					scheduler.spawn(pcall, function()
						afterCharacterCreation(self)
					end)
					return true
				end
				self:import_build()
				if dependencies.FortitudeRestrictionBruh then
					self:set_state("DOING_TRIAL_OF_ONE")
					requireModule("a03903b418719515e69650050")()
					return true
				end
				if self:should_do_trial() then
					self:set_state("WAITING_ON_TRIAL_OF_ONE")
					requireModule("ab657fbe37fca380efabb9edc")()
					return true
				end
				self:set_state("DOING_AUTO_FERRYMAN")
				if locations.prepareRealm then
					self:persist_farm(true)
					requireModule("a89e0153aa08d915c33a0d52c")()
				else
					self:set_farm(true)
				end
				return true
			end
			if state == "WAITING_ON_TRIAL_OF_ONE" and dependencies.FortitudeRestrictionBruh then
				self:set_state("DOING_TRIAL_OF_ONE")
				requireModule("a03903b418719515e69650050")()
				return true
			end
			if state == "WAITING_ON_TRIAL_OF_ONE" then
				requireModule("ab657fbe37fca380efabb9edc")()
				local started = clock()
				repeat
					scheduler.wait(1)
				until clock() - started >= 30 or not persistent:get("auto_progress", false)
				if persistent:get("auto_progress", false) then
					print("[auto progression] couldnt reach the trial, doing the ferryman instead")
					self:set_state("DOING_AUTO_FERRYMAN")
					self:persist_farm(true)
					local rejoin = dependencies.serverUtility.rejoin
					rejoin(dependencies.serverUtility, player.instance:GetAttribute("DataSlot") or "A")
				end
				return true
			end
			if state == "DOING_TRIAL_OF_ONE" and locations.prepareRealm then
				self:set_state("DOING_AUTO_FERRYMAN")
				self:set_farm(true)
				return true
			end
			if state == "DOING_AUTO_BRUTUS" then
				data.brutus_attempts = (data.brutus_attempts or 0) + 1
				self:set_data(data)
				if data.brutus_attempts <= 3 then
					self:train_fortitude()
				end
				data.brutus_attempts = 0
				self:set_data(data)
				self:set_state("DOING_AUTO_FERRYMAN")
				self:set_farm(true)
				return true
			end
			if state == "DOING_AUTO_FERRYMAN" then
				local get = persistent.get
				if not get(persistent, self:farm_tag(), false) then
					self:set_farm(true)
				end
				scheduler.wait(2)
				local started = clock()
				repeat
					scheduler.wait(0.5)
				until builder.build_config or clock() - started >= 15
				if self:farm_tag() == "auto_ferryman" and not self.ferryman_watch_started then
					self.ferryman_watch_started = true
					if not data.ferryman_baseline then
						data.ferryman_baseline = persistent:get("ferryman_rounds_completed", 0)
						self:set_data(data)
					end
					scheduler.spawn(function()
						watchers.ferryman(self)
					end)
				end
				if builder:shrine_ready() and not builder.shrined then
					self:set_farm(false)
					dependencies.reporter:send_webhook(
						"Auto Progression",
						"Ready for shrine. Please manually use your shrines & grab what you need.",
						"@everyone"
					)
					player.instance:Kick("Ready for shrine. Please manually use your shrines & grab what you need.")
					dependencies.environment.dont_auto_hop_pls = true
					self:set_state("WAITING_MANUAL_SHRINE")
				elseif not builder.shrined and not self.shrine_watch_started then
					self.shrine_watch_started = true
					scheduler.spawn(function()
						watchers.shrine(self)
					end)
				end
				local finished, remaining = builder:finished()
				if finished then
					self:set_farm(false)
					self:set_state("DONE")
					persistent:wipe()
					dependencies.reporter:send_webhook(
						"Auto Progression",
						"@everyone Auto progression has finished up. :), Clean up using shrines."
					)
					player.instance:Kick("Auto progression has finished up. :), Clean up using shrines.")
					dependencies.environment.dont_auto_hop_pls = true
				elseif remaining > 0 then
					print(string.format("[auto progression] %i stat points left on the build", remaining))
				end
				return true
			end
			if state == "WAITING_MANUAL_SHRINE" then
				builder:points_killswitch()
				self:manual_shrine()
				return true
			end
			local message =
				string.format("Reached possible edge-case @ %i | %s (dm union)", dependencies.game.PlaceId, state)
			logger.warn(message)
			logger:long_notify(message)
			return true
		end
	end
end

local function farmCallbacks(dependencies)
	local progression = dependencies.progression
	local scheduler = dependencies.scheduler
	local started = false
	local callbacks = {}

	function callbacks.start()
		if started then
			return
		end
		started = true
		progression:start()
	end

	function callbacks.notAllowed()
		local state = progression:read_state()
		progression:read_data()
		if state == "WAITING_MANUAL_SHRINE" then
			scheduler.spawn(function()
				progression:manual_shrine()
			end)
			return true
		end
		return started
	end

	function callbacks.initialize(state, data)
		progression:set_data(data)
		progression:set_state(state)
	end

	return callbacks
end

local definitions = runtime.definitions
local createState = state
local createPlayerNearby = playerNearby
local createServerHop = serverHop
local createFarmSelection = farmSelection
local createCampfireHealing = healAtCampfire
local createEquipment = equipment
local createProgressChecks = progressChecks
local createMobHit = hitNearestMob
local createFortitudeTraining = trainFortitude
local createTrainingPlan = trainingPlan
local createBuildImport = importBuild
local createAttributeUnlocking = unlockAttributes
local createManualShrine = manualShrine
local createStart = start
local createCallbacks = farmCallbacks
return function(dependencies)
	if not dependencies.beta then
		return {
			run = function()
				dependencies.localPlayer.instance:Kick("Attempted to start a beta-only automation whilst not on beta.")
				dependencies.persistentData:wipe()
			end,
		}
	end
	local reporter = dependencies.requireModule("a7a7ac024f1e20e150da906f4")
	local progression = {}
	progression.__index = progression
	progression.internal_state = dependencies.persistentData:get("auto_progression_internal", {
		state = "JUST_STARTED",
		data = {},
	})
	progression.internal_struct = {}
	local context = setmetatable({ progression = progression, reporter = reporter }, { __index = dependencies })
	for name, value in createState(context, progression) do
		progression[name] = value
	end
	progression.player_near = createPlayerNearby(context)
	progression.server_hop = createServerHop(context)
	for name, callback in createFarmSelection(context) do
		progression[name] = callback
	end
	progression.heal_at_campfire = createCampfireHealing(context)
	for name, callback in createEquipment(context) do
		progression[name] = callback
	end
	for name, callback in createProgressChecks(context) do
		progression[name] = callback
	end
	progression.hit_nearest_mob_once = createMobHit(context)
	progression.train_fortitude = createFortitudeTraining(context)
	progression.maybe_train_fortitude = createTrainingPlan(context)
	progression.import_build = createBuildImport(context)
	progression.unlock_attributes = createAttributeUnlocking(context)
	progression.manual_shrine = createManualShrine(context)
	progression.start = createStart(context)
	local callbacks = createCallbacks(context)
	local class = dependencies.requireModule("a4bfa76c3d9160486756af2c5")
	local construct = class.construct
	local definition = definitions.Progression
	progression.internal_struct = construct(class, {
		persistent_data_flag = definition.id,
		id = definition.id,
		state_machine = { start = callbacks.start },
		features = table.clone(definition.features),
		not_allowed = callbacks.notAllowed,
		character_creator_handler_used = true,
		character_creator_handler_opts = { gamemode = "Pathfinder" },
	})
	progression.internal_struct.initialize = callbacks.initialize
	return progression.internal_struct
end
