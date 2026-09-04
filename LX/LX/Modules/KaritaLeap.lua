		local Action91 = getfenv().Action
		local players29 = game:GetService("Players")

		local function f1038(self, timing)
			timing.iae = true
			timing.ieae = true
			local v3331 = os.clock()
			while not (self.track and 0.215 <= self.track.TimePosition or
				10 < os.clock() - v3331) do
				task.wait()
			end
			local distance = self:distance(self.entity)
			local v3332 = 0
			local t4391 = players29.LocalPlayer
			if t4391 then
				t4391 = t4391.Character
			end
			if t4391 then
				t4391 = t4391:FindFirstChild("HumanoidRootPart")
			end
			local t4392 = self.entity
			if t4392 then
				t4392 = self.entity:FindFirstChild("HumanoidRootPart")
			end
			if t4391 and t4392 then
				local t4393 = t4392.Position - t4391.Position
				if 0.01 < t4393.Magnitude then
					local Unit3 = t4393.Unit
					v3332 = -(t4392.AssemblyLinearVelocity - t4391.AssemblyLinearVelocity):Dot(Unit3)
				end
			end
			local v3333 = math.min(300 + distance * 7.5, 700)
			local v3334 = math.clamp(distance - v3332 * (v3333 / 1000), 0, 200)
			local v3335 = Action91.new()
			v3335._when = 300
			v3335._type = v193
			v3335.hitbox = Vector3.new(20, 20, 60)
			v3335.name = string.format(
				"Dynamic Karita Leap Timing [d=%.1f→%.1f, close=%.1f]",
				distance,
				v3334,
				v3332
			)
			timing.bp = true
			timing.bpd = 0.2
			timing.bpw = 0.3
			timing.fhb = true
			timing.hso = 20
			return (self:action(timing, v3335))
		end

		return f1038
	
