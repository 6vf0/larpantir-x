		local PartTiming4 = getfenv().PartTiming
		local Action12 = getfenv().Action
		local ProjectileTracker6 = getfenv().ProjectileTracker
		local Defense4 = getfenv().Defense
		local Latency4 = getfenv().Latency

		local function f920(p712, p713)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f921(p714)
				local v3124
				v3124 = p714.Name == "BoneSpear"
				return v3124
			end

			local v3125 = ProjectileTracker6.new(f921)
			task.wait(2.7 - Latency4.rtt())
			if p712:distance(p712.entity) <= 25 then
				local v3126 = Action12.new()
				v3126._type = v193
				v3126._when = 0
				v3126.name = "Bone Throw Close Timing"
				v3126.ihbc = true
				return (p712:action(p713, v3126))
			end
			local v3127 = Action12.new()
			v3127._when = 0
			v3127._type = v193
			v3127.name = "Bone Throw Part"
			local t4337 = PartTiming4.new()
			t4337.uhc = true
			t4337.duih = true
			t4337.name = "BoneThrowProjectile"
			t4337.hitbox = Vector3.new(50, 50, 50)
			t4337.actions:push(v3127)
			t4337.cbm = true
			Defense4.cdpo(v3125:wait(), t4337)
		end

		return f920
	
