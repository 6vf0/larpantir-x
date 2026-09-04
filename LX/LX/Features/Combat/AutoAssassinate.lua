	local t747 = {}
	local v1027 = p274("Utility/Configuration")
	local v1028 = p274("Game/InputClient")
	local v1029 = p274("Utility/Logger")
	local t748 = p274("Utility/Maid")
	local v1030 = p274("Game/PlayerScanning")
	local v1031 = p274("Utility/Signal")
	local players6 = game:GetService("Players")
	local replicatedStorage3 = game:GetService("ReplicatedStorage")
	game:GetService("RunService")
	local v1032 = t748.new()
	local v1033 = 0
	local v1034, v1035, v1036, v1037
	local v1038 = false
	local v1039 = 0
	local t749 = {}
	local t750 = {}

	local function f406()
		local effectReplicator4 = replicatedStorage3:FindFirstChild("EffectReplicator")
		if not effectReplicator4 then
			return nil
		end
		local v1040, v1041
		v1041, v1040 = pcall(p274, effectReplicator4)
		v1041 = v1041 and v1040 or nil
		return v1041
	end

	local function f407()
		local v1042 = f406()
		local FindEffect
		FindEffect = not (v1042 == nil)
		if FindEffect then
			FindEffect = v1042:FindEffect("ClientCrouch")
		end
		if FindEffect then
			FindEffect = true
		end
		return FindEffect
	end

	local v1043 = 0.5
	local v1044 = 1.5
	local v1045 = 15
	local v1046 = 0.8
	local v1047 = 0.7

	local function f408(p275, p276)
		local v1048 = -p276.CFrame.LookVector
		local Position2 = p276.Position
		local Magnitude7 = (p275.Position - (Position2 + v1048 * v1044)).Magnitude
		if v1045 < Magnitude7 then
			return false
		end
		if Magnitude7 < 0.01 then
			return false
		end
		local t751 = p275.Position - p276.Position
		if t751.Magnitude < 0.01 then
			return false
		end
		if v1048:Dot(t751.Unit) < v1046 then
			return false
		end
		local t752 = p276.Position - p275.Position
		if t752.Magnitude < 0.01 then
			return false
		end
		local Unit = t752.Unit
		local CurrentCamera = workspace.CurrentCamera
		if CurrentCamera and CurrentCamera.CFrame.LookVector:Dot(Unit) < v1047 then
			return false
		end
		if p275.CFrame.LookVector:Dot(Unit) < v1047 then
			return false
		end
		return true, Magnitude7
	end

	local function f409(p277)
		local LocalPlayer9 = players6.LocalPlayer
		local condition81
		if LocalPlayer9 then
			condition81 = LocalPlayer9.Character
		else
			condition81 = LocalPlayer9
		end
		if condition81 then
			condition81 = condition81:FindFirstChild("HumanoidRootPart")
		end
		if not condition81 then
			return nil
		end
		local v1049 = os.clock()
		local v1050 = nil
		local huge = math.huge
		local v1051, v1052, f410
		f410, v1052, v1051 = ipairs(players6:GetPlayers())
		local humanoidRootPart8
		while true do
			local t753
			v1051, t753 = f410(v1052, v1051)
			if v1051 == nil then
				break
			end
			if not (t753 == LocalPlayer9 or p277 and v1030.isAlly and v1030.isAlly(t753)) then
				local v1053 = t749[t753.Name]
				if not (v1053 and v1049 < v1053) then
					local Character10 = t753.Character
					if Character10 then
						humanoidRootPart8 = Character10:FindFirstChild("HumanoidRootPart")
					else
						humanoidRootPart8 = Character10
					end
					if humanoidRootPart8 then
						local FindFirstChildOfClass6 = Character10:FindFirstChildOfClass("Humanoid")
						if FindFirstChildOfClass6 and not (FindFirstChildOfClass6.Health <= 0) then
							local v1054, v1055
							v1055, v1054 = f408(condition81, humanoidRootPart8)
							if v1055 and v1054 < huge then
								v1050 = humanoidRootPart8
								huge = v1054
							end
						end
					end
				end
			end
		end
		return v1050
	end

	local function f411()
		local condition82 = players6.LocalPlayer
		if condition82 then
			condition82 = condition82.Character
		end
		if not condition82 then
			return nil
		end
		local characterHandler = condition82:FindFirstChild("CharacterHandler")
		if characterHandler then
			return (characterHandler:FindFirstChild("Requests"))
		end
		return nil
	end

	local function f412(p278, ...)
		local v1056 = f411()
		if not v1056 then
			return false
		end
		local FindFirstChild2 = v1056:FindFirstChild(p278)
		if not FindFirstChild2 then
			return false
		end
		FindFirstChild2.FireServer(...)
		return true
	end

	local function f413()
		local condition83 = replicatedStorage3:FindFirstChild("Assets")
		if condition83 then
			condition83 = condition83:FindFirstChild("Anims")
		end
		if condition83 then
			condition83 = condition83:FindFirstChild("Movement")
		end
		if condition83 then
			condition83 = condition83:FindFirstChild("Crouch")
		end
		return condition83
	end

	local function f414()
		local condition84 = players6.LocalPlayer
		if condition84 then
			condition84 = condition84.Character
		end
		if condition84 then
			condition84 = condition84:FindFirstChildOfClass("Humanoid")
		end
		if not condition84 then
			return
		end
		local v1057 = f413()
		if v1057 and not v1037 then
			local v1058 = condition84

			local function f415()
				return (v1058:LoadAnimation(v1057))
			end

			local v1059, v1060
			v1060, v1059 = pcall(f415)
			if v1060 and v1059 then
				local function f416()
					v1059:Play()
				end

				pcall(f416)
				v1037 = v1059
			end
		end
		f412("ServerCrouch", true)
		local v1061 = f406()
		if v1061 and not (v1036 and v1036.Parent) then
			local function f417()
				return (v1061:CreateEffect("ClientCrouch"))
			end

			local v1062, condition85
			condition85, v1062 = pcall(f417)
			if condition85 then
				v1036 = v1062
			end
		end
	end

	local function f418()
		f412("ServerCrouch", false)
		if v1037 then
			local function f419()
				v1037:Stop()
			end

			pcall(f419)
			v1037 = nil
		end
		if v1036 and v1036.Parent then
			local function f420()
				v1036:Remove()
			end

			pcall(f420)
		end
		v1036 = nil
	end

	local v1063 = 2

	local function f421()
		local v1064 = os.clock()
		if v1064 - v1039 < v1063 then
			return v1038
		end
		v1039 = v1064
		local condition86 = players6.LocalPlayer
		if condition86 then
			condition86 = condition86:FindFirstChild("PlayerGui")
		end
		if condition86 then
			condition86 = condition86:FindFirstChild("BackpackGui")
		end
		if condition86 then
			condition86 = condition86:FindFirstChild("RightFrame")
		end
		if condition86 then
			condition86 = condition86:FindFirstChild("TalentSheet")
		end
		if condition86 then
			condition86 = condition86:FindFirstChild("Container")
		end
		if condition86 then
			condition86 = condition86:FindFirstChild("TalentScroll")
		end
		if condition86 then
			condition86 = condition86:FindFirstChild("Owned")
		end
		if condition86 then
			condition86 = condition86:FindFirstChild("Dustlunge")
		end
		local v1065
		v1065 = not (condition86 == nil)
		v1038 = v1065
		return v1038
	end

	local function f422(condition87)
		local v1066 = f406()
		if not v1066 then
			return
		end
		if condition87 then
			if not (v1034 and v1034.Parent) then
				local function f423()
					return (v1066:CreateEffect("NoSprint"))
				end

				local v1067, condition88
				condition88, v1067 = pcall(f423)
				if condition88 then
					v1034 = v1067
				end
			end
			if not (v1035 and v1035.Parent) then
				local function f424()
					return (v1066:CreateEffect("NoSlide"))
				end

				local v1068, condition89
				condition89, v1068 = pcall(f424)
				if condition89 then
					v1035 = v1068
				end
			end
		else
			if v1034 and v1034.Parent then
				local function f425()
					v1034:Remove()
				end

				pcall(f425)
			end
			v1034 = nil
			if v1035 and v1035.Parent then
				local function f426()
					v1035:Remove()
				end

				pcall(f426)
			end
			v1035 = nil
		end
	end

	local function f427(p279)
		local AssemblyLinearVelocity = p279.AssemblyLinearVelocity
		p279.AssemblyLinearVelocity = Vector3.new(0, AssemblyLinearVelocity.Y, 0)
	end

	local v1069 = false
	local v1070 = 1.5

	local function f428()
		if v1069 then
			return
		end
		v1069 = true

		local function f429()
			if not v1027.expectToggleValue("AutoAssassinate") then
				v1029.warnNotify("Assassinate — feature toggle is off.")
				return
			end
			local v1071
			v1071 = v1027.expectToggleValue("AutoAssassinateRequireDustlunge") == true
			if v1071 and not f421() then
				v1029.warnNotify("Assassinate — Dustlunge talent required (toggle on).")
				return
			end
			local condition90 = players6.LocalPlayer
			if condition90 then
				condition90 = condition90.Character
			end
			if condition90 then
				condition90 = condition90:FindFirstChild("HumanoidRootPart")
			end
			if not condition90 then
				v1029.warnNotify("Assassinate — no HumanoidRootPart.")
				return
			end
			f427(condition90)
			local condition91
			condition91 = v1027.expectToggleValue("AutoAssassinateBlockSprint") == true
			if condition91 then
				f422(true)
			end
			local v1072
			v1072 = v1027.expectToggleValue("AutoAssassinateFilterAllies") == true
			local t754 = f409(v1072)
			if not t754 then
				if condition91 then
					f422(false)
				end
				v1029.warnNotify("Assassinate — no valid target (behind, facing, in range, off cooldown).")
				return
			end
			local v1073 = false
			if not f407() then
				f414()
				v1073 = true
				task.wait(0.05)
			end
			local v1074 = os.clock()
			v1033 = v1074
			local f430 = "Model"
			local condition92 = t754:FindFirstAncestorWhichIsA(f430)
			if condition92 then
				f430 = players6
				condition92 = f430:GetPlayerFromCharacter(condition92)
			end
			if condition92 then
				f430 = condition92.Name
				t750[f430] = v1074 + v1070
			end
			local v1075 = v1073
			if not f430(v1028.left, CFrame.new(t754.Position), true) then
				v1029.warn("AutoAssassinate: InputClient.left failed.")
				v1075 = v1073
			end
			local v1076 = condition91

			local function f431()
				if v1075 then
					f418()
				end
				if v1076 then
					f422(false)
				end
			end

			task.delay(0.25, f431)
		end

		local v1077, v1078
		v1078, v1077 = pcall(f429)
		v1069 = false
		if not v1078 then
			v1029.warn("Assassinate: %s", tostring(v1077))
		end
	end

	function t747.attempt()
		f428()
	end

	local v1079 = 120

	local function f432(p280)
		if not (p280 and p280.Class == "DamagedAnother") then
			return
		end
		local Value6 = p280.Value
		if not (type(Value6) == "string" and Value6 ~= "") then
			return
		end
		local LocalPlayer10 = players6.LocalPlayer
		if LocalPlayer10 and Value6 == LocalPlayer10.Name then
			return
		end
		local v1080 = t750[Value6]
		if not (v1080 and not (v1080 < os.clock())) then
			return
		end
		t750[Value6] = nil
		t749[Value6] = os.clock() + v1079
		v1029.warn("AutoAssassinate: %s assassinated — %ds cooldown.", Value6, v1079)
	end

	function t747.init()
		local function f433()
			task.wait(0.5)
			local v1081 = f406()
			if not v1081 then
				return
			end
			local _ = ipairs
			local items6 = { "NoSprint", "NoSlide" }
			for _, value11 in ipairs(items6) do
				while true do
					local FindEffect2 = v1081:FindEffect(value11)
					if not (FindEffect2 and FindEffect2.Parent) then
						break
					end
					local v1082 = FindEffect2

					local function f434()
						v1082:Remove()
					end

					if not pcall(f434) then
						break
					end
				end
			end
		end

		task.spawn(f433)

		local function f435()
			local function f436()
				local effectReplicator5 = replicatedStorage3:WaitForChild("EffectReplicator", 10)
				if effectReplicator5 then
					effectReplicator5 = p274(effectReplicator5)
				end
				return effectReplicator5
			end

			local t755, v1083
			v1083, t755 = pcall(f436)
			if v1083 and t755 then
				v1032:add(v1031.new(t755.EffectAdded):connect("AutoAssassinate_EffectAdded", f432))
				return
			end
			v1029.warn("AutoAssassinate: EffectReplicator unavailable — cooldown disabled.")
		end

		task.spawn(f435)
		v1029.warn("AutoAssassinate initialized.")
	end

	function t747.detach()
		f422(false)
		f418()
		v1032:clean()
	end

	return t747
