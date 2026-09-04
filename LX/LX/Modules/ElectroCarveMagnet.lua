		local Action46 = getfenv().Action

		local function f964(self, timing)
			local distance = self:distance(self.entity)
			local action = Action46.new()
			action._when = math.min(375 + distance * 5)
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 150)
			action.name = string.format("(%.2f) Dynamic Electro Carve Magnet Timing", distance)
			return (self:action(timing, action))
		end

		return f964
	
