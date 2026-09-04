		local v3642 = getfenv().Action

		local function f1168(self, timing)
			local distance = self:distance(self.entity)
			local action = v3642.new()
			action._when = math.min(375 + distance * 5, 800)
			action._type = v193
			action.hitbox = Vector3.new(30, 20, 50)
			action.name = "Dynamic Titus Drive Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = action.hitbox * 1.7
				action._when = 700
				action._type = "Dodge"
			end
			return (self:action(timing, action))
		end

		return f1168
	
