		local Action61 = getfenv().Action

		local function f989(self, timing)
			local distance = self:distance(self.entity)
			local action = Action61.new()
			action._when = math.min(1 + distance * 8, 3000)
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 100)
			action.name = string.format("(%.2f) Dynamic Flare Volley Timing", distance)
			return (self:action(timing, action))
		end

		return f989
	
