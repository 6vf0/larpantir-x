		local v3308 = nil
		local Action81 = getfenv().Action

		local function f1022(p867, p868)
			if 80 < p867:distance(p867.entity) then
				return
			end
			if v3308 and os.clock() - v3308 <= 1 then
				return
			end

			local function f1023()
				return true
			end

			p867:hook("target", f1023)
			v3308 = os.clock()
			p868.fhb = false
			local v3309 = Action81.new()
			v3309._when = 500
			v3309._type = v193
			v3309.hitbox = Vector3.new(50, 50, 50)
			v3309.name = "Ice Hero Blade Parry (1)"
			p867:action(p868, v3309)
			local v3310 = Action81.new()
			v3310._when = 1000
			v3310._type = v193
			v3309.hitbox = Vector3.new(50, 50, 50)
			v3309.name = "Ice Hero Blade Parry (2)"
			p867:action(p868, v3310)
			local v3311 = Action81.new()
			v3311._when = 1500
			v3311._type = v193
			v3309.hitbox = Vector3.new(50, 50, 50)
			v3309.name = "Ice Hero Blade Parry (3)"
			p867:action(p868, v3311)
			local v3312 = Action81.new()
			v3312._when = 2000
			v3312._type = v193
			v3309.hitbox = Vector3.new(50, 50, 50)
			v3309.name = "Ice Hero Blade Parry (4)"
			p867:action(p868, v3312)
		end

		return f1022
	
