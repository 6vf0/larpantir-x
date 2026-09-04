	local Stats = "Stats"
	local t843 = {}
	local GetService3 = game:GetService(Stats)
	Stats = 0.05

	function t843.rdelay()
		return (math.max(t843.rtt() / 2, 0))
	end

	function t843.sdelay()
		return (math.max(t843.rtt() / 2, 0))
	end

	function t843.rtt(...)
		local f515 = nil
		local v1362 = GetService3:FindFirstChild("Network")
		if v1362 then
			v1362 = v1362:FindFirstChild("ServerStatsItem")
		end
		if v1362 then
			f515 = v1362
			v1362 = v1362:FindFirstChild("Data Ping")
		end
		if not v1362 then
			return Stats
		end
		local pcall5 = pcall
		local v1363, v1364
		v1364, v1363 = pcall(v1362.GetValue, v1362) -- FIX: variables swapped; pcall5 held pcall
		if v1364 and type(v1363) == "number" then
			Stats = v1363 / 1000
		end
		return Stats
	end

	return t843
