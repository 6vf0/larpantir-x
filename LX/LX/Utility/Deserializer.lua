	local t812 = {}
	local t813 = p348("Utility/DeserializerStream")
	local t814 = {
		[192] = nil,
		[194] = false,
		[195] = true,
		[196] = t813.byte,
		[197] = t813.short,
		[198] = t813.int,
		[202] = t813.float,
		[203] = t813.double,
		[204] = t813.byte,
		[205] = t813.unsignedShort,
		[206] = t813.unsignedInt,
		[207] = t813.unsignedLong,
		[208] = t813.byte,
		[209] = t813.short,
		[210] = t813.int,
		[211] = t813.long,
		[217] = t813.byte,
		[218] = t813.unsignedShort,
		[219] = t813.unsignedInt,
		[220] = t813.unsignedShort,
		[221] = t813.unsignedInt,
		[222] = t813.unsignedShort,
		[223] = t813.unsignedInt
	}

	local function f500(p349, p350)
		local v1319 = 0
		local t815 = {}
		while true do
			v1319 = v1319 + 1
			if not (v1319 <= p350) then
				break
			end
			t815[v1319] = t812.at(p349)
		end
		return t815
	end

	local function f501(p351, p352)
		local v1320 = 0
		local t816 = {}
		while true do
			v1320 = v1320 + 1
			if not (v1320 <= p352) then
				break
			end
			t816[t812.at(p351)] = t812.at(p351)
		end
		return t816
	end

	function t812.at(p353)
		local byte3 = p353:byte()
		local f502 = t814[byte3]
		if not f502 then
			f502 = function()
				error("Unhandled byte data: " .. byte3)
			end
		end
		if byte3 == 222 or byte3 == 223 then
			return (f501(p353, f502(p353)))
		end
		if 128 <= byte3 and byte3 <= 143 then
			return (f501(p353, byte3 - 128))
		end
		if 144 <= byte3 and byte3 <= 159 then
			return (f500(p353, byte3 - 144))
		end
		if byte3 == 220 or byte3 == 221 then
			return (f500(p353, f502(p353)))
		end
		if byte3 == 196 or byte3 == 197 or byte3 == 198 then
			return (p353:leReadBytes(f502(p353)))
		end
		if byte3 == 217 or byte3 == 218 or byte3 == 219 then
			return (p353:string(f502(p353)))
		end
		if 160 <= byte3 and byte3 <= 191 then
			return (p353:string(byte3 - 160))
		end
		if byte3 == 192 or byte3 == 193 or byte3 == 194 then
			return t814[byte3]
		end
		if 0 <= byte3 and byte3 <= 127 then
			return byte3
		end
		if 224 <= byte3 and byte3 <= 255 then
			return -32 + (byte3 - 224)
		end
		local v1321
		v1321 = typeof(f502) == "function" and f502(p353) or f502
		return v1321
	end

	function t812.unmarshal_one(p354)
		return (t812.at(t813.new(p354)))
	end

	return t812
