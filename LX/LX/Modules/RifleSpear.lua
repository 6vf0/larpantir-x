		local v3484 = getfenv().Action
		local Weapon6 = getfenv().Weapon

		local function f1091(self, timing)
			local v3485 = Weapon6.handWeapon(self.entity)
			if not v3485 then
				return
			end
			if v3485:GetAttribute("WeaponName") == "Rifle Spear" then
				local action = v3484.new()
				action._when = 370
				action._type = v193
				action.hitbox = Vector3.new(14, 14, 20)
				action.name = "Rifle Spear Critical"
				self:action(timing, action)
			end
		end

		return f1091
	
