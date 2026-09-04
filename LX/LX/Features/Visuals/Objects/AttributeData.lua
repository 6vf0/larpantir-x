	LPH_ATTRIBUTES(VM(NONE))
	local t5180 = {}
	t5180.__index = t5180

	function t5180:possible(items30)
		local v5517 = math.max(
			self.base.Intelligence,
			self.base.Willpower,
			self.base.Charisma
		)
		local v5518 = math.max(
			self.base.Strength,
			self.base.Fortitude,
			self.base.Agility
		)
		for v5519, v5520 in pairs(items30) do
			if self.weapon[v5519] and self.weapon[v5519] < v5520 then
				return false
			end
			if self.attunement[v5519] and self.attunement[v5519] < v5520 then
				return false
			end
			if self.base[v5519] and self.base[v5519] < v5520 then
				return false
			end
			if v5519 == "Mind" and v5517 < v5520 then
				return false
			end
			if v5519 == "Body" and v5518 < v5520 then
				return false
			end
		end
		return true
	end

	function t5180:points()
		local v5521 = 0
		for _, v5522 in pairs(self.weapon) do
			v5521 = v5521 + v5522
		end
		for _, v5523 in pairs(self.attunement) do
			v5521 = v5521 + v5523
		end
		for _, v5524 in pairs(self.base) do
			v5521 = v5521 + v5524
		end
		return v5521
	end

	function t5180:compare(p1614)
		for v5525, v5526 in pairs(self.weapon) do
			if p1614.weapon[v5525] ~= v5526 then
				return false
			end
		end
		for v5527, v5528 in pairs(self.attunement) do
			if p1614.attunement[v5527] ~= v5528 then
				return false
			end
		end
		for v5529, v5530 in pairs(self.base) do
			if p1614.base[v5529] ~= v5530 then
				return false
			end
		end
		return true
	end

	function t5180:load(p1615)
		if typeof(p1615.weapon) == "table" then
			self.weapon = p1615.weapon
		end
		if typeof(p1615.attunement) == "table" then
			self.attunement = p1615.attunement
		end
		if typeof(p1615.base) == "table" then
			self.base = p1615.base
		end
	end

	function t5180.new(p1616)
		local v5531 = setmetatable({}, t5180)
		v5531.weapon = {}
		v5531.attunement = {}
		v5531.base = {}
		if p1616 then
			v5531:load(p1616)
		end
		return v5531
	end

	return t5180
