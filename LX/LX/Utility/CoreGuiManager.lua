	LPH_ATTRIBUTES(VM(NONE))
	local t745 = {}
	local t746 = {}

	function t745.imark(p273)
		t746[#t746 + 1] = p273
		return p273
	end

	function t745.set()
		local coreGui2 = game:GetService("CoreGui")
		local _ = next
		local v1021 = t746
		local v1022 = nil
		while true do
			local v1023
			v1022, v1023 = next(v1021, v1022)
			if v1022 == nil then
				break
			end
			v1023.Parent = coreGui2
		end
		return t746
	end

	function t745.clear()
		local _ = next
		local v1024 = t746
		local v1025 = nil
		while true do
			local v1026
			v1025, v1026 = next(v1024, v1025)
			if v1025 == nil then
				break
			end
			v1026:Destroy()
		end
		t746 = {}
	end

	return t745
