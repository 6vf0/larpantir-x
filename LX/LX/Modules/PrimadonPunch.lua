		local v3420 = getfenv().Action

		local function f1070(self, timing)
			local action = v3420.new()
			action._when = 735 / self.track.Speed
			action._type = v193
			action.hitbox = Vector3.new(80, 250, 80)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1070
	
