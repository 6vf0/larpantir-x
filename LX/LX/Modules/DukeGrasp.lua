		local Action39 = getfenv().Action

		local function f954(self, timing)
			local distance = self:distance(self.entity)
			local action = Action39.new()
			action._when = 1100
			if 10 <= distance then
				action._when = math.min(1290 + distance * 5.2, 3500)
			end
			action._type = v193
			action.hitbox = Vector3.new(160, 120, 160)
			action.name = string.format("(%.2f) Dynamic Duke Grasp Timing", distance)
			return (self:action(timing, action))
		end

		return f954
	
