		local PartTiming2 = getfenv().PartTiming
		local Action3 = getfenv().Action
		local ProjectileTracker3 = getfenv().ProjectileTracker
		local Defense2 = getfenv().Defense
		local Latency2 = getfenv().Latency

		local function f907(p690, p691)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f908(p692)
				local v3107
				v3107 = p692.Name == "ArrowModel_" .. p690.entity.Name
				return v3107
			end

			local v3108 = ProjectileTracker3.new(f908)
			task.wait(1 - Latency2.rtt())
			if p690:distance(p690.entity) <= 25 then
				local v3109 = Action3.new()
				v3109._type = v193
				v3109._when = 0
				v3109.name = "Arrow Close Timing"
				v3109.ihbc = true
				return (p690:action(p691, v3109))
			end
			local v3110 = Action3.new()
			v3110._when = 0
			v3110._type = v193
			v3110.name = "Arrow Part"
			local t4335 = PartTiming2.new()
			t4335.uhc = true
			t4335.duih = true
			t4335.name = "ArrowProjectile"
			t4335.hitbox = Vector3.new(50, 50, 100)
			t4335.actions:push(v3110)
			t4335.cbm = true
			Defense2.cdpo(v3108:wait(), t4335)
		end

		return f907
	
