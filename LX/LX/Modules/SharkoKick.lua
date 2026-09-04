		local v3587 = getfenv().Action
		local Latency35 = getfenv().Latency

		local function f1143(self, timing)
			if not self.entity.Name:match("mecha") then
				local v3588 = v3587.new()
				v3588._when = 530
				v3588._type = "Dodge"
				v3588.hitbox = Vector3.new(25, 70, 25)
				v3588.name = "Normal Kick Timing"
				return (self:action(timing, v3588))
			end
			local v3589 = v3587.new()
			v3589._when = 0
			v3589._type = "Dodge"
			v3589.hitbox = Vector3.new(25, 70, 25)
			v3589.name = "Normal Kick Timing"
			local v3590 = os.clock()
			while task.wait() and not (0.6 - Latency35.rtt() < os.clock() - v3590) do
				if not (self.track.TimePosition < 0.2 or self.track.Speed ~= 0) then
					v3589._when = 280
					v3589._type = "Dodge"
				end
			end
			return (self:action(timing, v3589))
		end

		return f1143
	
