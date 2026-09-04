		local Action63 = getfenv().Action

		local function f991(self, timing)
			local distance = self:distance(self.entity)
			local action = Action63.new()
			action._when = math.min(300 + distance * 3)
			action._type = v193
			action.hitbox = Vector3.new(30, 23, 27)
			action.name = string.format("(%.2f) Gale Heroblade Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f991
	
