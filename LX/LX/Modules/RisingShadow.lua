		local PartTiming23 = getfenv().PartTiming
		local v3493 = getfenv().Action
		local Mantra20 = getfenv().Mantra
		local ProjectileTracker17 = getfenv().ProjectileTracker
		local Defense23 = getfenv().Defense
		local TaskSpawner5 = getfenv().TaskSpawner
		local Latency31 = getfenv().Latency

		local function f1094(p974, p975)
			p975.forced = true

			local function f1095()
				local t4423 = Mantra20.data(
					p974.entity,
					"Mantra:RisingSlashShadow{{Rising Shadow}}"
				)
				local v3494 = t4423.rush * 3 + t4423.drift * 2
				if not workspace:FindFirstChild("Thrown") then
					return
				end

				local function f1096(p976)
					local v3495
					v3495 = p976.Name == "TRACKER"
					if not v3495 then
						v3495 = p976.Name == "Projectile"
					end
					if not v3495 then
						v3495 = p976.Name == "ShadowCircle"
					end
					return v3495
				end

				local v3496 = ProjectileTracker17.new(f1096)
				task.wait(math.max(0, 0.5 - Latency31.rtt()))
				if p974:distance(p974.entity) <= 15 then
					local v3497 = v3493.new()
					v3497._type = v193
					v3497._when = 150
					v3497.name = "Rising Shadow Close Timing"
					v3497.ihbc = true
					v3497.fhb = true
					return (p974:action(p975, v3497))
				end
				local v3498 = v3493.new()
				v3498._when = 75
				v3498._type = v193
				v3498.name = "Rising Shadow Part"
				local pt = PartTiming23.new()
				pt.uhc = true
				pt.duih = true
				pt.fhb = true
				pt.name = "RisingShadowProjectile"
				pt.hitbox = Vector3.new(22 + v3494, 22 + v3494, 22 + v3494)
				pt.actions:push(v3498)
				pt.cbm = true
				Defense23.cdpo(v3496:wait(), pt)
			end

			TaskSpawner5.spawn("Module_RisingShadow", f1095)
		end

		return f1094
	
