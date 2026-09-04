		local Action = getfenv().Action
		local Mantra = getfenv().Mantra

		local function f904(self, timing)
			local data = Mantra.data(self.entity, "Mantra:BlastWind{{Air Force}}")
			local perfect = data.perfect
			local crystal = data.crystal
			local size = data.stratus * 1.5 + data.cloud * 1
			local action = Action.new()
			action._when = 0
			action._type = v193
			action.hitbox = Vector3.new(
				20 + size,
				20 + size,
				50 + (perfect * 8 + crystal * 6)
			)
			action.name = "Dynamic Air Force Timing"
			timing.ffh = true
			self:action(timing, action)
		end

		return f904
	
