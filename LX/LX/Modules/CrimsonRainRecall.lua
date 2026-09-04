		local ProjectileListener2 = getfenv().ProjectileListener
		local PartTiming6 = getfenv().PartTiming
		local Action21 = getfenv().Action
		local Defense6 = getfenv().Defense
		local Latency6 = getfenv().Latency
		local v3155 = ProjectileListener2.new("CrimsonRain")

		local function f931()
			local function f932(p730)
				if not p730.Name:match("BloodDagger") then
					return
				end
				local v3156 = 0.01 - Latency6.rtt()
				if 0 < v3156 then
					task.wait(v3156)
				end
				local v3157 = Action21.new()
				v3157._when = 0
				v3157._type = v193
				v3157.name = "Crimson Rain Dagger"
				local pt = PartTiming6.new()
				pt.uhc = true
				pt.duih = true
				pt.fhb = true
				pt.name = "CrimsonRainProjectile"
				pt.hitbox = Vector3.new(12, 12, 30)
				pt.actions:push(v3157)
				pt.cbm = true
				Defense6.cdpo(p730, pt)
			end

			v3155:connect(f932)
		end

		return f931
	
