		local PartTiming8 = getfenv().PartTiming
		local Action41 = getfenv().Action
		local ProjectileTracker8 = getfenv().ProjectileTracker
		local Defense8 = getfenv().Defense
		local Latency10 = getfenv().Latency

		local function f956(p771, p772)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f957(p773)
				return (p773.Name:match("SpiritProjectile"))
			end

			local v3184 = ProjectileTracker8.new(f957)
			task.wait(0.6 - Latency10.rtt())
			if p771:distance(p771.entity) <= 25 then
				local action = Action41.new()
				action._type = v193
				action._when = 150
				action.name = "Putrid Edenstaff Close Timing (1)"
				action.hitbox = Vector3.new(25, 25, 25)
				action.fhb = false
				action.ihbc = false
				p771:action(p772, action)
			end
			local v3186 = Action41.new()
			v3186._when = 0
			v3186._type = "Dodge"
			v3186.name = "Putrid Edenstaff Part"
			local pt = PartTiming8.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = true
			pt.name = "PutridEdenstaffProjectile"
			pt.hitbox = Vector3.new(20, 20, 32)
			pt.actions:push(v3186)
			pt.cbm = true
			Defense8.cdpo(v3184:wait(), pt)
		end

		return f956
	
