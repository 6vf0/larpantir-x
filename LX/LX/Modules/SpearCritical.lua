		local v3610 = getfenv().Action

		local function f1154(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local action = v3610.new()
			action._when = 400
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 20)
			action.name = "Static Spear Critical"
			return (self:action(timing, action))
		end

		return f1154
	
