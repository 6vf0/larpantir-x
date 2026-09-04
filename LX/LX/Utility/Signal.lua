	local v905 = p193("Utility/Logger")
	local v906 = p193("Utility/Profiler")
	local t708 = {}
	t708.__index = t708
	local shared4 = shared
	local v907 = shared.LarpantirX_Perf
	if not v907 then
		v907 = {}
	end
	shared4.LarpantirX_Perf = v907
	local shared5 = shared
	local v908 = shared.LarpantirX_PerfCount
	if not v908 then
		v908 = {}
	end
	shared5.LarpantirX_PerfCount = v908
	local LarpantirX_Perf = shared.LarpantirX_Perf
	local LarpantirX_PerfCount = shared.LarpantirX_PerfCount
	local clock = os.clock
	local v909
	if type(setthreadidentity) == "function" then
		v909 = setthreadidentity
	elseif type(setidentity) == "function" then
		v909 = setidentity
	else
		v909 = nil
		if syn then
			v909 = nil
			if type(syn.set_thread_identity) == "function" then
				v909 = syn.set_thread_identity
			end
		end
	end

	function t708:connect(p194, p195)
		local function f375(p196)
			v905.trace("onEventFunctionError - (%s) - %s", p194, p196)
		end

		local function f376(...) -- FIX: varargs dropped from signature
			if v909 then
				pcall(v909, 8)
			end
			if shared.LarpantirX_Dying then
				return
			end
			local v910 = clock()
			local v911 = xpcall(p195, f375, ...) -- FIX: arguments were dropped
			local v912 = p194
			local v913 = LarpantirX_Perf[p194]
			if not v913 then
				v913 = 0
			end
			LarpantirX_Perf[v912] = v913 + (clock() - v910) * 1000
			local v914 = p194
			local v915 = LarpantirX_PerfCount[p194]
			if not v915 then
				v915 = 0
			end
			LarpantirX_PerfCount[v914] = v915 + 1
			return v911
		end

		return (self.signal:Connect(v906.wrap(p194, f376)))
	end

	function t708.new(p197)
		local v916 = setmetatable({}, t708)
		v916.signal = p197
		return v916
	end

	return t708
