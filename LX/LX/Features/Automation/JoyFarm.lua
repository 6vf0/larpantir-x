	local t824 = {}
	local v1337 = p371("Game/AntiAFK")
	local v1338 = p371("Utility/Finder")
	local t825 = p371("Utility/FiniteState")
	local t826 = p371("Utility/FiniteStateMachine")
	local v1339 = p371("Game/InputClient")
	local v1340 = p371("Game/Latency")
	local Maid = p371("Utility/Maid")
	local v1341 = p371("Utility/Table")
	local TaskSpawner = p371("Utility/TaskSpawner")
	local v1343 = p371("Features/Game/Tweening")
	local v1344 = Maid.new()
	local game7 = game
	local v1345 = game7
	local ReplicatedStorage = "ReplicatedStorage"
	local v1346 = game7.GetService(v1345, ReplicatedStorage)
	v1345 = nil
	ReplicatedStorage = nil
	local v1347 = CFrame.new(0, 30, 0)
	local v1348 = table.create(4)
	local t828 = { pos = Vector3.new(-16837.07, 50.97, 12143.41), radius = 20 }
	local t829 = { pos = Vector3.new(-16848.69, 50.87, 12182.7), radius = 10 }
	local t830 = { pos = Vector3.new(-16849.81, 56.64, 12104.16), radius = 10 }
	local t831 = { pos = Vector3.new(-16752.79, 53.05, 12054.92), radius = 10 }
	v1348[1] = t828
	v1348[2] = t829
	v1348[3] = t830
	v1348[4] = t831

	local function f506(p372)
		local getMouse = v1346:WaitForChild("Requests"):WaitForChild("GetMouse")
		if not v1345 then
			v1345 = getcallbackvalue(getMouse, "OnClientInvoke")
		end

		function getMouse.OnClientInvoke()
			local CurrentCamera2 = workspace.CurrentCamera
			local t832 = p372.CFrame + p372.AssemblyLinearVelocity * (0.25 + v1340.rtt())
			local WorldToViewportPoint = CurrentCamera2:WorldToViewportPoint(t832.Position)
			local ViewportPointToRay = CurrentCamera2:ViewportPointToRay(
				WorldToViewportPoint.X,
				WorldToViewportPoint.Y
			)
			local t833 = {
				Hit = t832,
				Target = p372,
				UnitRay = ViewportPointToRay,
				X = WorldToViewportPoint.X,
				Y = WorldToViewportPoint.Y
			}
			return t833
		end
	end

	local function f507()
		local _ = next
		local v1349 = v1348
		local v1350 = nil
		while true do
			local t834
			v1350, t834 = next(v1349, v1350)
			if v1350 == nil then
				break
			end
			local v1351 = v1338.enear(t834.pos, t834.radius)
			if v1351 then
				local humanoidRootPart13 = v1351:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart13 then
					f506(humanoidRootPart13)
					v1339.left(humanoidRootPart13.CFrame, true)
					return true
				end
			end
		end
		return false
	end

	local function f508()
		local t835 = v1338.geir(300, true)
		if not t835 then
			return true
		end
		local t836 = ReplicatedStorage
		if not t836 then
			t836 = t835[1]
		end
		if not t836 then
			return true
		end
		if not t836.Parent then
			return false
		end
		local humanoidRootPart14 = t836:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart14 then
			return false
		end
		local humanoid = t836:FindFirstChild("Humanoid")
		if not humanoid then
			return false
		end
		if humanoid.Health <= 0 then
			return false
		end
		ReplicatedStorage = t836
		local Position3 = (humanoidRootPart14.CFrame * v1347).Position
		local v1352 = CFrame.lookAt(Position3, humanoidRootPart14.Position)
		v1343.stop("JoyFarm_TweenAboveShrine")
		v1343.goal("JoyFarm_TweenToTarget", v1352, false)
		f506(humanoidRootPart14)
		v1339.left(humanoidRootPart14.CFrame, true)
		return true
	end

	local function f509(_, p373)
		local v1353 = v1338.wshrine()
		local interactPrompt2 = v1353:WaitForChild("InteractPrompt")
		v1343.goal("JoyFarm_TweenToShrine", v1353:GetPivot(), false)
		while task.wait() do
			fireproximityprompt(interactPrompt2)

			local function f510(p374, _)
				return (p374:lower():match("wave 1"))
			end

			if v1341.find(v1338.sprompts(), f510) then
				break
			end
		end
		return (p373:transition("Attack"))
	end

	local function f511()
		v1343.stop("JoyFarm_TweenToShrine")
	end

	local v1354 = t825.new("Idle", f509, f511)

	local function f512(_, p375)
		while task.wait() do
			local function f513(p376, _)
				return (p376:lower():match("final wave cleared"))
			end

			if v1341.find(v1338.sprompts(), f513) then
				return (p375:transition("Idle"))
			end
			local v1355 = v1338.wshrine()
			v1343.goal("JoyFarm_TweenAboveShrine", v1355:GetPivot() * v1347, false)
			v1343.stop("JoyFarm_TweenToTarget")
			if not (f507() or f508()) then
				ReplicatedStorage = nil
			end
		end
	end

	local function f514()
		v1343.stop("JoyFarm_TweenAboveShrine")
		v1343.stop("JoyFarm_TweenToTarget")
		local getMouse2 = v1346:WaitForChild("Requests"):WaitForChild("GetMouse")
		if v1345 then
			getMouse2.OnClientInvoke = v1345
		end
	end

	local v1356 = t825.new("Attack", f512, f514)
	local new5 = t826.new
	local t837 = { v1354, v1356 }
	local v1357 = new5(t837, "Idle")

	function t824.start()
		v1337.start("JoyFarm")
		v1344:add(TaskSpawner.spawn("JoyFarm_StateMachineStart", v1357.start, v1357))
	end

	function t824.stop()
		v1337.stop("JoyFarm")
		v1357:stop()
		v1344:clean()
	end

	return t824
