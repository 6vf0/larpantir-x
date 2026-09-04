		local v3687 = getfenv().Action

		local function f1185(self, timing)
			local distance = self:distance(self.entity)
			timing.pfh = true
			local action = v3687.new()
			action._when = 0
			action._type = "Forced Full Dodge"
			action.hitbox = Vector3.new(30, 20, 35)
			action.name = string.format("(%.2f) Dynamic Veinbreaker Timing", distance)
			return (self:action(timing, action))
		end

		return f1185
	
