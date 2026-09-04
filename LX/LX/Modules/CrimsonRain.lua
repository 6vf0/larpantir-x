		local Action20 = getfenv().Action
		local PartTiming5 = getfenv().PartTiming
		local ProjectileListener = getfenv().ProjectileListener
		local Defense5 = getfenv().Defense
		local Latency5 = getfenv().Latency
		local v3151 = ProjectileListener.new("CrimsonRain")

		local function f929(p727, p728)
			local distance7 = p727:distance(p727.entity)
			local v3152 = Action20.new()
			v3152._when = math.min(450 + distance7 * 7.5)
			v3152._type = v193
			v3152.hitbox = Vector3.new(20, 20, 20)
			v3152.name = string.format("(%.2f) Dynamic Crimson Rain Timing", distance7)
			p727:action(p728, v3152)

			local function f930(p729)
				if not p729.Name:match("BloodDagger") then
					return
				end
				local v3153 = 0.01 - Latency5.rtt()
				if 0 < v3153 then
					task.wait(v3153)
				end
				local v3154 = Action20.new()
				v3154._when = 0
				v3154._type = v193
				v3154.name = "Crimson Rain Dagger"
				local pt = PartTiming5.new()
				pt.uhc = true
				pt.duih = true
				pt.fhb = true
				pt.name = "CrimsonRainProjectile"
				pt.hitbox = Vector3.new(12, 12, 30)
				pt.actions:push(v3154)
				pt.cbm = true
				Defense5.cdpo(p729, pt)
			end

			v3151:connect(f930)
		end

		return f929
	
