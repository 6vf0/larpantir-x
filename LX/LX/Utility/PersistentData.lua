	local v1293 = p330("Utility/Deserializer")
	local Logger = p330("Utility/Logger")
	local v1295 = p330("Utility/Serializer")
	local v1296 = p330("Utility/String")
	local t803 = {}
	local t804 = {
		fli = nil,
		shslot = nil,
		sblacklist = {},
		wdata = nil,
		efdata = nil,
		cfdata = nil,
		celo = nil
	}
	t803._data = t804
	local memStorageService = game:GetService("MemStorageService")

	function t803:get()
		return t803._data[self]
	end

	function t803.stf(p331, p332, p333)
		local v1297 = t803.get(p331)
		if type(v1297) == "table" then
			v1297[p332] = p333
			t803.set(p331, v1297)
			return
		end
		return (error(string.format("PersistentData field '%s' is not a table.", tostring(p331)))) -- FIX: argument was dropped
	end

	function t803:set(p334)
		t803._data[self] = p334
		local v1298, v1299
		v1299, v1298 = pcall(
			memStorageService.SetItem,
			memStorageService,
			"LarpantirX_PERSISTENT_DATA",
			v1295.marshal(t803._data)
		)
		if not v1299 then
			return (Logger.warn("(%s) Failed to set PersistentData snapshot.", tostring(v1298)))
		end
		Logger.warn("(%s) Successfully set PersistentData snapshot.", tostring(v1298))
	end

	function t803.init(...)
		local v1300, v1301
		v1301, v1300 = pcall(
			memStorageService.HasItem,
			memStorageService,
			"LarpantirX_PERSISTENT_DATA"
		)
		if not v1301 then
			if v1300 then
				v1300 = Logger.warn(
					"(%s) Failed to check for PersistentData snapshot.",
					tostring(v1300)
				)
			end
			return v1300
		end
		local v1302, v1303
		v1303, v1302 = pcall(
			memStorageService.GetItem,
			memStorageService,
			"LarpantirX_PERSISTENT_DATA"
		)
		if not v1303 then
			return (Logger.warn("(%s) Failed to get PersistentData snapshot", tostring(v1302)))
		end
		if v1302 == nil or v1302 == "" then
			return (Logger.warn("PersistentData snapshot is missing or empty."))
		end
		local v1304, v1305
		v1305, v1304 = pcall(v1293.unmarshal_one, v1296.tba(v1302))
		if not v1305 then
			return (Logger.warn(
				"(%s) Failed to deserialize PersistentData snapshot.",
				tostring(v1304)
			))
		end
		Logger.warn("(%s) Successfully loaded PersistentData snapshot.", tostring(v1304))
		t803._data = v1304
	end

	return t803
