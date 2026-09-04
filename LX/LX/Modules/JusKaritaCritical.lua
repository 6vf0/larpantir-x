		local Action90 = getfenv().Action

		local function f1037(self, timing)
			local action = Action90.new()
			action._when = 500
			action._type = v193
			action.hitbox = Vector3.new(16, 14, 20)
			action.name = "Static Jus Karita Critical"
			return (self:action(timing, action))
		end

		return f1037
	
