		local Action18 = getfenv().Action
		local Timing = getfenv().Timing

		local function f927(self, timing)
			local distance = self:distance(self.entity)
			local v3142 = Timing.new()
			v3142.hitbox = Vector3.new(20, 60, 20)
			local v3143 = 700 + distance * 2
			local v3144 = Action18.new()
			v3144._when = v3143
			v3144._type = v193
			v3144.hitbox = Vector3.new(20, 60, 20)
			v3144.name = string.format(
				"(%.2f studs, %dms) Close Shave Scout Parry",
				distance,
				v3143
			)
			self:action(v3142, v3144)
			task.wait(0.65)
			timing.duih = true
			timing.hitbox = Vector3.new(50, 90, 50)
			local v3145 = math.clamp(750 - distance * 10, 0, 300)
			local v3146 = Action18.new()
			v3146._when = v3145
			v3146._type = v193
			v3146.hitbox = Vector3.new(50, 90, 50)
			v3146.name = string.format(
				"(%.2f studs, %dms) Close Shave Main (duih)",
				distance,
				v3145
			)
			return (self:action(timing, v3146))
		end

		return f927
	
