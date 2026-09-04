		local Action51 = getfenv().Action
		local RepeatInfo3 = getfenv().RepeatInfo
		local Latency13 = getfenv().Latency

		local function f972(self, timing)
			if not self.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			local rarm3 = self.entity:FindFirstChild("RArm3")
			if not rarm3 then
				return
			end
			if not rarm3:WaitForChild("Attach", 0.1) then
				local action = Action51.new()
				action._when = 1400
				action._type = v193
				action.hitbox = Vector3.new(800, 800, 800)
				action.name = "Ethiron Blind Timing"
				self:action(timing, action)
				return
			end
			local info = RepeatInfo3.new(timing, Latency13.rdelay(), self:uid(10))
			info.track = self.track
			timing.mat = 3000
			timing.fhb = false
			timing.ieae = true
			timing.iae = true
			timing.rpue = true
			timing.duih = false
			timing.imdd = 0
			timing.imxd = 1000
			timing._rsd = 800
			timing._rpd = 150
			return (self:srpue(self.entity, timing, info))
		end

		return f972
	
