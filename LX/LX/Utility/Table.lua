	local t802 = {}

	function t802.slice(p326, p327, p328)
		local stack13 = {}
		if p327 == nil then
			p327 = 1
		elseif p327 < 0 then
			p327 = #p326 + p327 + 1
		end
		if p328 == nil then
			p328 = #p326
		elseif p328 < 0 then
			p328 = #p326 + p328 + 1
		end
		local v1290 = p327 - 1
		while true do
			v1290 = v1290 + 1
			if not (v1290 <= p328) then
				break
			end
			table.insert(stack13, p326[v1290])
		end
		return stack13
	end

	function t802:find(p329)
		local _ = next
		local v1291 = nil
		while true do
			local v1292
			v1291, v1292 = next(self, v1291)
			if v1291 == nil then
				break
			end
			if p329(v1292, v1291) then
				return v1291, v1292
			end
		end
	end

	return t802
