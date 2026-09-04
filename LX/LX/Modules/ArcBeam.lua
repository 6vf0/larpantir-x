		local PartTiming = getfenv().PartTiming
		local Action2 = getfenv().Action
		local ProjectileTracker2 = getfenv().ProjectileTracker
		local Defense = getfenv().Defense
		local Latency = getfenv().Latency

		local function f905(p687, p688)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f906(p689)
				local Parent4
				Parent4 = p689.Name == "Spread"
				if not Parent4 then
					Parent4 = p689.Name == "Projectile"
				end
				if not Parent4 then
					Parent4 = p689.Parent
					if Parent4 then
						Parent4 = p689.Parent.Name == "Beam"
					end
				end
				return Parent4
			end

			local v3104 = ProjectileTracker2.new(f906)
			task.wait(math.max(0, 0.5 - Latency.rtt()))
			if p687:distance(p687.entity) <= 20 then
				local v3105 = Action2.new()
				v3105._type = v193
				v3105._when = 100
				v3105.name = "Arc Beam Close Timing"
				v3105.ihbc = true
				v3105.fhb = true
				return (p687:action(p688, v3105))
			end
			local v3106 = Action2.new()
			v3106._when = 0
			v3106._type = v193
			v3106.name = "Arc Beam Part"
			local pt = PartTiming.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = true
			pt.name = "ArcBeamProjectile"
			pt.hitbox = Vector3.new(20, 25, 40)
			pt.actions:push(v3106)
			pt.cbm = true
			Defense.cdpo(v3104:wait(), pt)
		end

		return f905
	
