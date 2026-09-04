		local v3647 = getfenv().Action

		local function f1172(self, timing)
			local distance = self:distance(self.entity)
			local action = v3647.new()
			timing.duih = true
			action._when = math.min(0 + distance * 8)
			action._type = v193
			timing.hitbox = Vector3.new(22, 50, 53)
			action.name = "Dynamic Skycrash Loop Timing"
			if self.entity.Name:match(".titus") then
				timing.hitbox = timing.hitbox * 2
				action._type = "Dodge"
				action.name = "Dynamic Titus Skycrash Loop Timing"
			end
			return (self:action(timing, action))
		end

		return f1172
	
