		local v3428 = getfenv().Action

		local function f1073(self, timing)
			local distance = self:distance(self.entity)
			local action = v3428.new()
			action._when = math.min(330 + distance * 4)
			action._type = v193
			action.name = string.format("(%.2f) Dynamic Prominence Draw Timing", distance)
			return (self:action(timing, action))
		end

		return f1073
	
