		local PartTiming12 = getfenv().PartTiming
		local Action60 = getfenv().Action
		local Mantra8 = getfenv().Mantra
		local ProjectileTracker10 = getfenv().ProjectileTracker
		local Defense12 = getfenv().Defense
		local Latency16 = getfenv().Latency

		local function f987(p817, p818)
			local t4372 = Mantra8.data(p817.entity, "Mantra:RepulsionFire{{Flame Repulsion}}")
			local v3240 = t4372.stratus * 2 + t4372.cloud * 2
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f988(p819)
				return (p819.Name:match("FlameRepulsionRanged"))
			end

			local v3241 = ProjectileTracker10.new(f988)
			task.wait(0.9 - Latency16.rtt())
			if p817:distance(p817.entity) <= 25 then
				local v3242 = Action60.new()
				v3242._type = v193
				v3242._when = 0
				v3242.name = "Flame Repulsion Ranged Close Timing"
				v3242.ihbc = true
				return (p817:action(p818, v3242))
			end
			local v3243 = Action60.new()
			v3243._when = 0
			v3243._type = "Start Block"
			v3243.name = "Flame Repulsion Ranged Part"
			local v3244 = Action60.new()
			v3244._when = 300
			v3244._type = "End Block"
			local pt = PartTiming12.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = false
			pt.name = "FlameRepulsionRangedProjectile"
			pt.hitbox = Vector3.new(40 + v3240, 40 + v3240, 40 + v3240)
			pt.actions:push(v3243)
			pt.cbm = true
			Defense12.cdpo(v3241:wait(), pt)
		end

		return f987
	
