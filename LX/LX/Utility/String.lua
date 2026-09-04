	local v1306 = -1
	local t805 = {}
	local t806 = {}
	while true do
		v1306 = v1306 + 1
		if not (v1306 <= 255) then
			break
		end
		t806[string.char(v1306)] = v1306
	end

	function t805.tba(str)
		local idx = 1
		local chars = {}
		if #str == 0 then
			return {}
		end
		repeat
			chars[idx] = t806[str:sub(idx, idx)]
			idx = idx + 1
		until idx == #str + 1
		return chars
	end

	return t805
