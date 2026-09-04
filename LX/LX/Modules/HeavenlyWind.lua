		local Action72 = getfenv().Action

		local function f1003(self, timing)
			local action = Action72.new()
			action._when = 250
			action._type = v193
			action.hitbox = Vector3.new(30, 75, 55)
			action.name = string.format("(%.2f) Heavenly Wind Timing", self.track.Speed)
			if self.entity.Name:match(".evengarde") then
				timing.ieae = true
				timing.iae = true
				action._when = 200
				action.hitbox = Vector3.new(55, 55, 55)
				action.name = string.format(
					"(%.2f) Maestro Heavenly Wind Timing",
					self.track.Speed
				)
			end
			return (self:action(timing, action))
		end

		return f1003
	
