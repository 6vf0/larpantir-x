		local v3436 = getfenv().Action

		local function f1077(self, timing)
			timing.duih = false
			timing.fhb = false
			local v3437 = v3436.new()
			v3437._when = 350
			v3437._type = v193
			v3437.hitbox = Vector3.new(20, 20, 25)
			v3437.name = string.format(
				"(1) (%.2f) Dynamic Railblade Crit Timing",
				self.track.Speed
			)
			self:action(timing, v3437)
			repeat
				task.wait()
			until 0.5 <= self.track.TimePosition or not self.track.IsPlaying
			if not self.track.IsPlaying then
				return
			end
			timing.duih = true
			timing.hitbox = Vector3.new(20, 15, 20)
			timing.fhb = true
			local v3438 = v3436.new()
			v3438._when = 0
			v3438._type = v193
			v3438.name = string.format(
				"(2) (%.2f) Dynamic Railblade Crit Timing",
				self.track.Speed
			)
			self:action(timing, v3438)
		end

		return f1077
	
