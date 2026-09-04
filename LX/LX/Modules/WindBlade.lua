		local PartTiming31 = getfenv().PartTiming
		local v3735 = getfenv().Action
		local ProjectileTracker21 = getfenv().ProjectileTracker
		local Defense30 = getfenv().Defense
		local Latency39 = getfenv().Latency

		local function f1196(p1098, p1099)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1197(p1100)
				local v3736
				v3736 = p1100.Name == "WindSlashProjectile"
				return v3736
			end

			local v3737 = ProjectileTracker21.new(f1197)
			task.wait(0.5 - Latency39.rtt())
			if p1098:distance(p1098.entity) <= 20 then
				local v3738 = v3735.new()
				v3738._type = v193
				v3738._when = 0
				v3738.name = "Arc Beam Close Timing"
				v3738.ihbc = true
				return (p1098:action(p1099, v3738))
			end
			local v3739 = v3735.new()
			v3739._when = 0
			v3739._type = v193
			v3739.name = "Wind Slash Part"
			local pt = PartTiming31.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = true
			pt.name = "WindSlashProjectile"
			pt.hitbox = Vector3.new(10, 10, 10)
			pt.actions:push(v3739)
			pt.cbm = true
			Defense30.cdpo(v3737:wait(), pt)
		end

		return f1196
	
