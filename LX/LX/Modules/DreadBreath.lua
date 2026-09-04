		local Action37 = getfenv().Action

		local function f952(self, timing)
			local distance = self:distance(self.entity)
			local action = Action37.new()
			action._when = math.min(500 + distance * 3, 800)
			action._type = v193
			action.hitbox = Vector3.new(25, 25, 85)
			action.name = string.format("(%.2f) Dynamic Dread Breath Timing", distance)
			return (self:action(timing, action))
		end

		return f952
	
