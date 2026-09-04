	local v2893 = p592("Game/Timings/Timing")
	local _ = setmetatable
	local t4274 = { __index = v2893 }
	local v2894 = setmetatable({}, t4274)
	v2894.__index = v2894

	function v2894:id()
		return self._id
	end

	function v2894:equals(p593)
		if not v2893.equals(self, p593) then
			return false
		end
		if self._id ~= p593._id then
			return false
		end
		if self.alp == p593.alp then
			return true
		end
		return false
	end

	function v2894:load(p594)
		v2893.load(self, p594)
		if typeof(p594._id) == "string" then
			self._id = p594._id
		end
		if typeof(p594.alp) == "boolean" then
			self.alp = p594.alp
		end
	end

	function v2894:clone()
		local v2895 = setmetatable(v2893.clone(self), v2894)
		v2895._id = self._id
		v2895.alp = self.alp
		return v2895
	end

	function v2894:serialize()
		local v2896 = v2893.serialize(self)
		v2896._id = self._id
		v2896.alp = self.alp
		return v2896
	end

	function v2894.new(p595)
		local v2897 = setmetatable(v2893.new(), v2894)
		v2897._id = ""
		v2897.rpue = false
		v2897._rsd = 0
		v2897._rpd = 0
		v2897.alp = false
		if p595 then
			v2897:load(p595)
		end
		return v2897
	end

	return v2894
