		local Action19 = getfenv().Action
		local Timing2 = getfenv().Timing

		local function f928(self, timing)
			local dist = self:distance(self.entity)
			local v3147 = Timing2.new()
			v3147.fhb = false
			v3147.hitbox = Vector3.new(18, 18, 18)
			local v3148 = timing.name
			if not v3148 then
				v3148 = "CrescentCrit"
			end
			v3147.name = v3148 .. "_Scout"
			local v3149 = Action19.new()
			v3149._when = 500
			v3149._type = v193
			v3149.hitbox = Vector3.new(18, 18, 18)
			v3149.svrv = true
			v3149.name = string.format("(%.2f) Crescent Crit Scout Parry", dist)
			self:action(v3147, v3149)
			task.wait(0.45)
			timing.fhb = true
			timing.duih = true
			timing.hitbox = Vector3.new(25, 25, 25)
			local v3150 = Action19.new()
			v3150._when = 300
			v3150._type = v193
			v3150.hitbox = Vector3.new(25, 25, 25)
			v3150.svrv = true
			v3150.name = string.format("(%.2f) Crescent Crit Main (duih)", dist)
			return (self:action(timing, v3150))
		end

		return f928
	
