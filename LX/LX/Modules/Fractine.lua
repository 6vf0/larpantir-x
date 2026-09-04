		local Action62 = getfenv().Action
		local Weapon = getfenv().Weapon

		local function f990(self, timing)
			local v3246 = Weapon.handWeapon(self.entity)
			if not v3246 then
				return
			end
			if v3246:GetAttribute("WeaponName") == "Ferractine" then
				local v3247 = Action62.new()
				v3247._when = 250
				v3247._type = v193
				v3247.hitbox = Vector3.new(24, 15, 27)
				v3247.name = string.format("(%.2f) VOI Fractine Crit (1)", self.track.Speed)
				self:action(timing, v3247)
				local v3248 = Action62.new()
				v3248._when = 850
				v3248._type = v193
				v3248.hitbox = Vector3.new(30, 15, 35)
				v3248.name = string.format("(%.2f) VOI Fractine Crit (2)", self.track.Speed)
				return (self:action(timing, v3248))
			end
			local v3249 = Action62.new()
			v3249._when = 500
			v3249._type = v193
			v3249.hitbox = Vector3.new(24, 15, 27)
			v3249.name = string.format("(%.2f) Fractine Crit (1)", self.track.Speed)
			self:action(timing, v3249)
			local v3250 = Action62.new()
			v3250._when = 1300
			v3250._type = v193
			v3250.hitbox = Vector3.new(30, 15, 35)
			v3250.name = string.format("(%.2f) Fractine Crit (2)", self.track.Speed)
			return (self:action(timing, v3250))
		end

		return f990
	
