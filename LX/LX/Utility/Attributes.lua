	local function f1751()
		local t4922 = {}

		function t4922.isNotAtCap(p1500, p1501, token18)
			local v5140
			v5140 = token18 == "" and 100 or tonumber(token18)
			local v5141
			v5141 = v5140 == 0 and 100 or v5140
			local _ = tonumber
			local GetAttribute41 = p1500:GetAttribute(p1501)
			if not GetAttribute41 then
				GetAttribute41 = 0
			end
			local v5142 = tonumber(GetAttribute41)
			if v5142 and not (v5141 <= v5142) then
				return true
			end
			return false
		end

		return t4922
	end

	return (f1751())
