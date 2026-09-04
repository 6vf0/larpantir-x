		local v3505 = getfenv().Action

		local function f1100(self, timing)
			local distance = self:distance(self.entity)
			local action = v3505.new()
			action._when = 300
			action._type = v193
			action.hitbox = Vector3.new(20, 16, 26)
			action.name = string.format("(%.2f) Static Rocket Lance Timing", distance)
			return (self:action(timing, action))
		end

		return f1100
	
