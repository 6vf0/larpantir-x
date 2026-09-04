		local Action45 = getfenv().Action

		local function f961(self, timing)
			local action = Action45.new()
			action._when = 2577.2999999999997 / self.track.Speed
			action._type = v193
			action.hitbox = Vector3.new(100, 250, 100)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f961
	
