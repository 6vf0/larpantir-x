		local v3363 = getfenv().Action

		local function f1048(self, timing)
			local distance = self:distance(self.entity)
			local action = v3363.new()
			action._when = math.min(375 + distance * 12)
			action._type = v193
			action.hitbox = Vector3.new(70, 70, 70)
			action.name = string.format("(%.2f) Dynamic Lord's Slice Timing", distance)
			return (self:action(timing, action))
		end

		return f1048
	
