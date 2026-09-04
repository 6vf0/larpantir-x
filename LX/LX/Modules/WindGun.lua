		local v3767 = getfenv().Action

		local function f1214(self, timing)
			timing.ffh = true
			local distance = self:distance(self.entity)
			local action = v3767.new()
			action._when = 400
			if 20 <= distance then
				action._when = 550
			end
			action._type = v193
			action.name = string.format("(%.2f) Dynamic Wind Gun Timing", distance)
			action.hitbox = Vector3.new(30, 20, 40)
			return (self:action(timing, action))
		end

		return f1214
	
