		local v3769 = getfenv().Action
		local RepeatInfo8 = getfenv().RepeatInfo
		local Latency40 = getfenv().Latency

		local function f1215(self, timing)
			local info = RepeatInfo8.new(timing, Latency40.rdelay(), self:uid(10))
			info.track = self.track
			v3769.new()
			timing.fhb = false
			timing.rpue = true
			timing.duih = true
			timing.imdd = 0
			timing.imxd = 100
			timing._rsd = 450
			timing._rpd = 500
			timing.hitbox = Vector3.new(18, 15, 27)
			self:srpue(self.entity, timing, info)
		end

		return f1215
	
