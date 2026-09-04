		local v3509 = getfenv().Action

		local function f1102(self, timing)
			local distance = self:distance(self.entity)
			local action = v3509.new()
			action._when = 400
			if 11 <= distance then
				action._when = 580
			end
			if 15 <= distance then
				action._when = 600
			end
			if 24 <= distance then
				action._when = 620
			end
			if 30 <= distance then
				action._when = 610
			end
			if 45 <= distance then
				action._when = 680
			end
			action._type = v193
			action.hitbox = Vector3.new(18, 70, 50)
			action.name = string.format("(%.2f) Dynamic Rockmaller Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1102
	
