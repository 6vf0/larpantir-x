		local v3661 = getfenv().Action
		local PartTiming30 = getfenv().PartTiming
		local ProjectileTracker20 = getfenv().ProjectileTracker
		local Defense29 = getfenv().Defense

		local function f1177()
			local function f1178(p1076)
				local v3662 = p1076:IsA("MeshPart")
				if v3662 then
					v3662 = p1076.Name:match("littlebell")
				end
				return v3662
			end

			local wait8 = ProjectileTracker20.new(f1178):wait()
			if not (wait8 and wait8.Parent) then
				return
			end
			local v3663 = v3661.new()
			v3663._when = 100
			v3663._type = v193
			v3663.name = "TwinBlade Crit littlebell"
			local t4452 = PartTiming30.new()
			t4452.uhc = true
			t4452.duih = true
			t4452.fhb = false
			t4452.name = "littlebell"
			t4452.hitbox = Vector3.new(30, 30, 30)
			t4452.actions:push(v3663)
			t4452.cbm = true
			Defense29.cdpo(wait8, t4452)
		end

		return f1177
	
