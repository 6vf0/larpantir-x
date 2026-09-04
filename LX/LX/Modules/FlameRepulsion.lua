		local Action59 = getfenv().Action
		local Mantra7 = getfenv().Mantra

		local function f986(self, timing)
			local data = Mantra7.data(self.entity, "Mantra:RepulsionFire{{Flame Repulsion}}")
			local range = data.stratus * 14 + data.cloud * 10
			local action = Action59.new()
			action._when = 100
			action._type = v193
			action.hitbox = Vector3.new(32 + range, 32 + range, 32 + range)
			action.name = "Dynamic Flame Repulsion Timing"
			timing.hitbox = action.hitbox
			self:action(timing, action)
		end

		return f986
	
