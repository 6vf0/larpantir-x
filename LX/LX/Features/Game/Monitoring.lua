	local Configuration = f58("Utility/Configuration")
	local object4 = f58("Utility/CoreGuiManager")
	f58("Utility/Finder")
	local v296 = f58("Utility/JSON")
	local v297 = f58("Game/LeaderboardClient")
	local v298 = f58("Utility/Logger")
	local object5 = f58("Utility/Maid")
	local object6 = f58("Utility/OriginalStore")
	local object7 = f58("Utility/OriginalStoreManager")
	local object8 = f58("Utility/Signal")
	local TaskSpawner = f58("Utility/TaskSpawner")
	local t34 = {
		subject = nil,
		seen = {}
	}
	local runService = game:GetService("RunService")
	local players3 = game:GetService("Players")
	local v300 = object8.new(runService.RenderStepped)
	local v301 = object5.new()
	local object9 = object5.new()
	local v302 = object5.new()
	local v303 = object5.new()
	local v304 = object5.new()
	local v305 = object4.imark(Instance.new("Sound"))
	local v306 = nil
	local v307 = "LarpantirX/ProximitySound.wav"
	local v308 = "https://files.catbox.moe/2azb83.wav"

	local function f112()
		if v306 ~= nil then
			return v306
		end
		if not (writefile and isfile and getcustomasset) then
			v306 = ""
			return v306
		end
		local condition28 = syn and syn.request or http_request
		if not condition28 then
			condition28 = request
		end
		if not condition28 then
			condition28 = http
			if condition28 then
				condition28 = http.request
			end
		end
		if not condition28 then
			v306 = ""
			return v306
		end
		if not isfile(v307) then
			if v192(2939) ~= 18 then
				while true do
				end
			end
			if makefolder and isfolder then
				local match = v307:match("^(.*)/[^/]*$")
				if match and not isfolder(match) then
					pcall(makefolder, match)
				end
			end
			local _ = pcall
			local t35 = { Url = v308, Method = "GET" }
			local table35, v309
			v309, table35 = pcall(condition28, t35)
			if not (v309 and type(table35) == "table" and
				(type(table35.Body) == "string" and #table35.Body ~= 0)) then
				v306 = ""
				return v306
			end
			if not pcall(writefile, v307, table35.Body) then
				v306 = ""
				return v306
			end
		end
		local v310, v311
		v311, v310 = pcall(getcustomasset, v307)
		v311 = v311 and v310 or ""
		v306 = v311
		return v306
	end

	local v312 = object4.imark(Instance.new("ScreenGui"))
	v312.Name = "ProximityDisplay"
	v312.ResetOnSpawn = false
	v312.DisplayOrder = 10
	local object10 = Instance.new("Frame")
	object10.Name = "ProximityFrame"
	object10.AnchorPoint = Vector2.new(0.5, 0)
	local v313 = 8
	object10.Position = UDim2.new(0.5, 0, 0, v313)
	object10.Size = UDim2.new(0, 200, 0, 0)
	object10.AutomaticSize = Enum.AutomaticSize.Y
	object10.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
	object10.BackgroundTransparency = 0.3
	object10.BorderSizePixel = 0
	object10.Visible = false
	object10.Parent = v312
	local v314 = Instance.new("UICorner")
	v314.CornerRadius = UDim.new(0, 6)
	v314.Parent = object10
	local v315 = Instance.new("UIPadding")
	v315.PaddingTop = UDim.new(0, 5)
	v315.PaddingBottom = UDim.new(0, 5)
	v315.PaddingLeft = UDim.new(0, 8)
	v315.PaddingRight = UDim.new(0, 8)
	v315.Parent = object10
	local v316 = Instance.new("UIListLayout")
	v316.SortOrder = Enum.SortOrder.LayoutOrder
	v313 = 0
	local v317 = 2
	v316.Padding = UDim.new(v313, v317)
	v316.Parent = object10
	local game4 = game
	v313 = game4
	local object11 = game4.GetService(v313, "UserInputService")
	v313 = false
	v317 = nil
	local mark = nil
	local dragging, dragStart, dragOrigin -- FIX: v313/v317/mark are reused below, clobbering drag state
	object10.Active = true

	local function f113(table36)
		if table36.UserInputType == Enum.UserInputType.MouseButton1 or
			table36.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = table36.Position
			dragOrigin = object10.Position

			local function f114()
				if v192(5530) ~= 45 then
					while true do
					end
				end
				if table36.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end

			table36.Changed:Connect(f114)
		end
	end

	object10.InputBegan:Connect(f113)

	local function f115(table37)
		if not dragging then
			return
		end
		if not (table37.UserInputType == Enum.UserInputType.MouseMovement or
			table37.UserInputType == Enum.UserInputType.Touch) then
			return
		end
		local table38 = table37.Position - dragStart
		object10.Position = UDim2.new(
			dragOrigin.X.Scale,
			dragOrigin.X.Offset + table38.X,
			dragOrigin.Y.Scale,
			dragOrigin.Y.Offset + table38.Y
		)
	end

	object11.InputChanged:Connect(f115)
	local t36 = {}
	v313 = os.clock()
	v317 = 0
	mark = object9:mark(object6.new())
	local mark2 = object9:mark(object7.new())

	local function f116(key10)
		if 25668 ~= v190(7587) then
			while true do
			end
		end
		if t36[key10] then
			if 0 <= v192(2145) and v192(2145) <= 0 then
				return t36[key10]
			end
			while true do
			end
		end
		local v318 = Instance.new("TextLabel")
		v318.BackgroundTransparency = 1
		v318.Font = Enum.Font.GothamMedium
		v318.TextSize = 12
		v318.TextColor3 = Color3.fromRGB(230, 230, 230)
		v318.TextXAlignment = Enum.TextXAlignment.Left
		v318.TextTruncate = Enum.TextTruncate.AtEnd
		v318.Size = UDim2.new(1, 0, 0, 16)
		v318.LayoutOrder = key10
		v318.Parent = object10
		t36[key10] = v318
		return v318
	end

	local function f117()
		local condition29 = Configuration.expectToggleValue("InfoSpoofing")
		if condition29 then
			condition29 = Configuration.expectToggleValue("SpoofOtherPlayers")
		end
		if condition29 then
			condition29 = "[REDACTED]"
		end
		return condition29
	end

	local function f118(table39)
		if Configuration.expectToggleValue("InfoSpoofing") and
			Configuration.expectToggleValue("SpoofOtherPlayers") then
			return "[REDACTED]"
		end
		local v319 = table39:GetAttribute("CharacterName")
		if not v319 then
			v319 = table39.DisplayName
		end
		return (string.format("%s [%s]", v319, table39.Name))
	end

	local proximityRowCount = 0

	local function getProximityDisplayName(player)
		if Configuration.expectToggleValue("InfoSpoofing") and
			Configuration.expectToggleValue("SpoofOtherPlayers") then
			return "[REDACTED]"
		end
		local nameType = Configuration.expectOptionValue("ProximityNameType")
		if nameType == 1 then
			nameType = "Slot Name"
		elseif nameType == 2 then
			nameType = "Username"
		elseif nameType == 3 then
			nameType = "Display Name"
		end
		if nameType == "Username" then
			return player.Name
		end
		if nameType == "Display Name" then
			return player.DisplayName
		end
		return player:GetAttribute("CharacterName") or player.DisplayName or player.Name
	end

	local function f119(table40, table41)
		if table41.KeyCode ~= Enum.KeyCode.L then
			return
		end
		local UsernameList = Options.UsernameList
		if not UsernameList then
			return
		end
		local Values = UsernameList.Values
		if not Values then
			if 27351 == v190(8714) then
				return
			end
			while true do
			end
		end
		local condition30 = table.find(Values, table40.Name)
		if condition30 then
			Values[condition30] = nil
			v298.notify("'%s' removed from whitelist", f117(table40))
		else
			Values[#Values + 1] = table40.Name
			v298.notify("'%s' added to whitelist", f117(table40))
		end
		UsernameList:SetValues(Values)
		UsernameList:SetValue({})
		UsernameList:Display()
	end

	local function f120(table42, table43)
		if not (19072 <= v191(9792) and 19072 <= v191(9792)) then
			while true do
			end
		end
		if table43.UserInputType ~= Enum.UserInputType.MouseButton1 then
			if v192(7627) == 54 then
				return
			end
			while true do
			end
		end
		local v320 = f117(table42)
		local LocalPlayer5 = players3.LocalPlayer
		if not LocalPlayer5 then
			return (v298.notify(
				"Failed to spectate '%s' because the local player does not exist.",
				v320
			))
		end
		local Character3 = table42.Character
		if not Character3 then
			return (v298.notify(
				"Failed to spectate '%s' because their character does not exist.",
				v320
			))
		end
		local GetAttribute3 = Character3:GetAttribute("MapPos")
		local humanoidRootPart = Character3:FindFirstChild("HumanoidRootPart")
		if GetAttribute3 and not humanoidRootPart then
			object9:add(TaskSpawner.spawn(
				"Monitoring_RequestStreamMapPos",
				LocalPlayer5.RequestStreamAroundAsync,
				LocalPlayer5,
				GetAttribute3,
				0.1
			))
			return (v298.notify(
				"Requesting stream for unloaded character '%s' - try again later.",
				v320
			))
		end
		if not humanoidRootPart then
			return (v298.notify("Failed to spectate '%s' because they are not loaded in.", v320))
		end
		local condition31
		condition31 = not (t34.subject == humanoidRootPart)
		if condition31 then
			condition31 = not (LocalPlayer5 == table42)
		end
		if not condition31 then
			humanoidRootPart = condition31
		end
		if not humanoidRootPart then
			humanoidRootPart = nil
		end
		t34.subject = humanoidRootPart
		if condition31 then
			v298.notify("Started spectating player %s.", v320)
		else
			v298.notify("Reset spectating camera subject.")
		end
	end

	local function f121(table44)
		local Character4 = table44.Character
		if not Character4 then
			return (v298.notify(
				"Failed to steal build from '%s' because their character does not exist.",
				f117(table44)
			))
		end
		local GetAttribute4 = Character4:GetAttribute("ssv_Passives")
		if not GetAttribute4 then
			return (v298.notify(
				"Failed to steal build from '%s' because they don't have ssv_Passives attribute.",
				f117(table44)
			))
		end
		local FindFirstChildOfClass = Character4:FindFirstChildOfClass("Humanoid")
		if not FindFirstChildOfClass then
			return (v298.notify(
				"Failed to steal build from '%s' because their humanoid does not exist.",
				f117(table44)
			))
		end
		local backpack = table44:FindFirstChild("Backpack")
		if not backpack then
			return (v298.notify(
				"Failed to steal build from '%s' because their backpack does not exist.",
				f117(table44)
			))
		end
		local table45 = { version = 3 }
		local t37 = {
			buildName = string.format("(%i) (%s) Stolen Build", os.time(), table44.Name),
			buildDescription = "(.gg/LarpantirX) Build stolen using Larpantir X Build Stealer feature. Pre-shrine must be solved for. Stuff can be missing or bugged. Finally, check notes.",
			buildAuthor = ".gg/LarpantirX",
			power = Character4:GetAttribute("Level"),
			pointsUntilNextPower = 67,
			points = 67,
			pointSpent = 67,
			traitPoints = 0
		}
		local t38 = {
			Vitality = Character4:GetAttribute("Trait_Health"),
			Erudition = Character4:GetAttribute("Trait_Ether"),
			Songchant = Character4:GetAttribute("Trait_MantraDamage"),
			Proficiency = Character4:GetAttribute("Trait_WeaponDamage")
		}
		t37.traits = t38
		local t39 = {
			Race = "None",
			Oath = "None",
			Murmur = "None",
			Bell = "None",
			Origin = "Castaway",
			Outfit = "None"
		}
		t37.meta = t39
		table45.stats = t37
		local t40 = {}
		local t41 = {
			["Heavy Wep."] = Character4:GetAttribute("Stat_WeaponHeavy"),
			["Medium Wep."] = Character4:GetAttribute("Stat_WeaponMedium"),
			["Light Wep."] = Character4:GetAttribute("Stat_WeaponLight")
		}
		t40.weapon = t41
		local t42 = {
			Strength = Character4:GetAttribute("Stat_Strength"),
			Fortitude = Character4:GetAttribute("Stat_Fortitude"),
			Agility = Character4:GetAttribute("Stat_Agility"),
			Intelligence = Character4:GetAttribute("Stat_Intelligence"),
			Willpower = Character4:GetAttribute("Stat_Willpower"),
			Charisma = Character4:GetAttribute("Stat_Charisma")
		}
		t40.base = t42
		local t43 = {
			Flamecharm = Character4:GetAttribute("Stat_ElementFire"),
			Frostdraw = Character4:GetAttribute("Stat_ElementIce"),
			Thundercall = Character4:GetAttribute("Stat_ElementLightning"),
			Galebreathe = Character4:GetAttribute("Stat_ElementWind"),
			Shadowcast = Character4:GetAttribute("Stat_ElementShadow"),
			Ironsing = Character4:GetAttribute("Stat_ElementMetal"),
			Bloodrend = Character4:GetAttribute("Stat_ElementBlood")
		}
		t40.attunement = t43
		table45.attributes = t40
		local t44 = {
			mantraModifications = {},
			notes = ""
		}
		table45.content = t44
		local t45 = {
			tags = {},
			isPrivate = true
		}
		table45.meta = t45
		table45.talents = {}
		table45.mantras = {}
		table45.weapons = ""
		table45.enchant = ""
		table45.motif = ""
		local t46 = {}
		local t47 = {
			Strength = 100,
			Fortitude = 100,
			Agility = 100,
			Intelligence = 100,
			Willpower = 100,
			Charisma = 100
		}
		t46.base = t47
		local t48 = { ["Heavy Wep."] = 100, ["Medium Wep."] = 100, ["Light Wep."] = 100 }
		t46.weapon = t48
		local t49 = {
			Flamecharm = 100,
			Frostdraw = 100,
			Thundercall = 100,
			Galebreathe = 100,
			Shadowcast = 100,
			Ironsing = 100,
			Bloodrend = 100
		}
		t46.attunement = t49
		table45.preShrine = t46
		table45.postShrine = nil
		table45.favoritedTalents = {}
		table45.postShrine = table45.attributes
		local meta = table45.stats.meta
		local t50 = {}
		local v321 = GetAttribute4:split(";")
		if not v321 then
			v321 = {}
		end
		local _ = next
		local v322, v323
		v323, v322 = backpack:GetChildren()
		while true do
			local _continue9 = false
			local object12
			v322, object12 = next(v323, v322)
			if v322 == nil then
				break
			end
			if object12.Name:match("Resonance:") then
				if v190(7880) ~= 24345 then
					while true do
					end
				end
				meta.Bell = object12.Name:gsub("Resonance:", "")
			end
			if object12.Name:match("Mantra") and object12:GetAttribute("DisplayName") then
				local v324 = object12.Name:match("RecalledMantra") and "[RECALLED MANTRA]" or "[USED MANTRA]"
				local GetAttribute5 = object12:GetAttribute("RichStats")
				if not GetAttribute5 then
					GetAttribute5 = "NO RICH STATS?"
				end
				t50[#t50 + 1] = v324 .. " " .. GetAttribute5 .. "\n"
				if object12.Name:match("RecalledMantra") then
					_continue9 = true
				else
					table45.mantras[#table45.mantras + 1] = object12:GetAttribute("DisplayName")
					table45.content.mantraModifications[object12:GetAttribute("DisplayName")] = {}
				end
			end
			if _continue9 then
				continue
			end
			if object12.Name == "Weapon" then
				if v192(8871) ~= 250 then
					while true do
					end
				end
				t50[#t50 + 1] = "[USED WEAPON] " .. object12:GetAttribute("RichStats")
			end
		end
		local _ = next
		local v325 = nil
		while true do
			local object13
			v325, object13 = next(v321, v325)
			if v325 == nil then
				break
			end
			if object13:match("Murmur:") then
				meta.Murmur = object13:gsub("Murmur: ", "")
			end
			if object13:match("Oath:") then
				if not (10605 <= v191(4155) and 10605 <= v191(4155)) then
					while true do
					end
				end
				meta.Oath = object13:gsub("Oath: ", "")
			end
			table45.talents[#table45.talents + 1] = object13
		end
		local _ = next
		local v326, v327
		v327, v326 = Character4:GetChildren()
		while true do
			local object14
			v326, object14 = next(v327, v326)
			if v326 == nil then
				break
			end
			if object14.Name == "Ring" then
				local v328 = object14:GetAttribute("DisplayName")
				if not v328 then
					v328 = object14:GetAttribute("EquipmentRef")
				end
				if not v328 then
					v328 = object14.Name
				end
				local v329 = string.format("[EQUIPPED RING] %s\n", v328)
				local v330 = object14:GetAttribute("RichStats")
				if not v330 then
					v330 = object14.Name
				end
				t50[#t50 + 1] = v329 .. v330
			end
			if object14.Name == "Shirt" then
				t50[#t50 + 1] = "[EQUIPPED SHIRT ID] " .. object14.ShirtTemplate
			end
			if object14.Name == "Pants" then
				t50[#t50 + 1] = "[EQUIPPED PANTS ID] " .. object14.PantsTemplate
			end
			if object14.Name:match("Equipment") and object14:GetAttribute("RichStats") and
				object14:GetAttribute("DisplayName") then
				t50[#t50 + 1] = string.format(
					"[EQUIPPED EQUIPMENT] [%s] %s\n",
					object14.Name,
					object14:GetAttribute("DisplayName")
				) .. object14:GetAttribute("RichStats")
			end
		end
		t50[#t50 + 1] = string.format(
			"[HEALTH] %.2f/%.2f",
			FindFirstChildOfClass.Health,
			FindFirstChildOfClass.MaxHealth
		)
		table45.content.notes = table.concat(t50, "\n\n")
		local request2 = request
		local t51 = { Url = "https://deepwoken.co/api/proxy/builds/", Method = "POST" }
		local t52 = {
			["Content-Type"] = "application/json",
			Accept = "application/json",
			Origin = "https://deepwoken.co",
			Referer = "https://deepwoken.co/builder",
			["Sec-Fetch-Site"] = "same-origin",
			["Sec-Fetch-Mode"] = "cors",
			["Sec-Fetch-Dest"] = "empty"
		}
		t51.Headers = t52
		t51.Body = v296.encode(table45)
		local table46 = request2(t51)
		if not table46 then
			return (v298.notify(
				"Failed to steal build from '%s' due to no response.",
				f117(table44)
			))
		end
		if not table46.Success then
			return (v298.notify(
				"(Status %i) Failed to steal build from '%s' due to build creation failure.",
				table46.StatusCode,
				f117(table44)
			))
		end
		if not table46.Body then
			return (v298.notify(
				"Failed to steal build from '%s' due to no response body.",
				f117(table44)
			))
		end
		local table47 = v296.decode(table46.Body)
		if not (table47 and table47.id) then
			return (v298.notify(
				"(Status %i) Failed to steal build from '%s' due to invalid response body.",
				table46.StatusCode,
				f117(table44)
			))
		end
		setclipboard(string.format("https://deepwoken.co/builder?id=%s", table47.id))
		v298.notify(
			"Stole build from '%s' and copied the builder link to your clipboard.",
			f117(table44)
		)
	end

	local v331 = mark

	local function f122()
		local v332 = v297.gld()
		if not v332 then
			return (v331:restore())
		end
		local _ = next
		local table48 = nil
		while true do
			local key11
			table48, key11 = next(v332, table48)
			if table48 == nil then
				break
			end
			if not v302[key11] then
				local v333 = table48

				local function f123(table49)
					if table49.KeyCode == Enum.KeyCode.P then
						f121(v333)
						return
					end
					if v192(6283) == 248 then
						return
					end
					while true do
					end
				end

				v302[key11] = object8.new(key11.InputBegan):connect(
					"Monitoring_InputBegan_Steal_" .. table48.Name,
					f123
				)
			end
		end
	end

	local function f124(table50)
		if not (v190(1659) <= 5436 and 5436 <= v190(1659)) then
			while true do
			end
		end
		local live = workspace:FindFirstChild("Live")
		if not live then
			live = workspace:FindFirstChild("live")
		end
		if not live then
			return (v298.errorNotify("live folder not found"))
		end
		local FindFirstChild = live:FindFirstChild(table50.Name)
		if not FindFirstChild then
			return (v298.errorNotify("no data found for '%s'", table50.Name))
		end
		local stack3 = {}
		local _ = next
		local v334, v335
		v335, v334 = FindFirstChild:GetChildren()
		while true do
			local object15
			v334, object15 = next(v335, v334)
			if v334 == nil then
				break
			end
			if object15.Name:match("Asset") then
				local match2 = object15.Name:match("%d+")
				if match2 then
					table.insert(stack3, match2)
				end
			end
		end
		if 0 < #stack3 then
			local v336 = "Hair IDs for " .. table50.Name .. ":\n"
			local _ = next
			local v337 = nil
			while true do
				local v338
				v337, v338 = next(stack3, v337)
				if v337 == nil then
					break
				end
				v336 = v336 .. v338 .. "\n"
			end
			setclipboard(v336 .. "Total: " .. #stack3)
			v298.successNotify("copied %d hair IDs from '%s'", #stack3, f117(table50))
		else
			v298.errorNotify("no hair IDs found for '%s'", f117(table50))
		end
	end

	local function f125()
		local v339 = v297.gld()
		if not v339 then
			return
		end
		local _ = next
		local table51 = nil
		while true do
			local key12
			table51, key12 = next(v339, table51)
			if table51 == nil then
				break
			end
			if not v303[key12] then
				local v340 = table51

				local function f126(table52)
					if table52.KeyCode ~= Enum.KeyCode.H then
						return
					end
					f124(v340)
				end

				v303[key12] = object8.new(key12.InputBegan):connect(
					"Monitoring_InputBegan_Hair_" .. table51.Name,
					f126
				)
			end
		end
	end

	local v341 = mark

	local function f127()
		local v342 = v297.gld()
		if not v342 then
			return (v341:restore())
		end
		local _ = next
		local table53 = nil
		while true do
			local key13
			table53, key13 = next(v342, table53)
			if table53 == nil then
				break
			end
			if v304[key13] then
				if not (9090 <= v190(2640) and v190(2640) <= 9090) then
					while true do
					end
				end
			else
				local v343 = table53

				local function f128(p39)
					f119(v343, p39)
				end

				v304[key13] = object8.new(key13.InputBegan):connect(
					"Monitoring_InputBegan_PLW_" .. table53.Name,
					f128
				)
			end
		end
	end

	local v344 = mark

	local function f129()
		local v345 = v297.gld()
		if not v345 then
			return (v344:restore())
		end
		local condition32 = Configuration.expectToggleValue("ShowHiddenPlayers")
		local _ = next
		local table54 = nil
		while true do
			local key14
			table54, key14 = next(v345, table54)
			if table54 == nil then
				break
			end
			if condition32 then
				if not (v191(7342) <= 11122 and 11122 <= v191(7342)) then
					while true do
					end
				end
				mark2:add(key14, "Visible", true)
			end
			if not object9[key14] then
				local v346 = table54

				local function f130(p40)
					f120(v346, p40)
				end

				object9[key14] = object8.new(key14.InputBegan):connect("Monitoring_InputBegan" .. table54.Name, f130)
			end
		end
	end

	local function f131()
		if not Configuration.expectToggleValue("PlayerProximity") then
			object10.Visible = false
			t34.seen = {}
			return
		end
		local v347 = Configuration.expectOptionValue("PlayerProximityRange")
		if not v347 then
			v347 = 350
		end
		local LocalPlayer6 = players3.LocalPlayer
		if not LocalPlayer6 then
			object10.Visible = false
			return
		end
		local condition33 = LocalPlayer6.Character
		if condition33 then
			condition33 = condition33:FindFirstChild("HumanoidRootPart")
		end
		if not condition33 then
			object10.Visible = false
			return
		end
		local backpack2 = LocalPlayer6:FindFirstChild("Backpack")
		if not backpack2 then
			object10.Visible = false
			return
		end
		local condition34 = Configuration.expectToggleValue("PlayerProximityVW")
		if condition34 then
			condition34 = not backpack2:FindFirstChild("Talent:Voideye")
		end
		local t53 = {}
		local t54 = {}
		local _ = next
		local v348, v349
		v349, v348 = players3:GetPlayers()
		while true do
			local table55
			v348, table55 = next(v349, v348)
			if v348 == nil then
				break
			end
			if table55 ~= LocalPlayer6 then
				local condition35 = table55.Character
				if condition35 then
					condition35 = condition35:FindFirstChild("HumanoidRootPart")
				end
				if condition35 then
					local Magnitude = (condition35.Position - condition33.Position).Magnitude
					if not (v347 < Magnitude or condition34) then
						t53[#t53 + 1] = table55
						t54[table55] = Magnitude
					end
				end
			end
		end

		local function f132(key15, key16)
			local v350
			v350 = t54[key15] < t54[key16]
			return v350
		end

		table.sort(t53, f132)
		local seen = {}
		for _, prox1 in ipairs(t53) do -- FIX: ipairs header was dropped; loop never terminated
			seen[prox1] = true
			if not t34.seen[prox1] then
				t34.seen[prox1] = true
				v298.notify("%s has entered your proximity range.", f118(prox1))
				if Configuration.expectToggleValue("PlayerProximityBeep") then
					local v351 = f112()
					if v351 and v351 ~= "" then
						v305.SoundId = v351
						v305.PlaybackSpeed = 1
						local v352 = Configuration.expectOptionValue("PlayerProximityBeepVolume")
						if not v352 then
							v352 = 0.1
						end
						v305.Volume = v352
						v305:Play()
					end
				end
			end
		end
		t34.seen = seen
		local showTable = Configuration.expectToggleValue("ShowProximityTable") == true
		object10.Visible = showTable and #t53 > 0
		if showTable then
			for index, player in ipairs(t53) do
				local row = f116(index)
				row.Text = string.format("%s - %d studs", getProximityDisplayName(player), math.floor(t54[player] + 0.5))
				row.Visible = true
			end
		end
		local activeRowCount = showTable and #t53 or 0
		for index = activeRowCount + 1, proximityRowCount do
			local row = t36[index]
			if row then
				row.Visible = false
			end
		end
		proximityRowCount = activeRowCount
	end

	local function f133()
		if not workspace.StreamingEnabled then
			return
		end
		local LocalPlayer7 = players3.LocalPlayer
		if not LocalPlayer7 then
			return
		end
		local condition36 = LocalPlayer7.Character
		if condition36 then
			condition36 = condition36:FindFirstChild("HumanoidRootPart")
		end
		if not condition36 then
			return
		end
		object9:add(TaskSpawner.spawn(
			"Monitoring_RefocusStreamLocal",
			LocalPlayer7.RequestStreamAroundAsync,
			LocalPlayer7,
			condition36.Position,
			0.1
		))
	end

	t34.refocusStreamingToLocal = f133
	local v353 = 0
	local v354 = false
	local v355 = mark

	local function f134(...)
		v355:set(workspace.CurrentCamera, "CameraSubject", t34.subject)
		if t34.subject == nil then
			players3.LocalPlayer:RemoveTag("ForcedSubject")
		else
			players3.LocalPlayer:AddTag("ForcedSubject")
		end
		if not workspace.StreamingEnabled then
			return
		end
		local v356 = os.clock()
		if v356 - v353 < 1 then
			return
		end
		v353 = v356
		object9:add(TaskSpawner.spawn(
			"Monitoring_RequestStreamSpectate",
			players3.LocalPlayer.RequestStreamAroundAsync,
			players3.LocalPlayer,
			t34.subject.Position,
			0.1
		))
	end

	local v357 = 0
	local v358 = false
	local v359 = mark

	local function f135()
		local v360 = os.clock()
		if 0.5 < v360 - v357 then
			v357 = v360
			local subject = t34.subject
			if not subject then
				subject = Configuration.expectToggleValue("PlayerProximity")
			end
			if not subject then
				subject = Configuration.expectToggleValue("PlayerListWhitelisting")
			end
			if not subject then
				subject = Configuration.expectToggleValue("BuildStealer")
			end
			if not subject then
				subject = Configuration.expectToggleValue("HairStealer")
			end
			if not subject then
				subject = Configuration.expectToggleValue("PlayerSpectating")
			end
			v358 = subject
		end
		if not (v358 or t34.subject) then
			return
		end
		if t34.subject then
			f134()
			v354 = true
		else
			if v354 then
				v354 = false
				f133()
			end
			v359:restore()
		end
		if 0.1 <= os.clock() - v317 then
			v317 = os.clock()
			f131()
		end
		if os.clock() - v313 <= 2 then
			return
		end
		v313 = os.clock()
		if Configuration.expectToggleValue("PlayerListWhitelisting") then
			f127()
		else
			v304:clean()
		end
		if Configuration.expectToggleValue("BuildStealer") then
			f122()
		else
			v302:clean()
		end
		if Configuration.expectToggleValue("HairStealer") then
			f125()
		else
			v303:clean()
		end
		if Configuration.expectToggleValue("PlayerSpectating") then
			f129()
		else
			object9:clean()
		end
		local v361 = shared.LarpantirX_Perf
		if not v361 then
			v361 = {}
		end
		shared.LarpantirX_Perf = v361
		v361.monitoring = (os.clock() - v360) * 1000
	end

	function t34.init()
		v301:add(v300:connect("Monitoring_OnRenderStepped", f135))
		v298.warn("Monitoring — ready.")
	end

	function t34.detach()
		v301:clean()
		v302:clean()
		v303:clean()
		object9:clean()
		v304:clean()
		mark2:restore()
		object10.Visible = false
		t34.seen = {}
		local f59 = v297.glrf()
		if f59 then
			f59()
		end
		v298.warn("Monitoring — detached.")
	end

	return t34
