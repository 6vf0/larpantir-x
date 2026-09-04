		local Action34 = getfenv().Action

		local function f947(self, timing)
			local distance = self:distance(self.entity)
			local action = Action34.new()
			action._when = 850
			if 15 <= distance then
				action._when = 960
			end
			if 20 <= distance then
				action._when = 1020
			end
			if 25 <= distance then
				action._when = 1080
			end
			if 33 <= distance then
				action._when = 1150
			end
			action._type = v193
			action.hitbox = Vector3.new(20, 19, 39)
			action.name = string.format("(%.2f) Dynamic Deepspindle Running Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f947
	
