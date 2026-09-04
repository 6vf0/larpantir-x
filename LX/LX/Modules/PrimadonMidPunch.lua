		local v3418 = getfenv().Action

		local function f1069(self, timing)
			local action = v3418.new()
			action._when = 672.0000000000001 / self.track.Speed
			action._type = v193
			action.hitbox = Vector3.new(80, 250, 80)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1069
	
