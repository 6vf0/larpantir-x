		local ProjectileListener5 = getfenv().ProjectileListener
		local Action84 = getfenv().Action
		local Defense16 = getfenv().Defense
		local PartTiming16 = getfenv().PartTiming
		local v3320 = ProjectileListener5.new("IceSpike")

		local function f1028()
			local function f1029(p873)
				if p873.Name ~= "IceCircle" then
					return
				end
				local v3321 = Action84.new()
				v3321._when = 250
				v3321._type = v193
				v3321.name = "Ice Circle Part"
				v3321.hitbox = Vector3.new(15, 50, 15)
				local t4386 = PartTiming16.new()
				t4386.uhc = false
				t4386.duih = false
				t4386.fhb = false
				t4386.imdd = 0
				t4386.imxd = 100
				t4386.name = "IceCircleProjectile"
				t4386.actions:push(v3321)
				t4386.cbm = true
				Defense16.cdpo(p873, t4386)
			end

			v3320:connect(f1029)
		end

		return f1028
	
