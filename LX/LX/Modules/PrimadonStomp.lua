		local v3422 = getfenv().Action

		local function f1071(self, timing)
			local action = v3422.new()
			action._when = 907.5 / self.track.Speed
			action._type = v193
			local hitbox = Vector3.new(50, 250, 50)
			if self.entity.Name:match(".monkyking") then
				hitbox = Vector3.new(80, 250, 80)
			end
			action.hitbox = hitbox
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1071
	
