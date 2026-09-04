		local Action88 = getfenv().Action
		local Mantra13 = getfenv().Mantra

		local function f1035(self, timing)
			local data = Mantra13.data(self.entity, "Mantra:SmashMetal{{Iron Slam}}")
			local range = data.stratus * 4 + data.cloud * 2
			local action = Action88.new()
			action._when = 530
			action._type = v193
			action.hitbox = Vector3.new(24 + range, 24, 24 + range)
			action.name = "Dynamic Iron Slam Timing"
			self:action(timing, action)
		end

		return f1035
	
