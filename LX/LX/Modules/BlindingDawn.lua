		local Waiter = getfenv().Waiter
		local RepeatInfo = getfenv().RepeatInfo
		local Latency3 = getfenv().Latency

		local function f913(self, timing)
			local humanoid = self.entity:FindFirstChild("Humanoid")
			if not humanoid then
				return
			end
			local animator = humanoid:FindFirstChild("Animator")
			if not animator then
				return
			end
			timing.fhb = false
			timing.duih = true
			timing.rpue = true
			timing._rsd = 500
			timing._rpd = 150
			timing.hitbox = Vector3.new(60, 20, 60)
			local track = Waiter.fet("rbxassetid://10622235550", animator)
			local info = RepeatInfo.new(timing, Latency3.rdelay(), self:uid(10))
			info.track = track
			self:srpue(self.entity, timing, info)
		end

		return f913
	
