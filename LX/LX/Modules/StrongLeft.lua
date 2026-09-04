		local v3621 = getfenv().Action

		local function f1159(self, timing)
			local distance = self:distance(self.entity)
			local action = v3621.new()
			action._when = 500
			action._type = v193
			action.hitbox = Vector3.new(23, 15, 25)
			action.name = string.format("(%.2f) Strong Left Timing", distance)
			if self.entity.Name:match(".theduke") then
				action.ihbc = true
				action.name = string.format(
					"(%.2f) Duke Strong Left Timing",
					self.track.Speed
				)
			end
			if self.entity.Name:match(".ratking") then
				action._when = 240
				action.hitbox = Vector3.new(30, 30, 40)
				action.name = string.format(
					"(%.2f) Rat King Strong Left Timing",
					self.track.Speed
				)
			end
			return (self:action(timing, action))
		end

		return f1159
	
