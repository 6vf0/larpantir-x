		local Action43 = getfenv().Action

		local function f959(self, timing)
			local action = Action43.new()
			action._when = 1452 / self.track.Speed
			action._type = "Dodge"
			action.hitbox = Vector3.new(80, 250, 140)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f959
	
