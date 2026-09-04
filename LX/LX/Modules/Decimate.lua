		local Action30 = getfenv().Action
		local Latency9 = getfenv().Latency

		local function f943(self, timing)
			local humanoidRootPart = self.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return
			end
			local v3173 = 0.1 - Latency9.rtt()
			if 0 < v3173 then
				task.wait(v3173)
			end
			timing.iae = true
			if not (humanoidRootPart:FindFirstChild("REP_SOUND_3755634435") and
				not humanoidRootPart:FindFirstChild("REP_SOUND_16022272502") and
				not humanoidRootPart:FindFirstChild("REP_SOUND_16528213414")) then
				local v3174 = Action30.new()
				v3174._when = 400
				v3174._type = v193
				v3174.hitbox = Vector3.new(20, 20, 20)
				v3174.name = "Decimate Normal"
				self:action(timing, v3174)
				return
			end
			local v3175 = Action30.new()
			v3175._when = 0
			v3175._type = "Start Block"
			v3175.hitbox = Vector3.new(45, 25, 45)
			v3175.name = "Float Start Block"
			self:action(timing, v3175)
			local v3176 = Action30.new()
			v3176._when = 850
			v3176._type = "End Block"
			v3176.name = "Float End Block"
			v3176.ihbc = true
			return (self:action(timing, v3176))
		end

		return f943
	
