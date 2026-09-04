	LPH_ATTRIBUTES(VM(NONE)) -- FIX: Sea Optimizer runs in the visual/update path and must remain outside the VM.
	local t4899 = {}
	local v5068 = p1477("Utility/Configuration")
	local v5069 = p1477("Utility/Logger")
	local game10 = game
	local v5070 = game10
	local ReplicatedStorage2 = "ReplicatedStorage"
	local v5071 = game10.GetService(v5070, ReplicatedStorage2)
	v5070 = nil
	ReplicatedStorage2 = nil
	local v5072 = false
	local v5073 = 0
	local t4900 = {}
	local sin = math.sin
	local floor2 = math.floor
	local identity = CFrame.identity
	local v5074 = 0.25
	local v5075 = 8
	local v5076 = 1

	local function f1732(p1478, p1479)
		local v5077 = floor2(p1478.X * v5074) * 33554432 + floor2(p1478.Z * v5074) * 1024 + floor2(p1479 * v5075)
		local v5078 = t4900[v5077]
		if v5078 then
			return v5078
		end
		local v5079 = ReplicatedStorage2(p1478, p1479)
		t4900[v5077] = v5079
		local v5080 = os.clock()
		if v5076 < v5080 - v5073 then
			t4900 = {}
			v5073 = v5080
		end
		return v5079
	end

	local v5081 = 0.1
	local v5082 = 1
	local v5083 = 0.5
	local v5084 = 0.1
	local new23 = Vector3.new

	local function f1733(p1480, p1481)
		local t4901 = {
			Position = new23(
				0,
				sin(p1480.X * v5081 + p1481 * v5082) * v5083 + sin(p1480.Z * v5084 + p1481 * v5082 * 0.7) * v5083,
				0
			),
			Rotation = identity
		}
		return t4901
	end

	function t4899.install()
		if v5072 then
			return
		end
		if not v5070 then
			local v5085 = v5071:FindFirstChild("Modules")
			if v5085 then
				v5085 = v5085:FindFirstChild("Waves")
			end
			if not v5085 then
				return (v5069.warn("SeaOptimizer: ReplicatedStorage.Modules.Waves not found, skipping."))
			end
			local t4902, v5086
			v5086, t4902 = pcall(p1477, v5085)
			if not (v5086 and type(t4902) == "table" and type(t4902.getWaveAt) == "function") then
				return (v5069.warn("SeaOptimizer: Waves module shape unexpected, skipping."))
			end
			v5070 = t4902
			ReplicatedStorage2 = t4902.getWaveAt
		end
		local Cache = v5068.expectOptionValue("SeaOptimizerMode")
		if not Cache then
			Cache = "Cache"
		end
		if Cache == "Cheap" then
			v5070.getWaveAt = f1733
		else
			t4900 = {}
			v5073 = os.clock()
			v5070.getWaveAt = f1732
		end
		v5072 = true
	end

	function t4899.uninstall()
		if not (v5072 and v5070 and ReplicatedStorage2) then
			return
		end
		v5070.getWaveAt = ReplicatedStorage2
		t4900 = {}
		v5072 = false
	end

	function t4899.toggle(p1482)
		if p1482 then
			t4899.install()
		else
			t4899.uninstall()
		end
	end

	function t4899.init()
		if v5068.expectToggleValue("SeaOptimizer") then
			t4899.install()
		end
	end

	function t4899.detach()
		t4899.uninstall()
	end

	return t4899
