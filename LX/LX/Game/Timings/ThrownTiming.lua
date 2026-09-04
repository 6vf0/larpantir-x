	local v2865 = p570("Game/Timings/Timing")
	local _ = setmetatable
	local t4265 = { __index = v2865 }
	local v2866 = setmetatable({}, t4265)
	v2866.__index = v2866

	function v2866:id()
		return self.tname
	end

	function v2866:load(p571)
		v2865.load(self, p571)
		if typeof(p571.tname) == "string" then
			self.tname = p571.tname
		end
		if typeof(p571.uhc) == "boolean" then
			self.uhc = p571.uhc
		end
		if typeof(p571.pfx) == "boolean" then
			self.pfx = p571.pfx
		end
		if typeof(p571.pis) == "boolean" then
			self.pis = p571.pis
		end
	end

	function v2866:equals(p572)
		if not v2865.equals(self, p572) then
			return false
		end
		if self.tname ~= p572.tname then
			return false
		end
		if self.uhc ~= p572.uhc then
			return false
		end
		if self.pfx ~= p572.pfx then
			return false
		end
		if self.pis == p572.pis then
			return true
		end
		return false
	end

	function v2866:clone()
		local v2867 = setmetatable(v2865.clone(self), v2866)
		v2867.tname = self.tname
		v2867.uhc = self.uhc
		v2867.pfx = self.pfx
		v2867.pis = self.pis
		return v2867
	end

	function v2866:serialize()
		local v2868 = v2865.serialize(self)
		v2868.tname = self.tname
		v2868.uhc = self.uhc
		v2868.pfx = self.pfx
		v2868.pis = self.pis
		return v2868
	end

	function v2866.new(p573)
		local v2869 = setmetatable(v2865.new(), v2866)
		v2869.tname = ""
		v2869.uhc = false
		v2869.pfx = false
		v2869.pis = false
		if p573 then
			v2869:load(p573)
		end
		return v2869
	end

	return v2866
