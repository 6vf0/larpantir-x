		local PartTiming21 = getfenv().PartTiming
		local Defense21 = getfenv().Defense
		local v3399 = getfenv().Action
		local TaskSpawner4 = getfenv().TaskSpawner
		local Latency28 = getfenv().Latency
		local players31 = game:GetService("Players")

		local function f1061(p925)
			local v3400 = players31.LocalPlayer
			if v3400 then
				v3400 = players31.LocalPlayer.Character
			end
			if not v3400 then
				return false
			end
			local humanoidRootPart40 = v3400:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart40 then
				return false
			end
			local v3401
			v3401 = p925.CFrame.UpVector:Dot((humanoidRootPart40.Position - p925.Position).Unit) < -0.75
			return v3401
		end

		local function f1062(p926, p927)
			local part3 = p926.part
			if not part3 then
				return
			end
			if not part3.Name:match("ParaHook") then
				return
			end
			local v3402 = false
			local v3403 = os.clock()
			while os.clock() - v3403 < 1 do
				if not part3.Parent then
					return
				end
				if f1061(part3) then
					v3402 = true
					break
				end
				task.wait()
			end
			if not v3402 then
				return
			end
			local v3404 = os.clock()
			if p926:distance(part3) <= 100 then
				local v3405 = v3404 - v3403

				local function f1063()
					task.wait(math.max(0, 1.35 - Latency28.rtt() - v3405))
					local v3406 = v3399.new()
					v3406._when = 0
					v3406._type = v193
					v3406.ihbc = true
					v3406.name = "Parasol Tendril Close Parry"
					p926:action(p927, v3406)
				end

				TaskSpawner4.spawn("ParasolTendrilClose", f1063)
				return
			end
			local v3407 = v3399.new()
			v3407._when = 0
			v3407._type = v193
			v3407.ihbc = true
			v3407.name = "Parasol Tendril Parry"
			local t4406 = PartTiming21.new()
			t4406.uhc = true
			t4406.duih = true
			t4406.fhb = false
			t4406.name = "Parasol Tendril"
			t4406.hitbox = Vector3.new(25, 200, 25)
			t4406.actions:push(v3407)
			t4406.cbm = true
			Defense21.cdpo(part3, t4406)
		end

		return f1062
	
