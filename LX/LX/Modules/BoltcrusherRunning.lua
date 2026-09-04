		local Action9 = getfenv().Action

		local function f917(self, timing)
			timing.ffh = true
			self:distance(self.entity)
			local action = Action9.new()
			action._when = 700
			action._type = v193
			action.hitbox = Vector3.new(20, 16, 16)
			action.name = "Boltcrusher Running Timing"
			return (self:action(timing, action))
		end

		return f917
	
