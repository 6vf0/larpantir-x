		local Action87 = getfenv().Action
		local Mantra12 = getfenv().Mantra

		local function f1034(self, timing)
			local data = Mantra12.data(self.entity, "Mantra:PalmMetal{{Iron Quills}}")
			local range = data.perfect * 2 + data.crystal * 1.5
			local action = Action87.new()
			action._when = 350
			action._type = v193
			action.hitbox = Vector3.new(20 + range, 20 + range, 20 + range)
			action.name = "Dynamic Iron Quills Timing"
			timing.hitbox = action.hitbox
			self:action(timing, action)
		end

		return f1034
	
