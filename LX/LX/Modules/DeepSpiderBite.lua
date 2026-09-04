		local Action31 = getfenv().Action

		local function f944(self, timing)
			repeat
				task.wait()
			until 0.45 <= self.track.TimePosition
			local action = Action31.new()
			action._when = 0
			action._type = "Dodge"
			action.hitbox = Vector3.new(40, 40, 40)
			action.name = string.format("(%.2f) Dynamic Spider Bite Timing", self.track.Speed)
			if self.entity.Name:match(".miniwidow") then
				action.hitbox = action.hitbox / 3
			end
			self:action(timing, action)
		end

		return f944
	
