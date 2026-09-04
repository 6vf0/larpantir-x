	local v2878 = p581("Game/Timings/Action")
	local t4269 = {}
	t4269.__index = t4269

	function t4269:clone()
		local v2879 = t4269.new()
		local _ = next
		local _data8 = self._data
		local v2880 = nil
		while true do
			local v2881
			v2880, v2881 = next(_data8, v2880)
			if v2880 == nil then
				break
			end
			v2879:push(v2881:clone())
		end
		return v2879
	end

	function t4269:equals(p582)
		if self:count() ~= p582:count() then
			return false
		end
		local _ = next
		local _data9 = self._data
		local v2882 = nil
		while true do
			local v2883
			v2882, v2883 = next(_data9, v2882)
			if v2882 == nil then
				break
			end
			local find2 = p582:find(v2882)
			if not find2 then
				return false
			end
			if not v2883:equals(find2) then
				return false
			end
		end
		return true
	end

	function t4269:find(key85)
		return self._data[key85]
	end

	function t4269:remove(p583)
		self._data[p583.name] = nil
		local v2884 = table.find(self._stack, p583)
		if not v2884 then
			return
		end
		table.remove(self._stack, v2884)
	end

	function t4269:push(p584)
		local name2 = p584.name
		if self._data[name2] then
			return (error(string.format("Action name '%s' already exists in container.", name2)))
		end
		self._data[name2] = p584
		table.insert(self._stack, p584)
	end

	function t4269:load(p585)
		local _ = next
		local v2885 = nil
		while true do
			local v2886
			v2885, v2886 = next(p585, v2885)
			if v2885 == nil then
				break
			end
			local t4270 = v2878.new(v2886)
			if self._data[t4270.name] then
				local _ = warn
				warn(string.format( -- FIX: format result was dropped
					"Action name '%s' already exists — skipping duplicate.",
					tostring(t4270.name)
				))
			else
				self._data[t4270.name] = t4270
				table.insert(self._stack, t4270)
			end
		end
	end

	function t4269.names(p586)
		local stack20 = {}
		local _ = next
		local _data10 = p586._data
		local v2887 = nil
		while true do
			local _
			v2887, _ = next(_data10, v2887)
			if v2887 == nil then
				break
			end
			table.insert(stack20, v2887)
		end
		return stack20
	end

	function t4269.stack(p587)
		return p587._stack
	end

	function t4269:count()
		return #self._stack
	end

	function t4269:clear()
		self._data = {}
		self._stack = {}
	end

	function t4269:get()
		return self._data
	end

	function t4269:serialize()
		local stack21 = {}
		local _ = next
		local _data11 = self._data
		local v2888 = nil
		while true do
			local v2889
			v2888, v2889 = next(_data11, v2888)
			if v2888 == nil then
				break
			end
			table.insert(stack21, v2889:serialize())
		end
		return stack21
	end

	function t4269.new(p588)
		local v2890 = setmetatable({}, t4269)
		v2890._data = {}
		v2890._stack = {}
		if p588 then
			v2890:load(p588)
		end
		return v2890
	end

	return t4269
