		local PartTiming15 = getfenv().PartTiming
		local Action79 = getfenv().Action
		local ProjectileTracker13 = getfenv().ProjectileTracker
		local Defense15 = getfenv().Defense
		local Latency21 = getfenv().Latency

		local function f1018(p862, p863)
			local function f1019()
				if not workspace:FindFirstChild("Thrown") then
					return
				end

				local function f1020(p864)
					local v3301
					v3301 = p864.Name == "IceShuriken"
					return v3301
				end

				local v3302 = ProjectileTracker13.new(f1020)
				task.wait(0.9 - Latency21.rtt())
				if p862:distance(p862.entity) <= 20 then
					local v3303 = Action79.new()
					v3303._type = "Start Block"
					v3303._when = 400
					v3303.name = "Ice Forge Close Timing"
					v3303.fhb = true
					v3303.ihbc = false
					p862:action(p863, v3303)
					local v3304 = Action79.new()
					v3304._type = "End Block"
					v3304._when = 700
					v3304.fhb = true
					v3304.ihbc = false
					p862:action(p863, v3304)
				end
				local v3305 = Action79.new()
				v3305._when = 0
				v3305._type = "Start Block"
				v3305.name = "Ice Forge Part"
				local v3306 = Action79.new()
				v3306._when = 300
				v3306._type = "End Block"
				v3306.name = "Ice Forge Part"
				local pt = PartTiming15.new()
				pt.uhc = true
				pt.duih = true
				pt.fhb = false
				pt.name = "IceForgeProjectile"
				pt.hitbox = Vector3.new(20, 20, 20)
				pt.actions:push(v3305)
				pt.cbm = true
				Defense15.cdpo(v3302:wait(), pt)
			end

			task.spawn(f1019)
		end

		return f1018
	
