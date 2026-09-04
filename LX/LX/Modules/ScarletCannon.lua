		local ProjectileListener7 = getfenv().ProjectileListener
		local v3513 = getfenv().Action
		local PartTiming25 = getfenv().PartTiming
		local Defense25 = getfenv().Defense
		local v3514 = ProjectileListener7.new("ScarletCannon")

		local function f1104()
			local function f1105(p988)
				if p988.Name ~= "sphereinner" then
					return
				end
				local v3515 = v3513.new()
				v3515._when = 0
				v3515._type = v193
				v3515.name = "Scarlet Cannon Part"
				v3515.ihbc = true
				local t4427 = PartTiming25.new()
				t4427.uhc = true
				t4427.duih = true
				t4427.fhb = false
				t4427.name = "ScarletCannonProjectile"
				t4427.hitbox = Vector3.new(20, 20, 80)
				t4427.imdd = 0
				t4427.imxd = 100
				t4427.actions:push(v3515)
				t4427.cbm = true
				Defense25.cdpo(p988, t4427)
			end

			v3514:connect(f1105)
		end

		return f1104
	
