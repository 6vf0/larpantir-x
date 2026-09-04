		local v3689 = getfenv().Action

		local function f1186(self, timing)
			local distance = self:distance(self.entity)
			local action = v3689.new()
			action._when = 5400
			action._type = v193
			action.hitbox = Vector3.new(800, 800, 800)
			action.name = string.format("(%.2f) World Serpent Roar Timing", distance)
			return (self:action(timing, action))
		end

		return f1186
	
