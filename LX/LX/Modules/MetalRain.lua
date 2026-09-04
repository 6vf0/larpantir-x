		local ProjectileListener6 = getfenv().ProjectileListener
		local v3380 = getfenv().Action
		local PartTiming19 = getfenv().PartTiming
		local Defense19 = getfenv().Defense
		local v3381 = ProjectileListener6.new("MetalRain")

		local function f1052()
			local function f1053(p912)
				if not (p912.Name == "RodMetalRain" or p912.Name == "RodMetalRain2") then
					return
				end
				local v3382 = v3380.new()
				v3382._when = 200
				v3382._type = v193
				v3382.name = "Metal Rod Part"
				v3382.hitbox = Vector3.new(30, 150, 30)
				local t4403 = PartTiming19.new()
				t4403.uhc = false
				t4403.duih = false
				t4403.fhb = false
				t4403.name = "MetalRodProjectile"
				t4403.imdd = 0
				t4403.imxd = 20
				t4403.actions:push(v3382)
				t4403.cbm = true
				Defense19.cdpo(p912, t4403)
			end

			v3381:connect(f1053)
		end

		return f1052
	
