		local v3591 = getfenv().Action
		local Waiter4 = getfenv().Waiter
		local Timing7 = getfenv().Timing
		local Latency36 = getfenv().Latency

		local function f1144(p1023, p1024)
			local humanoid7 = p1023.entity:FindFirstChild("Humanoid")
			if not humanoid7 then
				return
			end
			local animator4 = humanoid7:FindFirstChild("Animator")
			if not animator4 then
				return
			end
			task.wait(0.35 - Latency36.rtt())
			if p1023:distance(p1023.entity) <= 10 then
				local v3592 = Timing7.new()
				v3592.fhb = true
				v3592.duih = false
				v3592.rpue = false
				v3592.name = "ShoulderBashWindup"
				v3592.cbm = true
				local v3593 = v3591.new()
				v3593._when = 0
				v3593._type = v193
				v3593.ihbc = true
				v3593.name = "Shoulder Bash Close"
				return (p1023:action(v3592, v3593))
			end
			local v3594 = Waiter4.fet("rbxassetid://9400896040", animator4)
			if not v3594 then
				return
			end
			p1024.fhb = true
			p1024.duih = true
			p1024.rpue = false
			p1024.hitbox = Vector3.new(10, 10, 18)

			local function f1145()
				return not v3594.IsPlaying
			end

			p1023:hook("stopped", f1145)
			local v3595 = v3591.new()
			v3595._when = 0
			v3595._type = v193
			v3595.hitbox = Vector3.new(10, 10, 18)
			v3595.name = "Shoulder Bash Far"
			p1023:action(p1024, v3595)
		end

		return f1144
	
