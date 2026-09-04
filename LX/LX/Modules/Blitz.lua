		local Action7 = getfenv().Action

		local function f914(self, timing)
			local distance = self:distance(self.entity)
			local action = Action7.new()
			action._when = math.min(0 + distance * 7.5)
			action._type = v193
			action.name = string.format("(%.2f) Dynamic Tempest Blitz Timing", distance)
			return (self:action(timing, action))
		end

		return f914
	
