		local Action69 = getfenv().Action
		local Weapon2 = getfenv().Weapon

		local function f999(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local v3262 = Weapon2.handWeapon(self.entity)
			if not v3262 then
				return
			end
			local distance = self:distance(self.entity)
			if v3262:GetAttribute("WeaponName") == "Relic Axe" then
				local v3263 = Action69.new()
				v3263._when = 750
				v3263._type = v193
				v3263.hitbox = Vector3.new(15, 30, 40)
				v3263.name = string.format("(%.2f) Dynamic Relic Axe Critical", distance)
				return (self:action(timing, v3263))
			end
			local v3264 = Action69.new()
			v3264._when = 750
			v3264._type = v193
			v3264.hitbox = Vector3.new(15, 15, 20)
			v3264.name = "Static Greataxe Critical"
			return (self:action(timing, v3264))
		end

		return f999
	
