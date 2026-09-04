		local v3641 = getfenv().Action

		local function f1167(self, timing)
			local action = v3641.new()
			action._when = 500
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 15)
			action.name = "Dynamic Titus Drive Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = action.hitbox * 1.5
				action._when = 500
				action._type = "Dodge"
			end
			return (self:action(timing, action))
		end

		return f1167
	
