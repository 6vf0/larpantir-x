		local v3623 = getfenv().Action

		local function f1160(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local action = v3623.new()
			action._when = 650
			action._type = v193
			action.hitbox = Vector3.new(10, 10, 20)
			action.name = "Static Sword Critical"
			return (self:action(timing, action))
		end

		return f1160
	
