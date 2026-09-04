	local t5016 = {}
	local v5338 = p1552("Utility/Logger")
	local t5017 = p1552("Utility/Maid")
	local players70 = game:GetService("Players")
	local replicatedStorage28 = game:GetService("ReplicatedStorage")
	local v5339 = t5017.new()
	local _ = setmetatable
	local t5018 = { __mode = "k" }
	local v5340 = setmetatable({}, t5018)
	local _ = setmetatable
	local t5019 = { __mode = "k" }
	local v5341 = setmetatable({}, t5019)
	local v5342 = 64

	local function f1821(p1553)
		local live13 = workspace:FindFirstChild("Live")
		if not live13 then
			return nil
		end
		local v5343 = nil
		local v5344 = v5342
		local _ = next
		local v5345, v5346
		v5346, v5345 = live13:GetChildren()
		while true do
			local v5347
			v5345, v5347 = next(v5346, v5345)
			if v5345 == nil then
				break
			end
			local humanoidRootPart77 = v5347:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart77 then
				local t5020 = humanoidRootPart77.Position - p1553
				local v5348 = t5020.X * t5020.X + t5020.Y * t5020.Y + t5020.Z * t5020.Z
				if v5348 < v5344 then
					v5343 = v5347
					v5344 = v5348
				end
			end
		end
		return v5343
	end

	local function f1822(p1554)
		if typeof(p1554) ~= "Instance" then
			return nil
		end
		local live14 = workspace:FindFirstChild("Live")
		if not live14 then
			return nil
		end
		if p1554.Parent == live14 then
			return p1554
		end
		local Parent15 = p1554.Parent
		while Parent15 and Parent15 ~= workspace do
			if Parent15.Parent == live14 then
				return Parent15
			end
			Parent15 = Parent15.Parent
		end
		return nil
	end

	local function f1823(p1555, range)
		local cf
		if range then
			cf = range.cf
		else
			cf = range
		end
		if range then
			range = range.range
		end
		if not (typeof(cf) == "CFrame" and typeof(range) == "number") then
			return
		end
		local v5349 = f1821(cf.Position)
		if not v5349 then
			return
		end
		local t5021 = shared.LarpantirX_LP
		if not t5021 then
			t5021 = players70.LocalPlayer
		end
		if t5021 then
			t5021 = t5021.Character
		end
		if v5349 == t5021 then
			return
		end
		local t5022 = { name = p1555, range = range, cf = cf, timestamp = os.clock() }
		v5341[v5349] = t5022
	end

	local function f1824(_, prop)
		if prop then
			prop = prop.prop
		end
		local v5350 = f1822(prop)
		if not v5350 then
			return
		end
		local t5023 = { since = os.clock(), weapon = prop }
		v5340[v5350] = t5023
	end

	local function f1825(_, prop2)
		if prop2 then
			prop2 = prop2.prop
		end
		local v5351 = f1822(prop2)
		if not v5351 then
			return
		end
		v5340[v5351] = nil
	end

	local v5352 = 1

	function t5016.isSwinging(p1556)
		local t5024 = v5340[p1556]
		if not t5024 then
			return false
		end
		if not (v5352 < os.clock() - t5024.since) then
			return true
		end
		v5340[p1556] = nil
		return false
	end

	local v5353 = 1.5

	function t5016.getLatestRange(p1557)
		local t5025 = v5341[p1557]
		if not t5025 then
			return nil
		end
		if not (v5353 < os.clock() - t5025.timestamp) then
			return t5025
		end
		v5341[p1557] = nil
		return nil
	end

	function t5016.getSwingInfo(p1558)
		return v5340[p1558]
	end

	local v5354 = 1

	function t5016.anyHostileSwingingWithin(p1559, p1560)
		if not (typeof(p1559) == "Vector3" and type(p1560) == "number") then
			return false
		end
		local t5026 = shared.LarpantirX_LP
		if not t5026 then
			t5026 = players70.LocalPlayer
		end
		if t5026 then
			t5026 = t5026.Character
		end
		local v5355 = os.clock()
		local _ = next
		local v5356 = v5340
		local v5357 = nil
		while true do
			local t5027
			v5357, t5027 = next(v5356, v5357)
			if v5357 == nil then
				break
			end
			if v5357 ~= t5026 then
				if v5354 < v5355 - t5027.since then
					v5340[v5357] = nil
				else
					local humanoidRootPart78 = v5357:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart78 then
						local t5028 = humanoidRootPart78.Position - p1559
						if t5028.X * t5028.X + t5028.Y * t5028.Y + t5028.Z * t5028.Z <= p1560 * p1560 then
							local t5029 = p1559 - humanoidRootPart78.Position
							local Magnitude19 = t5029.Magnitude
							if Magnitude19 < 0.001 then
								return true
							end
							if 0.5 <= humanoidRootPart78.CFrame.LookVector:Dot(t5029 / Magnitude19) then
								return true
							end
						end
					end
				end
			end
		end
		return false
	end

	local function f1826(p1561, p1562)
		if not p1561 then
			return
		end
		if p1561 == "FistRange" or p1561 == "LungeRange" or p1561 == "SwingRange" then
			return (f1823(p1561, p1562))
		end
		if p1561 == "WeaponTrail" then
			return (f1824(p1561, p1562))
		end
		if p1561 == "WeaponTrailOff" then
			return (f1825(p1561, p1562))
		end
	end

	function t5016.init()
		local requests16 = replicatedStorage28:WaitForChild("Requests", 10)
		if not requests16 then
			return (v5338.warn("RangeTelegraph.init - no Requests folder."))
		end
		local clientEffect2 = requests16:WaitForChild("ClientEffect", 10)
		local clientEffectLarge2 = requests16:WaitForChild("ClientEffectLarge", 10)
		local clientEffectDirect2 = requests16:WaitForChild("ClientEffectDirect", 10)
		if clientEffect2 then
			v5339:mark(clientEffect2.OnClientEvent:Connect(f1826))
		end
		if clientEffectLarge2 then
			v5339:mark(clientEffectLarge2.OnClientEvent:Connect(f1826))
		end
		if clientEffectDirect2 then
			v5339:mark(clientEffectDirect2.Event:Connect(f1826))
		end
		shared.LarpantirX_RangeTelegraph = t5016
	end

	function t5016.detach()
		v5339:clean()
		local _ = next
		local v5358 = v5340
		local v5359 = nil
		while true do
			local _
			v5359, _ = next(v5358, v5359)
			if v5359 == nil then
				break
			end
			v5340[v5359] = nil
		end
		local _ = next
		local v5360 = v5341
		local v5361 = nil
		while true do
			local _
			v5361, _ = next(v5360, v5361)
			if v5361 == nil then
				break
			end
			v5341[v5361] = nil
		end
		if shared.LarpantirX_RangeTelegraph == t5016 then
			shared.LarpantirX_RangeTelegraph = nil
		end
	end

	return t5016
