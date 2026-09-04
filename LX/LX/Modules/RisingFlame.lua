		local v3490 = getfenv().Action
		local Mantra19 = getfenv().Mantra

		local function f1093(self, timing)
			local data = Mantra19.data(self.entity, "Mantra:RisingSlashFire{{Rising Flame}}")
			local v3491 = data.stratus * 12 + data.cloud * 12
			local action = v3490.new()
			action._when = 400
			action._type = v193
			action.hitbox = Vector3.new(30 + v3491, 25, 30 + v3491)
			action.name = "Dynamic Rising Flame Timing"
			self:action(timing, action)
		end

		return f1093
	
