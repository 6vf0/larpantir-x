	local t817 = {}
	t817.__index = t817

	function t817:leReadBytes(p355)
		local t818 = {}
		local index18 = self.index
		local index19 = self.index
		local key62 = index18 + 1 - 1
		while true do
			key62 = key62 + 1
			if not (key62 <= index19 + p355) then
				break
			end
			t818[#t818 + 1] = self.source[key62]
		end
		self.index = self.index + p355
		if #self.source < self.index then
			return (error("leReadBytes - read overflow"))
		end
		return t818
	end

	function t817:beReadBytes(p356)
		local t819 = {}
		local index20 = self.index
		local index21 = self.index
		local key63 = index20 + p356 - -1
		while true do
			key63 = key63 + -1
			if not (index21 + 1 <= key63) then
				break
			end
			t819[#t819 + 1] = self.source[key63]
		end
		self.index = self.index + p356
		if #self.source < self.index then
			return (error("beReadBytes - read overflow"))
		end
		return t819
	end

	function t817:string(p357)
		local source = self.source
		local v1322 = buffer.create(p357)
		local index22 = self.index
		local index23 = self.index
		local v1323 = index22 + 1 - 1
		while true do
			v1323 = v1323 + 1
			if not (v1323 <= index23 + p357) then
				break
			end
			buffer.writeu8(v1322, v1323 - self.index - 1, source[v1323])
		end
		self.index = self.index + p357
		if #self.source < self.index then
			return (error("string - read overflow"))
		end
		return (buffer.readstring(v1322, 0, p357))
	end

	function t817:unsignedLong()
		local beReadBytes = self:beReadBytes(8)
		return (bit32.bor(
			bit32.bor(
				beReadBytes[1],
				bit32.lshift(beReadBytes[2], 8),
				bit32.lshift(beReadBytes[3], 16),
				bit32.lshift(beReadBytes[4], 24)
			),
			bit32.lshift(
				bit32.bor(
					beReadBytes[5],
					bit32.lshift(beReadBytes[6], 8),
					bit32.lshift(beReadBytes[7], 16),
					bit32.lshift(beReadBytes[8], 24)
				),
				32
			)
		))
	end

	function t817:unsignedInt()
		local beReadBytes2 = self:beReadBytes(4)
		return (bit32.bor(
			beReadBytes2[1],
			bit32.lshift(beReadBytes2[2], 8),
			bit32.lshift(beReadBytes2[3], 16),
			bit32.lshift(beReadBytes2[4], 24)
		))
	end

	function t817:unsignedShort()
		local beReadBytes3 = self:beReadBytes(2)
		return (bit32.bor(beReadBytes3[1], bit32.lshift(beReadBytes3[2], 8)))
	end

	function t817.float(p358)
		local v1326, v1327
		local beReadBytes4 = p358:beReadBytes(4)
		local v1324 = (-1) ^ bit32.rshift(beReadBytes4[4], 7)
		local v1325 = 1
		if v1327 == 0 then
			if v1326 == 0 then
				return v1324 * 0
			end
			v1325 = 0
			v1327 = 1
		elseif v1327 == 127 then
			if v1326 == 0 then
				return v1324 * math.huge
			end
			return v1324 * (0/0)
		end
		return v1324 * 2 ^ (v1327 - 127) * (1 + v1325 / 8388608)
	end

	function t817.double(p359)
		local v1331
		local beReadBytes5 = p359:beReadBytes(8)
		local v1328 = (-1) ^ bit32.rshift(beReadBytes5[8], 7)
		local v1329 = 1
		local v1330 = bit32.band(beReadBytes5[7], 15) * 281474976710656 + beReadBytes5[6] * 1099511627776 + beReadBytes5[5] * 4294967296 + beReadBytes5[4] * 16777216 + beReadBytes5[3] * 65536 + beReadBytes5[2] * 256 + beReadBytes5[1]
		if v1331 == 0 then
			if v1330 == 0 then
				return v1328 * 0
			end
			v1329 = 0
			v1331 = 1
		elseif v1331 == 2047 then
			if v1330 == 0 then
				return v1328 * math.huge
			end
			return v1328 * (0/0)
		end
		return v1328 * 2 ^ (v1331 - 1023) * (v1329 + v1330 / 4503599627370496)
	end

	function t817.long(p360)
		local unsignedLong = p360:unsignedLong()
		if bit32.band(unsignedLong, 9.223372036854776e+18) ~= 0 then
			unsignedLong = unsignedLong - 5.764607523034235e+17
		end
		return unsignedLong
	end

	function t817.int(p361)
		local unsignedInt = p361:unsignedInt()
		if bit32.band(unsignedInt, 2147483648) ~= 0 then
			unsignedInt = unsignedInt - 4294967296
		end
		return unsignedInt
	end

	function t817.short(p362)
		local unsignedShort = p362:unsignedShort()
		if bit32.band(unsignedShort, 32768) ~= 0 then
			unsignedShort = unsignedShort - 65536
		end
		return unsignedShort
	end

	function t817:byte()
		return self:leReadBytes(1)[1]
	end

	function t817.new(p363)
		local v1332 = setmetatable({}, t817)
		v1332.source = p363
		v1332.index = 0
		return v1332
	end

	return t817
