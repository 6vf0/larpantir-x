		local v3585 = getfenv().Action

		local function f1142(self, timing)
			repeat
				task.wait()
			until 2.85 <= self.track.TimePosition
			local action = v3585.new()
			action._when = 0
			action._type = "Forced Full Dodge"
			action.hitbox = Vector3.new(50, 65, 145)
			action.name = string.format(
				"(%.2f) Dynamic Sharko Cero Timing",
				self.track.Speed
			)
			self:action(timing, action)
		end

		return f1142
	
