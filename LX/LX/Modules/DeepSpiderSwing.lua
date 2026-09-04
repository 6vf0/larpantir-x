		local Action33 = getfenv().Action

		local function f946(self, timing)
			local speed = self.track.Speed
			local action = Action33.new()
			action._when = 300
			action._type = v193
			action.hitbox = Vector3.new(40, 40, 40)
			action.name = string.format("(%.2f) Dynamic Spider Timing", speed)
			if 0.45 <= speed and speed <= 0.55 then
				action._when = 1050
			end
			if 0.75 <= speed and speed <= 0.85 then
				action._when = 750
			end
			if 0.9 <= speed and speed <= 1 then
				action._when = 540
			end
			if self.entity.Name:match(".miniwidow") then
				action.hitbox = action.hitbox / 3
			end
			return (self:action(timing, action))
		end

		return f946
	
