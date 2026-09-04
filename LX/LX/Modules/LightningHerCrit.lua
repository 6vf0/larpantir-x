		local Action96 = getfenv().Action

		local function f1043(self, timing)
			local distance = self:distance(self.entity)
			local action = Action96.new()
			action._when = math.min(300 + distance * 11)
			action._type = v193
			action.hitbox = Vector3.new(20, 25, 55)
			action.name = string.format("(%.2f) Dynamic Lightning HB Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1043
	
