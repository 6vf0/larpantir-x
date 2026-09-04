	local t4543 = {}
	t4543.__index = t4543

	function t4543:last(p1159)
		local v4029, v4030
		local _ = next
		local ash = self.ash
		local v4031 = nil
		while true do
			local v4032
			v4031, v4032 = next(ash, v4031)
			if v4031 == nil then
				break
			end
			if not (p1159 <= v4031 or v4030 and v4031 <= v4030) then
				v4029 = v4032
				v4030 = v4031
			end
		end
		return v4029, v4030
	end

	function t4543:astrack(p1160)
		local v4033 = os.clock() - self.base
		if self:last(v4033) == p1160 then
			return
		end
		self.ash[v4033] = p1160
	end

	function t4543.new(p1161)
		local v4034 = setmetatable({}, t4543)
		v4034.base = os.clock()
		v4034.entity = p1161
		v4034.ash = {}
		return v4034
	end

	return t4543
