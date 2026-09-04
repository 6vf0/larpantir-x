	local t767 = { sprintFunctionCache = nil, rollFunctionCache = nil }
	local Logger = p291("Utility/Logger")
	local KeyHandling = p291("Game/KeyHandling")
	local v1133 = p291("Utility/TaskSpawner")
	local runService5 = game:GetService("RunService")
	local replicatedStorage4 = game:GetService("ReplicatedStorage")
	local players8 = game:GetService("Players")
	local TweenService = "TweenService"
	local GetService2 = game:GetService(TweenService)
	local FireServer = Instance.new("UnreliableRemoteEvent").FireServer
	TweenService = nil

	local function f445()
		local effectReplicator6 = replicatedStorage4:FindFirstChild("EffectReplicator")
		if effectReplicator6 then
			return (p291(effectReplicator6))
		end
		return nil
	end

	local v1134, v1135, v1136, v1137, v1138, v1139, v1140, v1141
	local v1142 = false
	local v1143 = false
	local v1144 = 0

	local function f446()
		local effectReplicator7 = replicatedStorage4:FindFirstChild("EffectReplicator")
		if not effectReplicator7 then
			return
		end
		local v1145 = p291(effectReplicator7)
		if not v1145 then
			return
		end
		local t768 = t767.getHumanController()
		if not t768 then
			return
		end
		local FindEffect3 = v1145:FindEffect("SprintSpeed")
		if not FindEffect3 then
			return
		end
		local Character11 = players8.LocalPlayer.Character
		if not Character11 then
			return
		end
		local t769 = Character11:FindFirstChild("CharacterHandler")
		if t769 then
			t769 = t769:FindFirstChild("InputClient")
		end
		if not t769 then
			return
		end
		local humanoidRootPart9 = Character11:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart9 then
			return
		end
		local FindFirstChildWhichIsA = Character11:FindFirstChildWhichIsA("Humanoid")
		if not FindFirstChildWhichIsA then
			return
		end
		local torso = Character11:FindFirstChild("Torso")
		if not torso then
			return
		end
		local GroundSensor = t768.GroundSensor
		if not GroundSensor then
			return
		end
		local v1146 = KeyHandling.getRemote("StopDodge")
		if not v1146 then
			return
		end
		local v1147 = t767.getInputData()
		if not v1147 then
			return
		end
		local debris = replicatedStorage4:FindFirstChild("Debris")
		if not debris then
			return
		end
		local v1148 = replicatedStorage4:FindFirstChild("Sounds")
		if v1148 then
			v1148 = v1148:FindFirstChild("Sliding")
		end
		if not v1148 then
			return
		end
		local t770 = replicatedStorage4:FindFirstChild("Modules")
		if t770 then
			t770 = t770:FindFirstChild("VectorMaths")
		end
		if t770 then
			t770 = p291(t770)
		end
		if not t770 then
			return
		end
		local SensedPart = GroundSensor.SensedPart
		if not v1145:HasAny("Swimming", "ClientSwim", "Gliding", "Knocked") then
			if not SensedPart then
				return false
			end
			if SensedPart and SensedPart.CollisionGroup == "Ship" then
				v1145:EnsureEffect("OnShip")
			elseif v1145:HasEffect("OnShip") then
				v1145:RemoveEffectsOfClass("OnShip")
			end
		end
		if v1134.IsPlaying then
			v1134:Stop(0.15)
		end
		if not v1145:HasEffect("Falling") then
			return true
		end
		v1145:RemoveEffectsOfClass("Falling")
		v1145:RemoveEffectsOfClass("ShipJump")
		v1145:RemoveEffectsOfClass("WingDashCooldown")
		FindFirstChildWhichIsA.Jump = false
		v1145:CreateEffect("Landed"):Debris(0.05)
		if v1145:HasEffect("SlideJumping") and not v1145:HasEffect("GravityField") then
			v1145:RemoveEffectsOfClass("SlideJumping")
			if FindEffect3 and 9 <= FindEffect3.Value then
				FindEffect3.Value = FindEffect3.Value - 3
			end
			local LookVector = humanoidRootPart9.CFrame.LookVector
			local slideJump = torso:FindFirstChild("SlideJump")
			if slideJump then
				slideJump:Destroy()
			end
			if v1145:HasEffect("Sprinting") then
				FindFirstChildWhichIsA:LoadAnimation(t769.SlideJumpTransition):Play(nil, 0.65)
			else
				FindFirstChildWhichIsA:LoadAnimation(t769.LandingAnim):Play(nil, 0.65)
			end
			if v1135.IsPlaying and v1145:HasEffect("Equipped") then
				v1135:Stop(0.15)
			end
			v1146:FireServer(v1147, v1145:HasEffect("LightAttack"), true)
			local v1149 = (LookVector * 3).Unit * 50
			if SensedPart and humanoidRootPart9.AssemblyMass < SensedPart.AssemblyMass then
				v1149 = v1149 + t770.getVelocityAtPoint(SensedPart, GroundSensor.HitFrame.Position)
			end
			local v1150 = Instance.new("BodyVelocity")
			v1150.Name = "SlideJump2"
			v1150.Velocity = v1149
			v1150.MaxForce = Vector3.new(80000, 80000, 80000, 0)
			v1150:AddTag("AllowedBM")
			v1150.Parent = torso
			debris:Fire(v1150, 0.2)
			local Clone2 = v1148:Clone()
			Clone2.Parent = humanoidRootPart9
			Clone2:Play()
			debris:Fire(Clone2, 0.25)
			local t771 = GetService2
			local f447 = t771.Create
			local v1151 = TweenInfo.new(0.25)
			local t772 = { Volume = 0 }
			f447(t771, Clone2, v1151, t772):Play()
		end

		local function f448()
			v1145:RemoveEffectsOfClass("WallJumpCD")
			v1145:RemoveEffectsOfClass("BigMomentum")
			task.wait(2)
		end

		task.delay(0.1, f448)
		return true
	end

	local function f449()
		if f446() then
			return
		end
		local effectReplicator8 = replicatedStorage4:FindFirstChild("EffectReplicator")
		if not effectReplicator8 then
			return
		end
		local v1152 = p291(effectReplicator8)
		if not v1152 then
			return
		end
		local Character12 = players8.LocalPlayer.Character
		if not Character12 then
			return
		end
		local humanoidRootPart10 = Character12:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart10 then
			return
		end
		if v1152:HasEffect("OnShip") then
			v1152:RemoveEffectsOfClass("OnShip")
			v1152:EnsureEffect("ShipJump"):Debris(5, true)
		end
		v1152:EnsureEffect("Falling")
		local v1153 = tick()
		local GetEffectEpoch = v1152:GetEffectEpoch("Falling")
		if not GetEffectEpoch then
			GetEffectEpoch = 0
		end
		if v1152:HasAny("DashIt", "Jumped", "UsingAbility", "LightAttack", "Action") or
			0 < humanoidRootPart10.AssemblyLinearVelocity.Y then
			local v1154 = v1134.IsPlaying
			if v1154 then
				v1154 = v1134:Stop(0.1)
			end
			return v1154
		end
		if v1134.IsPlaying then
			return
		end
		if 0.5 < v1153 - GetEffectEpoch and humanoidRootPart10.AssemblyLinearVelocity.Y < 0 then
			v1134.Priority = Enum.AnimationPriority.Movement
			v1134:Play(0.3)
		end
	end

	local function f450()
		local effectReplicator9 = replicatedStorage4:FindFirstChild("EffectReplicator")
		if not effectReplicator9 then
			return
		end
		local v1155 = p291(effectReplicator9)
		if not v1155 then
			return
		end
		local Character13 = players8.LocalPlayer.Character
		if not Character13 then
			return
		end
		if not Character13:FindFirstChild("HumanoidRootPart") then
			return
		end
		local FindFirstChildWhichIsA2 = Character13:FindFirstChildWhichIsA("Humanoid")
		if not FindFirstChildWhichIsA2 then
			return
		end
		if v1155:HasEffect("Swimming") then
			return false
		end
		if FindFirstChildWhichIsA2:GetState() == Enum.HumanoidStateType.Freefall then
			return true
		end
		if v1155:HasEffect("AirBorne") then
			return true
		end
		return false
	end

	local function f451()
		local effectReplicator10 = replicatedStorage4:FindFirstChild("EffectReplicator")
		if not effectReplicator10 then
			return
		end
		local v1156 = p291(effectReplicator10)
		if not v1156 then
			return
		end
		if v1156:HasEffect("Action") then
			return false
		end
		if v1156:HasEffect("NoParkour") then
			return false
		end
		if v1156:HasEffect("Knocked") or v1156:HasEffect("Unconscious") then
			return false
		end
		if v1156:HasEffect("Pinned") or v1156:HasEffect("Carried") then
			return false
		end
		return true
	end

	local function f452(p292, p293)
		local _ = next
		local v1157 = nil
		while true do
			local v1158
			v1157, v1158 = next(p292, v1157)
			if v1157 == nil then
				break
			end
			if v1158 == p293 then
				return true
			end
		end
	end

	local function f453(p294)
		local _ = next
		local v1159 = nil
		while true do
			local v1160
			v1159, v1160 = next(p294, v1159)
			if v1159 == nil then
				break
			end
			if typeof(v1160) ~= "boolean" then
				return false
			end
		end
		return true
	end

	local function f454(p295)
		local v1161 = 0
		local _ = next
		local v1162 = nil
		while true do
			local _
			v1162, _ = next(p295, v1162)
			if v1162 == nil then
				break
			end
			v1161 = v1161 + 1
		end
		return v1161
	end

	local function f455(p296)
		local t773 = {
			Left = true,
			Right = true,
			W = true,
			A = true,
			S = true,
			D = true,
			Thumbstick1 = true,
			C = true,
			f = true,
			H = true,
			Space = true,
			ctrl = true
		}
		local _ = next
		local v1163 = nil
		while true do
			local _
			v1163, _ = next(p296, v1163)
			if v1163 == nil then
				break
			end
			if not t773[v1163] then
				return false
			end
		end
		return true
	end

	function t767.getLastRollMoveDirection()
		local rollFunctionCache = t767.rollFunctionCache
		if not rollFunctionCache then
			return nil
		end
		local _ = next
		local v1164, v1165
		v1165, v1164 = debug.getupvalues(rollFunctionCache)
		local _leave22 = false
		local zero
		while true do
			v1164, zero = next(v1165, v1164)
			if v1164 == nil then
				break
			end
			if typeof(zero) == "Vector3" then
				_leave22 = true
				break
			end
		end
		if not _leave22 then
			zero = nil
		end
		if not zero then
			zero = Vector3.zero
		end
		if zero and typeof(zero) ~= "Vector3" then
			return nil
		end
		return zero
	end

	function t767.getHumanController()
		local _ = next
		local v1166, v1167
		v1167, v1166 = getconnections(runService5.PreSimulation)
		while true do
			local t774
			v1166, t774 = next(v1167, v1166)
			if v1166 == nil then
				break
			end
			local Function3 = t774.Function
			if Function3 and not (iscclosure(Function3) or isexecutorclosure(Function3)) then
				local v1168 = debug.getupvalues(Function3)
				if v1168 then
					local _ = next
					local v1169 = nil
					while true do
						local t775
						v1169, t775 = next(v1168, v1169)
						if v1169 == nil then
							break
						end
						if typeof(t775) == "table" and t775.Jumping ~= nil then
							return t775
						end
					end
				end
			end
		end
		return nil
	end

	function t767.getInputData()
		return TweenService
	end

	function t767.left(p297, p298)
		local effectReplicator11 = replicatedStorage4:FindFirstChild("EffectReplicator")
		if not effectReplicator11 then
			return
		end
		local v1170 = p291(effectReplicator11)
		if not v1170 then
			return
		end
		local Character14 = players8.LocalPlayer.Character
		if not Character14 then
			return
		end
		if not Character14:FindFirstChildWhichIsA("Humanoid") then
			return
		end
		if v1170:HasEffect("InDialogue") then
			return
		end
		local v1171 = t767.getInputData()
		if not v1171 then
			return (Logger.warn("Cannot left click without input data."))
		end
		local v1172 = KeyHandling.getRemote("LeftClick")
		if not v1172 then
			return
		end
		if not (p298 or
			not (v1170:HasEffect("LightAttack") or v1170:HasEffect("CriticalAttack") or
				(v1170:HasEffect("Followup") or v1170:HasEffect("Parried")))) then
			return
		end
		FireServer(v1172, f450(), p297, v1171)
	end

	function t767.amantra(p299)
		local Character15 = players8.LocalPlayer.Character
		if not Character15 then
			return (Logger.warn("Cannot activate mantra without character."))
		end
		if not Character15:FindFirstChild("HumanoidRootPart") then
			return (Logger.warn("Cannot activate mantra without humanoid root part."))
		end
		local characterHandler2 = Character15:FindFirstChild("CharacterHandler")
		if not characterHandler2 then
			return (Logger.warn("Cannot activate mantra without character handler."))
		end
		local requests2 = characterHandler2:FindFirstChild("Requests")
		if not requests2 then
			return (Logger.warn("Cannot activate mantra without requests."))
		end
		local activateMantra = requests2:FindFirstChild("ActivateMantra")
		if not activateMantra then
			return (Logger.warn("Cannot activate mantra without ActivateMantra remote."))
		end
		if not (typeof(p299) == "Instance" and p299:IsA("Tool")) then
			return (Logger.warn("Cannot activate mantra without valid tool."))
		end
		activateMantra:FireServer(p299)
	end

	function t767.crouch()
		local Character16 = players8.LocalPlayer.Character
		if not Character16 then
			return
		end
		local v1173 = Character16:FindFirstChild("CharacterHandler")
		if v1173 then
			v1173 = v1173:FindFirstChild("Requests")
		end
		if not v1173 then
			return
		end
		local serverCrouch = v1173:FindFirstChild("ServerCrouch")
		if not serverCrouch then
			return
		end
		local v1174 = f445()
		if not v1174 then
			return
		end
		local FindFirstChildOfClass7 = Character16:FindFirstChildOfClass("Humanoid")
		if v1139 then
			v1139:Play()
		end
		serverCrouch:FireServer(true)
		v1174:CreateEffect("ClientCrouch")
		v1143 = true
		v1144 = v1144 + 1
		local v1175 = v1144

		local function f456()
			while v1143 and v1144 == v1175 and v1139 do
				if FindFirstChildOfClass7 and
					FindFirstChildOfClass7.MoveDirection.Magnitude < 0.1 then
					v1139:AdjustSpeed(0)
				elseif FindFirstChildOfClass7 then
					v1139:AdjustSpeed(FindFirstChildOfClass7.WalkSpeed / 15.5)
				end
				task.wait()
			end
		end

		task.spawn(f456)
	end

	function t767.uncrouch()
		local Character17 = players8.LocalPlayer.Character
		if not Character17 then
			return
		end
		local v1176 = Character17:FindFirstChild("CharacterHandler")
		if v1176 then
			v1176 = v1176:FindFirstChild("Requests")
		end
		if not v1176 then
			return
		end
		local serverCrouch2 = v1176:FindFirstChild("ServerCrouch")
		if not serverCrouch2 then
			return
		end
		local v1177 = f445()
		if not v1177 then
			return
		end
		v1143 = false
		serverCrouch2:FireServer(false)
		if v1139 then
			v1139:Stop()
		end
		v1177:RemoveEffectsOfClass("ClientCrouch")
	end

	function t767.slide()
		local Character18 = players8.LocalPlayer.Character
		if not Character18 then
			return
		end
		local FindFirstChildOfClass8 = Character18:FindFirstChildOfClass("Humanoid")
		if not FindFirstChildOfClass8 then
			return
		end
		local humanoidRootPart11 = Character18:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart11 then
			return
		end
		local v1178 = KeyHandling.getRemote("ServerSlide")
		if not v1178 then
			return
		end
		local v1179 = f445()
		if not v1179 then
			return
		end
		local characterHashes = replicatedStorage4:FindFirstChild("CharacterHashes")
		if characterHashes then
			characterHashes = p291(characterHashes)
		end
		if characterHashes then
			characterHashes = characterHashes.Snap(Character18)
		end
		local v1180 = FindFirstChildOfClass8.Health / FindFirstChildOfClass8.MaxHealth
		if characterHashes and characterHashes["Endurance Runner"] then
			v1180 = 0.25 + v1180 * 0.75
		end
		local passiveAgility = Character18:FindFirstChild("PassiveAgility")
		passiveAgility = passiveAgility and passiveAgility.Value or 0
		local HasEffect2 = v1179:HasEffect("DangerPvP")
		local v1181
		v1181 = HasEffect2 and 0.4 or HasEffect2
		if not v1181 then
			v1181 = 0.5
		end
		local v1182 = 20 + passiveAgility * v1181 * v1180
		local v1183
		if v1179:HasEffect("ClientDodge") then
			v1183 = HasEffect2 and 3 or HasEffect2
			if not v1183 then
				v1183 = 10
			end
			v1182 = v1182 + v1183
		end
		local v1184, v1185
		if characterHashes then
			local v1186 = characterHashes["Konga's Clutch Ring"]
			local Slick = characterHashes.Slick
			if v1186 then
				v1185 = HasEffect2 and 5 or HasEffect2
				if not v1185 then
					v1185 = 15
				end
				v1182 = v1182 + v1185
			end
			if Slick then
				v1184 = HasEffect2 and 0 or HasEffect2
				if not v1184 then
					v1184 = 15
				end
				v1182 = v1182 + v1184
			end
			if not (v1186 or Slick or not v1179:FindEffect("BigMomentum")) then
				v1182 = v1182 + 15
			end
		end
		if v1179:HasEffect("AirBorne") then
			v1182 = v1182 + 15
		end
		if v1179:HasEffect("SpeedSlide") then
			v1182 = v1182 + 10
		elseif v1179:HasEffect("WardingRadiance") then
			HasEffect2 = HasEffect2 and 7.5 or 15
			v1182 = v1182 + HasEffect2
		end
		v1179:CreateEffect("ClientSlide2"):Debris(60)
		if v1140 then
			v1140:Play()
		end
		v1178:FireServer(true)
		local v1187 = Character18:FindFirstChild("RootCollider")
		if v1187 then
			v1187 = v1187:FindFirstChild("ColliderWeld")
		end
		local v1188 = v1182
		if v1187 then
			v1187.C0 = CFrame.new(0, -1.9, 0)
			v1188 = v1182
		end
		local v1189 = humanoidRootPart11.CFrame.LookVector * v1188
		humanoidRootPart11.AssemblyLinearVelocity = v1189
		local v1190 = Instance.new("BodyVelocity")
		v1190:AddTag("LocalMover")
		v1190.Name = "SlideVel"
		v1190.MaxForce = Vector3.new(100000, 0, 100000)
		v1190.Velocity = v1189
		v1190:AddTag("AllowedBM")
		v1190.Parent = humanoidRootPart11
		v1141 = v1190
		v1142 = true
		local v1191 = characterHashes

		local function f457()
			local v1192
			while v1142 and v1190.Parent do
				task.wait(0.03)
				v1192 = FindFirstChildOfClass8.FloorMaterial == Enum.Material.Ice
				if v1192 then
					local HasEffect3 = v1191
					if HasEffect3 then
						HasEffect3 = v1191["Steady Footing"]
						if not HasEffect3 then
							HasEffect3 = v1179:HasEffect("WardingRadiance")
						end
					end
					v1192 = not HasEffect3
				end
				local v1193 = v1188
				v1192 = v1192 and 0.25 or 1
				v1188 = v1193 - v1192
				if v1188 <= 0 then
					break
				end
				v1190.Velocity = humanoidRootPart11.CFrame.LookVector * v1188
			end
		end

		task.spawn(f457)

		local function f458()
			if v1142 then
				t767.unslide()
			end
		end

		task.delay(3, f458)
	end

	function t767.unslide()
		v1142 = false
		local v1194 = KeyHandling.getRemote("ServerSlideStop")
		if v1194 then
			v1194:FireServer()
		end
		if v1141 and v1141.Parent then
			v1141:Destroy()
			v1141 = nil
		end
		local Character19 = players8.LocalPlayer.Character
		if Character19 then
			local v1195 = Character19:FindFirstChild("RootCollider")
			if v1195 then
				v1195 = v1195:FindFirstChild("ColliderWeld")
			end
			if v1195 then
				v1195.C0 = CFrame.new()
			end
		end
		if v1140 then
			v1140:Stop()
		end
		local v1196 = f445()
		if v1196 then
			v1196:RemoveEffectsOfClass("ClientSlide2")
		end
	end

	function t767.vent()
		local Character20 = players8.LocalPlayer.Character
		if not Character20 then
			return (Logger.warn("Cannot vent without character."))
		end
		if not Character20:FindFirstChild("HumanoidRootPart") then
			return (Logger.warn("Cannot vent without humanoid root part."))
		end
		local characterHandler3 = Character20:FindFirstChild("CharacterHandler")
		if not characterHandler3 then
			return (Logger.warn("Cannot vent without character handler."))
		end
		local requests3 = characterHandler3:FindFirstChild("Requests")
		if not requests3 then
			return (Logger.warn("Cannot vent without requests."))
		end
		local vent = requests3:FindFirstChild("Vent")
		if not vent then
			return (Logger.warn("Cannot vent without vent remote."))
		end
		vent:FireServer()
	end

	t767.dodge = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13)
		return (function(h)
		local O = h[6]
		local S = h[1]
		local Z = h[8]
		local C = h[2]
		local s = h[4]
		local V = h[5]
		local b = h[3]
		local Q = h[0]
		local d = h[10]
		local M = h[7]
		local B = h[13]
		local o = h[9]
		local a = h[12]
		local P = h[11]
		return function(h)
			local K = O.getRemote("Dodge")
			if not K then
				return Q.warn("Cannot dodge without dodge remote.")
			end
			local D = O.getRemote("StopDodge")
			if not D then
				return Q.warn("Cannot dodge without stop dodge remote.")
			end
			local E = M.getInputData()
			if not E then
				return Q.warn("Cannot dodge without input data.")
			end
			local x = C:FindFirstChild("EffectReplicator")
			if not x then
				return Q.warn("Cannot dodge without effect replicator.")
			end
			local X = S(x)
			if not X then
				return Q.warn("Cannot dodge without effect replicator module.")
			end
			if h.direct then
				K:FireServer("roll", nil, nil, false)
				task.wait(0.15)
				return D:FireServer(E, X:HasEffect("LightAttack"), true)
			end
			local x = P.LocalPlayer.Character
			if not x then
				return Q.warn("Cannot dodge without character.")
			end
			local P = x:FindFirstChild("CharacterHandler")
			local J = P and P:FindFirstChild("InputClient")
			if not J then
				return Q.warn("Cannot dodge without input client.")
			end
			local P = x:FindFirstChildWhichIsA("Humanoid")
			if not P then
				return Q.warn("Cannot dodge without humanoid.")
			end
			local Y = x:FindFirstChild("HumanoidRootPart")
			if not Y then
				return Q.warn("Cannot dodge without humanoid root part.")
			end
			local F = O.getRemote("Unblock")
			if not F then
				return Q.warn("Cannot dodge without unblock remote.")
			end
			local O = C:FindFirstChild("Requests")
			local c = O and O:FindFirstChild("ClientEffectDirect")
			if not c then
				return Q.warn("Cannot dodge without ClientEffectDirect remote.")
			end
			local z = C:FindFirstChild("CharacterHashes")
			local W = z and S(z)
			local z = W and W.Snap(x)
			if not z then
				return Q.warn("Cannot dodge without character hash data.")
			end
			local W = C:FindFirstChild("Sounds")
			local k = W and W:FindFirstChild("WindFlash")
			local A = W and W:FindFirstChild("WindFlash2")
			local e = W and W:FindFirstChild("SSlightning")
			local l = W and W:FindFirstChild("WaterDash")
			local w = W and W:FindFirstChild("Flap2")
			local R = W and W:FindFirstChild("AirDodge")
			local i = W and W:FindFirstChild("Roll")
			if not k or not A or not e or not l or not w or not R or not i then
				return Q.warn("Cannot dodge without required sounds.")
			end
			local W = C:FindFirstChild("Assets")
			local L = W and W:FindFirstChild("StaticSpear1")
			local q = W and W:FindFirstChild("StaticSpear2")
			local v = W and W:FindFirstChild("Anims")
			local W = v and v:FindFirstChild("Movement")
			local v = W and W:FindFirstChild("Roll")
			local t = W and W:FindFirstChild("WaterDash")
			local W = v and v:FindFirstChild("ForwardRoll")
			local n = v and v:FindFirstChild("BackRoll")
			local N = v and v:FindFirstChild("RightRoll")
			local I = v and v:FindFirstChild("LeftRoll")
			if not W or not n or not N or not I then
				return Q.warn("Cannot dodge without roll animations.")
			end
			local v = t and t:FindFirstChild("ForwardWaterDash")
			local p = t and t:FindFirstChild("BackWaterDash")
			local H = t and t:FindFirstChild("RightWaterDash")
			local j = t and t:FindFirstChild("LeftWaterDash")
			if not v or not p or not H or not j then
				return Q.warn("Cannot dodge without water dash animations.")
			end
			local t = {[W] = v, [n] = p, [N] = H, [I] = j}
			if not L or not q then
				return Q.warn("Cannot dodge without static spear assets.")
			end
			if not v1134 or not v1135 then
				return Q.warn("Cannot dodge without freefall or slide jump tracks.")
			end
			if not v1136 or not v1137 then
				return Q.warn("Cannot dodge without cancel tracks.")
			end
			local B = M.getHumanController()
			if not B then
				return Q.warn("Cannot dodge without human controller.")
			end
			local M = C:FindFirstChild("Debris")
			if not M then
				return Q.warn("Cannot dodge without Debris service.")
			end
			local v = C:FindFirstChild("Modules")
			local C = v and v:FindFirstChild("VectorMaths")
			local p = C and S(C)
			local C = v and v:FindFirstChild("CollisionUtils")
			local H = C and S(C)
			local C = v and v:FindFirstChild("Checks")
			local v = C and S(C)(X)
			if not p or not H or not v then
				return Q.warn("Cannot dodge without required modules.")
			end
			local S = Y:FindFirstChild("RootAttachment")
			if not S then
				return Q.warn("Cannot dodge without root attachment.")
			end
			local C = X:FindEffect("ClientSwim")
			local Q = not X:HasEffect("WingDashCooldown") and X:HasEffect("Wings")
			local j = X:HasEffect("LightAttack")
			if h.actionRolling then
				j = false
			end
			if X:HasEffect("CarryObject") and not C then
				return
			elseif not h.actionRolling and (X:HasEffect("UsingSpell") or X:HasEffect("CastingSpell")) then
				return
			elseif not d() then
				return
			elseif X:HasEffect("NoAttack") and not X:HasEffect("CanRoll") then
				return
			elseif X:HasEffect("Dodged") or X:HasEffect("Dodge") then
				return
			elseif X:HasEffect("NoRoll") or X:HasEffect("PreventRoll") then
				return
			elseif X:HasEffect("SwimRestrict") and X:HasEffect("Swimming") then
				return
			elseif X:HasEffect("Stun") then
				return
			elseif X:HasEffect("Action") or X:HasEffect("MobileAction") then
				return
			elseif X:HasEffect("Carried") then
				return
			else
				local d = X:FindEffect("PressureForward")
				if j and not d then
					return
				else
					if X:HasEffect("Blocking") then
						F:FireServer()
					end
					if X:HasEffect("ClientSlide") then
						return
					elseif Y:FindFirstChild("GravBV") then
						return
					else
						v1134:Stop(0.3)
						local s = C and "waterdash" or "roll"
						local d = getrenv()._G
						if z.Flashwind and X:HasEffect("Flashcharge") then
							d.Sound(k, Y)
							d.Sound(A, Y)
						end
						local F = false
						if X:HasEffect("PressureForward") or X:HasEffect("GaleDash") or X:HasEffect("Flashcharge") or X:HasEffect("PhantomStep") and not X:HasEffect("PhantomStepDashCD") then
							F = true
							X:CreateEffect("PressureForwarding"):Debris(0.5)
							if z.Flashwind and not X:FindEffect("FlashwindCD") then
								X:CreateEffect("Flashcharge"):Debris(3)
								local A = X:CreateEffect("FlashwindCD")
								A:AddTag("CDName", "Flashwind")
								A:Debris(15)
								local A = x:FindFirstChild("RightHand")
								local j = A and A:FindFirstChild("HandWeapon")
								if not j then
									local A = workspace:FindFirstChild("Thrown")
									local f = A and A:FindFirstChild("Attach_" .. x.Name)
									j = f and f:FindFirstChild("HandWeapon")
								end
								if j then
									d.Emit(L, j, 1, {Duration = 6, Color = Color3.new(0.721569, 1, 0.203922)})
									d.Emit(q, j, 1, {Duration = 6, Color = Color3.new(0.721569, 1, 0.203922)})
									d.Sound(e, j, {Duration = 6})
									d.Sound(k, j, {Duration = 6})
								end
							end
						end
						local A = P.Health / P.MaxHealth
						if z["Endurance Runner"] then
							A = 0.25 + A * 0.75
						end
						local j = 60 + x.PassiveAgility.Value * 0.5 * A
						local f = false
						if z.Lowstride and X:FindEffect("ClientCrouch") then
							j = j + 10
						end
						if z["Rush of Ancients"] and not X:HasEffect("AncientRushCD") and X:FindEffectWithTag("MaxMomentum") then
							f = true
							if A < 0.5 then
								local m = math.clamp(1 - A, 0, 1) * 5 + 3
								local g = X:CreateEffect("AncientRushCD")
								g:AddTag("CDName", "Rush of Ancients")
								g:Debris(m)
							end
							if X:HasEffect("Danger") then
								local m = X:CreateEffect("AncientRushCD")
								m:AddTag("CDName", "Rush of Ancients")
								m:Debris(8)
							end
							j = j + (20 + 15 * A)
						end
						if X:HasEffect("SpinAttack") then
							K:FireServer(s, true)
						else
							K:FireServer(s, nil, nil, f)
						end
						X:CreateEffect("ClientDodge"):Debris(0.3)
						local K = X:CreateEffect("NoRoll")
						K:Debris(2.3)
						local f = 0.2
						if (X:HasEffect("GodSpeed") or X:HasEffect("Overcharged") or X:HasEffect("Flashcharge")) and not X:HasEffect("ClientSwim") then
							f = 0.5
							if z.Flashwind and not X:HasEffect("FlashwindCD") then
								X:CreateEffect("Flashcharge"):Debris(3)
								local m = X:CreateEffect("FlashwindCD")
								m:AddTag("CDName", "Flashwind")
								m:Debris(15)
								local m = x:FindFirstChild("RightHand")
								local g = m and m:FindFirstChild("HandWeapon")
								if not g then
									local m = workspace:FindFirstChild("Thrown")
									local U = m and m:FindFirstChild("Attach_" .. x.Name)
									g = U and U:FindFirstChild("HandWeapon")
								end
								if g then
									d.Emit(L, g, 1, {Duration = 6, Color = Color3.new(0.721569, 1, 0.203922)})
									d.Emit(q, g, 1, {Duration = 6, Color = Color3.new(0.721569, 1, 0.203922)})
									d.Sound(e, g, {Duration = 6})
									d.Sound(k, g, {Duration = 6})
								end
							end
						end
						local k = nil
						local e = Y.CFrame.LookVector
						local L = P.MoveDirection
						if L.Magnitude < 0.1 then
							L = -e
						end
						local q = math.deg((math.acos((math.clamp(L:Dot(e), -1, 1)))))
						if q <= 45 then
							k = W
						elseif q > 45 and q < 135 then
							local W = math.deg((math.acos((math.clamp(L:Dot((Vector3.new(-e.z, 0, e.x))), -1, 1)))))
							if W <= 45 then
								k = N
							elseif W > 135 then
								k = I
							else
								k = n
							end
						else
							k = n
						end
						local W = false
						local e = false
						local q = false
						if Z() and not X:HasEffect("ClientSwim") and not z["Chained Ring"] and not X:HasEffect("GravityField") then
							if k == n then
								q = true
							else
								W = true
								j = 35
								e = true
							end
						end
						if C then
							j = 30 + 10 * A
							W = true
							k = t[k] or k
						end
						if k == n then
							j = j - 10
						end
						if F then
							k = J.PressureSlide
							f = 0.5
						end
						local C = X:HasEffect("ArcSuit") and z["Arc Module: Dash"]
						if C then
							j = j - 5
							k = J.PressureSlide
							f = 0.3
							c:Fire("WindTrails", {char = x, Duration = 0.3})
						end
						if X:HasEffect("ReducedRoll") and not C then
							j = j - 10
						end
						if X:HasEffect("GravityField") then
							W = true
							j = j * 0.2
						end
						if e then
							k = J.AirDash
						end
						local C = P:LoadAnimation(k)
						if F then
							C.Priority = Enum.AnimationPriority.Movement
						end
						local k = 1
						if X:HasEffect("SlowTime") then
							f = 1
							j = 10
							k = 0.5
						elseif X:HasEffect("StopTime") then
							f = 0.1
							j = -100
							k = 0.01
						end
						if not X:HasEffect("SlowDodge") then
							local t = 0
							local n = false
							for N, N in next, X:GetEffectsOfClass("MetalCombo") do
								if N:HasTag("heavyshoulder") then
									n = true
								end
								t = t + N.Value
							end
							if t >= 3 and n then
								X:CreateEffect("SlowDodge"):Debris(1)
							end
						end
						if X:HasEffect("SlowDodge") then
							f = f + 0.1
							k = k * 0.75
							j = math.max(j - 20, 10)
						end
						if not X:HasEffect("GodSpeed") and not X:HasEffect("ClientSwim") then
							if F then
								C:Play(0.1, 0.5, k)
							else
								C:Play(0.1, 1, k)
							end
						end
						local k = X:HasEffect("ArcSuit") and z["Arc Module: Dash"]
						local t = X:CreateEffect("DashIt")
						if s == "waterdash" then
							d.Sound(l, Y)
						elseif e then
							if Q then
								d.Sound(w, Y)
								X:CreateEffect("WingDashCooldown")
							else
								d.Sound(R, Y)
							end
						elseif q then
							d.Sound(R, Y, {PlaybackSpeed = 5})
						elseif not k then
							d.Sound(i, Y)
						end
						if q then
							Y.AssemblyLinearVelocity = Vector3.new()
							c:Fire("GaleLeapDown", {char = x})
						end
						X:RemoveEffectsOfClass("ShipJump")
						X:RemoveEffectsOfClass("ForceSlide")
						local s = nil
						local d = B.GroundSensor
						local l = tick()
						c:Fire("footprintCheck", {char = x, strength = 1.8})
						local w = z.IsScyphozia
						local R = false
						task.spawn(function()
							if e then
								L = workspace.CurrentCamera.CFrame.LookVector
								j = 50 + A * 20
								local i = 1.3
								if Q and not w then
									if v.HorMobilityChain() then
										j = 50 + A * 25
									else
										j = 50 + A * 30
									end
								end
								if w then
									j = j * 0.8
								end
								if X:HasEffect("Carrying") then
									j = j * 0.75
								end
								if X:HasEffect("GravityField") then
									j = j * 0.5
									i = i * 0.5
								end
								local A = Vector3.new(1, 1, 1, 0) * j
								local w = L * A
								if d then
									local q = d.SensedPart
									if q and q.AssemblyMass > Y.AssemblyMass then
										w = w + p.getVelocityAtPoint(q, d.HitFrame.Position)
									end
								end
								Y.AssemblyLinearVelocity = w
								s = Instance.new("BodyVelocity")
								s:AddTag("AllowedBM")
								s.MaxForce = Vector3.new(50000, 50000, 50000, 0)
								s.Velocity = L * A
								s.Name = F and "EasyCancel" or "Mover"
								s.Parent = Y
								M:Fire(s, i)
								c:Fire("WindTrails", {char = x, Duration = i + 0.4})
								if k then
									c:Fire("ArcExhaust", {char = x, dur = 0.6})
								else
									c:Fire("GaleLeap15", {char = x})
								end
								local w = X:CreateEffect("ClientAirDodge")
								while task.wait() do
									if X:HasEffect("MantraCasted") and C.IsPlaying then
										C:Stop()
									end
									local i = X:HasAny("LightAttack", "UsingAbility") and not F or X:HasEffect("UsingSpell")
									if h.actionRolling then
										i = false
									end
									if i or X:HasEffect("Feint") or X:HasEffect("ClientFeint") or X:HasEffect(v193) or X:HasEffect("DodgedFrame") or (h.rollCancel and tick() - l > h.rollCancelDelay) then
										D:FireServer(E, X:HasEffect("LightAttack"), true)
										if z["Death from Above"] or X:HasEffect("RevealBleeding") and z["Float Like a Butterfly"] then
											pcall(function()
												O.ServerAirDashCancel:FireServer()
											end)
										end
										C:Stop()
										if E.A then
											v1136:Play(0.1)
										else
											v1137:Play(0.1)
										end
										M:Fire(s, 0.1)
										s.MaxForce = Vector3.new(100, 0, 100, 0)
										s.Velocity = Vector3.new(0, 0, 0, 0)
										R = true
										break
									else
										if s and s.Parent then
											local O = workspace.CurrentCamera.CFrame.LookVector * A
											local A = workspace:Raycast(Y.Position, -B.Manager.UpDirection * 30, H.vehicleParams)
											if A then
												O = O + p.getVelocityAtPoint(A.Instance, A.Position)
											end
											s.MaxForce = Vector3.new(50000, 50000, 50000, 0)
											if (not Q or F) and O.Y > 0 then
												O = O * Vector3.new(1, 0.5, 1, 0)
											end
											s.Velocity = O
										end
										if f < tick() - l or not s or not s.Parent or not Z() or Y:FindFirstChild("GravBV") then
											break
										end
									end
								end
								w:Remove()
								C:Stop()
								if tick() - l < f then
									X:CreateEffect("ForceSlide", {Debris = 0.3})
									P:LoadAnimation(J.LandingAnim):Play()
									local O = Instance.new("BodyVelocity")
									O:AddTag("AllowedBM")
									O.MaxForce = Vector3.new(50000, 0, 50000, 0)
									O.Velocity = Y.CFrame.LookVector * 60
									O.Parent = Y
									M:Fire(O, 0.2)
								end
							else
								s = Instance.new("LinearVelocity")
								s.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
								s.ForceLimitMode = Enum.ForceLimitMode.PerAxis
								s.RelativeTo = Enum.ActuatorRelativeTo.World
								s.VectorVelocity = L * j
								s.MaxAxesForce = Vector3.new(8000, 8000, 8000, 0)
								s.Attachment0 = S
								s.Name = F and "EasyCancel" or "Mover"
								s:AddTag("AllowedBM")
								s.Parent = S
								M:Fire(s, f)
								L = L * Vector3.new(1, 0, 1, 0)
								local O = s.MaxAxesForce
								local S = L * j
								if d then
									local Q = d.SensedPart
									if Q and Q.AssemblyMass > Y.AssemblyMass then
										S = S + p.getVelocityAtPoint(Q, d.HitFrame.Position)
									end
									S = (CFrame.lookAlong(Vector3.new(0, 0, 0, 0), d.HitNormal, (Vector3.new(0, 0, 1, 0))) * CFrame.Angles(-1.5707963267948966, 0, 0)).Rotation:VectorToWorldSpace(S)
								end
								Y.AssemblyLinearVelocity = S
								s.VectorVelocity = S
								repeat
									task.wait()
									if X:HasEffect("MantraCasted") and C.IsPlaying then
										C:Stop(0)
									end
									if not W and Z() then
										W = true
										j = j - 10
									end
									local S = X:FindEffect("Feint") or X:HasEffect("ClientFeint") or X:HasEffect(v193) or X:HasEffect("Parried") or X:HasEffect("DodgedFrame")
									local Z = X:HasAny("LightAttack", "UsingAbility") and not X:HasEffect("PressureForwarding") or X:HasEffect("CastingSpell") or X:HasEffect("UsingSpell")
									if h.actionRolling then
										Z = false
									end
									local V = (h.rollCancel and tick() - l > h.rollCancelDelay)
									if S or Z or V then
										D:FireServer(E, X:HasEffect("LightAttack"))
										if C.IsPlaying then
											C:Stop(0)
										end
										if (X:FindEffect("Feint") or X:HasEffect("ClientFeint") or V) and not v1136.IsPlaying and not v1137.IsPlaying then
											if E.A then
												v1136:Play(0.1)
											else
												v1137:Play(0.1)
											end
										end
										if S then
											R = true
										else
											R = "mantra"
											break
										end
									end
									if s and s.Parent then
										local h = P.MoveDirection
										if h.Magnitude < 0.1 then
											h = L
										end
										L = h
										if R == true and j >= 30 then
											j = j - 10
										end
										local h = L * j
										O = Vector3.new(8000, 8000, 8000, 0)
										if d then
											local S = d.SensedPart
											if S then
												if S.AssemblyMass > Y.AssemblyMass then
													h = h + p.getVelocityAtPoint(S, d.HitFrame.Position)
												end
												h = (CFrame.lookAlong(Vector3.new(0, 0, 0, 0), d.HitNormal, (Vector3.new(0, 0, 1, 0))) * CFrame.Angles(-1.5707963267948966, 0, 0)).Rotation:VectorToWorldSpace(h)
											else
												O = O * Vector3.new(1, 0, 1, 0)
											end
										end
										if Y.AssemblyLinearVelocity.Unit:Angle(h.Unit) > 0.17453292519943295 then
											O = O * 5
										end
										if workspace:Raycast(Y.Position, Y.AssemblyLinearVelocity.Unit, H.solidParams) then
											O = O * Vector3.new(0.800000011920929, 1, 0.800000011920929, 0)
										end
										s.MaxAxesForce = O
										s.VectorVelocity = h
									end
								until f < tick() - l or not s or not s.Parent or Y:FindFirstChild("GravBV") or X:HasEffect("CancelDodge") or F and X:FindEffect("Parried")
							end
							c:Fire("footprintCheck", {char = x, strength = 1.5})
							if F or k then
								C:Stop()
							end
							if s then
								s:Destroy()
							end
							if R then
								local h = Vector3.new(0, 0, 0, 0)
								local O = d.SensedPart
								if O and O.AssemblyMass > Y.AssemblyMass then
									h = h + p.getVelocityAtPoint(O, d.HitFrame.Position)
								end
								local O = Y.AssemblyLinearVelocity
								Y.AssemblyLinearVelocity = Vector3.new(h.X, O.Y, h.Z)
							end
							local h = 1.3
							if X:HasEffect("RollCancelFatigue") and (X:HasEffect("DownComesTheClaw") or not z["Tap Dancer"]) then
								h = 1.8
							end
							if z["Volt Reflex"] then
								h = 2.22
							end
							if R and not X:HasEffect("RollCancelFatigue") and not X:HasEffect("DownComesTheClaw") and not e then
								X:CreateEffect("RollCancelFatigue"):Debris(h)
								h = 0
							end
							if X:HasEffect("DanceBlade") then
								h = 0
							end
							local O = tick()
							if h > 0 then
								local S = 0
								repeat
									task.wait()
									S = S + 0.1
								until h <= tick() - O or X:HasEffect("DanceBlade") or X:HasEffect("PivotStepRESET")
							end
							t:Remove()
							a()
							K:Remove()
							if X:HasEffect("Overcharge") then
								X:RemoveEffectsOfClass("Overcharge")
							end
						end)
					end
				end
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8,[9]=c9,[10]=c10,[11]=c11,[12]=c12,[13]=c13})
	end)(
		Logger,
		p291,
		replicatedStorage4,
		v1136,
		v1134,
		v193,
		KeyHandling,
		t767,
		f450,
		v1137,
		f451,
		players8,
		f449,
		v1135
	)

	function t767.ejump()
		local effectReplicator12 = replicatedStorage4:FindFirstChild("EffectReplicator")
		if not effectReplicator12 then
			return (Logger.warn("Cannot dodge without effect replicator."))
		end
		local v1197 = p291(effectReplicator12)
		if not v1197 then
			return (Logger.warn("Cannot dodge without effect replicator module."))
		end
		if not v1138 then
			return (Logger.warn("Cannot jump without jump animation track."))
		end
		local Character21 = players8.LocalPlayer.Character
		if not Character21 then
			return (Logger.warn("Cannot jump without character."))
		end
		if not Character21:FindFirstChild("HumanoidRootPart") then
			return (Logger.warn("Cannot jump without humanoid root part."))
		end
		local characterHandler4 = Character21:FindFirstChild("CharacterHandler")
		if not characterHandler4 then
			return (Logger.warn("Cannot jump without character handler."))
		end
		local requests4 = characterHandler4:FindFirstChild("Requests")
		if not requests4 then
			return (Logger.warn("Cannot jump without requests."))
		end
		local jump = requests4:FindFirstChild("Jump")
		if not jump then
			return (Logger.warn("Cannot jump without jump remote."))
		end
		v1197:CreateEffect("Jumped"):Debris(0.1)
		v1138:Play(0.05)
		if v1197:HasEffect("HasWeapon") then
			v1138.Priority = Enum.AnimationPriority.Idle
		else
			v1138.Priority = Enum.AnimationPriority.Movement
		end

		local function f459()
			return 0.4
		end

		local function f460()
			v1138:AdjustSpeed(0.5)
			v1138:Stop(0.1)
		end

		v1133.delay("InputClient_EJump_Track", f459, f460)

		local function f461()
			local v1198 = os.clock()
			while task.wait() and not (0.2 <= os.clock() - v1198) and (v1138 and v1138.IsPlaying) do
				jump:FireServer()
			end
		end

		v1133.spawn("InputClient_EJump_Loop", f461)
	end

	function t767.feint()
		local Character22 = players8.LocalPlayer.Character
		if not Character22 then
			return (Logger.warn("Cannot feint without character."))
		end
		local humanoidRootPart12 = Character22:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart12 then
			return (Logger.warn("Cannot feint without humanoid root part."))
		end
		local characterHandler5 = Character22:FindFirstChild("CharacterHandler")
		if not characterHandler5 then
			return (Logger.warn("Cannot feint without character handler."))
		end
		local requests5 = characterHandler5:FindFirstChild("Requests")
		if not requests5 then
			return (Logger.warn("Cannot feint without requests."))
		end
		local feintRelease = requests5:FindFirstChild("FeintRelease")
		if not feintRelease then
			return (Logger.warn("Cannot feint without feint release remote."))
		end
		local v1199 = t767.getInputData()
		if not v1199 then
			return (Logger.warn("Cannot feint without input data."))
		end
		local v1200 = KeyHandling.getRemote("FeintClick")
		if not v1200 then
			return (Logger.warn("Cannot feint without feint click remote."))
		end
		local effectReplicator13 = replicatedStorage4:FindFirstChild("EffectReplicator")
		if not effectReplicator13 then
			return (Logger.warn("Cannot dodge without effect replicator."))
		end
		local v1201 = p291(effectReplicator13)
		if not v1201 then
			return (Logger.warn("Cannot dodge without effect replicator module."))
		end
		if v1201:HasEffect("ClientDodge") then
			v1201:CreateEffect("ClientFeint"):Debris(0.4)
		end
		if humanoidRootPart12:FindFirstChild("ClientRemove") then
			humanoidRootPart12.ClientRemove:Destroy()
		end
		v1199.Right = true
		v1200:FireServer(v1199)
		feintRelease:FireServer(v1199)
		v1199.Right = false
	end

	function t767.cache(...)
		t767.sprintFunctionCache = nil
		t767.rollFunctionCache = nil
		TweenService = nil
		local _ = next
		local v1202, v1203
		v1203, v1202 = getgc()
		while true do
			local v1204
			v1202, v1204 = next(v1203, v1202)
			if v1202 == nil then
				break
			end
			if typeof(v1204) == "function" and not iscclosure(v1204) and
				not isexecutorclosure(v1204) then
				local name = debug.getinfo(v1204).name
				if name and (name == "Sprint" or name == "Roll") then
					local v1205 = debug.getupvalues(v1204)
					if v1205 and not (#v1205 <= 0) then
						if name == "Sprint" then
							t767.sprintFunctionCache = v1204
							Logger.warn("Sprint function (%s) cache successful.", tostring(v1204))
						end
						if name == "Roll" then
							t767.rollFunctionCache = v1204
							Logger.warn("Roll function (%s) cache successful.", tostring(v1204))
						end
						if t767.sprintFunctionCache and t767.rollFunctionCache then
							break
						end
					end
				end
			end
		end
		local t776 = {}
		local _ = next
		local v1206, v1207
		v1207, v1206 = getconnections(runService5.RenderStepped)
		while true do
			local t777
			v1206, t777 = next(v1207, v1206)
			if v1206 == nil then
				break
			end
			local Function4 = t777.Function
			if Function4 and not iscclosure(Function4) and
				f452(debug.getconstants(Function4), ".lastHBCheck") then
				local v1208 = debug.getupvalues(Function4)
				local _ = next
				local v1209 = nil
				while true do
					local v1210
					v1209, v1210 = next(v1208, v1209)
					if v1209 == nil then
						break
					end
					if typeof(v1210) == "table" and not getrawmetatable(v1210) and f453(v1210) and
						not (1 <= f454(v1210) and not f455(v1210)) then
						t776 = v1210
						break
					end
				end
			end
		end
		TweenService = t776
		local v1211 = replicatedStorage4:FindFirstChild("Assets")
		if v1211 then
			v1211 = v1211:FindFirstChild("Anims")
		end
		if v1211 then
			v1211 = v1211:FindFirstChild("Movement")
		end
		local v1212
		if v1211 then
			v1212 = v1211:FindFirstChild("Roll")
		else
			v1212 = v1211
		end
		local cancelLeft
		if v1212 then
			cancelLeft = v1212:FindFirstChild("CancelLeft")
		else
			cancelLeft = v1212
		end
		if v1212 then
			v1212 = v1212:FindFirstChild("CancelRight")
		end
		local v1213 = players8.LocalPlayer.Character
		local v1214
		if v1213 then
			v1214 = v1213:FindFirstChild("CharacterHandler")
		else
			v1214 = v1213
		end
		if v1214 then
			v1214 = v1214:FindFirstChild("InputClient")
		end
		local freefallAnim
		if v1214 then
			freefallAnim = v1214:FindFirstChild("FreefallAnim")
		else
			freefallAnim = v1214
		end
		if v1213 then
			v1213 = v1213:FindFirstChildOfClass("Humanoid")
		end
		local slideJump2
		if v1214 then
			slideJump2 = v1214:FindFirstChild("SlideJump")
		else
			slideJump2 = v1214
		end
		if v1214 then
			v1214 = v1214:FindFirstChild("Jump")
		end
		local crouch
		if v1211 then
			crouch = v1211:FindFirstChild("Crouch")
		else
			crouch = v1211
		end
		if v1211 then
			v1211 = v1211:FindFirstChild("Groundslide")
		end
		if not (slideJump2 and v1214 and (v1213 and cancelLeft) and (v1212 and freefallAnim)) then
			return false
		end
		v1135 = v1213:LoadAnimation(slideJump2)
		v1134 = v1213:LoadAnimation(freefallAnim)
		v1136 = v1213:LoadAnimation(cancelLeft)
		v1137 = v1213:LoadAnimation(v1212)
		v1138 = v1213:LoadAnimation(v1214)
		if crouch then
			v1139 = v1213:LoadAnimation(crouch)
		end
		if v1211 then
			v1140 = v1213:LoadAnimation(v1211)
		end
		local v1215
		v1215 = not (t767.sprintFunctionCache == nil)
		if v1215 then
			v1215 = not (t767.rollFunctionCache == nil)
		end
		if v1215 then
			v1215 = not (TweenService == nil)
		end
		return v1215
	end

	local function f462()
		t767.sprintFunctionCache = nil
		t767.rollFunctionCache = nil
		TweenService = nil
		v1134 = nil
		v1135 = nil
		v1136 = nil
		v1137 = nil
		v1138 = nil
		v1139 = nil
		v1140 = nil
		if v1141 and v1141.Parent then
			v1141:Destroy()
		end
		v1141 = nil
		v1142 = false
		v1143 = false
		t767.ensureCache() -- FIX: nothing repopulated these after the reset
	end

	-- FIX: sprint/roll/input data are only ever populated by the tostring hook in Game/Hooking,
	-- which does not reliably fire. Without them QueuedBlocking.invoke bails with
	-- "Missing important data" and auto-defense never blocks. Retry until the character's
	-- control script has produced the Sprint/Roll closures.
	function t767.ensureCache()
		t767._cacheGen = (t767._cacheGen or 0) + 1
		local gen = t767._cacheGen
		task.spawn(function()
			for _ = 1, 40 do
				if t767._cacheGen ~= gen then
					return
				end
				if t767.sprintFunctionCache and t767.rollFunctionCache and t767.getInputData() then
					return
				end
				pcall(t767.cache)
				task.wait(0.5)
			end
		end)
	end

	players8.LocalPlayer.CharacterAdded:Connect(f462)
	t767.ensureCache()
	return t767
