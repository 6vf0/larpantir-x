	local v2908 = p605("Game/Timings/Timing")
	local _ = setmetatable
	local t4277 = { __index = v2908 }
	local v2909 = setmetatable({}, t4277)
	v2909.__index = v2909

	function v2909:id()
		return self._id
	end

	function v2909:equals(p606)
		if not v2908.equals(self, p606) then
			return false
		end
		if self.ha ~= p606.ha then
			return false
		end
		if self.iae ~= p606.iae then
			return false
		end
		if self.ieae ~= p606.ieae then
			return false
		end
		if self.mat ~= p606.mat then
			return false
		end
		if self.phd ~= p606.phd then
			return false
		end
		if self.pfh ~= p606.pfh then
			return false
		end
		if self.phds ~= p606.phds then
			return false
		end
		if self.pfht ~= p606.pfht then
			return false
		end
		if self.dp ~= p606.dp then
			return false
		end
		if self.imb == p606.imb then
			return true
		end
		return false
	end

	function v2909:load(p607)
		v2908.load(self, p607)
		if typeof(p607._id) == "string" then
			self._id = p607._id
		end
		if typeof(p607.ha) == "boolean" then
			self.ha = p607.ha
		end
		if typeof(p607.iae) == "boolean" then
			self.iae = p607.iae
		end
		if typeof(p607.ieae) == "boolean" then
			self.ieae = p607.ieae
		end
		if typeof(p607.mat) == "number" then
			self.mat = p607.mat
		end
		if typeof(p607.phd) == "boolean" then
			self.phd = p607.phd
		end
		if typeof(p607.pfh) == "boolean" then
			self.pfh = p607.pfh
		end
		if typeof(p607.phds) == "number" then
			self.phds = p607.phds
		end
		if typeof(p607.pfht) == "number" then
			self.pfht = p607.pfht
		end
		if typeof(p607.dp) == "boolean" then
			self.dp = p607.dp
		end
		if typeof(p607.imb) == "boolean" then
			self.imb = p607.imb
		end
	end

	function v2909:clone()
		local v2910 = setmetatable(v2908.clone(self), v2909)
		v2910._id = self._id
		v2910.ha = self.ha
		v2910.iae = self.iae
		v2910.ieae = self.ieae
		v2910.mat = self.mat
		v2910.phd = self.phd
		v2910.pfh = self.pfh
		v2910.phds = self.phds
		v2910.pfht = self.pfht
		v2910.dp = self.dp
		v2910.imb = self.imb
		return v2910
	end

	function v2909:serialize()
		local v2911 = v2908.serialize(self)
		v2911._id = self._id
		v2911.ha = self.ha
		v2911.iae = self.iae
		v2911.ieae = self.ieae
		v2911.mat = self.mat
		v2911.phd = self.phd
		v2911.pfh = self.pfh
		v2911.phds = self.phds
		v2911.pfht = self.pfht
		v2911.dp = self.dp
		v2911.imb = self.imb
		return v2911
	end

	function v2909.new(p608)
		local v2912 = setmetatable(v2908.new(), v2909)
		v2912.dp = false
		v2912._id = ""
		v2912.ha = false
		v2912.iae = false
		v2912.ieae = false
		v2912.mat = 2000
		v2912.phd = false
		v2912.pfh = false
		v2912.phds = 0
		v2912.pfht = 0.15
		v2912.imb = false
		if p608 then
			v2912:load(p608)
		end
		return v2912
	end

	return v2909
