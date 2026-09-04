		local v3434 = getfenv().Action

		local function f1076(self, timing)
			local distance = self:distance(self.entity)
			local action = v3434.new()
			action._when = 400
			if 22 <= distance then
				action._when = 550
			end
			if 28 <= distance then
				action._when = 700
			end
			if 32 <= distance then
				action._when = 720
			end
			if 36 <= distance then
				action._when = 770
			end
			if 38 <= distance then
				action._when = 780
			end
			if 40 <= distance then
				action._when = 810
			end
			if 42 <= distance then
				action._when = 840
			end
			action._type = v193
			action.hitbox = Vector3.new(25, 20, 50)
			action.name = string.format(
				"(%.2f) Dynamic Pyre Keeper Sliding Crit Timing",
				distance
			)
			return (self:action(timing, action))
		end

		return f1076
	
