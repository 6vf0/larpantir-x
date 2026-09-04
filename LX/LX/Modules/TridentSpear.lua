		local v3659 = getfenv().Action

		local function f1176(self, timing)
			local distance = self:distance(self.entity)
			local action = v3659.new()
			action._when = math.min(325 + distance * 17)
			action._type = v193
			action.hitbox = Vector3.new(20, 12, 15)
			action.name = string.format("(%.2f) Dynamic Trident Spear Critical", distance)
			return (self:action(timing, action))
		end

		return f1176
	
