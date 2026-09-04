		local v3365 = getfenv().Action
		local Latency25 = getfenv().Latency

		local function f1049(self, timing)
			task.wait(0.5 - Latency25.rtt())
			timing.ieae = true
			timing.iae = true
			local t4400 = self.entity:FindFirstChild("SpikeBall")
			if not t4400 then
				t4400 = self.entity:FindFirstChild("SpikeBall2")
			end
			if not t4400 then
				local v3366 = os.clock()
				while os.clock() < v3366 + 2 do
					t4400 = self.entity:FindFirstChild("SpikeBall")
					if not t4400 then
						t4400 = self.entity:FindFirstChild("SpikeBall2")
					end
					if t4400 then
						break
					end
					task.wait()
				end
			end
			if not t4400 then
				return
			end
			local isBlocking = false
			while task.wait() do
				if not (t4400 and t4400.Parent) then
					local v3368 = v3365.new()
					v3368._when = 0
					v3368._type = "End Block"
					v3368.ihbc = true
					v3368.name = "Metal Ball End"
					return (self:action(timing, v3368))
				end
				if not (isBlocking or 30 <= self:distance(self.entity)) then
					local v3369 = v3365.new()
					v3369._when = 0
					v3369.ihbc = true
					v3369._type = "Start Block"
					v3369.name = "Metal Ball Block"
					self:action(timing, v3369)
					isBlocking = true
				end
			end
		end

		return f1049
	
