		local Action28 = getfenv().Action

		local function f940(self, timing)
			local distance = self:distance(self.entity)
			local action = Action28.new()
			action._when = 400
			if 11 <= distance then
				action._when = 650
			end
			if 13 <= distance then
				action._when = 800
			end
			action._type = v193
			action.hitbox = Vector3.new(14, 15, 25)
			action.name = string.format("(%.2f) Dynamic Dagger Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f940
	
