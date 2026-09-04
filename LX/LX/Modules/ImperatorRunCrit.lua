		local Action85 = getfenv().Action

		local function f1030(self, timing)
			local distance = self:distance(self.entity)
			local action = Action85.new()
			action._when = math.min(500 + distance * 9)
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 100)
			action.name = string.format(
				"(%.2f) Dynamic Imperator's Edge Running Crit Timing",
				distance
			)
			return (self:action(timing, action))
		end

		return f1030
	
