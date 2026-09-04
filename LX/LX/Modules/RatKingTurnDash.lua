		local v3469 = getfenv().Action

		local function f1087(self, timing)
			local distance = self:distance(self.entity)
			local action = v3469.new()
			action._when = math.min(350 + distance * 6)
			action._type = v193
			action.hitbox = Vector3.new(50, 40, 50)
			action.name = string.format("(%.2f) Dynamic Rat King Turn Dash", distance)
			return (self:action(timing, action))
		end

		return f1087
	
