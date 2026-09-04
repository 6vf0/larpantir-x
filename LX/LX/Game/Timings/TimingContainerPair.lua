	local t4278 = {}
	t4278.__index = t4278
	local players19 = game:GetService("Players")
	local _ = setmetatable
	local t4279 = { __mode = "k" }

	local function f866(p609)
		local t4280 = {}
		local _ = next
		local v2913 = nil
		while true do
			local t4281
			v2913, t4281 = next(p609, v2913)
			if v2913 == nil then
				break
			end
			if t4281.pfx then
				local id5 = t4281:id()
				local t4282 = { id = id5, len = #id5, timing = t4281 }
				t4280[#t4280 + 1] = t4282
			end
		end
		return t4280
	end

	local v2914 = setmetatable({}, t4279)

	local function f867(key86)
		local t4283 = v2914[key86]
		local _version5 = key86._version
		if not _version5 then
			_version5 = 0
		end
		if not (t4283 and t4283.version == _version5) then
			t4283 = { version = _version5, list = f866(key86.timings) }
			v2914[key86] = t4283
		end
		return t4283.list
	end

	local v2915 = ""
	local v2916 = nil

	local function f868()
		local LocalPlayer28 = players19.LocalPlayer
		LocalPlayer28 = LocalPlayer28 and LocalPlayer28.Name or ""
		local v2917
		if LocalPlayer28 ~= v2916 then
			v2916 = LocalPlayer28
			v2917 = 0 < #LocalPlayer28 and LocalPlayer28 or ""
			v2915 = v2917
		end
		return v2915
	end

	function t4278.new(p610, p611)
		local v2918 = setmetatable({}, t4278)
		v2918.internal = p610
		v2918.config = p611
		return v2918
	end

	function t4278:index(key87)
		local v2919 = self.config.timings[key87]
		if not v2919 then
			v2919 = self.internal.timings[key87]
		end
		return v2919
	end

	function t4278:find(p612)
		local find3 = self.config:find(p612)
		if not find3 then
			find3 = self.internal:find(p612)
		end
		return find3
	end

	function t4278:prefix(text13)
		local v2920 = f868()
		local v2921 = #v2920
		local t4284 = f867(self.config)
		for index27 = 1, #t4284 do
			local t4285 = t4284[index27]
			if string.sub(text13, 1, t4285.len) == t4285.id then
				local timing5 = t4285.timing
				if not (timing5.pis and 0 < v2921 and
					string.find(text13, v2920, t4285.len + 1, true)) then
					return timing5
				end
			end
		end
		local t4286 = f867(self.internal)
		for index28 = 1, #t4286 do
			local t4287 = t4286[index28]
			if string.sub(text13, 1, t4287.len) == t4287.id then
				local timing6 = t4287.timing
				if not (timing6.pis and 0 < v2921 and
					string.find(text13, v2920, t4287.len + 1, true)) then
					return timing6
				end
			end
		end
	end

	function t4278:list()
		local stack22 = {}
		local _ = next
		local v2922, v2923
		v2923, v2922 = self.config:list()
		while true do
			local v2924
			v2922, v2924 = next(v2923, v2922)
			if v2922 == nil then
				break
			end
			table.insert(stack22, v2924)
		end
		local _ = next
		local v2925, v2926
		v2926, v2925 = self.internal:list()
		while true do
			local v2927
			v2925, v2927 = next(v2926, v2925)
			if v2925 == nil then
				break
			end
			table.insert(stack22, v2927)
		end
		return stack22
	end

	return t4278
