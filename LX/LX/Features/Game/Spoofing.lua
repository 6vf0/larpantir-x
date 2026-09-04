	local v0
	local v4035 = p1162("Features/Combat/APBreakerCore")
	local Configuration = p1162("Utility/Configuration")
	local v4037 = p1162("Utility/PlayerGuiDispatcher")
	local Logger = p1162("Utility/Logger")
	local Maid = p1162("Utility/Maid")
	local OriginalStoreManager = p1162("Utility/OriginalStoreManager")
	local Signal = p1162("Utility/Signal")
	p1162("Features/Combat/StateListener")
	local t4548 = { force = false }
	local runService13 = game:GetService("RunService")
	local starterGui = game:GetService("StarterGui")
	local players48 = game:GetService("Players")
	local collectionService3 = game:GetService("CollectionService")
	local replicatedStorage17 = game:GetService("ReplicatedStorage")
	game:GetService("ContentProvider")
	local v4039 = Signal.new(runService13.RenderStepped)
	local v4040 = Maid.new()
	local mark5 = v4040:mark(OriginalStoreManager.new())
	Instance.new("Folder").Name = "Ring:Konga's Clutch Ring"
	Instance.new("Folder").Name = "Ring:Freestyler's Band"
	v0 = 0
	local v4041 = true
	local v4042 = false
	local v4043 = nil
	local v4044 = false
	local v4045 = nil
	local t4549 = { "EmotePack1", "EmotePack2", "MetalBadge" }

	local function f1233()
		local clientStarterGui = replicatedStorage17:FindFirstChild("ClientStarterGui")
		if clientStarterGui then
			local gestureGui = clientStarterGui:FindFirstChild("GestureGui")
			if gestureGui then
				return gestureGui
			end
		end
		return (starterGui:FindFirstChild("GestureGui"))
	end

	local function f1234()
		local LocalPlayer29 = players48.LocalPlayer
		if not LocalPlayer29 then
			return
		end
		local PlayerGui = LocalPlayer29.PlayerGui
		if not PlayerGui then
			return
		end
		local gestureGui2 = PlayerGui:FindFirstChild("GestureGui")
		if not gestureGui2 then
			return
		end
		local gestureFrame = gestureGui2:FindFirstChild("GestureFrame")
		if not gestureFrame then
			return
		end
		local mainFrame = gestureFrame:FindFirstChild("MainFrame")
		if not mainFrame then
			return
		end
		if not mainFrame:FindFirstChild("GestureScroll") then
			return
		end
		local v4046 = f1233()
		if not v4046 then
			return
		end
		if not v4043 then
			v4043 = {}
			local GetTags = LocalPlayer29:GetTags()
			for index37 = 1, #GetTags do
				v4043[GetTags[index37]] = true
			end
		end
		local v4047 = false
		local v4048 = t4549
		for index38 = 1, #v4048 do
			local v4049 = t4549[index38]
			if not LocalPlayer29:HasTag(v4049) then
				collectionService3:AddTag(LocalPlayer29, v4049)
				v4047 = true
			end
		end
		if v4044 and v4045 == gestureGui2 and not v4047 then
			return
		end
		local effectReplicator29 = replicatedStorage17:FindFirstChild("EffectReplicator")
		if effectReplicator29 then
			local t4550, v4050
			v4050, t4550 = pcall(p1162, effectReplicator29)
			if v4050 and t4550 and (t4550.FindEffect and t4550:FindEffect("Gesturing")) then
				return
			end
		end
		v4044 = true
		v4045 = gestureGui2

		local function f1235()
			if not (gestureGui2 and gestureGui2.Parent) then
				return
			end
			gestureGui2:Destroy()
			local Clone3 = v4046:Clone()
			Clone3.Parent = PlayerGui
			v4045 = Clone3
		end

		task.defer(f1235)
	end

	local function f1236()
		if not v4043 then
			return
		end
		local LocalPlayer30 = players48.LocalPlayer
		if not LocalPlayer30 then
			return
		end
		local v4051 = t4549
		for index39 = 1, #v4051 do
			local v4052 = t4549[index39]
			if not v4043[v4052] then
				collectionService3:RemoveTag(LocalPlayer30, v4052)
			end
		end
		if not v4044 then
			return
		end
		local PlayerGui2 = LocalPlayer30.PlayerGui
		if not PlayerGui2 then
			return
		end
		local gestureGui3 = PlayerGui2:FindFirstChild("GestureGui")
		if not gestureGui3 then
			return
		end
		local v4053 = f1233()
		if not v4053 then
			return
		end
		local effectReplicator30 = replicatedStorage17:FindFirstChild("EffectReplicator")
		if effectReplicator30 then
			local t4551, v4054
			v4054, t4551 = pcall(p1162, effectReplicator30)
			if v4054 and t4551 and (t4551.FindEffect and t4551:FindEffect("Gesturing")) then
				return
			end
		end
		gestureGui3:Destroy()
		v4053:Clone().Parent = PlayerGui2
		v4044 = false
		v4045 = nil
	end

	local function f1237(p1163)
		local GetAttribute21 = p1163:GetAttribute("ssv_Passives")
		GetAttribute21 = GetAttribute21 and GetAttribute21:split(";") or {}
		local t4552 = {}
		local _ = next
		local v4055 = nil
		while true do
			local v4056
			v4055, v4056 = next(GetAttribute21, v4055)
			if v4055 == nil then
				break
			end
			if v4056 and v4056 ~= "" then
				t4552[#t4552 + 1] = v4056
			end
		end
		return t4552
	end

	local v4057 = nil

	local function f1238()
		if v4057 then
			return v4057
		end
		local f1239 = replicatedStorage17
		if not f1239:FindFirstChild("EffectReplicator") then
			return nil
		end
		local v4058, v4059
		v4059, v4058 = pcall(require, f1239:FindFirstChild("EffectReplicator")) -- FIX: Instance was called; callee inferred
		if v4059 then
			v4057 = v4058
		end
		return v4057
	end

	local function f1240(p1164)
		local t4553 = f1238()
		if t4553 and t4553.Passives then
			t4553.Passives[p1164] = true
		end
	end

	local function f1241(p1165)
		local t4554 = f1238()
		if t4554 and t4554.Passives then
			t4554.Passives[p1165] = nil
		end
	end

	local function f1242(p1166)
		local LocalPlayer31 = players48.LocalPlayer
		if not LocalPlayer31 then
			return
		end
		local backpack8 = LocalPlayer31:FindFirstChild("Backpack")
		if not backpack8 then
			return
		end
		if v148 and v148.Parent ~= backpack8 then -- FIX: v148 is never assigned (lost by decompiler)
			v148.Parent = backpack8
		end
		local stack24 = f1237(p1166)
		if not table.find(stack24, "Freestyler's Band") then
			table.insert(stack24, "Freestyler's Band")
			p1166:SetAttribute("ssv_Passives", table.concat(stack24, ";"))
		end
		f1240("Freestyler's Band")
	end

	local function f1243(p1167)
		local LocalPlayer32 = players48.LocalPlayer
		if not LocalPlayer32 then
			return
		end
		local backpack9 = LocalPlayer32:FindFirstChild("Backpack")
		if not backpack9 then
			return
		end
		if v141 and v141.Parent ~= backpack9 then -- FIX: v141 is never assigned (lost by decompiler)
			v141.Parent = backpack9
		end
		local stack25 = f1237(p1167)
		if not table.find(stack25, "Konga's Clutch Ring") then
			table.insert(stack25, "Konga's Clutch Ring")
			p1167:SetAttribute("ssv_Passives", table.concat(stack25, ";"))
		end
		f1240("Konga's Clutch Ring")
	end

	local function f1244(p1168)
		local GetAttribute22 = p1168:GetAttribute("ssv_Passives")
		GetAttribute22 = GetAttribute22 and GetAttribute22:split(";") or {}
		local v4060 = #GetAttribute22 - -1
		while true do
			v4060 = v4060 + -1
			if not (1 <= v4060) then
				break
			end
			if GetAttribute22[v4060] == "Freestyler's Band" then
				table.remove(GetAttribute22, v4060)
				break
			end
		end
		p1168:SetAttribute("ssv_Passives", table.concat(GetAttribute22, ";"))
		if v148 then v148.Parent = nil end -- FIX: v148 is never assigned (lost by decompiler)
		f1241("Freestyler's Band")
	end

	local function f1245(p1169)
		local GetAttribute23 = p1169:GetAttribute("ssv_Passives")
		GetAttribute23 = GetAttribute23 and GetAttribute23:split(";") or {}
		local v4061 = #GetAttribute23 - -1
		while true do
			v4061 = v4061 + -1
			if not (1 <= v4061) then
				break
			end
			if GetAttribute23[v4061] == "Konga's Clutch Ring" then
				table.remove(GetAttribute23, v4061)
				break
			end
		end
		p1169:SetAttribute("ssv_Passives", table.concat(GetAttribute23, ";"))
		if v141 then v141.Parent = nil end -- FIX: v141 is never assigned (lost by decompiler)
		f1241("Konga's Clutch Ring")
	end

	local function f1246(p1170)
		local Name10 = p1170.Name
		if not (Name10 == "DeathID" or Name10 == "KillerPlayer" or
			(Name10 == "KillerCharacter" or Name10 == "Timestamp")) then
			return
		end
		if not (p1170:IsA("TextLabel") or p1170:IsA("TextBox")) then
			return
		end
		local v4062 = Configuration.expectToggleValue("InfoSpoofing")
		if v4062 then
			v4062 = Configuration.expectToggleValue("HideDeathInformation")
		end
		p1170.Visible = not v4062
	end

	local function f1247(...)
	end

	local function f1248()
		local apBreakerEnabled = Configuration.expectToggleValue("ApBreaker")
		if not apBreakerEnabled then
			v4035.stop()
		end
		local v4063 = os.clock()
		if v4063 - v0 <= 2 then
			return
		end
		v0 = v4063
		local t4555 = Configuration.expectOptionValue("ActiveSpoofers")
		if not t4555 then
			t4555 = {}
		end
		if t4555["Emote Spoofer"] then
			f1234()
		else
			f1236()
		end
		local v4064 = Configuration.expectToggleValue("InfoSpoofing")
		if v4064 then
			v4041 = false
		elseif not v4041 then
			mark5:restore()
			v4041 = true
		end
		if v4064 then
			v4064 = Configuration.expectToggleValue("HideDeathInformation")
		end
		if v4064 then
			f1247()
			v4042 = true
		elseif v4042 then
			f1247()
			v4042 = false
		end
		local LocalPlayer33 = players48.LocalPlayer
		if not LocalPlayer33 then
			return
		end
		local Character43 = LocalPlayer33.Character
		if not Character43 then
			return
		end
		if t4555["Freestylers Band"] then
			f1242(Character43)
		else
			f1244(Character43)
		end
		if t4555["Konga Clutch Ring"] then
			f1243(Character43)
		else
			f1245(Character43)
		end
		if apBreakerEnabled then
			v4035.start()
			v4035.attach(Character43)
		else
			v4035.stop()
		end
		local v4065 = shared.LarpantirX_Perf
		if not v4065 then
			v4065 = {}
		end
		shared.LarpantirX_Perf = v4065
		v4065.spoofing = (os.clock() - v4063) * 1000
	end

	local v4066 = 0

	local function f1249()
		if not Configuration.expectToggleValue("PingCompensationSpoofer") then
			return
		end
		local v4067 = os.clock()
		if v4067 - v4066 < 0.25 then
			return
		end
		v4066 = v4067
		local t4556 = players48.LocalPlayer
		if t4556 then
			t4556 = t4556.Character
		end
		if not t4556 then
			return
		end
		local v4068 = Configuration.expectOptionValue("PingCompensationValue")
		if not v4068 then
			v4068 = 150
		end
		local v4069 = t4556
		local v4070 = v4068

		local function f1250()
			if v4069:GetAttribute("AveragePing") ~= v4070 then
				v4069:SetAttribute("AveragePing", v4070)
			end
		end

		pcall(f1250)
	end

	function t4548.sgv(p1171)
		if not Configuration.expectToggleValue("InfoSpoofing") then
			return
		end
		local LocalPlayer34 = players48.LocalPlayer
		if not LocalPlayer34 then
			return
		end
		local playerGui10 = LocalPlayer34:FindFirstChild("PlayerGui")
		if not playerGui10 then
			return
		end
		local topbarGui = playerGui10:FindFirstChild("TopbarGui")
		if not topbarGui then
			return
		end
		local container = topbarGui:FindFirstChild("Container")
		if not container then
			return
		end
		local infoFrame = container:FindFirstChild("InfoFrame")
		if not infoFrame then
			return
		end
		local gameInfo = infoFrame:FindFirstChild("GameInfo")
		if not gameInfo then
			return
		end
		local gameVersion = gameInfo:FindFirstChild("GameVersion")
		if not gameVersion then
			return
		end
		mark5:add(gameVersion, "Text", p1171)
	end

	function t4548.sds(p1172)
		if not Configuration.expectToggleValue("InfoSpoofing") then
			return
		end
		local LocalPlayer35 = players48.LocalPlayer
		if not LocalPlayer35 then
			return
		end
		local playerGui11 = LocalPlayer35:FindFirstChild("PlayerGui")
		if not playerGui11 then
			return
		end
		local topbarGui2 = playerGui11:FindFirstChild("TopbarGui")
		if not topbarGui2 then
			return
		end
		local container2 = topbarGui2:FindFirstChild("Container")
		if not container2 then
			return
		end
		local infoFrame2 = container2:FindFirstChild("InfoFrame")
		if not infoFrame2 then
			return
		end
		local worldInfo = infoFrame2:FindFirstChild("WorldInfo")
		if not worldInfo then
			return
		end
		local date = worldInfo:FindFirstChild("Date")
		if not date then
			return
		end
		mark5:add(date, "Text", p1172)
	end

	function t4548.sss(p1173)
		if not Configuration.expectToggleValue("InfoSpoofing") then
			return
		end
		local LocalPlayer36 = players48.LocalPlayer
		if not LocalPlayer36 then
			return
		end
		local playerGui12 = LocalPlayer36:FindFirstChild("PlayerGui")
		if not playerGui12 then
			return
		end
		local topbarGui3 = playerGui12:FindFirstChild("TopbarGui")
		if not topbarGui3 then
			return
		end
		local container3 = topbarGui3:FindFirstChild("Container")
		if not container3 then
			return
		end
		local infoFrame3 = container3:FindFirstChild("InfoFrame")
		if not infoFrame3 then
			return
		end
		local characterInfo = infoFrame3:FindFirstChild("CharacterInfo")
		if not characterInfo then
			return
		end
		local slot2 = characterInfo:FindFirstChild("Slot")
		if not slot2 then
			return
		end
		mark5:add(slot2, "Text", p1173)
	end

	function t4548.facs(p1174, p1175)
		local GetAttribute24 = p1174:GetAttribute(p1175)
		p1174:SetAttribute(p1175, "SPOOFING_RICS")
		p1174:SetAttribute(p1175, GetAttribute24)
	end

	function t4548.fvcs(p1176)
		local Value11 = p1176.Value
		p1176.Value = "SPOOFING_RICS"
		p1176.Value = Value11
	end

	function t4548.rics()
		local GetPlayers2 = players48:GetPlayers()
		for index40 = 1, #GetPlayers2 do
			local t4557 = GetPlayers2[index40]
			t4548.facs(t4557, "Guild")
			t4548.facs(t4557, "FirstName")
			t4548.facs(t4557, "LastName")
			local Character44 = t4557.Character
			if Character44 then
				t4548.facs(Character44, "GuildRich")
				local humanoid8 = Character44:FindFirstChild("Humanoid")
				if humanoid8 then
					t4548.facs(humanoid8, "CharacterName")
				end
			end
		end
		local server_REGION = replicatedStorage17:FindFirstChild("SERVER_REGION")
		local server_NAME = replicatedStorage17:FindFirstChild("SERVER_NAME")
		local server_AGE = replicatedStorage17:FindFirstChild("SERVER_AGE")
		if server_REGION then
			t4548.fvcs(server_REGION)
		end
		if server_NAME then
			t4548.fvcs(server_NAME)
		end
		if server_AGE then
			local Value12 = server_AGE.Value
			server_AGE.Value = "L"
			server_AGE.Value = Value12
		end
	end

	function t4548.startApBreaker()
		v4035.start()
	end

	function t4548.stopApBreaker()
		v4035.stop()
	end

	function t4548.init()
		v4040:add(v4039:connect("Spoofing_OnRenderStepped", f1248))
		v4040:add(v4039:connect("Spoofing_OnPingSpoofTick", f1249))
		v4040:add(v4037.subscribeAdded(f1246))
		Logger.warn("Spoofing initialized.")
	end

	function t4548.detach()
		t4548.force = true
		t4548.stopApBreaker()
		v4040:clean()
		t4548.rics()
		if v148 then v148.Parent = nil end -- FIX: v148 is never assigned (lost by decompiler)
		if v141 then v141.Parent = nil end -- FIX: v141 is never assigned (lost by decompiler)
		f1236()
		Logger.warn("Spoofing detached.")
	end

	return t4548
