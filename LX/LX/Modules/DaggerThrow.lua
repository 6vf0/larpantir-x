		local Action29 = getfenv().Action
		local _ = getfenv().ProjectileTracker

		local function f941(p746)
			local _ = next
			local v3168 = nil
			while true do
				local t4352
				v3168, t4352 = next(p746, v3168)
				if v3168 == nil then
					break
				end
				if t4352.Parent and t4352:FindFirstChild("PointLight") then
					return true
				end
			end
			return false
		end

		local Latency8 = getfenv().Latency

		local function f942(p747, p748)
			p748.drl = true
			local thrown6 = workspace:FindFirstChild("Thrown")
			if not thrown6 then
				return
			end
			task.wait(0.7 - Latency8.rtt())
			local t4353 = {}
			for _, value51 in pairs(thrown6:GetChildren()) do
				if value51:IsA("BasePart") and value51.Name:match("LightningMote") then
					t4353[#t4353 + 1] = value51
				end
			end
			local v3169 = false
			while task.wait() do
				local _ = next
				local v3170 = nil
				while true do
					local t4354
					v3170, t4354 = next(t4353, v3170)
					if v3170 == nil then
						break
					end
					if not f941(t4353) then
						local v3171 = Action29.new()
						v3171._when = 0
						v3171._type = "End Block"
						v3171.name = "Fleeting Sparks End"
						v3171.ihbc = true
						return (p747:action(p748, v3171))
					end
					if t4354 and t4354.Parent and not (50 <= p747:distance(t4354)) and not v3169 then
						local v3172 = Action29.new()
						v3172._when = 0
						v3172._type = "Start Block"
						v3172.name = "Fleeting Sparks Start"
						v3172.ihbc = true
						p747:action(p748, v3172)
						v3169 = true
					end
				end
			end
		end

		return f942
	
