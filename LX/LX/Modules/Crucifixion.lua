		local PartTiming7 = getfenv().PartTiming
		local Action26 = getfenv().Action
		local ProjectileTracker7 = getfenv().ProjectileTracker
		local Defense7 = getfenv().Defense
		local Latency7 = getfenv().Latency

		local function f937(p739, p740)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f938(p741)
				local v3159
				v3159 = p741.Name == "BloodCross"
				return v3159
			end

			local v3160 = ProjectileTracker7.new(f938)
			task.wait(0.2 - Latency7.rtt())
			if p739:distance(p739.entity) <= 15 then
				local v3161 = Action26.new()
				v3161._type = v193
				v3161._when = 0
				v3161.name = "Crucifixion Close Timing"
				v3161.fhb = false
				v3161.ihbc = true
				return (p739:action(p740, v3161))
			end
			local v3162 = Action26.new()
			v3162._when = 0
			v3162._type = v193
			v3162.name = "Crucifixion Part"
			local pt = PartTiming7.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = true
			pt.name = "CrucifixionProjectile"
			pt.hitbox = Vector3.new(35, 35, 20)
			pt.actions:push(v3162)
			pt.cbm = true
			Defense7.cdpo(v3160:wait(), pt)
		end

		return f937
	
