		local Action74 = getfenv().Action
		local Mantra9 = getfenv().Mantra

		local function f1005(self, timing)
			local distance = self:distance(self.entity)
			local data = Mantra9.data(self.entity, "Mantra:BeamIce{{Ice Beam}}")
			local range = data.stratus * 2 + data.cloud * 1
			local action = Action74.new()
			action._when = math.min(570 + distance * 5, 1000)
			action._type = v193
			action.hitbox = Vector3.new(15 + range, 15 + range, 85)
			action.name = "Dynamic Ice Beam Timing"
			timing.hitbox = action.hitbox
			self:action(timing, action)
		end

		return f1005
	
