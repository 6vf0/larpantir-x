		local v3643 = getfenv().Action

		local function f1169(self, timing)
			local action = v3643.new()
			action._when = 250
			action._type = v193
			action.hitbox = Vector3.new(30, 30, 30)
			action.name = "Dynamic Warp Kick Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = action.hitbox * 2
				action._type = "Dodge"
				action.name = "Dynamic Titus Kick Timing"
			end
			return (self:action(timing, action))
		end

		return f1169
	
