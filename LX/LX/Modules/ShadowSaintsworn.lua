		local PartTiming26 = getfenv().PartTiming
		local v3577 = getfenv().Action
		local ProjectileTracker18 = getfenv().ProjectileTracker
		local Defense26 = getfenv().Defense
		local Latency34 = getfenv().Latency

		local function f1138(p1013, p1014)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1139(p1015)
				local v3578
				v3578 = p1015.Name == "ShadowSlash"
				return v3578
			end

			local v3579 = ProjectileTracker18.new(f1139)
			task.wait(math.max(0, 0.5 - Latency34.rtt()))
			if p1013:distance(p1013.entity) <= 20 then
				local v3580 = v3577.new()
				v3580._type = v193
				v3580._when = 0
				v3580.name = "Shadow SlashClose"
				v3580.ihbc = true
				v3580.fhb = true
				return (p1013:action(p1014, v3580))
			end
			local v3581 = v3577.new()
			v3581._when = 0
			v3581._type = v193
			v3581.name = "Shadow Slash Part"
			local t4443 = PartTiming26.new()
			t4443.uhc = true
			t4443.duih = true
			t4443.fhb = true
			t4443.name = "ShadowSlash"
			t4443.hitbox = Vector3.new(30, 25, 30)
			t4443.hso = 15
			t4443.actions:push(v3581)
			t4443.cbm = true
			Defense26.cdpo(v3579:wait(), t4443)
		end

		return f1138
	
