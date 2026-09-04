		local v3499 = getfenv().Action
		local Timing5 = getfenv().Timing
		local PartTiming24 = getfenv().PartTiming
		local Defense24 = getfenv().Defense
		local Latency32 = getfenv().Latency

		local function f1097(p977, p978)
			local distance38 = p977:distance(p977.entity)

			local function f1098()
				local workspace2 = workspace
				local thrown8 = workspace2:FindFirstChild("Thrown")
				local v3500 = workspace2
				if not thrown8 then
					return
				end
				v3500 = nil

				local function f1099(p979)
					if p979.Name ~= "BoltModel" then
						return
					end
					if v3500 then
						return
					end
					local endPart = p979:WaitForChild("End", 1)
					if not (endPart and endPart:IsA("BasePart")) then
						return
					end
					local t4425 = game:GetService("Players").LocalPlayer.Character
					if t4425 then
						t4425 = game:GetService("Players").LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					end
					if not t4425 then
						return
					end
					if 50 < (endPart.Position - t4425.Position).Magnitude then
						return
					end
					v3500 = endPart
				end

				local Connect8 = thrown8.ChildAdded:Connect(f1099)
				repeat
					task.wait()
				until v3500
				Connect8:Disconnect()
				local v3501 = v3499.new()
				v3501._when = 600
				v3501._type = v193
				v3501.name = string.format("(%.2f) Rising Thunder Bolt", distance38)
				local pt = PartTiming24.new()
				pt.uhc = true
				pt.duih = true
				pt.fhb = true
				pt.name = "BoltEnd"
				pt.hitbox = Vector3.new(30, 50, 30)
				pt.actions:push(v3501)
				pt.cbm = true
				Defense24.cdpo(v3500, pt)
			end

			task.spawn(f1098)
			local v3502 = Timing5.new()
			v3502.hitbox = Vector3.new(15, 15, 15)
			v3502.fhb = true
			local v3503 = v3499.new()
			v3503._when = 450 + distance38
			v3503._type = v193
			v3503.hitbox = Vector3.new(15, 15, 15)
			v3503.name = string.format("(%.2f) Rising Thunder Scout Parry", distance38)
			p977:action(v3502, v3503)
			task.wait(math.max(0.42 - Latency32.rtt(), 0))
			p978.fhb = true
			p978.hitbox = Vector3.new(20, 20, 20)
			p978.bp = true
			p978.bpd = 0.2
			p978.bpw = 0.3
			local v3504 = v3499.new()
			v3504._when = 250
			v3504._type = v193
			v3504.hitbox = Vector3.new(20, 20, 20)
			v3504.name = string.format("(%.2f) Rising Thunder Timing", distance38)
			return (p977:action(p978, v3504))
		end

		return f1097
	
