		local v3383 = getfenv().Action

		local function f1054(self, timing)
			local distance = self:distance(self.entity)
			local action = v3383.new()
			action._when = math.min(325 + distance * 15)
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 20)
			action.name = string.format("(%.2f) Dynamic Metal Rush Timing", distance)
			return (self:action(timing, action))
		end

		return f1054
	
