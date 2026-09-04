	local t4258 = {}
	t4258.__index = t4258

	function t4258:find(p563)
		local _ = next
		local timings = self.timings
		local v2849 = nil
		while true do
			local t4259
			v2849, t4259 = next(timings, v2849)
			if v2849 == nil then
				break
			end
			if t4259.name == p563 then
				return t4259
			end
		end
	end

	function t4258:list()
		local t4260 = {}
		local _ = next
		local timings2 = self.timings
		local v2850 = nil
		while true do
			local v2851
			v2850, v2851 = next(timings2, v2850)
			if v2850 == nil then
				break
			end
			t4260[#t4260 + 1] = v2851
		end
		return t4260
	end

	function t4258.names(p564)
		local t4261 = {}
		local _ = next
		local timings3 = p564.timings
		local v2852 = nil
		while true do
			local t4262
			v2852, t4262 = next(timings3, v2852)
			if v2852 == nil then
				break
			end
			t4261[#t4261 + 1] = t4262.name
		end
		table.sort(t4261)
		return t4261
	end

	function t4258:remove(p565)
		local id2 = p565:id()
		if not id2 then
			return
		end
		self.timings[id2] = nil
		local _version = self._version
		if not _version then
			_version = 0
		end
		self._version = _version + 1
	end

	function t4258:equals(p566)
		if self:count() ~= p566:count() then
			return false
		end
		local _ = next
		local timings4 = self.timings
		local key84 = nil
		while true do
			local v2853
			key84, v2853 = next(timings4, key84)
			if key84 == nil then
				break
			end
			local v2854 = p566.timings[key84]
			if not v2854 then
				return false
			end
			if not v2853:equals(v2854) then
				return false
			end
		end
		return true
	end

	function t4258:clone()
		local v2855 = t4258.new(self.module)
		local _ = next
		local timings5 = self.timings
		local v2856 = nil
		while true do
			local v2857
			v2856, v2857 = next(timings5, v2856)
			if v2856 == nil then
				break
			end
			v2855:push(v2857:clone())
		end
		return v2855
	end

	function t4258:push(p567)
		local id3 = p567:id()
		if not id3 then
			return
		end
		if self.timings[id3] then
			return (error(string.format("Timing identifier '%s' already exists in container.", id3)))
		end
		if self:find(p567.name) then
			return (error(string.format(
				"Timing name '%s' already exists in container.",
				p567.name
			)))
		end
		self.timings[id3] = p567
		local _version2 = self._version
		if not _version2 then
			_version2 = 0
		end
		self._version = _version2 + 1
	end

	function t4258:clear()
		self.timings = {}
		local _version3 = self._version
		if not _version3 then
			_version3 = 0
		end
		self._version = _version3 + 1
	end

	function t4258:count()
		local v2858 = 0
		local _ = next
		local timings6 = self.timings
		local v2859 = nil
		while true do
			local _
			v2859, _ = next(timings6, v2859)
			if v2859 == nil then
				break
			end
			v2858 = v2858 + 1
		end
		return v2858
	end

	function t4258:load(p568)
		local _ = next
		local v2860 = nil
		while true do
			local v2861
			v2860, v2861 = next(p568, v2860)
			if v2860 == nil then
				break
			end
			local t4263 = self.module.new(v2861)
			if t4263 then
				local id4 = t4263:id()
				if id4 then
					if self.timings[id4] then
						local _ = warn
						warn(string.format( -- FIX: format result was dropped
							"Timing identifier '%s' already exists — skipping duplicate (name: %s).",
							tostring(id4),
							tostring(t4263.name)
						))
					else
						self.timings[id4] = t4263
					end
				end
			end
		end
		local _version4 = self._version
		if not _version4 then
			_version4 = 0
		end
		self._version = _version4 + 1
	end

	function t4258:serialize()
		local t4264 = {}
		local _ = next
		local timings7 = self.timings
		local v2862 = nil
		while true do
			local v2863
			v2862, v2863 = next(timings7, v2862)
			if v2862 == nil then
				break
			end
			t4264[#t4264 + 1] = v2863:serialize()
		end
		return t4264
	end

	function t4258.new(p569)
		local v2864 = setmetatable({}, t4258)
		v2864.timings = {}
		v2864.module = p569
		return v2864
	end

	return t4258
