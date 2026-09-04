	local OriginalStore = p198("Utility/OriginalStore")
	local t709 = {}
	t709.__index = t709

	function t709:forget(p199)
		self.inner[p199] = nil
	end

	function t709:mark(key39, p200)
		local v918 = self.inner[key39]
		if not v918 then
			v918 = OriginalStore.new()
		end
		v918:mark(key39, p200)
		self.inner[key39] = v918
	end

	function t709:add(key40, p201, p202)
		local v919 = self.inner[key40]
		if not v919 then
			v919 = OriginalStore.new()
		end
		v919:set(key40, p201, p202)
		self.inner[key40] = v919
	end

	function t709:data()
		return self.inner
	end

	function t709:get(key41)
		return self.inner[key41]
	end

	function t709:restore()
		local _ = next
		local inner = self.inner
		local v920 = nil
		while true do
			local v921
			v920, v921 = next(inner, v920)
			if v920 == nil then
				break
			end
			v921:restore()
		end
	end

	function t709:detach()
		local _ = next
		local inner2 = self.inner
		local v922 = nil
		while true do
			local v923
			v922, v923 = next(inner2, v922)
			if v922 == nil then
				break
			end
			v923:detach()
		end
		self.inner = {}
	end

	function t709.new()
		local v924 = setmetatable({}, t709)
		v924.inner = {}
		return v924
	end

	return t709
