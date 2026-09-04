		local v3463 = getfenv().Action
		local Mantra17 = getfenv().Mantra

		local function f1085(self, timing)
			local data = Mantra17.data(self.entity, "Mantra:DashWeaponLight{{Rapid Slashes}}")
			local range = data.perfect * 2 + data.crystal * 1
			local action = v3463.new()
			action._when = 450
			action._type = v193
			action.hitbox = Vector3.new(60 + range, 50, 60 + range)
			action.name = "Dynamic Rapid Slashes Timing"
			timing.fhb = false
			timing.hitbox = action.hitbox
			self:action(timing, action)
		end

		return f1085
	
