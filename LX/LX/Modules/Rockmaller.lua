		local v3507 = getfenv().Action

		local function f1101(self, timing)
			local distance = self:distance(self.entity)
			local action = v3507.new()
			action._when = 350
			if 11 <= distance then
				action._when = math.min(225 + distance * 26)
			end
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 25)
			action.name = string.format("(%.2f) Dynamic Rockmaller Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1101
	
