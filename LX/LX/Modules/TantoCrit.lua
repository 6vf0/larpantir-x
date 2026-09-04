		local v3627 = getfenv().Action

		local function f1162(self, timing)
			local distance = self:distance(self.entity)
			local action = v3627.new()
			action._when = 550
			if 13 <= distance then
				action._when = 750
			end
			if 18 <= distance then
				action._when = 800
			end
			action._type = v193
			action.hitbox = Vector3.new(12, 12, 21)
			action.name = string.format("(%.2f) Dynamic Tanto Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1162
	
