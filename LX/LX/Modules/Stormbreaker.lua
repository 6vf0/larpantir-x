		local PartTiming29 = getfenv().PartTiming
		local v3616 = getfenv().Action
		local ProjectileTracker19 = getfenv().ProjectileTracker
		local Defense28 = getfenv().Defense
		local players36 = game:GetService("Players")

		local function f1157(p1039, p1040)
			local distance47 = p1039:distance(p1039.entity)
			if distance47 <= 30 then
				local v3617 = v3616.new()
				v3617._when = 300
				if 15 <= distance47 then
					v3617._when = 100
				end
				if 25 <= distance47 then
					v3617._when = 200
				end
				v3617._type = v193
				v3617.hitbox = Vector3.new(30, 30, 30)
				v3617.name = string.format("(%.2f) Stormbreaker melee timing", distance47)
				return (p1039:action(p1040, v3617))
			end
			if not workspace:FindFirstChild("Thrown") then
				return
			end
			local t4445 = players36.LocalPlayer
			if t4445 then
				t4445 = t4445.Name
			end
			local v3618 = t4445

			local function f1158(p1041)
				if p1041.Name:sub(1, 11) ~= "HandWeapon_" then
					return false
				end
				if v3618 and p1041.Name:find(v3618, 1, true) then
					return false
				end
				return true
			end

			local v3619 = ProjectileTracker19.new(f1158)
			local v3620 = v3616.new()
			v3620._when = 0
			v3620._type = v193
			v3620.name = "Stormbreaker Thrown Part"
			local t4446 = PartTiming29.new()
			t4446.name = "HandWeapon_"
			t4446.pname = "HandWeapon_"
			t4446.uhc = true
			t4446.pfx = true
			t4446.pis = true
			t4446.fhb = true
			t4446.duih = true
			t4446.hso = 20
			t4446.hitbox = Vector3.new(35, 35, 50)
			t4446.actions:push(v3620)
			t4446.cbm = true
			Defense28.cdpo(v3619:wait(), t4446)
		end

		return f1157
	
