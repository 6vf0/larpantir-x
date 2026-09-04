		local v3646 = getfenv().Action

		local function f1171(self, timing)
			local action = v3646.new()
			action._when = 175
			action._type = "Dodge"
			action.hitbox = Vector3.new(30, 30, 30)
			action.name = "Dynamic Skycrash End Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = action.hitbox * 2
				action.name = "Dynamic Titus Skycrash End Timing"
			end
			return (self:action(timing, action))
		end

		return f1171
	
