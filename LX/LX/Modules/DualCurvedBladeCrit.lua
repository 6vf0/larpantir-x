		local Action38 = getfenv().Action

		local function f953(self, timing)
			local distance = self:distance(self.entity)
			local action = Action38.new()
			action._when = 300
			if 12 <= distance then
				action._when = 350
			end
			if 15 <= distance then
				action._when = 480
			end
			if 20 <= distance then
				action._when = 500
			end
			if 22 <= distance then
				action._when = 680
			end
			if 27 <= distance then
				action._when = 710
			end
			if 30 <= distance then
				action._when = 800
			end
			action._type = v193
			action.hitbox = Vector3.new(25, 15, 40)
			action.name = string.format("(%.2f) Dynamic Dual Curved Blade Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f953
	
