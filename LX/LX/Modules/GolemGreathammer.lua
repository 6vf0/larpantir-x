		local Action67 = getfenv().Action

		local function f996(self, timing)
			repeat
				task.wait()
			until 0.3 <= self.track.TimePosition
			local action = Action67.new()
			action._when = 0
			action._type = "Dodge"
			action.hitbox = Vector3.new(35, 35, 35)
			action.name = string.format(
				"(%.2f) Dynamic Golem Hammer Timing",
				self.track.Speed
			)
			self:action(timing, action)
		end

		return f996
	
