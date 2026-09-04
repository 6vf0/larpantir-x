		local _ = getfenv().PartTiming
		local Action50 = getfenv().Action

		local function f969(p793)
			local _ = next
			local v3200 = nil
			while true do
				local t4361
				v3200, t4361 = next(p793, v3200)
				if v3200 == nil then
					break
				end
				if t4361.Parent then
					return true
				end
			end
			return false
		end

		local ProjectileTracker9 = getfenv().ProjectileTracker
		local Latency12 = getfenv().Latency

		local function f970(p794, p795)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f971(p796)
				local v3201
				v3201 = p796.Name == "IntBangs"
				return v3201
			end

			local v3202 = ProjectileTracker9.new(f971)
			if p794:distance(p794.entity) <= 20 then
				local v3203 = Action50.new()
				v3203._when = 500
				v3203._type = "Start Block"
				v3203.name = "Close Ether Barrage Start"
				v3203.ihbc = true
				p794:action(p795, v3203)
				local v3204 = Action50.new()
				v3204._when = 1000
				v3204._type = "End Block"
				v3204.name = "Close Ether Barrage End"
				v3204.ihbc = true
				return (p794:action(p795, v3204))
			end
			task.wait(0.7 - Latency12.rtt())
			local wait5 = v3202:wait()
			if not wait5 then
				return
			end
			local t4362 = {}
			for _, value52 in pairs(wait5:GetChildren()) do
				if value52:IsA("BasePart") and value52.Name:match("etherorb") then
					t4362[#t4362 + 1] = value52
				end
			end
			local v3205 = false
			while task.wait() do
				local _ = next
				local v3206 = nil
				while true do
					local t4363
					v3206, t4363 = next(t4362, v3206)
					if v3206 == nil then
						break
					end
					if not f969(t4362) then
						local v3207 = Action50.new()
						v3207._when = 0
						v3207._type = "End Block"
						v3207.name = "Ether Barrage End"
						v3207.ihbc = true
						return (p794:action(p795, v3207))
					end
					if t4363 and t4363.Parent and not (30 <= p794:distance(t4363)) and not v3205 then
						local v3208 = Action50.new()
						v3208._when = 0
						v3208._type = "Start Block"
						v3208.name = "Ether Barrage Start"
						v3208.ihbc = true
						p794:action(p795, v3208)
						v3205 = true
					end
				end
			end
		end

		return f970
	
