		local v3487 = getfenv().Action
		local Weapon7 = getfenv().Weapon

		local function f1092(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local v3488 = Weapon7.handWeapon(self.entity)
			if not v3488 then
				return
			end
			if v3488:GetAttribute("WeaponName") == "Kyrsieger" then
				return
			end
			local action = v3487.new()
			action._when = 370
			action._type = v193
			action.hitbox = Vector3.new(14, 11, 20)
			action.name = "Rifle Spear Crit Timing"
			return (self:action(timing, action))
		end

		return f1092
	
