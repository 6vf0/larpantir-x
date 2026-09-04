	local t714 = { calling = false }
	local game6 = game
	local v931 = game6
	local Players = "Players"
	local v932 = game6.GetService(v931, Players)
	v931 = nil
	Players = nil
	local v933 = os.clock()
	local v934 = os.clock()

	local function f383(p219)
		if not (p219 and islclosure(p219)) then
			return false
		end
		local t715 = debug.getinfo(p219)
		if not (t715.name == nil or t715.name == "") then
			return false
		end
		local t716 = debug.getconstants(p219)
		if not (#t716 == 1 and t716[1] == "Destroy") then
			return false
		end
		if debug.getupvalues(p219) then
			return true
		end
		return false
	end

	function t714.glrf()
		if Players and os.clock() - v934 <= 2 then
			return Players
		end
		local _ = next
		local v935, v936
		v936, v935 = getconnections(v932.PlayerRemoving)
		while true do
			local t717
			v935, t717 = next(v936, v935)
			if v935 == nil then
				break
			end
			local Function = t717.Function
			if f383(Function) then
				local condition74 = debug.getupvalues(Function)
				if condition74 then
					local v937 = condition74[2]
					v934 = os.clock()

					local function f384()
						if t714.calling then
							return
						end
						t714.calling = true
						v937()
						t714.calling = false
					end

					Players = f384
					return Players
				end
			end
		end
		return nil
	end

	function t714.gld()
		if v931 and os.clock() - v933 <= 2 then
			return v931
		end
		local _ = next
		local v938, v939
		v939, v938 = getconnections(v932.PlayerRemoving)
		while true do
			local t718
			v938, t718 = next(v939, v938)
			if v938 == nil then
				break
			end
			local Function2 = t718.Function
			if f383(Function2) then
				local condition75 = debug.getupvalues(Function2)
				if condition75 then
					local v940 = condition75[1]
					v931 = v940
					v933 = os.clock()
					return v940
				end
			end
		end
		return nil
	end

	return t714
