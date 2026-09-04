	LPH_ATTRIBUTES(VM(NONE))
	local t5178 = {}
	t5178.__index = t5178

	function t5178:get(p1609)
		local v5509 = self.talents[string.lower(p1609)]
		if not v5509 then
			v5509 = self.mantras[string.lower(p1609)]
		end
		return v5509
	end

	function t5178:possible(p1610, p1611)
		local get3 = self:get(p1610)
		if not get3 then
			return false
		end
		local reqs2 = get3.reqs
		if not reqs2 then
			return false
		end
		local t5179 = {}
		for v5510, v5511 in pairs(reqs2.base) do
			t5179[v5510] = v5511
		end
		for v5512, v5513 in pairs(reqs2.weapon) do
			t5179[v5512] = v5513
		end
		for v5514, v5515 in pairs(reqs2.attunement) do
			t5179[v5514] = v5515
		end
		return (p1611:possible(t5179))
	end

	function t5178:load(p1612)
		if typeof(p1612.talents) == "table" then
			self.talents = p1612.talents
		end
		if typeof(p1612.mantras) == "table" then
			self.mantras = p1612.mantras
		end
	end

	function t5178.new(p1613)
		local v5516 = setmetatable({}, t5178)
		v5516.talents = {}
		v5516.mantras = {}
		if p1613 then
			v5516:load(p1613)
		end
		return v5516
	end

	return t5178
