		local Action83 = getfenv().Action
		local Timing3 = getfenv().Timing
		local Latency22 = getfenv().Latency

		local function f1026(p871, p872)
			local humanoid4 = p871.entity:FindFirstChild("Humanoid")
			if not humanoid4 then
				return
			end
			if not humanoid4:FindFirstChild("Animator") then
				return
			end
			task.wait(0.4 - Latency22.rtt())
			if p871:distance(p871.entity) <= 10 then
				local v3315 = Timing3.new()
				v3315.fhb = true
				v3315.duih = false
				v3315.rpue = false
				v3315.name = "IceLunge"
				v3315.cbm = true
				local v3316 = Action83.new()
				v3316._when = 0
				v3316._type = v193
				v3316.ihbc = true
				v3316.name = "Ice Lunge Close"
				return (p871:action(v3315, v3316))
			end
			local v3317 = os.clock()
			p872.fhb = true
			p872.duih = true
			p872.rpue = false
			p872.hitbox = Vector3.new(10, 10, 20)

			local function f1027()
				local v3318
				v3318 = 2 <= os.clock() - v3317
				return v3318
			end

			p871:hook("stopped", f1027)
			local v3319 = Action83.new()
			v3319._when = 0
			v3319._type = v193
			v3319.hitbox = Vector3.new(10, 10, 20)
			v3319.name = "Ice Lunge Far"
			p871:action(p872, v3319)
		end

		return f1026
	
