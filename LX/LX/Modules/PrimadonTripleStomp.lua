		local v3425 = getfenv().Action

		local function f1072(self, timing)
			local t4411 = { 800, 1400, 2050 }
			local humanoid = self.entity:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			if self.entity.Name:match(".monkyking") and 1.5 <= self.track.Speed and
				self.track.Speed <= 1.7 then
				t4411 = { 600, 1000, 1400 }
			end
			if self.entity.Name:match(".monkyking") and 1.7 <= self.track.Speed and
				self.track.Speed <= 2.15 then
				t4411 = { 500, 900, 1400 }
			end
			for index34 = 1, 3 do
				local action = v3425.new()
				local v3426 = t4411[index34]
				if not v3426 then
					v3426 = 0
				end
				action._when = v3426
				action._type = v193
				local hitbox = Vector3.new(50, 250, 50)
				if self.entity.Name:match(".monkyking") then
					hitbox = Vector3.new(80, 250, 80)
				end
				action.hitbox = hitbox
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

		return f1072
	
