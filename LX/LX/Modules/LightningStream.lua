		local PartTiming18 = getfenv().PartTiming
		local Action98 = getfenv().Action
		local Mantra15 = getfenv().Mantra
		local ProjectileTracker14 = getfenv().ProjectileTracker
		local Defense18 = getfenv().Defense
		local Latency24 = getfenv().Latency

		local function f1045(p901, p902)
			local t4398 = Mantra15.data(
				p901.entity,
				"Mantra:StreamLightning{{Lightning Stream}}"
			)
			local v3351 = t4398.perfect * 26 + t4398.crystal * 24
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1046(p903)
				local v3352
				v3352 = p903.Name == "STREAMPART"
				return v3352
			end

			local v3353 = ProjectileTracker14.new(f1046)
			task.wait(0.3 - Latency24.rtt())
			if p901:distance(p901.entity) <= 8 then
				local v3354 = Action98.new()
				v3354._type = v193
				v3354._when = 300
				v3354.name = "Lightning Stream Close Timing"
				v3354.ihbc = true
				return (p901:action(p902, v3354))
			end
			if p901:distance(p901.entity) <= 16 then
				local v3355 = Action98.new()
				v3355._type = v193
				v3355._when = 400
				v3355.name = "Lightning Stream Close Timing"
				v3355.ihbc = true
				return (p901:action(p902, v3355))
			end
			if p901:distance(p901.entity) <= 24 then
				local v3356 = Action98.new()
				v3356._type = v193
				v3356._when = 500
				v3356.name = "Lightning Stream Mid Timing"
				v3356.ihbc = true
				return (p901:action(p902, v3356))
			end
			if p901:distance(p901.entity) <= 30 then
				local v3357 = Action98.new()
				v3357._type = v193
				v3357._when = 600
				v3357.name = "Lightning Stream Mid Timing"
				v3357.ihbc = true
				return (p901:action(p902, v3357))
			end
			local v3358 = Action98.new()
			v3358._when = 0
			v3358._type = "Start Block"
			v3358.name = "Lightning Stream Part"
			local v3359 = Action98.new()
			v3359._when = 500
			v3359._type = "End Block"
			v3359.name = "Lightning Stream End"
			v3359.ihbc = true
			local pt = PartTiming18.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = false
			pt.name = "LightningStreamProjectile"
			pt.hitbox = Vector3.new(55 + v3351, 55 + v3351, 55 + v3351)
			pt.actions:push(v3358)
			pt.actions:push(v3359)
			pt.cbm = true
			Defense18.cdpo(v3353:wait(), pt)
		end

		return f1045
	
