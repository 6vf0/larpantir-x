		local v3471 = getfenv().Action

		local function f1088(self, timing)
			local action = v3471.new()
			action._when = 600
			action._type = "Dodge"
			action.hitbox = Vector3.new(500, 500, 500)
			action.name = string.format("(%.2f) Lord Regent Grab Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1088
	
