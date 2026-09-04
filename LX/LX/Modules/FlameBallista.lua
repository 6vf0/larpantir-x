		local Action57 = getfenv().Action

		local function f980(self, timing)
			local distance = self:distance(self.entity)
			repeat
				task.wait()
			until 1.18 <= self.track.TimePosition
			local action = Action57.new()
			action._when = math.min(0 + distance * 8)
			action._type = v193
			action.hitbox = Vector3.new(50, 50, 50)
			action.name = string.format(
				"(%.2f) Dynamic Flame Ballista Timing",
				self.track.Speed
			)
			self:action(timing, action)
		end

		return f980
	
