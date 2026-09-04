		local Action13 = getfenv().Action

		local function f922(self, timing)
			repeat
				task.wait()
			until 0.41 <= self.track.TimePosition
			local action = Action13.new()
			action._when = 0
			action._type = v193
			action.hitbox = Vector3.new(15, 25, 28)
			action.name = string.format("(%.2f) Dynamic Brute Punch Timing", self.track.Speed)
			self:action(timing, action)
		end

		return f922
	
