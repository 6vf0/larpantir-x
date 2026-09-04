		local Action16 = getfenv().Action

		local function f925(self, timing)
			repeat
				task.wait()
			until 0.92 <= self.track.TimePosition
			local action = Action16.new()
			action._when = 0
			action._type = v193
			action.hitbox = Vector3.new(70, 70, 70)
			action.name = string.format("(%.2f) Dynamic Chaser Slam Timing", self.track.Speed)
			self:action(timing, action)
		end

		return f925
	
