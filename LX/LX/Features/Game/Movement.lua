	local restrictedMovementPlaceId = 6832944305
	local Configuration = p1483("Utility/Configuration")
	local Maid = p1483("Utility/Maid")
	local OriginalStoreManager = p1483("Utility/OriginalStoreManager")
	local v5089 = Maid.new()
	local players63 = game:GetService("Players")
	local replicatedStorage25 = game:GetService("ReplicatedStorage")

	local function f1734()
		local t4904 = {}
		p1483("Utility/ControlModule")
		local v5090 = p1483("Utility/Finder")
		p1483("Utility/InstanceWrapper")
		local Logger = p1483("Utility/Logger")
		local OriginalStore = p1483("Utility/OriginalStore")
		local Signal = p1483("Utility/Signal")
		local v5092 = p1483("Features/Game/Tweening")
		local runService24 = game:GetService("RunService")
		local userInputService6 = game:GetService("UserInputService")
		local mark32 = v5089:mark(OriginalStore.new())
		local mark33 = v5089:mark(OriginalStoreManager.new())
		local mark34 = v5089:mark(OriginalStoreManager.new())
		local v5093 = Signal.new(runService24.PreSimulation)
		local new24 = Signal.new
		local Heartbeat = runService24.Heartbeat
		local v5094 = new24(Heartbeat)
		Heartbeat = nil
		local v5095 = nil
		local v5096 = Vector3.new(10000000000, 10000000000, 10000000000)
		local function isRestrictedMovementPlace()
			return game.PlaceId == restrictedMovementPlaceId
				and Configuration.expectToggleValue("DisableMovementExploitsInPlace") == true
		end

		local function f1735(p1484)
			if v5095 and v5095.Parent == p1484 then
				return v5095
			end
			if v5095 then
				v5095:Destroy()
			end
			local v5097 = Instance.new("BodyVelocity")
			v5097:AddTag("AllowedBM")
			v5097.Name = "RollCancel2"
			v5097.P = 20000
			v5097.MaxForce = v5096
			v5097.Parent = p1484
			v5095 = v5097
			return v5097
		end

		local function f1736()
			if v5095 then
				v5095:Destroy()
				v5095 = nil
			end
		end

		local function f1737(p1485, p1486, p1487)
			local controllerManager = p1487:FindFirstChild("ControllerManager")
			if not controllerManager then
				return
			end
			local airController = controllerManager:FindFirstChild("AirController")
			if not airController then
				return
			end
			controllerManager.ActiveController = airController
			local v5098 = Configuration.expectOptionValue("FlightSpeed")
			local torso2 = p1487:FindFirstChild("Torso")
			if 500 < v5098 and torso2 and not torso2:FindFirstChild("Bone") then
				v5098 = 5000
			end
			local CurrentCamera6 = workspace.CurrentCamera
			if not CurrentCamera6 then
				return
			end
			local Unit9 = CurrentCamera6.CFrame.LookVector.Unit
			local zero2 = Vector3.zero
			if userInputService6:IsKeyDown(Enum.KeyCode.Space) then
				zero2 = zero2 + Vector3.new(0, 1, 0)
			elseif userInputService6:IsKeyDown(Enum.KeyCode.LeftControl) then
				zero2 = zero2 + Vector3.new(0, -1, 0)
			end
			if 0.001 < p1486.MoveDirection.Magnitude then
				if userInputService6:IsKeyDown(Enum.KeyCode.W) then
					zero2 = zero2 + Unit9
				end
				if userInputService6:IsKeyDown(Enum.KeyCode.S) then
					zero2 = zero2 - Unit9
				end
				if userInputService6:IsKeyDown(Enum.KeyCode.D) then
					zero2 = zero2 + Vector3.new(-Unit9.Z, 0, Unit9.X)
				end
				if userInputService6:IsKeyDown(Enum.KeyCode.A) then
					zero2 = zero2 + Vector3.new(Unit9.Z, 0, -Unit9.X)
				end
			end
			local v5099
			v5099 = 0 < zero2.Magnitude
			if v5099 then
				zero2 = zero2.Unit * v5098
			end
			local t4907 = p1487:FindFirstChild("Head")
			if t4907 then
				t4907 = p1487.Head:FindFirstChild("BodyPosition")
			end
			if t4907 then
				p1485.CFrame = CFrame.new(t4907.Position, Vector3.zero)
				t4907:Destroy()
			end
			if v5099 then
				p1485.Velocity = zero2
				p1485.AssemblyLinearVelocity = zero2
			else
				local AssemblyLinearVelocity3 = p1485.AssemblyLinearVelocity
				if AssemblyLinearVelocity3.Y ~= 0 then
					p1485.AssemblyLinearVelocity = Vector3.new(
						AssemblyLinearVelocity3.X,
						0,
						AssemblyLinearVelocity3.Z
					)
				end
			end
			local v5100 = f1735(p1485)
			v5100.Velocity = zero2
			v5100.MaxForce = v5096
		end

		local function f1738(p1488, _)
			local effectReplicator34 = replicatedStorage25:FindFirstChild("EffectReplicator")
			if not effectReplicator34 then
				return
			end
			local controllerManager2 = p1488:FindFirstChild("ControllerManager")
			if not controllerManager2 then
				return
			end
			local airController2 = controllerManager2:FindFirstChild("AirController")
			if not airController2 then
				return
			end
			local groundController = controllerManager2:FindFirstChild("GroundController")
			if not groundController then
				return
			end
			if Configuration.expectToggleValue("Flight") then
				controllerManager2.ActiveController = airController2
			else
				controllerManager2.ActiveController = groundController
			end
			local FindEffect14 = p1483(effectReplicator34):FindEffect("Knocked")
			if FindEffect14 then
				FindEffect14 = Configuration.expectToggleValue("NoClipCollisionsKnocked")
			end
			if v5092.active then
				FindEffect14 = false
			end
			local v5101, v5102, f1739
			f1739, v5102, v5101 = pairs(p1488:GetDescendants())
			local get, get2
			while true do
				local v5103
				v5101, v5103 = f1739(v5102, v5101)
				if v5101 == nil then
					break
				end
				if v5103:IsA("BasePart") then
					local t4908 = mark33
					local add4 = t4908.add
					if FindEffect14 then
						get2 = mark33:get(v5103):get()
					else
						get2 = FindEffect14
					end
					if not get2 then
						get2 = false
					end
					add4(t4908, v5103, "CanCollide", get2)
					local bone = v5103:FindFirstChild("Bone")
					if bone then
						local v5104 = bone

						local function f1740()
							local v5105
							v5105 = not (v5104.CanCollide == nil)
							return v5105
						end

						local v5106, v5107
						v5107, v5106 = pcall(f1740)
						if v5107 and v5106 then
							local t4909 = mark33
							local add5 = t4909.add
							if FindEffect14 then
								get = mark33:get(bone):get()
							else
								get = FindEffect14
							end
							if not get then
								get = false
							end
							add5(t4909, bone, "CanCollide", get)
						end
					end
				end
			end
			if FindEffect14 or not Configuration.expectToggleValue("Flight") then
				mark34:restore()
			else
				local v5108 = p1488:FindFirstChild("HumanoidRootPart")
				if v5108 then
					v5108 = v5108:FindFirstChild("GroundSensor")
				end
				if v5108 and v5108:IsA("ControllerPartSensor") then
					mark34:add(v5108, "SearchDistance", 0)
				end
				local groundSensor = controllerManager2:FindFirstChild("GroundSensor")
				if groundSensor and groundSensor:IsA("ControllerPartSensor") then
					mark34:add(groundSensor, "SearchDistance", 0)
				end
			end
		end

		local function f1741(p1489, p1490)
			if Configuration.expectToggleValue("Flight") then
				return
			end
			p1489.AssemblyLinearVelocity = p1489.AssemblyLinearVelocity * Vector3.new(0, 1, 0)
			local MoveDirection = p1490.MoveDirection
			if MoveDirection.Magnitude <= 0.001 then
				return
			end
			p1489.AssemblyLinearVelocity = p1489.AssemblyLinearVelocity + MoveDirection.Unit * Configuration.expectOptionValue("SpeedhackSpeed")
		end

		local function f1742(p1491, p1492, p1493)
			if Configuration.expectToggleValue("Flight") then
				return
			end
			local MoveDirection2 = p1492.MoveDirection
			if not (MoveDirection2 and not (MoveDirection2.Magnitude <= 0.001)) then
				return
			end
			if Configuration.expectToggleValue("LegitTimer") then
				local effectReplicator35 = replicatedStorage25:FindFirstChild("EffectReplicator")
				if effectReplicator35 then
					effectReplicator35 = p1483(effectReplicator35)
				end
				if effectReplicator35 and effectReplicator35:FindEffect("Stun") then
					return
				end
			end
			local v5109 = Configuration.expectOptionValue("CFrameSpeedMultiplier")
			p1491.CFrame = p1491.CFrame + MoveDirection2 * (v5109 * p1493)
		end

		local function f1743(p1494)
			if Configuration.expectToggleValue("Flight") then
				return
			end
			if not userInputService6:IsKeyDown(Enum.KeyCode.Space) then
				return
			end
			p1494.AssemblyLinearVelocity = p1494.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
			p1494.AssemblyLinearVelocity = p1494.AssemblyLinearVelocity + Vector3.new(
				0,
				Configuration.expectOptionValue("InfiniteJumpBoost"),
				0
			)
		end

		local function f1744()
			local effectReplicator36 = replicatedStorage25:FindFirstChild("EffectReplicator")
			if effectReplicator36 then
				effectReplicator36 = p1483(effectReplicator36)
			end
			if not effectReplicator36 then
				return
			end
			local FindEffect15 = effectReplicator36:FindEffect("ForceMomentum")
			if not FindEffect15 then
				return (effectReplicator36:CreateEffect("ForceMomentum"))
			end
			if FindEffect15.Value ~= 10 then
				FindEffect15.Value = 10
			end
			local t4910 = Configuration.expectOptionValue("ActiveSpoofers")
			if not t4910 then
				t4910 = {}
			end
			FindEffect15.Disabled = not t4910["Max Momentum"]
		end

		local function f1745(p1495)
			local passiveAgility2 = p1495:FindFirstChild("PassiveAgility")
			if not passiveAgility2 then
				return
			end
			local Value13 = 8 + Options.AgilitySpoof.Value / 10 * 2
			if Toggles.BoostAgilityDirectly.Value then
				Value13 = Options.AgilitySpoof.Value
			end
			mark32:set(passiveAgility2, "Value", Value13)
		end

		local function f1746()
			local t4911 = v5090.geir(300, Configuration.expectToggleValue("AttachIgnorePlayers"))
			if not t4911 then
				return true
			end
			local t4912 = Configuration.expectToggleValue("StickyAttach") and Heartbeat or t4911[1]
			if not t4912 then
				return true
			end
			if not t4912.Parent then
				return false
			end
			local humanoidRootPart68 = t4912:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart68 then
				return false
			end
			local humanoid10 = t4912:FindFirstChild("Humanoid")
			if not humanoid10 then
				return false
			end
			if humanoid10.Health <= 0 then
				return false
			end
			local v5110 = Heartbeat
			if not v5110 then
				v5110 = t4912
			end
			Heartbeat = v5110
			local v5111 = CFrame.new(
				0,
				Configuration.expectOptionValue("HeightOffset"),
				Configuration.expectOptionValue("BackOffset")
			)
			local Position20 = (humanoidRootPart68.CFrame * v5111).Position
			local v5112 = CFrame.lookAt(Position20, humanoidRootPart68.Position)
			v5092.goal("TweenToBack", v5112, false)
			return true
		end

		local v5113 = 0

		function shared.LarpantirX_BustMovementCache()
			v5113 = 0
		end

		local function f1747(p1496)
			local restrictedMovement = isRestrictedMovementPlace()
			if restrictedMovement then
				if Toggles and Toggles.Speedhack and Toggles.Speedhack.Value then
					Toggles.Speedhack:SetValue(false)
				end
				if Toggles and Toggles.Flight and Toggles.Flight.Value then
					Toggles.Flight:SetValue(false)
				end
				if Toggles and Toggles.NoClip and Toggles.NoClip.Value then
					Toggles.NoClip:SetValue(false)
				end
				f1736()
				mark33:restore()
				mark34:restore()
			end
			local Character51 = players63.LocalPlayer.Character
			if not Character51 then
				return
			end
			local humanoidRootPart69 = Character51:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart69 then
				return
			end
			local humanoid11 = Character51:FindFirstChild("Humanoid")
			if not humanoid11 then
				return
			end
			if not (Configuration.expectToggleValue("TweenToBack") and f1746()) then
				Heartbeat = nil
			end
			if Configuration.expectToggleValue("AgilitySpoof") then
				f1745(Character51)
			else
				mark32:restore()
			end
			local t4913 = Configuration.expectOptionValue("ActiveSpoofers")
			if not t4913 then
				t4913 = {}
			end
			if t4913["Max Momentum"] then
				f1744()
			end
			if not restrictedMovement and (v5092.active or Configuration.expectToggleValue("NoClip")) then
				f1738(Character51, humanoidRootPart69)
			else
				mark33:restore()
				mark34:restore()
			end
			if v5092.active then
				return
			end
			if not restrictedMovement and Configuration.expectToggleValue("Flight") then
				f1737(humanoidRootPart69, humanoid11, Character51)
			else
				f1736()
			end
			if not restrictedMovement and Configuration.expectToggleValue("Speedhack") then
				f1741(humanoidRootPart69, humanoid11)
			end
			if Configuration.expectToggleValue("CFrameSpeed") then
				f1742(humanoidRootPart69, humanoid11, p1496)
			end
			if Configuration.expectToggleValue("InfiniteJump") then
				f1743(humanoidRootPart69)
			end
		end

		function t4904.init()
			v5089:add(v5093:connect("Movement_PreSimulation", f1747))
			v5089:add(v5094:connect("Movement_Heartbeat", v5092.update))
			Logger.warn("Movement initialized.")
		end

		function t4904.detach()
			f1736()
			v5089:clean()
			Logger.warn("Movement detached.")
		end

		return t4904
	end

	return (f1734())
