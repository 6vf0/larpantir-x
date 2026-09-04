		local v3392 = getfenv().Action

		local function f1056(self, timing)
			local action = v3392.new()
			action._when = 700
			action._type = v193
			action.hitbox = Vector3.new(10, 10, 15)
			action.name = "Static Navae Critical"
			return (self:action(timing, action))
		end

		return f1056
	
