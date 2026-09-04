		local v3410 = getfenv().Action
		local Mantra16 = getfenv().Mantra

		local function f1066(self, timing)
			local data = Mantra16.data(
				self.entity,
				"Mantra:StrongPunchWeaponHeavy{{Pressure Blast}}"
			)
			local range = data.magnifying * 1.5 + data.glass * 1
			timing.pfh = true
			local distance = self:distance(self.entity)
			local v3412 = v3410.new()
			v3412._when = 500
			if 8 <= distance then
				v3412._when = 550
			end
			if 18 < distance then
				v3412._when = 650
			end
			v3412._type = "Start Block"
			v3412.hitbox = Vector3.new(30 + range, 20 + range, 50 + range)
			v3412.name = string.format("(%.2f) Dynamic Pressure Blast Timing", distance)
			self:action(timing, v3412)
			local v3413 = v3410.new()
			v3413._when = 1400
			v3413._type = "End Block"
			v3413.ihbc = true
			v3413.name = string.format("(%.2f) Dynamic Pressure Blast Timing", distance)
			return (self:action(timing, v3413))
		end

		return f1066
	
