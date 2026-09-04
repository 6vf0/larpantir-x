		local Action44 = getfenv().Action

		local function f960(self, timing)
			local action = Action44.new()
			action._when = 907.5 / self.track.Speed
			action._type = v193
			action.hitbox = Vector3.new(80, 250, 140)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f960
	
