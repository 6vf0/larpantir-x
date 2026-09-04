		local Action42 = getfenv().Action

		local function f958(self, timing)
			local t4359 = { 550, 1000, 1450, 1800, 2250, 2700 }
			local humanoid = self.entity:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			for index33 = 1, 6 do
				local action = Action42.new()
				local v3187 = t4359[index33]
				if not v3187 then
					v3187 = 0
				end
				action._when = v3187
				action._type = v193
				action.hitbox = Vector3.new(100, 250, 100)
				action.name = string.format(
					"(%.2f) Dynamic Primadon Timing",
					self.track.Speed
				)
				if humanoid.Health <= humanoid.MaxHealth / 2 then
					action._when = action._when / 1.25
				end
				self:action(timing, action)
			end
		end

		return f958
	
