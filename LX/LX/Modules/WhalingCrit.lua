		local v3733 = getfenv().Action

		local function f1195(self, timing)
			local distance = self:distance(self.entity)
			local action = v3733.new()
			action._when = math.min(300 + distance * 6.5)
			action._type = v193
			action.hitbox = Vector3.new(17, 10, 18)
			action.name = string.format("(%.2f) Dynamic Whaling Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1195
	
