	local t808 = {}

	local function f486(p336)
		local v1308 = 1
		local _ = next
		local v1309 = nil
		while true do
			local _
			v1309, _ = next(p336, v1309)
			if v1309 == nil then
				break
			end
			if v1309 ~= v1308 then
				return false
			end
			v1308 = v1308 + 1
		end
		return true
	end

	local function f487(p337)
		if string.unpack("f", string.pack("f", p337)) == p337 then
			return (string.pack(">Bf", 202, p337))
		end
		return (string.pack(">Bd", 203, p337))
	end

	local function f488(p338)
		if p338 < 128 then
			return (string.pack("B", p338))
		end
		if p338 <= 255 then
			return (string.pack("BB", 204, p338))
		end
		if p338 <= 65535 then
			return (string.pack(">BI2", 205, p338))
		end
		if p338 <= 4294967295 then
			return (string.pack(">BI4", 206, p338))
		end
		return (string.pack(">BI8", 207, p338))
	end

	local function f489(p339)
		if -32 <= p339 then
			return (string.pack("B", 224 + (p339 + 32)))
		end
		if -128 <= p339 then
			return (string.pack("Bb", 208, p339))
		end
		if -32768 <= p339 then
			return (string.pack(">Bi2", 209, p339))
		end
		if -2147483648 <= p339 then
			return (string.pack(">Bi4", 210, p339))
		end
		return (string.pack(">Bi8", 211, p339))
	end

	local function f490(p340)
		local v1310 = #p340
		if v1310 < 32 then
			return string.pack("B", 160 + v1310) .. p340
		end
		if v1310 < 256 then
			return (string.pack(">Bs1", 217, p340))
		end
		if v1310 < 65536 then
			return (string.pack(">Bs2", 218, p340))
		end
		return (string.pack(">Bs4", 219, p340))
	end

	local function f491(p341)
		local v1311 = #p341
		if v1311 < 256 then
			return (string.pack(">Bs1", 196, p341))
		end
		if v1311 < 65536 then
			return (string.pack(">Bs2", 197, p341))
		end
		return (string.pack(">Bs4", 198, p341))
	end

	local function f492(items7)
		local t809 = {}
		for key60, value16 in pairs(items7) do
			if not (type(value16) == "function" or type(value16) == "thread" or
				type(value16) == "userdata") then
				t809[key60] = t808.marshal(value16)
			end
		end
		local v1312 = table.concat(t809)
		local v1313 = #t809
		if v1313 < 16 then
			return string.pack(">B", 144 + v1313) .. v1312
		end
		if v1313 < 65536 then
			return string.pack(">BI2", 220, v1313) .. v1312
		end
		return string.pack(">BI4", 221, v1313) .. v1312
	end

	local function f493(items8)
		local t810 = {}
		for key61, value17 in pairs(items8) do
			if not (type(value17) == "function" or type(value17) == "thread" or
				type(value17) == "userdata") then
				t810[#t810 + 1] = t808.marshal(key61)
				t810[#t810 + 1] = t808.marshal(value17)
			end
		end
		local v1314 = math.floor(#t810 / 2)
		if v1314 < 16 then
			return string.pack(">B", 128 + v1314) .. table.concat(t810)
		end
		if v1314 < 65536 then
			return string.pack(">BI2", 222, v1314) .. table.concat(t810)
		end
		return string.pack(">BI4", 223, v1314) .. table.concat(t810)
	end

	local function f494()
		return (string.pack("B", 192))
	end

	local function f495(p342)
		local v1315 = f486(p342) and f492(p342) or f493(p342)
		return v1315
	end

	local function f496(p343)
		local _ = string.pack
		p343 = p343 and 195 or 194
		return (string.pack("B", p343))
	end

	local function f497(p344)
		local v1316
		v1316 = 0 <= p344 and f488(p344) or f489(p344)
		return v1316
	end

	local function f498(p345)
		local v1317
		v1317 = p345 % 1 == 0 and f497(p345) or f487(p345)
		return v1317
	end

	local function f499(p346)
		local v1318 = utf8.len(p346) and f490(p346) or f491(p346)
		return v1318
	end

	local t811 = { ["nil"] = f494, boolean = f496, number = f498, string = f499, table = f495 }

	function t808.marshal(p347)
		return (t811[type(p347)](p347))
	end

	return t808
