		local ProjectileListener3 = getfenv().ProjectileListener
		local PartTiming9 = getfenv().PartTiming
		local Action53 = getfenv().Action
		local Defense9 = getfenv().Defense
		local v3217 = ProjectileListener3.new("FireForge")
		local Latency14 = getfenv().Latency

		local function f974(p801, p802)
			local function f975(p803)
				if not p803.Name:match("FireDagger") then
					return
				end
				local v3218 = 0.05 - Latency14.rtt()
				if 0 < v3218 then
					task.wait(v3218)
				end
				if p801:distance(p801.entity) <= 20 then
					local action = Action53.new()
					action._type = v193
					action._when = 0
					action.name = "Fire Forge Close Timing"
					action.hitbox = Vector3.new(18, 18, 25)
					action.fhb = true
					action.ihbc = false
					return (p801:action(p802, action))
				end
				local v3220 = Action53.new()
				v3220._when = 0
				v3220._type = v193
				v3220.name = "Fire Forge Part"
				local pt = PartTiming9.new()
				pt.uhc = true
				pt.duih = true
				pt.fhb = false
				pt.name = "FireForgeProjectile"
				pt.hitbox = Vector3.new(5, 25, 5)
				pt.actions:push(v3220)
				pt.cbm = true
				Defense9.cdpo(p803, pt)
			end

			v3217:connect(f975)
		end

		return f974
	
