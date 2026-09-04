		local ProjectileListener4 = getfenv().ProjectileListener
		local Action56 = getfenv().Action
		local Defense10 = getfenv().Defense
		local PartTiming10 = getfenv().PartTiming
		local Mantra6 = getfenv().Mantra
		local Latency15 = getfenv().Latency
		local v3227 = ProjectileListener4.new("FiringLine")
		task.wait(math.max(0, 0.5 - Latency15.rtt()))

		local function f978(p808, p809)
			if not (p808:distance(p808.entity) <= 20 and
				Mantra6.data(p808.entity, "Mantra:GunMetal{{Firing Line}}").blast) then
				local function f979(p810)
					if not (p810.Name == "MetalBullet" or p810.Name == "CannonBullet") then
						return
					end
					local v3228 = Action56.new()
					v3228._when = 0
					v3228._type = v193
					v3228.name = "Bullet Part"
					local t4367 = PartTiming10.new()
					t4367.uhc = true
					t4367.duih = true
					t4367.fhb = true
					t4367.ndfb = true
					t4367.name = "BulletProjectile"
					t4367.hitbox = Vector3.new(100, 100, 100)
					t4367.actions:push(v3228)
					t4367.cbm = true
					Defense10.cdpo(p810, t4367)
				end

				v3227:connect(f979)
				return
			end
			p809.iae = true
			p809.mat = 1000
			local v3229 = Action56.new()
			v3229._when = 300
			v3229._type = v193
			v3229.name = "(1) Firing Line Close Timing"
			v3229.ihbc = true
			p808:action(p809, v3229)
			local v3230 = Action56.new()
			v3230._when = 500
			v3230._type = v193
			v3230.name = "(2) Firing Line Close Timing"
			v3230.ihbc = true
			return (p808:action(p809, v3230))
		end

		return f978
	
