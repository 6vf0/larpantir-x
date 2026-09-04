	local v2898 = p596("Game/Timings/Timing")
	local _ = setmetatable
	local t4275 = { __index = v2898 }
	local v2899 = setmetatable({}, t4275)
	v2899.__index = v2899

	function v2899:id()
		return self.pname
	end

	function v2899.load(p597, p598) -- FIX: was named .new, clobbered by the real .new at L66422
		v2898.load(p597, p598)
		if typeof(p598.pname) == "string" then
			p597.pname = p598.pname
		end
		if typeof(p598.uhc) == "boolean" then
			p597.uhc = p598.uhc
		end
		if typeof(p598.pfx) == "boolean" then
			p597.pfx = p598.pfx
		end
		if typeof(p598.pis) == "boolean" then
			p597.pis = p598.pis
		end
	end

	function v2899:equals(p599)
		if not v2898.equals(self, p599) then
			return false
		end
		if self.pname ~= p599.pname then
			return false
		end
		if self.uhc ~= p599.uhc then
			return false
		end
		if self.pfx ~= p599.pfx then
			return false
		end
		if self.pis == p599.pis then
			return true
		end
		return false
	end

	function v2899:clone()
		local v2900 = setmetatable(v2898.clone(self), v2899)
		v2900.pname = self.pname
		v2900.uhc = self.uhc
		v2900.pfx = self.pfx
		v2900.pis = self.pis
		return v2900
	end

	function v2899:serialize()
		local v2901 = v2898.serialize(self)
		v2901.pname = self.pname
		v2901.uhc = self.uhc
		v2901.pfx = self.pfx
		v2901.pis = self.pis
		return v2901
	end

	function v2899.new(p600)
		local v2902 = setmetatable(v2898.new(), v2899)
		v2902.pname = ""
		v2902.uhc = false
		v2902.pfx = false
		v2902.pis = false
		if p600 then
			v2902:load(p600)
		end
		return v2902
	end

	return v2899
