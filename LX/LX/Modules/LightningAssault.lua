		local Action93 = getfenv().Action
		local Mantra14 = getfenv().Mantra

		local function f1040(self, timing)
			local data = Mantra14.data(
				self.entity,
				"Mantra:StrikeLightning{{Lightning Assault}}"
			)
			local stratus = data.stratus
			local cloud = data.cloud
			local distance = self:distance(self.entity)
			local action = Action93.new()
			action._when = math.min(400 + distance * 3, 1500)
			action._type = v193
			action.hitbox = Vector3.new(35, 35, 50 + (stratus * 2 + cloud * 1))
			action.name = string.format("(%.2f) Dynamic Lightning Assault Timing", distance)
			return (self:action(timing, action))
		end

		return f1040
	
