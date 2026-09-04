		local Action32 = getfenv().Action

		local function f945(self, timing)
			local action = Action32.new()
			action._when = 400
			action._type = v193
			action.hitbox = Vector3.new(40, 40, 40)
			action.name = string.format(
				"(%.2f) Dynamic Spider Double Stab Timing",
				self.track.Speed
			)
			if self.entity.Name:match(".miniwidow") then
				action.hitbox = action.hitbox / 4
			end
			self:action(timing, action)
		end

		return f945
	
