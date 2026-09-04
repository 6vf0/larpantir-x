		local PartTiming20 = getfenv().PartTiming
		local v3394 = getfenv().Action
		local ProjectileTracker15 = getfenv().ProjectileTracker
		local Defense20 = getfenv().Defense
		local Latency26 = getfenv().Latency

		local function f1057(p919, p920)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1058(p921)
				local v3395
				v3395 = p921.Name == "MetalRod2"
				return v3395
			end

			local v3396 = ProjectileTracker15.new(f1058)
			task.wait(0.4 - Latency26.rtt())
			if p919:distance(p919.entity) <= 25 then
				local v3397 = v3394.new()
				v3397._type = v193
				v3397._when = 0
				v3397.name = "Needle Barrage Close Timing"
				v3397.fhb = false
				v3397.ihbc = true
				return (p919:action(p920, v3397))
			end
			local v3398 = v3394.new()
			v3398._when = 0
			v3398._type = v193
			v3398.name = "Needle Barrage Part"
			local pt = PartTiming20.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = true
			pt.name = "NeedleBarrageProjectile"
			pt.hitbox = Vector3.new(12, 12, 51)
			pt.actions:push(v3398)
			pt.cbm = true
			Defense20.cdpo(v3396:wait(), pt)
		end

		return f1057
	
