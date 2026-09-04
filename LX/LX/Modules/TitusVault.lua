		local v3649 = getfenv().Action

		local function f1173(self, timing)
			local action = v3649.new()
			action._when = 1000
			action._type = v193
			action.hitbox = Vector3.new(50, 50, 50)
			action.name = "Dynamic Sovereign Bangle Crit Timing"
			if self.entity.Name:match(".titus") then
				action._when = 1300
				action.hitbox = Vector3.new(70, 100, 75)
				action._type = "Dodge"
				action.name = "Dynamic Titus Vault Timing"
			end
			return (self:action(timing, action))
		end

		return f1173
	
