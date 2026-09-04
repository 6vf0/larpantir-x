		local v3614 = getfenv().Action

		local function f1156(self, timing)
			local speed = self.track.Speed
			local distance = self:distance(self.entity)
			local action = v3614.new()
			action._when = 400 + distance * 3.8
			action._type = "Dodge"
			action.hitbox = Vector3.new(40, 40, 50)
			action.name = string.format(
				"(%.2f) Dynamic Squidward Timing",
				distance,
				self.track.Speed
			)
			if speed == 0.25 then
				action._when = 975
				action._type = "Jump"
			end
			return (self:action(timing, action))
		end

		return f1156
	
