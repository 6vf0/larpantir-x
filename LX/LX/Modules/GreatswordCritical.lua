		local Action70 = getfenv().Action

		local function f1000(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local action = Action70.new()
			action._when = 700
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 20)
			action.name = "Static Greatsword Critical"
			return (self:action(timing, action))
		end

		return f1000
	
