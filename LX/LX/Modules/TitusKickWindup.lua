		local v3644 = getfenv().Action

		local function f1170(self, timing)
			local action = v3644.new()
			action._when = 400
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 30)
			action.name = "Dynamic Warp Kick Windup Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = Vector3.new(20, 20, 50)
				action._type = "Dodge"
				action.name = "Dynamic Titus Kick Windup Timing"
			end
			return (self:action(timing, action))
		end

		return f1170
	
