		local PartTiming22 = getfenv().PartTiming
		local v3430 = getfenv().Action
		local ProjectileTracker16 = getfenv().ProjectileTracker
		local Defense22 = getfenv().Defense
		local Latency29 = getfenv().Latency

		local function f1074(p947, p948)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1075(p949)
				return (p949.Name:match("PumpkinProjectile"))
			end

			local v3431 = ProjectileTracker16.new(f1075)
			task.wait(0.5 - Latency29.rtt())
			if p947:distance(p947.entity) <= 20 then
				local v3432 = v3430.new()
				v3432._type = v193
				v3432._when = 0
				v3432.name = "Pumpkin Throw Close Timing"
				v3432.ihbc = true
				return (p947:action(p948, v3432))
			end
			local v3433 = v3430.new()
			v3433._when = 0
			v3433._type = v193
			v3433.name = "Pumpkin Throw Part"
			local pt = PartTiming22.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = false
			pt.name = "PumpinProjectile"
			pt.hitbox = Vector3.new(30, 30, 40)
			pt.actions:push(v3433)
			pt.cbm = true
			Defense22.cdpo(v3431:wait(), pt)
		end

		return f1074
	
