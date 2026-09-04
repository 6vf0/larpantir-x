		local PartTiming13 = getfenv().PartTiming
		local Action68 = getfenv().Action
		local ProjectileTracker11 = getfenv().ProjectileTracker
		local Defense13 = getfenv().Defense
		local Latency17 = getfenv().Latency

		local function f997(p834, p835)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f998(p836)
				local v3258
				v3258 = p836.Name == "SpearPart"
				return v3258
			end

			local v3259 = ProjectileTracker11.new(f998)
			task.wait(0.45 - Latency17.rtt())
			if p834:distance(p834.entity) <= 41 then
				local action = Action68.new()
				action._type = v193
				action._when = 0
				action.name = "Grand Javelin Close Timing"
				action.hitbox = Vector3.new(20, 20, 45)
				action.fhb = true
				action.ihbc = false
				return (p834:action(p835, action))
			end
			local v3261 = Action68.new()
			v3261._when = 0
			v3261._type = v193
			v3261.name = "Grand Javelin Part"
			local pt = PartTiming13.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = true
			pt.name = "GrandJavelinProjectile"
			pt.hitbox = Vector3.new(20, 20, 70)
			pt.actions:push(v3261)
			pt.cbm = true
			Defense13.cdpo(v3259:wait(), pt)
		end

		return f997
	
