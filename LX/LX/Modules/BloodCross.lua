		local PartTiming3 = getfenv().PartTiming
		local Action8 = getfenv().Action
		local ProjectileTracker5 = getfenv().ProjectileTracker
		local Defense3 = getfenv().Defense

		local function f915(p704, _)
			local function f916(p705)
				local v3118
				v3118 = p705.Name == "BloodCross_" .. p704.entity.Name
				return v3118
			end

			local v3119 = ProjectileTracker5.new(f916)
			local v3120 = Action8.new()
			v3120._when = 0
			v3120._type = v193
			v3120.name = "Blood Cross Part"
			local pt = PartTiming3.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = true
			pt.name = "BloodCrossProjectile"
			pt.hitbox = Vector3.new(20, 35, 15)
			pt.actions:push(v3120)
			pt.cbm = true
			Defense3.cdpo(v3119:wait(), pt)
		end

		return f915
	
