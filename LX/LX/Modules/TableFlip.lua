		local v3625 = getfenv().Action

		local function f1161(self, timing)
			local distance = self:distance(self.entity)
			local action = v3625.new()
			action._when = math.min(400 + distance * 10.5)
			if 51 < self:distance(self.entity) then
				action._when = 1025
			end
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 70)
			action.name = string.format("(%.2f) Dynamic Table Flip Timing", distance)
			return (self:action(timing, action))
		end

		return f1161
	
