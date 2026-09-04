		local v3477 = getfenv().Action
		local Mantra18 = getfenv().Mantra
		local Latency30 = getfenv().Latency

		local function f1090(self, timing)
			timing.iae = true
			timing.ieae = true
			local v3478 = os.clock()
			while not (self.track and 0.18 <= self.track.TimePosition or
				10 < os.clock() - v3478) do
				task.wait()
			end
			local data = Mantra18.data(self.entity, "Mantra:RevengeAgility{{Revenge}}")
			local v3479 = data.rush * 12.2
			local v3480 = data.drift * 6.2
			timing.ffh = true
			local _ = math.max
			local v3481 = self.track and self.track.Speed or 1
			local v3482 = math.max(v3481, 0.1)
			local v3483 = v3477.new()
			v3483._when = math.max(0, math.floor(300 / v3482 - Latency30.rtt() * 1000))
			v3483._type = v193
			v3483.hitbox = Vector3.new(15, 15, 34 + (v3479 + v3480))
			v3483.name = string.format("(%.2f) Dynamic Revenge Timing", v3482)
			timing.bp = true
			timing.bpd = 0.2
			timing.bpw = 0.3
			self:action(timing, v3483)
		end

		return f1090
	
