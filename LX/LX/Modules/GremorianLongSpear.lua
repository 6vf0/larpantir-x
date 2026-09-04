		local PartTiming14 = getfenv().PartTiming
		local Action71 = getfenv().Action
		local ProjectileTracker12 = getfenv().ProjectileTracker
		local Defense14 = getfenv().Defense
		local Latency18 = getfenv().Latency
		local Weapon3 = getfenv().Weapon

		local function f1001(p841, p842)
			local v3266 = Weapon3.handWeapon(p841.entity)
			if not v3266 then
				return
			end
			local GetAttribute20 = v3266:GetAttribute("WeaponName")
			if not (GetAttribute20 == "Gremorian Longspear" or GetAttribute20 == "Bloodtide Trident") then
				return
			end
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1002(p843)
				return (p843.Name:match("BloodtideProjectile"))
			end

			local v3267 = ProjectileTracker12.new(f1002)
			task.wait(0.5 - Latency18.rtt())
			if GetAttribute20 == "Gremorian Longspear" then
				if p841:distance(p841.entity) <= 35 then
					local v3268 = Action71.new()
					v3268._type = v193
					v3268._when = 0
					v3268.name = "Gremorian Longspear Close Timing"
					v3268.fhb = false
					v3268.ihbc = true
					return (p841:action(p842, v3268))
				end
				local v3269 = Action71.new()
				v3269._when = 0
				v3269._type = v193
				v3269.hitbox = Vector3.new(15, 30, 40)
				v3269.name = string.format(
					"(%.2f) Gremorian Longspear Critical",
					p841.track.Speed
				)
				v3269.fhb = true
				return (p841:action(p842, v3269))
			end
			if p841:distance(p841.entity) <= 35 then
				local v3270 = Action71.new()
				v3270._type = v193
				v3270._when = 0
				v3270.name = "Bloodtide Trident Close Timing"
				v3270.fhb = false
				v3270.ihbc = true
				return (p841:action(p842, v3270))
			end
			local v3271 = Action71.new()
			v3271._when = 0
			v3271._type = v193
			v3271.name = "Bloodtide Trident Part"
			local pt = PartTiming14.new()
			pt.uhc = true
			pt.duih = true
			pt.fhb = false
			pt.name = "BloodtideTridentProjectile"
			pt.hitbox = Vector3.new(20, 50, 20)
			pt.actions:push(v3271)
			pt.cbm = true
			Defense14.cdpo(v3267:wait(), pt)
		end

		return f1001
	
