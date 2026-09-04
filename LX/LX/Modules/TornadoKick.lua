		local v3657 = getfenv().Action

		local function f1175(self, timing)
			local distance = self:distance(self.entity)
			local action = v3657.new()
			action._when = math.min(300 + distance * 5)
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 130)
			action.name = string.format("Tornado Kick Timing", distance)
			return (self:action(timing, action))
		end

		return f1175
	
