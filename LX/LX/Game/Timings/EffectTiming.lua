	local v2903 = p601("Game/Timings/Timing")
	local _ = setmetatable
	local t4276 = { __index = v2903 }
	local v2904 = setmetatable({}, t4276)
	v2904.__index = v2904

	function v2904:id()
		return self.ename
	end

	function v2904:equals(p602)
		if not v2903.equals(self, p602) then
			return false
		end
		if self.ename ~= p602.ename then
			return false
		end
		if self.ilp ~= p602.ilp then
			return false
		end
		if self.flp == p602.flp then
			return true
		end
		return false
	end

	function v2904:load(p603)
		v2903.load(self, p603)
		if typeof(p603.ename) == "string" then
			self.ename = p603.ename
		end
		if typeof(p603.ilp) == "boolean" then
			self.ilp = p603.ilp
		end
		if typeof(p603.flp) == "boolean" then
			self.flp = p603.flp
		end
	end

	function v2904:clone()
		local v2905 = setmetatable(v2903.clone(self), v2904)
		v2905.ename = self.ename
		v2905._rpd = self._rpd
		v2905._rsd = self._rsd
		v2905.rpue = self.rpue
		v2905.ilp = self.ilp
		v2905.flp = self.flp
		return v2905
	end

	function v2904:serialize()
		local v2906 = v2903.serialize(self)
		v2906.ename = self.ename
		v2906.ilp = self.ilp
		v2906.flp = self.flp
		return v2906
	end

	function v2904.new(p604)
		local v2907 = setmetatable(v2903.new(), v2904)
		v2907.ename = ""
		v2907.ilp = false
		v2907.flp = false
		if p604 then
			v2907:load(p604)
		end
		return v2907
	end

	return v2904
