		local ProjectileListener8 = getfenv().ProjectileListener
		local PartTiming28 = getfenv().PartTiming
		local v3603 = getfenv().Action
		local Defense27 = getfenv().Defense
		local _ = getfenv().Latency
		local v3604 = ProjectileListener8.new("SmoulderingCrit")

		local function f1151(p1028, p1029)
			if not (p1028:distance(p1028.entity) <= 20) then
				local function f1152(p1030)
					if not p1030.Name:match("PumpkinProjectile") then
						return
					end
					local v3605 = v3603.new()
					v3605._when = 0
					v3605._type = v193
					v3605.name = "Pumpkin Part"
					local pt = PartTiming28.new()
					pt.uhc = true
					pt.duih = true
					pt.fhb = false
					pt.name = "PumpkinProjectile"
					pt.hitbox = Vector3.new(25, 25, 25)
					pt.actions:push(v3605)
					pt.cbm = true
					Defense27.cdpo(p1030, pt)
				end

				v3604:connect(f1152)
				return
			end
			local v3606 = v3603.new()
			v3606._type = "Start Block"
			v3606._when = 650
			v3606.name = "Smouldering Crit Start Timing"
			v3606.hitbox = Vector3.new(18, 18, 25)
			p1028:action(p1029, v3606)
			local v3607 = v3603.new()
			v3607._type = "End Block"
			v3607._when = 2500
			v3607.name = "Smouldering Crit End Timing"
			return (p1028:action(p1029, v3607))
		end

		return f1151
	
