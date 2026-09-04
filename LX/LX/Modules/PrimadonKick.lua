		local v3416 = getfenv().Action

		local function f1068(self, timing)
			local action = v3416.new()
			action._when = 855 / self.track.Speed
			action._type = "Dodge"
			action.hitbox = Vector3.new(80, 250, 80)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1068
	
