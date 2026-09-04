	local v2167 = p554("Game/Timings/AnimationTiming")
	local Configuration = p554("Utility/Configuration")
	local v2169 = p554("Game/Timings/EffectTiming")
	local Maid = p554("Utility/Maid")
	local v2170 = p554("Game/Timings/PartTiming")
	local Signal = p554("Utility/Signal")
	local v2172 = p554("Game/Timings/SoundTiming")
	local v2173 = p554("Game/Timings/ThrownTiming")
	local v2174 = p554("Game/Timings/TimingContainer")
	local v2175 = p554("Game/Timings/TimingContainerPair")
	local t1041 = p554("Game/Timings/TimingSave")
	local t1042 = { llc = nil, llcn = nil, lct = nil }
	local v2176 = p554("Utility/Deserializer")
	local t1043 = p554("Utility/Filesystem")
	local v2177 = p554("Utility/Logger")
	local v2178 = p554("Utility/Serializer")
	local v2179 = p554("Utility/String")
	local v2180 = t1043.new("LarpantirX/Timings")
	local v2181 = t1041.new()
	local runService11 = game:GetService("RunService")
	local v2182 = Maid.new()

	function t1042.list()
		local list = v2180:list(true)
		local v2183 = 0
		local stack19 = {}
		while true do
			v2183 = v2183 + 1
			if not (v2183 <= #list) then
				break
			end
			local v2184 = list[v2183]
			if v2184:sub(-4) == ".txt" then
				local find = v2184:find(".txt", 1, true)
				local sub9 = v2184:sub(find, find)
				local v2185 = find
				while not (sub9 == "/" or sub9 == "\\" or sub9 == "") do
					v2185 = v2185 - 1
					sub9 = v2184:sub(v2185, v2185)
				end
				if sub9 == "/" or sub9 == "\\" then
					table.insert(stack19, v2184:sub(v2185 + 1, find - 1))
				end
			end
		end
		return stack19
	end

	function t1042.refresh(p555)
		p555:SetValues(t1042.list())
	end

	function t1042.autoload(p556)
		if not (p556 and not (#p556 <= 0)) then
			return (v2177.errorNotify("config name required"))
		end
		local v2186, v2187
		v2187, v2186 = pcall(v2180.write, v2180, "autoload.txt", p556)
		if v2187 then
			v2177.successNotify("autoload set — '%s'", p556)
			return
		end
		v2177.errorNotify("autoload write failed — %s", p556)
		return (v2177.warn(
			"Timing manager ran into the error '%s' while attempting to write autoload file %s.",
			v2186,
			p556
		))
	end

	function t1042.create(p557)
		if not (p557 and not (#p557 <= 0)) then
			return (v2177.errorNotify("config name required"))
		end
		if v2180:file(p557 .. ".txt") then
			return (v2177.errorNotify("config '%s' already exists", p557))
		end
		t1042.write(p557)
	end

	function t1042.save(p558)
		if not (p558 and not (#p558 <= 0)) then
			return (v2177.errorNotify("config name required"))
		end
		if not v2180:file(p558 .. ".txt") then
			return (v2177.errorNotify("config '%s' not found", p558))
		end
		t1042.write(p558)
	end

	function t1042:write()
		local _leave51 = false
		local _leave50 = false
		local warn10, errorNotify
		if self then
			local f863 = #self
			if not (f863 <= 0) then
				local v2188
				v2188, errorNotify = pcall(v2178.marshal, v2181:serialize()) -- FIX: f863 holds #self (a number)
				if v2188 then
					local v2189
					v2189, errorNotify = pcall(v2180.write, v2180, self .. ".txt", errorNotify)
					if v2189 then
						v2177.successNotify("config '%s' saved", self)
						return 0
					end
					v2177.errorNotify("write failed — %s", self)
					warn10 = v2177.warn
					_leave50 = true
				else
					_leave51 = true
				end
			end
		end
		if not _leave51 and not _leave50 then
			errorNotify = v2177.errorNotify
			errorNotify("Config name required.")
		end
		if not _leave51 then
			warn10(
				"Timing manager ran into the error '%s' while attempting to write config %s.",
				errorNotify,
				self
			)
		end
		if _leave51 then -- FIX: `if` rendered as `while`; this is the serialize-failure branch
			v2177.errorNotify("serialize failed — %s", self)
			v2177.warn(
				"Timing manager ran into the error '%s' while attempting to serialize config %s.",
				errorNotify,
				self
			)
		end
	end

	function t1042:clear()
		if not (self and not (#self <= 0)) then
			return (v2177.errorNotify("config name required"))
		end
		local v2190, v2191
		v2191, v2190 = pcall(v2178.marshal, t1041.new():serialize())
		if not v2191 then
			v2177.errorNotify("serialize failed — %s", self)
			return (v2177.warn(
				"Timing manager ran into the error '%s' while attempting to serialize config %s.",
				v2190,
				self
			))
		end
		local v2192, v2193
		v2193, v2192 = pcall(v2180.write, v2180, self .. ".txt", v2190)
		if v2193 then
			v2177.successNotify("config '%s' cleared", self)
			return
		end
		v2177.errorNotify("write failed — %s", self)
		return (v2177.warn(
			"Timing manager ran into the error '%s' while attempting to write config %s.",
			v2192,
			self
		))
	end

	function t1042:load()
		local v2194 = os.clock()
		if not (self and not (#self <= 0)) then
			return (v2177.errorNotify("config name required"))
		end
		local v2195, v2196
		v2196, v2195 = pcall(v2180.read, v2180, self .. ".txt")
		if not v2196 then
			v2177.errorNotify("read failed — %s", self)
			return (v2177.warn(
				"Timing manager ran into the error '%s' while attempting to read config %s.",
				v2195,
				self
			))
		end
		local v2197, v2198
		v2198, v2197 = pcall(v2176.unmarshal_one, v2179.tba(v2195))
		if not v2198 then
			v2177.errorNotify("deserialize failed — %s", self)
			return (v2177.warn(
				"Timing manager ran into the error '%s' while attempting to deserialize config %s.",
				v2197,
				self
			))
		end
		if typeof(v2197) ~= "table" then
			v2177.errorNotify("process failed — %s", self)
			return (v2177.warn(
				"Timing manager failed to process config %s with result %s.",
				self,
				tostring(v2197)
			))
		end
		v2181:clear()
		local v2199, v2200
		v2200, v2199 = pcall(v2181.load, v2181, v2197)
		if not v2200 then
			v2177.errorNotify("load failed — %s — %s", self, tostring(v2199):sub(1, 120))
			return (v2177.warn(
				"Timing manager ran into the error '%s' while attempting to load config %s.",
				v2199,
				self
			))
		end
		v2177.successNotify(
			"config '%s' loaded — %i timings (%.2fs)",
			self,
			v2181:count(),
			os.clock() - v2194
		)
		t1042.llc = v2181:clone()
		t1042.llcn = self
	end

	function t1042.autosave()
		local v2201, f864
		if t1042.llcn then
			if not t1042.sautos then
				v2177.warn("Auto-save has been disabled.")
				return
			end
			v2177.warn("Auto-saving timings to '%s' config file.", t1042.llcn)
			t1042.write(t1042.llcn)
			f864 = v2177.successNotify
			v2201 = "auto-saved"
		else
			f864 = v2177.warn
			v2201 = "No config name has been loaded for auto-save."
			f864(v2201)
		end
		f864(v2201)
	end

	function t1042.init()
		local v2202 = os.clock()
		local v2203 = Signal.new(runService11.PreRender)
		local t1044 = v2174.new(v2167.new())
		local t1045 = v2174.new(v2169.new())
		local t1046 = v2174.new(v2170.new())
		local t1047 = v2174.new(v2172.new())
		local t1048 = v2174.new(v2173.new())
		local load = t1044.load
		local t1049 = {}
		do
		local t1050 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2204 = table.create(1)
		do
		local t1051 = { _type = v193, name = "1" }
		local t1052 = { Y = 0, X = 0, Z = 0 }
		t1051.hitbox = t1052
		t1051.when = 0
		t1051.ihbc = false
		v2204[1] = t1051
		end
		t1050.actions = v2204
		t1050.ndfb = false
		t1050.nbfb = false
		t1050._id = "rbxassetid://17481293842"
		t1050.mat = 2000
		t1050.rpue = false
		t1050.srpn = false
		t1050.punishable = 0
		t1050.name = "SaintGale"
		do
		local t1053 = { Y = 0, X = 0, Z = 0 }
		t1050.hitbox = t1053
		end
		t1050.fhb = false
		t1050.imdd = 0
		t1050.duih = false
		t1050.rsd = 0
		t1050.umoa = true
		t1050.ibfc = false
		t1050.bfht = 0.3
		t1050.pfh = false
		t1050.pfht = 0.15
		t1050.after = 0
		t1050.dp = false
		t1050.imb = false
		t1050.phd = false
		t1050.smn = false
		t1050.phds = 0
		t1050.iae = false
		t1050.ha = false
		t1050.smod = "TwisterKicks"
		t1050.imxd = 75
		t1050.drl = true
		t1050.nvfb = false
		t1050.aatk = false
		t1050.tag = v195
		t1049["rbxassetid://17481293842"] = t1050
		end
		do
		local t1054 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2205 = table.create(1)
		do
		local t1055 = { _type = v193, name = "1" }
		local t1056 = { Y = 12, X = 12, Z = 18 }
		t1055.hitbox = t1056
		t1055.when = 1100
		t1055.ihbc = false
		v2205[1] = t1055
		end
		t1054.actions = v2205
		t1054.ndfb = false
		t1054.nbfb = true
		t1054._id = "rbxassetid://127907374073443"
		t1054.mat = 2000
		t1054.rpue = false
		t1054.srpn = false
		t1054.punishable = 0
		t1054.name = "ScoundrelCrit"
		do
		local t1057 = { Y = 0, X = 0, Z = 0 }
		t1054.hitbox = t1057
		end
		t1054.fhb = true
		t1054.imdd = 0
		t1054.duih = false
		t1054.rsd = 0
		t1054.umoa = false
		t1054.ibfc = false
		t1054.bfht = 0.3
		t1054.pfh = false
		t1054.pfht = 0.15
		t1054.after = 0
		t1054.dp = false
		t1054.imb = false
		t1054.phd = false
		t1054.smn = false
		t1054.phds = 0
		t1054.iae = false
		t1054.ha = true
		t1054.smod = v194
		t1054.imxd = 43
		t1054.drl = true
		t1054.nvfb = false
		t1054.aatk = false
		t1054.tag = "Critical"
		t1049["rbxassetid://127907374073443"] = t1054
		end
		do
		local t1058 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2206 = table.create(1)
		do
		local t1059 = { _type = v193, name = "1" }
		local t1060 = { Y = 18, X = 21, Z = 21 }
		t1059.hitbox = t1060
		t1059.when = 430
		t1059.ihbc = false
		v2206[1] = t1059
		end
		t1058.actions = v2206
		t1058.ndfb = false
		t1058.nbfb = false
		t1058._id = "rbxassetid://15238144593"
		t1058.mat = 2000
		t1058.rpue = false
		t1058.srpn = false
		t1058.punishable = 0
		t1058.name = "RelentlessFlames"
		do
		local t1061 = { Y = 0, X = 0, Z = 0 }
		t1058.hitbox = t1061
		end
		t1058.fhb = true
		t1058.imdd = 0
		t1058.duih = false
		t1058.rsd = 0
		t1058.umoa = false
		t1058.ibfc = false
		t1058.bfht = 0.3
		t1058.pfh = false
		t1058.pfht = 0.15
		t1058.after = 0
		t1058.dp = false
		t1058.imb = false
		t1058.phd = false
		t1058.smn = false
		t1058.phds = 0
		t1058.iae = false
		t1058.ha = false
		t1058.smod = v194
		t1058.imxd = 32
		t1058.drl = true
		t1058.nvfb = false
		t1058.aatk = false
		t1058.tag = "Mantra"
		t1049["rbxassetid://15238144593"] = t1058
		end
		do
		local t1062 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8467827292",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "IceForgeNewCharge"
		}
		do
		local t1063 = { Y = 0, X = 0, Z = 0 }
		t1062.hitbox = t1063
		end
		t1062.fhb = false
		t1062.imdd = 0
		t1062.duih = false
		t1062.rsd = 0
		t1062.umoa = true
		t1062.ibfc = false
		t1062.bfht = 0.3
		t1062.pfh = false
		t1062.pfht = 0.15
		t1062.after = 0
		t1062.dp = false
		t1062.imb = false
		t1062.phd = false
		t1062.smn = false
		t1062.phds = 0
		t1062.iae = true
		t1062.ha = false
		t1062.smod = "IceForgeNewCharge"
		t1062.imxd = 107
		t1062.drl = true
		t1062.nvfb = false
		t1062.aatk = false
		t1062.tag = "Mantra"
		t1049["rbxassetid://8467827292"] = t1062
		end
		do
		local t1064 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2207 = table.create(1)
		do
		local t1065 = { _type = v193, name = "1" }
		local t1066 = { Y = 9, X = 14, Z = 15 }
		t1065.hitbox = t1066
		t1065.when = 400
		t1065.ihbc = false
		v2207[1] = t1065
		end
		t1064.actions = v2207
		t1064.ndfb = false
		t1064.nbfb = false
		t1064._id = "rbxassetid://100404024900445"
		t1064.mat = 2000
		t1064.rpue = false
		t1064.srpn = false
		t1064.punishable = 0
		t1064.name = "StonesparkSwing2"
		do
		local t1067 = { Y = 0, X = 0, Z = 0 }
		t1064.hitbox = t1067
		end
		t1064.fhb = true
		t1064.imdd = 0
		t1064.duih = false
		t1064.rsd = 0
		t1064.umoa = false
		t1064.ibfc = false
		t1064.bfht = 0.3
		t1064.pfh = false
		t1064.pfht = 0.15
		t1064.after = 0
		t1064.dp = false
		t1064.imb = false
		t1064.phd = false
		t1064.smn = false
		t1064.phds = 0
		t1064.iae = false
		t1064.ha = false
		t1064.smod = v194
		t1064.imxd = 43
		t1064.drl = true
		t1064.nvfb = false
		t1064.aatk = false
		t1064.tag = v195
		t1049["rbxassetid://100404024900445"] = t1064
		end
		do
		local t1068 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2208 = table.create(1)
		do
		local t1069 = { _type = v193, name = "1" }
		local t1070 = { Y = 15, X = 15, Z = 20 }
		t1069.hitbox = t1070
		t1069.when = 0
		t1069.ihbc = false
		v2208[1] = t1069
		end
		t1068.actions = v2208
		t1068.ndfb = false
		t1068.nbfb = true
		t1068._id = "rbxassetid://104003503692240"
		t1068.mat = 2000
		t1068.rpue = false
		t1068.srpn = false
		t1068.punishable = 0
		t1068.name = "PyreKeeperCritRunning"
		do
		local t1071 = { Y = 15, X = 22, Z = 25 }
		t1068.hitbox = t1071
		end
		t1068.fhb = true
		t1068.imdd = 0
		t1068.duih = true
		t1068.rsd = 0
		t1068.umoa = false
		t1068.ibfc = false
		t1068.bfht = 0.3
		t1068.pfh = false
		t1068.pfht = 0.15
		t1068.after = 0
		t1068.dp = false
		t1068.imb = false
		t1068.phd = false
		t1068.smn = false
		t1068.phds = 0
		t1068.iae = false
		t1068.ha = true
		t1068.smod = v194
		t1068.imxd = 140
		t1068.drl = true
		t1068.nvfb = false
		t1068.aatk = false
		t1068.tag = "Critical"
		t1049["rbxassetid://104003503692240"] = t1068
		end
		do
		local t1072 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2209 = table.create(3)
		do
		local t1073 = { _type = v193, name = "1" }
		local t1074 = { Y = 40, X = 40, Z = 49 }
		t1073.hitbox = t1074
		t1073.when = 350
		t1073.ihbc = false
		local t1075 = { _type = v193, name = "3" }
		local t1076 = { Y = 40, X = 40, Z = 25 }
		t1075.hitbox = t1076
		t1075.when = 1950
		t1075.ihbc = false
		local t1077 = { _type = v193, name = "2" }
		local t1078 = { Y = 40, X = 40, Z = 45 }
		t1077.hitbox = t1078
		t1077.when = 1150
		t1077.ihbc = false
		v2209[1] = t1073
		end
		v2209[2] = t1075
		v2209[3] = t1077
		t1072.actions = v2209
		t1072.ndfb = false
		t1072.nbfb = false
		t1072._id = "rbxassetid://5680585677"
		t1072.mat = 2000
		t1072.rpue = false
		t1072.srpn = false
		t1072.punishable = 0
		t1072.name = "LionfishTripleBite"
		do
		local t1079 = { Y = 0, X = 0, Z = 0 }
		t1072.hitbox = t1079
		end
		t1072.fhb = true
		t1072.imdd = 0
		t1072.duih = false
		t1072.rsd = 0
		t1072.umoa = false
		t1072.ibfc = false
		t1072.bfht = 0.3
		t1072.pfh = false
		t1072.pfht = 0.15
		t1072.after = 0
		t1072.dp = false
		t1072.imb = false
		t1072.phd = false
		t1072.smn = false
		t1072.phds = 0
		t1072.iae = false
		t1072.ha = false
		t1072.smod = v194
		t1072.imxd = 86
		t1072.drl = true
		t1072.nvfb = false
		t1072.aatk = false
		t1072.tag = v195
		t1049["rbxassetid://5680585677"] = t1072
		end
		do
		local t1080 = {
			rpd = 0,
			hso = 6,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://11887887621",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericHeavyUppercut"
		}
		do
		local t1081 = { Y = 0, X = 0, Z = 0 }
		t1080.hitbox = t1081
		end
		t1080.fhb = true
		t1080.imdd = 0
		t1080.duih = false
		t1080.rsd = 0
		t1080.umoa = true
		t1080.ibfc = false
		t1080.bfht = 0.3
		t1080.pfh = true
		t1080.pfht = 0.25
		t1080.after = 0
		t1080.dp = false
		t1080.imb = false
		t1080.phd = true
		t1080.smn = false
		t1080.phds = 1
		t1080.iae = false
		t1080.ha = false
		t1080.smod = "WeaponUppercutTest"
		t1080.imxd = 72
		t1080.drl = true
		t1080.nvfb = true
		t1080.aatk = false
		t1080.tag = "M1"
		t1049["rbxassetid://11887887621"] = t1080
		end
		do
		local t1082 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2210 = table.create(1)
		do
		local t1083 = { _type = v193, name = "1" }
		local t1084 = { Y = 11, X = 18, Z = 14 }
		t1083.hitbox = t1084
		t1083.when = 500
		t1083.ihbc = false
		v2210[1] = t1083
		end
		t1082.actions = v2210
		t1082.ndfb = false
		t1082.nbfb = true
		t1082._id = "rbxassetid://77966503093128"
		t1082.mat = 2000
		t1082.rpue = false
		t1082.srpn = false
		t1082.punishable = 0
		t1082.name = "VigillongswordCrit"
		do
		local t1085 = { Y = 0, X = 0, Z = 0 }
		t1082.hitbox = t1085
		end
		t1082.fhb = true
		t1082.imdd = 0
		t1082.duih = false
		t1082.rsd = 0
		t1082.umoa = false
		t1082.ibfc = false
		t1082.bfht = 0.3
		t1082.pfh = false
		t1082.pfht = 0.15
		t1082.after = 0
		t1082.dp = false
		t1082.imb = false
		t1082.phd = false
		t1082.smn = false
		t1082.phds = 0
		t1082.iae = false
		t1082.ha = true
		t1082.smod = v194
		t1082.imxd = 64
		t1082.drl = true
		t1082.nvfb = false
		t1082.aatk = false
		t1082.tag = "Critical"
		t1049["rbxassetid://77966503093128"] = t1082
		end
		do
		local t1086 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2211 = table.create(2)
		do
		local t1087 = { _type = "Start Block", name = "1" }
		local t1088 = { Y = 23, X = 33, Z = 27 }
		t1087.hitbox = t1088
		t1087.when = 500
		t1087.ihbc = false
		local t1089 = { _type = "End Block", name = "2" }
		local t1090 = { Y = 23, X = 33, Z = 27 }
		t1089.hitbox = t1090
		t1089.when = 2000
		t1089.ihbc = false
		v2211[1] = t1087
		end
		v2211[2] = t1089
		t1086.actions = v2211
		t1086.ndfb = false
		t1086.nbfb = false
		t1086._id = "rbxassetid://106268260112496"
		t1086.mat = 2000
		t1086.rpue = false
		t1086.srpn = false
		t1086.punishable = 0
		t1086.name = "Ice Champion Windup Slash"
		do
		local t1091 = { Y = 0, X = 0, Z = 0 }
		t1086.hitbox = t1091
		end
		t1086.fhb = true
		t1086.imdd = 0
		t1086.duih = false
		t1086.rsd = 0
		t1086.umoa = false
		t1086.ibfc = false
		t1086.bfht = 0.3
		t1086.pfh = false
		t1086.pfht = 0.15
		t1086.after = 0
		t1086.dp = false
		t1086.imb = false
		t1086.phd = false
		t1086.smn = false
		t1086.phds = 0
		t1086.iae = false
		t1086.ha = true
		t1086.smod = v194
		t1086.imxd = 1002
		t1086.drl = true
		t1086.nvfb = false
		t1086.aatk = false
		t1086.tag = v195
		t1049["rbxassetid://106268260112496"] = t1086
		end
		do
		local t1092 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://17636520960",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "2_GenericBowFlourish"
		}
		do
		local t1093 = { Y = 0, X = 0, Z = 0 }
		t1092.hitbox = t1093
		end
		t1092.fhb = false
		t1092.imdd = 0
		t1092.duih = false
		t1092.rsd = 0
		t1092.umoa = true
		t1092.ibfc = false
		t1092.bfht = 0.3
		t1092.pfh = true
		t1092.pfht = 0.2500000298023224
		t1092.after = 0
		t1092.dp = false
		t1092.imb = false
		t1092.phd = true
		t1092.smn = false
		t1092.phds = 0.6
		t1092.iae = false
		t1092.ha = false
		t1092.smod = "WeaponTest"
		t1092.imxd = 72
		t1092.drl = true
		t1092.nvfb = true
		t1092.aatk = false
		t1092.tag = "M1"
		t1049["rbxassetid://17636520960"] = t1092
		end
		do
		local t1094 = { rpd = 0, hso = 8, ieae = false, iapf = false }
		local v2212 = table.create(2)
		do
		local t1095 = { _type = v193, name = "1" }
		local t1096 = { Y = 53, X = 51, Z = 60 }
		t1095.hitbox = t1096
		t1095.when = 450
		t1095.ihbc = false
		local t1097 = { _type = v193, name = "2" }
		local t1098 = { Y = 53, X = 53, Z = 60 }
		t1097.hitbox = t1098
		t1097.when = 850
		t1097.ihbc = false
		v2212[1] = t1095
		end
		v2212[2] = t1097
		t1094.actions = v2212
		t1094.ndfb = false
		t1094.nbfb = false
		t1094._id = "rbxassetid://7014172795"
		t1094.mat = 2000
		t1094.rpue = false
		t1094.srpn = false
		t1094.punishable = 0
		t1094.name = "KaidoDoubleSwipe"
		do
		local t1099 = { Y = 0, X = 0, Z = 0 }
		t1094.hitbox = t1099
		end
		t1094.fhb = true
		t1094.imdd = 0
		t1094.duih = false
		t1094.rsd = 0
		t1094.umoa = false
		t1094.ibfc = false
		t1094.bfht = 0.3
		t1094.pfh = false
		t1094.pfht = 0.15
		t1094.after = 0
		t1094.dp = false
		t1094.imb = false
		t1094.phd = false
		t1094.smn = false
		t1094.phds = 0
		t1094.iae = false
		t1094.ha = true
		t1094.smod = v194
		t1094.imxd = 204
		t1094.drl = true
		t1094.nvfb = false
		t1094.aatk = false
		t1094.tag = v195
		t1049["rbxassetid://7014172795"] = t1094
		end
		do
		local t1100 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = true,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://16394277950",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "TwisterKicks"
		}
		do
		local t1101 = { Y = 18, X = 18, Z = 18 }
		t1100.hitbox = t1101
		end
		t1100.fhb = false
		t1100.imdd = 0
		t1100.duih = false
		t1100.rsd = 0
		t1100.umoa = true
		t1100.ibfc = false
		t1100.bfht = 0.3
		t1100.pfh = false
		t1100.pfht = 0.155
		t1100.after = 0
		t1100.dp = false
		t1100.imb = false
		t1100.phd = false
		t1100.smn = false
		t1100.phds = 0
		t1100.iae = false
		t1100.ha = false
		t1100.smod = "Twisterkicks"
		t1100.imxd = 120
		t1100.drl = true
		t1100.nvfb = false
		t1100.aatk = false
		t1100.tag = "Mantra"
		t1049["rbxassetid://16394277950"] = t1100
		end
		do
		local t1102 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2213 = table.create(1)
		do
		local t1103 = { _type = v193, name = "1" }
		local t1104 = { Y = 12, X = 25, Z = 25 }
		t1103.hitbox = t1104
		t1103.when = 300
		t1103.ihbc = false
		v2213[1] = t1103
		end
		t1102.actions = v2213
		t1102.ndfb = false
		t1102.nbfb = true
		t1102._id = "rbxassetid://83158542187178"
		t1102.mat = 2000
		t1102.rpue = false
		t1102.srpn = false
		t1102.punishable = 0
		t1102.name = "Cryptrunning"
		do
		local t1105 = { Y = 20, X = 20, Z = 25 }
		t1102.hitbox = t1105
		end
		t1102.fhb = true
		t1102.imdd = 0
		t1102.duih = true
		t1102.rsd = 0
		t1102.umoa = false
		t1102.ibfc = false
		t1102.bfht = 0.3
		t1102.pfh = false
		t1102.pfht = 0.15
		t1102.after = 0
		t1102.dp = false
		t1102.imb = false
		t1102.phd = false
		t1102.smn = false
		t1102.phds = 0
		t1102.iae = false
		t1102.ha = true
		t1102.smod = v194
		t1102.imxd = 64
		t1102.drl = true
		t1102.nvfb = false
		t1102.aatk = false
		t1102.tag = "Critical"
		t1049["rbxassetid://83158542187178"] = t1102
		end
		do
		local t1106 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2214 = table.create(1)
		do
		local t1107 = { _type = v193, name = "Release" }
		local t1108 = { Y = 75, X = 29, Z = 29 }
		t1107.hitbox = t1108
		t1107.when = 500
		t1107.ihbc = false
		v2214[1] = t1107
		end
		t1106.actions = v2214
		t1106.ndfb = false
		t1106.nbfb = false
		t1106._id = "rbxassetid://9544192782"
		t1106.mat = 2000
		t1106.rpue = false
		t1106.srpn = false
		t1106.punishable = 0
		t1106.name = "BounderSwing1"
		do
		local t1109 = { Y = 0, X = 0, Z = 0 }
		t1106.hitbox = t1109
		end
		t1106.fhb = true
		t1106.imdd = 0
		t1106.duih = false
		t1106.rsd = 0
		t1106.umoa = false
		t1106.ibfc = false
		t1106.bfht = 0.3
		t1106.pfh = false
		t1106.pfht = 0.15
		t1106.after = 0
		t1106.dp = false
		t1106.imb = false
		t1106.phd = false
		t1106.smn = false
		t1106.phds = 0
		t1106.iae = false
		t1106.ha = false
		t1106.smod = v194
		t1106.imxd = 118
		t1106.drl = true
		t1106.nvfb = false
		t1106.aatk = false
		t1106.tag = v195
		t1049["rbxassetid://9544192782"] = t1106
		end
		do
		local t1110 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2215 = table.create(1)
		do
		local t1111 = { _type = v193, name = "1" }
		local t1112 = { Y = 11, X = 11, Z = 11 }
		t1111.hitbox = t1112
		t1111.when = 430
		t1111.ihbc = false
		v2215[1] = t1111
		end
		t1110.actions = v2215
		t1110.ndfb = false
		t1110.nbfb = true
		t1110._id = "rbxassetid://9209255758"
		t1110.mat = 2000
		t1110.rpue = false
		t1110.srpn = false
		t1110.punishable = 0
		t1110.name = "WhalingCrit"
		do
		local t1113 = { Y = 12, X = 14, Z = 15 }
		t1110.hitbox = t1113
		end
		t1110.fhb = true
		t1110.imdd = 0
		t1110.duih = false
		t1110.rsd = 0
		t1110.umoa = true
		t1110.ibfc = false
		t1110.bfht = 0.3
		t1110.pfh = false
		t1110.pfht = 0.15
		t1110.after = 0
		t1110.dp = false
		t1110.imb = false
		t1110.phd = false
		t1110.smn = false
		t1110.phds = 0
		t1110.iae = false
		t1110.ha = true
		t1110.smod = "WhalingCrit"
		t1110.imxd = 53
		t1110.drl = true
		t1110.nvfb = false
		t1110.aatk = false
		t1110.tag = "Critical"
		t1049["rbxassetid://9209255758"] = t1110
		end
		do
		local t1114 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2216 = table.create(1)
		do
		local t1115 = { _type = v193, name = "1" }
		local t1116 = { Y = 20, X = 24, Z = 28 }
		t1115.hitbox = t1116
		t1115.when = 350
		t1115.ihbc = false
		v2216[1] = t1115
		end
		t1114.actions = v2216
		t1114.ndfb = false
		t1114.nbfb = false
		t1114._id = "rbxassetid://102871290576312"
		t1114.mat = 2000
		t1114.rpue = false
		t1114.srpn = false
		t1114.punishable = 0
		t1114.name = "HiddenBlade"
		do
		local t1117 = { Y = 0, X = 0, Z = 0 }
		t1114.hitbox = t1117
		end
		t1114.fhb = true
		t1114.imdd = 0
		t1114.duih = false
		t1114.rsd = 0
		t1114.umoa = false
		t1114.ibfc = false
		t1114.bfht = 0.3
		t1114.pfh = false
		t1114.pfht = 0.15
		t1114.after = 0
		t1114.dp = false
		t1114.imb = false
		t1114.phd = false
		t1114.smn = false
		t1114.phds = 0
		t1114.iae = false
		t1114.ha = false
		t1114.smod = v194
		t1114.imxd = 96
		t1114.drl = true
		t1114.nvfb = false
		t1114.aatk = false
		t1114.tag = v195
		t1049["rbxassetid://102871290576312"] = t1114
		end
		do
		local t1118 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2217 = table.create(2)
		do
		local t1119 = { _type = v193, name = "1" }
		local t1120 = { Y = 20, X = 20, Z = 20 }
		t1119.hitbox = t1120
		t1119.when = 500
		t1119.ihbc = false
		local t1121 = { _type = v193, name = "2" }
		local t1122 = { Y = 20, X = 20, Z = 20 }
		t1121.hitbox = t1122
		t1121.when = 760
		t1121.ihbc = false
		v2217[1] = t1119
		end
		v2217[2] = t1121
		t1118.actions = v2217
		t1118.ndfb = false
		t1118.nbfb = true
		t1118._id = "rbxassetid://13290263661"
		t1118.mat = 2000
		t1118.rpue = false
		t1118.srpn = false
		t1118.punishable = 0
		t1118.name = "CurvedBladeCrit"
		do
		local t1123 = { Y = 32, X = 31, Z = 0 }
		t1118.hitbox = t1123
		end
		t1118.fhb = true
		t1118.imdd = 0
		t1118.duih = false
		t1118.rsd = 0
		t1118.umoa = true
		t1118.ibfc = false
		t1118.bfht = 0.71
		t1118.pfh = true
		t1118.pfht = 0.15
		t1118.after = 0
		t1118.dp = false
		t1118.imb = false
		t1118.phd = false
		t1118.smn = false
		t1118.phds = 0.67
		t1118.iae = false
		t1118.ha = true
		t1118.smod = "CurvedCrit"
		t1118.imxd = 53
		t1118.drl = true
		t1118.nvfb = false
		t1118.aatk = false
		t1118.tag = "Critical"
		t1049["rbxassetid://13290263661"] = t1118
		end
		do
		local t1124 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://8295145565",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "JusKaritaCritical"
		}
		do
		local t1125 = { Y = 0, X = 0, Z = 0 }
		t1124.hitbox = t1125
		end
		t1124.fhb = true
		t1124.imdd = 0
		t1124.duih = false
		t1124.rsd = 0
		t1124.umoa = true
		t1124.ibfc = false
		t1124.bfht = 0.3
		t1124.pfh = false
		t1124.pfht = 0.15
		t1124.after = 0
		t1124.dp = false
		t1124.imb = false
		t1124.phd = false
		t1124.smn = false
		t1124.phds = 0
		t1124.iae = false
		t1124.ha = true
		t1124.smod = "JusKaritaCritical"
		t1124.imxd = 43
		t1124.drl = true
		t1124.nvfb = false
		t1124.aatk = false
		t1124.tag = "Critical"
		t1049["rbxassetid://8295145565"] = t1124
		end
		do
		local t1126 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2218 = table.create(1)
		do
		local t1127 = { _type = v193, name = "1" }
		local t1128 = { Y = 20, X = 25, Z = 25 }
		t1127.hitbox = t1128
		t1127.when = 400
		t1127.ihbc = false
		v2218[1] = t1127
		end
		t1126.actions = v2218
		t1126.ndfb = false
		t1126.nbfb = false
		t1126._id = "rbxassetid://70499364296634"
		t1126.mat = 2000
		t1126.rpue = false
		t1126.srpn = false
		t1126.punishable = 0
		t1126.name = "UmbralSlashMed"
		do
		local t1129 = { Y = 0, X = 0, Z = 0 }
		t1126.hitbox = t1129
		end
		t1126.fhb = true
		t1126.imdd = 0
		t1126.duih = false
		t1126.rsd = 0
		t1126.umoa = false
		t1126.ibfc = false
		t1126.bfht = 0.3
		t1126.pfh = false
		t1126.pfht = 0.15
		t1126.after = 0
		t1126.dp = false
		t1126.imb = false
		t1126.phd = false
		t1126.smn = false
		t1126.phds = 0
		t1126.iae = false
		t1126.ha = false
		t1126.smod = v194
		t1126.imxd = 53
		t1126.drl = true
		t1126.nvfb = false
		t1126.aatk = false
		t1126.tag = "Mantra"
		t1049["rbxassetid://70499364296634"] = t1126
		end
		do
		local t1130 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://74712624949815",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ImperatorsRunningCrit"
		}
		do
		local t1131 = { Y = 0, X = 0, Z = 0 }
		t1130.hitbox = t1131
		end
		t1130.fhb = true
		t1130.imdd = 0
		t1130.duih = false
		t1130.rsd = 0
		t1130.umoa = true
		t1130.ibfc = false
		t1130.bfht = 0.3
		t1130.pfh = false
		t1130.pfht = 0.15
		t1130.after = 0
		t1130.dp = false
		t1130.imb = false
		t1130.phd = false
		t1130.smn = false
		t1130.phds = 0
		t1130.iae = true
		t1130.ha = true
		t1130.smod = "ImperatorRunCrit"
		t1130.imxd = 161
		t1130.drl = true
		t1130.nvfb = false
		t1130.aatk = false
		t1130.tag = "Critical"
		t1049["rbxassetid://74712624949815"] = t1130
		end
		do
		local t1132 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2219 = table.create(1)
		do
		local t1133 = { _type = v193, name = "1" }
		local t1134 = { Y = 17, X = 18, Z = 24 }
		t1133.hitbox = t1134
		t1133.when = 400
		t1133.ihbc = false
		v2219[1] = t1133
		end
		t1132.actions = v2219
		t1132.ndfb = false
		t1132.nbfb = true
		t1132._id = "rbxassetid://80910993304950"
		t1132.mat = 2000
		t1132.rpue = false
		t1132.srpn = false
		t1132.punishable = 0
		t1132.name = "SkullPiercerCrit"
		do
		local t1135 = { Y = 14, X = 18, Z = 22 }
		t1132.hitbox = t1135
		end
		t1132.fhb = true
		t1132.imdd = 0
		t1132.duih = true
		t1132.rsd = 0
		t1132.umoa = false
		t1132.ibfc = false
		t1132.bfht = 0.3
		t1132.pfh = false
		t1132.pfht = 0.15
		t1132.after = 0
		t1132.dp = false
		t1132.imb = false
		t1132.phd = false
		t1132.smn = false
		t1132.phds = 0
		t1132.iae = false
		t1132.ha = true
		t1132.smod = v194
		t1132.imxd = 75
		t1132.drl = true
		t1132.nvfb = false
		t1132.aatk = false
		t1132.tag = "Critical"
		t1049["rbxassetid://80910993304950"] = t1132
		end
		do
		local t1136 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2220 = table.create(1)
		do
		local t1137 = { _type = v193, name = "1" }
		local t1138 = { Y = 0, X = 0, Z = 0 }
		t1137.hitbox = t1138
		t1137.when = 0
		t1137.ihbc = false
		v2220[1] = t1137
		end
		t1136.actions = v2220
		t1136.ndfb = false
		t1136.nbfb = false
		t1136._id = "rbxassetid://113791985784867"
		t1136.mat = 2000
		t1136.rpue = false
		t1136.srpn = false
		t1136.punishable = 0
		t1136.name = "TitusStormboundLoop"
		do
		local t1139 = { Y = 50, X = 22, Z = 53 }
		t1136.hitbox = t1139
		end
		t1136.fhb = false
		t1136.imdd = 0
		t1136.duih = true
		t1136.rsd = 0
		t1136.umoa = true
		t1136.ibfc = false
		t1136.bfht = 0.3
		t1136.pfh = false
		t1136.pfht = 0.15
		t1136.after = 0
		t1136.dp = false
		t1136.imb = false
		t1136.phd = false
		t1136.smn = false
		t1136.phds = 0
		t1136.iae = false
		t1136.ha = true
		t1136.smod = "TitusSkycrashGo"
		t1136.imxd = 140
		t1136.drl = true
		t1136.nvfb = false
		t1136.aatk = false
		t1136.tag = "Mantra"
		t1049["rbxassetid://113791985784867"] = t1136
		end
		do
		local t1140 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2221 = table.create(1)
		do
		local t1141 = { _type = v193, name = "Release" }
		local t1142 = { Y = 10, X = 14, Z = 12 }
		t1141.hitbox = t1142
		t1141.when = 450
		t1141.ihbc = false
		v2221[1] = t1141
		end
		t1140.actions = v2221
		t1140.ndfb = false
		t1140.nbfb = true
		t1140._id = "rbxassetid://119723009958796"
		t1140.mat = 2000
		t1140.rpue = false
		t1140.srpn = false
		t1140.punishable = 0
		t1140.name = "SeraphSpearCrit"
		do
		local t1143 = { Y = 0, X = 0, Z = 0 }
		t1140.hitbox = t1143
		end
		t1140.fhb = true
		t1140.imdd = 0
		t1140.duih = false
		t1140.rsd = 0
		t1140.umoa = false
		t1140.ibfc = false
		t1140.bfht = 0.3
		t1140.pfh = false
		t1140.pfht = 0.15
		t1140.after = 0
		t1140.dp = false
		t1140.imb = false
		t1140.phd = false
		t1140.smn = false
		t1140.phds = 0
		t1140.iae = false
		t1140.ha = true
		t1140.smod = v194
		t1140.imxd = 75
		t1140.drl = true
		t1140.nvfb = false
		t1140.aatk = false
		t1140.tag = "Critical"
		t1049["rbxassetid://119723009958796"] = t1140
		end
		do
		local t1144 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2222 = table.create(1)
		do
		local t1145 = { _type = v193, name = "Release" }
		local t1146 = { Y = 50, X = 51, Z = 50 }
		t1145.hitbox = t1146
		t1145.when = 200
		t1145.ihbc = false
		v2222[1] = t1145
		end
		t1144.actions = v2222
		t1144.ndfb = false
		t1144.nbfb = false
		t1144._id = "rbxassetid://6385078248"
		t1144.mat = 2000
		t1144.rpue = false
		t1144.srpn = false
		t1144.punishable = 0
		t1144.name = "ClutchingShadow"
		do
		local t1147 = { Y = 0, X = 0, Z = 0 }
		t1144.hitbox = t1147
		end
		t1144.fhb = false
		t1144.imdd = 0
		t1144.duih = false
		t1144.rsd = 0
		t1144.umoa = false
		t1144.ibfc = false
		t1144.bfht = 0.3
		t1144.pfh = false
		t1144.pfht = 0.15
		t1144.after = 0
		t1144.dp = false
		t1144.imb = false
		t1144.phd = false
		t1144.smn = false
		t1144.phds = 0
		t1144.iae = false
		t1144.ha = false
		t1144.smod = v194
		t1144.imxd = 86
		t1144.drl = true
		t1144.nvfb = false
		t1144.aatk = false
		t1144.tag = "Mantra"
		t1049["rbxassetid://6385078248"] = t1144
		end
		do
		local t1148 = { rpd = 0, hso = 7, ieae = false, iapf = false }
		local v2223 = table.create(1)
		do
		local t1149 = { _type = v193, name = "Release" }
		local t1150 = { Y = 46, X = 46, Z = 45 }
		t1149.hitbox = t1150
		t1149.when = 400
		t1149.ihbc = false
		v2223[1] = t1149
		end
		t1148.actions = v2223
		t1148.ndfb = false
		t1148.nbfb = false
		t1148._id = "rbxassetid://138936750616581"
		t1148.mat = 2000
		t1148.rpue = false
		t1148.srpn = false
		t1148.punishable = 0
		t1148.name = "StoneKnightSwing2"
		do
		local t1151 = { Y = 0, X = 0, Z = 0 }
		t1148.hitbox = t1151
		end
		t1148.fhb = true
		t1148.imdd = 0
		t1148.duih = false
		t1148.rsd = 0
		t1148.umoa = false
		t1148.ibfc = false
		t1148.bfht = 0.3
		t1148.pfh = false
		t1148.pfht = 0.15
		t1148.after = 0
		t1148.dp = false
		t1148.imb = false
		t1148.phd = false
		t1148.smn = false
		t1148.phds = 0
		t1148.iae = false
		t1148.ha = true
		t1148.smod = v194
		t1148.imxd = 96
		t1148.drl = true
		t1148.nvfb = false
		t1148.aatk = false
		t1148.tag = v195
		t1049["rbxassetid://138936750616581"] = t1148
		end
		do
		local t1152 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2224 = table.create(1)
		do
		local t1153 = { _type = v193, name = "1" }
		local t1154 = { Y = 16, X = 16, Z = 16 }
		t1153.hitbox = t1154
		t1153.when = 533
		t1153.ihbc = false
		v2224[1] = t1153
		end
		t1152.actions = v2224
		t1152.ndfb = false
		t1152.nbfb = false
		t1152._id = "rbxassetid://102858834757078"
		t1152.mat = 2000
		t1152.rpue = false
		t1152.srpn = false
		t1152.punishable = 0
		t1152.name = "ToonsM1_1"
		do
		local t1155 = { Y = 0, X = 0, Z = 0 }
		t1152.hitbox = t1155
		end
		t1152.fhb = false
		t1152.imdd = 0
		t1152.duih = false
		t1152.rsd = 0
		t1152.umoa = true
		t1152.ibfc = false
		t1152.bfht = 0.3
		t1152.pfh = true
		t1152.pfht = 0.5000000596046448
		t1152.after = 0
		t1152.dp = false
		t1152.imb = false
		t1152.phd = false
		t1152.smn = false
		t1152.phds = 0.6
		t1152.iae = false
		t1152.ha = false
		t1152.smod = "WeaponTest"
		t1152.imxd = 72
		t1152.drl = true
		t1152.nvfb = true
		t1152.aatk = false
		t1152.tag = "M1"
		t1049["rbxassetid://102858834757078"] = t1152
		end
		do
		local t1156 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2225 = table.create(1)
		do
		local t1157 = { _type = v193, name = "1" }
		local t1158 = { Y = 16, X = 16, Z = 16 }
		t1157.hitbox = t1158
		t1157.when = 533
		t1157.ihbc = false
		v2225[1] = t1157
		end
		t1156.actions = v2225
		t1156.ndfb = false
		t1156.nbfb = false
		t1156._id = "rbxassetid://111781160894259"
		t1156.mat = 2000
		t1156.rpue = false
		t1156.srpn = false
		t1156.punishable = 0
		t1156.name = "ToonsM1_3"
		do
		local t1159 = { Y = 0, X = 0, Z = 0 }
		t1156.hitbox = t1159
		end
		t1156.fhb = false
		t1156.imdd = 0
		t1156.duih = false
		t1156.rsd = 0
		t1156.umoa = true
		t1156.ibfc = false
		t1156.bfht = 0.3
		t1156.pfh = true
		t1156.pfht = 0.5000000596046448
		t1156.after = 0
		t1156.dp = false
		t1156.imb = false
		t1156.phd = false
		t1156.smn = false
		t1156.phds = 0.6
		t1156.iae = false
		t1156.ha = false
		t1156.smod = "WeaponTest"
		t1156.imxd = 72
		t1156.drl = true
		t1156.nvfb = true
		t1156.aatk = false
		t1156.tag = "M1"
		t1049["rbxassetid://111781160894259"] = t1156
		end
		do
		local t1160 = { rpd = 0, hso = 2, ieae = false, iapf = false }
		local v2226 = table.create(1)
		do
		local t1161 = { _type = v193, name = "Release" }
		local t1162 = { Y = 38, X = 40, Z = 40 }
		t1161.hitbox = t1162
		t1161.when = 400
		t1161.ihbc = false
		v2226[1] = t1161
		end
		t1160.actions = v2226
		t1160.ndfb = false
		t1160.nbfb = false
		t1160._id = "rbxassetid://6428525211"
		t1160.mat = 2000
		t1160.rpue = false
		t1160.srpn = false
		t1160.punishable = 0
		t1160.name = "DeepSpiderDoubleStab"
		do
		local t1163 = { Y = 0, X = 0, Z = 0 }
		t1160.hitbox = t1163
		end
		t1160.fhb = true
		t1160.imdd = 0
		t1160.duih = false
		t1160.rsd = 0
		t1160.umoa = true
		t1160.ibfc = false
		t1160.bfht = 0.3
		t1160.pfh = false
		t1160.pfht = 0.15
		t1160.after = 0
		t1160.dp = false
		t1160.imb = false
		t1160.phd = false
		t1160.smn = false
		t1160.phds = 0
		t1160.iae = false
		t1160.ha = false
		t1160.smod = "DeepSpiderDouble"
		t1160.imxd = 107
		t1160.drl = true
		t1160.nvfb = false
		t1160.aatk = false
		t1160.tag = v195
		t1049["rbxassetid://6428525211"] = t1160
		end
		do
		local t1164 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2227 = table.create(1)
		do
		local t1165 = { _type = v193, name = "Release" }
		local t1166 = { Y = 80, X = 80, Z = 80 }
		t1165.hitbox = t1166
		t1165.when = 1550
		t1165.ihbc = false
		v2227[1] = t1165
		end
		t1164.actions = v2227
		t1164.ndfb = false
		t1164.nbfb = false
		t1164._id = "rbxassetid://9357410713"
		t1164.mat = 2000
		t1164.rpue = false
		t1164.srpn = false
		t1164.punishable = 0
		t1164.name = "SharkoLaser"
		do
		local t1167 = { Y = 0, X = 0, Z = 0 }
		t1164.hitbox = t1167
		end
		t1164.fhb = false
		t1164.imdd = 0
		t1164.duih = false
		t1164.rsd = 0
		t1164.umoa = false
		t1164.ibfc = false
		t1164.bfht = 0.3
		t1164.pfh = false
		t1164.pfht = 0.15
		t1164.after = 0
		t1164.dp = false
		t1164.imb = false
		t1164.phd = false
		t1164.smn = false
		t1164.phds = 0
		t1164.iae = true
		t1164.ha = true
		t1164.smod = v194
		t1164.imxd = 129
		t1164.drl = true
		t1164.nvfb = false
		t1164.aatk = false
		t1164.tag = v195
		t1049["rbxassetid://9357410713"] = t1164
		end
		do
		local t1168 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2228 = table.create(1)
		do
		local t1169 = { _type = v193, name = "1" }
		local t1170 = { Y = 54, X = 31, Z = 51 }
		t1169.hitbox = t1170
		t1169.when = 1050
		t1169.ihbc = false
		v2228[1] = t1169
		end
		t1168.actions = v2228
		t1168.ndfb = false
		t1168.nbfb = false
		t1168._id = "rbxassetid://10413826409"
		t1168.mat = 2000
		t1168.rpue = false
		t1168.srpn = false
		t1168.punishable = 0
		t1168.name = "IceGuyThrow"
		do
		local t1171 = { Y = 0, X = 0, Z = 0 }
		t1168.hitbox = t1171
		end
		t1168.fhb = true
		t1168.imdd = 0
		t1168.duih = false
		t1168.rsd = 0
		t1168.umoa = true
		t1168.ibfc = false
		t1168.bfht = 0.3
		t1168.pfh = false
		t1168.pfht = 0.15
		t1168.after = 0
		t1168.dp = false
		t1168.imb = false
		t1168.phd = false
		t1168.smn = false
		t1168.phds = 0
		t1168.iae = false
		t1168.ha = true
		t1168.smod = "IceGuySniper"
		t1168.imxd = 129
		t1168.drl = true
		t1168.nvfb = false
		t1168.aatk = false
		t1168.tag = v195
		t1049["rbxassetid://10413826409"] = t1168
		end
		do
		local t1172 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2229 = table.create(1)
		do
		local t1173 = { _type = v193, name = "Release" }
		local t1174 = { Y = 15, X = 10, Z = 10 }
		t1173.hitbox = t1174
		t1173.when = 450
		t1173.ihbc = false
		v2229[1] = t1173
		end
		t1172.actions = v2229
		t1172.ndfb = false
		t1172.nbfb = false
		t1172._id = "rbxassetid://121003629056681"
		t1172.mat = 2000
		t1172.rpue = false
		t1172.srpn = false
		t1172.punishable = 0
		t1172.name = "BloodFoulerM1_1"
		do
		local t1175 = { Y = 0, X = 0, Z = 0 }
		t1172.hitbox = t1175
		end
		t1172.fhb = false
		t1172.imdd = 0
		t1172.duih = false
		t1172.rsd = 0
		t1172.umoa = true
		t1172.ibfc = false
		t1172.bfht = 0.3
		t1172.pfh = true
		t1172.pfht = 0.5000000596046448
		t1172.after = 0
		t1172.dp = false
		t1172.imb = false
		t1172.phd = false
		t1172.smn = false
		t1172.phds = 0.6
		t1172.iae = false
		t1172.ha = false
		t1172.smod = "WeaponTest"
		t1172.imxd = 72
		t1172.drl = true
		t1172.nvfb = true
		t1172.aatk = false
		t1172.tag = "M1"
		t1049["rbxassetid://121003629056681"] = t1172
		end
		do
		local t1176 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://81374297342678",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericUntrainedFist2"
		}
		do
		local t1177 = { Y = 0, X = 0, Z = 0 }
		t1176.hitbox = t1177
		end
		t1176.fhb = false
		t1176.imdd = 0
		t1176.duih = false
		t1176.rsd = 0
		t1176.umoa = true
		t1176.ibfc = false
		t1176.bfht = 0.6
		t1176.pfh = false
		t1176.pfht = 0.2500000298023224
		t1176.after = 0
		t1176.dp = true
		t1176.imb = false
		t1176.phd = true
		t1176.smn = false
		t1176.phds = 0.2500000298023224
		t1176.iae = false
		t1176.ha = false
		t1176.smod = "WeaponTest"
		t1176.imxd = 72
		t1176.drl = true
		t1176.nvfb = true
		t1176.aatk = false
		t1176.tag = "M1"
		t1049["rbxassetid://81374297342678"] = t1176
		end
		do
		local t1178 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2230 = table.create(1)
		do
		local t1179 = { _type = v193, name = "Release" }
		local t1180 = { Y = 15, X = 15, Z = 15 }
		t1179.hitbox = t1180
		t1179.when = 600
		t1179.ihbc = false
		v2230[1] = t1179
		end
		t1178.actions = v2230
		t1178.ndfb = false
		t1178.nbfb = false
		t1178._id = "rbxassetid://6356249386"
		t1178.mat = 2000
		t1178.rpue = false
		t1178.srpn = false
		t1178.punishable = 0
		t1178.name = "LethalInjection"
		do
		local t1181 = { Y = 20, X = 20, Z = 20 }
		t1178.hitbox = t1181
		end
		t1178.fhb = true
		t1178.imdd = 0
		t1178.duih = true
		t1178.rsd = 0
		t1178.umoa = false
		t1178.ibfc = false
		t1178.bfht = 0.3
		t1178.pfh = false
		t1178.pfht = 0.15
		t1178.after = 0
		t1178.dp = false
		t1178.imb = false
		t1178.phd = false
		t1178.smn = false
		t1178.phds = 0
		t1178.iae = false
		t1178.ha = false
		t1178.smod = v194
		t1178.imxd = 118
		t1178.drl = true
		t1178.nvfb = false
		t1178.aatk = false
		t1178.tag = "Mantra"
		t1049["rbxassetid://6356249386"] = t1178
		end
		do
		local t1182 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2231 = table.create(1)
		do
		local t1183 = { _type = v193, name = "1" }
		local t1184 = { Y = 15, X = 23, Z = 23 }
		t1183.hitbox = t1184
		t1183.when = 200
		t1183.ihbc = false
		v2231[1] = t1183
		end
		t1182.actions = v2231
		t1182.ndfb = false
		t1182.nbfb = false
		t1182._id = "rbxassetid://14954130177"
		t1182.mat = 2000
		t1182.rpue = false
		t1182.srpn = false
		t1182.punishable = 0
		t1182.name = "Caltrops"
		do
		local t1185 = { Y = 0, X = 0, Z = 0 }
		t1182.hitbox = t1185
		end
		t1182.fhb = true
		t1182.imdd = 0
		t1182.duih = false
		t1182.rsd = 0
		t1182.umoa = false
		t1182.ibfc = false
		t1182.bfht = 0.3
		t1182.pfh = true
		t1182.pfht = 0.15
		t1182.after = 0
		t1182.dp = false
		t1182.imb = false
		t1182.phd = false
		t1182.smn = false
		t1182.phds = 0
		t1182.iae = false
		t1182.ha = false
		t1182.smod = v194
		t1182.imxd = 64
		t1182.drl = true
		t1182.nvfb = false
		t1182.aatk = false
		t1182.tag = "Mantra"
		t1049["rbxassetid://14954130177"] = t1182
		end
		do
		local t1186 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2232 = table.create(1)
		do
		local t1187 = { _type = v193, name = "1" }
		local t1188 = { Y = 9, X = 10, Z = 14 }
		t1187.hitbox = t1188
		t1187.when = 250
		t1187.ihbc = false
		v2232[1] = t1187
		end
		t1186.actions = v2232
		t1186.ndfb = false
		t1186.nbfb = false
		t1186._id = "rbxassetid://88620745767944"
		t1186.mat = 2000
		t1186.rpue = false
		t1186.srpn = false
		t1186.punishable = 0
		t1186.name = "SpectralM1_2"
		do
		local t1189 = { Y = 0, X = 0, Z = 0 }
		t1186.hitbox = t1189
		end
		t1186.fhb = false
		t1186.imdd = 0
		t1186.duih = false
		t1186.rsd = 0
		t1186.umoa = true
		t1186.ibfc = false
		t1186.bfht = 0.6
		t1186.pfh = false
		t1186.pfht = 0.2500000298023224
		t1186.after = 0
		t1186.dp = true
		t1186.imb = false
		t1186.phd = true
		t1186.smn = false
		t1186.phds = 0.6
		t1186.iae = false
		t1186.ha = false
		t1186.smod = "WeaponTest"
		t1186.imxd = 72
		t1186.drl = true
		t1186.nvfb = true
		t1186.aatk = false
		t1186.tag = "M1"
		t1049["rbxassetid://88620745767944"] = t1186
		end
		do
		local t1190 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2233 = table.create(1)
		do
		local t1191 = { _type = v193, name = "1" }
		local t1192 = { Y = 42, X = 40, Z = 71 }
		t1191.hitbox = t1192
		t1191.when = 470
		t1191.ihbc = false
		v2233[1] = t1191
		end
		t1190.actions = v2233
		t1190.ndfb = false
		t1190.nbfb = false
		t1190._id = "rbxassetid://13246809405"
		t1190.mat = 2000
		t1190.rpue = false
		t1190.srpn = false
		t1190.punishable = 0
		t1190.name = "NeedleBarrageBlast"
		do
		local t1193 = { Y = 0, X = 0, Z = 0 }
		t1190.hitbox = t1193
		end
		t1190.fhb = false
		t1190.imdd = 0
		t1190.duih = false
		t1190.rsd = 0
		t1190.umoa = false
		t1190.ibfc = false
		t1190.bfht = 0.3
		t1190.pfh = false
		t1190.pfht = 0.15
		t1190.after = 0
		t1190.dp = false
		t1190.imb = false
		t1190.phd = false
		t1190.smn = false
		t1190.phds = 0
		t1190.iae = false
		t1190.ha = false
		t1190.smod = v194
		t1190.imxd = 129
		t1190.drl = true
		t1190.nvfb = false
		t1190.aatk = false
		t1190.tag = "Mantra"
		t1049["rbxassetid://13246809405"] = t1190
		end
		do
		local t1194 = { rpd = 100, hso = 5, ieae = false, iapf = false }
		local v2234 = table.create(1)
		do
		local t1195 = { _type = v193, name = "Release" }
		local t1196 = { Y = 18, X = 18, Z = 25 }
		t1195.hitbox = t1196
		t1195.when = 350
		t1195.ihbc = false
		v2234[1] = t1195
		end
		t1194.actions = v2234
		t1194.ndfb = false
		t1194.nbfb = true
		t1194._id = "rbxassetid://106306743037005"
		t1194.mat = 2000
		t1194.rpue = true
		t1194.srpn = false
		t1194.punishable = 0
		t1194.name = "WealnWoeRunningCrit"
		do
		local t1197 = { Y = 18, X = 15, Z = 14 }
		t1194.hitbox = t1197
		end
		t1194.fhb = true
		t1194.imdd = 0
		t1194.duih = true
		t1194.rsd = 350
		t1194.umoa = false
		t1194.ibfc = false
		t1194.bfht = 0.3
		t1194.pfh = true
		t1194.pfht = 0.15
		t1194.after = 0
		t1194.dp = false
		t1194.imb = false
		t1194.phd = false
		t1194.smn = false
		t1194.phds = 0
		t1194.iae = false
		t1194.ha = true
		t1194.smod = v194
		t1194.imxd = 150
		t1194.drl = true
		t1194.nvfb = false
		t1194.aatk = false
		t1194.tag = "Critical"
		t1049["rbxassetid://106306743037005"] = t1194
		end
		do
		local t1198 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2235 = table.create(1)
		do
		local t1199 = { _type = v193, name = "Release" }
		local t1200 = { Y = 40, X = 20, Z = 31 }
		t1199.hitbox = t1200
		t1199.when = 750
		t1199.ihbc = false
		v2235[1] = t1199
		end
		t1198.actions = v2235
		t1198.ndfb = false
		t1198.nbfb = false
		t1198._id = "rbxassetid://7639988883"
		t1198.mat = 2000
		t1198.rpue = false
		t1198.srpn = false
		t1198.punishable = 0
		t1198.name = "DeepOwlSwipe2"
		do
		local t1201 = { Y = 0, X = 0, Z = 0 }
		t1198.hitbox = t1201
		end
		t1198.fhb = true
		t1198.imdd = 0
		t1198.duih = false
		t1198.rsd = 0
		t1198.umoa = false
		t1198.ibfc = false
		t1198.bfht = 0.3
		t1198.pfh = false
		t1198.pfht = 0.15
		t1198.after = 0
		t1198.dp = false
		t1198.imb = false
		t1198.phd = false
		t1198.smn = false
		t1198.phds = 0
		t1198.iae = false
		t1198.ha = false
		t1198.smod = v194
		t1198.imxd = 86
		t1198.drl = true
		t1198.nvfb = false
		t1198.aatk = false
		t1198.tag = v195
		t1049["rbxassetid://7639988883"] = t1198
		end
		do
		local t1202 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2236 = table.create(1)
		do
		local t1203 = { _type = v193, name = "1" }
		local t1204 = { Y = 31, X = 27, Z = 40 }
		t1203.hitbox = t1204
		t1203.when = 0
		t1203.ihbc = false
		v2236[1] = t1203
		end
		t1202.actions = v2236
		t1202.ndfb = false
		t1202.nbfb = false
		t1202._id = "rbxassetid://6922042769"
		t1202.mat = 2000
		t1202.rpue = false
		t1202.srpn = false
		t1202.punishable = 0
		t1202.name = "SquibboSlide"
		do
		local t1205 = { Y = 0, X = 0, Z = 0 }
		t1202.hitbox = t1205
		end
		t1202.fhb = true
		t1202.imdd = 0
		t1202.duih = false
		t1202.rsd = 0
		t1202.umoa = false
		t1202.ibfc = false
		t1202.bfht = 0.3
		t1202.pfh = false
		t1202.pfht = 0.15
		t1202.after = 0
		t1202.dp = false
		t1202.imb = false
		t1202.phd = false
		t1202.smn = false
		t1202.phds = 0
		t1202.iae = false
		t1202.ha = true
		t1202.smod = v194
		t1202.imxd = 107
		t1202.drl = true
		t1202.nvfb = false
		t1202.aatk = false
		t1202.tag = v195
		t1049["rbxassetid://6922042769"] = t1202
		end
		do
		local t1206 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2237 = table.create(4)
		do
		local t1207 = { _type = v193, name = "1" }
		local t1208 = { Y = 23, X = 33, Z = 27 }
		t1207.hitbox = t1208
		t1207.when = 510
		t1207.ihbc = false
		local t1209 = { _type = "End Crouch", name = "4" }
		local t1210 = { Y = 21, X = 32, Z = 20 }
		t1209.hitbox = t1210
		t1209.when = 2360
		t1209.ihbc = false
		local t1211 = { _type = "Start Crouch", name = "3" }
		local t1212 = { Y = 24, X = 32, Z = 25 }
		t1211.hitbox = t1212
		t1211.when = 1260
		t1211.ihbc = false
		local t1213 = { _type = v193, name = "2" }
		local t1214 = { Y = 21, X = 32, Z = 25 }
		t1213.hitbox = t1214
		t1213.when = 1120
		t1213.ihbc = false
		v2237[1] = t1207
		end
		v2237[2] = t1209
		v2237[3] = t1211
		v2237[4] = t1213
		t1206.actions = v2237
		t1206.ndfb = false
		t1206.nbfb = false
		t1206._id = "rbxassetid://100777123071173"
		t1206.mat = 2000
		t1206.rpue = false
		t1206.srpn = false
		t1206.punishable = 0
		t1206.name = "IceChampion3Hit"
		do
		local t1215 = { Y = 0, X = 0, Z = 0 }
		t1206.hitbox = t1215
		end
		t1206.fhb = true
		t1206.imdd = 0
		t1206.duih = false
		t1206.rsd = 0
		t1206.umoa = false
		t1206.ibfc = false
		t1206.bfht = 0.3
		t1206.pfh = false
		t1206.pfht = 0.15
		t1206.after = 0
		t1206.dp = false
		t1206.imb = false
		t1206.phd = false
		t1206.smn = false
		t1206.phds = 0
		t1206.iae = false
		t1206.ha = true
		t1206.smod = v194
		t1206.imxd = 1002
		t1206.drl = true
		t1206.nvfb = false
		t1206.aatk = false
		t1206.tag = v195
		t1049["rbxassetid://100777123071173"] = t1206
		end
		do
		local t1216 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2238 = table.create(1)
		do
		local t1217 = { _type = v193, name = "1" }
		local t1218 = { Y = 50, X = 51, Z = 50 }
		t1217.hitbox = t1218
		t1217.when = 100
		t1217.ihbc = false
		v2238[1] = t1217
		end
		t1216.actions = v2238
		t1216.ndfb = false
		t1216.nbfb = false
		t1216._id = "rbxassetid://5778357994"
		t1216.mat = 2000
		t1216.rpue = false
		t1216.srpn = false
		t1216.punishable = 0
		t1216.name = "FlameRepulsion"
		do
		local t1219 = { Y = 32, X = 32, Z = 32 }
		t1216.hitbox = t1219
		end
		t1216.fhb = false
		t1216.imdd = 0
		t1216.duih = false
		t1216.rsd = 0
		t1216.umoa = true
		t1216.ibfc = false
		t1216.bfht = 0.3
		t1216.pfh = false
		t1216.pfht = 0.15
		t1216.after = 0
		t1216.dp = false
		t1216.imb = false
		t1216.phd = false
		t1216.smn = false
		t1216.phds = 0
		t1216.iae = false
		t1216.ha = false
		t1216.smod = "FlameRepulsion"
		t1216.imxd = 96
		t1216.drl = true
		t1216.nvfb = false
		t1216.aatk = false
		t1216.tag = "Mantra"
		t1049["rbxassetid://5778357994"] = t1216
		end
		do
		local t1220 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2239 = table.create(1)
		do
		local t1221 = { _type = v193, name = "1" }
		local t1222 = { Y = 12, X = 15, Z = 12 }
		t1221.hitbox = t1222
		t1221.when = 325
		t1221.ihbc = false
		v2239[1] = t1221
		end
		t1220.actions = v2239
		t1220.ndfb = false
		t1220.nbfb = false
		t1220._id = "rbxassetid://16372422960"
		t1220.mat = 2000
		t1220.rpue = false
		t1220.srpn = false
		t1220.punishable = 0
		t1220.name = "PurpleCloud2"
		do
		local t1223 = { Y = 0, X = 0, Z = 0 }
		t1220.hitbox = t1223
		end
		t1220.fhb = false
		t1220.imdd = 0
		t1220.duih = false
		t1220.rsd = 0
		t1220.umoa = true
		t1220.ibfc = false
		t1220.bfht = 0.3
		t1220.pfh = true
		t1220.pfht = 0.5000000596046448
		t1220.after = 0
		t1220.dp = false
		t1220.imb = false
		t1220.phd = false
		t1220.smn = false
		t1220.phds = 0.6
		t1220.iae = false
		t1220.ha = false
		t1220.smod = "WeaponTest"
		t1220.imxd = 72
		t1220.drl = true
		t1220.nvfb = true
		t1220.aatk = false
		t1220.tag = "M1"
		t1049["rbxassetid://16372422960"] = t1220
		end
		do
		local t1224 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2240 = table.create(1)
		do
		local t1225 = { _type = v193, name = "1" }
		local t1226 = { Y = 12, X = 16, Z = 18 }
		t1225.hitbox = t1226
		t1225.when = 400
		t1225.ihbc = false
		v2240[1] = t1225
		end
		t1224.actions = v2240
		t1224.ndfb = false
		t1224.nbfb = true
		t1224._id = "rbxassetid://103325425676000"
		t1224.mat = 2000
		t1224.rpue = false
		t1224.srpn = false
		t1224.punishable = 0
		t1224.name = "ScalesplitterCrit"
		do
		local t1227 = { Y = 0, X = 0, Z = 0 }
		t1224.hitbox = t1227
		end
		t1224.fhb = true
		t1224.imdd = 0
		t1224.duih = false
		t1224.rsd = 0
		t1224.umoa = false
		t1224.ibfc = false
		t1224.bfht = 0.3
		t1224.pfh = false
		t1224.pfht = 0.15
		t1224.after = 0
		t1224.dp = false
		t1224.imb = false
		t1224.phd = false
		t1224.smn = false
		t1224.phds = 0
		t1224.iae = false
		t1224.ha = true
		t1224.smod = v194
		t1224.imxd = 43
		t1224.drl = true
		t1224.nvfb = false
		t1224.aatk = false
		t1224.tag = "Critical"
		t1049["rbxassetid://103325425676000"] = t1224
		end
		do
		local t1228 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2241 = table.create(1)
		do
		local t1229 = { _type = v193, name = "Release" }
		local t1230 = { Y = 31, X = 27, Z = 28 }
		t1229.hitbox = t1230
		t1229.when = 450
		t1229.ihbc = false
		v2241[1] = t1229
		end
		t1228.actions = v2241
		t1228.ndfb = false
		t1228.nbfb = false
		t1228._id = "rbxassetid://11328614766"
		t1228.mat = 2000
		t1228.rpue = false
		t1228.srpn = false
		t1228.punishable = 0
		t1228.name = "ContractorPull"
		do
		local t1231 = { Y = 67, X = 67, Z = 67 }
		t1228.hitbox = t1231
		end
		t1228.fhb = false
		t1228.imdd = 0
		t1228.duih = true
		t1228.rsd = 0
		t1228.umoa = true
		t1228.ibfc = false
		t1228.bfht = 0.3
		t1228.pfh = false
		t1228.pfht = 0.15
		t1228.after = 0
		t1228.dp = false
		t1228.imb = false
		t1228.phd = false
		t1228.smn = false
		t1228.phds = 0
		t1228.iae = true
		t1228.ha = false
		t1228.smod = "LordsSlice"
		t1228.imxd = 134
		t1228.drl = true
		t1228.nvfb = false
		t1228.aatk = false
		t1228.tag = "Mantra"
		t1049["rbxassetid://11328614766"] = t1228
		end
		do
		local t1232 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://13242083070",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "FirstLight2"
		}
		do
		local t1233 = { Y = 0, X = 0, Z = 0 }
		t1232.hitbox = t1233
		end
		t1232.fhb = false
		t1232.imdd = 0
		t1232.duih = false
		t1232.rsd = 0
		t1232.umoa = true
		t1232.ibfc = false
		t1232.bfht = 0.3
		t1232.pfh = true
		t1232.pfht = 0.5000000596046448
		t1232.after = 0
		t1232.dp = false
		t1232.imb = false
		t1232.phd = false
		t1232.smn = false
		t1232.phds = 0.6
		t1232.iae = false
		t1232.ha = false
		t1232.smod = "WeaponTest"
		t1232.imxd = 72
		t1232.drl = true
		t1232.nvfb = true
		t1232.aatk = false
		t1232.tag = "M1"
		t1049["rbxassetid://13242083070"] = t1232
		end
		do
		local t1234 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2242 = table.create(2)
		do
		local t1235 = { _type = v193, name = "1" }
		local t1236 = { Y = 11, X = 14, Z = 15 }
		t1235.hitbox = t1236
		t1235.when = 380
		t1235.ihbc = false
		local t1237 = { _type = v193, name = "2" }
		local t1238 = { Y = 11, X = 12, Z = 18 }
		t1237.hitbox = t1238
		t1237.when = 900
		t1237.ihbc = false
		v2242[1] = t1235
		end
		v2242[2] = t1237
		t1234.actions = v2242
		t1234.ndfb = false
		t1234.nbfb = true
		t1234._id = "rbxassetid://118991358495157"
		t1234.mat = 2000
		t1234.rpue = false
		t1234.srpn = false
		t1234.punishable = 0
		t1234.name = "ForgeGHCrit"
		do
		local t1239 = { Y = 0, X = 0, Z = 0 }
		t1234.hitbox = t1239
		end
		t1234.fhb = true
		t1234.imdd = 0
		t1234.duih = false
		t1234.rsd = 0
		t1234.umoa = false
		t1234.ibfc = false
		t1234.bfht = 0.3
		t1234.pfh = false
		t1234.pfht = 0.15
		t1234.after = 0
		t1234.dp = false
		t1234.imb = false
		t1234.phd = false
		t1234.smn = false
		t1234.phds = 0
		t1234.iae = false
		t1234.ha = true
		t1234.smod = v194
		t1234.imxd = 53
		t1234.drl = true
		t1234.nvfb = false
		t1234.aatk = false
		t1234.tag = "Critical"
		t1049["rbxassetid://118991358495157"] = t1234
		end
		do
		local t1240 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2243 = table.create(1)
		do
		local t1241 = { _type = "Dodge", name = "1" }
		local t1242 = { Y = 300, X = 300, Z = 300 }
		t1241.hitbox = t1242
		t1241.when = 660
		t1241.ihbc = false
		v2243[1] = t1241
		end
		t1240.actions = v2243
		t1240.ndfb = false
		t1240.nbfb = false
		t1240._id = "rbxassetid://18967392881"
		t1240.mat = 2000
		t1240.rpue = false
		t1240.srpn = false
		t1240.punishable = 0
		t1240.name = "ENMITYAXETHROW"
		do
		local t1243 = { Y = 0, X = 0, Z = 0 }
		t1240.hitbox = t1243
		end
		t1240.fhb = false
		t1240.imdd = 0
		t1240.duih = false
		t1240.rsd = 0
		t1240.umoa = false
		t1240.ibfc = false
		t1240.bfht = 0.3
		t1240.pfh = false
		t1240.pfht = 0.15
		t1240.after = 0
		t1240.dp = false
		t1240.imb = false
		t1240.phd = false
		t1240.smn = false
		t1240.phds = 0
		t1240.iae = false
		t1240.ha = true
		t1240.smod = v194
		t1240.imxd = 840
		t1240.drl = true
		t1240.nvfb = false
		t1240.aatk = false
		t1240.tag = v195
		t1049["rbxassetid://18967392881"] = t1240
		end
		do
		local t1244 = { rpd = 50, hso = 0, ieae = false, iapf = false }
		local v2244 = table.create(1)
		do
		local t1245 = { _type = v193, name = "1" }
		local t1246 = { Y = 31, X = 20, Z = 25 }
		t1245.hitbox = t1246
		t1245.when = 300
		t1245.ihbc = false
		v2244[1] = t1245
		end
		t1244.actions = v2244
		t1244.ndfb = false
		t1244.nbfb = true
		t1244._id = "rbxassetid://15105011815"
		t1244.mat = 2000
		t1244.rpue = false
		t1244.srpn = false
		t1244.punishable = 0
		t1244.name = "LFTCrit2"
		do
		local t1247 = { Y = 0, X = 0, Z = 0 }
		t1244.hitbox = t1247
		end
		t1244.fhb = false
		t1244.imdd = 0
		t1244.duih = false
		t1244.rsd = 350
		t1244.umoa = false
		t1244.ibfc = false
		t1244.bfht = 0.3
		t1244.pfh = false
		t1244.pfht = 0.15
		t1244.after = 0
		t1244.dp = false
		t1244.imb = false
		t1244.phd = false
		t1244.smn = false
		t1244.phds = 0
		t1244.iae = false
		t1244.ha = true
		t1244.smod = v194
		t1244.imxd = 64
		t1244.drl = true
		t1244.nvfb = false
		t1244.aatk = false
		t1244.tag = "Critical"
		t1049["rbxassetid://15105011815"] = t1244
		end
		do
		local t1248 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2245 = table.create(1)
		do
		local t1249 = { _type = v193, name = "1" }
		local t1250 = { Y = 16, X = 16, Z = 16 }
		t1249.hitbox = t1250
		t1249.when = 533
		t1249.ihbc = false
		v2245[1] = t1249
		end
		t1248.actions = v2245
		t1248.ndfb = false
		t1248.nbfb = false
		t1248._id = "rbxassetid://7600224169"
		t1248.mat = 2000
		t1248.rpue = false
		t1248.srpn = false
		t1248.punishable = 0
		t1248.name = "1_GenericSword2"
		do
		local t1251 = { Y = 0, X = 0, Z = 0 }
		t1248.hitbox = t1251
		end
		t1248.fhb = false
		t1248.imdd = 0
		t1248.duih = false
		t1248.rsd = 0
		t1248.umoa = true
		t1248.ibfc = false
		t1248.bfht = 0.3
		t1248.pfh = true
		t1248.pfht = 0.5
		t1248.after = 0
		t1248.dp = false
		t1248.imb = false
		t1248.phd = false
		t1248.smn = false
		t1248.phds = 0.6
		t1248.iae = false
		t1248.ha = false
		t1248.smod = "WeaponTest"
		t1248.imxd = 72
		t1248.drl = true
		t1248.nvfb = true
		t1248.aatk = false
		t1248.tag = "M1"
		t1049["rbxassetid://7600224169"] = t1248
		end
		do
		local t1252 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2246 = table.create(3)
		do
		local t1253 = { _type = "Jump", name = "1" }
		local t1254 = { Y = 23, X = 33, Z = 27 }
		t1253.hitbox = t1254
		t1253.when = 570
		t1253.ihbc = false
		local t1255 = { _type = "End Crouch", name = "3" }
		local t1256 = { Y = 24, X = 32, Z = 25 }
		t1255.hitbox = t1256
		t1255.when = 1880
		t1255.ihbc = false
		local t1257 = { _type = "Start Crouch", name = "2" }
		local t1258 = { Y = 21, X = 32, Z = 25 }
		t1257.hitbox = t1258
		t1257.when = 780
		t1257.ihbc = false
		v2246[1] = t1253
		end
		v2246[2] = t1255
		v2246[3] = t1257
		t1252.actions = v2246
		t1252.ndfb = false
		t1252.nbfb = false
		t1252._id = "rbxassetid://80169226986818"
		t1252.mat = 2000
		t1252.rpue = false
		t1252.srpn = false
		t1252.punishable = 0
		t1252.name = "Ice Champion Sweep"
		do
		local t1259 = { Y = 0, X = 0, Z = 0 }
		t1252.hitbox = t1259
		end
		t1252.fhb = true
		t1252.imdd = 0
		t1252.duih = false
		t1252.rsd = 0
		t1252.umoa = false
		t1252.ibfc = false
		t1252.bfht = 0.3
		t1252.pfh = false
		t1252.pfht = 0.15
		t1252.after = 0
		t1252.dp = false
		t1252.imb = false
		t1252.phd = false
		t1252.smn = false
		t1252.phds = 0
		t1252.iae = false
		t1252.ha = true
		t1252.smod = v194
		t1252.imxd = 1002
		t1252.drl = true
		t1252.nvfb = false
		t1252.aatk = false
		t1252.tag = v195
		t1049["rbxassetid://80169226986818"] = t1252
		end
		do
		local t1260 = {
			rpd = 0,
			hso = 10,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://139012331361882",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ElderPrimaDoubleHangSwing2"
		}
		do
		local t1261 = { Y = 0, X = 0, Z = 0 }
		t1260.hitbox = t1261
		end
		t1260.fhb = false
		t1260.imdd = 0
		t1260.duih = false
		t1260.rsd = 0
		t1260.umoa = true
		t1260.ibfc = false
		t1260.bfht = 0.3
		t1260.pfh = false
		t1260.pfht = 0.15
		t1260.after = 0
		t1260.dp = false
		t1260.imb = false
		t1260.phd = false
		t1260.smn = false
		t1260.phds = 0
		t1260.iae = false
		t1260.ha = true
		t1260.smod = "ElderPrimaSlam"
		t1260.imxd = 301
		t1260.drl = true
		t1260.nvfb = false
		t1260.aatk = false
		t1260.tag = v195
		t1049["rbxassetid://139012331361882"] = t1260
		end
		do
		local t1262 = { rpd = 0, hso = 20, ieae = false, iapf = false }
		local v2247 = table.create(1)
		do
		local t1263 = { _type = v193, name = "1" }
		local t1264 = { Y = 153, X = 100, Z = 100 }
		t1263.hitbox = t1264
		t1263.when = 1250
		t1263.ihbc = false
		v2247[1] = t1263
		end
		t1262.actions = v2247
		t1262.ndfb = false
		t1262.nbfb = false
		t1262._id = "rbxassetid://70906009312691"
		t1262.mat = 2000
		t1262.rpue = false
		t1262.srpn = false
		t1262.punishable = 0
		t1262.name = "ENMITYSLASHLEAP"
		do
		local t1265 = { Y = 0, X = 0, Z = 0 }
		t1262.hitbox = t1265
		end
		t1262.fhb = true
		t1262.imdd = 0
		t1262.duih = false
		t1262.rsd = 0
		t1262.umoa = false
		t1262.ibfc = false
		t1262.bfht = 0.3
		t1262.pfh = false
		t1262.pfht = 0.15
		t1262.after = 0
		t1262.dp = false
		t1262.imb = false
		t1262.phd = false
		t1262.smn = false
		t1262.phds = 0
		t1262.iae = false
		t1262.ha = true
		t1262.smod = v194
		t1262.imxd = 528
		t1262.drl = true
		t1262.nvfb = false
		t1262.aatk = false
		t1262.tag = v195
		t1049["rbxassetid://70906009312691"] = t1262
		end
		do
		local t1266 = { rpd = 150, hso = 0, ieae = false, iapf = false }
		local v2248 = table.create(1)
		do
		local t1267 = { _type = "Forced Full Dodge", name = "Release" }
		local t1268 = { Y = 25, X = 15, Z = 25 }
		t1267.hitbox = t1268
		t1267.when = 1000
		t1267.ihbc = false
		v2248[1] = t1267
		end
		t1266.actions = v2248
		t1266.ndfb = false
		t1266.nbfb = false
		t1266._id = "rbxassetid://9474993606"
		t1266.mat = 2000
		t1266.rpue = false
		t1266.srpn = false
		t1266.punishable = 0
		t1266.name = "CroccoPoison"
		do
		local t1269 = { Y = 0, X = 0, Z = 0 }
		t1266.hitbox = t1269
		end
		t1266.fhb = true
		t1266.imdd = 0
		t1266.duih = false
		t1266.rsd = 0
		t1266.umoa = false
		t1266.ibfc = false
		t1266.bfht = 0.3
		t1266.pfh = false
		t1266.pfht = 0.15
		t1266.after = 0
		t1266.dp = false
		t1266.imb = false
		t1266.phd = false
		t1266.smn = false
		t1266.phds = 0
		t1266.iae = true
		t1266.ha = true
		t1266.smod = "CroccoTripleBite"
		t1266.imxd = 107
		t1266.drl = true
		t1266.nvfb = false
		t1266.aatk = false
		t1266.tag = v195
		t1049["rbxassetid://9474993606"] = t1266
		end
		do
		local t1270 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://18193351510",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "DeepspindleRunningCrit"
		}
		do
		local t1271 = { Y = 0, X = 0, Z = 0 }
		t1270.hitbox = t1271
		end
		t1270.fhb = true
		t1270.imdd = 0
		t1270.duih = false
		t1270.rsd = 0
		t1270.umoa = true
		t1270.ibfc = false
		t1270.bfht = 0.3
		t1270.pfh = false
		t1270.pfht = 0.15
		t1270.after = 0
		t1270.dp = false
		t1270.imb = false
		t1270.phd = false
		t1270.smn = false
		t1270.phds = 0
		t1270.iae = true
		t1270.ha = false
		t1270.smod = "DeepspindleCrit"
		t1270.imxd = 107
		t1270.drl = true
		t1270.nvfb = false
		t1270.aatk = false
		t1270.tag = v195
		t1049["rbxassetid://18193351510"] = t1270
		end
		do
		local t1272 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2249 = table.create(1)
		do
		local t1273 = { _type = v193, name = "1" }
		local t1274 = { Y = 11, X = 18, Z = 20 }
		t1273.hitbox = t1274
		t1273.when = 650
		t1273.ihbc = false
		v2249[1] = t1273
		end
		t1272.actions = v2249
		t1272.ndfb = false
		t1272.nbfb = true
		t1272._id = "rbxassetid://18553734325"
		t1272.mat = 2000
		t1272.rpue = false
		t1272.srpn = false
		t1272.punishable = 0
		t1272.name = "NocturneCrit"
		do
		local t1275 = { Y = 0, X = 0, Z = 0 }
		t1272.hitbox = t1275
		end
		t1272.fhb = true
		t1272.imdd = 0
		t1272.duih = false
		t1272.rsd = 0
		t1272.umoa = false
		t1272.ibfc = false
		t1272.bfht = 0.3
		t1272.pfh = false
		t1272.pfht = 0.15
		t1272.after = 0
		t1272.dp = false
		t1272.imb = false
		t1272.phd = false
		t1272.smn = false
		t1272.phds = 0
		t1272.iae = false
		t1272.ha = true
		t1272.smod = v194
		t1272.imxd = 96
		t1272.drl = true
		t1272.nvfb = false
		t1272.aatk = false
		t1272.tag = "Critical"
		t1049["rbxassetid://18553734325"] = t1272
		end
		do
		local t1276 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2250 = table.create(1)
		do
		local t1277 = { _type = v193, name = "Release" }
		local t1278 = { Y = 300, X = 300, Z = 300 }
		t1277.hitbox = t1278
		t1277.when = 500
		t1277.ihbc = false
		v2250[1] = t1277
		end
		t1276.actions = v2250
		t1276.ndfb = false
		t1276.nbfb = false
		t1276._id = "rbxassetid://11710417615"
		t1276.mat = 2000
		t1276.rpue = false
		t1276.srpn = false
		t1276.punishable = 0
		t1276.name = "SharkoCoral"
		do
		local t1279 = { Y = 0, X = 0, Z = 0 }
		t1276.hitbox = t1279
		end
		t1276.fhb = false
		t1276.imdd = 0
		t1276.duih = false
		t1276.rsd = 0
		t1276.umoa = false
		t1276.ibfc = false
		t1276.bfht = 0.3
		t1276.pfh = false
		t1276.pfht = 0.15
		t1276.after = 0
		t1276.dp = false
		t1276.imb = false
		t1276.phd = false
		t1276.smn = false
		t1276.phds = 0
		t1276.iae = false
		t1276.ha = true
		t1276.smod = v194
		t1276.imxd = 215
		t1276.drl = true
		t1276.nvfb = false
		t1276.aatk = false
		t1276.tag = v195
		t1049["rbxassetid://11710417615"] = t1276
		end
		do
		local t1280 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2251 = table.create(1)
		do
		local t1281 = { _type = v193, name = "1" }
		local t1282 = { Y = 252, X = 151, Z = 151 }
		t1281.hitbox = t1282
		t1281.when = 2550
		t1281.ihbc = false
		v2251[1] = t1281
		end
		t1280.actions = v2251
		t1280.ndfb = false
		t1280.nbfb = false
		t1280._id = "rbxassetid://82315723491864"
		t1280.mat = 2000
		t1280.rpue = false
		t1280.srpn = false
		t1280.punishable = 0
		t1280.name = "ElderPrimaUltimateStomp"
		do
		local t1283 = { Y = 0, X = 0, Z = 0 }
		t1280.hitbox = t1283
		end
		t1280.fhb = false
		t1280.imdd = 0
		t1280.duih = false
		t1280.rsd = 0
		t1280.umoa = true
		t1280.ibfc = false
		t1280.bfht = 0.3
		t1280.pfh = false
		t1280.pfht = 0.15
		t1280.after = 0
		t1280.dp = false
		t1280.imb = false
		t1280.phd = false
		t1280.smn = false
		t1280.phds = 0
		t1280.iae = false
		t1280.ha = true
		t1280.smod = "ElderPrimaUltimateStomp"
		t1280.imxd = 215
		t1280.drl = true
		t1280.nvfb = false
		t1280.aatk = false
		t1280.tag = v195
		t1049["rbxassetid://82315723491864"] = t1280
		end
		do
		local t1284 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://11887892548",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericGreathammerUppercut"
		}
		do
		local t1285 = { Y = 0, X = 0, Z = 0 }
		t1284.hitbox = t1285
		end
		t1284.fhb = true
		t1284.imdd = 0
		t1284.duih = false
		t1284.rsd = 0
		t1284.umoa = true
		t1284.ibfc = false
		t1284.bfht = 0.3
		t1284.pfh = true
		t1284.pfht = 0.2500000298023224
		t1284.after = 0
		t1284.dp = false
		t1284.imb = false
		t1284.phd = true
		t1284.smn = false
		t1284.phds = 1
		t1284.iae = false
		t1284.ha = false
		t1284.smod = "WeaponUppercutTest"
		t1284.imxd = 72
		t1284.drl = true
		t1284.nvfb = true
		t1284.aatk = false
		t1284.tag = "M1"
		t1049["rbxassetid://11887892548"] = t1284
		end
		do
		local t1286 = { rpd = 400, hso = -10, ieae = false, iapf = false }
		local v2252 = table.create(3)
		do
		local t1287 = { _type = v193, name = "Release" }
		local t1288 = { Y = 25, X = 10, Z = 15 }
		t1287.hitbox = t1288
		t1287.when = 500
		t1287.ihbc = false
		local t1289 = { _type = v193, name = "3" }
		local t1290 = { Y = 25, X = 10, Z = 15 }
		t1289.hitbox = t1290
		t1289.when = 1800
		t1289.ihbc = false
		local t1291 = { _type = v193, name = "2" }
		local t1292 = { Y = 25, X = 10, Z = 15 }
		t1291.hitbox = t1292
		t1291.when = 1200
		t1291.ihbc = false
		v2252[1] = t1287
		end
		v2252[2] = t1289
		v2252[3] = t1291
		t1286.actions = v2252
		t1286.ndfb = false
		t1286.nbfb = false
		t1286._id = "rbxassetid://8041947316"
		t1286.mat = 2000
		t1286.rpue = false
		t1286.srpn = false
		t1286.punishable = 0
		t1286.name = "TerrapodStampede"
		do
		local t1293 = { Y = 40, X = 41, Z = 40 }
		t1286.hitbox = t1293
		end
		t1286.fhb = false
		t1286.imdd = 0
		t1286.duih = false
		t1286.rsd = 600
		t1286.umoa = true
		t1286.ibfc = false
		t1286.bfht = 0.3
		t1286.pfh = false
		t1286.pfht = 0
		t1286.after = 0
		t1286.dp = true
		t1286.imb = false
		t1286.phd = false
		t1286.smn = false
		t1286.phds = 0
		t1286.iae = false
		t1286.ha = true
		t1286.smod = "TerrapodBarrage"
		t1286.imxd = 80
		t1286.drl = true
		t1286.nvfb = false
		t1286.aatk = false
		t1286.tag = v195
		t1049["rbxassetid://8041947316"] = t1286
		end
		do
		local t1294 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2253 = table.create(1)
		do
		local t1295 = { _type = v193, name = "Release" }
		local t1296 = { Y = 16, X = 18, Z = 15 }
		t1295.hitbox = t1296
		t1295.when = 350
		t1295.ihbc = false
		v2253[1] = t1295
		end
		t1294.actions = v2253
		t1294.ndfb = false
		t1294.nbfb = true
		t1294._id = "rbxassetid://16021787986"
		t1294.mat = 2000
		t1294.rpue = false
		t1294.srpn = false
		t1294.punishable = 0
		t1294.name = "ShatteredKatanaCrit"
		do
		local t1297 = { Y = 0, X = 0, Z = 0 }
		t1294.hitbox = t1297
		end
		t1294.fhb = true
		t1294.imdd = 0
		t1294.duih = false
		t1294.rsd = 0
		t1294.umoa = false
		t1294.ibfc = false
		t1294.bfht = 0.3
		t1294.pfh = true
		t1294.pfht = 0.302
		t1294.after = 0
		t1294.dp = false
		t1294.imb = false
		t1294.phd = false
		t1294.smn = false
		t1294.phds = 0
		t1294.iae = false
		t1294.ha = true
		t1294.smod = v194
		t1294.imxd = 75
		t1294.drl = true
		t1294.nvfb = false
		t1294.aatk = false
		t1294.tag = "Critical"
		t1049["rbxassetid://16021787986"] = t1294
		end
		do
		local t1298 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2254 = table.create(1)
		do
		local t1299 = { _type = v193, name = "1" }
		local t1300 = { Y = 11, X = 11, Z = 27 }
		t1299.hitbox = t1300
		t1299.when = 0
		t1299.ihbc = false
		v2254[1] = t1299
		end
		t1298.actions = v2254
		t1298.ndfb = false
		t1298.nbfb = false
		t1298._id = "rbxassetid://6055558740"
		t1298.mat = 2000
		t1298.rpue = false
		t1298.srpn = false
		t1298.punishable = 0
		t1298.name = "IceLasers"
		do
		local t1301 = { Y = 0, X = 0, Z = 0 }
		t1298.hitbox = t1301
		end
		t1298.fhb = true
		t1298.imdd = 0
		t1298.duih = false
		t1298.rsd = 0
		t1298.umoa = false
		t1298.ibfc = false
		t1298.bfht = 0.3
		t1298.pfh = false
		t1298.pfht = 0.15
		t1298.after = 0
		t1298.dp = false
		t1298.imb = false
		t1298.phd = false
		t1298.smn = false
		t1298.phds = 0
		t1298.iae = false
		t1298.ha = false
		t1298.smod = v194
		t1298.imxd = 118
		t1298.drl = true
		t1298.nvfb = false
		t1298.aatk = false
		t1298.tag = "Mantra"
		t1049["rbxassetid://6055558740"] = t1298
		end
		do
		local t1302 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://7576614609",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericDaggerAerial"
		}
		do
		local t1303 = { Y = 0, X = 0, Z = 0 }
		t1302.hitbox = t1303
		end
		t1302.fhb = true
		t1302.imdd = 0
		t1302.duih = false
		t1302.rsd = 0
		t1302.umoa = true
		t1302.ibfc = false
		t1302.bfht = 0.3
		t1302.pfh = true
		t1302.pfht = 0.15
		t1302.after = 0
		t1302.dp = false
		t1302.imb = false
		t1302.phd = true
		t1302.smn = false
		t1302.phds = 0
		t1302.iae = false
		t1302.ha = false
		t1302.smod = "WeaponAerialAttackTest"
		t1302.imxd = 72
		t1302.drl = true
		t1302.nvfb = true
		t1302.aatk = false
		t1302.tag = "M1"
		t1049["rbxassetid://7576614609"] = t1302
		end
		do
		local t1304 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2255 = table.create(1)
		do
		local t1305 = { _type = v193, name = "1" }
		local t1306 = { Y = 20, X = 28, Z = 43 }
		t1305.hitbox = t1306
		t1305.when = 50
		t1305.ihbc = false
		v2255[1] = t1305
		end
		t1304.actions = v2255
		t1304.ndfb = false
		t1304.nbfb = false
		t1304._id = "rbxassetid://7618754583"
		t1304.mat = 2000
		t1304.rpue = false
		t1304.srpn = false
		t1304.punishable = 0
		t1304.name = "FirePalm"
		do
		local t1307 = { Y = 0, X = 0, Z = 0 }
		t1304.hitbox = t1307
		end
		t1304.fhb = true
		t1304.imdd = 0
		t1304.duih = false
		t1304.rsd = 0
		t1304.umoa = true
		t1304.ibfc = false
		t1304.bfht = 0.3
		t1304.pfh = false
		t1304.pfht = 0.15
		t1304.after = 0
		t1304.dp = false
		t1304.imb = false
		t1304.phd = false
		t1304.smn = false
		t1304.phds = 0
		t1304.iae = false
		t1304.ha = false
		t1304.smod = "FirePalm"
		t1304.imxd = 75
		t1304.drl = true
		t1304.nvfb = false
		t1304.aatk = false
		t1304.tag = "Mantra"
		t1049["rbxassetid://7618754583"] = t1304
		end
		do
		local t1308 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2256 = table.create(2)
		do
		local t1309 = { _type = "Start Block", name = "1" }
		local t1310 = { Y = 21, X = 32, Z = 25 }
		t1309.hitbox = t1310
		t1309.when = 600
		t1309.ihbc = false
		local t1311 = { _type = "End Block", name = "2" }
		local t1312 = { Y = 300, X = 300, Z = 300 }
		t1311.hitbox = t1312
		t1311.when = 1000
		t1311.ihbc = false
		v2256[1] = t1309
		end
		v2256[2] = t1311
		t1308.actions = v2256
		t1308.ndfb = false
		t1308.nbfb = false
		t1308._id = "rbxassetid://129588531110694"
		t1308.mat = 2000
		t1308.rpue = false
		t1308.srpn = false
		t1308.punishable = 0
		t1308.name = "ShogunGreatCleave"
		do
		local t1313 = { Y = 0, X = 0, Z = 0 }
		t1308.hitbox = t1313
		end
		t1308.fhb = true
		t1308.imdd = 0
		t1308.duih = false
		t1308.rsd = 0
		t1308.umoa = false
		t1308.ibfc = false
		t1308.bfht = 0.3
		t1308.pfh = false
		t1308.pfht = 0.15
		t1308.after = 0
		t1308.dp = false
		t1308.imb = false
		t1308.phd = false
		t1308.smn = false
		t1308.phds = 0
		t1308.iae = false
		t1308.ha = true
		t1308.smod = v194
		t1308.imxd = 118
		t1308.drl = true
		t1308.nvfb = false
		t1308.aatk = false
		t1308.tag = v195
		t1049["rbxassetid://129588531110694"] = t1308
		end
		do
		local t1314 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8161094751",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericGaleKata4"
		}
		do
		local t1315 = { Y = 0, X = 0, Z = 0 }
		t1314.hitbox = t1315
		end
		t1314.fhb = false
		t1314.imdd = 0
		t1314.duih = false
		t1314.rsd = 0
		t1314.umoa = true
		t1314.ibfc = false
		t1314.bfht = 0.3
		t1314.pfh = true
		t1314.pfht = 0.5000000596046448
		t1314.after = 0
		t1314.dp = false
		t1314.imb = false
		t1314.phd = false
		t1314.smn = false
		t1314.phds = 0.6
		t1314.iae = false
		t1314.ha = false
		t1314.smod = "WeaponTest"
		t1314.imxd = 72
		t1314.drl = true
		t1314.nvfb = true
		t1314.aatk = false
		t1314.tag = "M1"
		t1049["rbxassetid://8161094751"] = t1314
		end
		do
		local t1316 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://15160255894",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "PumpkinThrow"
		}
		do
		local t1317 = { Y = 0, X = 0, Z = 0 }
		t1316.hitbox = t1317
		end
		t1316.fhb = false
		t1316.imdd = 0
		t1316.duih = false
		t1316.rsd = 0
		t1316.umoa = true
		t1316.ibfc = false
		t1316.bfht = 0.3
		t1316.pfh = false
		t1316.pfht = 0.15
		t1316.after = 0
		t1316.dp = false
		t1316.imb = false
		t1316.phd = false
		t1316.smn = false
		t1316.phds = 0
		t1316.iae = false
		t1316.ha = false
		t1316.smod = "PumpkinThrow"
		t1316.imxd = 204
		t1316.drl = true
		t1316.nvfb = false
		t1316.aatk = false
		t1316.tag = "Mantra"
		t1049["rbxassetid://15160255894"] = t1316
		end
		do
		local t1318 = {
			rpd = 0,
			hso = 6,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8227878518",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "CroccoTailWhip"
		}
		do
		local t1319 = { Y = 0, X = 0, Z = 0 }
		t1318.hitbox = t1319
		end
		t1318.fhb = true
		t1318.imdd = 0
		t1318.duih = false
		t1318.rsd = 0
		t1318.umoa = true
		t1318.ibfc = false
		t1318.bfht = 0.3
		t1318.pfh = false
		t1318.pfht = 0.15
		t1318.after = 0
		t1318.dp = false
		t1318.imb = false
		t1318.phd = false
		t1318.smn = false
		t1318.phds = 0
		t1318.iae = false
		t1318.ha = true
		t1318.smod = "CroccoTailWhip"
		t1318.imxd = 107
		t1318.drl = true
		t1318.nvfb = false
		t1318.aatk = false
		t1318.tag = v195
		t1049["rbxassetid://8227878518"] = t1318
		end
		do
		local t1320 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2257 = table.create(2)
		do
		local t1321 = { _type = v193, name = "1" }
		local t1322 = { Y = 18, X = 18, Z = 27 }
		t1321.hitbox = t1322
		t1321.when = 2750
		t1321.ihbc = false
		local t1323 = { _type = v193, name = "2" }
		local t1324 = { Y = 18, X = 18, Z = 18 }
		t1323.hitbox = t1324
		t1323.when = 350
		t1323.ihbc = false
		v2257[1] = t1321
		end
		v2257[2] = t1323
		t1320.actions = v2257
		t1320.ndfb = false
		t1320.nbfb = true
		t1320._id = "rbxassetid://136701179709286"
		t1320.mat = 2000
		t1320.rpue = false
		t1320.srpn = false
		t1320.punishable = 0
		t1320.name = "RedDeathRunningCrit"
		do
		local t1325 = { Y = 16, X = 18, Z = 14 }
		t1320.hitbox = t1325
		end
		t1320.fhb = true
		t1320.imdd = 0
		t1320.duih = true
		t1320.rsd = 0
		t1320.umoa = false
		t1320.ibfc = false
		t1320.bfht = 0.3
		t1320.pfh = false
		t1320.pfht = 0.15
		t1320.after = 0
		t1320.dp = false
		t1320.imb = false
		t1320.phd = false
		t1320.smn = false
		t1320.phds = 0
		t1320.iae = false
		t1320.ha = true
		t1320.smod = v194
		t1320.imxd = 75
		t1320.drl = true
		t1320.nvfb = false
		t1320.aatk = false
		t1320.tag = "Critical"
		t1049["rbxassetid://136701179709286"] = t1320
		end
		do
		local t1326 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2258 = table.create(1)
		do
		local t1327 = { _type = v193, name = "1" }
		local t1328 = { Y = 14, X = 16, Z = 12 }
		t1327.hitbox = t1328
		t1327.when = 400
		t1327.ihbc = false
		v2258[1] = t1327
		end
		t1326.actions = v2258
		t1326.ndfb = false
		t1326.nbfb = false
		t1326._id = "rbxassetid://96251946143797"
		t1326.mat = 2000
		t1326.rpue = false
		t1326.srpn = false
		t1326.punishable = 0
		t1326.name = "1Inferno3"
		do
		local t1329 = { Y = 0, X = 0, Z = 0 }
		t1326.hitbox = t1329
		end
		t1326.fhb = false
		t1326.imdd = 0
		t1326.duih = false
		t1326.rsd = 0
		t1326.umoa = true
		t1326.ibfc = false
		t1326.bfht = 0.3
		t1326.pfh = true
		t1326.pfht = 0.5000000596046448
		t1326.after = 0
		t1326.dp = false
		t1326.imb = false
		t1326.phd = false
		t1326.smn = false
		t1326.phds = 0.6
		t1326.iae = false
		t1326.ha = false
		t1326.smod = "WeaponTest"
		t1326.imxd = 72
		t1326.drl = true
		t1326.nvfb = true
		t1326.aatk = false
		t1326.tag = "M1"
		t1049["rbxassetid://96251946143797"] = t1326
		end
		do
		local t1330 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2259 = table.create(1)
		do
		local t1331 = { _type = v193, name = "1" }
		local t1332 = { Y = 25, X = 25, Z = 25 }
		t1331.hitbox = t1332
		t1331.when = 350
		t1331.ihbc = false
		v2259[1] = t1331
		end
		t1330.actions = v2259
		t1330.ndfb = false
		t1330.nbfb = false
		t1330._id = "rbxassetid://126184250609926"
		t1330.mat = 500
		t1330.rpue = false
		t1330.srpn = false
		t1330.punishable = 0
		t1330.name = "IronQuills"
		do
		local t1333 = { Y = 20, X = 20, Z = 20 }
		t1330.hitbox = t1333
		end
		t1330.fhb = false
		t1330.imdd = 0
		t1330.duih = false
		t1330.rsd = 0
		t1330.umoa = true
		t1330.ibfc = false
		t1330.bfht = 0.3
		t1330.pfh = false
		t1330.pfht = 0.181
		t1330.after = 0
		t1330.dp = false
		t1330.imb = false
		t1330.phd = false
		t1330.smn = false
		t1330.phds = 0
		t1330.iae = true
		t1330.ha = false
		t1330.smod = "IronQuills"
		t1330.imxd = 70
		t1330.drl = true
		t1330.nvfb = false
		t1330.aatk = false
		t1330.tag = "Mantra"
		t1049["rbxassetid://126184250609926"] = t1330
		end
		do
		local t1334 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2260 = table.create(1)
		do
		local t1335 = { _type = v193, name = "Release" }
		local t1336 = { Y = 10, X = 12, Z = 14 }
		t1335.hitbox = t1336
		t1335.when = 700
		t1335.ihbc = false
		v2260[1] = t1335
		end
		t1334.actions = v2260
		t1334.ndfb = false
		t1334.nbfb = false
		t1334._id = "rbxassetid://13529982886"
		t1334.mat = 2000
		t1334.rpue = false
		t1334.srpn = false
		t1334.punishable = 0
		t1334.name = "MetalHug"
		do
		local t1337 = { Y = 10, X = 10, Z = 10 }
		t1334.hitbox = t1337
		end
		t1334.fhb = true
		t1334.imdd = 0
		t1334.duih = false
		t1334.rsd = 0
		t1334.umoa = false
		t1334.ibfc = false
		t1334.bfht = 0.3
		t1334.pfh = true
		t1334.pfht = 0.15
		t1334.after = 0
		t1334.dp = false
		t1334.imb = false
		t1334.phd = false
		t1334.smn = false
		t1334.phds = 0
		t1334.iae = true
		t1334.ha = true
		t1334.smod = v194
		t1334.imxd = 64
		t1334.drl = true
		t1334.nvfb = false
		t1334.aatk = false
		t1334.tag = "Mantra"
		t1049["rbxassetid://13529982886"] = t1334
		end
		do
		local t1338 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2261 = table.create(2)
		do
		local t1339 = { _type = v193, name = "1" }
		local t1340 = { Y = 20, X = 40, Z = 40 }
		t1339.hitbox = t1340
		t1339.when = 230
		t1339.ihbc = false
		local t1341 = { _type = v193, name = "2" }
		local t1342 = { Y = 20, X = 40, Z = 40 }
		t1341.hitbox = t1342
		t1341.when = 2000
		t1341.ihbc = false
		v2261[1] = t1339
		end
		v2261[2] = t1341
		t1338.actions = v2261
		t1338.ndfb = true
		t1338.nbfb = false
		t1338._id = "rbxassetid://5769343416"
		t1338.mat = 2000
		t1338.rpue = false
		t1338.srpn = false
		t1338.punishable = 0
		t1338.name = "BurningServants"
		do
		local t1343 = { Y = 0, X = 0, Z = 0 }
		t1338.hitbox = t1343
		end
		t1338.fhb = false
		t1338.imdd = 0
		t1338.duih = false
		t1338.rsd = 0
		t1338.umoa = true
		t1338.ibfc = true
		t1338.bfht = 0.3
		t1338.pfh = false
		t1338.pfht = 0.15
		t1338.after = 0
		t1338.dp = false
		t1338.imb = false
		t1338.phd = true
		t1338.smn = false
		t1338.phds = 2
		t1338.iae = true
		t1338.ha = false
		t1338.smod = "BurningServants"
		t1338.imxd = 96
		t1338.drl = true
		t1338.nvfb = false
		t1338.aatk = false
		t1338.tag = "Mantra"
		t1049["rbxassetid://5769343416"] = t1338
		end
		do
		local t1344 = {
			rpd = 0,
			hso = 5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://7576748728",
			mat = 1200,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericSwordAerial"
		}
		do
		local t1345 = { Y = 0, X = 0, Z = 0 }
		t1344.hitbox = t1345
		end
		t1344.fhb = true
		t1344.imdd = 0
		t1344.duih = false
		t1344.rsd = 0
		t1344.umoa = true
		t1344.ibfc = false
		t1344.bfht = 0.3
		t1344.pfh = true
		t1344.pfht = 0.15
		t1344.after = 0
		t1344.dp = false
		t1344.imb = false
		t1344.phd = true
		t1344.smn = false
		t1344.phds = 0
		t1344.iae = false
		t1344.ha = false
		t1344.smod = "WeaponAerialAttackTest"
		t1344.imxd = 72
		t1344.drl = true
		t1344.nvfb = true
		t1344.aatk = false
		t1344.tag = "M1"
		t1049["rbxassetid://7576748728"] = t1344
		end
		do
		local t1346 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2262 = table.create(1)
		do
		local t1347 = { _type = v193, name = "1" }
		local t1348 = { Y = 20, X = 20, Z = 20 }
		t1347.hitbox = t1348
		t1347.when = 500
		t1347.ihbc = false
		v2262[1] = t1347
		end
		t1346.actions = v2262
		t1346.ndfb = false
		t1346.nbfb = true
		t1346._id = "rbxassetid://8046864635"
		t1346.mat = 2000
		t1346.rpue = false
		t1346.srpn = false
		t1346.punishable = 0
		t1346.name = "FireBlade"
		do
		local t1349 = { Y = 0, X = 0, Z = 0 }
		t1346.hitbox = t1349
		end
		t1346.fhb = true
		t1346.imdd = 0
		t1346.duih = false
		t1346.rsd = 0
		t1346.umoa = false
		t1346.ibfc = false
		t1346.bfht = 0
		t1346.pfh = false
		t1346.pfht = 0.31
		t1346.after = 0
		t1346.dp = false
		t1346.imb = false
		t1346.phd = false
		t1346.smn = false
		t1346.phds = 0
		t1346.iae = false
		t1346.ha = false
		t1346.smod = v194
		t1346.imxd = 64
		t1346.drl = true
		t1346.nvfb = false
		t1346.aatk = false
		t1346.tag = "Mantra"
		t1049["rbxassetid://8046864635"] = t1346
		end
		do
		local t1350 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6432260013",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "PrimadonTripleStomp"
		}
		do
		local t1351 = { Y = 0, X = 0, Z = 0 }
		t1350.hitbox = t1351
		end
		t1350.fhb = false
		t1350.imdd = 0
		t1350.duih = false
		t1350.rsd = 0
		t1350.umoa = true
		t1350.ibfc = false
		t1350.bfht = 0.3
		t1350.pfh = false
		t1350.pfht = 0.15
		t1350.after = 0
		t1350.dp = false
		t1350.imb = false
		t1350.phd = false
		t1350.smn = false
		t1350.phds = 0
		t1350.iae = false
		t1350.ha = false
		t1350.smod = "PrimadonTripleStomp"
		t1350.imxd = 107
		t1350.drl = true
		t1350.nvfb = false
		t1350.aatk = false
		t1350.tag = v195
		t1049["rbxassetid://6432260013"] = t1350
		end
		do
		local t1352 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2263 = table.create(1)
		do
		local t1353 = { _type = "Forced Full Dodge", name = "1" }
		local t1354 = { Y = 50, X = 41, Z = 40 }
		t1353.hitbox = t1354
		t1353.when = 1200
		t1353.ihbc = false
		v2263[1] = t1353
		end
		t1352.actions = v2263
		t1352.ndfb = false
		t1352.nbfb = false
		t1352._id = "rbxassetid://9461033190"
		t1352.mat = 2000
		t1352.rpue = false
		t1352.srpn = false
		t1352.punishable = 0
		t1352.name = "AscensionWindup"
		do
		local t1355 = { Y = 40, X = 25, Z = 51 }
		t1352.hitbox = t1355
		end
		t1352.fhb = false
		t1352.imdd = 0
		t1352.duih = true
		t1352.rsd = 0
		t1352.umoa = true
		t1352.ibfc = false
		t1352.bfht = 0.3
		t1352.pfh = false
		t1352.pfht = 0.15
		t1352.after = 0
		t1352.dp = false
		t1352.imb = false
		t1352.phd = false
		t1352.smn = false
		t1352.phds = 0
		t1352.iae = true
		t1352.ha = false
		t1352.smod = "Ascension"
		t1352.imxd = 193
		t1352.drl = true
		t1352.nvfb = false
		t1352.aatk = false
		t1352.tag = "Mantra"
		t1049["rbxassetid://9461033190"] = t1352
		end
		do
		local t1356 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://7351158603",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "SpearCritical"
		}
		do
		local t1357 = { Y = 0, X = 0, Z = 0 }
		t1356.hitbox = t1357
		end
		t1356.fhb = true
		t1356.imdd = 0
		t1356.duih = false
		t1356.rsd = 0
		t1356.umoa = true
		t1356.ibfc = false
		t1356.bfht = 0.3
		t1356.pfh = true
		t1356.pfht = 0.3
		t1356.after = 0
		t1356.dp = false
		t1356.imb = false
		t1356.phd = true
		t1356.smn = false
		t1356.phds = 1
		t1356.iae = false
		t1356.ha = true
		t1356.smod = "SpearCritical"
		t1356.imxd = 53
		t1356.drl = true
		t1356.nvfb = false
		t1356.aatk = false
		t1356.tag = "Critical"
		t1049["rbxassetid://7351158603"] = t1356
		end
		do
		local t1358 = {
			rpd = 0,
			hso = 6,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://11887901212",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericSpearUppercut"
		}
		do
		local t1359 = { Y = 0, X = 0, Z = 0 }
		t1358.hitbox = t1359
		end
		t1358.fhb = true
		t1358.imdd = 0
		t1358.duih = false
		t1358.rsd = 0
		t1358.umoa = true
		t1358.ibfc = false
		t1358.bfht = 0.3
		t1358.pfh = true
		t1358.pfht = 0.25
		t1358.after = 0
		t1358.dp = false
		t1358.imb = false
		t1358.phd = true
		t1358.smn = false
		t1358.phds = 1
		t1358.iae = false
		t1358.ha = false
		t1358.smod = "WeaponUppercutTest"
		t1358.imxd = 72
		t1358.drl = true
		t1358.nvfb = true
		t1358.aatk = false
		t1358.tag = "M1"
		t1049["rbxassetid://11887901212"] = t1358
		end
		do
		local t1360 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2264 = table.create(1)
		do
		local t1361 = { _type = v193, name = "1" }
		local t1362 = { Y = 0, X = 0, Z = 0 }
		t1361.hitbox = t1362
		t1361.when = 0
		t1361.ihbc = false
		v2264[1] = t1361
		end
		t1360.actions = v2264
		t1360.ndfb = false
		t1360.nbfb = false
		t1360._id = "rbxassetid://10168663111"
		t1360.mat = 2000
		t1360.rpue = false
		t1360.srpn = false
		t1360.punishable = 0
		t1360.name = "TacetDropKick"
		do
		local t1363 = { Y = 38, X = 24, Z = 24 }
		t1360.hitbox = t1363
		end
		t1360.fhb = false
		t1360.imdd = 0
		t1360.duih = true
		t1360.rsd = 0
		t1360.umoa = false
		t1360.ibfc = false
		t1360.bfht = 0.3
		t1360.pfh = false
		t1360.pfht = 0.15
		t1360.after = 0
		t1360.dp = false
		t1360.imb = false
		t1360.phd = false
		t1360.smn = false
		t1360.phds = 0
		t1360.iae = false
		t1360.ha = false
		t1360.smod = v194
		t1360.imxd = 161
		t1360.drl = true
		t1360.nvfb = false
		t1360.aatk = false
		t1360.tag = "Mantra"
		t1049["rbxassetid://10168663111"] = t1360
		end
		do
		local t1364 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2265 = table.create(1)
		do
		local t1365 = { _type = "Dodge", name = "1" }
		local t1366 = { Y = 50, X = 50, Z = 50 }
		t1365.hitbox = t1366
		t1365.when = 500
		t1365.ihbc = false
		v2265[1] = t1365
		end
		t1364.actions = v2265
		t1364.ndfb = false
		t1364.nbfb = false
		t1364._id = "rbxassetid://87085678581483"
		t1364.mat = 2000
		t1364.rpue = false
		t1364.srpn = false
		t1364.punishable = 0
		t1364.name = "MirrorIllusion"
		do
		local t1367 = { Y = 0, X = 0, Z = 0 }
		t1364.hitbox = t1367
		end
		t1364.fhb = false
		t1364.imdd = 0
		t1364.duih = false
		t1364.rsd = 0
		t1364.umoa = false
		t1364.ibfc = false
		t1364.bfht = 0.3
		t1364.pfh = false
		t1364.pfht = 0.15
		t1364.after = 0
		t1364.dp = false
		t1364.imb = false
		t1364.phd = false
		t1364.smn = false
		t1364.phds = 0
		t1364.iae = false
		t1364.ha = true
		t1364.smod = v194
		t1364.imxd = 145
		t1364.drl = true
		t1364.nvfb = false
		t1364.aatk = false
		t1364.tag = "Mantra"
		t1049["rbxassetid://87085678581483"] = t1364
		end
		do
		local t1368 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2266 = table.create(1)
		do
		local t1369 = { _type = "Dodge", name = "1" }
		local t1370 = { Y = 65, X = 67, Z = 68 }
		t1369.hitbox = t1370
		t1369.when = 200
		t1369.ihbc = false
		v2266[1] = t1369
		end
		t1368.actions = v2266
		t1368.ndfb = false
		t1368.nbfb = false
		t1368._id = "rbxassetid://80865399851806"
		t1368.mat = 2000
		t1368.rpue = false
		t1368.srpn = false
		t1368.punishable = 0
		t1368.name = "TitusKick"
		do
		local t1371 = { Y = 58, X = 58, Z = 59 }
		t1368.hitbox = t1371
		end
		t1368.fhb = false
		t1368.imdd = 0
		t1368.duih = false
		t1368.rsd = 0
		t1368.umoa = true
		t1368.ibfc = false
		t1368.bfht = 0.3
		t1368.pfh = false
		t1368.pfht = 0.15
		t1368.after = 0
		t1368.dp = false
		t1368.imb = false
		t1368.phd = false
		t1368.smn = false
		t1368.phds = 0
		t1368.iae = false
		t1368.ha = true
		t1368.smod = "TitusKick"
		t1368.imxd = 301
		t1368.drl = true
		t1368.nvfb = false
		t1368.aatk = false
		t1368.tag = v195
		t1049["rbxassetid://80865399851806"] = t1368
		end
		do
		local t1372 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2267 = table.create(1)
		do
		local t1373 = { _type = v193, name = "1" }
		local t1374 = { Y = 90, X = 90, Z = 90 }
		t1373.hitbox = t1374
		t1373.when = 400
		t1373.ihbc = false
		v2267[1] = t1373
		end
		t1372.actions = v2267
		t1372.ndfb = false
		t1372.nbfb = false
		t1372._id = "rbxassetid://77591888013193"
		t1372.mat = 2000
		t1372.rpue = false
		t1372.srpn = false
		t1372.punishable = 0
		t1372.name = "BloodStakes"
		do
		local t1375 = { Y = 0, X = 0, Z = 0 }
		t1372.hitbox = t1375
		end
		t1372.fhb = false
		t1372.imdd = 0
		t1372.duih = false
		t1372.rsd = 0
		t1372.umoa = false
		t1372.ibfc = false
		t1372.bfht = 0.3
		t1372.pfh = false
		t1372.pfht = 0.15
		t1372.after = 0
		t1372.dp = false
		t1372.imb = false
		t1372.phd = false
		t1372.smn = false
		t1372.phds = 0
		t1372.iae = false
		t1372.ha = false
		t1372.smod = v194
		t1372.imxd = 64
		t1372.drl = true
		t1372.nvfb = false
		t1372.aatk = false
		t1372.tag = "Mantra"
		t1049["rbxassetid://77591888013193"] = t1372
		end
		do
		local t1376 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2268 = table.create(1)
		do
		local t1377 = { _type = v193, name = "1" }
		local t1378 = { Y = 21, X = 40, Z = 40 }
		t1377.hitbox = t1378
		t1377.when = 500
		t1377.ihbc = false
		v2268[1] = t1377
		end
		t1376.actions = v2268
		t1376.ndfb = false
		t1376.nbfb = false
		t1376._id = "rbxassetid://15375131191"
		t1376.mat = 2000
		t1376.rpue = false
		t1376.srpn = false
		t1376.punishable = 0
		t1376.name = "FlameScourge"
		do
		local t1379 = { Y = 0, X = 0, Z = 0 }
		t1376.hitbox = t1379
		end
		t1376.fhb = true
		t1376.imdd = 0
		t1376.duih = false
		t1376.rsd = 0
		t1376.umoa = false
		t1376.ibfc = false
		t1376.bfht = 0.3
		t1376.pfh = false
		t1376.pfht = 0.15
		t1376.after = 0
		t1376.dp = false
		t1376.imb = false
		t1376.phd = false
		t1376.smn = false
		t1376.phds = 0
		t1376.iae = false
		t1376.ha = false
		t1376.smod = v194
		t1376.imxd = 86
		t1376.drl = true
		t1376.nvfb = false
		t1376.aatk = false
		t1376.tag = "Mantra"
		t1049["rbxassetid://15375131191"] = t1376
		end
		do
		local t1380 = {
			rpd = 0,
			hso = 5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://18109620534",
			mat = 2500,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "InfernoRunningCritt"
		}
		do
		local t1381 = { Y = 0, X = 0, Z = 0 }
		t1380.hitbox = t1381
		end
		t1380.fhb = true
		t1380.imdd = 0
		t1380.duih = false
		t1380.rsd = 0
		t1380.umoa = true
		t1380.ibfc = false
		t1380.bfht = 0.3
		t1380.pfh = false
		t1380.pfht = 0.15
		t1380.after = 0
		t1380.dp = false
		t1380.imb = false
		t1380.phd = true
		t1380.smn = false
		t1380.phds = 1
		t1380.iae = true
		t1380.ha = true
		t1380.smod = "InfernoRunningCrit"
		t1380.imxd = 150
		t1380.drl = true
		t1380.nvfb = false
		t1380.aatk = false
		t1380.tag = "Critical"
		t1049["rbxassetid://18109620534"] = t1380
		end
		do
		local t1382 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2269 = table.create(4)
		do
		local t1383 = { _type = "Dodge", name = "1" }
		local t1384 = { Y = 23, X = 33, Z = 27 }
		t1383.hitbox = t1384
		t1383.when = 870
		t1383.ihbc = false
		local t1385 = { _type = "Dodge", name = "4" }
		local t1386 = { Y = 21, X = 32, Z = 24 }
		t1385.hitbox = t1386
		t1385.when = 3210
		t1385.ihbc = false
		local t1387 = { _type = "Jump", name = "3" }
		local t1388 = { Y = 24, X = 32, Z = 25 }
		t1387.hitbox = t1388
		t1387.when = 2100
		t1387.ihbc = false
		local t1389 = { _type = v193, name = "2" }
		local t1390 = { Y = 21, X = 32, Z = 25 }
		t1389.hitbox = t1390
		t1389.when = 1520
		t1389.ihbc = false
		v2269[1] = t1383
		end
		v2269[2] = t1385
		v2269[3] = t1387
		v2269[4] = t1389
		t1382.actions = v2269
		t1382.ndfb = false
		t1382.nbfb = false
		t1382._id = "rbxassetid://133763199472108"
		t1382.mat = 2000
		t1382.rpue = false
		t1382.srpn = false
		t1382.punishable = 0
		t1382.name = "IceChampionSpike"
		do
		local t1391 = { Y = 0, X = 0, Z = 0 }
		t1382.hitbox = t1391
		end
		t1382.fhb = true
		t1382.imdd = 0
		t1382.duih = false
		t1382.rsd = 0
		t1382.umoa = false
		t1382.ibfc = false
		t1382.bfht = 0.3
		t1382.pfh = false
		t1382.pfht = 0.15
		t1382.after = 0
		t1382.dp = false
		t1382.imb = false
		t1382.phd = false
		t1382.smn = false
		t1382.phds = 0
		t1382.iae = false
		t1382.ha = true
		t1382.smod = v194
		t1382.imxd = 1002
		t1382.drl = true
		t1382.nvfb = false
		t1382.aatk = false
		t1382.tag = v195
		t1049["rbxassetid://133763199472108"] = t1382
		end
		do
		local t1392 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2270 = table.create(1)
		do
		local t1393 = { _type = v193, name = "1" }
		local t1394 = { Y = 11, X = 16, Z = 14 }
		t1393.hitbox = t1394
		t1393.when = 350
		t1393.ihbc = false
		v2270[1] = t1393
		end
		t1392.actions = v2270
		t1392.ndfb = false
		t1392.nbfb = false
		t1392._id = "rbxassetid://16654105888"
		t1392.mat = 2000
		t1392.rpue = false
		t1392.srpn = false
		t1392.punishable = 0
		t1392.name = "ImperialM1_2"
		do
		local t1395 = { Y = 0, X = 0, Z = 0 }
		t1392.hitbox = t1395
		end
		t1392.fhb = false
		t1392.imdd = 0
		t1392.duih = false
		t1392.rsd = 0
		t1392.umoa = true
		t1392.ibfc = false
		t1392.bfht = 0.3
		t1392.pfh = true
		t1392.pfht = 0.5000000596046448
		t1392.after = 0
		t1392.dp = false
		t1392.imb = false
		t1392.phd = false
		t1392.smn = false
		t1392.phds = 0.6
		t1392.iae = false
		t1392.ha = false
		t1392.smod = "WeaponTest"
		t1392.imxd = 72
		t1392.drl = true
		t1392.nvfb = true
		t1392.aatk = false
		t1392.tag = "M1"
		t1049["rbxassetid://16654105888"] = t1392
		end
		do
		local t1396 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2271 = table.create(1)
		do
		local t1397 = { _type = "Dodge", name = "1" }
		local t1398 = { Y = 25, X = 16, Z = 16 }
		t1397.hitbox = t1398
		t1397.when = 400
		t1397.ihbc = false
		v2271[1] = t1397
		end
		t1396.actions = v2271
		t1396.ndfb = false
		t1396.nbfb = false
		t1396._id = "rbxassetid://10451145418"
		t1396.mat = 2000
		t1396.rpue = false
		t1396.srpn = false
		t1396.punishable = 0
		t1396.name = "BruteSwipe2"
		do
		local t1399 = { Y = 0, X = 0, Z = 0 }
		t1396.hitbox = t1399
		end
		t1396.fhb = true
		t1396.imdd = 0
		t1396.duih = false
		t1396.rsd = 0
		t1396.umoa = false
		t1396.ibfc = false
		t1396.bfht = 0.3
		t1396.pfh = false
		t1396.pfht = 0.15
		t1396.after = 0
		t1396.dp = false
		t1396.imb = false
		t1396.phd = false
		t1396.smn = false
		t1396.phds = 0
		t1396.iae = false
		t1396.ha = true
		t1396.smod = v194
		t1396.imxd = 75
		t1396.drl = true
		t1396.nvfb = false
		t1396.aatk = false
		t1396.tag = v195
		t1049["rbxassetid://10451145418"] = t1396
		end
		do
		local t1400 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://92625055798566",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericBowAerial"
		}
		do
		local t1401 = { Y = 0, X = 0, Z = 0 }
		t1400.hitbox = t1401
		end
		t1400.fhb = true
		t1400.imdd = 0
		t1400.duih = false
		t1400.rsd = 0
		t1400.umoa = true
		t1400.ibfc = false
		t1400.bfht = 0.3
		t1400.pfh = true
		t1400.pfht = 0.15
		t1400.after = 0
		t1400.dp = false
		t1400.imb = false
		t1400.phd = true
		t1400.smn = false
		t1400.phds = 0
		t1400.iae = false
		t1400.ha = false
		t1400.smod = "WeaponAerialAttackTest"
		t1400.imxd = 72
		t1400.drl = true
		t1400.nvfb = true
		t1400.aatk = false
		t1400.tag = "M1"
		t1049["rbxassetid://92625055798566"] = t1400
		end
		do
		local t1402 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://13527506971",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ChainPullWindup"
		}
		do
		local t1403 = { Y = 0, X = 0, Z = 0 }
		t1402.hitbox = t1403
		end
		t1402.fhb = true
		t1402.imdd = 0
		t1402.duih = false
		t1402.rsd = 0
		t1402.umoa = true
		t1402.ibfc = false
		t1402.bfht = 0.3
		t1402.pfh = false
		t1402.pfht = 0.15
		t1402.after = 0
		t1402.dp = false
		t1402.imb = false
		t1402.phd = false
		t1402.smn = false
		t1402.phds = 0
		t1402.iae = true
		t1402.ha = false
		t1402.smod = "ChainPull"
		t1402.imxd = 193
		t1402.drl = true
		t1402.nvfb = false
		t1402.aatk = false
		t1402.tag = "Mantra"
		t1049["rbxassetid://13527506971"] = t1402
		end
		do
		local t1404 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2272 = table.create(1)
		do
		local t1405 = { _type = "Dodge", name = "1" }
		local t1406 = { Y = 21, X = 25, Z = 25 }
		t1405.hitbox = t1406
		t1405.when = 600
		t1405.ihbc = false
		v2272[1] = t1405
		end
		t1404.actions = v2272
		t1404.ndfb = false
		t1404.nbfb = false
		t1404._id = "rbxassetid://128613582420698"
		t1404.mat = 2000
		t1404.rpue = false
		t1404.srpn = false
		t1404.punishable = 0
		t1404.name = "TitusGrabDodge"
		do
		local t1407 = { Y = 0, X = 0, Z = 0 }
		t1404.hitbox = t1407
		end
		t1404.fhb = true
		t1404.imdd = 0
		t1404.duih = false
		t1404.rsd = 0
		t1404.umoa = true
		t1404.ibfc = false
		t1404.bfht = 0.3
		t1404.pfh = false
		t1404.pfht = 0.15
		t1404.after = 0
		t1404.dp = false
		t1404.imb = false
		t1404.phd = false
		t1404.smn = false
		t1404.phds = 0
		t1404.iae = false
		t1404.ha = true
		t1404.smod = "Throw"
		t1404.imxd = 75
		t1404.drl = true
		t1404.nvfb = false
		t1404.aatk = false
		t1404.tag = v195
		t1049["rbxassetid://128613582420698"] = t1404
		end
		do
		local t1408 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2273 = table.create(1)
		do
		local t1409 = { _type = v193, name = "1" }
		local t1410 = { Y = 25, X = 27, Z = 27 }
		t1409.hitbox = t1410
		t1409.when = 800
		t1409.ihbc = false
		v2273[1] = t1409
		end
		t1408.actions = v2273
		t1408.ndfb = false
		t1408.nbfb = true
		t1408._id = "rbxassetid://84010010955504"
		t1408.mat = 2000
		t1408.rpue = false
		t1408.srpn = false
		t1408.punishable = 0
		t1408.name = "BloodfoulerCrit"
		do
		local t1411 = { Y = 0, X = 0, Z = 0 }
		t1408.hitbox = t1411
		end
		t1408.fhb = true
		t1408.imdd = 0
		t1408.duih = false
		t1408.rsd = 0
		t1408.umoa = false
		t1408.ibfc = false
		t1408.bfht = 0.3
		t1408.pfh = false
		t1408.pfht = 0.15
		t1408.after = 0
		t1408.dp = false
		t1408.imb = false
		t1408.phd = false
		t1408.smn = false
		t1408.phds = 0
		t1408.iae = false
		t1408.ha = true
		t1408.smod = v194
		t1408.imxd = 37
		t1408.drl = true
		t1408.nvfb = false
		t1408.aatk = false
		t1408.tag = "Critical"
		t1049["rbxassetid://84010010955504"] = t1408
		end
		do
		local t1412 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2274 = table.create(1)
		do
		local t1413 = { _type = v193, name = "1" }
		local t1414 = { Y = 14, X = 16, Z = 12 }
		t1413.hitbox = t1414
		t1413.when = 400
		t1413.ihbc = false
		v2274[1] = t1413
		end
		t1412.actions = v2274
		t1412.ndfb = false
		t1412.nbfb = false
		t1412._id = "rbxassetid://135226142279222"
		t1412.mat = 2000
		t1412.rpue = false
		t1412.srpn = false
		t1412.punishable = 0
		t1412.name = "1Inferno2"
		do
		local t1415 = { Y = 0, X = 0, Z = 0 }
		t1412.hitbox = t1415
		end
		t1412.fhb = false
		t1412.imdd = 0
		t1412.duih = false
		t1412.rsd = 0
		t1412.umoa = true
		t1412.ibfc = false
		t1412.bfht = 0.3
		t1412.pfh = true
		t1412.pfht = 0.5000000596046448
		t1412.after = 0
		t1412.dp = false
		t1412.imb = false
		t1412.phd = false
		t1412.smn = false
		t1412.phds = 0.6
		t1412.iae = false
		t1412.ha = false
		t1412.smod = "WeaponTest"
		t1412.imxd = 72
		t1412.drl = true
		t1412.nvfb = true
		t1412.aatk = false
		t1412.tag = "M1"
		t1049["rbxassetid://135226142279222"] = t1412
		end
		do
		local t1416 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2275 = table.create(1)
		do
		local t1417 = { _type = v193, name = "Release" }
		local t1418 = { Y = 75, X = 29, Z = 29 }
		t1417.hitbox = t1418
		t1417.when = 500
		t1417.ihbc = false
		v2275[1] = t1417
		end
		t1416.actions = v2275
		t1416.ndfb = false
		t1416.nbfb = false
		t1416._id = "rbxassetid://9544183744"
		t1416.mat = 2000
		t1416.rpue = false
		t1416.srpn = false
		t1416.punishable = 0
		t1416.name = "BounderSwing2"
		do
		local t1419 = { Y = 0, X = 0, Z = 0 }
		t1416.hitbox = t1419
		end
		t1416.fhb = true
		t1416.imdd = 0
		t1416.duih = false
		t1416.rsd = 0
		t1416.umoa = false
		t1416.ibfc = false
		t1416.bfht = 0.3
		t1416.pfh = false
		t1416.pfht = 0.15
		t1416.after = 0
		t1416.dp = false
		t1416.imb = false
		t1416.phd = false
		t1416.smn = false
		t1416.phds = 0
		t1416.iae = false
		t1416.ha = false
		t1416.smod = v194
		t1416.imxd = 118
		t1416.drl = true
		t1416.nvfb = false
		t1416.aatk = false
		t1416.tag = v195
		t1049["rbxassetid://9544183744"] = t1416
		end
		do
		local t1420 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2276 = table.create(1)
		do
		local t1421 = { _type = v193, name = "Release" }
		local t1422 = { Y = 31, X = 12, Z = 12 }
		t1421.hitbox = t1422
		t1421.when = 1650
		t1421.ihbc = false
		v2276[1] = t1421
		end
		t1420.actions = v2276
		t1420.ndfb = false
		t1420.nbfb = false
		t1420._id = "rbxassetid://8205670183"
		t1420.mat = 2000
		t1420.rpue = false
		t1420.srpn = false
		t1420.punishable = 0
		t1420.name = "BrainsuckerDive"
		do
		local t1423 = { Y = 49, X = 10, Z = 33 }
		t1420.hitbox = t1423
		end
		t1420.fhb = false
		t1420.imdd = 0
		t1420.duih = true
		t1420.rsd = 0
		t1420.umoa = false
		t1420.ibfc = false
		t1420.bfht = 0.3
		t1420.pfh = false
		t1420.pfht = 0.15
		t1420.after = 0
		t1420.dp = false
		t1420.imb = false
		t1420.phd = false
		t1420.smn = false
		t1420.phds = 0
		t1420.iae = false
		t1420.ha = false
		t1420.smod = v194
		t1420.imxd = 53
		t1420.drl = true
		t1420.nvfb = false
		t1420.aatk = false
		t1420.tag = v195
		t1049["rbxassetid://8205670183"] = t1420
		end
		do
		local t1424 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2277 = table.create(1)
		do
		local t1425 = { _type = "Jump", name = "1" }
		local t1426 = { Y = 15, X = 25, Z = 50 }
		t1425.hitbox = t1426
		t1425.when = 500
		t1425.ihbc = false
		v2277[1] = t1425
		end
		t1424.actions = v2277
		t1424.ndfb = false
		t1424.nbfb = true
		t1424._id = "rbxassetid://102109041124059"
		t1424.mat = 2000
		t1424.rpue = false
		t1424.srpn = false
		t1424.punishable = 0
		t1424.name = "Bonestomp"
		do
		local t1427 = { Y = 0, X = 0, Z = 0 }
		t1424.hitbox = t1427
		end
		t1424.fhb = true
		t1424.imdd = 0
		t1424.duih = false
		t1424.rsd = 0
		t1424.umoa = false
		t1424.ibfc = false
		t1424.bfht = 0.3
		t1424.pfh = false
		t1424.pfht = 0.15
		t1424.after = 0
		t1424.dp = false
		t1424.imb = false
		t1424.phd = false
		t1424.smn = false
		t1424.phds = 0
		t1424.iae = false
		t1424.ha = false
		t1424.smod = v194
		t1424.imxd = 75
		t1424.drl = true
		t1424.nvfb = true
		t1424.aatk = false
		t1424.tag = v195
		t1049["rbxassetid://102109041124059"] = t1424
		end
		do
		local t1428 = { rpd = 0, hso = 25, ieae = false, iapf = false }
		local v2278 = table.create(1)
		do
		local t1429 = { _type = "Dodge", name = "1" }
		local t1430 = { Y = 203, X = 103, Z = 104 }
		t1429.hitbox = t1430
		t1429.when = 800
		t1429.ihbc = false
		v2278[1] = t1429
		end
		t1428.actions = v2278
		t1428.ndfb = false
		t1428.nbfb = false
		t1428._id = "rbxassetid://131597866888761"
		t1428.mat = 2000
		t1428.rpue = false
		t1428.srpn = false
		t1428.punishable = 0
		t1428.name = "ENMITYEXECUTE"
		do
		local t1431 = { Y = 0, X = 0, Z = 0 }
		t1428.hitbox = t1431
		end
		t1428.fhb = true
		t1428.imdd = 0
		t1428.duih = false
		t1428.rsd = 0
		t1428.umoa = false
		t1428.ibfc = false
		t1428.bfht = 0.3
		t1428.pfh = false
		t1428.pfht = 0.15
		t1428.after = 0
		t1428.dp = false
		t1428.imb = false
		t1428.phd = false
		t1428.smn = false
		t1428.phds = 0
		t1428.iae = false
		t1428.ha = true
		t1428.smod = v194
		t1428.imxd = 344
		t1428.drl = true
		t1428.nvfb = false
		t1428.aatk = false
		t1428.tag = v195
		t1049["rbxassetid://131597866888761"] = t1428
		end
		do
		local t1432 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2279 = table.create(1)
		do
		local t1433 = { _type = v193, name = "Release" }
		local t1434 = { Y = 71, X = 69, Z = 72 }
		t1433.hitbox = t1434
		t1433.when = 1100
		t1433.ihbc = false
		v2279[1] = t1433
		end
		t1432.actions = v2279
		t1432.ndfb = false
		t1432.nbfb = false
		t1432._id = "rbxassetid://8285321158"
		t1432.mat = 2000
		t1432.rpue = false
		t1432.srpn = false
		t1432.punishable = 0
		t1432.name = "DukeGrasp"
		do
		local t1435 = { Y = 0, X = 0, Z = 0 }
		t1432.hitbox = t1435
		end
		t1432.fhb = false
		t1432.imdd = 0
		t1432.duih = false
		t1432.rsd = 0
		t1432.umoa = true
		t1432.ibfc = false
		t1432.bfht = 0.3
		t1432.pfh = false
		t1432.pfht = 0.15
		t1432.after = 0
		t1432.dp = false
		t1432.imb = false
		t1432.phd = false
		t1432.smn = false
		t1432.phds = 0
		t1432.iae = false
		t1432.ha = false
		t1432.smod = "DukeGrasp"
		t1432.imxd = 150
		t1432.drl = true
		t1432.nvfb = false
		t1432.aatk = false
		t1432.tag = v195
		t1049["rbxassetid://8285321158"] = t1432
		end
		do
		local t1436 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2280 = table.create(1)
		do
		local t1437 = { _type = v193, name = "1" }
		local t1438 = { Y = 300, X = 300, Z = 300 }
		t1437.hitbox = t1438
		t1437.when = 450
		t1437.ihbc = false
		v2280[1] = t1437
		end
		t1436.actions = v2280
		t1436.ndfb = false
		t1436.nbfb = false
		t1436._id = "rbxassetid://111647546998749"
		t1436.mat = 2000
		t1436.rpue = false
		t1436.srpn = false
		t1436.punishable = 0
		t1436.name = "RegentGrab"
		do
		local t1439 = { Y = 0, X = 0, Z = 0 }
		t1436.hitbox = t1439
		end
		t1436.fhb = false
		t1436.imdd = 0
		t1436.duih = false
		t1436.rsd = 0
		t1436.umoa = true
		t1436.ibfc = false
		t1436.bfht = 0.3
		t1436.pfh = false
		t1436.pfht = 0.15
		t1436.after = 0
		t1436.dp = false
		t1436.imb = false
		t1436.phd = false
		t1436.smn = false
		t1436.phds = 0
		t1436.iae = false
		t1436.ha = true
		t1436.smod = "RegentGrab"
		t1436.imxd = 1002
		t1436.drl = true
		t1436.nvfb = false
		t1436.aatk = false
		t1436.tag = v195
		t1049["rbxassetid://111647546998749"] = t1436
		end
		do
		local t1440 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2281 = table.create(1)
		do
		local t1441 = { _type = v193, name = "1" }
		local t1442 = { Y = 16, X = 16, Z = 20 }
		t1441.hitbox = t1442
		t1441.when = 370
		t1441.ihbc = false
		v2281[1] = t1441
		end
		t1440.actions = v2281
		t1440.ndfb = false
		t1440.nbfb = false
		t1440._id = "rbxassetid://14428696078"
		t1440.mat = 2000
		t1440.rpue = false
		t1440.srpn = false
		t1440.punishable = 0
		t1440.name = "SoulflareSiphon"
		do
		local t1443 = { Y = 10, X = 10, Z = 12 }
		t1440.hitbox = t1443
		end
		t1440.fhb = true
		t1440.imdd = 0
		t1440.duih = false
		t1440.rsd = 0
		t1440.umoa = false
		t1440.ibfc = false
		t1440.bfht = 0.3
		t1440.pfh = false
		t1440.pfht = 0.15
		t1440.after = 0
		t1440.dp = false
		t1440.imb = false
		t1440.phd = false
		t1440.smn = false
		t1440.phds = 0
		t1440.iae = false
		t1440.ha = false
		t1440.smod = v194
		t1440.imxd = 59
		t1440.drl = true
		t1440.nvfb = false
		t1440.aatk = false
		t1440.tag = "Mantra"
		t1049["rbxassetid://14428696078"] = t1440
		end
		do
		local t1444 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2282 = table.create(1)
		do
		local t1445 = { _type = v193, name = "1" }
		local t1446 = { Y = 50, X = 60, Z = 60 }
		t1445.hitbox = t1446
		t1445.when = 750
		t1445.ihbc = false
		v2282[1] = t1445
		end
		t1444.actions = v2282
		t1444.ndfb = false
		t1444.nbfb = false
		t1444._id = "rbxassetid://15787213583"
		t1444.mat = 2000
		t1444.rpue = false
		t1444.srpn = false
		t1444.punishable = 0
		t1444.name = "RandomWindMove"
		do
		local t1447 = { Y = 0, X = 0, Z = 0 }
		t1444.hitbox = t1447
		end
		t1444.fhb = false
		t1444.imdd = 0
		t1444.duih = false
		t1444.rsd = 0
		t1444.umoa = false
		t1444.ibfc = false
		t1444.bfht = 0.3
		t1444.pfh = false
		t1444.pfht = 0.15
		t1444.after = 0
		t1444.dp = false
		t1444.imb = false
		t1444.phd = false
		t1444.smn = false
		t1444.phds = 0
		t1444.iae = false
		t1444.ha = false
		t1444.smod = v194
		t1444.imxd = 107
		t1444.drl = true
		t1444.nvfb = false
		t1444.aatk = false
		t1444.tag = "Mantra"
		t1049["rbxassetid://15787213583"] = t1444
		end
		do
		local t1448 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2283 = table.create(1)
		do
		local t1449 = { _type = v193, name = "Release" }
		local t1450 = { Y = 28, X = 28, Z = 28 }
		t1449.hitbox = t1450
		t1449.when = 0
		t1449.ihbc = false
		v2283[1] = t1449
		end
		t1448.actions = v2283
		t1448.ndfb = false
		t1448.nbfb = false
		t1448._id = "rbxassetid://9657469282"
		t1448.mat = 2000
		t1448.rpue = false
		t1448.srpn = false
		t1448.punishable = 0
		t1448.name = "Vent"
		do
		local t1451 = { Y = 0, X = 0, Z = 0 }
		t1448.hitbox = t1451
		end
		t1448.fhb = false
		t1448.imdd = 0
		t1448.duih = false
		t1448.rsd = 0
		t1448.umoa = false
		t1448.ibfc = false
		t1448.bfht = 0
		t1448.pfh = false
		t1448.pfht = 0.15
		t1448.after = 0
		t1448.dp = false
		t1448.imb = false
		t1448.phd = false
		t1448.smn = false
		t1448.phds = 0
		t1448.iae = false
		t1448.ha = true
		t1448.smod = v194
		t1448.imxd = 64
		t1448.drl = true
		t1448.nvfb = false
		t1448.aatk = false
		t1448.tag = "Mantra"
		t1049["rbxassetid://9657469282"] = t1448
		end
		do
		local t1452 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://77160956516659",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "UmbriteSwing1"
		}
		do
		local t1453 = { Y = 0, X = 0, Z = 0 }
		t1452.hitbox = t1453
		end
		t1452.fhb = false
		t1452.imdd = 0
		t1452.duih = false
		t1452.rsd = 0
		t1452.umoa = true
		t1452.ibfc = false
		t1452.bfht = 0.3
		t1452.pfh = true
		t1452.pfht = 0.5000000596046448
		t1452.after = 0
		t1452.dp = false
		t1452.imb = false
		t1452.phd = false
		t1452.smn = false
		t1452.phds = 0.6
		t1452.iae = false
		t1452.ha = false
		t1452.smod = "WeaponTest"
		t1452.imxd = 72
		t1452.drl = true
		t1452.nvfb = true
		t1452.aatk = false
		t1452.tag = "M1"
		t1049["rbxassetid://77160956516659"] = t1452
		end
		do
		local t1454 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2284 = table.create(1)
		do
		local t1455 = { _type = v193, name = "1" }
		local t1456 = { Y = 9, X = 11, Z = 14 }
		t1455.hitbox = t1456
		t1455.when = 400
		t1455.ihbc = false
		v2284[1] = t1455
		end
		t1454.actions = v2284
		t1454.ndfb = false
		t1454.nbfb = false
		t1454._id = "rbxassetid://89448051861345"
		t1454.mat = 2000
		t1454.rpue = false
		t1454.srpn = false
		t1454.punishable = 0
		t1454.name = "Lumberaxe"
		do
		local t1457 = { Y = 0, X = 0, Z = 0 }
		t1454.hitbox = t1457
		end
		t1454.fhb = true
		t1454.imdd = 0
		t1454.duih = false
		t1454.rsd = 0
		t1454.umoa = false
		t1454.ibfc = false
		t1454.bfht = 0.3
		t1454.pfh = false
		t1454.pfht = 0.15
		t1454.after = 0
		t1454.dp = false
		t1454.imb = false
		t1454.phd = false
		t1454.smn = false
		t1454.phds = 0
		t1454.iae = false
		t1454.ha = false
		t1454.smod = v194
		t1454.imxd = 80
		t1454.drl = true
		t1454.nvfb = false
		t1454.aatk = false
		t1454.tag = v195
		t1049["rbxassetid://89448051861345"] = t1454
		end
		do
		local t1458 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2285 = table.create(1)
		do
		local t1459 = { _type = v193, name = "1" }
		local t1460 = { Y = 300, X = 300, Z = 300 }
		t1459.hitbox = t1460
		t1459.when = 500
		t1459.ihbc = false
		v2285[1] = t1459
		end
		t1458.actions = v2285
		t1458.ndfb = false
		t1458.nbfb = false
		t1458._id = "rbxassetid://80463427840633"
		t1458.mat = 2000
		t1458.rpue = false
		t1458.srpn = false
		t1458.punishable = 0
		t1458.name = "LordRegentRightHook"
		do
		local t1461 = { Y = 0, X = 0, Z = 0 }
		t1458.hitbox = t1461
		end
		t1458.fhb = false
		t1458.imdd = 0
		t1458.duih = false
		t1458.rsd = 0
		t1458.umoa = false
		t1458.ibfc = false
		t1458.bfht = 0.3
		t1458.pfh = false
		t1458.pfht = 0.15
		t1458.after = 0
		t1458.dp = false
		t1458.imb = false
		t1458.phd = false
		t1458.smn = false
		t1458.phds = 0
		t1458.iae = false
		t1458.ha = true
		t1458.smod = v194
		t1458.imxd = 1034
		t1458.drl = true
		t1458.nvfb = false
		t1458.aatk = false
		t1458.tag = v195
		t1049["rbxassetid://80463427840633"] = t1458
		end
		do
		local t1462 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2286 = table.create(1)
		do
		local t1463 = { _type = v193, name = "1" }
		local t1464 = { Y = 25, X = 26, Z = 25 }
		t1463.hitbox = t1464
		t1463.when = 650
		t1463.ihbc = false
		v2286[1] = t1463
		end
		t1462.actions = v2286
		t1462.ndfb = false
		t1462.nbfb = true
		t1462._id = "rbxassetid://9629695751"
		t1462.mat = 2000
		t1462.rpue = false
		t1462.srpn = false
		t1462.punishable = 0
		t1462.name = "ChampionsWhirlthrow"
		do
		local t1465 = { Y = 25, X = 26, Z = 20 }
		t1462.hitbox = t1465
		end
		t1462.fhb = true
		t1462.imdd = 0
		t1462.duih = true
		t1462.rsd = 0
		t1462.umoa = false
		t1462.ibfc = false
		t1462.bfht = 0
		t1462.pfh = true
		t1462.pfht = 0.2500000298023224
		t1462.after = 0
		t1462.dp = false
		t1462.imb = false
		t1462.phd = true
		t1462.smn = false
		t1462.phds = 0.1
		t1462.iae = false
		t1462.ha = false
		t1462.smod = v194
		t1462.imxd = 70
		t1462.drl = true
		t1462.nvfb = false
		t1462.aatk = false
		t1462.tag = "Mantra"
		t1049["rbxassetid://9629695751"] = t1462
		end
		do
		local t1466 = { rpd = 0, hso = 0, ieae = true, iapf = true }
		local v2287 = table.create(3)
		do
		local t1467 = { _type = v193, name = "1" }
		local t1468 = { Y = 15, X = 15, Z = 22 }
		t1467.hitbox = t1468
		t1467.when = 310
		t1467.ihbc = false
		local t1469 = { _type = v193, name = "3" }
		local t1470 = { Y = 14, X = 15, Z = 22 }
		t1469.hitbox = t1470
		t1469.when = 470
		t1469.ihbc = false
		local t1471 = { _type = v193, name = "2" }
		local t1472 = { Y = 15, X = 15, Z = 22 }
		t1471.hitbox = t1472
		t1471.when = 350
		t1471.ihbc = false
		v2287[1] = t1467
		end
		v2287[2] = t1469
		v2287[3] = t1471
		t1466.actions = v2287
		t1466.ndfb = false
		t1466.nbfb = false
		t1466._id = "rbxassetid://14181029595"
		t1466.mat = 1200
		t1466.rpue = false
		t1466.srpn = false
		t1466.punishable = 0
		t1466.name = "PrecisionCuts"
		do
		local t1473 = { Y = 0, X = 0, Z = 0 }
		t1466.hitbox = t1473
		end
		t1466.fhb = true
		t1466.imdd = 0
		t1466.duih = false
		t1466.rsd = 0
		t1466.umoa = false
		t1466.ibfc = false
		t1466.bfht = 0.5000000596046448
		t1466.pfh = false
		t1466.pfht = 0.2500000298023224
		t1466.after = 0
		t1466.dp = false
		t1466.imb = false
		t1466.phd = false
		t1466.smn = false
		t1466.phds = 0
		t1466.iae = true
		t1466.ha = false
		t1466.smod = "PrecisionCuts"
		t1466.imxd = 96
		t1466.drl = true
		t1466.nvfb = false
		t1466.aatk = false
		t1466.tag = "Mantra"
		t1049["rbxassetid://14181029595"] = t1466
		end
		do
		local t1474 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2288 = table.create(3)
		do
		local t1475 = { _type = v193, name = "1" }
		local t1476 = { Y = 15, X = 23, Z = 15 }
		t1475.hitbox = t1476
		t1475.when = 450
		t1475.ihbc = false
		local t1477 = { _type = v193, name = "3" }
		local t1478 = { Y = 15, X = 23, Z = 28 }
		t1477.hitbox = t1478
		t1477.when = 1300
		t1477.ihbc = false
		local t1479 = { _type = v193, name = "2" }
		local t1480 = { Y = 15, X = 23, Z = 18 }
		t1479.hitbox = t1480
		t1479.when = 1100
		t1479.ihbc = false
		v2288[1] = t1475
		end
		v2288[2] = t1477
		v2288[3] = t1479
		t1474.actions = v2288
		t1474.ndfb = false
		t1474.nbfb = true
		t1474._id = "rbxassetid://17116756734"
		t1474.mat = 2000
		t1474.rpue = false
		t1474.srpn = false
		t1474.punishable = 0
		t1474.name = "PyreKeeperCrit"
		do
		local t1481 = { Y = 0, X = 0, Z = 0 }
		t1474.hitbox = t1481
		end
		t1474.fhb = true
		t1474.imdd = 0
		t1474.duih = false
		t1474.rsd = 0
		t1474.umoa = false
		t1474.ibfc = false
		t1474.bfht = 0.3
		t1474.pfh = true
		t1474.pfht = 0.034
		t1474.after = 0
		t1474.dp = true
		t1474.imb = false
		t1474.phd = false
		t1474.smn = false
		t1474.phds = 0
		t1474.iae = false
		t1474.ha = true
		t1474.smod = v194
		t1474.imxd = 86
		t1474.drl = true
		t1474.nvfb = false
		t1474.aatk = false
		t1474.tag = "Critical"
		t1049["rbxassetid://17116756734"] = t1474
		end
		do
		local t1482 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2289 = table.create(1)
		do
		local t1483 = { _type = v193, name = "1" }
		local t1484 = { Y = 16, X = 15, Z = 14 }
		t1483.hitbox = t1484
		t1483.when = 290
		t1483.ihbc = false
		v2289[1] = t1483
		end
		t1482.actions = v2289
		t1482.ndfb = false
		t1482.nbfb = true
		t1482._id = "rbxassetid://13277887570"
		t1482.mat = 2000
		t1482.rpue = false
		t1482.srpn = false
		t1482.punishable = 0
		t1482.name = "DualCurvedBladeCrit"
		do
		local t1485 = { Y = 18, X = 18, Z = 16.000001907348633 }
		t1482.hitbox = t1485
		end
		t1482.fhb = true
		t1482.imdd = 0
		t1482.duih = false
		t1482.rsd = 0
		t1482.umoa = true
		t1482.ibfc = false
		t1482.bfht = 0.3
		t1482.pfh = false
		t1482.pfht = 0.15
		t1482.after = 0
		t1482.dp = false
		t1482.imb = false
		t1482.phd = false
		t1482.smn = false
		t1482.phds = 0
		t1482.iae = false
		t1482.ha = true
		t1482.smod = "DualCurvedBladeCrit"
		t1482.imxd = 75
		t1482.drl = true
		t1482.nvfb = false
		t1482.aatk = false
		t1482.tag = "Critical"
		t1049["rbxassetid://13277887570"] = t1482
		end
		do
		local t1486 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = true,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://7350770431",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "DaggerCritical"
		}
		do
		local t1487 = { Y = 10, X = 10, Z = 15 }
		t1486.hitbox = t1487
		end
		t1486.fhb = false
		t1486.imdd = 0
		t1486.duih = false
		t1486.rsd = 0
		t1486.umoa = true
		t1486.ibfc = false
		t1486.bfht = 0.3
		t1486.pfh = true
		t1486.pfht = 0.3
		t1486.after = 0
		t1486.dp = false
		t1486.imb = false
		t1486.phd = true
		t1486.smn = false
		t1486.phds = 0.21
		t1486.iae = false
		t1486.ha = true
		t1486.smod = "DaggerCritical"
		t1486.imxd = 96
		t1486.drl = true
		t1486.nvfb = false
		t1486.aatk = false
		t1486.tag = "Critical"
		t1049["rbxassetid://7350770431"] = t1486
		end
		do
		local t1488 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2290 = table.create(1)
		do
		local t1489 = { _type = v193, name = "1" }
		local t1490 = { Y = 20, X = 20, Z = 40 }
		t1489.hitbox = t1490
		t1489.when = 400
		t1489.ihbc = false
		v2290[1] = t1489
		end
		t1488.actions = v2290
		t1488.ndfb = false
		t1488.nbfb = false
		t1488._id = "rbxassetid://8310877920"
		t1488.mat = 2000
		t1488.rpue = false
		t1488.srpn = false
		t1488.punishable = 0
		t1488.name = "Windgun"
		do
		local t1491 = { Y = 0, X = 0, Z = 0 }
		t1488.hitbox = t1491
		end
		t1488.fhb = true
		t1488.imdd = 0
		t1488.duih = false
		t1488.rsd = 0
		t1488.umoa = true
		t1488.ibfc = false
		t1488.bfht = 0.3
		t1488.pfh = false
		t1488.pfht = 0.15
		t1488.after = 0
		t1488.dp = false
		t1488.imb = false
		t1488.phd = false
		t1488.smn = false
		t1488.phds = 0
		t1488.iae = true
		t1488.ha = false
		t1488.smod = "WindGun"
		t1488.imxd = 86
		t1488.drl = true
		t1488.nvfb = false
		t1488.aatk = false
		t1488.tag = "Mantra"
		t1049["rbxassetid://8310877920"] = t1488
		end
		do
		local t1492 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2291 = table.create(1)
		do
		local t1493 = { _type = v193, name = "1" }
		local t1494 = { Y = 13, X = 19, Z = 16 }
		t1493.hitbox = t1494
		t1493.when = 400
		t1493.ihbc = false
		v2291[1] = t1493
		end
		t1492.actions = v2291
		t1492.ndfb = false
		t1492.nbfb = false
		t1492._id = "rbxassetid://9832721746"
		t1492.mat = 2000
		t1492.rpue = false
		t1492.srpn = false
		t1492.punishable = 0
		t1492.name = "RailbladeM1_1"
		do
		local t1495 = { Y = 0, X = 0, Z = 0 }
		t1492.hitbox = t1495
		end
		t1492.fhb = false
		t1492.imdd = 0
		t1492.duih = false
		t1492.rsd = 0
		t1492.umoa = true
		t1492.ibfc = false
		t1492.bfht = 0.3
		t1492.pfh = true
		t1492.pfht = 0.5000000596046448
		t1492.after = 0
		t1492.dp = false
		t1492.imb = false
		t1492.phd = false
		t1492.smn = false
		t1492.phds = 0.6
		t1492.iae = false
		t1492.ha = false
		t1492.smod = "WeaponTest"
		t1492.imxd = 72
		t1492.drl = true
		t1492.nvfb = true
		t1492.aatk = false
		t1492.tag = "M1"
		t1049["rbxassetid://9832721746"] = t1492
		end
		do
		local t1496 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2292 = table.create(1)
		do
		local t1497 = { _type = v193, name = "Release" }
		local t1498 = { Y = 0, X = 0, Z = 0 }
		t1497.hitbox = t1498
		t1497.when = 700
		t1497.ihbc = false
		v2292[1] = t1497
		end
		t1496.actions = v2292
		t1496.ndfb = false
		t1496.nbfb = false
		t1496._id = "rbxassetid://81062541535552"
		t1496.mat = 2000
		t1496.rpue = false
		t1496.srpn = false
		t1496.punishable = 0
		t1496.name = "MayhemSilentheart"
		do
		local t1499 = { Y = 50, X = 30, Z = 30 }
		t1496.hitbox = t1499
		end
		t1496.fhb = false
		t1496.imdd = 0
		t1496.duih = false
		t1496.rsd = 0
		t1496.umoa = true
		t1496.ibfc = false
		t1496.bfht = 0.3
		t1496.pfh = false
		t1496.pfht = 0.15
		t1496.after = 0
		t1496.dp = false
		t1496.imb = false
		t1496.phd = false
		t1496.smn = false
		t1496.phds = 0
		t1496.iae = true
		t1496.ha = false
		t1496.smod = "SilentheartHeavyMayhem"
		t1496.imxd = 86
		t1496.drl = true
		t1496.nvfb = false
		t1496.aatk = false
		t1496.tag = v195
		t1049["rbxassetid://81062541535552"] = t1496
		end
		do
		local t1500 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2293 = table.create(1)
		do
		local t1501 = { _type = v193, name = "1" }
		local t1502 = { Y = 18, X = 19, Z = 19 }
		t1501.hitbox = t1502
		t1501.when = 490
		t1501.ihbc = false
		v2293[1] = t1501
		end
		t1500.actions = v2293
		t1500.ndfb = false
		t1500.nbfb = true
		t1500._id = "rbxassetid://16536580165"
		t1500.mat = 2000
		t1500.rpue = false
		t1500.srpn = false
		t1500.punishable = 0
		t1500.name = "QuartztoneCrit"
		do
		local t1503 = { Y = 0, X = 0, Z = 0 }
		t1500.hitbox = t1503
		end
		t1500.fhb = true
		t1500.imdd = 0
		t1500.duih = false
		t1500.rsd = 0
		t1500.umoa = false
		t1500.ibfc = false
		t1500.bfht = 0.3
		t1500.pfh = false
		t1500.pfht = 0.15
		t1500.after = 0
		t1500.dp = false
		t1500.imb = false
		t1500.phd = false
		t1500.smn = false
		t1500.phds = 0
		t1500.iae = false
		t1500.ha = true
		t1500.smod = v194
		t1500.imxd = 75
		t1500.drl = true
		t1500.nvfb = false
		t1500.aatk = false
		t1500.tag = "Critical"
		t1049["rbxassetid://16536580165"] = t1500
		end
		do
		local t1504 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2294 = table.create(1)
		do
		local t1505 = { _type = v193, name = "1" }
		local t1506 = { Y = 71, X = 71, Z = 71 }
		t1505.hitbox = t1506
		t1505.when = 1070
		t1505.ihbc = false
		v2294[1] = t1505
		end
		t1504.actions = v2294
		t1504.ndfb = false
		t1504.nbfb = false
		t1504._id = "rbxassetid://10695391139"
		t1504.mat = 2000
		t1504.rpue = false
		t1504.srpn = false
		t1504.punishable = 0
		t1504.name = "BrachialSpear"
		do
		local t1507 = { Y = 0, X = 0, Z = 0 }
		t1504.hitbox = t1507
		end
		t1504.fhb = false
		t1504.imdd = 0
		t1504.duih = false
		t1504.rsd = 0
		t1504.umoa = false
		t1504.ibfc = false
		t1504.bfht = 0.3
		t1504.pfh = false
		t1504.pfht = 0.15
		t1504.after = 0
		t1504.dp = false
		t1504.imb = false
		t1504.phd = false
		t1504.smn = false
		t1504.phds = 0
		t1504.iae = false
		t1504.ha = false
		t1504.smod = v194
		t1504.imxd = 86
		t1504.drl = true
		t1504.nvfb = false
		t1504.aatk = false
		t1504.tag = "Mantra"
		t1049["rbxassetid://10695391139"] = t1504
		end
		do
		local t1508 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2295 = table.create(1)
		do
		local t1509 = { _type = "Dodge", name = "1" }
		local t1510 = { Y = 47, X = 75, Z = 75 }
		t1509.hitbox = t1510
		t1509.when = 980
		t1509.ihbc = false
		v2295[1] = t1509
		end
		t1508.actions = v2295
		t1508.ndfb = false
		t1508.nbfb = false
		t1508._id = "rbxassetid://98679832505566"
		t1508.mat = 2000
		t1508.rpue = false
		t1508.srpn = false
		t1508.punishable = 0
		t1508.name = "TitusGroundStomp"
		do
		local t1511 = { Y = 0, X = 0, Z = 0 }
		t1508.hitbox = t1511
		end
		t1508.fhb = false
		t1508.imdd = 0
		t1508.duih = false
		t1508.rsd = 0
		t1508.umoa = false
		t1508.ibfc = false
		t1508.bfht = 0.3
		t1508.pfh = false
		t1508.pfht = 0.15
		t1508.after = 0
		t1508.dp = false
		t1508.imb = false
		t1508.phd = false
		t1508.smn = false
		t1508.phds = 0
		t1508.iae = false
		t1508.ha = true
		t1508.smod = v194
		t1508.imxd = 75
		t1508.drl = true
		t1508.nvfb = false
		t1508.aatk = false
		t1508.tag = v195
		t1049["rbxassetid://98679832505566"] = t1508
		end
		do
		local t1512 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2296 = table.create(1)
		do
		local t1513 = { _type = v193, name = "1" }
		local t1514 = { Y = 38, X = 27, Z = 27 }
		t1513.hitbox = t1514
		t1513.when = 1800
		t1513.ihbc = false
		v2296[1] = t1513
		end
		t1512.actions = v2296
		t1512.ndfb = false
		t1512.nbfb = false
		t1512._id = "rbxassetid://7007372121"
		t1512.mat = 2000
		t1512.rpue = false
		t1512.srpn = false
		t1512.punishable = 0
		t1512.name = "CrazyAxe"
		do
		local t1515 = { Y = 0, X = 0, Z = 0 }
		t1512.hitbox = t1515
		end
		t1512.fhb = false
		t1512.imdd = 0
		t1512.duih = false
		t1512.rsd = 0
		t1512.umoa = false
		t1512.ibfc = false
		t1512.bfht = 0.3
		t1512.pfh = false
		t1512.pfht = 0.15
		t1512.after = 0
		t1512.dp = false
		t1512.imb = false
		t1512.phd = false
		t1512.smn = false
		t1512.phds = 0
		t1512.iae = false
		t1512.ha = false
		t1512.smod = v194
		t1512.imxd = 96
		t1512.drl = true
		t1512.nvfb = false
		t1512.aatk = false
		t1512.tag = v195
		t1049["rbxassetid://7007372121"] = t1512
		end
		do
		local t1516 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2297 = table.create(1)
		do
		local t1517 = { _type = "Dodge", name = "1" }
		local t1518 = { Y = 20, X = 20, Z = 21 }
		t1517.hitbox = t1518
		t1517.when = 880
		t1517.ihbc = false
		v2297[1] = t1517
		end
		t1516.actions = v2297
		t1516.ndfb = false
		t1516.nbfb = true
		t1516._id = "rbxassetid://91712846887182"
		t1516.mat = 2000
		t1516.rpue = false
		t1516.srpn = false
		t1516.punishable = 0
		t1516.name = "HullwreckerCrit"
		do
		local t1519 = { Y = 0, X = 0, Z = 0 }
		t1516.hitbox = t1519
		end
		t1516.fhb = true
		t1516.imdd = 0
		t1516.duih = false
		t1516.rsd = 0
		t1516.umoa = false
		t1516.ibfc = false
		t1516.bfht = 0.3
		t1516.pfh = false
		t1516.pfht = 0.15
		t1516.after = 0
		t1516.dp = false
		t1516.imb = false
		t1516.phd = false
		t1516.smn = false
		t1516.phds = 0
		t1516.iae = false
		t1516.ha = true
		t1516.smod = v194
		t1516.imxd = 86
		t1516.drl = true
		t1516.nvfb = false
		t1516.aatk = false
		t1516.tag = "Critical"
		t1049["rbxassetid://91712846887182"] = t1516
		end
		do
		local t1520 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2298 = table.create(1)
		do
		local t1521 = { _type = v193, name = "1" }
		local t1522 = { Y = 28, X = 28, Z = 28 }
		t1521.hitbox = t1522
		t1521.when = 550
		t1521.ihbc = false
		v2298[1] = t1521
		end
		t1520.actions = v2298
		t1520.ndfb = false
		t1520.nbfb = false
		t1520._id = "rbxassetid://16899875441"
		t1520.mat = 2000
		t1520.rpue = false
		t1520.srpn = false
		t1520.punishable = 0
		t1520.name = "FrostGrabWindup"
		do
		local t1523 = { Y = 0, X = 0, Z = 0 }
		t1520.hitbox = t1523
		end
		t1520.fhb = false
		t1520.imdd = 0
		t1520.duih = false
		t1520.rsd = 0
		t1520.umoa = false
		t1520.ibfc = false
		t1520.bfht = 0.3
		t1520.pfh = false
		t1520.pfht = 0.15
		t1520.after = 0
		t1520.dp = false
		t1520.imb = false
		t1520.phd = false
		t1520.smn = false
		t1520.phds = 0
		t1520.iae = false
		t1520.ha = false
		t1520.smod = v194
		t1520.imxd = 53
		t1520.drl = true
		t1520.nvfb = false
		t1520.aatk = false
		t1520.tag = "Mantra"
		t1049["rbxassetid://16899875441"] = t1520
		end
		do
		local t1524 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2299 = table.create(1)
		do
		local t1525 = { _type = "Dodge", name = "1" }
		local t1526 = { Y = 49, X = 40, Z = 40 }
		t1525.hitbox = t1526
		t1525.when = 500
		t1525.ihbc = false
		v2299[1] = t1525
		end
		t1524.actions = v2299
		t1524.ndfb = false
		t1524.nbfb = false
		t1524._id = "rbxassetid://106886961189983"
		t1524.mat = 2000
		t1524.rpue = false
		t1524.srpn = false
		t1524.punishable = 0
		t1524.name = "GolemUpperCut"
		do
		local t1527 = { Y = 0, X = 0, Z = 0 }
		t1524.hitbox = t1527
		end
		t1524.fhb = true
		t1524.imdd = 0
		t1524.duih = false
		t1524.rsd = 0
		t1524.umoa = false
		t1524.ibfc = false
		t1524.bfht = 0.3
		t1524.pfh = false
		t1524.pfht = 0.15
		t1524.after = 0
		t1524.dp = false
		t1524.imb = false
		t1524.phd = false
		t1524.smn = false
		t1524.phds = 0
		t1524.iae = false
		t1524.ha = false
		t1524.smod = v194
		t1524.imxd = 86
		t1524.drl = true
		t1524.nvfb = false
		t1524.aatk = false
		t1524.tag = v195
		t1049["rbxassetid://106886961189983"] = t1524
		end
		do
		local t1528 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2300 = table.create(2)
		do
		local t1529 = { _type = v193, name = "1" }
		local t1530 = { Y = 15, X = 10, Z = 15 }
		t1529.hitbox = t1530
		t1529.when = 650
		t1529.ihbc = false
		local t1531 = { _type = v193, name = "2" }
		local t1532 = { Y = 15, X = 10, Z = 15 }
		t1531.hitbox = t1532
		t1531.when = 1000
		t1531.ihbc = false
		v2300[1] = t1529
		end
		v2300[2] = t1531
		t1528.actions = v2300
		t1528.ndfb = false
		t1528.nbfb = false
		t1528._id = "rbxassetid://5074479705"
		t1528.mat = 2000
		t1528.rpue = false
		t1528.srpn = false
		t1528.punishable = 0
		t1528.name = "MiniCrabDoubleSwipe"
		do
		local t1533 = { Y = 0, X = 0, Z = 0 }
		t1528.hitbox = t1533
		end
		t1528.fhb = true
		t1528.imdd = 0
		t1528.duih = false
		t1528.rsd = 0
		t1528.umoa = false
		t1528.ibfc = false
		t1528.bfht = 0.3
		t1528.pfh = false
		t1528.pfht = 0.15
		t1528.after = 0
		t1528.dp = false
		t1528.imb = false
		t1528.phd = false
		t1528.smn = false
		t1528.phds = 0
		t1528.iae = false
		t1528.ha = false
		t1528.smod = v194
		t1528.imxd = 129
		t1528.drl = true
		t1528.nvfb = false
		t1528.aatk = false
		t1528.tag = v195
		t1049["rbxassetid://5074479705"] = t1528
		end
		do
		local t1534 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2301 = table.create(1)
		do
		local t1535 = { _type = v193, name = "1" }
		local t1536 = { Y = 14, X = 19, Z = 18 }
		t1535.hitbox = t1536
		t1535.when = 600
		t1535.ihbc = false
		v2301[1] = t1535
		end
		t1534.actions = v2301
		t1534.ndfb = false
		t1534.nbfb = false
		t1534._id = "rbxassetid://109488905019243"
		t1534.mat = 2000
		t1534.rpue = false
		t1534.srpn = false
		t1534.punishable = 0
		t1534.name = "TwinstrikesFollowup"
		do
		local t1537 = { Y = 0, X = 0, Z = 0 }
		t1534.hitbox = t1537
		end
		t1534.fhb = true
		t1534.imdd = 0
		t1534.duih = false
		t1534.rsd = 0
		t1534.umoa = false
		t1534.ibfc = false
		t1534.bfht = 0.3
		t1534.pfh = false
		t1534.pfht = 0.15
		t1534.after = 0
		t1534.dp = false
		t1534.imb = false
		t1534.phd = false
		t1534.smn = false
		t1534.phds = 0
		t1534.iae = false
		t1534.ha = false
		t1534.smod = v194
		t1534.imxd = 43
		t1534.drl = true
		t1534.nvfb = false
		t1534.aatk = false
		t1534.tag = "Mantra"
		t1049["rbxassetid://109488905019243"] = t1534
		end
		do
		local t1538 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2302 = table.create(1)
		do
		local t1539 = { _type = v193, name = "1" }
		local t1540 = { Y = 20, X = 20, Z = 36 }
		t1539.hitbox = t1540
		t1539.when = 1000
		t1539.ihbc = false
		v2302[1] = t1539
		end
		t1538.actions = v2302
		t1538.ndfb = false
		t1538.nbfb = false
		t1538._id = "rbxassetid://16052265121"
		t1538.mat = 2000
		t1538.rpue = false
		t1538.srpn = false
		t1538.punishable = 0
		t1538.name = "FrozenServantsBlast"
		do
		local t1541 = { Y = 0, X = 0, Z = 0 }
		t1538.hitbox = t1541
		end
		t1538.fhb = true
		t1538.imdd = 0
		t1538.duih = false
		t1538.rsd = 0
		t1538.umoa = false
		t1538.ibfc = false
		t1538.bfht = 0.3
		t1538.pfh = false
		t1538.pfht = 0.15
		t1538.after = 0
		t1538.dp = false
		t1538.imb = false
		t1538.phd = false
		t1538.smn = false
		t1538.phds = 0
		t1538.iae = true
		t1538.ha = false
		t1538.smod = v194
		t1538.imxd = 75
		t1538.drl = true
		t1538.nvfb = false
		t1538.aatk = false
		t1538.tag = v195
		t1049["rbxassetid://16052265121"] = t1538
		end
		do
		local t1542 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://12921226261",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ClubCritical"
		}
		do
		local t1543 = { Y = 0, X = 0, Z = 0 }
		t1542.hitbox = t1543
		end
		t1542.fhb = true
		t1542.imdd = 0
		t1542.duih = false
		t1542.rsd = 0
		t1542.umoa = true
		t1542.ibfc = false
		t1542.bfht = 0
		t1542.pfh = true
		t1542.pfht = 0.3
		t1542.after = 0
		t1542.dp = false
		t1542.imb = false
		t1542.phd = true
		t1542.smn = false
		t1542.phds = 1
		t1542.iae = false
		t1542.ha = true
		t1542.smod = "SwordCritical"
		t1542.imxd = 32
		t1542.drl = true
		t1542.nvfb = false
		t1542.aatk = false
		t1542.tag = "Critical"
		t1049["rbxassetid://12921226261"] = t1542
		end
		do
		local t1544 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2303 = table.create(1)
		do
		local t1545 = { _type = v193, name = "1" }
		local t1546 = { Y = 25, X = 25, Z = 25 }
		t1545.hitbox = t1546
		t1545.when = 400
		t1545.ihbc = false
		v2303[1] = t1545
		end
		t1544.actions = v2303
		t1544.ndfb = false
		t1544.nbfb = false
		t1544._id = "rbxassetid://7667146179"
		t1544.mat = 2000
		t1544.rpue = false
		t1544.srpn = false
		t1544.punishable = 0
		t1544.name = "TempestWind"
		do
		local t1547 = { Y = 0, X = 0, Z = 0 }
		t1544.hitbox = t1547
		end
		t1544.fhb = false
		t1544.imdd = 0
		t1544.duih = false
		t1544.rsd = 0
		t1544.umoa = false
		t1544.ibfc = false
		t1544.bfht = 0.3
		t1544.pfh = false
		t1544.pfht = 0.15
		t1544.after = 0
		t1544.dp = false
		t1544.imb = false
		t1544.phd = false
		t1544.smn = false
		t1544.phds = 0
		t1544.iae = false
		t1544.ha = false
		t1544.smod = v194
		t1544.imxd = 75
		t1544.drl = true
		t1544.nvfb = false
		t1544.aatk = false
		t1544.tag = v195
		t1049["rbxassetid://7667146179"] = t1544
		end
		do
		local t1548 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9225098544",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "PrimadonStomp"
		}
		do
		local t1549 = { Y = 0, X = 0, Z = 0 }
		t1548.hitbox = t1549
		end
		t1548.fhb = false
		t1548.imdd = 0
		t1548.duih = false
		t1548.rsd = 0
		t1548.umoa = true
		t1548.ibfc = false
		t1548.bfht = 0.3
		t1548.pfh = false
		t1548.pfht = 0.15
		t1548.after = 0
		t1548.dp = false
		t1548.imb = false
		t1548.phd = false
		t1548.smn = false
		t1548.phds = 0
		t1548.iae = false
		t1548.ha = false
		t1548.smod = "PrimadonStomp"
		t1548.imxd = 107
		t1548.drl = true
		t1548.nvfb = false
		t1548.aatk = false
		t1548.tag = v195
		t1049["rbxassetid://9225098544"] = t1548
		end
		do
		local t1550 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2304 = table.create(1)
		do
		local t1551 = { _type = v193, name = "Release" }
		local t1552 = { Y = 15, X = 15, Z = 31 }
		t1551.hitbox = t1552
		t1551.when = 500
		t1551.ihbc = false
		v2304[1] = t1551
		end
		t1550.actions = v2304
		t1550.ndfb = false
		t1550.nbfb = true
		t1550._id = "rbxassetid://11468287607"
		t1550.mat = 2000
		t1550.rpue = false
		t1550.srpn = false
		t1550.punishable = 0
		t1550.name = "ShadowHb"
		do
		local t1553 = { Y = 12, X = 14, Z = 25 }
		t1550.hitbox = t1553
		end
		t1550.fhb = true
		t1550.imdd = 0
		t1550.duih = false
		t1550.rsd = 0
		t1550.umoa = false
		t1550.ibfc = false
		t1550.bfht = 0.3
		t1550.pfh = false
		t1550.pfht = 0.15
		t1550.after = 0
		t1550.dp = false
		t1550.imb = false
		t1550.phd = false
		t1550.smn = false
		t1550.phds = 0
		t1550.iae = false
		t1550.ha = true
		t1550.smod = v194
		t1550.imxd = 86
		t1550.drl = true
		t1550.nvfb = false
		t1550.aatk = false
		t1550.tag = "Critical"
		t1049["rbxassetid://11468287607"] = t1550
		end
		do
		local t1554 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9225086332",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "PrimadonGrab"
		}
		do
		local t1555 = { Y = 0, X = 0, Z = 0 }
		t1554.hitbox = t1555
		end
		t1554.fhb = true
		t1554.imdd = 0
		t1554.duih = false
		t1554.rsd = 0
		t1554.umoa = true
		t1554.ibfc = false
		t1554.bfht = 0.3
		t1554.pfh = false
		t1554.pfht = 0.15
		t1554.after = 0
		t1554.dp = false
		t1554.imb = false
		t1554.phd = false
		t1554.smn = false
		t1554.phds = 0
		t1554.iae = false
		t1554.ha = false
		t1554.smod = "PrimadonGrab"
		t1554.imxd = 107
		t1554.drl = true
		t1554.nvfb = false
		t1554.aatk = false
		t1554.tag = v195
		t1049["rbxassetid://9225086332"] = t1554
		end
		do
		local t1556 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8230353450",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "CroccoGroundLeave"
		}
		do
		local t1557 = { Y = 0, X = 0, Z = 0 }
		t1556.hitbox = t1557
		end
		t1556.fhb = true
		t1556.imdd = 0
		t1556.duih = false
		t1556.rsd = 0
		t1556.umoa = true
		t1556.ibfc = false
		t1556.bfht = 0.3
		t1556.pfh = false
		t1556.pfht = 0.15
		t1556.after = 0
		t1556.dp = false
		t1556.imb = false
		t1556.phd = false
		t1556.smn = false
		t1556.phds = 0
		t1556.iae = false
		t1556.ha = true
		t1556.smod = "CroccoGroundLeave"
		t1556.imxd = 107
		t1556.drl = true
		t1556.nvfb = false
		t1556.aatk = false
		t1556.tag = v195
		t1049["rbxassetid://8230353450"] = t1556
		end
		do
		local t1558 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2305 = table.create(1)
		do
		local t1559 = { _type = "Dodge", name = "1" }
		local t1560 = { Y = 19, X = 19, Z = 25 }
		t1559.hitbox = t1560
		t1559.when = 400
		t1559.ihbc = false
		v2305[1] = t1559
		end
		t1558.actions = v2305
		t1558.ndfb = false
		t1558.nbfb = false
		t1558._id = "rbxassetid://96265399948947"
		t1558.mat = 2000
		t1558.rpue = false
		t1558.srpn = false
		t1558.punishable = 0
		t1558.name = "TitusKickWindup"
		do
		local t1561 = { Y = 0, X = 0, Z = 0 }
		t1558.hitbox = t1561
		end
		t1558.fhb = false
		t1558.imdd = 0
		t1558.duih = false
		t1558.rsd = 0
		t1558.umoa = true
		t1558.ibfc = false
		t1558.bfht = 0.3
		t1558.pfh = false
		t1558.pfht = 0.15
		t1558.after = 0
		t1558.dp = false
		t1558.imb = false
		t1558.phd = false
		t1558.smn = false
		t1558.phds = 0
		t1558.iae = false
		t1558.ha = true
		t1558.smod = "TitusKickWindup"
		t1558.imxd = 64
		t1558.drl = true
		t1558.nvfb = false
		t1558.aatk = false
		t1558.tag = v195
		t1049["rbxassetid://96265399948947"] = t1558
		end
		do
		local t1562 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2306 = table.create(2)
		do
		local t1563 = { _type = "Dodge", name = "1" }
		local t1564 = { Y = 27, X = 31, Z = 31 }
		t1563.hitbox = t1564
		t1563.when = 1300
		t1563.ihbc = false
		local t1565 = { _type = "Dodge", name = "2" }
		local t1566 = { Y = 27, X = 31, Z = 31 }
		t1565.hitbox = t1566
		t1565.when = 1850
		t1565.ihbc = false
		v2306[1] = t1563
		end
		v2306[2] = t1565
		t1562.actions = v2306
		t1562.ndfb = false
		t1562.nbfb = true
		t1562._id = "rbxassetid://18319686489"
		t1562.mat = 2000
		t1562.rpue = false
		t1562.srpn = false
		t1562.punishable = 0
		t1562.name = "KyrswynterCritRunning"
		do
		local t1567 = { Y = 0, X = 0, Z = 0 }
		t1562.hitbox = t1567
		end
		t1562.fhb = false
		t1562.imdd = 0
		t1562.duih = false
		t1562.rsd = 0
		t1562.umoa = false
		t1562.ibfc = false
		t1562.bfht = 0.3
		t1562.pfh = true
		t1562.pfht = 0.15
		t1562.after = 0
		t1562.dp = false
		t1562.imb = false
		t1562.phd = false
		t1562.smn = false
		t1562.phds = 0
		t1562.iae = false
		t1562.ha = true
		t1562.smod = v194
		t1562.imxd = 118
		t1562.drl = true
		t1562.nvfb = false
		t1562.aatk = false
		t1562.tag = "Critical"
		t1049["rbxassetid://18319686489"] = t1562
		end
		do
		local t1568 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://90742361803263",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericLegionKata3"
		}
		do
		local t1569 = { Y = 0, X = 0, Z = 0 }
		t1568.hitbox = t1569
		end
		t1568.fhb = false
		t1568.imdd = 0
		t1568.duih = false
		t1568.rsd = 0
		t1568.umoa = true
		t1568.ibfc = false
		t1568.bfht = 0.6
		t1568.pfh = false
		t1568.pfht = 0.2500000298023224
		t1568.after = 0
		t1568.dp = true
		t1568.imb = false
		t1568.phd = true
		t1568.smn = false
		t1568.phds = 0.2500000298023224
		t1568.iae = false
		t1568.ha = false
		t1568.smod = "WeaponTest"
		t1568.imxd = 72
		t1568.drl = true
		t1568.nvfb = true
		t1568.aatk = false
		t1568.tag = "M1"
		t1049["rbxassetid://90742361803263"] = t1568
		end
		do
		local t1570 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2307 = table.create(1)
		do
		local t1571 = { _type = v193, name = "1" }
		local t1572 = { Y = 16, X = 16, Z = 16 }
		t1571.hitbox = t1572
		t1571.when = 533
		t1571.ihbc = false
		v2307[1] = t1571
		end
		t1570.actions = v2307
		t1570.ndfb = false
		t1570.nbfb = false
		t1570._id = "rbxassetid://6607538047"
		t1570.mat = 2000
		t1570.rpue = false
		t1570.srpn = false
		t1570.punishable = 0
		t1570.name = "1_GenericGreatsword2"
		do
		local t1573 = { Y = 0, X = 0, Z = 0 }
		t1570.hitbox = t1573
		end
		t1570.fhb = false
		t1570.imdd = 0
		t1570.duih = false
		t1570.rsd = 0
		t1570.umoa = true
		t1570.ibfc = false
		t1570.bfht = 0.3
		t1570.pfh = true
		t1570.pfht = 0.5000000596046448
		t1570.after = 0
		t1570.dp = false
		t1570.imb = false
		t1570.phd = false
		t1570.smn = false
		t1570.phds = 0.6
		t1570.iae = false
		t1570.ha = false
		t1570.smod = "WeaponTest"
		t1570.imxd = 72
		t1570.drl = true
		t1570.nvfb = true
		t1570.aatk = false
		t1570.tag = "M1"
		t1049["rbxassetid://6607538047"] = t1570
		end
		do
		local t1574 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2308 = table.create(2)
		do
		local t1575 = { _type = "Forced Full Dodge", name = "1" }
		local t1576 = { Y = 300, X = 300, Z = 300 }
		t1575.hitbox = t1576
		t1575.when = 850
		t1575.ihbc = false
		local t1577 = { _type = v193, name = "2" }
		local t1578 = { Y = 300, X = 300, Z = 300 }
		t1577.hitbox = t1578
		t1577.when = 2620
		t1577.ihbc = false
		v2308[1] = t1575
		end
		v2308[2] = t1577
		t1574.actions = v2308
		t1574.ndfb = false
		t1574.nbfb = false
		t1574._id = "rbxassetid://112050896536834"
		t1574.mat = 2000
		t1574.rpue = false
		t1574.srpn = false
		t1574.punishable = 0
		t1574.name = "ENMITYDASH"
		do
		local t1579 = { Y = 0, X = 0, Z = 0 }
		t1574.hitbox = t1579
		end
		t1574.fhb = false
		t1574.imdd = 0
		t1574.duih = false
		t1574.rsd = 0
		t1574.umoa = false
		t1574.ibfc = false
		t1574.bfht = 0.3
		t1574.pfh = false
		t1574.pfht = 0.509
		t1574.after = 0
		t1574.dp = false
		t1574.imb = false
		t1574.phd = false
		t1574.smn = false
		t1574.phds = 0
		t1574.iae = false
		t1574.ha = true
		t1574.smod = v194
		t1574.imxd = 1540
		t1574.drl = true
		t1574.nvfb = false
		t1574.aatk = false
		t1574.tag = v195
		t1049["rbxassetid://112050896536834"] = t1574
		end
		do
		local t1580 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2309 = table.create(2)
		do
		local t1581 = { _type = v193, name = "Release" }
		local t1582 = { Y = 25, X = 15, Z = 25 }
		t1581.hitbox = t1582
		t1581.when = 550
		t1581.ihbc = false
		local t1583 = { _type = v193, name = "2" }
		local t1584 = { Y = 69, X = 15, Z = 77 }
		t1583.hitbox = t1584
		t1583.when = 1670
		t1583.ihbc = false
		v2309[1] = t1581
		end
		v2309[2] = t1583
		t1580.actions = v2309
		t1580.ndfb = false
		t1580.nbfb = false
		t1580._id = "rbxassetid://11095471496"
		t1580.mat = 2000
		t1580.rpue = false
		t1580.srpn = false
		t1580.punishable = 0
		t1580.name = "CroccoRam"
		do
		local t1585 = { Y = 0, X = 0, Z = 0 }
		t1580.hitbox = t1585
		end
		t1580.fhb = true
		t1580.imdd = 0
		t1580.duih = false
		t1580.rsd = 0
		t1580.umoa = false
		t1580.ibfc = false
		t1580.bfht = 0.3
		t1580.pfh = false
		t1580.pfht = 0.15
		t1580.after = 0
		t1580.dp = false
		t1580.imb = false
		t1580.phd = false
		t1580.smn = false
		t1580.phds = 0
		t1580.iae = false
		t1580.ha = true
		t1580.smod = "CroccoTripleBite"
		t1580.imxd = 107
		t1580.drl = true
		t1580.nvfb = false
		t1580.aatk = false
		t1580.tag = v195
		t1049["rbxassetid://11095471496"] = t1580
		end
		do
		local t1586 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://17665724819",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "FlareVolley"
		}
		do
		local t1587 = { Y = 0, X = 0, Z = 0 }
		t1586.hitbox = t1587
		end
		t1586.fhb = true
		t1586.imdd = 0
		t1586.duih = false
		t1586.rsd = 0
		t1586.umoa = true
		t1586.ibfc = false
		t1586.bfht = 0.3
		t1586.pfh = false
		t1586.pfht = 0.15
		t1586.after = 0
		t1586.dp = false
		t1586.imb = false
		t1586.phd = false
		t1586.smn = false
		t1586.phds = 0
		t1586.iae = true
		t1586.ha = false
		t1586.smod = "FlareVolley"
		t1586.imxd = 113
		t1586.drl = true
		t1586.nvfb = false
		t1586.aatk = false
		t1586.tag = "Mantra"
		t1049["rbxassetid://17665724819"] = t1586
		end
		do
		local t1588 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2310 = table.create(1)
		do
		local t1589 = { _type = "Dodge", name = "Release" }
		local t1590 = { Y = 100, X = 100, Z = 100 }
		t1589.hitbox = t1590
		t1589.when = 400
		t1589.ihbc = false
		v2310[1] = t1589
		end
		t1588.actions = v2310
		t1588.ndfb = false
		t1588.nbfb = false
		t1588._id = "rbxassetid://7271659917"
		t1588.mat = 2000
		t1588.rpue = false
		t1588.srpn = false
		t1588.punishable = 0
		t1588.name = "EnforcerPullStart"
		do
		local t1591 = { Y = 0, X = 0, Z = 0 }
		t1588.hitbox = t1591
		end
		t1588.fhb = true
		t1588.imdd = 0
		t1588.duih = false
		t1588.rsd = 0
		t1588.umoa = false
		t1588.ibfc = false
		t1588.bfht = 0.3
		t1588.pfh = false
		t1588.pfht = 0.15
		t1588.after = 0
		t1588.dp = false
		t1588.imb = false
		t1588.phd = false
		t1588.smn = false
		t1588.phds = 0
		t1588.iae = false
		t1588.ha = true
		t1588.smod = "EnforcerPullHuman"
		t1588.imxd = 129
		t1588.drl = true
		t1588.nvfb = false
		t1588.aatk = false
		t1588.tag = v195
		t1049["rbxassetid://7271659917"] = t1588
		end
		do
		local t1592 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2311 = table.create(1)
		do
		local t1593 = { _type = v193, name = "1" }
		local t1594 = { Y = 20, X = 15, Z = 19 }
		t1593.hitbox = t1594
		t1593.when = 500
		t1593.ihbc = false
		v2311[1] = t1593
		end
		t1592.actions = v2311
		t1592.ndfb = true
		t1592.nbfb = false
		t1592._id = "rbxassetid://129434390222986"
		t1592.mat = 2000
		t1592.rpue = false
		t1592.srpn = false
		t1592.punishable = 0
		t1592.name = "TitusGrab"
		do
		local t1595 = { Y = 0, X = 0, Z = 0 }
		t1592.hitbox = t1595
		end
		t1592.fhb = true
		t1592.imdd = 0
		t1592.duih = false
		t1592.rsd = 0
		t1592.umoa = false
		t1592.ibfc = false
		t1592.bfht = 0.3
		t1592.pfh = false
		t1592.pfht = 0.15
		t1592.after = 0
		t1592.dp = false
		t1592.imb = false
		t1592.phd = false
		t1592.smn = false
		t1592.phds = 0
		t1592.iae = false
		t1592.ha = true
		t1592.smod = v194
		t1592.imxd = 107
		t1592.drl = true
		t1592.nvfb = false
		t1592.aatk = false
		t1592.tag = v195
		t1049["rbxassetid://129434390222986"] = t1592
		end
		do
		local t1596 = { rpd = 0, hso = 10, ieae = false, iapf = false }
		local v2312 = table.create(1)
		do
		local t1597 = { _type = v193, name = "Release" }
		local t1598 = { Y = 15, X = 15, Z = 15 }
		t1597.hitbox = t1598
		t1597.when = 500
		t1597.ihbc = false
		v2312[1] = t1597
		end
		t1596.actions = v2312
		t1596.ndfb = false
		t1596.nbfb = true
		t1596._id = "rbxassetid://8085349676"
		t1596.mat = 2000
		t1596.rpue = false
		t1596.srpn = false
		t1596.punishable = 0
		t1596.name = "StrongLeft"
		do
		local t1599 = { Y = 16, X = 16, Z = 16 }
		t1596.hitbox = t1599
		end
		t1596.fhb = true
		t1596.imdd = 0
		t1596.duih = false
		t1596.rsd = 0
		t1596.umoa = true
		t1596.ibfc = false
		t1596.bfht = 0
		t1596.pfh = false
		t1596.pfht = 0.15
		t1596.after = 0
		t1596.dp = false
		t1596.imb = false
		t1596.phd = false
		t1596.smn = false
		t1596.phds = 0
		t1596.iae = false
		t1596.ha = false
		t1596.smod = "StrongLeft"
		t1596.imxd = 420
		t1596.drl = true
		t1596.nvfb = false
		t1596.aatk = false
		t1596.tag = "Mantra"
		t1049["rbxassetid://8085349676"] = t1596
		end
		do
		local t1600 = {
			rpd = 0,
			hso = 0,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://5750353585",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "FlameGrab"
		}
		do
		local t1601 = { Y = 20, X = 20, Z = 20 }
		t1600.hitbox = t1601
		end
		t1600.fhb = false
		t1600.imdd = 0
		t1600.duih = false
		t1600.rsd = 0
		t1600.umoa = true
		t1600.ibfc = false
		t1600.bfht = 0.3
		t1600.pfh = false
		t1600.pfht = 0.15
		t1600.after = 0
		t1600.dp = false
		t1600.imb = false
		t1600.phd = false
		t1600.smn = false
		t1600.phds = 0
		t1600.iae = true
		t1600.ha = false
		t1600.smod = "FlameGrab"
		t1600.imxd = 102
		t1600.drl = true
		t1600.nvfb = false
		t1600.aatk = false
		t1600.tag = "Mantra"
		t1049["rbxassetid://5750353585"] = t1600
		end
		do
		local t1602 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2313 = table.create(1)
		do
		local t1603 = { _type = v193, name = "1" }
		local t1604 = { Y = 10, X = 12, Z = 15 }
		t1603.hitbox = t1604
		t1603.when = 275
		t1603.ihbc = false
		v2313[1] = t1603
		end
		t1602.actions = v2313
		t1602.ndfb = false
		t1602.nbfb = false
		t1602._id = "rbxassetid://11186654931"
		t1602.mat = 2000
		t1602.rpue = false
		t1602.srpn = false
		t1602.punishable = 0
		t1602.name = "TollM1_2"
		do
		local t1605 = { Y = 0, X = 0, Z = 0 }
		t1602.hitbox = t1605
		end
		t1602.fhb = false
		t1602.imdd = 0
		t1602.duih = false
		t1602.rsd = 0
		t1602.umoa = true
		t1602.ibfc = false
		t1602.bfht = 0.6
		t1602.pfh = false
		t1602.pfht = 0.2500000298023224
		t1602.after = 0
		t1602.dp = true
		t1602.imb = false
		t1602.phd = true
		t1602.smn = false
		t1602.phds = 0.2500000298023224
		t1602.iae = false
		t1602.ha = false
		t1602.smod = "WeaponTest"
		t1602.imxd = 72
		t1602.drl = true
		t1602.nvfb = true
		t1602.aatk = false
		t1602.tag = "M1"
		t1049["rbxassetid://11186654931"] = t1602
		end
		do
		local t1606 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2314 = table.create(1)
		do
		local t1607 = { _type = v193, name = "1" }
		local t1608 = { Y = 16, X = 16, Z = 16 }
		t1607.hitbox = t1608
		t1607.when = 533
		t1607.ihbc = false
		v2314[1] = t1607
		end
		t1606.actions = v2314
		t1606.ndfb = false
		t1606.nbfb = false
		t1606._id = "rbxassetid://138417702895229"
		t1606.mat = 2000
		t1606.rpue = false
		t1606.srpn = false
		t1606.punishable = 0
		t1606.name = "1_GenericTwinblade1"
		do
		local t1609 = { Y = 0, X = 0, Z = 0 }
		t1606.hitbox = t1609
		end
		t1606.fhb = false
		t1606.imdd = 0
		t1606.duih = false
		t1606.rsd = 0
		t1606.umoa = true
		t1606.ibfc = false
		t1606.bfht = 0.3
		t1606.pfh = true
		t1606.pfht = 0.5000000596046448
		t1606.after = 0
		t1606.dp = false
		t1606.imb = false
		t1606.phd = false
		t1606.smn = false
		t1606.phds = 0.6
		t1606.iae = false
		t1606.ha = false
		t1606.smod = "WeaponTest"
		t1606.imxd = 72
		t1606.drl = true
		t1606.nvfb = true
		t1606.aatk = false
		t1606.tag = "M1"
		t1049["rbxassetid://138417702895229"] = t1606
		end
		do
		local t1610 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6063195211",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericNavae3"
		}
		do
		local t1611 = { Y = 0, X = 0, Z = 0 }
		t1610.hitbox = t1611
		end
		t1610.fhb = false
		t1610.imdd = 0
		t1610.duih = false
		t1610.rsd = 0
		t1610.umoa = true
		t1610.ibfc = false
		t1610.bfht = 0.3
		t1610.pfh = true
		t1610.pfht = 0.5000000596046448
		t1610.after = 0
		t1610.dp = false
		t1610.imb = false
		t1610.phd = false
		t1610.smn = false
		t1610.phds = 0.6
		t1610.iae = false
		t1610.ha = false
		t1610.smod = "WeaponTest"
		t1610.imxd = 72
		t1610.drl = true
		t1610.nvfb = true
		t1610.aatk = false
		t1610.tag = "M1"
		t1049["rbxassetid://6063195211"] = t1610
		end
		do
		local t1612 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2315 = table.create(1)
		do
		local t1613 = { _type = v193, name = "1" }
		local t1614 = { Y = 9, X = 10, Z = 14 }
		t1613.hitbox = t1614
		t1613.when = 250
		t1613.ihbc = false
		v2315[1] = t1613
		end
		t1612.actions = v2315
		t1612.ndfb = false
		t1612.nbfb = false
		t1612._id = "rbxassetid://94626092299428"
		t1612.mat = 2000
		t1612.rpue = false
		t1612.srpn = false
		t1612.punishable = 0
		t1612.name = "SpectralM1_1"
		do
		local t1615 = { Y = 0, X = 0, Z = 0 }
		t1612.hitbox = t1615
		end
		t1612.fhb = false
		t1612.imdd = 0
		t1612.duih = false
		t1612.rsd = 0
		t1612.umoa = true
		t1612.ibfc = false
		t1612.bfht = 0.6
		t1612.pfh = false
		t1612.pfht = 0.2500000298023224
		t1612.after = 0
		t1612.dp = true
		t1612.imb = false
		t1612.phd = true
		t1612.smn = false
		t1612.phds = 0.6
		t1612.iae = false
		t1612.ha = false
		t1612.smod = "WeaponTest"
		t1612.imxd = 72
		t1612.drl = true
		t1612.nvfb = true
		t1612.aatk = false
		t1612.tag = "M1"
		t1049["rbxassetid://94626092299428"] = t1612
		end
		do
		local t1616 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2316 = table.create(1)
		do
		local t1617 = { _type = "Jump", name = "1" }
		local t1618 = { Y = 100, X = 104, Z = 100 }
		t1617.hitbox = t1618
		t1617.when = 2550
		t1617.ihbc = false
		v2316[1] = t1617
		end
		t1616.actions = v2316
		t1616.ndfb = false
		t1616.nbfb = false
		t1616._id = "rbxassetid://118860349069324"
		t1616.mat = 2000
		t1616.rpue = false
		t1616.srpn = false
		t1616.punishable = 0
		t1616.name = "Ice Champion Dash Slam"
		do
		local t1619 = { Y = 0, X = 0, Z = 0 }
		t1616.hitbox = t1619
		end
		t1616.fhb = true
		t1616.imdd = 0
		t1616.duih = false
		t1616.rsd = 0
		t1616.umoa = false
		t1616.ibfc = false
		t1616.bfht = 0.3
		t1616.pfh = false
		t1616.pfht = 0.15
		t1616.after = 0
		t1616.dp = false
		t1616.imb = false
		t1616.phd = false
		t1616.smn = false
		t1616.phds = 0
		t1616.iae = false
		t1616.ha = true
		t1616.smod = v194
		t1616.imxd = 1002
		t1616.drl = true
		t1616.nvfb = false
		t1616.aatk = false
		t1616.tag = v195
		t1049["rbxassetid://118860349069324"] = t1616
		end
		do
		local t1620 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2317 = table.create(2)
		do
		local t1621 = { _type = v193, name = "1" }
		local t1622 = { Y = 20, X = 20, Z = 20 }
		t1621.hitbox = t1622
		t1621.when = 400
		t1621.ihbc = false
		local t1623 = { _type = v193, name = "2" }
		local t1624 = { Y = 32, X = 32, Z = 32 }
		t1623.hitbox = t1624
		t1623.when = 600
		t1623.ihbc = false
		v2317[1] = t1621
		end
		v2317[2] = t1623
		t1620.actions = v2317
		t1620.ndfb = false
		t1620.nbfb = true
		t1620._id = "rbxassetid://9893133020"
		t1620.mat = 2000
		t1620.rpue = false
		t1620.srpn = false
		t1620.punishable = 0
		t1620.name = "RailbladeCritAerial"
		do
		local t1625 = { Y = 40, X = 25, Z = 40 }
		t1620.hitbox = t1625
		end
		t1620.fhb = false
		t1620.imdd = 0
		t1620.duih = true
		t1620.rsd = 0
		t1620.umoa = false
		t1620.ibfc = false
		t1620.bfht = 0.3
		t1620.pfh = false
		t1620.pfht = 0.15
		t1620.after = 0
		t1620.dp = false
		t1620.imb = false
		t1620.phd = false
		t1620.smn = false
		t1620.phds = 0
		t1620.iae = false
		t1620.ha = true
		t1620.smod = "RailbladeAerialCrit"
		t1620.imxd = 120
		t1620.drl = true
		t1620.nvfb = false
		t1620.aatk = false
		t1620.tag = "Critical"
		t1049["rbxassetid://9893133020"] = t1620
		end
		do
		local t1626 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://15309554958",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "FlameBallista"
		}
		do
		local t1627 = { Y = 0, X = 0, Z = 0 }
		t1626.hitbox = t1627
		end
		t1626.fhb = false
		t1626.imdd = 0
		t1626.duih = false
		t1626.rsd = 0
		t1626.umoa = true
		t1626.ibfc = false
		t1626.bfht = 0.3
		t1626.pfh = false
		t1626.pfht = 0.15
		t1626.after = 0
		t1626.dp = false
		t1626.imb = false
		t1626.phd = false
		t1626.smn = false
		t1626.phds = 0
		t1626.iae = true
		t1626.ha = false
		t1626.smod = "FlameBallista"
		t1626.imxd = 107
		t1626.drl = true
		t1626.nvfb = false
		t1626.aatk = false
		t1626.tag = "Mantra"
		t1049["rbxassetid://15309554958"] = t1626
		end
		do
		local t1628 = {
			rpd = 0,
			hso = 0,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://14953939237",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "MetalBall"
		}
		do
		local t1629 = { Y = 18, X = 18, Z = 18 }
		t1628.hitbox = t1629
		end
		t1628.fhb = true
		t1628.imdd = 0
		t1628.duih = false
		t1628.rsd = 0
		t1628.umoa = true
		t1628.ibfc = false
		t1628.bfht = 0.3
		t1628.pfh = false
		t1628.pfht = 0.15
		t1628.after = 0
		t1628.dp = false
		t1628.imb = false
		t1628.phd = false
		t1628.smn = false
		t1628.phds = 0
		t1628.iae = true
		t1628.ha = false
		t1628.smod = "MetalBall"
		t1628.imxd = 129
		t1628.drl = true
		t1628.nvfb = false
		t1628.aatk = false
		t1628.tag = "Mantra"
		t1049["rbxassetid://14953939237"] = t1628
		end
		do
		local t1630 = {
			rpd = 0,
			hso = 6,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8226933122",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "CroccoTripleBite"
		}
		do
		local t1631 = { Y = 0, X = 0, Z = 0 }
		t1630.hitbox = t1631
		end
		t1630.fhb = true
		t1630.imdd = 0
		t1630.duih = false
		t1630.rsd = 0
		t1630.umoa = true
		t1630.ibfc = false
		t1630.bfht = 0.3
		t1630.pfh = false
		t1630.pfht = 0.15
		t1630.after = 0
		t1630.dp = false
		t1630.imb = false
		t1630.phd = false
		t1630.smn = false
		t1630.phds = 0
		t1630.iae = false
		t1630.ha = true
		t1630.smod = "CroccoTripleBite"
		t1630.imxd = 107
		t1630.drl = true
		t1630.nvfb = false
		t1630.aatk = false
		t1630.tag = v195
		t1049["rbxassetid://8226933122"] = t1630
		end
		do
		local t1632 = { rpd = 0, hso = 4, ieae = false, iapf = false }
		local v2318 = table.create(1)
		do
		local t1633 = { _type = v193, name = "Release" }
		local t1634 = { Y = 21, X = 14, Z = 19 }
		t1633.hitbox = t1634
		t1633.when = 550
		t1633.ihbc = false
		v2318[1] = t1633
		end
		t1632.actions = v2318
		t1632.ndfb = false
		t1632.nbfb = false
		t1632._id = "rbxassetid://18585956004"
		t1632.mat = 2000
		t1632.rpue = false
		t1632.srpn = false
		t1632.punishable = 0
		t1632.name = "Restrain_2"
		do
		local t1635 = { Y = 0, X = 0, Z = 0 }
		t1632.hitbox = t1635
		end
		t1632.fhb = true
		t1632.imdd = 0
		t1632.duih = false
		t1632.rsd = 0
		t1632.umoa = false
		t1632.ibfc = false
		t1632.bfht = 0.3
		t1632.pfh = false
		t1632.pfht = 0.15
		t1632.after = 0
		t1632.dp = false
		t1632.imb = false
		t1632.phd = false
		t1632.smn = false
		t1632.phds = 0
		t1632.iae = false
		t1632.ha = false
		t1632.smod = v194
		t1632.imxd = 161
		t1632.drl = true
		t1632.nvfb = false
		t1632.aatk = false
		t1632.tag = "Mantra"
		t1049["rbxassetid://18585956004"] = t1632
		end
		do
		local t1636 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2319 = table.create(1)
		do
		local t1637 = { _type = v193, name = "1" }
		local t1638 = { Y = 31, X = 20, Z = 20 }
		t1637.hitbox = t1638
		t1637.when = 725
		t1637.ihbc = false
		v2319[1] = t1637
		end
		t1636.actions = v2319
		t1636.ndfb = false
		t1636.nbfb = false
		t1636._id = "rbxassetid://133310040571072"
		t1636.mat = 2000
		t1636.rpue = false
		t1636.srpn = false
		t1636.punishable = 0
		t1636.name = "Heartwing"
		do
		local t1639 = { Y = 0, X = 0, Z = 0 }
		t1636.hitbox = t1639
		end
		t1636.fhb = true
		t1636.imdd = 0
		t1636.duih = false
		t1636.rsd = 0
		t1636.umoa = false
		t1636.ibfc = false
		t1636.bfht = 0.3
		t1636.pfh = false
		t1636.pfht = 0.15
		t1636.after = 0
		t1636.dp = false
		t1636.imb = false
		t1636.phd = false
		t1636.smn = false
		t1636.phds = 0
		t1636.iae = false
		t1636.ha = false
		t1636.smod = v194
		t1636.imxd = 72
		t1636.drl = true
		t1636.nvfb = false
		t1636.aatk = false
		t1636.tag = "M1"
		t1049["rbxassetid://133310040571072"] = t1636
		end
		do
		local t1640 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2320 = table.create(1)
		do
		local t1641 = { _type = "Dodge", name = "Release" }
		local t1642 = { Y = 37, X = 42, Z = 72 }
		t1641.hitbox = t1642
		t1641.when = 900
		t1641.ihbc = false
		v2320[1] = t1641
		end
		t1640.actions = v2320
		t1640.ndfb = false
		t1640.nbfb = false
		t1640._id = "rbxassetid://111024000122473"
		t1640.mat = 2000
		t1640.rpue = false
		t1640.srpn = false
		t1640.punishable = 0
		t1640.name = "StoneKnightPunch"
		do
		local t1643 = { Y = 0, X = 0, Z = 0 }
		t1640.hitbox = t1643
		end
		t1640.fhb = true
		t1640.imdd = 0
		t1640.duih = false
		t1640.rsd = 0
		t1640.umoa = false
		t1640.ibfc = false
		t1640.bfht = 0.3
		t1640.pfh = false
		t1640.pfht = 0.15
		t1640.after = 0
		t1640.dp = false
		t1640.imb = false
		t1640.phd = false
		t1640.smn = false
		t1640.phds = 0
		t1640.iae = false
		t1640.ha = true
		t1640.smod = v194
		t1640.imxd = 96
		t1640.drl = true
		t1640.nvfb = false
		t1640.aatk = false
		t1640.tag = v195
		t1049["rbxassetid://111024000122473"] = t1640
		end
		do
		local t1644 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://82342705344145",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericTwinbladeRunning"
		}
		do
		local t1645 = { Y = 0, X = 0, Z = 0 }
		t1644.hitbox = t1645
		end
		t1644.fhb = true
		t1644.imdd = 0
		t1644.duih = false
		t1644.rsd = 0
		t1644.umoa = true
		t1644.ibfc = false
		t1644.bfht = 0.3
		t1644.pfh = true
		t1644.pfht = 0.15
		t1644.after = 0
		t1644.dp = false
		t1644.imb = false
		t1644.phd = false
		t1644.smn = false
		t1644.phds = 0
		t1644.iae = false
		t1644.ha = false
		t1644.smod = "WeaponRunningAttackTest"
		t1644.imxd = 72
		t1644.drl = true
		t1644.nvfb = true
		t1644.aatk = false
		t1644.tag = "M1"
		t1049["rbxassetid://82342705344145"] = t1644
		end
		do
		local t1646 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2321 = table.create(1)
		do
		local t1647 = { _type = v193, name = "1" }
		local t1648 = { Y = 9, X = 14, Z = 16 }
		t1647.hitbox = t1648
		t1647.when = 400
		t1647.ihbc = false
		v2321[1] = t1647
		end
		t1646.actions = v2321
		t1646.ndfb = false
		t1646.nbfb = false
		t1646._id = "rbxassetid://134961845162650"
		t1646.mat = 2000
		t1646.rpue = false
		t1646.srpn = false
		t1646.punishable = 0
		t1646.name = "StonesparkHeavy"
		do
		local t1649 = { Y = 0, X = 0, Z = 0 }
		t1646.hitbox = t1649
		end
		t1646.fhb = true
		t1646.imdd = 0
		t1646.duih = false
		t1646.rsd = 0
		t1646.umoa = false
		t1646.ibfc = false
		t1646.bfht = 0.3
		t1646.pfh = false
		t1646.pfht = 0.15
		t1646.after = 0
		t1646.dp = false
		t1646.imb = false
		t1646.phd = false
		t1646.smn = false
		t1646.phds = 0
		t1646.iae = false
		t1646.ha = false
		t1646.smod = v194
		t1646.imxd = 43
		t1646.drl = true
		t1646.nvfb = false
		t1646.aatk = false
		t1646.tag = v195
		t1049["rbxassetid://134961845162650"] = t1646
		end
		do
		local t1650 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2322 = table.create(1)
		do
		local t1651 = { _type = v193, name = "1" }
		local t1652 = { Y = 41, X = 25, Z = 41 }
		t1651.hitbox = t1652
		t1651.when = 600
		t1651.ihbc = false
		v2322[1] = t1651
		end
		t1650.actions = v2322
		t1650.ndfb = false
		t1650.nbfb = false
		t1650._id = "rbxassetid://7003448248"
		t1650.mat = 2000
		t1650.rpue = false
		t1650.srpn = false
		t1650.punishable = 0
		t1650.name = "CrazyGS"
		do
		local t1653 = { Y = 0, X = 0, Z = 0 }
		t1650.hitbox = t1653
		end
		t1650.fhb = false
		t1650.imdd = 0
		t1650.duih = false
		t1650.rsd = 0
		t1650.umoa = false
		t1650.ibfc = false
		t1650.bfht = 0.3
		t1650.pfh = false
		t1650.pfht = 0.15
		t1650.after = 0
		t1650.dp = false
		t1650.imb = false
		t1650.phd = false
		t1650.smn = false
		t1650.phds = 0
		t1650.iae = false
		t1650.ha = false
		t1650.smod = v194
		t1650.imxd = 86
		t1650.drl = true
		t1650.nvfb = false
		t1650.aatk = false
		t1650.tag = v195
		t1049["rbxassetid://7003448248"] = t1650
		end
		do
		local t1654 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2323 = table.create(1)
		do
		local t1655 = { _type = v193, name = "1" }
		local t1656 = { Y = 72, X = 72, Z = 72 }
		t1655.hitbox = t1656
		t1655.when = 870
		t1655.ihbc = false
		v2323[1] = t1655
		end
		t1654.actions = v2323
		t1654.ndfb = false
		t1654.nbfb = false
		t1654._id = "rbxassetid://106034159367447"
		t1654.mat = 2000
		t1654.rpue = false
		t1654.srpn = false
		t1654.punishable = 0
		t1654.name = "BloodtideRitualEnd"
		do
		local t1657 = { Y = 0, X = 0, Z = 0 }
		t1654.hitbox = t1657
		end
		t1654.fhb = false
		t1654.imdd = 0
		t1654.duih = false
		t1654.rsd = 0
		t1654.umoa = false
		t1654.ibfc = false
		t1654.bfht = 0.3
		t1654.pfh = false
		t1654.pfht = 0.15
		t1654.after = 0
		t1654.dp = false
		t1654.imb = false
		t1654.phd = false
		t1654.smn = false
		t1654.phds = 0
		t1654.iae = true
		t1654.ha = false
		t1654.smod = v194
		t1654.imxd = 118
		t1654.drl = true
		t1654.nvfb = false
		t1654.aatk = false
		t1654.tag = "Mantra"
		t1049["rbxassetid://106034159367447"] = t1654
		end
		do
		local t1658 = { rpd = 0, hso = -10, ieae = false, iapf = false }
		local v2324 = table.create(1)
		do
		local t1659 = { _type = v193, name = "Release" }
		local t1660 = { Y = 25, X = 34, Z = 34 }
		t1659.hitbox = t1660
		t1659.when = 650
		t1659.ihbc = false
		v2324[1] = t1659
		end
		t1658.actions = v2324
		t1658.ndfb = false
		t1658.nbfb = true
		t1658._id = "rbxassetid://17292769123"
		t1658.mat = 2000
		t1658.rpue = false
		t1658.srpn = false
		t1658.punishable = 0
		t1658.name = "WardensBladeCrit"
		do
		local t1661 = { Y = 0, X = 0, Z = 0 }
		t1658.hitbox = t1661
		end
		t1658.fhb = false
		t1658.imdd = 0
		t1658.duih = false
		t1658.rsd = 0
		t1658.umoa = false
		t1658.ibfc = false
		t1658.bfht = 0.3
		t1658.pfh = false
		t1658.pfht = 0.15
		t1658.after = 0
		t1658.dp = false
		t1658.imb = false
		t1658.phd = false
		t1658.smn = false
		t1658.phds = 0
		t1658.iae = false
		t1658.ha = true
		t1658.smod = v194
		t1658.imxd = 86
		t1658.drl = true
		t1658.nvfb = false
		t1658.aatk = false
		t1658.tag = "Critical"
		t1049["rbxassetid://17292769123"] = t1658
		end
		do
		local t1662 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2325 = table.create(1)
		do
		local t1663 = { _type = "Jump", name = "1" }
		local t1664 = { Y = 46, X = 43, Z = 43 }
		t1663.hitbox = t1664
		t1663.when = 600
		t1663.ihbc = false
		v2325[1] = t1663
		end
		t1662.actions = v2325
		t1662.ndfb = false
		t1662.nbfb = false
		t1662._id = "rbxassetid://9681472252"
		t1662.mat = 2000
		t1662.rpue = false
		t1662.srpn = false
		t1662.punishable = 0
		t1662.name = "BoneBoyLeapAttack"
		do
		local t1665 = { Y = 0, X = 0, Z = 0 }
		t1662.hitbox = t1665
		end
		t1662.fhb = false
		t1662.imdd = 0
		t1662.duih = false
		t1662.rsd = 0
		t1662.umoa = false
		t1662.ibfc = false
		t1662.bfht = 0.3
		t1662.pfh = false
		t1662.pfht = 0.15
		t1662.after = 0
		t1662.dp = false
		t1662.imb = false
		t1662.phd = false
		t1662.smn = false
		t1662.phds = 0
		t1662.iae = false
		t1662.ha = false
		t1662.smod = "BoneBoyLeap"
		t1662.imxd = 64
		t1662.drl = true
		t1662.nvfb = false
		t1662.aatk = true
		t1662.tag = v195
		t1049["rbxassetid://9681472252"] = t1662
		end
		do
		local t1666 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2326 = table.create(1)
		do
		local t1667 = { _type = "Dodge", name = "Release" }
		local t1668 = { Y = 100, X = 99, Z = 100 }
		t1667.hitbox = t1668
		t1667.when = 400
		t1667.ihbc = false
		v2326[1] = t1667
		end
		t1666.actions = v2326
		t1666.ndfb = false
		t1666.nbfb = false
		t1666._id = "rbxassetid://9903304018"
		t1666.mat = 2000
		t1666.rpue = false
		t1666.srpn = false
		t1666.punishable = 0
		t1666.name = "SharkoGrab"
		do
		local t1669 = { Y = 0, X = 0, Z = 0 }
		t1666.hitbox = t1669
		end
		t1666.fhb = true
		t1666.imdd = 0
		t1666.duih = false
		t1666.rsd = 0
		t1666.umoa = false
		t1666.ibfc = false
		t1666.bfht = 0.3
		t1666.pfh = false
		t1666.pfht = 0.15
		t1666.after = 0
		t1666.dp = false
		t1666.imb = false
		t1666.phd = false
		t1666.smn = false
		t1666.phds = 0
		t1666.iae = false
		t1666.ha = true
		t1666.smod = v194
		t1666.imxd = 129
		t1666.drl = true
		t1666.nvfb = false
		t1666.aatk = false
		t1666.tag = v195
		t1049["rbxassetid://9903304018"] = t1666
		end
		do
		local t1670 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2327 = table.create(1)
		do
		local t1671 = { _type = v193, name = "1" }
		local t1672 = { Y = 14, X = 14, Z = 15 }
		t1671.hitbox = t1672
		t1671.when = 450
		t1671.ihbc = false
		v2327[1] = t1671
		end
		t1670.actions = v2327
		t1670.ndfb = false
		t1670.nbfb = false
		t1670._id = "rbxassetid://12496646061"
		t1670.mat = 2000
		t1670.rpue = false
		t1670.srpn = false
		t1670.punishable = 0
		t1670.name = "MaliceRunning"
		do
		local t1673 = { Y = 14, X = 14, Z = 18 }
		t1670.hitbox = t1673
		end
		t1670.fhb = true
		t1670.imdd = 0
		t1670.duih = false
		t1670.rsd = 0
		t1670.umoa = true
		t1670.ibfc = false
		t1670.bfht = 0.3
		t1670.pfh = true
		t1670.pfht = 0.15
		t1670.after = 0
		t1670.dp = false
		t1670.imb = false
		t1670.phd = false
		t1670.smn = false
		t1670.phds = 0
		t1670.iae = false
		t1670.ha = false
		t1670.smod = "WeaponRunningAttackTest"
		t1670.imxd = 72
		t1670.drl = true
		t1670.nvfb = true
		t1670.aatk = false
		t1670.tag = "M1"
		t1049["rbxassetid://12496646061"] = t1670
		end
		do
		local t1674 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2328 = table.create(1)
		do
		local t1675 = { _type = "Dodge", name = "1" }
		local t1676 = { Y = 15, X = 15, Z = 15 }
		t1675.hitbox = t1676
		t1675.when = 300
		t1675.ihbc = false
		v2328[1] = t1675
		end
		t1674.actions = v2328
		t1674.ndfb = false
		t1674.nbfb = false
		t1674._id = "rbxassetid://87962259614393"
		t1674.mat = 2000
		t1674.rpue = false
		t1674.srpn = false
		t1674.punishable = 0
		t1674.name = "ParalyticDust"
		do
		local t1677 = { Y = 0, X = 0, Z = 0 }
		t1674.hitbox = t1677
		end
		t1674.fhb = true
		t1674.imdd = 0
		t1674.duih = false
		t1674.rsd = 0
		t1674.umoa = false
		t1674.ibfc = false
		t1674.bfht = 0.3
		t1674.pfh = false
		t1674.pfht = 0.15
		t1674.after = 0
		t1674.dp = false
		t1674.imb = false
		t1674.phd = false
		t1674.smn = false
		t1674.phds = 0
		t1674.iae = false
		t1674.ha = false
		t1674.smod = v194
		t1674.imxd = 53
		t1674.drl = true
		t1674.nvfb = false
		t1674.aatk = false
		t1674.tag = v195
		t1049["rbxassetid://87962259614393"] = t1674
		end
		do
		local t1678 = { rpd = 0, hso = 25, ieae = false, iapf = false }
		local v2329 = table.create(2)
		do
		local t1679 = { _type = v193, name = "1" }
		local t1680 = { Y = 151, X = 107, Z = 100 }
		t1679.hitbox = t1680
		t1679.when = 900
		t1679.ihbc = false
		local t1681 = { _type = v193, name = "2" }
		local t1682 = { Y = 151, X = 109, Z = 104 }
		t1681.hitbox = t1682
		t1681.when = 1900
		t1681.ihbc = false
		v2329[1] = t1679
		end
		v2329[2] = t1681
		t1678.actions = v2329
		t1678.ndfb = false
		t1678.nbfb = false
		t1678._id = "rbxassetid://18966790283"
		t1678.mat = 2000
		t1678.rpue = false
		t1678.srpn = false
		t1678.punishable = 0
		t1678.name = "ENMITYRIGHLEFT"
		do
		local t1683 = { Y = 0, X = 0, Z = 0 }
		t1678.hitbox = t1683
		end
		t1678.fhb = true
		t1678.imdd = 0
		t1678.duih = false
		t1678.rsd = 0
		t1678.umoa = false
		t1678.ibfc = false
		t1678.bfht = 0.3
		t1678.pfh = false
		t1678.pfht = 0.15
		t1678.after = 0
		t1678.dp = false
		t1678.imb = false
		t1678.phd = false
		t1678.smn = false
		t1678.phds = 0
		t1678.iae = false
		t1678.ha = true
		t1678.smod = v194
		t1678.imxd = 409
		t1678.drl = true
		t1678.nvfb = false
		t1678.aatk = false
		t1678.tag = v195
		t1049["rbxassetid://18966790283"] = t1678
		end
		do
		local t1684 = { rpd = 0, hso = 7, ieae = false, iapf = false }
		local v2330 = table.create(1)
		do
		local t1685 = { _type = v193, name = "1" }
		local t1686 = { Y = 15, X = 21, Z = 29 }
		t1685.hitbox = t1686
		t1685.when = 50
		t1685.ihbc = false
		v2330[1] = t1685
		end
		t1684.actions = v2330
		t1684.ndfb = false
		t1684.nbfb = true
		t1684._id = "rbxassetid://18443883458"
		t1684.mat = 2000
		t1684.rpue = false
		t1684.srpn = false
		t1684.punishable = 0
		t1684.name = "KanaboCrit"
		do
		local t1687 = { Y = 0, X = 0, Z = 0 }
		t1684.hitbox = t1687
		end
		t1684.fhb = true
		t1684.imdd = 0
		t1684.duih = false
		t1684.rsd = 0
		t1684.umoa = false
		t1684.ibfc = false
		t1684.bfht = 0.3
		t1684.pfh = false
		t1684.pfht = 0.15
		t1684.after = 0
		t1684.dp = false
		t1684.imb = false
		t1684.phd = false
		t1684.smn = false
		t1684.phds = 0
		t1684.iae = false
		t1684.ha = true
		t1684.smod = v194
		t1684.imxd = 64
		t1684.drl = true
		t1684.nvfb = false
		t1684.aatk = false
		t1684.tag = "Critical"
		t1049["rbxassetid://18443883458"] = t1684
		end
		do
		local t1688 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2331 = table.create(1)
		do
		local t1689 = { _type = v193, name = "Release" }
		local t1690 = { Y = 40, X = 18, Z = 25 }
		t1689.hitbox = t1690
		t1689.when = 450
		t1689.ihbc = false
		v2331[1] = t1689
		end
		t1688.actions = v2331
		t1688.ndfb = false
		t1688.nbfb = false
		t1688._id = "rbxassetid://129800120542781"
		t1688.mat = 2000
		t1688.rpue = false
		t1688.srpn = false
		t1688.punishable = 0
		t1688.name = "GolemDoubleSlamNew"
		do
		local t1691 = { Y = 0, X = 0, Z = 0 }
		t1688.hitbox = t1691
		end
		t1688.fhb = true
		t1688.imdd = 0
		t1688.duih = false
		t1688.rsd = 0
		t1688.umoa = false
		t1688.ibfc = false
		t1688.bfht = 0.3
		t1688.pfh = false
		t1688.pfht = 0.15
		t1688.after = 0
		t1688.dp = false
		t1688.imb = false
		t1688.phd = false
		t1688.smn = false
		t1688.phds = 0
		t1688.iae = false
		t1688.ha = true
		t1688.smod = v194
		t1688.imxd = 43
		t1688.drl = true
		t1688.nvfb = false
		t1688.aatk = false
		t1688.tag = v195
		t1049["rbxassetid://129800120542781"] = t1688
		end
		do
		local t1692 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2332 = table.create(1)
		do
		local t1693 = { _type = v193, name = "1" }
		local t1694 = { Y = 31, X = 31, Z = 31 }
		t1693.hitbox = t1694
		t1693.when = 0
		t1693.ihbc = false
		v2332[1] = t1693
		end
		t1692.actions = v2332
		t1692.ndfb = false
		t1692.nbfb = false
		t1692._id = "rbxassetid://5968796999"
		t1692.mat = 2000
		t1692.rpue = false
		t1692.srpn = false
		t1692.punishable = 0
		t1692.name = "LightningStreamWindup"
		do
		local t1695 = { Y = 0, X = 0, Z = 0 }
		t1692.hitbox = t1695
		end
		t1692.fhb = false
		t1692.imdd = 0
		t1692.duih = false
		t1692.rsd = 0
		t1692.umoa = true
		t1692.ibfc = false
		t1692.bfht = 0.3
		t1692.pfh = false
		t1692.pfht = 0.15
		t1692.after = 0
		t1692.dp = false
		t1692.imb = false
		t1692.phd = false
		t1692.smn = false
		t1692.phds = 0
		t1692.iae = true
		t1692.ha = false
		t1692.smod = "LightningStream"
		t1692.imxd = 301
		t1692.drl = true
		t1692.nvfb = false
		t1692.aatk = false
		t1692.tag = "Mantra"
		t1049["rbxassetid://5968796999"] = t1692
		end
		do
		local t1696 = { rpd = 150, hso = 0, ieae = true, iapf = false }
		local v2333 = table.create(1)
		do
		local t1697 = { _type = v193, name = "1" }
		local t1698 = { Y = 29, X = 29, Z = 29 }
		t1697.hitbox = t1698
		t1697.when = 450
		t1697.ihbc = false
		v2333[1] = t1697
		end
		t1696.actions = v2333
		t1696.ndfb = false
		t1696.nbfb = false
		t1696._id = "rbxassetid://5968282214"
		t1696.mat = 2000
		t1696.rpue = true
		t1696.srpn = false
		t1696.punishable = 0
		t1696.name = "LightningAssault"
		do
		local t1699 = { Y = 30, X = 30, Z = 30 }
		t1696.hitbox = t1699
		end
		t1696.fhb = false
		t1696.imdd = 0
		t1696.duih = true
		t1696.rsd = 500
		t1696.umoa = true
		t1696.ibfc = false
		t1696.bfht = 0.3
		t1696.pfh = false
		t1696.pfht = 0.15
		t1696.after = 0
		t1696.dp = false
		t1696.imb = false
		t1696.phd = false
		t1696.smn = false
		t1696.phds = 0
		t1696.iae = true
		t1696.ha = false
		t1696.smod = "LightningAssault"
		t1696.imxd = 100
		t1696.drl = true
		t1696.nvfb = false
		t1696.aatk = false
		t1696.tag = "Mantra"
		t1049["rbxassetid://5968282214"] = t1696
		end
		do
		local t1700 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2334 = table.create(2)
		do
		local t1701 = { _type = v193, name = "1" }
		local t1702 = { Y = 14, X = 20, Z = 15 }
		t1701.hitbox = t1702
		t1701.when = 1250
		t1701.ihbc = false
		local t1703 = { _type = v193, name = "2" }
		local t1704 = { Y = 14, X = 16, Z = 15 }
		t1703.hitbox = t1704
		t1703.when = 550
		t1703.ihbc = false
		v2334[1] = t1701
		end
		v2334[2] = t1703
		t1700.actions = v2334
		t1700.ndfb = false
		t1700.nbfb = true
		t1700._id = "rbxassetid://132792155877270"
		t1700.mat = 2000
		t1700.rpue = false
		t1700.srpn = false
		t1700.punishable = 0
		t1700.name = "ChorusCrit"
		do
		local t1705 = { Y = 0, X = 0, Z = 0 }
		t1700.hitbox = t1705
		end
		t1700.fhb = true
		t1700.imdd = 0
		t1700.duih = false
		t1700.rsd = 0
		t1700.umoa = true
		t1700.ibfc = false
		t1700.bfht = 0.3
		t1700.pfh = false
		t1700.pfht = 0.15
		t1700.after = 0
		t1700.dp = false
		t1700.imb = false
		t1700.phd = false
		t1700.smn = false
		t1700.phds = 0
		t1700.iae = false
		t1700.ha = true
		t1700.smod = "ChorusCrit"
		t1700.imxd = 53
		t1700.drl = true
		t1700.nvfb = false
		t1700.aatk = false
		t1700.tag = "Critical"
		t1049["rbxassetid://132792155877270"] = t1700
		end
		do
		local t1706 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2335 = table.create(1)
		do
		local t1707 = { _type = v193, name = "Release" }
		local t1708 = { Y = 25, X = 25, Z = 25 }
		t1707.hitbox = t1708
		t1707.when = 400
		t1707.ihbc = false
		v2335[1] = t1707
		end
		t1706.actions = v2335
		t1706.ndfb = false
		t1706.nbfb = false
		t1706._id = "rbxassetid://139465383955578"
		t1706.mat = 2000
		t1706.rpue = false
		t1706.srpn = false
		t1706.punishable = 0
		t1706.name = "RisingStarSilentheart"
		do
		local t1709 = { Y = 0, X = 0, Z = 0 }
		t1706.hitbox = t1709
		end
		t1706.fhb = false
		t1706.imdd = 0
		t1706.duih = false
		t1706.rsd = 0
		t1706.umoa = true
		t1706.ibfc = false
		t1706.bfht = 0.3
		t1706.pfh = false
		t1706.pfht = 0.15
		t1706.after = 0
		t1706.dp = false
		t1706.imb = false
		t1706.phd = false
		t1706.smn = false
		t1706.phds = 0
		t1706.iae = false
		t1706.ha = false
		t1706.smod = "SilentheartHeavyRisingStar"
		t1706.imxd = 53
		t1706.drl = true
		t1706.nvfb = false
		t1706.aatk = false
		t1706.tag = v195
		t1049["rbxassetid://139465383955578"] = t1706
		end
		do
		local t1710 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2336 = table.create(1)
		do
		local t1711 = { _type = v193, name = "Release" }
		local t1712 = { Y = 15, X = 23, Z = 19 }
		t1711.hitbox = t1712
		t1711.when = 400
		t1711.ihbc = false
		v2336[1] = t1711
		end
		t1710.actions = v2336
		t1710.ndfb = false
		t1710.nbfb = true
		t1710._id = "rbxassetid://98485831363157"
		t1710.mat = 2000
		t1710.rpue = false
		t1710.srpn = false
		t1710.punishable = 0
		t1710.name = "OfficerSaberCrit"
		do
		local t1713 = { Y = 15, X = 25, Z = 19 }
		t1710.hitbox = t1713
		end
		t1710.fhb = true
		t1710.imdd = 0
		t1710.duih = true
		t1710.rsd = 0
		t1710.umoa = false
		t1710.ibfc = false
		t1710.bfht = 0.3
		t1710.pfh = false
		t1710.pfht = 0.15
		t1710.after = 0
		t1710.dp = false
		t1710.imb = false
		t1710.phd = false
		t1710.smn = false
		t1710.phds = 0
		t1710.iae = false
		t1710.ha = true
		t1710.smod = v194
		t1710.imxd = 64
		t1710.drl = true
		t1710.nvfb = false
		t1710.aatk = false
		t1710.tag = "Critical"
		t1049["rbxassetid://98485831363157"] = t1710
		end
		do
		local t1714 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2337 = table.create(1)
		do
		local t1715 = { _type = v193, name = "1" }
		local t1716 = { Y = 21, X = 43, Z = 60 }
		t1715.hitbox = t1716
		t1715.when = 800
		t1715.ihbc = false
		v2337[1] = t1715
		end
		t1714.actions = v2337
		t1714.ndfb = true
		t1714.nbfb = false
		t1714._id = "rbxassetid://139686454345909"
		t1714.mat = 2000
		t1714.rpue = false
		t1714.srpn = false
		t1714.punishable = 0
		t1714.name = "BellSpinCresendo"
		do
		local t1717 = { Y = 0, X = 0, Z = 0 }
		t1714.hitbox = t1717
		end
		t1714.fhb = true
		t1714.imdd = 0
		t1714.duih = false
		t1714.rsd = 0
		t1714.umoa = false
		t1714.ibfc = false
		t1714.bfht = 0.3
		t1714.pfh = false
		t1714.pfht = 0.15
		t1714.after = 0
		t1714.dp = false
		t1714.imb = false
		t1714.phd = false
		t1714.smn = false
		t1714.phds = 0
		t1714.iae = false
		t1714.ha = false
		t1714.smod = v194
		t1714.imxd = 215
		t1714.drl = true
		t1714.nvfb = false
		t1714.aatk = false
		t1714.tag = v195
		t1049["rbxassetid://139686454345909"] = t1714
		end
		do
		local t1718 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2338 = table.create(1)
		do
		local t1719 = { _type = v193, name = "1" }
		local t1720 = { Y = 15, X = 15, Z = 33 }
		t1719.hitbox = t1720
		t1719.when = 450
		t1719.ihbc = false
		v2338[1] = t1719
		end
		t1718.actions = v2338
		t1718.ndfb = false
		t1718.nbfb = true
		t1718._id = "rbxassetid://16707867563"
		t1718.mat = 2000
		t1718.rpue = false
		t1718.srpn = false
		t1718.punishable = 0
		t1718.name = "ImperialCrit"
		do
		local t1721 = { Y = 0, X = 0, Z = 0 }
		t1718.hitbox = t1721
		end
		t1718.fhb = true
		t1718.imdd = 0
		t1718.duih = false
		t1718.rsd = 0
		t1718.umoa = false
		t1718.ibfc = false
		t1718.bfht = 0.3
		t1718.pfh = false
		t1718.pfht = 0.15
		t1718.after = 0
		t1718.dp = false
		t1718.imb = false
		t1718.phd = false
		t1718.smn = false
		t1718.phds = 0
		t1718.iae = false
		t1718.ha = true
		t1718.smod = v194
		t1718.imxd = 86
		t1718.drl = true
		t1718.nvfb = false
		t1718.aatk = false
		t1718.tag = "Critical"
		t1049["rbxassetid://16707867563"] = t1718
		end
		do
		local t1722 = { rpd = 0, hso = 9, ieae = false, iapf = false }
		local v2339 = table.create(1)
		do
		local t1723 = { _type = v193, name = "Release" }
		local t1724 = { Y = 15, X = 18, Z = 28 }
		t1723.hitbox = t1724
		t1723.when = 400
		t1723.ihbc = false
		v2339[1] = t1723
		end
		t1722.actions = v2339
		t1722.ndfb = false
		t1722.nbfb = false
		t1722._id = "rbxassetid://13269418897"
		t1722.mat = 2000
		t1722.rpue = false
		t1722.srpn = false
		t1722.punishable = 0
		t1722.name = "MetalDropKick"
		do
		local t1725 = { Y = 0, X = 0, Z = 0 }
		t1722.hitbox = t1725
		end
		t1722.fhb = true
		t1722.imdd = 0
		t1722.duih = false
		t1722.rsd = 0
		t1722.umoa = false
		t1722.ibfc = false
		t1722.bfht = 0.3
		t1722.pfh = false
		t1722.pfht = 0.15
		t1722.after = 0
		t1722.dp = false
		t1722.imb = false
		t1722.phd = false
		t1722.smn = false
		t1722.phds = 0
		t1722.iae = false
		t1722.ha = false
		t1722.smod = v194
		t1722.imxd = 53
		t1722.drl = true
		t1722.nvfb = false
		t1722.aatk = false
		t1722.tag = "Mantra"
		t1049["rbxassetid://13269418897"] = t1722
		end
		do
		local t1726 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2340 = table.create(1)
		do
		local t1727 = { _type = v193, name = "1" }
		local t1728 = { Y = 10, X = 14, Z = 24 }
		t1727.hitbox = t1728
		t1727.when = 100
		t1727.ihbc = false
		v2340[1] = t1727
		end
		t1726.actions = v2340
		t1726.ndfb = false
		t1726.nbfb = false
		t1726._id = "rbxassetid://17481302463"
		t1726.mat = 2000
		t1726.rpue = false
		t1726.srpn = false
		t1726.punishable = 0
		t1726.name = "SaintIce2"
		do
		local t1729 = { Y = 0, X = 0, Z = 0 }
		t1726.hitbox = t1729
		end
		t1726.fhb = true
		t1726.imdd = 0
		t1726.duih = false
		t1726.rsd = 0
		t1726.umoa = false
		t1726.ibfc = false
		t1726.bfht = 0.3
		t1726.pfh = false
		t1726.pfht = 0.15
		t1726.after = 0
		t1726.dp = false
		t1726.imb = false
		t1726.phd = false
		t1726.smn = false
		t1726.phds = 0
		t1726.iae = false
		t1726.ha = false
		t1726.smod = v194
		t1726.imxd = 43
		t1726.drl = true
		t1726.nvfb = false
		t1726.aatk = false
		t1726.tag = v195
		t1049["rbxassetid://17481302463"] = t1726
		end
		do
		local t1730 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2341 = table.create(1)
		do
		local t1731 = { _type = v193, name = "1" }
		local t1732 = { Y = 9, X = 14, Z = 15 }
		t1731.hitbox = t1732
		t1731.when = 400
		t1731.ihbc = false
		v2341[1] = t1731
		end
		t1730.actions = v2341
		t1730.ndfb = false
		t1730.nbfb = false
		t1730._id = "rbxassetid://134454349271430"
		t1730.mat = 2000
		t1730.rpue = false
		t1730.srpn = false
		t1730.punishable = 0
		t1730.name = "StonesparkSwing1"
		do
		local t1733 = { Y = 0, X = 0, Z = 0 }
		t1730.hitbox = t1733
		end
		t1730.fhb = true
		t1730.imdd = 0
		t1730.duih = false
		t1730.rsd = 0
		t1730.umoa = false
		t1730.ibfc = false
		t1730.bfht = 0.3
		t1730.pfh = false
		t1730.pfht = 0.15
		t1730.after = 0
		t1730.dp = false
		t1730.imb = false
		t1730.phd = false
		t1730.smn = false
		t1730.phds = 0
		t1730.iae = false
		t1730.ha = false
		t1730.smod = v194
		t1730.imxd = 43
		t1730.drl = true
		t1730.nvfb = false
		t1730.aatk = false
		t1730.tag = v195
		t1049["rbxassetid://134454349271430"] = t1730
		end
		do
		local t1734 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8161039359",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericGaleKata1"
		}
		do
		local t1735 = { Y = 0, X = 0, Z = 0 }
		t1734.hitbox = t1735
		end
		t1734.fhb = false
		t1734.imdd = 0
		t1734.duih = false
		t1734.rsd = 0
		t1734.umoa = true
		t1734.ibfc = false
		t1734.bfht = 0.3
		t1734.pfh = true
		t1734.pfht = 0.5000000596046448
		t1734.after = 0
		t1734.dp = false
		t1734.imb = false
		t1734.phd = false
		t1734.smn = false
		t1734.phds = 0.6
		t1734.iae = false
		t1734.ha = false
		t1734.smod = "WeaponTest"
		t1734.imxd = 72
		t1734.drl = true
		t1734.nvfb = true
		t1734.aatk = false
		t1734.tag = "M1"
		t1049["rbxassetid://8161039359"] = t1734
		end
		do
		local t1736 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2342 = table.create(1)
		do
		local t1737 = { _type = v193, name = "1" }
		local t1738 = { Y = 19, X = 19, Z = 19 }
		t1737.hitbox = t1738
		t1737.when = 0
		t1737.ihbc = false
		v2342[1] = t1737
		end
		t1736.actions = v2342
		t1736.ndfb = false
		t1736.nbfb = true
		t1736._id = "rbxassetid://16387878472"
		t1736.mat = 2000
		t1736.rpue = false
		t1736.srpn = false
		t1736.punishable = 0
		t1736.name = "PurpleCloudCrit"
		do
		local t1739 = { Y = 20, X = 20, Z = 20 }
		t1736.hitbox = t1739
		end
		t1736.fhb = false
		t1736.imdd = 0
		t1736.duih = true
		t1736.rsd = 0
		t1736.umoa = false
		t1736.ibfc = false
		t1736.bfht = 0
		t1736.pfh = false
		t1736.pfht = 0.155
		t1736.after = 0
		t1736.dp = false
		t1736.imb = false
		t1736.phd = false
		t1736.smn = false
		t1736.phds = 0
		t1736.iae = false
		t1736.ha = true
		t1736.smod = v194
		t1736.imxd = 96
		t1736.drl = true
		t1736.nvfb = false
		t1736.aatk = false
		t1736.tag = "Critical"
		t1049["rbxassetid://16387878472"] = t1736
		end
		do
		local t1740 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2343 = table.create(4)
		do
		local t1741 = { _type = v193, name = "Release" }
		local t1742 = { Y = 69, X = 21, Z = 31 }
		t1741.hitbox = t1742
		t1741.when = 450
		t1741.ihbc = false
		local t1743 = { _type = v193, name = "4" }
		local t1744 = { Y = 69, X = 21, Z = 31 }
		t1743.hitbox = t1744
		t1743.when = 2050
		t1743.ihbc = false
		local t1745 = { _type = v193, name = "3" }
		local t1746 = { Y = 69, X = 21, Z = 31 }
		t1745.hitbox = t1746
		t1745.when = 1450
		t1745.ihbc = false
		local t1747 = { _type = v193, name = "2" }
		local t1748 = { Y = 69, X = 21, Z = 31 }
		t1747.hitbox = t1748
		t1747.when = 950
		t1747.ihbc = false
		v2343[1] = t1741
		end
		v2343[2] = t1743
		v2343[3] = t1745
		v2343[4] = t1747
		t1740.actions = v2343
		t1740.ndfb = false
		t1740.nbfb = false
		t1740._id = "rbxassetid://97269504567525"
		t1740.mat = 2000
		t1740.rpue = false
		t1740.srpn = false
		t1740.punishable = 0
		t1740.name = "SharkoQuadSwipe"
		do
		local t1749 = { Y = 0, X = 0, Z = 0 }
		t1740.hitbox = t1749
		end
		t1740.fhb = true
		t1740.imdd = 0
		t1740.duih = false
		t1740.rsd = 0
		t1740.umoa = false
		t1740.ibfc = false
		t1740.bfht = 0.3
		t1740.pfh = false
		t1740.pfht = 0.15
		t1740.after = 0
		t1740.dp = false
		t1740.imb = false
		t1740.phd = false
		t1740.smn = false
		t1740.phds = 0
		t1740.iae = false
		t1740.ha = true
		t1740.smod = v194
		t1740.imxd = 86
		t1740.drl = true
		t1740.nvfb = false
		t1740.aatk = false
		t1740.tag = v195
		t1049["rbxassetid://97269504567525"] = t1740
		end
		do
		local t1750 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2344 = table.create(1)
		do
		local t1751 = { _type = "Dodge", name = "1" }
		local t1752 = { Y = 0, X = 0, Z = 0 }
		t1751.hitbox = t1752
		t1751.when = 0
		t1751.ihbc = false
		v2344[1] = t1751
		end
		t1750.actions = v2344
		t1750.ndfb = false
		t1750.nbfb = false
		t1750._id = "rbxassetid://9544205634"
		t1750.mat = 2000
		t1750.rpue = false
		t1750.srpn = false
		t1750.punishable = 0
		t1750.name = "BounderCharge"
		do
		local t1753 = { Y = 25, X = 21, Z = 27 }
		t1750.hitbox = t1753
		end
		t1750.fhb = true
		t1750.imdd = 16
		t1750.duih = true
		t1750.rsd = 0
		t1750.umoa = false
		t1750.ibfc = false
		t1750.bfht = 0.3
		t1750.pfh = false
		t1750.pfht = 0.15
		t1750.after = 0
		t1750.dp = false
		t1750.imb = false
		t1750.phd = false
		t1750.smn = false
		t1750.phds = 0
		t1750.iae = false
		t1750.ha = true
		t1750.smod = v194
		t1750.imxd = 193
		t1750.drl = true
		t1750.nvfb = false
		t1750.aatk = false
		t1750.tag = v195
		t1049["rbxassetid://9544205634"] = t1750
		end
		do
		local t1754 = { rpd = 0, hso = 2, ieae = false, iapf = false }
		local v2345 = table.create(3)
		do
		local t1755 = { _type = v193, name = "1" }
		local t1756 = { Y = 30, X = 25, Z = 25 }
		t1755.hitbox = t1756
		t1755.when = 1000
		t1755.ihbc = false
		local t1757 = { _type = v193, name = "3" }
		local t1758 = { Y = 32, X = 25, Z = 25 }
		t1757.hitbox = t1758
		t1757.when = 300
		t1757.ihbc = false
		local t1759 = { _type = v193, name = "2" }
		local t1760 = { Y = 25, X = 25, Z = 25 }
		t1759.hitbox = t1760
		t1759.when = 600
		t1759.ihbc = false
		v2345[1] = t1755
		end
		v2345[2] = t1757
		v2345[3] = t1759
		t1754.actions = v2345
		t1754.ndfb = false
		t1754.nbfb = false
		t1754._id = "rbxassetid://15121611060"
		t1754.mat = 2000
		t1754.rpue = false
		t1754.srpn = false
		t1754.punishable = 0
		t1754.name = "RisingFrost"
		do
		local t1761 = { Y = 31, X = 36, Z = 36 }
		t1754.hitbox = t1761
		end
		t1754.fhb = false
		t1754.imdd = 0
		t1754.duih = false
		t1754.rsd = 0
		t1754.umoa = false
		t1754.ibfc = false
		t1754.bfht = 0.3
		t1754.pfh = false
		t1754.pfht = 0.121
		t1754.after = 0
		t1754.dp = true
		t1754.imb = false
		t1754.phd = false
		t1754.smn = false
		t1754.phds = 0
		t1754.iae = false
		t1754.ha = false
		t1754.smod = v194
		t1754.imxd = 96
		t1754.drl = true
		t1754.nvfb = false
		t1754.aatk = false
		t1754.tag = "Mantra"
		t1049["rbxassetid://15121611060"] = t1754
		end
		do
		local t1762 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2346 = table.create(1)
		do
		local t1763 = { _type = v193, name = "1" }
		local t1764 = { Y = 27, X = 32, Z = 31 }
		t1763.hitbox = t1764
		t1763.when = 350
		t1763.ihbc = false
		v2346[1] = t1763
		end
		t1762.actions = v2346
		t1762.ndfb = false
		t1762.nbfb = false
		t1762._id = "rbxassetid://107517860698953"
		t1762.mat = 2000
		t1762.rpue = false
		t1762.srpn = false
		t1762.punishable = 0
		t1762.name = "SliceNDice"
		do
		local t1765 = { Y = 0, X = 0, Z = 0 }
		t1762.hitbox = t1765
		end
		t1762.fhb = true
		t1762.imdd = 0
		t1762.duih = false
		t1762.rsd = 0
		t1762.umoa = false
		t1762.ibfc = true
		t1762.bfht = 0.3
		t1762.pfh = false
		t1762.pfht = 0.15
		t1762.after = 0
		t1762.dp = false
		t1762.imb = false
		t1762.phd = false
		t1762.smn = false
		t1762.phds = 0
		t1762.iae = false
		t1762.ha = false
		t1762.smod = v194
		t1762.imxd = 75
		t1762.drl = true
		t1762.nvfb = false
		t1762.aatk = false
		t1762.tag = "Mantra"
		t1049["rbxassetid://107517860698953"] = t1762
		end
		do
		local t1766 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2347 = table.create(1)
		do
		local t1767 = { _type = v193, name = "Release" }
		local t1768 = { Y = 15, X = 21, Z = 18 }
		t1767.hitbox = t1768
		t1767.when = 160
		t1767.ihbc = false
		v2347[1] = t1767
		end
		t1766.actions = v2347
		t1766.ndfb = false
		t1766.nbfb = false
		t1766._id = "rbxassetid://6038858570"
		t1766.mat = 2000
		t1766.rpue = false
		t1766.srpn = false
		t1766.punishable = 0
		t1766.name = "DarkBlade\r"
		do
		local t1769 = { Y = 15, X = 21, Z = 13 }
		t1766.hitbox = t1769
		end
		t1766.fhb = true
		t1766.imdd = 0
		t1766.duih = true
		t1766.rsd = 0
		t1766.umoa = false
		t1766.ibfc = false
		t1766.bfht = 0.3
		t1766.pfh = false
		t1766.pfht = 0.15
		t1766.after = 0
		t1766.dp = false
		t1766.imb = false
		t1766.phd = false
		t1766.smn = false
		t1766.phds = 0
		t1766.iae = false
		t1766.ha = false
		t1766.smod = v194
		t1766.imxd = 43
		t1766.drl = true
		t1766.nvfb = false
		t1766.aatk = false
		t1766.tag = "Mantra"
		t1049["rbxassetid://6038858570"] = t1766
		end
		do
		local t1770 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://7627889074",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericDagger2"
		}
		do
		local t1771 = { Y = 0, X = 0, Z = 0 }
		t1770.hitbox = t1771
		end
		t1770.fhb = false
		t1770.imdd = 0
		t1770.duih = false
		t1770.rsd = 0
		t1770.umoa = true
		t1770.ibfc = false
		t1770.bfht = 0.6
		t1770.pfh = false
		t1770.pfht = 0.2500000298023224
		t1770.after = 0
		t1770.dp = true
		t1770.imb = false
		t1770.phd = true
		t1770.smn = false
		t1770.phds = 0.6
		t1770.iae = false
		t1770.ha = false
		t1770.smod = "WeaponTest"
		t1770.imxd = 72
		t1770.drl = true
		t1770.nvfb = true
		t1770.aatk = false
		t1770.tag = "M1"
		t1049["rbxassetid://7627889074"] = t1770
		end
		do
		local t1772 = { rpd = 0, hso = 8, ieae = false, iapf = false }
		local v2348 = table.create(1)
		do
		local t1773 = { _type = v193, name = "1" }
		local t1774 = { Y = 14, X = 24, Z = 28 }
		t1773.hitbox = t1774
		t1773.when = 500
		t1773.ihbc = false
		v2348[1] = t1773
		end
		t1772.actions = v2348
		t1772.ndfb = false
		t1772.nbfb = true
		t1772._id = "rbxassetid://18322559443"
		t1772.mat = 2000
		t1772.rpue = false
		t1772.srpn = false
		t1772.punishable = 0
		t1772.name = "KyrswynterCrit"
		do
		local t1775 = { Y = 0, X = 0, Z = 0 }
		t1772.hitbox = t1775
		end
		t1772.fhb = true
		t1772.imdd = 0
		t1772.duih = false
		t1772.rsd = 0
		t1772.umoa = false
		t1772.ibfc = false
		t1772.bfht = 0.3
		t1772.pfh = false
		t1772.pfht = 0.15
		t1772.after = 0
		t1772.dp = false
		t1772.imb = false
		t1772.phd = false
		t1772.smn = false
		t1772.phds = 0
		t1772.iae = false
		t1772.ha = true
		t1772.smod = v194
		t1772.imxd = 86
		t1772.drl = true
		t1772.nvfb = false
		t1772.aatk = false
		t1772.tag = "Critical"
		t1049["rbxassetid://18322559443"] = t1772
		end
		do
		local t1776 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2349 = table.create(1)
		do
		local t1777 = { _type = v193, name = "Release" }
		local t1778 = { Y = 25, X = 25, Z = 25 }
		t1777.hitbox = t1778
		t1777.when = 400
		t1777.ihbc = false
		v2349[1] = t1777
		end
		t1776.actions = v2349
		t1776.ndfb = false
		t1776.nbfb = false
		t1776._id = "rbxassetid://101880653361558"
		t1776.mat = 2000
		t1776.rpue = false
		t1776.srpn = false
		t1776.punishable = 0
		t1776.name = "RisingStarMedSilentheart"
		do
		local t1779 = { Y = 0, X = 0, Z = 0 }
		t1776.hitbox = t1779
		end
		t1776.fhb = false
		t1776.imdd = 0
		t1776.duih = false
		t1776.rsd = 0
		t1776.umoa = true
		t1776.ibfc = false
		t1776.bfht = 0.3
		t1776.pfh = false
		t1776.pfht = 0.15
		t1776.after = 0
		t1776.dp = false
		t1776.imb = false
		t1776.phd = false
		t1776.smn = false
		t1776.phds = 0
		t1776.iae = false
		t1776.ha = false
		t1776.smod = "SilentheartMediumRisingStar"
		t1776.imxd = 53
		t1776.drl = true
		t1776.nvfb = false
		t1776.aatk = false
		t1776.tag = v195
		t1049["rbxassetid://101880653361558"] = t1776
		end
		do
		local t1780 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2350 = table.create(1)
		do
		local t1781 = { _type = v193, name = "1" }
		local t1782 = { Y = 16, X = 16, Z = 16 }
		t1781.hitbox = t1782
		t1781.when = 533
		t1781.ihbc = false
		v2350[1] = t1781
		end
		t1780.actions = v2350
		t1780.ndfb = false
		t1780.nbfb = false
		t1780._id = "rbxassetid://106858298622632"
		t1780.mat = 2000
		t1780.rpue = false
		t1780.srpn = false
		t1780.punishable = 0
		t1780.name = "1_GenericGreatcannon1"
		do
		local t1783 = { Y = 0, X = 0, Z = 0 }
		t1780.hitbox = t1783
		end
		t1780.fhb = false
		t1780.imdd = 0
		t1780.duih = false
		t1780.rsd = 0
		t1780.umoa = true
		t1780.ibfc = false
		t1780.bfht = 0.3
		t1780.pfh = true
		t1780.pfht = 0.5000000596046448
		t1780.after = 0
		t1780.dp = false
		t1780.imb = false
		t1780.phd = false
		t1780.smn = false
		t1780.phds = 0.6
		t1780.iae = false
		t1780.ha = false
		t1780.smod = "WeaponTest"
		t1780.imxd = 72
		t1780.drl = true
		t1780.nvfb = true
		t1780.aatk = false
		t1780.tag = "M1"
		t1049["rbxassetid://106858298622632"] = t1780
		end
		do
		local t1784 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2351 = table.create(2)
		do
		local t1785 = { _type = v193, name = "1" }
		local t1786 = { Y = 20, X = 20, Z = 20 }
		t1785.hitbox = t1786
		t1785.when = 1050
		t1785.ihbc = false
		local t1787 = { _type = v193, name = "2" }
		local t1788 = { Y = 20, X = 20, Z = 20 }
		t1787.hitbox = t1788
		t1787.when = 550
		t1787.ihbc = false
		v2351[1] = t1785
		end
		v2351[2] = t1787
		t1784.actions = v2351
		t1784.ndfb = false
		t1784.nbfb = true
		t1784._id = "rbxassetid://16526843767"
		t1784.mat = 2000
		t1784.rpue = false
		t1784.srpn = false
		t1784.punishable = 0
		t1784.name = "QuartztoneCritAerial"
		do
		local t1789 = { Y = 0, X = 0, Z = 0 }
		t1784.hitbox = t1789
		end
		t1784.fhb = false
		t1784.imdd = 0
		t1784.duih = false
		t1784.rsd = 0
		t1784.umoa = false
		t1784.ibfc = false
		t1784.bfht = 0.3
		t1784.pfh = false
		t1784.pfht = 0.15
		t1784.after = 0
		t1784.dp = false
		t1784.imb = false
		t1784.phd = false
		t1784.smn = false
		t1784.phds = 0
		t1784.iae = false
		t1784.ha = true
		t1784.smod = v194
		t1784.imxd = 129
		t1784.drl = true
		t1784.nvfb = false
		t1784.aatk = false
		t1784.tag = "Critical"
		t1049["rbxassetid://16526843767"] = t1784
		end
		do
		local t1790 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2352 = table.create(1)
		do
		local t1791 = { _type = v193, name = "Release" }
		local t1792 = { Y = 33, X = 33, Z = 40 }
		t1791.hitbox = t1792
		t1791.when = 450
		t1791.ihbc = false
		v2352[1] = t1791
		end
		t1790.actions = v2352
		t1790.ndfb = false
		t1790.nbfb = false
		t1790._id = "rbxassetid://7673097597"
		t1790.mat = 2000
		t1790.rpue = false
		t1790.srpn = false
		t1790.punishable = 0
		t1790.name = "OwlCharge"
		do
		local t1793 = { Y = 34, X = 36, Z = 41 }
		t1790.hitbox = t1793
		end
		t1790.fhb = false
		t1790.imdd = 0
		t1790.duih = true
		t1790.rsd = 0
		t1790.umoa = false
		t1790.ibfc = false
		t1790.bfht = 0.3
		t1790.pfh = false
		t1790.pfht = 0.15
		t1790.after = 0
		t1790.dp = false
		t1790.imb = false
		t1790.phd = false
		t1790.smn = false
		t1790.phds = 0
		t1790.iae = true
		t1790.ha = true
		t1790.smod = v194
		t1790.imxd = 172
		t1790.drl = true
		t1790.nvfb = false
		t1790.aatk = false
		t1790.tag = v195
		t1049["rbxassetid://7673097597"] = t1790
		end
		do
		local t1794 = { rpd = 0, hso = -4, ieae = false, iapf = false }
		local v2353 = table.create(2)
		do
		local t1795 = { _type = v193, name = "1" }
		local t1796 = { Y = 15, X = 16, Z = 21 }
		t1795.hitbox = t1796
		t1795.when = 630
		t1795.ihbc = false
		local t1797 = { _type = v193, name = "2" }
		local t1798 = { Y = 15, X = 16, Z = 21 }
		t1797.hitbox = t1798
		t1797.when = 1100
		t1797.ihbc = false
		v2353[1] = t1795
		end
		v2353[2] = t1797
		t1794.actions = v2353
		t1794.ndfb = false
		t1794.nbfb = true
		t1794._id = "rbxassetid://110510943038279"
		t1794.mat = 2000
		t1794.rpue = false
		t1794.srpn = false
		t1794.punishable = 0
		t1794.name = "MawbladesCrit"
		do
		local t1799 = { Y = 0, X = 0, Z = 0 }
		t1794.hitbox = t1799
		end
		t1794.fhb = false
		t1794.imdd = 0
		t1794.duih = false
		t1794.rsd = 0
		t1794.umoa = false
		t1794.ibfc = false
		t1794.bfht = 0
		t1794.pfh = false
		t1794.pfht = 0.15
		t1794.after = 0
		t1794.dp = false
		t1794.imb = false
		t1794.phd = false
		t1794.smn = false
		t1794.phds = 0
		t1794.iae = false
		t1794.ha = true
		t1794.smod = v194
		t1794.imxd = 75
		t1794.drl = true
		t1794.nvfb = false
		t1794.aatk = false
		t1794.tag = "Critical"
		t1049["rbxassetid://110510943038279"] = t1794
		end
		do
		local t1800 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2354 = table.create(2)
		do
		local t1801 = { _type = "Start Block", name = "1" }
		local t1802 = { Y = 7, X = 6, Z = 7 }
		t1801.hitbox = t1802
		t1801.when = 200
		t1801.ihbc = false
		local t1803 = { _type = "End Block", name = "2" }
		local t1804 = { Y = 50, X = 50, Z = 50 }
		t1803.hitbox = t1804
		t1803.when = 600
		t1803.ihbc = false
		v2354[1] = t1801
		end
		v2354[2] = t1803
		t1800.actions = v2354
		t1800.ndfb = false
		t1800.nbfb = false
		t1800._id = "rbxassetid://14169996512"
		t1800.mat = 2000
		t1800.rpue = false
		t1800.srpn = false
		t1800.punishable = 0
		t1800.name = "HairSpray"
		do
		local t1805 = { Y = 0, X = 0, Z = 0 }
		t1800.hitbox = t1805
		end
		t1800.fhb = true
		t1800.imdd = 0
		t1800.duih = false
		t1800.rsd = 0
		t1800.umoa = false
		t1800.ibfc = false
		t1800.bfht = 0.3
		t1800.pfh = false
		t1800.pfht = 0.15
		t1800.after = 0
		t1800.dp = false
		t1800.imb = false
		t1800.phd = false
		t1800.smn = false
		t1800.phds = 0
		t1800.iae = false
		t1800.ha = false
		t1800.smod = v194
		t1800.imxd = 32
		t1800.drl = true
		t1800.nvfb = false
		t1800.aatk = false
		t1800.tag = v195
		t1049["rbxassetid://14169996512"] = t1800
		end
		do
		local t1806 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2355 = table.create(1)
		do
		local t1807 = { _type = "Dodge", name = "Release" }
		local t1808 = { Y = 20, X = 10, Z = 50 }
		t1807.hitbox = t1808
		t1807.when = 300
		t1807.ihbc = false
		v2355[1] = t1807
		end
		t1806.actions = v2355
		t1806.ndfb = false
		t1806.nbfb = false
		t1806._id = "rbxassetid://6922310516"
		t1806.mat = 2000
		t1806.rpue = false
		t1806.srpn = false
		t1806.punishable = 0
		t1806.name = "SquidwardEruption"
		do
		local t1809 = { Y = 0, X = 0, Z = 0 }
		t1806.hitbox = t1809
		end
		t1806.fhb = true
		t1806.imdd = 0
		t1806.duih = false
		t1806.rsd = 0
		t1806.umoa = true
		t1806.ibfc = false
		t1806.bfht = 0.3
		t1806.pfh = false
		t1806.pfht = 0.15
		t1806.after = 0
		t1806.dp = false
		t1806.imb = false
		t1806.phd = false
		t1806.smn = false
		t1806.phds = 0
		t1806.iae = false
		t1806.ha = false
		t1806.smod = "SquidwardEruption"
		t1806.imxd = 118
		t1806.drl = true
		t1806.nvfb = false
		t1806.aatk = false
		t1806.tag = v195
		t1049["rbxassetid://6922310516"] = t1806
		end
		do
		local t1810 = {
			rpd = 0,
			hso = 15,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6438111139",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "PrimadonKick"
		}
		do
		local t1811 = { Y = 0, X = 0, Z = 0 }
		t1810.hitbox = t1811
		end
		t1810.fhb = true
		t1810.imdd = 0
		t1810.duih = false
		t1810.rsd = 0
		t1810.umoa = true
		t1810.ibfc = false
		t1810.bfht = 0.3
		t1810.pfh = false
		t1810.pfht = 0.15
		t1810.after = 0
		t1810.dp = false
		t1810.imb = false
		t1810.phd = false
		t1810.smn = false
		t1810.phds = 0
		t1810.iae = false
		t1810.ha = false
		t1810.smod = "PrimadonKick"
		t1810.imxd = 107
		t1810.drl = true
		t1810.nvfb = false
		t1810.aatk = false
		t1810.tag = v195
		t1049["rbxassetid://6438111139"] = t1810
		end
		do
		local t1812 = {
			rpd = 0,
			hso = 20,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://73703637156475",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "KaritaLeapp"
		}
		do
		local t1813 = { Y = 0, X = 0, Z = 0 }
		t1812.hitbox = t1813
		end
		t1812.fhb = true
		t1812.imdd = 0
		t1812.duih = false
		t1812.rsd = 0
		t1812.umoa = true
		t1812.ibfc = false
		t1812.bfht = 0.6
		t1812.pfh = true
		t1812.pfht = 0.15
		t1812.after = 0
		t1812.dp = false
		t1812.imb = false
		t1812.phd = false
		t1812.smn = false
		t1812.phds = 0
		t1812.iae = true
		t1812.ha = false
		t1812.smod = "KaritaLeap"
		t1812.imxd = 118
		t1812.drl = true
		t1812.nvfb = false
		t1812.aatk = false
		t1812.tag = "Mantra"
		t1049["rbxassetid://73703637156475"] = t1812
		end
		do
		local t1814 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://16372478422",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericKarita2"
		}
		do
		local t1815 = { Y = 0, X = 0, Z = 0 }
		t1814.hitbox = t1815
		end
		t1814.fhb = false
		t1814.imdd = 0
		t1814.duih = false
		t1814.rsd = 0
		t1814.umoa = true
		t1814.ibfc = false
		t1814.bfht = 0.3
		t1814.pfh = true
		t1814.pfht = 0.5000000596046448
		t1814.after = 0
		t1814.dp = false
		t1814.imb = false
		t1814.phd = false
		t1814.smn = false
		t1814.phds = 0.6
		t1814.iae = false
		t1814.ha = false
		t1814.smod = "WeaponTest"
		t1814.imxd = 72
		t1814.drl = true
		t1814.nvfb = true
		t1814.aatk = false
		t1814.tag = "M1"
		t1049["rbxassetid://16372478422"] = t1814
		end
		do
		local t1816 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2356 = table.create(1)
		do
		local t1817 = { _type = v193, name = "1" }
		local t1818 = { Y = 12, X = 12, Z = 12 }
		t1817.hitbox = t1818
		t1817.when = 300
		t1817.ihbc = false
		v2356[1] = t1817
		end
		t1816.actions = v2356
		t1816.ndfb = false
		t1816.nbfb = false
		t1816._id = "rbxassetid://110164806111956"
		t1816.mat = 2000
		t1816.rpue = false
		t1816.srpn = false
		t1816.punishable = 0
		t1816.name = "AuthortyPunchFloruish"
		do
		local t1819 = { Y = 0, X = 0, Z = 0 }
		t1816.hitbox = t1819
		end
		t1816.fhb = false
		t1816.imdd = 0
		t1816.duih = false
		t1816.rsd = 0
		t1816.umoa = true
		t1816.ibfc = false
		t1816.bfht = 0.6
		t1816.pfh = false
		t1816.pfht = 0.2500000298023224
		t1816.after = 0
		t1816.dp = true
		t1816.imb = false
		t1816.phd = true
		t1816.smn = false
		t1816.phds = 0.6
		t1816.iae = false
		t1816.ha = false
		t1816.smod = "WeaponFlourishTest"
		t1816.imxd = 204
		t1816.drl = true
		t1816.nvfb = true
		t1816.aatk = false
		t1816.tag = v195
		t1049["rbxassetid://110164806111956"] = t1816
		end
		do
		local t1820 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2357 = table.create(1)
		do
		local t1821 = { _type = v193, name = "Release" }
		local t1822 = { Y = 12, X = 12, Z = 12 }
		t1821.hitbox = t1822
		t1821.when = 500
		t1821.ihbc = false
		v2357[1] = t1821
		end
		t1820.actions = v2357
		t1820.ndfb = true
		t1820.nbfb = false
		t1820._id = "rbxassetid://13643852843"
		t1820.mat = 2000
		t1820.rpue = false
		t1820.srpn = false
		t1820.punishable = 0
		t1820.name = "RocketLance"
		do
		local t1823 = { Y = 15, X = 25, Z = 28 }
		t1820.hitbox = t1823
		end
		t1820.fhb = true
		t1820.imdd = 0
		t1820.duih = true
		t1820.rsd = 0
		t1820.umoa = true
		t1820.ibfc = false
		t1820.bfht = 0.84
		t1820.pfh = false
		t1820.pfht = 0.15
		t1820.after = 0
		t1820.dp = false
		t1820.imb = false
		t1820.phd = false
		t1820.smn = false
		t1820.phds = 0
		t1820.iae = false
		t1820.ha = false
		t1820.smod = "RocketLance"
		t1820.imxd = 104
		t1820.drl = true
		t1820.nvfb = false
		t1820.aatk = false
		t1820.tag = "Mantra"
		t1049["rbxassetid://13643852843"] = t1820
		end
		do
		local t1824 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://17666284182",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "2_GenericBow2"
		}
		do
		local t1825 = { Y = 0, X = 0, Z = 0 }
		t1824.hitbox = t1825
		end
		t1824.fhb = false
		t1824.imdd = 0
		t1824.duih = false
		t1824.rsd = 0
		t1824.umoa = true
		t1824.ibfc = false
		t1824.bfht = 0.3
		t1824.pfh = true
		t1824.pfht = 0.2500000298023224
		t1824.after = 0
		t1824.dp = false
		t1824.imb = false
		t1824.phd = true
		t1824.smn = false
		t1824.phds = 0.6
		t1824.iae = false
		t1824.ha = false
		t1824.smod = "WeaponTest"
		t1824.imxd = 72
		t1824.drl = true
		t1824.nvfb = true
		t1824.aatk = false
		t1824.tag = "M1"
		t1049["rbxassetid://17666284182"] = t1824
		end
		do
		local t1826 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2358 = table.create(2)
		do
		local t1827 = { _type = "Dodge", name = "1" }
		local t1828 = { Y = 21, X = 32, Z = 36 }
		t1827.hitbox = t1828
		t1827.when = 1020
		t1827.ihbc = false
		local t1829 = { _type = "Dodge", name = "2" }
		local t1830 = { Y = 21, X = 32, Z = 36 }
		t1829.hitbox = t1830
		t1829.when = 1700
		t1829.ihbc = false
		v2358[1] = t1827
		end
		v2358[2] = t1829
		t1826.actions = v2358
		t1826.ndfb = false
		t1826.nbfb = false
		t1826._id = "rbxassetid://124963391435150"
		t1826.mat = 2000
		t1826.rpue = false
		t1826.srpn = false
		t1826.punishable = 0
		t1826.name = "ShogunDoubleSwing"
		do
		local t1831 = { Y = 0, X = 0, Z = 0 }
		t1826.hitbox = t1831
		end
		t1826.fhb = true
		t1826.imdd = 0
		t1826.duih = false
		t1826.rsd = 0
		t1826.umoa = false
		t1826.ibfc = false
		t1826.bfht = 0.3
		t1826.pfh = false
		t1826.pfht = 0.15
		t1826.after = 0
		t1826.dp = false
		t1826.imb = false
		t1826.phd = false
		t1826.smn = false
		t1826.phds = 0
		t1826.iae = false
		t1826.ha = true
		t1826.smod = v194
		t1826.imxd = 118
		t1826.drl = true
		t1826.nvfb = false
		t1826.aatk = false
		t1826.tag = v195
		t1049["rbxassetid://124963391435150"] = t1826
		end
		do
		local t1832 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2359 = table.create(1)
		do
		local t1833 = { _type = v193, name = "1" }
		local t1834 = { Y = 12, X = 16, Z = 12 }
		t1833.hitbox = t1834
		t1833.when = 300
		t1833.ihbc = false
		v2359[1] = t1833
		end
		t1832.actions = v2359
		t1832.ndfb = false
		t1832.nbfb = false
		t1832._id = "rbxassetid://17197593993"
		t1832.mat = 2000
		t1832.rpue = false
		t1832.srpn = false
		t1832.punishable = 0
		t1832.name = "PyreKeeperM1_1"
		do
		local t1835 = { Y = 0, X = 0, Z = 0 }
		t1832.hitbox = t1835
		end
		t1832.fhb = false
		t1832.imdd = 0
		t1832.duih = false
		t1832.rsd = 0
		t1832.umoa = true
		t1832.ibfc = false
		t1832.bfht = 0.3
		t1832.pfh = true
		t1832.pfht = 0.5000000596046448
		t1832.after = 0
		t1832.dp = false
		t1832.imb = false
		t1832.phd = false
		t1832.smn = false
		t1832.phds = 0.6
		t1832.iae = false
		t1832.ha = false
		t1832.smod = "WeaponTest"
		t1832.imxd = 72
		t1832.drl = true
		t1832.nvfb = true
		t1832.aatk = false
		t1832.tag = "M1"
		t1049["rbxassetid://17197593993"] = t1832
		end
		do
		local t1836 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2360 = table.create(1)
		do
		local t1837 = { _type = v193, name = "1" }
		local t1838 = { Y = 14, X = 20, Z = 16 }
		t1837.hitbox = t1838
		t1837.when = 330
		t1837.ihbc = false
		v2360[1] = t1837
		end
		t1836.actions = v2360
		t1836.ndfb = false
		t1836.nbfb = false
		t1836._id = "rbxassetid://12138860062"
		t1836.mat = 2000
		t1836.rpue = false
		t1836.srpn = false
		t1836.punishable = 0
		t1836.name = "MaliceM1_2"
		do
		local t1839 = { Y = 0, X = 0, Z = 0 }
		t1836.hitbox = t1839
		end
		t1836.fhb = false
		t1836.imdd = 0
		t1836.duih = false
		t1836.rsd = 0
		t1836.umoa = true
		t1836.ibfc = false
		t1836.bfht = 0.3
		t1836.pfh = true
		t1836.pfht = 0.5000000596046448
		t1836.after = 0
		t1836.dp = false
		t1836.imb = false
		t1836.phd = false
		t1836.smn = false
		t1836.phds = 0.6
		t1836.iae = false
		t1836.ha = false
		t1836.smod = "WeaponTest"
		t1836.imxd = 72
		t1836.drl = true
		t1836.nvfb = true
		t1836.aatk = false
		t1836.tag = "M1"
		t1049["rbxassetid://12138860062"] = t1836
		end
		do
		local t1840 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2361 = table.create(2)
		do
		local t1841 = { _type = v193, name = "1" }
		local t1842 = { Y = 21, X = 32, Z = 31 }
		t1841.hitbox = t1842
		t1841.when = 2000
		t1841.ihbc = false
		local t1843 = { _type = v193, name = "2" }
		local t1844 = { Y = 21, X = 32, Z = 31 }
		t1843.hitbox = t1844
		t1843.when = 880
		t1843.ihbc = false
		v2361[1] = t1841
		end
		v2361[2] = t1843
		t1840.actions = v2361
		t1840.ndfb = false
		t1840.nbfb = false
		t1840._id = "rbxassetid://134600514326413"
		t1840.mat = 2000
		t1840.rpue = false
		t1840.srpn = false
		t1840.punishable = 0
		t1840.name = "ShogunDazeSwing"
		do
		local t1845 = { Y = 0, X = 0, Z = 0 }
		t1840.hitbox = t1845
		end
		t1840.fhb = true
		t1840.imdd = 0
		t1840.duih = false
		t1840.rsd = 0
		t1840.umoa = false
		t1840.ibfc = false
		t1840.bfht = 0.3
		t1840.pfh = false
		t1840.pfht = 0.15
		t1840.after = 0
		t1840.dp = false
		t1840.imb = false
		t1840.phd = false
		t1840.smn = false
		t1840.phds = 0
		t1840.iae = false
		t1840.ha = true
		t1840.smod = v194
		t1840.imxd = 118
		t1840.drl = true
		t1840.nvfb = false
		t1840.aatk = false
		t1840.tag = v195
		t1049["rbxassetid://134600514326413"] = t1840
		end
		do
		local t1846 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2362 = table.create(1)
		do
		local t1847 = { _type = v193, name = "Release" }
		local t1848 = { Y = 10, X = 18, Z = 16 }
		t1847.hitbox = t1848
		t1847.when = 300
		t1847.ihbc = false
		v2362[1] = t1847
		end
		t1846.actions = v2362
		t1846.ndfb = false
		t1846.nbfb = true
		t1846._id = "rbxassetid://75485891279258"
		t1846.mat = 2000
		t1846.rpue = false
		t1846.srpn = false
		t1846.punishable = 0
		t1846.name = "NemitsSickleCrit"
		do
		local t1849 = { Y = 10, X = 10, Z = 10 }
		t1846.hitbox = t1849
		end
		t1846.fhb = true
		t1846.imdd = 0
		t1846.duih = false
		t1846.rsd = 0
		t1846.umoa = false
		t1846.ibfc = false
		t1846.bfht = 0.3
		t1846.pfh = false
		t1846.pfht = 0.15
		t1846.after = 0
		t1846.dp = false
		t1846.imb = false
		t1846.phd = false
		t1846.smn = false
		t1846.phds = 0
		t1846.iae = false
		t1846.ha = true
		t1846.smod = "Flourish"
		t1846.imxd = 129
		t1846.drl = true
		t1846.nvfb = false
		t1846.aatk = false
		t1846.tag = "Critical"
		t1049["rbxassetid://75485891279258"] = t1846
		end
		do
		local t1850 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2363 = table.create(2)
		do
		local t1851 = { _type = "Start Slide", name = "1" }
		local t1852 = { Y = 300, X = 300, Z = 300 }
		t1851.hitbox = t1852
		t1851.when = 0
		t1851.ihbc = false
		local t1853 = { _type = "End Slide", name = "2" }
		local t1854 = { Y = 300, X = 300, Z = 300 }
		t1853.hitbox = t1854
		t1853.when = 500
		t1853.ihbc = false
		v2363[1] = t1851
		end
		v2363[2] = t1853
		t1850.actions = v2363
		t1850.ndfb = false
		t1850.nbfb = false
		t1850._id = "rbxassetid://72259757199810"
		t1850.mat = 2000
		t1850.rpue = false
		t1850.srpn = false
		t1850.punishable = 0
		t1850.name = "RegentLariat"
		do
		local t1855 = { Y = 0, X = 0, Z = 0 }
		t1850.hitbox = t1855
		end
		t1850.fhb = false
		t1850.imdd = 0
		t1850.duih = false
		t1850.rsd = 0
		t1850.umoa = false
		t1850.ibfc = false
		t1850.bfht = 0.3
		t1850.pfh = false
		t1850.pfht = 0.15
		t1850.after = 0
		t1850.dp = false
		t1850.imb = false
		t1850.phd = false
		t1850.smn = false
		t1850.phds = 0
		t1850.iae = false
		t1850.ha = true
		t1850.smod = v194
		t1850.imxd = 0
		t1850.drl = true
		t1850.nvfb = false
		t1850.aatk = false
		t1850.tag = v195
		t1049["rbxassetid://72259757199810"] = t1850
		end
		do
		local t1856 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2364 = table.create(1)
		do
		local t1857 = { _type = v193, name = "Release" }
		local t1858 = { Y = 15, X = 10, Z = 10 }
		t1857.hitbox = t1858
		t1857.when = 450
		t1857.ihbc = false
		v2364[1] = t1857
		end
		t1856.actions = v2364
		t1856.ndfb = false
		t1856.nbfb = false
		t1856._id = "rbxassetid://99450771029342"
		t1856.mat = 2000
		t1856.rpue = false
		t1856.srpn = false
		t1856.punishable = 0
		t1856.name = "BloodFoulerM1_2"
		do
		local t1859 = { Y = 0, X = 0, Z = 0 }
		t1856.hitbox = t1859
		end
		t1856.fhb = false
		t1856.imdd = 0
		t1856.duih = false
		t1856.rsd = 0
		t1856.umoa = true
		t1856.ibfc = false
		t1856.bfht = 0.3
		t1856.pfh = true
		t1856.pfht = 0.5000000596046448
		t1856.after = 0
		t1856.dp = false
		t1856.imb = false
		t1856.phd = false
		t1856.smn = false
		t1856.phds = 0.6
		t1856.iae = false
		t1856.ha = false
		t1856.smod = "WeaponTest"
		t1856.imxd = 72
		t1856.drl = true
		t1856.nvfb = true
		t1856.aatk = false
		t1856.tag = "M1"
		t1049["rbxassetid://99450771029342"] = t1856
		end
		do
		local t1860 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2365 = table.create(1)
		do
		local t1861 = { _type = v193, name = "1" }
		local t1862 = { Y = 0, X = 0, Z = 0 }
		t1861.hitbox = t1862
		t1861.when = 450
		t1861.ihbc = false
		v2365[1] = t1861
		end
		t1860.actions = v2365
		t1860.ndfb = false
		t1860.nbfb = false
		t1860._id = "rbxassetid://101776530870004"
		t1860.mat = 2000
		t1860.rpue = false
		t1860.srpn = false
		t1860.punishable = 0
		t1860.name = "TacetBOMB"
		do
		local t1863 = { Y = 152, X = 30, Z = 30 }
		t1860.hitbox = t1863
		end
		t1860.fhb = true
		t1860.imdd = 0
		t1860.duih = true
		t1860.rsd = 0
		t1860.umoa = false
		t1860.ibfc = true
		t1860.bfht = 0.3
		t1860.pfh = false
		t1860.pfht = 0.15
		t1860.after = 0
		t1860.dp = false
		t1860.imb = false
		t1860.phd = false
		t1860.smn = false
		t1860.phds = 0
		t1860.iae = true
		t1860.ha = false
		t1860.smod = "HeavenlyWind"
		t1860.imxd = 161
		t1860.drl = true
		t1860.nvfb = false
		t1860.aatk = false
		t1860.tag = "Mantra"
		t1049["rbxassetid://101776530870004"] = t1860
		end
		do
		local t1864 = {
			rpd = 0,
			hso = 5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8194213529",
			mat = 1200,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericFistAerial"
		}
		do
		local t1865 = { Y = 0, X = 0, Z = 0 }
		t1864.hitbox = t1865
		end
		t1864.fhb = true
		t1864.imdd = 0
		t1864.duih = false
		t1864.rsd = 0
		t1864.umoa = true
		t1864.ibfc = false
		t1864.bfht = 0.3
		t1864.pfh = true
		t1864.pfht = 0.15
		t1864.after = 0
		t1864.dp = false
		t1864.imb = false
		t1864.phd = true
		t1864.smn = false
		t1864.phds = 0
		t1864.iae = false
		t1864.ha = false
		t1864.smod = "WeaponAerialAttackTest"
		t1864.imxd = 72
		t1864.drl = true
		t1864.nvfb = true
		t1864.aatk = false
		t1864.tag = "M1"
		t1049["rbxassetid://8194213529"] = t1864
		end
		do
		local t1866 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2366 = table.create(1)
		do
		local t1867 = { _type = "Dodge", name = "Release" }
		local t1868 = { Y = 50, X = 36, Z = 36 }
		t1867.hitbox = t1868
		t1867.when = 900
		t1867.ihbc = false
		v2366[1] = t1867
		end
		t1866.actions = v2366
		t1866.ndfb = false
		t1866.nbfb = false
		t1866._id = "rbxassetid://13413457604"
		t1866.mat = 2000
		t1866.rpue = false
		t1866.srpn = false
		t1866.punishable = 0
		t1866.name = "RadiantDawn"
		do
		local t1869 = { Y = 0, X = 0, Z = 0 }
		t1866.hitbox = t1869
		end
		t1866.fhb = false
		t1866.imdd = 0
		t1866.duih = false
		t1866.rsd = 0
		t1866.umoa = false
		t1866.ibfc = false
		t1866.bfht = 0.3
		t1866.pfh = false
		t1866.pfht = 0.15
		t1866.after = 0
		t1866.dp = false
		t1866.imb = false
		t1866.phd = false
		t1866.smn = false
		t1866.phds = 0
		t1866.iae = false
		t1866.ha = false
		t1866.smod = v194
		t1866.imxd = 172
		t1866.drl = true
		t1866.nvfb = false
		t1866.aatk = false
		t1866.tag = "Mantra"
		t1049["rbxassetid://13413457604"] = t1866
		end
		do
		local t1870 = {
			rpd = 0,
			hso = -5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9484850093",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericFlourish"
		}
		do
		local t1871 = { Y = 0, X = 0, Z = 0 }
		t1870.hitbox = t1871
		end
		t1870.fhb = false
		t1870.imdd = 0
		t1870.duih = false
		t1870.rsd = 0
		t1870.umoa = true
		t1870.ibfc = false
		t1870.bfht = 0.3
		t1870.pfh = true
		t1870.pfht = 0.5
		t1870.after = 0
		t1870.dp = false
		t1870.imb = false
		t1870.phd = false
		t1870.smn = false
		t1870.phds = 0.6
		t1870.iae = true
		t1870.ha = false
		t1870.smod = "WeaponFlourishTest"
		t1870.imxd = 72
		t1870.drl = true
		t1870.nvfb = true
		t1870.aatk = false
		t1870.tag = "M1"
		t1049["rbxassetid://9484850093"] = t1870
		end
		do
		local t1872 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9481395855",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ArcBeaaaaaam"
		}
		do
		local t1873 = { Y = 0, X = 0, Z = 0 }
		t1872.hitbox = t1873
		end
		t1872.fhb = true
		t1872.imdd = 0
		t1872.duih = false
		t1872.rsd = 0
		t1872.umoa = true
		t1872.ibfc = false
		t1872.bfht = 0.3
		t1872.pfh = false
		t1872.pfht = 0.15
		t1872.after = 0
		t1872.dp = false
		t1872.imb = false
		t1872.phd = false
		t1872.smn = false
		t1872.phds = 0
		t1872.iae = true
		t1872.ha = false
		t1872.smod = "ArcBeam"
		t1872.imxd = 183
		t1872.drl = true
		t1872.nvfb = false
		t1872.aatk = false
		t1872.tag = "Mantra"
		t1049["rbxassetid://9481395855"] = t1872
		end
		do
		local t1874 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2367 = table.create(1)
		do
		local t1875 = { _type = v193, name = "Release" }
		local t1876 = { Y = 41, X = 21, Z = 21 }
		t1875.hitbox = t1876
		t1875.when = 300
		t1875.ihbc = false
		v2367[1] = t1875
		end
		t1874.actions = v2367
		t1874.ndfb = false
		t1874.nbfb = false
		t1874._id = "rbxassetid://139898407143891"
		t1874.mat = 2000
		t1874.rpue = false
		t1874.srpn = false
		t1874.punishable = 0
		t1874.name = "VanguardAirKick"
		do
		local t1877 = { Y = 0, X = 0, Z = 0 }
		t1874.hitbox = t1877
		end
		t1874.fhb = true
		t1874.imdd = 0
		t1874.duih = false
		t1874.rsd = 0
		t1874.umoa = false
		t1874.ibfc = false
		t1874.bfht = 0
		t1874.pfh = false
		t1874.pfht = 0.15
		t1874.after = 0
		t1874.dp = false
		t1874.imb = false
		t1874.phd = false
		t1874.smn = false
		t1874.phds = 0
		t1874.iae = false
		t1874.ha = false
		t1874.smod = v194
		t1874.imxd = 64
		t1874.drl = true
		t1874.nvfb = false
		t1874.aatk = false
		t1874.tag = "Mantra"
		t1049["rbxassetid://139898407143891"] = t1874
		end
		do
		local t1878 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://14181944470",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "CloseShave"
		}
		do
		local t1879 = { Y = 90, X = 50, Z = 50 }
		t1878.hitbox = t1879
		end
		t1878.fhb = true
		t1878.imdd = 0
		t1878.duih = true
		t1878.rsd = 0
		t1878.umoa = true
		t1878.ibfc = false
		t1878.bfht = 0.3
		t1878.pfh = true
		t1878.pfht = 0.15
		t1878.after = 0
		t1878.dp = false
		t1878.imb = false
		t1878.phd = false
		t1878.smn = false
		t1878.phds = 0
		t1878.iae = false
		t1878.ha = false
		t1878.smod = "CloseShave"
		t1878.imxd = 282
		t1878.drl = true
		t1878.nvfb = false
		t1878.aatk = false
		t1878.tag = "Mantra"
		t1049["rbxassetid://14181944470"] = t1878
		end
		do
		local t1880 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2368 = table.create(1)
		do
		local t1881 = { _type = v193, name = "1" }
		local t1882 = { Y = 300, X = 300, Z = 300 }
		t1881.hitbox = t1882
		t1881.when = 5350
		t1881.ihbc = false
		v2368[1] = t1881
		end
		t1880.actions = v2368
		t1880.ndfb = false
		t1880.nbfb = false
		t1880._id = "rbxassetid://96971457742631"
		t1880.mat = 2000
		t1880.rpue = false
		t1880.srpn = false
		t1880.punishable = 0
		t1880.name = "WSRoar"
		do
		local t1883 = { Y = 0, X = 0, Z = 0 }
		t1880.hitbox = t1883
		end
		t1880.fhb = false
		t1880.imdd = 0
		t1880.duih = false
		t1880.rsd = 0
		t1880.umoa = true
		t1880.ibfc = false
		t1880.bfht = 0.3
		t1880.pfh = false
		t1880.pfht = 0.15
		t1880.after = 0
		t1880.dp = false
		t1880.imb = false
		t1880.phd = false
		t1880.smn = false
		t1880.phds = 0
		t1880.iae = false
		t1880.ha = true
		t1880.smod = "WSRoar"
		t1880.imxd = 625
		t1880.drl = true
		t1880.nvfb = false
		t1880.aatk = false
		t1880.tag = v195
		t1049["rbxassetid://96971457742631"] = t1880
		end
		do
		local t1884 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2369 = table.create(1)
		do
		local t1885 = { _type = v193, name = "1" }
		local t1886 = { Y = 33, X = 33, Z = 33 }
		t1885.hitbox = t1886
		t1885.when = 100
		t1885.ihbc = false
		v2369[1] = t1885
		end
		t1884.actions = v2369
		t1884.ndfb = false
		t1884.nbfb = false
		t1884._id = "rbxassetid://7666455222"
		t1884.mat = 2000
		t1884.rpue = false
		t1884.srpn = false
		t1884.punishable = 0
		t1884.name = "WindBlade"
		do
		local t1887 = { Y = 0, X = 0, Z = 0 }
		t1884.hitbox = t1887
		end
		t1884.fhb = false
		t1884.imdd = 0
		t1884.duih = false
		t1884.rsd = 0
		t1884.umoa = false
		t1884.ibfc = false
		t1884.bfht = 0.3
		t1884.pfh = false
		t1884.pfht = 0.15
		t1884.after = 0
		t1884.dp = false
		t1884.imb = false
		t1884.phd = false
		t1884.smn = false
		t1884.phds = 0
		t1884.iae = false
		t1884.ha = false
		t1884.smod = v194
		t1884.imxd = 53
		t1884.drl = true
		t1884.nvfb = false
		t1884.aatk = false
		t1884.tag = "Mantra"
		t1049["rbxassetid://7666455222"] = t1884
		end
		do
		local t1888 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2370 = table.create(1)
		do
		local t1889 = { _type = v193, name = "1" }
		local t1890 = { Y = 0, X = 0, Z = 0 }
		t1889.hitbox = t1890
		t1889.when = 200
		t1889.ihbc = false
		v2370[1] = t1889
		end
		t1888.actions = v2370
		t1888.ndfb = false
		t1888.nbfb = false
		t1888._id = "rbxassetid://6017418456"
		t1888.mat = 2000
		t1888.rpue = false
		t1888.srpn = false
		t1888.punishable = 0
		t1888.name = "GaleLungeGo"
		do
		local t1891 = { Y = 15, X = 25, Z = 26 }
		t1888.hitbox = t1891
		end
		t1888.fhb = true
		t1888.imdd = 9
		t1888.duih = true
		t1888.rsd = 0
		t1888.umoa = false
		t1888.ibfc = false
		t1888.bfht = 0.3
		t1888.pfh = false
		t1888.pfht = 0.15
		t1888.after = 0
		t1888.dp = false
		t1888.imb = false
		t1888.phd = false
		t1888.smn = false
		t1888.phds = 0
		t1888.iae = false
		t1888.ha = false
		t1888.smod = v194
		t1888.imxd = 118
		t1888.drl = true
		t1888.nvfb = false
		t1888.aatk = false
		t1888.tag = "Mantra"
		t1049["rbxassetid://6017418456"] = t1888
		end
		do
		local t1892 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2371 = table.create(1)
		do
		local t1893 = { _type = v193, name = "1" }
		local t1894 = { Y = 75, X = 21, Z = 21 }
		t1893.hitbox = t1894
		t1893.when = 750
		t1893.ihbc = false
		v2371[1] = t1893
		end
		t1892.actions = v2371
		t1892.ndfb = false
		t1892.nbfb = false
		t1892._id = "rbxassetid://14428522483"
		t1892.mat = 2000
		t1892.rpue = false
		t1892.srpn = false
		t1892.punishable = 0
		t1892.name = "ViciousDescent"
		do
		local t1895 = { Y = 175, X = 21, Z = 21 }
		t1892.hitbox = t1895
		end
		t1892.fhb = false
		t1892.imdd = 0
		t1892.duih = true
		t1892.rsd = 0
		t1892.umoa = false
		t1892.ibfc = false
		t1892.bfht = 0.3
		t1892.pfh = false
		t1892.pfht = 0.15
		t1892.after = 0
		t1892.dp = false
		t1892.imb = false
		t1892.phd = false
		t1892.smn = false
		t1892.phds = 0
		t1892.iae = false
		t1892.ha = false
		t1892.smod = v194
		t1892.imxd = 107
		t1892.drl = true
		t1892.nvfb = false
		t1892.aatk = false
		t1892.tag = "Mantra"
		t1049["rbxassetid://14428522483"] = t1892
		end
		do
		local t1896 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2372 = table.create(1)
		do
		local t1897 = { _type = v193, name = "Release" }
		local t1898 = { Y = 25, X = 15, Z = 20 }
		t1897.hitbox = t1898
		t1897.when = 550
		t1897.ihbc = false
		v2372[1] = t1897
		end
		t1896.actions = v2372
		t1896.ndfb = false
		t1896.nbfb = false
		t1896._id = "rbxassetid://9681421310"
		t1896.mat = 2000
		t1896.rpue = false
		t1896.srpn = false
		t1896.punishable = 0
		t1896.name = "BoneBoyArmSweep1"
		do
		local t1899 = { Y = 0, X = 0, Z = 0 }
		t1896.hitbox = t1899
		end
		t1896.fhb = true
		t1896.imdd = 0
		t1896.duih = false
		t1896.rsd = 0
		t1896.umoa = false
		t1896.ibfc = false
		t1896.bfht = 0.3
		t1896.pfh = false
		t1896.pfht = 0.15
		t1896.after = 0
		t1896.dp = false
		t1896.imb = false
		t1896.phd = false
		t1896.smn = false
		t1896.phds = 0
		t1896.iae = false
		t1896.ha = true
		t1896.smod = v194
		t1896.imxd = 96
		t1896.drl = true
		t1896.nvfb = false
		t1896.aatk = false
		t1896.tag = v195
		t1049["rbxassetid://9681421310"] = t1896
		end
		do
		local t1900 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2373 = table.create(1)
		do
		local t1901 = { _type = v193, name = "Release" }
		local t1902 = { Y = 300, X = 10, Z = 10 }
		t1901.hitbox = t1902
		t1901.when = 850
		t1901.ihbc = false
		v2373[1] = t1901
		end
		t1900.actions = v2373
		t1900.ndfb = false
		t1900.nbfb = false
		t1900._id = "rbxassetid://13262891882"
		t1900.mat = 2000
		t1900.rpue = false
		t1900.srpn = false
		t1900.punishable = 0
		t1900.name = "MetalLegDrop"
		do
		local t1903 = { Y = 0, X = 0, Z = 0 }
		t1900.hitbox = t1903
		end
		t1900.fhb = false
		t1900.imdd = 0
		t1900.duih = false
		t1900.rsd = 0
		t1900.umoa = true
		t1900.ibfc = false
		t1900.bfht = 0.3
		t1900.pfh = false
		t1900.pfht = 0.15
		t1900.after = 0
		t1900.dp = false
		t1900.imb = false
		t1900.phd = false
		t1900.smn = false
		t1900.phds = 0
		t1900.iae = true
		t1900.ha = false
		t1900.smod = "MetalKickNormal"
		t1900.imxd = 53
		t1900.drl = true
		t1900.nvfb = false
		t1900.aatk = false
		t1900.tag = "Mantra"
		t1049["rbxassetid://13262891882"] = t1900
		end
		do
		local t1904 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2374 = table.create(1)
		do
		local t1905 = { _type = v193, name = "1" }
		local t1906 = { Y = 71, X = 71, Z = 71 }
		t1905.hitbox = t1906
		t1905.when = 700
		t1905.ihbc = false
		v2374[1] = t1905
		end
		t1904.actions = v2374
		t1904.ndfb = true
		t1904.nbfb = false
		t1904._id = "rbxassetid://89507864905366"
		t1904.mat = 2000
		t1904.rpue = false
		t1904.srpn = false
		t1904.punishable = 0
		t1904.name = "TitusWarCry"
		do
		local t1907 = { Y = 0, X = 0, Z = 0 }
		t1904.hitbox = t1907
		end
		t1904.fhb = false
		t1904.imdd = 0
		t1904.duih = false
		t1904.rsd = 0
		t1904.umoa = false
		t1904.ibfc = false
		t1904.bfht = 0.3
		t1904.pfh = false
		t1904.pfht = 0.15
		t1904.after = 0
		t1904.dp = false
		t1904.imb = false
		t1904.phd = false
		t1904.smn = false
		t1904.phds = 0
		t1904.iae = false
		t1904.ha = true
		t1904.smod = v194
		t1904.imxd = 193
		t1904.drl = true
		t1904.nvfb = false
		t1904.aatk = false
		t1904.tag = v195
		t1049["rbxassetid://89507864905366"] = t1904
		end
		do
		local t1908 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2375 = table.create(1)
		do
		local t1909 = { _type = v193, name = "1" }
		local t1910 = { Y = 14, X = 36, Z = 18 }
		t1909.hitbox = t1910
		t1909.when = 180
		t1909.ihbc = false
		v2375[1] = t1909
		end
		t1908.actions = v2375
		t1908.ndfb = false
		t1908.nbfb = false
		t1908._id = "rbxassetid://9470822568"
		t1908.mat = 2000
		t1908.rpue = false
		t1908.srpn = false
		t1908.punishable = 0
		t1908.name = "ShadeBringer2"
		do
		local t1911 = { Y = 0, X = 0, Z = 0 }
		t1908.hitbox = t1911
		end
		t1908.fhb = true
		t1908.imdd = 0
		t1908.duih = false
		t1908.rsd = 0
		t1908.umoa = false
		t1908.ibfc = false
		t1908.bfht = 0.3
		t1908.pfh = true
		t1908.pfht = 0.15
		t1908.after = 0
		t1908.dp = false
		t1908.imb = false
		t1908.phd = false
		t1908.smn = false
		t1908.phds = 0
		t1908.iae = false
		t1908.ha = false
		t1908.smod = v194
		t1908.imxd = 53
		t1908.drl = true
		t1908.nvfb = false
		t1908.aatk = false
		t1908.tag = "Mantra"
		t1049["rbxassetid://9470822568"] = t1908
		end
		do
		local t1912 = { rpd = 0, hso = 7, ieae = false, iapf = false }
		local v2376 = table.create(1)
		do
		local t1913 = { _type = v193, name = "1" }
		local t1914 = { Y = 10, X = 15, Z = 21 }
		t1913.hitbox = t1914
		t1913.when = 400
		t1913.ihbc = false
		v2376[1] = t1913
		end
		t1912.actions = v2376
		t1912.ndfb = false
		t1912.nbfb = true
		t1912._id = "rbxassetid://8249271040"
		t1912.mat = 2000
		t1912.rpue = false
		t1912.srpn = false
		t1912.punishable = 0
		t1912.name = "RapierCritical"
		do
		local t1915 = { Y = 10, X = 23, Z = 21 }
		t1912.hitbox = t1915
		end
		t1912.fhb = true
		t1912.imdd = 0
		t1912.duih = true
		t1912.rsd = 0
		t1912.umoa = false
		t1912.ibfc = false
		t1912.bfht = 0.3
		t1912.pfh = false
		t1912.pfht = 0.15
		t1912.after = 0
		t1912.dp = false
		t1912.imb = false
		t1912.phd = false
		t1912.smn = false
		t1912.phds = 0
		t1912.iae = false
		t1912.ha = true
		t1912.smod = "RapierCritical"
		t1912.imxd = 32
		t1912.drl = true
		t1912.nvfb = false
		t1912.aatk = false
		t1912.tag = "Critical"
		t1049["rbxassetid://8249271040"] = t1912
		end
		do
		local t1916 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2377 = table.create(1)
		do
		local t1917 = { _type = v193, name = "1" }
		local t1918 = { Y = 16, X = 16, Z = 16 }
		t1917.hitbox = t1918
		t1917.when = 533
		t1917.ihbc = false
		v2377[1] = t1917
		end
		t1916.actions = v2377
		t1916.ndfb = false
		t1916.nbfb = false
		t1916._id = "rbxassetid://122256431354649"
		t1916.mat = 2000
		t1916.rpue = false
		t1916.srpn = false
		t1916.punishable = 0
		t1916.name = "1_GenericGreatcannon2"
		do
		local t1919 = { Y = 0, X = 0, Z = 0 }
		t1916.hitbox = t1919
		end
		t1916.fhb = false
		t1916.imdd = 0
		t1916.duih = false
		t1916.rsd = 0
		t1916.umoa = true
		t1916.ibfc = false
		t1916.bfht = 0.3
		t1916.pfh = true
		t1916.pfht = 0.5000000596046448
		t1916.after = 0
		t1916.dp = false
		t1916.imb = false
		t1916.phd = false
		t1916.smn = false
		t1916.phds = 0.6
		t1916.iae = false
		t1916.ha = false
		t1916.smod = "WeaponTest"
		t1916.imxd = 72
		t1916.drl = true
		t1916.nvfb = true
		t1916.aatk = false
		t1916.tag = "M1"
		t1049["rbxassetid://122256431354649"] = t1916
		end
		do
		local t1920 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2378 = table.create(1)
		do
		local t1921 = { _type = v193, name = "1" }
		local t1922 = { Y = 16, X = 16, Z = 16 }
		t1921.hitbox = t1922
		t1921.when = 533
		t1921.ihbc = false
		v2378[1] = t1921
		end
		t1920.actions = v2378
		t1920.ndfb = false
		t1920.nbfb = false
		t1920._id = "rbxassetid://100190998225588"
		t1920.mat = 2000
		t1920.rpue = false
		t1920.srpn = false
		t1920.punishable = 0
		t1920.name = "1_GenericTwinblade2"
		do
		local t1923 = { Y = 0, X = 0, Z = 0 }
		t1920.hitbox = t1923
		end
		t1920.fhb = false
		t1920.imdd = 0
		t1920.duih = false
		t1920.rsd = 0
		t1920.umoa = true
		t1920.ibfc = false
		t1920.bfht = 0.3
		t1920.pfh = true
		t1920.pfht = 0.5000000596046448
		t1920.after = 0
		t1920.dp = false
		t1920.imb = false
		t1920.phd = false
		t1920.smn = false
		t1920.phds = 0.6
		t1920.iae = false
		t1920.ha = false
		t1920.smod = "WeaponTest"
		t1920.imxd = 72
		t1920.drl = true
		t1920.nvfb = true
		t1920.aatk = false
		t1920.tag = "M1"
		t1049["rbxassetid://100190998225588"] = t1920
		end
		do
		local t1924 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2379 = table.create(1)
		do
		local t1925 = { _type = v193, name = "Release" }
		local t1926 = { Y = 40, X = 40, Z = 40 }
		t1925.hitbox = t1926
		t1925.when = 1100
		t1925.ihbc = false
		v2379[1] = t1925
		end
		t1924.actions = v2379
		t1924.ndfb = false
		t1924.nbfb = false
		t1924._id = "rbxassetid://8176091986"
		t1924.mat = 2000
		t1924.rpue = false
		t1924.srpn = false
		t1924.punishable = 0
		t1924.name = "CrabboSlam"
		do
		local t1927 = { Y = 0, X = 0, Z = 0 }
		t1924.hitbox = t1927
		end
		t1924.fhb = true
		t1924.imdd = 0
		t1924.duih = false
		t1924.rsd = 0
		t1924.umoa = false
		t1924.ibfc = false
		t1924.bfht = 0.3
		t1924.pfh = false
		t1924.pfht = 0.15
		t1924.after = 0
		t1924.dp = false
		t1924.imb = false
		t1924.phd = false
		t1924.smn = false
		t1924.phds = 0
		t1924.iae = false
		t1924.ha = false
		t1924.smod = v194
		t1924.imxd = 107
		t1924.drl = true
		t1924.nvfb = false
		t1924.aatk = false
		t1924.tag = v195
		t1049["rbxassetid://8176091986"] = t1924
		end
		do
		local t1928 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2380 = table.create(1)
		do
		local t1929 = { _type = "Dodge", name = "1" }
		local t1930 = { Y = 25, X = 16, Z = 16 }
		t1929.hitbox = t1930
		t1929.when = 400
		t1929.ihbc = false
		v2380[1] = t1929
		end
		t1928.actions = v2380
		t1928.ndfb = false
		t1928.nbfb = false
		t1928._id = "rbxassetid://10451138202"
		t1928.mat = 2000
		t1928.rpue = false
		t1928.srpn = false
		t1928.punishable = 0
		t1928.name = "BruteSwipe1"
		do
		local t1931 = { Y = 0, X = 0, Z = 0 }
		t1928.hitbox = t1931
		end
		t1928.fhb = true
		t1928.imdd = 0
		t1928.duih = false
		t1928.rsd = 0
		t1928.umoa = false
		t1928.ibfc = false
		t1928.bfht = 0.3
		t1928.pfh = false
		t1928.pfht = 0.15
		t1928.after = 0
		t1928.dp = false
		t1928.imb = false
		t1928.phd = false
		t1928.smn = false
		t1928.phds = 0
		t1928.iae = false
		t1928.ha = true
		t1928.smod = v194
		t1928.imxd = 75
		t1928.drl = true
		t1928.nvfb = false
		t1928.aatk = false
		t1928.tag = v195
		t1049["rbxassetid://10451138202"] = t1928
		end
		do
		local t1932 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2381 = table.create(1)
		do
		local t1933 = { _type = "Forced Full Dodge", name = "1" }
		local t1934 = { Y = 0, X = 0, Z = 0 }
		t1933.hitbox = t1934
		t1933.when = 0
		t1933.ihbc = false
		v2381[1] = t1933
		end
		t1932.actions = v2381
		t1932.ndfb = false
		t1932.nbfb = false
		t1932._id = "rbxassetid://87546275535152"
		t1932.mat = 2000
		t1932.rpue = false
		t1932.srpn = false
		t1932.punishable = 0
		t1932.name = "Veinbreaker"
		do
		local t1935 = { Y = 12, X = 15, Z = 24 }
		t1932.hitbox = t1935
		end
		t1932.fhb = true
		t1932.imdd = 0
		t1932.duih = false
		t1932.rsd = 0
		t1932.umoa = true
		t1932.ibfc = false
		t1932.bfht = 0.3
		t1932.pfh = true
		t1932.pfht = 0.15
		t1932.after = 0
		t1932.dp = false
		t1932.imb = false
		t1932.phd = false
		t1932.smn = false
		t1932.phds = 0
		t1932.iae = false
		t1932.ha = false
		t1932.smod = "Veinbreaker"
		t1932.imxd = 64
		t1932.drl = true
		t1932.nvfb = false
		t1932.aatk = false
		t1932.tag = "Mantra"
		t1049["rbxassetid://87546275535152"] = t1932
		end
		do
		local t1936 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2382 = table.create(2)
		do
		local t1937 = { _type = "Start Block", name = "1" }
		local t1938 = { Y = 0, X = 0, Z = 0 }
		t1937.hitbox = t1938
		t1937.when = 350
		t1937.ihbc = false
		local t1939 = { _type = "End Block", name = "2" }
		local t1940 = { Y = 50, X = 50, Z = 50 }
		t1939.hitbox = t1940
		t1939.when = 3100
		t1939.ihbc = false
		v2382[1] = t1937
		end
		v2382[2] = t1939
		t1936.actions = v2382
		t1936.ndfb = false
		t1936.nbfb = false
		t1936._id = "rbxassetid://16337192866"
		t1936.mat = 2000
		t1936.rpue = false
		t1936.srpn = false
		t1936.punishable = 0
		t1936.name = "IceCarveSpin"
		do
		local t1941 = { Y = 20, X = 23, Z = 23 }
		t1936.hitbox = t1941
		end
		t1936.fhb = false
		t1936.imdd = 0
		t1936.duih = true
		t1936.rsd = 0
		t1936.umoa = false
		t1936.ibfc = false
		t1936.bfht = 0.3
		t1936.pfh = false
		t1936.pfht = 0.15
		t1936.after = 0
		t1936.dp = false
		t1936.imb = false
		t1936.phd = false
		t1936.smn = false
		t1936.phds = 0
		t1936.iae = true
		t1936.ha = false
		t1936.smod = v194
		t1936.imxd = 140
		t1936.drl = true
		t1936.nvfb = false
		t1936.aatk = false
		t1936.tag = "Mantra"
		t1049["rbxassetid://16337192866"] = t1936
		end
		do
		local t1942 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2383 = table.create(5)
		do
		local t1943 = { _type = v193, name = "1" }
		local t1944 = { Y = 32, X = 31, Z = 31 }
		t1943.hitbox = t1944
		t1943.when = 475
		t1943.ihbc = false
		local t1945 = { _type = v193, name = "3" }
		local t1946 = { Y = 32, X = 31, Z = 31 }
		t1945.hitbox = t1946
		t1945.when = 1990
		t1945.ihbc = false
		local t1947 = { _type = v193, name = "2" }
		local t1948 = { Y = 32, X = 31, Z = 31 }
		t1947.hitbox = t1948
		t1947.when = 1175
		t1947.ihbc = false
		local t1949 = { _type = v193, name = "5" }
		local t1950 = { Y = 32, X = 31, Z = 31 }
		t1949.hitbox = t1950
		t1949.when = 2300
		t1949.ihbc = false
		local t1951 = { _type = v193, name = "4" }
		local t1952 = { Y = 32, X = 31, Z = 31 }
		t1951.hitbox = t1952
		t1951.when = 3025
		t1951.ihbc = false
		v2383[1] = t1943
		end
		v2383[2] = t1945
		v2383[3] = t1947
		v2383[4] = t1949
		v2383[5] = t1951
		t1942.actions = v2383
		t1942.ndfb = false
		t1942.nbfb = false
		t1942._id = "rbxassetid://80367812090420"
		t1942.mat = 2000
		t1942.rpue = false
		t1942.srpn = false
		t1942.punishable = 0
		t1942.name = "RatKingDashCombo"
		do
		local t1953 = { Y = 0, X = 0, Z = 0 }
		t1942.hitbox = t1953
		end
		t1942.fhb = true
		t1942.imdd = 0
		t1942.duih = false
		t1942.rsd = 0
		t1942.umoa = false
		t1942.ibfc = false
		t1942.bfht = 0.3
		t1942.pfh = false
		t1942.pfht = 0.15
		t1942.after = 0
		t1942.dp = false
		t1942.imb = false
		t1942.phd = false
		t1942.smn = false
		t1942.phds = 0
		t1942.iae = false
		t1942.ha = true
		t1942.smod = v194
		t1942.imxd = 150
		t1942.drl = true
		t1942.nvfb = false
		t1942.aatk = false
		t1942.tag = v195
		t1049["rbxassetid://80367812090420"] = t1942
		end
		do
		local t1954 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2384 = table.create(1)
		do
		local t1955 = { _type = v193, name = "1" }
		local t1956 = { Y = 0, X = 0, Z = 0 }
		t1955.hitbox = t1956
		t1955.when = 575
		t1955.ihbc = false
		v2384[1] = t1955
		end
		t1954.actions = v2384
		t1954.ndfb = false
		t1954.nbfb = false
		t1954._id = "rbxassetid://8215751569"
		t1954.mat = 600
		t1954.rpue = false
		t1954.srpn = false
		t1954.punishable = 0
		t1954.name = "FlameLeapReversal"
		do
		local t1957 = { Y = 45, X = 20, Z = 20 }
		t1954.hitbox = t1957
		end
		t1954.fhb = false
		t1954.imdd = 0
		t1954.duih = true
		t1954.rsd = 0
		t1954.umoa = false
		t1954.ibfc = false
		t1954.bfht = 0.3
		t1954.pfh = false
		t1954.pfht = 0.15
		t1954.after = 0
		t1954.dp = false
		t1954.imb = false
		t1954.phd = false
		t1954.smn = false
		t1954.phds = 0
		t1954.iae = false
		t1954.ha = false
		t1954.smod = v194
		t1954.imxd = 118
		t1954.drl = true
		t1954.nvfb = false
		t1954.aatk = false
		t1954.tag = "Mantra"
		t1049["rbxassetid://8215751569"] = t1954
		end
		do
		local t1958 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2385 = table.create(2)
		do
		local t1959 = { _type = "Start Slide", name = "1" }
		local t1960 = { Y = 300, X = 300, Z = 300 }
		t1959.hitbox = t1960
		t1959.when = 0
		t1959.ihbc = false
		local t1961 = { _type = "End Slide", name = "2" }
		local t1962 = { Y = 300, X = 300, Z = 300 }
		t1961.hitbox = t1962
		t1961.when = 500
		t1961.ihbc = false
		v2385[1] = t1959
		end
		v2385[2] = t1961
		t1958.actions = v2385
		t1958.ndfb = false
		t1958.nbfb = false
		t1958._id = "rbxassetid://123267446325415"
		t1958.mat = 2000
		t1958.rpue = false
		t1958.srpn = false
		t1958.punishable = 0
		t1958.name = "RegentBreakdance"
		do
		local t1963 = { Y = 72, X = 84, Z = 85 }
		t1958.hitbox = t1963
		end
		t1958.fhb = false
		t1958.imdd = 0
		t1958.duih = false
		t1958.rsd = 0
		t1958.umoa = false
		t1958.ibfc = false
		t1958.bfht = 0.3
		t1958.pfh = false
		t1958.pfht = 0.15
		t1958.after = 0
		t1958.dp = false
		t1958.imb = false
		t1958.phd = false
		t1958.smn = false
		t1958.phds = 0
		t1958.iae = false
		t1958.ha = true
		t1958.smod = v194
		t1958.imxd = 959
		t1958.drl = true
		t1958.nvfb = false
		t1958.aatk = false
		t1958.tag = v195
		t1049["rbxassetid://123267446325415"] = t1958
		end
		do
		local t1964 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2386 = table.create(1)
		do
		local t1965 = { _type = v193, name = "Release" }
		local t1966 = { Y = 15, X = 10, Z = 15 }
		t1965.hitbox = t1966
		t1965.when = 850
		t1965.ihbc = false
		v2386[1] = t1965
		end
		t1964.actions = v2386
		t1964.ndfb = false
		t1964.nbfb = false
		t1964._id = "rbxassetid://9422296675"
		t1964.mat = 2000
		t1964.rpue = false
		t1964.srpn = false
		t1964.punishable = 0
		t1964.name = "CarbuncleLeap"
		do
		local t1967 = { Y = 0, X = 0, Z = 0 }
		t1964.hitbox = t1967
		end
		t1964.fhb = true
		t1964.imdd = 0
		t1964.duih = false
		t1964.rsd = 0
		t1964.umoa = false
		t1964.ibfc = false
		t1964.bfht = 0.3
		t1964.pfh = false
		t1964.pfht = 0.15
		t1964.after = 0
		t1964.dp = false
		t1964.imb = false
		t1964.phd = false
		t1964.smn = false
		t1964.phds = 0
		t1964.iae = false
		t1964.ha = true
		t1964.smod = v194
		t1964.imxd = 32
		t1964.drl = true
		t1964.nvfb = false
		t1964.aatk = false
		t1964.tag = v195
		t1049["rbxassetid://9422296675"] = t1964
		end
		do
		local t1968 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2387 = table.create(1)
		do
		local t1969 = { _type = v193, name = "1" }
		local t1970 = { Y = 300, X = 170, Z = 225 }
		t1969.hitbox = t1970
		t1969.when = 1450
		t1969.ihbc = false
		v2387[1] = t1969
		end
		t1968.actions = v2387
		t1968.ndfb = false
		t1968.nbfb = false
		t1968._id = "rbxassetid://11508725111"
		t1968.mat = 2000
		t1968.rpue = false
		t1968.srpn = false
		t1968.punishable = 0
		t1968.name = "EthironPunch"
		do
		local t1971 = { Y = 0, X = 0, Z = 0 }
		t1968.hitbox = t1971
		end
		t1968.fhb = true
		t1968.imdd = 0
		t1968.duih = false
		t1968.rsd = 0
		t1968.umoa = false
		t1968.ibfc = false
		t1968.bfht = 0.3
		t1968.pfh = false
		t1968.pfht = 0.15
		t1968.after = 0
		t1968.dp = false
		t1968.imb = false
		t1968.phd = false
		t1968.smn = false
		t1968.phds = 0
		t1968.iae = false
		t1968.ha = true
		t1968.smod = v194
		t1968.imxd = 517
		t1968.drl = true
		t1968.nvfb = false
		t1968.aatk = false
		t1968.tag = v195
		t1049["rbxassetid://11508725111"] = t1968
		end
		do
		local t1972 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6432920452",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "2_GenericPistol2"
		}
		do
		local t1973 = { Y = 0, X = 0, Z = 0 }
		t1972.hitbox = t1973
		end
		t1972.fhb = false
		t1972.imdd = 0
		t1972.duih = false
		t1972.rsd = 0
		t1972.umoa = true
		t1972.ibfc = false
		t1972.bfht = 0.3
		t1972.pfh = true
		t1972.pfht = 0.5000000596046448
		t1972.after = 0
		t1972.dp = false
		t1972.imb = false
		t1972.phd = false
		t1972.smn = false
		t1972.phds = 0.6
		t1972.iae = false
		t1972.ha = false
		t1972.smod = "WeaponTest"
		t1972.imxd = 72
		t1972.drl = true
		t1972.nvfb = true
		t1972.aatk = false
		t1972.tag = "M1"
		t1049["rbxassetid://6432920452"] = t1972
		end
		do
		local t1974 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2388 = table.create(2)
		do
		local t1975 = { _type = "Start Block", name = "Release" }
		local t1976 = { Y = 50, X = 40, Z = 40 }
		t1975.hitbox = t1976
		t1975.when = 500
		t1975.ihbc = false
		local t1977 = { _type = "End Block", name = "End" }
		local t1978 = { Y = 300, X = 300, Z = 300 }
		t1977.hitbox = t1978
		t1977.when = 900
		t1977.ihbc = false
		v2388[1] = t1975
		end
		v2388[2] = t1977
		t1974.actions = v2388
		t1974.ndfb = false
		t1974.nbfb = false
		t1974._id = "rbxassetid://9921853885"
		t1974.mat = 2000
		t1974.rpue = false
		t1974.srpn = false
		t1974.punishable = 0
		t1974.name = "KingCroccoSlam"
		do
		local t1979 = { Y = 0, X = 0, Z = 0 }
		t1974.hitbox = t1979
		end
		t1974.fhb = true
		t1974.imdd = 0
		t1974.duih = false
		t1974.rsd = 0
		t1974.umoa = false
		t1974.ibfc = false
		t1974.bfht = 0.3
		t1974.pfh = false
		t1974.pfht = 0.15
		t1974.after = 0
		t1974.dp = false
		t1974.imb = false
		t1974.phd = false
		t1974.smn = false
		t1974.phds = 0
		t1974.iae = false
		t1974.ha = false
		t1974.smod = "KingThresherSlam"
		t1974.imxd = 118
		t1974.drl = true
		t1974.nvfb = false
		t1974.aatk = false
		t1974.tag = v195
		t1049["rbxassetid://9921853885"] = t1974
		end
		do
		local t1980 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2389 = table.create(1)
		do
		local t1981 = { _type = v193, name = "1" }
		local t1982 = { Y = 31, X = 31, Z = 31 }
		t1981.hitbox = t1982
		t1981.when = 400
		t1981.ihbc = false
		v2389[1] = t1981
		end
		t1980.actions = v2389
		t1980.ndfb = false
		t1980.nbfb = true
		t1980._id = "rbxassetid://15118919161"
		t1980.mat = 2000
		t1980.rpue = false
		t1980.srpn = false
		t1980.punishable = 0
		t1980.name = "LFTCrit4"
		do
		local t1983 = { Y = 0, X = 0, Z = 0 }
		t1980.hitbox = t1983
		end
		t1980.fhb = false
		t1980.imdd = 0
		t1980.duih = false
		t1980.rsd = 0
		t1980.umoa = false
		t1980.ibfc = false
		t1980.bfht = 0.3
		t1980.pfh = false
		t1980.pfht = 0.15
		t1980.after = 0
		t1980.dp = false
		t1980.imb = false
		t1980.phd = false
		t1980.smn = false
		t1980.phds = 0
		t1980.iae = false
		t1980.ha = true
		t1980.smod = v194
		t1980.imxd = 64
		t1980.drl = true
		t1980.nvfb = false
		t1980.aatk = false
		t1980.tag = "Critical"
		t1049["rbxassetid://15118919161"] = t1980
		end
		do
		local t1984 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2390 = table.create(1)
		do
		local t1985 = { _type = v193, name = "Release" }
		local t1986 = { Y = 50, X = 50, Z = 50 }
		t1985.hitbox = t1986
		t1985.when = 460
		t1985.ihbc = false
		v2390[1] = t1985
		end
		t1984.actions = v2390
		t1984.ndfb = false
		t1984.nbfb = false
		t1984._id = "rbxassetid://9356892933"
		t1984.mat = 2000
		t1984.rpue = false
		t1984.srpn = false
		t1984.punishable = 0
		t1984.name = "SharkoGun"
		do
		local t1987 = { Y = 0, X = 0, Z = 0 }
		t1984.hitbox = t1987
		end
		t1984.fhb = true
		t1984.imdd = 0
		t1984.duih = false
		t1984.rsd = 0
		t1984.umoa = false
		t1984.ibfc = false
		t1984.bfht = 0.3
		t1984.pfh = false
		t1984.pfht = 0.15
		t1984.after = 0
		t1984.dp = false
		t1984.imb = false
		t1984.phd = false
		t1984.smn = false
		t1984.phds = 0
		t1984.iae = false
		t1984.ha = true
		t1984.smod = v194
		t1984.imxd = 129
		t1984.drl = true
		t1984.nvfb = false
		t1984.aatk = false
		t1984.tag = v195
		t1049["rbxassetid://9356892933"] = t1984
		end
		do
		local t1988 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2391 = table.create(2)
		do
		local t1989 = { _type = v193, name = "1" }
		local t1990 = { Y = 29, X = 29, Z = 29 }
		t1989.hitbox = t1990
		t1989.when = 0
		t1989.ihbc = false
		local t1991 = { _type = v193, name = "3" }
		local t1992 = { Y = 29, X = 29, Z = 29 }
		t1991.hitbox = t1992
		t1991.when = 250
		t1991.ihbc = false
		v2391[1] = t1989
		end
		v2391[2] = t1991
		t1988.actions = v2391
		t1988.ndfb = false
		t1988.nbfb = false
		t1988._id = "rbxassetid://9359720148"
		t1988.mat = 2000
		t1988.rpue = false
		t1988.srpn = false
		t1988.punishable = 0
		t1988.name = "ShadeDevour"
		do
		local t1993 = { Y = 0, X = 0, Z = 0 }
		t1988.hitbox = t1993
		end
		t1988.fhb = false
		t1988.imdd = 0
		t1988.duih = false
		t1988.rsd = 0
		t1988.umoa = false
		t1988.ibfc = false
		t1988.bfht = 0.3
		t1988.pfh = false
		t1988.pfht = 0.15
		t1988.after = 0
		t1988.dp = false
		t1988.imb = false
		t1988.phd = false
		t1988.smn = false
		t1988.phds = 0
		t1988.iae = false
		t1988.ha = false
		t1988.smod = v194
		t1988.imxd = 53
		t1988.drl = true
		t1988.nvfb = false
		t1988.aatk = false
		t1988.tag = "Mantra"
		t1049["rbxassetid://9359720148"] = t1988
		end
		do
		local t1994 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9928485641",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericMusket2"
		}
		do
		local t1995 = { Y = 0, X = 0, Z = 0 }
		t1994.hitbox = t1995
		end
		t1994.fhb = false
		t1994.imdd = 0
		t1994.duih = false
		t1994.rsd = 0
		t1994.umoa = true
		t1994.ibfc = false
		t1994.bfht = 0.3
		t1994.pfh = true
		t1994.pfht = 0.5
		t1994.after = 0
		t1994.dp = false
		t1994.imb = false
		t1994.phd = false
		t1994.smn = false
		t1994.phds = 0.6
		t1994.iae = false
		t1994.ha = false
		t1994.smod = "WeaponTest"
		t1994.imxd = 72
		t1994.drl = true
		t1994.nvfb = true
		t1994.aatk = false
		t1994.tag = "M1"
		t1049["rbxassetid://9928485641"] = t1994
		end
		do
		local t1996 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2392 = table.create(1)
		do
		local t1997 = { _type = "Forced Full Dodge", name = "Release" }
		local t1998 = { Y = 169, X = 69, Z = 69 }
		t1997.hitbox = t1998
		t1997.when = 350
		t1997.ihbc = false
		v2392[1] = t1997
		end
		t1996.actions = v2392
		t1996.ndfb = false
		t1996.nbfb = false
		t1996._id = "rbxassetid://7675544287"
		t1996.mat = 2000
		t1996.rpue = false
		t1996.srpn = false
		t1996.punishable = 0
		t1996.name = "DeepOwlGrab"
		do
		local t1999 = { Y = 0, X = 0, Z = 0 }
		t1996.hitbox = t1999
		end
		t1996.fhb = false
		t1996.imdd = 0
		t1996.duih = false
		t1996.rsd = 0
		t1996.umoa = false
		t1996.ibfc = false
		t1996.bfht = 0.3
		t1996.pfh = false
		t1996.pfht = 0.15
		t1996.after = 0
		t1996.dp = false
		t1996.imb = false
		t1996.phd = false
		t1996.smn = false
		t1996.phds = 0
		t1996.iae = false
		t1996.ha = true
		t1996.smod = v194
		t1996.imxd = 172
		t1996.drl = true
		t1996.nvfb = false
		t1996.aatk = false
		t1996.tag = v195
		t1049["rbxassetid://7675544287"] = t1996
		end
		do
		local t2000 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2393 = table.create(1)
		do
		local t2001 = { _type = v193, name = "1" }
		local t2002 = { Y = 16, X = 16, Z = 20 }
		t2001.hitbox = t2002
		t2001.when = 700
		t2001.ihbc = false
		v2393[1] = t2001
		end
		t2000.actions = v2393
		t2000.ndfb = false
		t2000.nbfb = true
		t2000._id = "rbxassetid://18866452701"
		t2000.mat = 2000
		t2000.rpue = false
		t2000.srpn = false
		t2000.punishable = 0
		t2000.name = "BoltcrusherCritRunning"
		do
		local t2003 = { Y = 0, X = 0, Z = 0 }
		t2000.hitbox = t2003
		end
		t2000.fhb = true
		t2000.imdd = 0
		t2000.duih = false
		t2000.rsd = 0
		t2000.umoa = true
		t2000.ibfc = false
		t2000.bfht = 0.3
		t2000.pfh = true
		t2000.pfht = 0.15
		t2000.after = 0
		t2000.dp = true
		t2000.imb = false
		t2000.phd = false
		t2000.smn = false
		t2000.phds = 0
		t2000.iae = false
		t2000.ha = true
		t2000.smod = "BoltcrusherRunning"
		t2000.imxd = 86
		t2000.drl = true
		t2000.nvfb = false
		t2000.aatk = false
		t2000.tag = "Critical"
		t1049["rbxassetid://18866452701"] = t2000
		end
		do
		local t2004 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2394 = table.create(1)
		do
		local t2005 = { _type = v193, name = "1" }
		local t2006 = { Y = 10, X = 12, Z = 15 }
		t2005.hitbox = t2006
		t2005.when = 275
		t2005.ihbc = false
		v2394[1] = t2005
		end
		t2004.actions = v2394
		t2004.ndfb = false
		t2004.nbfb = false
		t2004._id = "rbxassetid://11186652658"
		t2004.mat = 2000
		t2004.rpue = false
		t2004.srpn = false
		t2004.punishable = 0
		t2004.name = "TollM1_1"
		do
		local t2007 = { Y = 0, X = 0, Z = 0 }
		t2004.hitbox = t2007
		end
		t2004.fhb = false
		t2004.imdd = 0
		t2004.duih = false
		t2004.rsd = 0
		t2004.umoa = true
		t2004.ibfc = false
		t2004.bfht = 0.6
		t2004.pfh = false
		t2004.pfht = 0.2500000298023224
		t2004.after = 0
		t2004.dp = true
		t2004.imb = false
		t2004.phd = true
		t2004.smn = false
		t2004.phds = 0.2500000298023224
		t2004.iae = false
		t2004.ha = false
		t2004.smod = "WeaponTest"
		t2004.imxd = 72
		t2004.drl = true
		t2004.nvfb = true
		t2004.aatk = false
		t2004.tag = "M1"
		t1049["rbxassetid://11186652658"] = t2004
		end
		do
		local t2008 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2395 = table.create(1)
		do
		local t2009 = { _type = v193, name = "1" }
		local t2010 = { Y = 14, X = 14, Z = 15 }
		t2009.hitbox = t2010
		t2009.when = 500
		t2009.ihbc = false
		v2395[1] = t2009
		end
		t2008.actions = v2395
		t2008.ndfb = false
		t2008.nbfb = false
		t2008._id = "rbxassetid://17481286354"
		t2008.mat = 2000
		t2008.rpue = false
		t2008.srpn = false
		t2008.punishable = 0
		t2008.name = "SaintLightning"
		do
		local t2011 = { Y = 0, X = 0, Z = 0 }
		t2008.hitbox = t2011
		end
		t2008.fhb = true
		t2008.imdd = 0
		t2008.duih = false
		t2008.rsd = 0
		t2008.umoa = false
		t2008.ibfc = false
		t2008.bfht = 0.3
		t2008.pfh = false
		t2008.pfht = 0.15
		t2008.after = 0
		t2008.dp = false
		t2008.imb = false
		t2008.phd = false
		t2008.smn = false
		t2008.phds = 0
		t2008.iae = false
		t2008.ha = false
		t2008.smod = v194
		t2008.imxd = 96
		t2008.drl = true
		t2008.nvfb = false
		t2008.aatk = false
		t2008.tag = v195
		t1049["rbxassetid://17481286354"] = t2008
		end
		do
		local t2012 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2396 = table.create(2)
		do
		local t2013 = { _type = v193, name = "1" }
		local t2014 = { Y = 15, X = 25, Z = 25 }
		t2013.hitbox = t2014
		t2013.when = 450
		t2013.ihbc = false
		local t2015 = { _type = v193, name = "2" }
		local t2016 = { Y = 18, X = 20, Z = 20 }
		t2015.hitbox = t2016
		t2015.when = 800
		t2015.ihbc = false
		v2396[1] = t2013
		end
		v2396[2] = t2015
		t2012.actions = v2396
		t2012.ndfb = false
		t2012.nbfb = false
		t2012._id = "rbxassetid://8375086403"
		t2012.mat = 2000
		t2012.rpue = false
		t2012.srpn = false
		t2012.punishable = 0
		t2012.name = "MastersFlourish"
		do
		local t2017 = { Y = 0, X = 0, Z = 0 }
		t2012.hitbox = t2017
		end
		t2012.fhb = false
		t2012.imdd = 0
		t2012.duih = false
		t2012.rsd = 0
		t2012.umoa = false
		t2012.ibfc = false
		t2012.bfht = 0.3
		t2012.pfh = false
		t2012.pfht = 0.2500000298023224
		t2012.after = 0
		t2012.dp = false
		t2012.imb = false
		t2012.phd = false
		t2012.smn = false
		t2012.phds = 0
		t2012.iae = false
		t2012.ha = false
		t2012.smod = v194
		t2012.imxd = 64
		t2012.drl = true
		t2012.nvfb = false
		t2012.aatk = false
		t2012.tag = "Mantra"
		t1049["rbxassetid://8375086403"] = t2012
		end
		do
		local t2018 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2397 = table.create(1)
		do
		local t2019 = { _type = v193, name = "1" }
		local t2020 = { Y = 65, X = 65, Z = 65 }
		t2019.hitbox = t2020
		t2019.when = 500
		t2019.ihbc = false
		v2397[1] = t2019
		end
		t2018.actions = v2397
		t2018.ndfb = false
		t2018.nbfb = false
		t2018._id = "rbxassetid://15310909825"
		t2018.mat = 2000
		t2018.rpue = false
		t2018.srpn = false
		t2018.punishable = 0
		t2018.name = "IceFissure"
		do
		local t2021 = { Y = 0, X = 0, Z = 0 }
		t2018.hitbox = t2021
		end
		t2018.fhb = false
		t2018.imdd = 0
		t2018.duih = false
		t2018.rsd = 0
		t2018.umoa = false
		t2018.ibfc = false
		t2018.bfht = 0.3
		t2018.pfh = false
		t2018.pfht = 0.15
		t2018.after = 0
		t2018.dp = false
		t2018.imb = false
		t2018.phd = false
		t2018.smn = false
		t2018.phds = 0
		t2018.iae = false
		t2018.ha = false
		t2018.smod = v194
		t2018.imxd = 118
		t2018.drl = true
		t2018.nvfb = false
		t2018.aatk = false
		t2018.tag = "Mantra"
		t1049["rbxassetid://15310909825"] = t2018
		end
		do
		local t2022 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2398 = table.create(1)
		do
		local t2023 = { _type = v193, name = "Release" }
		local t2024 = { Y = 24, X = 18, Z = 24 }
		t2023.hitbox = t2024
		t2023.when = 450
		t2023.ihbc = false
		v2398[1] = t2023
		end
		t2022.actions = v2398
		t2022.ndfb = false
		t2022.nbfb = false
		t2022._id = "rbxassetid://7019686291"
		t2022.mat = 2000
		t2022.rpue = false
		t2022.srpn = false
		t2022.punishable = 0
		t2022.name = "EnforcerKick"
		do
		local t2025 = { Y = 0, X = 0, Z = 0 }
		t2022.hitbox = t2025
		end
		t2022.fhb = true
		t2022.imdd = 0
		t2022.duih = false
		t2022.rsd = 0
		t2022.umoa = false
		t2022.ibfc = false
		t2022.bfht = 0.3
		t2022.pfh = false
		t2022.pfht = 0.15
		t2022.after = 0
		t2022.dp = false
		t2022.imb = false
		t2022.phd = false
		t2022.smn = false
		t2022.phds = 0
		t2022.iae = false
		t2022.ha = true
		t2022.smod = v194
		t2022.imxd = 32
		t2022.drl = true
		t2022.nvfb = false
		t2022.aatk = false
		t2022.tag = v195
		t1049["rbxassetid://7019686291"] = t2022
		end
		do
		local t2026 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2399 = table.create(1)
		do
		local t2027 = { _type = "Dodge", name = "Release" }
		local t2028 = { Y = 69, X = 15, Z = 20 }
		t2027.hitbox = t2028
		t2027.when = 550
		t2027.ihbc = false
		v2399[1] = t2027
		end
		t2026.actions = v2399
		t2026.ndfb = false
		t2026.nbfb = false
		t2026._id = "rbxassetid://11710290503"
		t2026.mat = 2000
		t2026.rpue = false
		t2026.srpn = false
		t2026.punishable = 0
		t2026.name = "SharkoKick"
		do
		local t2029 = { Y = 0, X = 0, Z = 0 }
		t2026.hitbox = t2029
		end
		t2026.fhb = true
		t2026.imdd = 0
		t2026.duih = false
		t2026.rsd = 0
		t2026.umoa = true
		t2026.ibfc = false
		t2026.bfht = 0.3
		t2026.pfh = false
		t2026.pfht = 0.15
		t2026.after = 0
		t2026.dp = false
		t2026.imb = false
		t2026.phd = false
		t2026.smn = false
		t2026.phds = 0
		t2026.iae = false
		t2026.ha = true
		t2026.smod = "SharkoKick"
		t2026.imxd = 86
		t2026.drl = true
		t2026.nvfb = false
		t2026.aatk = false
		t2026.tag = v195
		t1049["rbxassetid://11710290503"] = t2026
		end
		do
		local t2030 = {
			rpd = 0,
			hso = -5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9597289518",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericNavaeFlourish"
		}
		do
		local t2031 = { Y = 0, X = 0, Z = 0 }
		t2030.hitbox = t2031
		end
		t2030.fhb = false
		t2030.imdd = 0
		t2030.duih = false
		t2030.rsd = 0
		t2030.umoa = true
		t2030.ibfc = false
		t2030.bfht = 0.3
		t2030.pfh = true
		t2030.pfht = 0.25
		t2030.after = 0
		t2030.dp = false
		t2030.imb = false
		t2030.phd = true
		t2030.smn = false
		t2030.phds = 0.6
		t2030.iae = true
		t2030.ha = false
		t2030.smod = "WeaponFlourishTest"
		t2030.imxd = 72
		t2030.drl = true
		t2030.nvfb = true
		t2030.aatk = false
		t2030.tag = "M1"
		t1049["rbxassetid://9597289518"] = t2030
		end
		do
		local t2032 = {
			rpd = 400,
			hso = 0,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://5786514661",
			mat = 2000,
			rpue = true,
			srpn = false,
			punishable = 0,
			name = "WardenBladeWindup"
		}
		do
		local t2033 = { Y = 15, X = 15, Z = 15 }
		t2032.hitbox = t2033
		end
		t2032.fhb = false
		t2032.imdd = 0
		t2032.duih = true
		t2032.rsd = 750
		t2032.umoa = true
		t2032.ibfc = false
		t2032.bfht = 0.3
		t2032.pfh = false
		t2032.pfht = 0.15
		t2032.after = 0
		t2032.dp = false
		t2032.imb = false
		t2032.phd = false
		t2032.smn = false
		t2032.phds = 0
		t2032.iae = true
		t2032.ha = false
		t2032.smod = "WardensBlade"
		t2032.imxd = 100
		t2032.drl = true
		t2032.nvfb = false
		t2032.aatk = false
		t2032.tag = "Mantra"
		t1049["rbxassetid://5786514661"] = t2032
		end
		do
		local t2034 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2400 = table.create(1)
		do
		local t2035 = { _type = v193, name = "1" }
		local t2036 = { Y = 10, X = 12, Z = 15 }
		t2035.hitbox = t2036
		t2035.when = 275
		t2035.ihbc = false
		v2400[1] = t2035
		end
		t2034.actions = v2400
		t2034.ndfb = false
		t2034.nbfb = false
		t2034._id = "rbxassetid://11186656574"
		t2034.mat = 2000
		t2034.rpue = false
		t2034.srpn = false
		t2034.punishable = 0
		t2034.name = "TollM1_3"
		do
		local t2037 = { Y = 0, X = 0, Z = 0 }
		t2034.hitbox = t2037
		end
		t2034.fhb = false
		t2034.imdd = 0
		t2034.duih = false
		t2034.rsd = 0
		t2034.umoa = true
		t2034.ibfc = false
		t2034.bfht = 0.6
		t2034.pfh = false
		t2034.pfht = 0.2500000298023224
		t2034.after = 0
		t2034.dp = true
		t2034.imb = false
		t2034.phd = true
		t2034.smn = false
		t2034.phds = 0.2500000298023224
		t2034.iae = false
		t2034.ha = false
		t2034.smod = "WeaponTest"
		t2034.imxd = 72
		t2034.drl = true
		t2034.nvfb = true
		t2034.aatk = false
		t2034.tag = "M1"
		t1049["rbxassetid://11186656574"] = t2034
		end
		do
		local t2038 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2401 = table.create(1)
		do
		local t2039 = { _type = v193, name = "1" }
		local t2040 = { Y = 32, X = 28, Z = 34 }
		t2039.hitbox = t2040
		t2039.when = 400
		t2039.ihbc = false
		v2401[1] = t2039
		end
		t2038.actions = v2401
		t2038.ndfb = false
		t2038.nbfb = false
		t2038._id = "rbxassetid://5963021481"
		t2038.mat = 2000
		t2038.rpue = false
		t2038.srpn = false
		t2038.punishable = 0
		t2038.name = "PhoenixSlam"
		do
		local t2041 = { Y = 0, X = 0, Z = 0 }
		t2038.hitbox = t2041
		end
		t2038.fhb = false
		t2038.imdd = 0
		t2038.duih = false
		t2038.rsd = 0
		t2038.umoa = false
		t2038.ibfc = false
		t2038.bfht = 0.3
		t2038.pfh = false
		t2038.pfht = 0.15
		t2038.after = 0
		t2038.dp = false
		t2038.imb = false
		t2038.phd = false
		t2038.smn = false
		t2038.phds = 0
		t2038.iae = false
		t2038.ha = false
		t2038.smod = v194
		t2038.imxd = 80
		t2038.drl = true
		t2038.nvfb = false
		t2038.aatk = false
		t2038.tag = "Mantra"
		t1049["rbxassetid://5963021481"] = t2038
		end
		do
		local t2042 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://97447284729710",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericFangCoil3"
		}
		do
		local t2043 = { Y = 0, X = 0, Z = 0 }
		t2042.hitbox = t2043
		end
		t2042.fhb = false
		t2042.imdd = 0
		t2042.duih = false
		t2042.rsd = 0
		t2042.umoa = true
		t2042.ibfc = false
		t2042.bfht = 0.6
		t2042.pfh = false
		t2042.pfht = 0.2500000298023224
		t2042.after = 0
		t2042.dp = true
		t2042.imb = false
		t2042.phd = true
		t2042.smn = false
		t2042.phds = 0.2500000298023224
		t2042.iae = false
		t2042.ha = false
		t2042.smod = "WeaponTest"
		t2042.imxd = 72
		t2042.drl = true
		t2042.nvfb = true
		t2042.aatk = false
		t2042.tag = "M1"
		t1049["rbxassetid://97447284729710"] = t2042
		end
		do
		local t2044 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://82707421871508",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "BloodCross"
		}
		do
		local t2045 = { Y = 0, X = 0, Z = 0 }
		t2044.hitbox = t2045
		end
		t2044.fhb = true
		t2044.imdd = 0
		t2044.duih = false
		t2044.rsd = 0
		t2044.umoa = true
		t2044.ibfc = false
		t2044.bfht = 0.3
		t2044.pfh = false
		t2044.pfht = 0.15
		t2044.after = 0
		t2044.dp = false
		t2044.imb = false
		t2044.phd = false
		t2044.smn = false
		t2044.phds = 0
		t2044.iae = false
		t2044.ha = false
		t2044.smod = "BloodCross"
		t2044.imxd = 118
		t2044.drl = true
		t2044.nvfb = false
		t2044.aatk = false
		t2044.tag = "Mantra"
		t1049["rbxassetid://82707421871508"] = t2044
		end
		do
		local t2046 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2402 = table.create(2)
		do
		local t2047 = { _type = v193, name = "1" }
		local t2048 = { Y = 25, X = 25, Z = 31 }
		t2047.hitbox = t2048
		t2047.when = 340
		t2047.ihbc = false
		local t2049 = { _type = v193, name = "2" }
		local t2050 = { Y = 20, X = 32, Z = 31 }
		t2049.hitbox = t2050
		t2049.when = 1300
		t2049.ihbc = false
		v2402[1] = t2047
		end
		v2402[2] = t2049
		t2046.actions = v2402
		t2046.ndfb = false
		t2046.nbfb = true
		t2046._id = "rbxassetid://88057174463397"
		t2046.mat = 2000
		t2046.rpue = false
		t2046.srpn = false
		t2046.punishable = 0
		t2046.name = "HailbreakerCrit"
		do
		local t2051 = { Y = 0, X = 0, Z = 0 }
		t2046.hitbox = t2051
		end
		t2046.fhb = false
		t2046.imdd = 0
		t2046.duih = false
		t2046.rsd = 0
		t2046.umoa = false
		t2046.ibfc = false
		t2046.bfht = 0.3
		t2046.pfh = false
		t2046.pfht = 0.15
		t2046.after = 0
		t2046.dp = false
		t2046.imb = false
		t2046.phd = true
		t2046.smn = false
		t2046.phds = 3
		t2046.iae = true
		t2046.ha = true
		t2046.smod = v194
		t2046.imxd = 86
		t2046.drl = true
		t2046.nvfb = false
		t2046.aatk = false
		t2046.tag = "Critical"
		t1049["rbxassetid://88057174463397"] = t2046
		end
		do
		local t2052 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2403 = table.create(4)
		do
		local t2053 = { _type = v193, name = "1" }
		local t2054 = { Y = 23, X = 33, Z = 27 }
		t2053.hitbox = t2054
		t2053.when = 640
		t2053.ihbc = false
		local t2055 = { _type = "Dodge", name = "4" }
		local t2056 = { Y = 21, X = 32, Z = 24 }
		t2055.hitbox = t2056
		t2055.when = 3100
		t2055.ihbc = false
		local t2057 = { _type = "Jump", name = "3" }
		local t2058 = { Y = 24, X = 32, Z = 25 }
		t2057.hitbox = t2058
		t2057.when = 2040
		t2057.ihbc = false
		local t2059 = { _type = v193, name = "2" }
		local t2060 = { Y = 21, X = 32, Z = 25 }
		t2059.hitbox = t2060
		t2059.when = 1340
		t2059.ihbc = false
		v2403[1] = t2053
		end
		v2403[2] = t2055
		v2403[3] = t2057
		v2403[4] = t2059
		t2052.actions = v2403
		t2052.ndfb = false
		t2052.nbfb = false
		t2052._id = "rbxassetid://127741055541488"
		t2052.mat = 2000
		t2052.rpue = false
		t2052.srpn = false
		t2052.punishable = 0
		t2052.name = "IceChampion4Hit"
		do
		local t2061 = { Y = 0, X = 0, Z = 0 }
		t2052.hitbox = t2061
		end
		t2052.fhb = true
		t2052.imdd = 0
		t2052.duih = false
		t2052.rsd = 0
		t2052.umoa = false
		t2052.ibfc = false
		t2052.bfht = 0.3
		t2052.pfh = false
		t2052.pfht = 0.15
		t2052.after = 0
		t2052.dp = false
		t2052.imb = false
		t2052.phd = false
		t2052.smn = false
		t2052.phds = 0
		t2052.iae = false
		t2052.ha = true
		t2052.smod = v194
		t2052.imxd = 1002
		t2052.drl = true
		t2052.nvfb = false
		t2052.aatk = false
		t2052.tag = v195
		t1049["rbxassetid://127741055541488"] = t2052
		end
		do
		local t2062 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2404 = table.create(1)
		do
		local t2063 = { _type = v193, name = "Release" }
		local t2064 = { Y = 20, X = 15, Z = 15 }
		t2063.hitbox = t2064
		t2063.when = 250
		t2063.ihbc = false
		v2404[1] = t2063
		end
		t2062.actions = v2404
		t2062.ndfb = true
		t2062.nbfb = false
		t2062._id = "rbxassetid://13799693320"
		t2062.mat = 2000
		t2062.rpue = false
		t2062.srpn = false
		t2062.punishable = 0
		t2062.name = "SquidwardSlash3"
		do
		local t2065 = { Y = 0, X = 0, Z = 0 }
		t2062.hitbox = t2065
		end
		t2062.fhb = true
		t2062.imdd = 0
		t2062.duih = false
		t2062.rsd = 0
		t2062.umoa = false
		t2062.ibfc = false
		t2062.bfht = 0.5000000596046448
		t2062.pfh = false
		t2062.pfht = 0.15
		t2062.after = 0
		t2062.dp = false
		t2062.imb = false
		t2062.phd = false
		t2062.smn = false
		t2062.phds = 0
		t2062.iae = false
		t2062.ha = false
		t2062.smod = v194
		t2062.imxd = 43
		t2062.drl = true
		t2062.nvfb = false
		t2062.aatk = false
		t2062.tag = v195
		t1049["rbxassetid://13799693320"] = t2062
		end
		do
		local t2066 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2405 = table.create(1)
		do
		local t2067 = { _type = v193, name = "Release" }
		local t2068 = { Y = 15, X = 21, Z = 15 }
		t2067.hitbox = t2068
		t2067.when = 850
		t2067.ihbc = false
		v2405[1] = t2067
		end
		t2066.actions = v2405
		t2066.ndfb = false
		t2066.nbfb = true
		t2066._id = "rbxassetid://10258479464"
		t2066.mat = 2000
		t2066.rpue = false
		t2066.srpn = false
		t2066.punishable = 0
		t2066.name = "DarksteelSwordCrit"
		do
		local t2069 = { Y = 0, X = 0, Z = 0 }
		t2066.hitbox = t2069
		end
		t2066.fhb = true
		t2066.imdd = 0
		t2066.duih = false
		t2066.rsd = 0
		t2066.umoa = false
		t2066.ibfc = false
		t2066.bfht = 0.3
		t2066.pfh = true
		t2066.pfht = 0.15
		t2066.after = 0
		t2066.dp = false
		t2066.imb = false
		t2066.phd = false
		t2066.smn = false
		t2066.phds = 0
		t2066.iae = false
		t2066.ha = true
		t2066.smod = v194
		t2066.imxd = 86
		t2066.drl = true
		t2066.nvfb = false
		t2066.aatk = false
		t2066.tag = "Critical"
		t1049["rbxassetid://10258479464"] = t2066
		end
		do
		local t2070 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2406 = table.create(1)
		do
		local t2071 = { _type = "Dodge", name = "Release" }
		local t2072 = { Y = 40, X = 18, Z = 25 }
		t2071.hitbox = t2072
		t2071.when = 600
		t2071.ihbc = false
		v2406[1] = t2071
		end
		t2070.actions = v2406
		t2070.ndfb = false
		t2070.nbfb = false
		t2070._id = "rbxassetid://6500704554"
		t2070.mat = 2000
		t2070.rpue = false
		t2070.srpn = false
		t2070.punishable = 0
		t2070.name = "GolemSmack"
		do
		local t2073 = { Y = 0, X = 0, Z = 0 }
		t2070.hitbox = t2073
		end
		t2070.fhb = true
		t2070.imdd = 0
		t2070.duih = false
		t2070.rsd = 0
		t2070.umoa = false
		t2070.ibfc = false
		t2070.bfht = 0.3
		t2070.pfh = false
		t2070.pfht = 0.15
		t2070.after = 0
		t2070.dp = false
		t2070.imb = false
		t2070.phd = false
		t2070.smn = false
		t2070.phds = 0
		t2070.iae = false
		t2070.ha = true
		t2070.smod = v194
		t2070.imxd = 43
		t2070.drl = true
		t2070.nvfb = false
		t2070.aatk = false
		t2070.tag = v195
		t1049["rbxassetid://6500704554"] = t2070
		end
		do
		local t2074 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2407 = table.create(9)
		do
		local t2075 = { _type = v193, name = "1" }
		local t2076 = { Y = 50, X = 51, Z = 51 }
		t2075.hitbox = t2076
		t2075.when = 800
		t2075.ihbc = false
		local t2077 = { _type = v193, name = "3" }
		local t2078 = { Y = 50, X = 51, Z = 51 }
		t2077.hitbox = t2078
		t2077.when = 1200
		t2077.ihbc = false
		local t2079 = { _type = v193, name = "2" }
		local t2080 = { Y = 50, X = 51, Z = 51 }
		t2079.hitbox = t2080
		t2079.when = 1000
		t2079.ihbc = false
		local t2081 = { _type = v193, name = "5" }
		local t2082 = { Y = 50, X = 51, Z = 51 }
		t2081.hitbox = t2082
		t2081.when = 1400
		t2081.ihbc = false
		local t2083 = { _type = v193, name = "4" }
		local t2084 = { Y = 50, X = 51, Z = 51 }
		t2083.hitbox = t2084
		t2083.when = 1400
		t2083.ihbc = false
		local t2085 = { _type = v193, name = "7" }
		local t2086 = { Y = 50, X = 51, Z = 51 }
		t2085.hitbox = t2086
		t2085.when = 1800
		t2085.ihbc = false
		local t2087 = { _type = v193, name = "6" }
		local t2088 = { Y = 50, X = 51, Z = 51 }
		t2087.hitbox = t2088
		t2087.when = 1600
		t2087.ihbc = false
		local t2089 = { _type = v193, name = "9" }
		local t2090 = { Y = 50, X = 51, Z = 51 }
		t2089.hitbox = t2090
		t2089.when = 2200
		t2089.ihbc = false
		local t2091 = { _type = v193, name = "8" }
		local t2092 = { Y = 50, X = 51, Z = 51 }
		t2091.hitbox = t2092
		t2091.when = 2000
		t2091.ihbc = false
		v2407[1] = t2075
		end
		v2407[2] = t2077
		v2407[3] = t2079
		v2407[4] = t2081
		v2407[5] = t2083
		v2407[6] = t2085
		v2407[7] = t2087
		v2407[8] = t2089
		v2407[9] = t2091
		t2074.actions = v2407
		t2074.ndfb = false
		t2074.nbfb = false
		t2074._id = "rbxassetid://15331452847"
		t2074.mat = 2000
		t2074.rpue = false
		t2074.srpn = false
		t2074.punishable = 0
		t2074.name = "ElectroCarveBlast"
		do
		local t2093 = { Y = 0, X = 0, Z = 0 }
		t2074.hitbox = t2093
		end
		t2074.fhb = false
		t2074.imdd = 0
		t2074.duih = false
		t2074.rsd = 0
		t2074.umoa = false
		t2074.ibfc = false
		t2074.bfht = 0.3
		t2074.pfh = false
		t2074.pfht = 0.15
		t2074.after = 0
		t2074.dp = false
		t2074.imb = false
		t2074.phd = false
		t2074.smn = false
		t2074.phds = 0
		t2074.iae = true
		t2074.ha = false
		t2074.smod = v194
		t2074.imxd = 75
		t2074.drl = true
		t2074.nvfb = false
		t2074.aatk = false
		t2074.tag = "Mantra"
		t1049["rbxassetid://15331452847"] = t2074
		end
		do
		local t2094 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://89177958009696",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericFangCoil1"
		}
		do
		local t2095 = { Y = 0, X = 0, Z = 0 }
		t2094.hitbox = t2095
		end
		t2094.fhb = false
		t2094.imdd = 0
		t2094.duih = false
		t2094.rsd = 0
		t2094.umoa = true
		t2094.ibfc = false
		t2094.bfht = 0.6
		t2094.pfh = false
		t2094.pfht = 0.2500000298023224
		t2094.after = 0
		t2094.dp = true
		t2094.imb = false
		t2094.phd = true
		t2094.smn = false
		t2094.phds = 0.2500000298023224
		t2094.iae = false
		t2094.ha = false
		t2094.smod = "WeaponTest"
		t2094.imxd = 72
		t2094.drl = true
		t2094.nvfb = true
		t2094.aatk = false
		t2094.tag = "M1"
		t1049["rbxassetid://89177958009696"] = t2094
		end
		do
		local t2096 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2408 = table.create(1)
		do
		local t2097 = { _type = v193, name = "1" }
		local t2098 = { Y = 31, X = 75, Z = 75 }
		t2097.hitbox = t2098
		t2097.when = 400
		t2097.ihbc = false
		v2408[1] = t2097
		end
		t2096.actions = v2408
		t2096.ndfb = false
		t2096.nbfb = false
		t2096._id = "rbxassetid://15941738769"
		t2096.mat = 2000
		t2096.rpue = false
		t2096.srpn = false
		t2096.punishable = 0
		t2096.name = "PermaFrostPrison"
		do
		local t2099 = { Y = 0, X = 0, Z = 0 }
		t2096.hitbox = t2099
		end
		t2096.fhb = false
		t2096.imdd = 0
		t2096.duih = false
		t2096.rsd = 0
		t2096.umoa = false
		t2096.ibfc = false
		t2096.bfht = 0.3
		t2096.pfh = false
		t2096.pfht = 0.15
		t2096.after = 0
		t2096.dp = false
		t2096.imb = false
		t2096.phd = false
		t2096.smn = false
		t2096.phds = 0
		t2096.iae = false
		t2096.ha = false
		t2096.smod = v194
		t2096.imxd = 75
		t2096.drl = true
		t2096.nvfb = false
		t2096.aatk = false
		t2096.tag = "Mantra"
		t1049["rbxassetid://15941738769"] = t2096
		end
		do
		local t2100 = { rpd = 500, hso = 0, ieae = false, iapf = false }
		local v2409 = table.create(2)
		do
		local t2101 = { _type = v193, name = "1" }
		local t2102 = { Y = 15, X = 23, Z = 29 }
		t2101.hitbox = t2102
		t2101.when = 1600
		t2101.ihbc = false
		local t2103 = { _type = v193, name = "2" }
		local t2104 = { Y = 15, X = 15, Z = 15 }
		t2103.hitbox = t2104
		t2103.when = 400
		t2103.ihbc = false
		v2409[1] = t2101
		end
		v2409[2] = t2103
		t2100.actions = v2409
		t2100.ndfb = false
		t2100.nbfb = true
		t2100._id = "rbxassetid://18445492872"
		t2100.mat = 2000
		t2100.rpue = true
		t2100.srpn = false
		t2100.punishable = 0
		t2100.name = "WraithclawCrit"
		do
		local t2105 = { Y = 15, X = 18, Z = 27 }
		t2100.hitbox = t2105
		end
		t2100.fhb = false
		t2100.imdd = 0
		t2100.duih = true
		t2100.rsd = 450
		t2100.umoa = true
		t2100.ibfc = false
		t2100.bfht = 0.3
		t2100.pfh = false
		t2100.pfht = 0.15
		t2100.after = 0
		t2100.dp = false
		t2100.imb = false
		t2100.phd = false
		t2100.smn = false
		t2100.phds = 0
		t2100.iae = false
		t2100.ha = true
		t2100.smod = "WraithclawCrit"
		t2100.imxd = 100
		t2100.drl = true
		t2100.nvfb = false
		t2100.aatk = false
		t2100.tag = "Critical"
		t1049["rbxassetid://18445492872"] = t2100
		end
		do
		local t2106 = {
			rpd = 300,
			hso = 0,
			ieae = true,
			iapf = true,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://13282373122",
			mat = 1000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "FiringLine"
		}
		do
		local t2107 = { Y = 50, X = 100, Z = 100 }
		t2106.hitbox = t2107
		end
		t2106.fhb = false
		t2106.imdd = 0
		t2106.duih = true
		t2106.rsd = 0
		t2106.umoa = true
		t2106.ibfc = false
		t2106.bfht = 0.3
		t2106.pfh = false
		t2106.pfht = 0.15
		t2106.after = 0
		t2106.dp = false
		t2106.imb = false
		t2106.phd = false
		t2106.smn = false
		t2106.phds = 0
		t2106.iae = true
		t2106.ha = false
		t2106.smod = "FiringLine"
		t2106.imxd = 204
		t2106.drl = true
		t2106.nvfb = false
		t2106.aatk = false
		t2106.tag = "Mantra"
		t1049["rbxassetid://13282373122"] = t2106
		end
		do
		local t2108 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://7600450739",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1SwordSwing1"
		}
		do
		local t2109 = { Y = 0, X = 0, Z = 0 }
		t2108.hitbox = t2109
		end
		t2108.fhb = false
		t2108.imdd = 0
		t2108.duih = false
		t2108.rsd = 0
		t2108.umoa = true
		t2108.ibfc = false
		t2108.bfht = 0.3
		t2108.pfh = true
		t2108.pfht = 0.5000000596046448
		t2108.after = 0
		t2108.dp = false
		t2108.imb = false
		t2108.phd = false
		t2108.smn = false
		t2108.phds = 0.6
		t2108.iae = false
		t2108.ha = false
		t2108.smod = "WeaponTest"
		t2108.imxd = 72
		t2108.drl = true
		t2108.nvfb = true
		t2108.aatk = false
		t2108.tag = "M1"
		t1049["rbxassetid://7600450739"] = t2108
		end
		do
		local t2110 = {
			rpd = 0,
			hso = 6,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://11887938902",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericDaggerUppercut"
		}
		do
		local t2111 = { Y = 0, X = 0, Z = 0 }
		t2110.hitbox = t2111
		end
		t2110.fhb = true
		t2110.imdd = 0
		t2110.duih = false
		t2110.rsd = 0
		t2110.umoa = true
		t2110.ibfc = false
		t2110.bfht = 0.3
		t2110.pfh = true
		t2110.pfht = 0.2500000298023224
		t2110.after = 0
		t2110.dp = false
		t2110.imb = false
		t2110.phd = true
		t2110.smn = false
		t2110.phds = 1
		t2110.iae = false
		t2110.ha = false
		t2110.smod = "WeaponUppercutTest"
		t2110.imxd = 72
		t2110.drl = true
		t2110.nvfb = true
		t2110.aatk = false
		t2110.tag = "M1"
		t1049["rbxassetid://11887938902"] = t2110
		end
		do
		local t2112 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2410 = table.create(2)
		do
		local t2113 = { _type = "Start Block", name = "Release" }
		local t2114 = { Y = 300, X = 300, Z = 300 }
		t2113.hitbox = t2114
		t2113.when = 800
		t2113.ihbc = false
		local t2115 = { _type = "End Block", name = "2" }
		local t2116 = { Y = 111, X = 55, Z = 55 }
		t2115.hitbox = t2116
		t2115.when = 1200
		t2115.ihbc = false
		v2410[1] = t2113
		end
		v2410[2] = t2115
		t2112.actions = v2410
		t2112.ndfb = false
		t2112.nbfb = false
		t2112._id = "rbxassetid://9544206893"
		t2112.mat = 2000
		t2112.rpue = false
		t2112.srpn = false
		t2112.punishable = 0
		t2112.name = "BounderLeap"
		do
		local t2117 = { Y = 0, X = 0, Z = 0 }
		t2112.hitbox = t2117
		end
		t2112.fhb = false
		t2112.imdd = 0
		t2112.duih = false
		t2112.rsd = 0
		t2112.umoa = false
		t2112.ibfc = false
		t2112.bfht = 0.3
		t2112.pfh = false
		t2112.pfht = 0.15
		t2112.after = 0
		t2112.dp = false
		t2112.imb = false
		t2112.phd = false
		t2112.smn = false
		t2112.phds = 0
		t2112.iae = false
		t2112.ha = false
		t2112.smod = v194
		t2112.imxd = 118
		t2112.drl = true
		t2112.nvfb = false
		t2112.aatk = false
		t2112.tag = v195
		t1049["rbxassetid://9544206893"] = t2112
		end
		do
		local t2118 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2411 = table.create(1)
		do
		local t2119 = { _type = "Dodge", name = "1" }
		local t2120 = { Y = 29, X = 29, Z = 300 }
		t2119.hitbox = t2120
		t2119.when = 500
		t2119.ihbc = false
		v2411[1] = t2119
		end
		t2118.actions = v2411
		t2118.ndfb = false
		t2118.nbfb = false
		t2118._id = "rbxassetid://139770040216235"
		t2118.mat = 2000
		t2118.rpue = false
		t2118.srpn = false
		t2118.punishable = 0
		t2118.name = "RegentGrapplePull"
		do
		local t2121 = { Y = 131, X = 131, Z = 131 }
		t2118.hitbox = t2121
		end
		t2118.fhb = false
		t2118.imdd = 0
		t2118.duih = false
		t2118.rsd = 0
		t2118.umoa = true
		t2118.ibfc = false
		t2118.bfht = 0.3
		t2118.pfh = false
		t2118.pfht = 0.15
		t2118.after = 0
		t2118.dp = true
		t2118.imb = false
		t2118.phd = false
		t2118.smn = false
		t2118.phds = 0
		t2118.iae = false
		t2118.ha = true
		t2118.smod = "RegentGrapple"
		t2118.imxd = 1012
		t2118.drl = true
		t2118.nvfb = false
		t2118.aatk = false
		t2118.tag = v195
		t1049["rbxassetid://139770040216235"] = t2118
		end
		do
		local t2122 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2412 = table.create(1)
		do
		local t2123 = { _type = v193, name = "1" }
		local t2124 = { Y = 14, X = 16, Z = 14 }
		t2123.hitbox = t2124
		t2123.when = 300
		t2123.ihbc = false
		v2412[1] = t2123
		end
		t2122.actions = v2412
		t2122.ndfb = false
		t2122.nbfb = true
		t2122._id = "rbxassetid://125807467678893"
		t2122.mat = 2000
		t2122.rpue = false
		t2122.srpn = false
		t2122.punishable = 0
		t2122.name = "ToonsCrit2"
		do
		local t2125 = { Y = 0, X = 0, Z = 0 }
		t2122.hitbox = t2125
		end
		t2122.fhb = true
		t2122.imdd = 0
		t2122.duih = false
		t2122.rsd = 0
		t2122.umoa = false
		t2122.ibfc = false
		t2122.bfht = 0.3
		t2122.pfh = false
		t2122.pfht = 0.207
		t2122.after = 0
		t2122.dp = false
		t2122.imb = false
		t2122.phd = false
		t2122.smn = false
		t2122.phds = 0
		t2122.iae = false
		t2122.ha = true
		t2122.smod = "WeaponTest"
		t2122.imxd = 64
		t2122.drl = true
		t2122.nvfb = false
		t2122.aatk = false
		t2122.tag = "Critical"
		t1049["rbxassetid://125807467678893"] = t2122
		end
		do
		local t2126 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2413 = table.create(1)
		do
		local t2127 = { _type = v193, name = "1" }
		local t2128 = { Y = 60, X = 60, Z = 60 }
		t2127.hitbox = t2128
		t2127.when = 500
		t2127.ihbc = false
		v2413[1] = t2127
		end
		t2126.actions = v2413
		t2126.ndfb = false
		t2126.nbfb = false
		t2126._id = "rbxassetid://12706574441"
		t2126.mat = 2000
		t2126.rpue = false
		t2126.srpn = false
		t2126.punishable = 0
		t2126.name = "PromDraw"
		do
		local t2129 = { Y = 62, X = 62, Z = 62 }
		t2126.hitbox = t2129
		end
		t2126.fhb = false
		t2126.imdd = 0
		t2126.duih = false
		t2126.rsd = 0
		t2126.umoa = false
		t2126.ibfc = false
		t2126.bfht = 0.3
		t2126.pfh = false
		t2126.pfht = 0.15
		t2126.after = 0
		t2126.dp = false
		t2126.imb = false
		t2126.phd = false
		t2126.smn = false
		t2126.phds = 0
		t2126.iae = false
		t2126.ha = false
		t2126.smod = "PromDraw"
		t2126.imxd = 102
		t2126.drl = true
		t2126.nvfb = false
		t2126.aatk = false
		t2126.tag = "Mantra"
		t1049["rbxassetid://12706574441"] = t2126
		end
		do
		local t2130 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://96170267983421",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "WealnWoeFloruish"
		}
		do
		local t2131 = { Y = 0, X = 0, Z = 0 }
		t2130.hitbox = t2131
		end
		t2130.fhb = false
		t2130.imdd = 0
		t2130.duih = false
		t2130.rsd = 0
		t2130.umoa = true
		t2130.ibfc = false
		t2130.bfht = 0.3
		t2130.pfh = true
		t2130.pfht = 0.5000000596046448
		t2130.after = 0
		t2130.dp = false
		t2130.imb = false
		t2130.phd = false
		t2130.smn = false
		t2130.phds = 0.6
		t2130.iae = false
		t2130.ha = false
		t2130.smod = "WeaponFlourishTest"
		t2130.imxd = 72
		t2130.drl = true
		t2130.nvfb = true
		t2130.aatk = false
		t2130.tag = "M1"
		t1049["rbxassetid://96170267983421"] = t2130
		end
		do
		local t2132 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2414 = table.create(1)
		do
		local t2133 = { _type = v193, name = "1" }
		local t2134 = { Y = 32, X = 31, Z = 31 }
		t2133.hitbox = t2134
		t2133.when = 680
		t2133.ihbc = false
		v2414[1] = t2133
		end
		t2132.actions = v2414
		t2132.ndfb = false
		t2132.nbfb = false
		t2132._id = "rbxassetid://99685895455082"
		t2132.mat = 2000
		t2132.rpue = false
		t2132.srpn = false
		t2132.punishable = 0
		t2132.name = "RatKingTripleFeint"
		do
		local t2135 = { Y = 0, X = 0, Z = 0 }
		t2132.hitbox = t2135
		end
		t2132.fhb = true
		t2132.imdd = 0
		t2132.duih = false
		t2132.rsd = 0
		t2132.umoa = false
		t2132.ibfc = false
		t2132.bfht = 0.3
		t2132.pfh = false
		t2132.pfht = 0.15
		t2132.after = 0
		t2132.dp = false
		t2132.imb = false
		t2132.phd = false
		t2132.smn = false
		t2132.phds = 0
		t2132.iae = false
		t2132.ha = true
		t2132.smod = v194
		t2132.imxd = 150
		t2132.drl = true
		t2132.nvfb = false
		t2132.aatk = false
		t2132.tag = v195
		t1049["rbxassetid://99685895455082"] = t2132
		end
		do
		local t2136 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2415 = table.create(1)
		do
		local t2137 = { _type = v193, name = "1" }
		local t2138 = { Y = 31, X = 31, Z = 31 }
		t2137.hitbox = t2138
		t2137.when = 500
		t2137.ihbc = false
		v2415[1] = t2137
		end
		t2136.actions = v2415
		t2136.ndfb = false
		t2136.nbfb = false
		t2136._id = "rbxassetid://16550960639"
		t2136.mat = 2000
		t2136.rpue = false
		t2136.srpn = false
		t2136.punishable = 0
		t2136.name = "MetalFakeout"
		do
		local t2139 = { Y = 15, X = 15, Z = 15 }
		t2136.hitbox = t2139
		end
		t2136.fhb = false
		t2136.imdd = 0
		t2136.duih = true
		t2136.rsd = 0
		t2136.umoa = false
		t2136.ibfc = false
		t2136.bfht = 0.3
		t2136.pfh = false
		t2136.pfht = 0.15
		t2136.after = 0
		t2136.dp = false
		t2136.imb = false
		t2136.phd = false
		t2136.smn = false
		t2136.phds = 0
		t2136.iae = false
		t2136.ha = false
		t2136.smod = v194
		t2136.imxd = 107
		t2136.drl = true
		t2136.nvfb = false
		t2136.aatk = false
		t2136.tag = "Mantra"
		t1049["rbxassetid://16550960639"] = t2136
		end
		do
		local t2140 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2416 = table.create(1)
		do
		local t2141 = { _type = v193, name = "1" }
		local t2142 = { Y = 14, X = 14, Z = 18 }
		t2141.hitbox = t2142
		t2141.when = 350
		t2141.ihbc = false
		v2416[1] = t2141
		end
		t2140.actions = v2416
		t2140.ndfb = false
		t2140.nbfb = true
		t2140._id = "rbxassetid://12108376249"
		t2140.mat = 2000
		t2140.rpue = false
		t2140.srpn = false
		t2140.punishable = 0
		t2140.name = "EclipseKick2"
		do
		local t2143 = { Y = 0, X = 0, Z = 0 }
		t2140.hitbox = t2143
		end
		t2140.fhb = false
		t2140.imdd = 0
		t2140.duih = false
		t2140.rsd = 0
		t2140.umoa = false
		t2140.ibfc = false
		t2140.bfht = 0.3
		t2140.pfh = false
		t2140.pfht = 0.15
		t2140.after = 0
		t2140.dp = false
		t2140.imb = false
		t2140.phd = false
		t2140.smn = false
		t2140.phds = 0
		t2140.iae = false
		t2140.ha = false
		t2140.smod = v194
		t2140.imxd = 80
		t2140.drl = true
		t2140.nvfb = false
		t2140.aatk = false
		t2140.tag = "Mantra"
		t1049["rbxassetid://12108376249"] = t2140
		end
		do
		local t2144 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://5950080662",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericDagger3"
		}
		do
		local t2145 = { Y = 0, X = 0, Z = 0 }
		t2144.hitbox = t2145
		end
		t2144.fhb = false
		t2144.imdd = 0
		t2144.duih = false
		t2144.rsd = 0
		t2144.umoa = true
		t2144.ibfc = false
		t2144.bfht = 0.6
		t2144.pfh = false
		t2144.pfht = 0.2500000298023224
		t2144.after = 0
		t2144.dp = true
		t2144.imb = false
		t2144.phd = true
		t2144.smn = false
		t2144.phds = 0.6
		t2144.iae = false
		t2144.ha = false
		t2144.smod = "WeaponTest"
		t2144.imxd = 72
		t2144.drl = true
		t2144.nvfb = true
		t2144.aatk = false
		t2144.tag = "M1"
		t1049["rbxassetid://5950080662"] = t2144
		end
		do
		local t2146 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://106452000190522",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "SmoulderingCrit"
		}
		do
		local t2147 = { Y = 0, X = 0, Z = 0 }
		t2146.hitbox = t2147
		end
		t2146.fhb = true
		t2146.imdd = 0
		t2146.duih = false
		t2146.rsd = 0
		t2146.umoa = true
		t2146.ibfc = false
		t2146.bfht = 0.3
		t2146.pfh = false
		t2146.pfht = 0.15
		t2146.after = 0
		t2146.dp = false
		t2146.imb = false
		t2146.phd = false
		t2146.smn = false
		t2146.phds = 0
		t2146.iae = false
		t2146.ha = true
		t2146.smod = "SmoulderingHallow"
		t2146.imxd = 129
		t2146.drl = true
		t2146.nvfb = false
		t2146.aatk = false
		t2146.tag = "Critical"
		t1049["rbxassetid://106452000190522"] = t2146
		end
		do
		local t2148 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2417 = table.create(4)
		do
		local t2149 = { _type = v193, name = "1" }
		local t2150 = { Y = 21, X = 32, Z = 36 }
		t2149.hitbox = t2150
		t2149.when = 525
		t2149.ihbc = false
		local t2151 = { _type = v193, name = "4" }
		local t2152 = { Y = 21, X = 32, Z = 36 }
		t2151.hitbox = t2152
		t2151.when = 2650
		t2151.ihbc = false
		local t2153 = { _type = v193, name = "3" }
		local t2154 = { Y = 21, X = 32, Z = 36 }
		t2153.hitbox = t2154
		t2153.when = 2275
		t2153.ihbc = false
		local t2155 = { _type = "Dodge", name = "2" }
		local t2156 = { Y = 21, X = 32, Z = 36 }
		t2155.hitbox = t2156
		t2155.when = 1375
		t2155.ihbc = false
		v2417[1] = t2149
		end
		v2417[2] = t2151
		v2417[3] = t2153
		v2417[4] = t2155
		t2148.actions = v2417
		t2148.ndfb = false
		t2148.nbfb = false
		t2148._id = "rbxassetid://76782656543761"
		t2148.mat = 2000
		t2148.rpue = false
		t2148.srpn = false
		t2148.punishable = 0
		t2148.name = "ShogunShadowFold"
		do
		local t2157 = { Y = 0, X = 0, Z = 0 }
		t2148.hitbox = t2157
		end
		t2148.fhb = true
		t2148.imdd = 0
		t2148.duih = false
		t2148.rsd = 0
		t2148.umoa = false
		t2148.ibfc = false
		t2148.bfht = 0.3
		t2148.pfh = false
		t2148.pfht = 0.15
		t2148.after = 0
		t2148.dp = false
		t2148.imb = false
		t2148.phd = false
		t2148.smn = false
		t2148.phds = 0
		t2148.iae = false
		t2148.ha = true
		t2148.smod = v194
		t2148.imxd = 118
		t2148.drl = true
		t2148.nvfb = false
		t2148.aatk = false
		t2148.tag = v195
		t1049["rbxassetid://76782656543761"] = t2148
		end
		do
		local t2158 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://18437962498",
			mat = 1300,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "FlameRepulsionSpring"
		}
		do
		local t2159 = { Y = 0, X = 0, Z = 0 }
		t2158.hitbox = t2159
		end
		t2158.fhb = false
		t2158.imdd = 0
		t2158.duih = false
		t2158.rsd = 0
		t2158.umoa = true
		t2158.ibfc = false
		t2158.bfht = 0.3
		t2158.pfh = false
		t2158.pfht = 0.15
		t2158.after = 0
		t2158.dp = false
		t2158.imb = false
		t2158.phd = false
		t2158.smn = false
		t2158.phds = 0
		t2158.iae = true
		t2158.ha = false
		t2158.smod = "FlameRepulsionSpring"
		t2158.imxd = 204
		t2158.drl = true
		t2158.nvfb = false
		t2158.aatk = false
		t2158.tag = "Mantra"
		t1049["rbxassetid://18437962498"] = t2158
		end
		do
		local t2160 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2418 = table.create(1)
		do
		local t2161 = { _type = v193, name = "1" }
		local t2162 = { Y = 24, X = 24, Z = 24 }
		t2161.hitbox = t2162
		t2161.when = 800
		t2161.ihbc = false
		v2418[1] = t2161
		end
		t2160.actions = v2418
		t2160.ndfb = false
		t2160.nbfb = false
		t2160._id = "rbxassetid://17481282052"
		t2160.mat = 2000
		t2160.rpue = false
		t2160.srpn = false
		t2160.punishable = 0
		t2160.name = "SaintFire"
		do
		local t2163 = { Y = 0, X = 0, Z = 0 }
		t2160.hitbox = t2163
		end
		t2160.fhb = false
		t2160.imdd = 0
		t2160.duih = false
		t2160.rsd = 0
		t2160.umoa = false
		t2160.ibfc = false
		t2160.bfht = 0.3
		t2160.pfh = false
		t2160.pfht = 0.15
		t2160.after = 0
		t2160.dp = false
		t2160.imb = false
		t2160.phd = false
		t2160.smn = false
		t2160.phds = 0
		t2160.iae = false
		t2160.ha = false
		t2160.smod = v194
		t2160.imxd = 172
		t2160.drl = true
		t2160.nvfb = false
		t2160.aatk = false
		t2160.tag = v195
		t1049["rbxassetid://17481282052"] = t2160
		end
		do
		local t2164 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2419 = table.create(3)
		do
		local t2165 = { _type = v193, name = "1" }
		local t2166 = { Y = 31, X = 31, Z = 33 }
		t2165.hitbox = t2166
		t2165.when = 575
		t2165.ihbc = false
		local t2167 = { _type = v193, name = "3" }
		local t2168 = { Y = 31, X = 31, Z = 33 }
		t2167.hitbox = t2168
		t2167.when = 1840
		t2167.ihbc = false
		local t2169 = { _type = v193, name = "2" }
		local t2170 = { Y = 31, X = 31, Z = 33 }
		t2169.hitbox = t2170
		t2169.when = 1200
		t2169.ihbc = false
		v2419[1] = t2165
		end
		v2419[2] = t2167
		v2419[3] = t2169
		t2164.actions = v2419
		t2164.ndfb = false
		t2164.nbfb = false
		t2164._id = "rbxassetid://72537613591894"
		t2164.mat = 2000
		t2164.rpue = false
		t2164.srpn = false
		t2164.punishable = 0
		t2164.name = "RatKingTPCombo"
		do
		local t2171 = { Y = 0, X = 0, Z = 0 }
		t2164.hitbox = t2171
		end
		t2164.fhb = true
		t2164.imdd = 0
		t2164.duih = false
		t2164.rsd = 0
		t2164.umoa = false
		t2164.ibfc = false
		t2164.bfht = 0.3
		t2164.pfh = false
		t2164.pfht = 0.15
		t2164.after = 0
		t2164.dp = false
		t2164.imb = false
		t2164.phd = false
		t2164.smn = false
		t2164.phds = 0
		t2164.iae = false
		t2164.ha = true
		t2164.smod = v194
		t2164.imxd = 226
		t2164.drl = true
		t2164.nvfb = false
		t2164.aatk = false
		t2164.tag = v195
		t1049["rbxassetid://72537613591894"] = t2164
		end
		do
		local t2172 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2420 = table.create(1)
		do
		local t2173 = { _type = v193, name = "1" }
		local t2174 = { Y = 30, X = 30, Z = 30 }
		t2173.hitbox = t2174
		t2173.when = 400
		t2173.ihbc = false
		v2420[1] = t2173
		end
		t2172.actions = v2420
		t2172.ndfb = false
		t2172.nbfb = false
		t2172._id = "rbxassetid://82036457304798"
		t2172.mat = 2000
		t2172.rpue = false
		t2172.srpn = false
		t2172.punishable = 0
		t2172.name = "TitusVent"
		do
		local t2175 = { Y = 0, X = 0, Z = 0 }
		t2172.hitbox = t2175
		end
		t2172.fhb = false
		t2172.imdd = 0
		t2172.duih = false
		t2172.rsd = 0
		t2172.umoa = false
		t2172.ibfc = false
		t2172.bfht = 0.3
		t2172.pfh = false
		t2172.pfht = 0.15
		t2172.after = 0
		t2172.dp = false
		t2172.imb = false
		t2172.phd = false
		t2172.smn = false
		t2172.phds = 0
		t2172.iae = false
		t2172.ha = false
		t2172.smod = v194
		t2172.imxd = 43
		t2172.drl = true
		t2172.nvfb = false
		t2172.aatk = false
		t2172.tag = v195
		t1049["rbxassetid://82036457304798"] = t2172
		end
		do
		local t2176 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2421 = table.create(1)
		do
		local t2177 = { _type = v193, name = "1" }
		local t2178 = { Y = 25, X = 24, Z = 25 }
		t2177.hitbox = t2178
		t2177.when = 260
		t2177.ihbc = false
		v2421[1] = t2177
		end
		t2176.actions = v2421
		t2176.ndfb = true
		t2176.nbfb = false
		t2176._id = "rbxassetid://6470684331"
		t2176.mat = 270
		t2176.rpue = false
		t2176.srpn = false
		t2176.punishable = 0
		t2176.name = "AstralWind"
		do
		local t2179 = { Y = 33, X = 27, Z = 19 }
		t2176.hitbox = t2179
		end
		t2176.fhb = true
		t2176.imdd = 0
		t2176.duih = false
		t2176.rsd = 0
		t2176.umoa = false
		t2176.ibfc = false
		t2176.bfht = 0.3
		t2176.pfh = true
		t2176.pfht = 0.15
		t2176.after = 0
		t2176.dp = false
		t2176.imb = false
		t2176.phd = false
		t2176.smn = false
		t2176.phds = 0
		t2176.iae = false
		t2176.ha = false
		t2176.smod = v194
		t2176.imxd = 64
		t2176.drl = true
		t2176.nvfb = true
		t2176.aatk = false
		t2176.tag = "Mantra"
		t1049["rbxassetid://6470684331"] = t2176
		end
		do
		local t2180 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2422 = table.create(1)
		do
		local t2181 = { _type = v193, name = "1" }
		local t2182 = { Y = 14, X = 32, Z = 19 }
		t2181.hitbox = t2182
		t2181.when = 180
		t2181.ihbc = false
		v2422[1] = t2181
		end
		t2180.actions = v2422
		t2180.ndfb = false
		t2180.nbfb = false
		t2180._id = "rbxassetid://9470857690"
		t2180.mat = 2000
		t2180.rpue = false
		t2180.srpn = false
		t2180.punishable = 0
		t2180.name = "ShadeBringer"
		do
		local t2183 = { Y = 0, X = 0, Z = 0 }
		t2180.hitbox = t2183
		end
		t2180.fhb = true
		t2180.imdd = 0
		t2180.duih = false
		t2180.rsd = 0
		t2180.umoa = false
		t2180.ibfc = false
		t2180.bfht = 0.3
		t2180.pfh = true
		t2180.pfht = 0.15
		t2180.after = 0
		t2180.dp = false
		t2180.imb = false
		t2180.phd = false
		t2180.smn = false
		t2180.phds = 0
		t2180.iae = false
		t2180.ha = false
		t2180.smod = v194
		t2180.imxd = 53
		t2180.drl = true
		t2180.nvfb = false
		t2180.aatk = false
		t2180.tag = "Mantra"
		t1049["rbxassetid://9470857690"] = t2180
		end
		do
		local t2184 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://14435770311",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericPistolShot1"
		}
		do
		local t2185 = { Y = 0, X = 0, Z = 0 }
		t2184.hitbox = t2185
		end
		t2184.fhb = false
		t2184.imdd = 0
		t2184.duih = false
		t2184.rsd = 0
		t2184.umoa = true
		t2184.ibfc = false
		t2184.bfht = 0.3
		t2184.pfh = true
		t2184.pfht = 0.5000000596046448
		t2184.after = 0
		t2184.dp = false
		t2184.imb = false
		t2184.phd = false
		t2184.smn = false
		t2184.phds = 0.6
		t2184.iae = false
		t2184.ha = false
		t2184.smod = "WeaponTest"
		t2184.imxd = 72
		t2184.drl = true
		t2184.nvfb = true
		t2184.aatk = false
		t2184.tag = "M1"
		t1049["rbxassetid://14435770311"] = t2184
		end
		do
		local t2186 = { rpd = 350, hso = 0, ieae = false, iapf = false }
		local v2423 = table.create(1)
		do
		local t2187 = { _type = v193, name = "Release" }
		local t2188 = { Y = 0, X = 0, Z = 0 }
		t2187.hitbox = t2188
		t2187.when = 350
		t2187.ihbc = false
		v2423[1] = t2187
		end
		t2186.actions = v2423
		t2186.ndfb = true
		t2186.nbfb = false
		t2186._id = "rbxassetid://13567686046"
		t2186.mat = 2000
		t2186.rpue = true
		t2186.srpn = false
		t2186.punishable = 0
		t2186.name = "MetalRush"
		do
		local t2189 = { Y = 20, X = 20, Z = 23 }
		t2186.hitbox = t2189
		end
		t2186.fhb = true
		t2186.imdd = 0
		t2186.duih = true
		t2186.rsd = 0
		t2186.umoa = true
		t2186.ibfc = false
		t2186.bfht = 0.56
		t2186.pfh = true
		t2186.pfht = 0.603
		t2186.after = 0
		t2186.dp = false
		t2186.imb = false
		t2186.phd = false
		t2186.smn = false
		t2186.phds = 0
		t2186.iae = false
		t2186.ha = false
		t2186.smod = "MetalRush"
		t2186.imxd = 96
		t2186.drl = true
		t2186.nvfb = false
		t2186.aatk = false
		t2186.tag = "Mantra"
		t1049["rbxassetid://13567686046"] = t2186
		end
		do
		local t2190 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2424 = table.create(1)
		do
		local t2191 = { _type = v193, name = "1" }
		local t2192 = { Y = 31, X = 20, Z = 21 }
		t2191.hitbox = t2192
		t2191.when = 400
		t2191.ihbc = false
		v2424[1] = t2191
		end
		t2190.actions = v2424
		t2190.ndfb = false
		t2190.nbfb = false
		t2190._id = "rbxassetid://18445489160"
		t2190.mat = 2000
		t2190.rpue = false
		t2190.srpn = false
		t2190.punishable = 0
		t2190.name = "WraithclawCritAerial"
		do
		local t2193 = { Y = 0, X = 0, Z = 0 }
		t2190.hitbox = t2193
		end
		t2190.fhb = false
		t2190.imdd = 0
		t2190.duih = false
		t2190.rsd = 0
		t2190.umoa = false
		t2190.ibfc = false
		t2190.bfht = 0.3
		t2190.pfh = false
		t2190.pfht = 0.15
		t2190.after = 0
		t2190.dp = false
		t2190.imb = false
		t2190.phd = false
		t2190.smn = false
		t2190.phds = 0
		t2190.iae = false
		t2190.ha = false
		t2190.smod = v194
		t2190.imxd = 72
		t2190.drl = true
		t2190.nvfb = false
		t2190.aatk = false
		t2190.tag = "M1"
		t1049["rbxassetid://18445489160"] = t2190
		end
		do
		local t2194 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2425 = table.create(1)
		do
		local t2195 = { _type = v193, name = "1" }
		local t2196 = { Y = 12, X = 15, Z = 15 }
		t2195.hitbox = t2196
		t2195.when = 650
		t2195.ihbc = false
		v2425[1] = t2195
		end
		t2194.actions = v2425
		t2194.ndfb = false
		t2194.nbfb = true
		t2194._id = "rbxassetid://12071942369"
		t2194.mat = 2000
		t2194.rpue = false
		t2194.srpn = false
		t2194.punishable = 0
		t2194.name = "PetrasCritFollowup"
		do
		local t2197 = { Y = 23, X = 23, Z = 23 }
		t2194.hitbox = t2197
		end
		t2194.fhb = true
		t2194.imdd = 0
		t2194.duih = true
		t2194.rsd = 0
		t2194.umoa = false
		t2194.ibfc = false
		t2194.bfht = 0
		t2194.pfh = true
		t2194.pfht = 0.15
		t2194.after = 0
		t2194.dp = false
		t2194.imb = false
		t2194.phd = false
		t2194.smn = false
		t2194.phds = 0
		t2194.iae = false
		t2194.ha = true
		t2194.smod = v194
		t2194.imxd = 80
		t2194.drl = true
		t2194.nvfb = false
		t2194.aatk = false
		t2194.tag = "Critical"
		t1049["rbxassetid://12071942369"] = t2194
		end
		do
		local t2198 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2426 = table.create(1)
		do
		local t2199 = { _type = v193, name = "1" }
		local t2200 = { Y = 51, X = 50, Z = 50 }
		t2199.hitbox = t2200
		t2199.when = 325
		t2199.ihbc = false
		v2426[1] = t2199
		end
		t2198.actions = v2426
		t2198.ndfb = false
		t2198.nbfb = false
		t2198._id = "rbxassetid://96446374278412"
		t2198.mat = 2000
		t2198.rpue = false
		t2198.srpn = false
		t2198.punishable = 0
		t2198.name = "RatKingGiantSlash"
		do
		local t2201 = { Y = 0, X = 0, Z = 0 }
		t2198.hitbox = t2201
		end
		t2198.fhb = false
		t2198.imdd = 0
		t2198.duih = false
		t2198.rsd = 0
		t2198.umoa = false
		t2198.ibfc = false
		t2198.bfht = 0.3
		t2198.pfh = false
		t2198.pfht = 0.15
		t2198.after = 0
		t2198.dp = false
		t2198.imb = false
		t2198.phd = false
		t2198.smn = false
		t2198.phds = 0
		t2198.iae = false
		t2198.ha = true
		t2198.smod = v194
		t2198.imxd = 1023
		t2198.drl = true
		t2198.nvfb = false
		t2198.aatk = false
		t2198.tag = v195
		t1049["rbxassetid://96446374278412"] = t2198
		end
		do
		local t2202 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2427 = table.create(1)
		do
		local t2203 = { _type = v193, name = "1" }
		local t2204 = { Y = 19, X = 25, Z = 24 }
		t2203.hitbox = t2204
		t2203.when = 650
		t2203.ihbc = false
		v2427[1] = t2203
		end
		t2202.actions = v2427
		t2202.ndfb = false
		t2202.nbfb = false
		t2202._id = "rbxassetid://18208445321"
		t2202.mat = 2000
		t2202.rpue = false
		t2202.srpn = false
		t2202.punishable = 0
		t2202.name = "DeepspindleCrit"
		do
		local t2205 = { Y = 0, X = 0, Z = 0 }
		t2202.hitbox = t2205
		end
		t2202.fhb = true
		t2202.imdd = 0
		t2202.duih = false
		t2202.rsd = 0
		t2202.umoa = false
		t2202.ibfc = false
		t2202.bfht = 0.3
		t2202.pfh = false
		t2202.pfht = 0.15
		t2202.after = 0
		t2202.dp = false
		t2202.imb = false
		t2202.phd = false
		t2202.smn = false
		t2202.phds = 0
		t2202.iae = false
		t2202.ha = false
		t2202.smod = v194
		t2202.imxd = 86
		t2202.drl = true
		t2202.nvfb = false
		t2202.aatk = false
		t2202.tag = v195
		t1049["rbxassetid://18208445321"] = t2202
		end
		do
		local t2206 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2428 = table.create(1)
		do
		local t2207 = { _type = v193, name = "1" }
		local t2208 = { Y = 13, X = 19, Z = 16 }
		t2207.hitbox = t2208
		t2207.when = 400
		t2207.ihbc = false
		v2428[1] = t2207
		end
		t2206.actions = v2428
		t2206.ndfb = false
		t2206.nbfb = false
		t2206._id = "rbxassetid://9832727905"
		t2206.mat = 2000
		t2206.rpue = false
		t2206.srpn = false
		t2206.punishable = 0
		t2206.name = "RailbladeM1_3"
		do
		local t2209 = { Y = 0, X = 0, Z = 0 }
		t2206.hitbox = t2209
		end
		t2206.fhb = false
		t2206.imdd = 0
		t2206.duih = false
		t2206.rsd = 0
		t2206.umoa = true
		t2206.ibfc = false
		t2206.bfht = 0.3
		t2206.pfh = true
		t2206.pfht = 0.5000000596046448
		t2206.after = 0
		t2206.dp = false
		t2206.imb = false
		t2206.phd = false
		t2206.smn = false
		t2206.phds = 0.6
		t2206.iae = false
		t2206.ha = false
		t2206.smod = "WeaponTest"
		t2206.imxd = 72
		t2206.drl = true
		t2206.nvfb = true
		t2206.aatk = false
		t2206.tag = "M1"
		t1049["rbxassetid://9832727905"] = t2206
		end
		do
		local t2210 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2429 = table.create(1)
		do
		local t2211 = { _type = v193, name = "1" }
		local t2212 = { Y = 25, X = 41, Z = 32 }
		t2211.hitbox = t2212
		t2211.when = 450
		t2211.ihbc = false
		v2429[1] = t2211
		end
		t2210.actions = v2429
		t2210.ndfb = false
		t2210.nbfb = true
		t2210._id = "rbxassetid://117202493332843"
		t2210.mat = 2000
		t2210.rpue = false
		t2210.srpn = false
		t2210.punishable = 0
		t2210.name = "BloodfoulerCritRunning"
		do
		local t2213 = { Y = 0, X = 0, Z = 0 }
		t2210.hitbox = t2213
		end
		t2210.fhb = true
		t2210.imdd = 0
		t2210.duih = false
		t2210.rsd = 0
		t2210.umoa = false
		t2210.ibfc = false
		t2210.bfht = 0.3
		t2210.pfh = false
		t2210.pfht = 0.15
		t2210.after = 0
		t2210.dp = false
		t2210.imb = false
		t2210.phd = false
		t2210.smn = false
		t2210.phds = 0
		t2210.iae = false
		t2210.ha = true
		t2210.smod = v194
		t2210.imxd = 120
		t2210.drl = true
		t2210.nvfb = false
		t2210.aatk = false
		t2210.tag = "Critical"
		t1049["rbxassetid://117202493332843"] = t2210
		end
		do
		local t2214 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2430 = table.create(1)
		do
		local t2215 = { _type = v193, name = "1" }
		local t2216 = { Y = 14, X = 11, Z = 18 }
		t2215.hitbox = t2216
		t2215.when = 580
		t2215.ihbc = false
		v2430[1] = t2215
		end
		t2214.actions = v2430
		t2214.ndfb = false
		t2214.nbfb = true
		t2214._id = "rbxassetid://98357653035720"
		t2214.mat = 2000
		t2214.rpue = false
		t2214.srpn = false
		t2214.punishable = 0
		t2214.name = "TantoCrit"
		do
		local t2217 = { Y = 12, X = 14, Z = 15 }
		t2214.hitbox = t2217
		end
		t2214.fhb = true
		t2214.imdd = 0
		t2214.duih = false
		t2214.rsd = 0
		t2214.umoa = true
		t2214.ibfc = false
		t2214.bfht = 0.3
		t2214.pfh = false
		t2214.pfht = 0.15
		t2214.after = 0
		t2214.dp = false
		t2214.imb = false
		t2214.phd = false
		t2214.smn = false
		t2214.phds = 0
		t2214.iae = false
		t2214.ha = true
		t2214.smod = "TantoCrit"
		t2214.imxd = 53
		t2214.drl = true
		t2214.nvfb = false
		t2214.aatk = false
		t2214.tag = "Critical"
		t1049["rbxassetid://98357653035720"] = t2214
		end
		do
		local t2218 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2431 = table.create(1)
		do
		local t2219 = { _type = v193, name = "1" }
		local t2220 = { Y = 15, X = 20, Z = 18 }
		t2219.hitbox = t2220
		t2219.when = 410
		t2219.ihbc = false
		v2431[1] = t2219
		end
		t2218.actions = v2431
		t2218.ndfb = false
		t2218.nbfb = false
		t2218._id = "rbxassetid://6017393708"
		t2218.mat = 2000
		t2218.rpue = false
		t2218.srpn = false
		t2218.punishable = 0
		t2218.name = "GaleLungeWindup"
		do
		local t2221 = { Y = 0, X = 0, Z = 0 }
		t2218.hitbox = t2221
		end
		t2218.fhb = true
		t2218.imdd = 0
		t2218.duih = false
		t2218.rsd = 0
		t2218.umoa = false
		t2218.ibfc = false
		t2218.bfht = 0.3
		t2218.pfh = true
		t2218.pfht = 0.052
		t2218.after = 0
		t2218.dp = false
		t2218.imb = false
		t2218.phd = false
		t2218.smn = false
		t2218.phds = 0
		t2218.iae = false
		t2218.ha = false
		t2218.smod = "GaleLungeWindup"
		t2218.imxd = 75
		t2218.drl = true
		t2218.nvfb = false
		t2218.aatk = false
		t2218.tag = "Mantra"
		t1049["rbxassetid://6017393708"] = t2218
		end
		do
		local t2222 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2432 = table.create(1)
		do
		local t2223 = { _type = v193, name = "1" }
		local t2224 = { Y = 20, X = 20, Z = 20 }
		t2223.hitbox = t2224
		t2223.when = 350
		t2223.ihbc = false
		v2432[1] = t2223
		end
		t2222.actions = v2432
		t2222.ndfb = false
		t2222.nbfb = true
		t2222._id = "rbxassetid://17293783110"
		t2222.mat = 2000
		t2222.rpue = false
		t2222.srpn = false
		t2222.punishable = 0
		t2222.name = "KrulianKnifeCrit"
		do
		local t2225 = { Y = 0, X = 0, Z = 0 }
		t2222.hitbox = t2225
		end
		t2222.fhb = false
		t2222.imdd = 0
		t2222.duih = false
		t2222.rsd = 0
		t2222.umoa = false
		t2222.ibfc = false
		t2222.bfht = 0.3
		t2222.pfh = false
		t2222.pfht = 0.15
		t2222.after = 0
		t2222.dp = false
		t2222.imb = false
		t2222.phd = false
		t2222.smn = false
		t2222.phds = 0
		t2222.iae = false
		t2222.ha = true
		t2222.smod = v194
		t2222.imxd = 75
		t2222.drl = true
		t2222.nvfb = false
		t2222.aatk = false
		t2222.tag = "Critical"
		t1049["rbxassetid://17293783110"] = t2222
		end
		do
		local t2226 = { rpd = 0, hso = 7, ieae = false, iapf = false }
		local v2433 = table.create(1)
		do
		local t2227 = { _type = v193, name = "Release" }
		local t2228 = { Y = 42, X = 46, Z = 45 }
		t2227.hitbox = t2228
		t2227.when = 400
		t2227.ihbc = false
		v2433[1] = t2227
		end
		t2226.actions = v2433
		t2226.ndfb = false
		t2226.nbfb = false
		t2226._id = "rbxassetid://72369061749089"
		t2226.mat = 2000
		t2226.rpue = false
		t2226.srpn = false
		t2226.punishable = 0
		t2226.name = "StoneKnightSwing1"
		do
		local t2229 = { Y = 0, X = 0, Z = 0 }
		t2226.hitbox = t2229
		end
		t2226.fhb = true
		t2226.imdd = 0
		t2226.duih = false
		t2226.rsd = 0
		t2226.umoa = false
		t2226.ibfc = false
		t2226.bfht = 0.3
		t2226.pfh = false
		t2226.pfht = 0.15
		t2226.after = 0
		t2226.dp = false
		t2226.imb = false
		t2226.phd = false
		t2226.smn = false
		t2226.phds = 0
		t2226.iae = false
		t2226.ha = true
		t2226.smod = v194
		t2226.imxd = 96
		t2226.drl = true
		t2226.nvfb = false
		t2226.aatk = false
		t2226.tag = v195
		t1049["rbxassetid://72369061749089"] = t2226
		end
		do
		local t2230 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2434 = table.create(1)
		do
		local t2231 = { _type = v193, name = "1" }
		local t2232 = { Y = 16, X = 16, Z = 16 }
		t2231.hitbox = t2232
		t2231.when = 533
		t2231.ihbc = false
		v2434[1] = t2231
		end
		t2230.actions = v2434
		t2230.ndfb = false
		t2230.nbfb = false
		t2230._id = "rbxassetid://5067105317"
		t2230.mat = 2000
		t2230.rpue = false
		t2230.srpn = false
		t2230.punishable = 0
		t2230.name = "1_GenericGreatAxe3"
		do
		local t2233 = { Y = 0, X = 0, Z = 0 }
		t2230.hitbox = t2233
		end
		t2230.fhb = false
		t2230.imdd = 0
		t2230.duih = false
		t2230.rsd = 0
		t2230.umoa = true
		t2230.ibfc = false
		t2230.bfht = 0.3
		t2230.pfh = true
		t2230.pfht = 0.5
		t2230.after = 0
		t2230.dp = false
		t2230.imb = false
		t2230.phd = false
		t2230.smn = false
		t2230.phds = 0.6
		t2230.iae = false
		t2230.ha = false
		t2230.smod = "WeaponTest"
		t2230.imxd = 72
		t2230.drl = true
		t2230.nvfb = true
		t2230.aatk = false
		t2230.tag = "M1"
		t1049["rbxassetid://5067105317"] = t2230
		end
		do
		local t2234 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://9481398449",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ArcBeaaaaaamAir"
		}
		do
		local t2235 = { Y = 12, X = 6, Z = 9 }
		t2234.hitbox = t2235
		end
		t2234.fhb = true
		t2234.imdd = 1
		t2234.duih = false
		t2234.rsd = 0
		t2234.umoa = true
		t2234.ibfc = false
		t2234.bfht = 0.3
		t2234.pfh = false
		t2234.pfht = 0.15
		t2234.after = 0
		t2234.dp = false
		t2234.imb = false
		t2234.phd = false
		t2234.smn = false
		t2234.phds = 0
		t2234.iae = false
		t2234.ha = false
		t2234.smod = "ArcBeam"
		t2234.imxd = 183
		t2234.drl = true
		t2234.nvfb = false
		t2234.aatk = false
		t2234.tag = "Mantra"
		t1049["rbxassetid://9481398449"] = t2234
		end
		do
		local t2236 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2435 = table.create(1)
		do
		local t2237 = { _type = v193, name = "Release\r" }
		local t2238 = { Y = 10, X = 10, Z = 20 }
		t2237.hitbox = t2238
		t2237.when = 400
		t2237.ihbc = false
		v2435[1] = t2237
		end
		t2236.actions = v2435
		t2236.ndfb = false
		t2236.nbfb = false
		t2236._id = "rbxassetid://11889580367"
		t2236.mat = 2000
		t2236.rpue = false
		t2236.srpn = false
		t2236.punishable = 0
		t2236.name = "StormbreakerCrit"
		do
		local t2239 = { Y = 0, X = 0, Z = 0 }
		t2236.hitbox = t2239
		end
		t2236.fhb = false
		t2236.imdd = 0
		t2236.duih = false
		t2236.rsd = 0
		t2236.umoa = true
		t2236.ibfc = false
		t2236.bfht = 0.3
		t2236.pfh = false
		t2236.pfht = 0.15
		t2236.after = 0
		t2236.dp = false
		t2236.imb = false
		t2236.phd = false
		t2236.smn = false
		t2236.phds = 0
		t2236.iae = false
		t2236.ha = false
		t2236.smod = "Stormbreaker"
		t2236.imxd = 150
		t2236.drl = true
		t2236.nvfb = false
		t2236.aatk = false
		t2236.tag = v195
		t1049["rbxassetid://11889580367"] = t2236
		end
		do
		local t2240 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2436 = table.create(1)
		do
		local t2241 = { _type = v193, name = "1" }
		local t2242 = { Y = 12, X = 15, Z = 12 }
		t2241.hitbox = t2242
		t2241.when = 325
		t2241.ihbc = false
		v2436[1] = t2241
		end
		t2240.actions = v2436
		t2240.ndfb = false
		t2240.nbfb = false
		t2240._id = "rbxassetid://16372427756"
		t2240.mat = 2000
		t2240.rpue = false
		t2240.srpn = false
		t2240.punishable = 0
		t2240.name = "PurpleCloud3"
		do
		local t2243 = { Y = 0, X = 0, Z = 0 }
		t2240.hitbox = t2243
		end
		t2240.fhb = false
		t2240.imdd = 0
		t2240.duih = false
		t2240.rsd = 0
		t2240.umoa = true
		t2240.ibfc = false
		t2240.bfht = 0.3
		t2240.pfh = true
		t2240.pfht = 0.5000000596046448
		t2240.after = 0
		t2240.dp = false
		t2240.imb = false
		t2240.phd = false
		t2240.smn = false
		t2240.phds = 0.6
		t2240.iae = false
		t2240.ha = false
		t2240.smod = "WeaponTest"
		t2240.imxd = 72
		t2240.drl = true
		t2240.nvfb = true
		t2240.aatk = false
		t2240.tag = "M1"
		t1049["rbxassetid://16372427756"] = t2240
		end
		do
		local t2244 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2437 = table.create(1)
		do
		local t2245 = { _type = v193, name = "1" }
		local t2246 = { Y = 54, X = 42, Z = 152 }
		t2245.hitbox = t2246
		t2245.when = 2000
		t2245.ihbc = false
		v2437[1] = t2245
		end
		t2244.actions = v2437
		t2244.ndfb = false
		t2244.nbfb = false
		t2244._id = "rbxassetid://89895614231097"
		t2244.mat = 2000
		t2244.rpue = false
		t2244.srpn = false
		t2244.punishable = 0
		t2244.name = "RatKingGoldenSlam"
		do
		local t2247 = { Y = 0, X = 0, Z = 0 }
		t2244.hitbox = t2247
		end
		t2244.fhb = true
		t2244.imdd = 0
		t2244.duih = false
		t2244.rsd = 0
		t2244.umoa = false
		t2244.ibfc = false
		t2244.bfht = 0.3
		t2244.pfh = false
		t2244.pfht = 0.15
		t2244.after = 0
		t2244.dp = false
		t2244.imb = false
		t2244.phd = false
		t2244.smn = false
		t2244.phds = 0
		t2244.iae = false
		t2244.ha = true
		t2244.smod = v194
		t2244.imxd = 215
		t2244.drl = true
		t2244.nvfb = false
		t2244.aatk = false
		t2244.tag = v195
		t1049["rbxassetid://89895614231097"] = t2244
		end
		do
		local t2248 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2438 = table.create(1)
		do
		local t2249 = { _type = v193, name = "1" }
		local t2250 = { Y = 0, X = 0, Z = 0 }
		t2249.hitbox = t2250
		t2249.when = 0
		t2249.ihbc = false
		v2438[1] = t2249
		end
		t2248.actions = v2438
		t2248.ndfb = false
		t2248.nbfb = false
		t2248._id = "rbxassetid://9400896040"
		t2248.mat = 2000
		t2248.rpue = false
		t2248.srpn = false
		t2248.punishable = 0
		t2248.name = "ShoulderBashGo"
		do
		local t2251 = { Y = 10, X = 10, Z = 18 }
		t2248.hitbox = t2251
		end
		t2248.fhb = true
		t2248.imdd = 11
		t2248.duih = true
		t2248.rsd = 0
		t2248.umoa = true
		t2248.ibfc = false
		t2248.bfht = 0.3
		t2248.pfh = false
		t2248.pfht = 0.15
		t2248.after = 0
		t2248.dp = false
		t2248.imb = false
		t2248.phd = false
		t2248.smn = false
		t2248.phds = 0
		t2248.iae = false
		t2248.ha = false
		t2248.smod = "ShoulderBash"
		t2248.imxd = 107
		t2248.drl = true
		t2248.nvfb = false
		t2248.aatk = false
		t2248.tag = "Mantra"
		t1049["rbxassetid://9400896040"] = t2248
		end
		do
		local t2252 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2439 = table.create(1)
		do
		local t2253 = { _type = v193, name = "Release" }
		local t2254 = { Y = 15, X = 23, Z = 20 }
		t2253.hitbox = t2254
		t2253.when = 350
		t2253.ihbc = false
		v2439[1] = t2253
		end
		t2252.actions = v2439
		t2252.ndfb = false
		t2252.nbfb = false
		t2252._id = "rbxassetid://8198492537"
		t2252.mat = 2000
		t2252.rpue = false
		t2252.srpn = false
		t2252.punishable = 0
		t2252.name = "ExhaustionStrike"
		do
		local t2255 = { Y = 0, X = 0, Z = 0 }
		t2252.hitbox = t2255
		end
		t2252.fhb = true
		t2252.imdd = 0
		t2252.duih = false
		t2252.rsd = 0
		t2252.umoa = false
		t2252.ibfc = false
		t2252.bfht = 0.3
		t2252.pfh = true
		t2252.pfht = 0.15
		t2252.after = 0
		t2252.dp = false
		t2252.imb = false
		t2252.phd = true
		t2252.smn = false
		t2252.phds = 0.18
		t2252.iae = false
		t2252.ha = false
		t2252.smod = v194
		t2252.imxd = 80
		t2252.drl = true
		t2252.nvfb = false
		t2252.aatk = false
		t2252.tag = "Mantra"
		t1049["rbxassetid://8198492537"] = t2252
		end
		do
		local t2256 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2440 = table.create(1)
		do
		local t2257 = { _type = v193, name = "1" }
		local t2258 = { Y = 25, X = 31, Z = 31 }
		t2257.hitbox = t2258
		t2257.when = 125
		t2257.ihbc = false
		v2440[1] = t2257
		end
		t2256.actions = v2440
		t2256.ndfb = true
		t2256.nbfb = true
		t2256._id = "rbxassetid://12378124969"
		t2256.mat = 2000
		t2256.rpue = false
		t2256.srpn = false
		t2256.punishable = 0
		t2256.name = "CeaselessSlashes"
		do
		local t2259 = { Y = 0, X = 0, Z = 0 }
		t2256.hitbox = t2259
		end
		t2256.fhb = false
		t2256.imdd = 0
		t2256.duih = false
		t2256.rsd = 0
		t2256.umoa = false
		t2256.ibfc = false
		t2256.bfht = 0.3
		t2256.pfh = false
		t2256.pfht = 0.15
		t2256.after = 0
		t2256.dp = false
		t2256.imb = false
		t2256.phd = false
		t2256.smn = false
		t2256.phds = 0
		t2256.iae = false
		t2256.ha = false
		t2256.smod = v194
		t2256.imxd = 64
		t2256.drl = true
		t2256.nvfb = true
		t2256.aatk = false
		t2256.tag = "Mantra"
		t1049["rbxassetid://12378124969"] = t2256
		end
		do
		local t2260 = { rpd = 50, hso = -5, ieae = false, iapf = false }
		local v2441 = table.create(1)
		do
		local t2261 = { _type = v193, name = "1" }
		local t2262 = { Y = 16, X = 16, Z = 16 }
		t2261.hitbox = t2262
		t2261.when = 600
		t2261.ihbc = false
		v2441[1] = t2261
		end
		t2260.actions = v2441
		t2260.ndfb = false
		t2260.nbfb = false
		t2260._id = "rbxassetid://7600160919"
		t2260.mat = 2000
		t2260.rpue = false
		t2260.srpn = false
		t2260.punishable = 0
		t2260.name = "1_GenericSword1"
		do
		local t2263 = { Y = 0, X = 0, Z = 0 }
		t2260.hitbox = t2263
		end
		t2260.fhb = false
		t2260.imdd = 0
		t2260.duih = false
		t2260.rsd = 100
		t2260.umoa = true
		t2260.ibfc = false
		t2260.bfht = 0.3
		t2260.pfh = true
		t2260.pfht = 0.5
		t2260.after = 0
		t2260.dp = false
		t2260.imb = false
		t2260.phd = false
		t2260.smn = false
		t2260.phds = 0.6
		t2260.iae = false
		t2260.ha = false
		t2260.smod = "WeaponTest"
		t2260.imxd = 72
		t2260.drl = true
		t2260.nvfb = true
		t2260.aatk = false
		t2260.tag = "M1"
		t1049["rbxassetid://7600160919"] = t2260
		end
		do
		local t2264 = {
			rpd = 0,
			hso = 6,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8227583745",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "CroccoSwipes"
		}
		do
		local t2265 = { Y = 0, X = 0, Z = 0 }
		t2264.hitbox = t2265
		end
		t2264.fhb = true
		t2264.imdd = 0
		t2264.duih = false
		t2264.rsd = 0
		t2264.umoa = true
		t2264.ibfc = false
		t2264.bfht = 0.3
		t2264.pfh = false
		t2264.pfht = 0.15
		t2264.after = 0
		t2264.dp = false
		t2264.imb = false
		t2264.phd = false
		t2264.smn = false
		t2264.phds = 0
		t2264.iae = false
		t2264.ha = true
		t2264.smod = "CroccoSwipes"
		t2264.imxd = 107
		t2264.drl = true
		t2264.nvfb = false
		t2264.aatk = false
		t2264.tag = v195
		t1049["rbxassetid://8227583745"] = t2264
		end
		do
		local t2266 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2442 = table.create(1)
		do
		local t2267 = { _type = "Forced Full Dodge", name = "1" }
		local t2268 = { Y = 140, X = 140, Z = 139 }
		t2267.hitbox = t2268
		t2267.when = 1280
		t2267.ihbc = false
		v2442[1] = t2267
		end
		t2266.actions = v2442
		t2266.ndfb = false
		t2266.nbfb = false
		t2266._id = "rbxassetid://130877926065710"
		t2266.mat = 2000
		t2266.rpue = false
		t2266.srpn = false
		t2266.punishable = 0
		t2266.name = "OwlPrimeExplosion"
		do
		local t2269 = { Y = 0, X = 0, Z = 0 }
		t2266.hitbox = t2269
		end
		t2266.fhb = false
		t2266.imdd = 0
		t2266.duih = false
		t2266.rsd = 0
		t2266.umoa = false
		t2266.ibfc = false
		t2266.bfht = 0.3
		t2266.pfh = false
		t2266.pfht = 0.15
		t2266.after = 0
		t2266.dp = false
		t2266.imb = false
		t2266.phd = false
		t2266.smn = false
		t2266.phds = 0
		t2266.iae = false
		t2266.ha = true
		t2266.smod = v194
		t2266.imxd = 161
		t2266.drl = true
		t2266.nvfb = false
		t2266.aatk = false
		t2266.tag = v195
		t1049["rbxassetid://130877926065710"] = t2266
		end
		do
		local t2270 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2443 = table.create(1)
		do
		local t2271 = { _type = v193, name = "1" }
		local t2272 = { Y = 15, X = 14, Z = 15 }
		t2271.hitbox = t2272
		t2271.when = 600
		t2271.ihbc = false
		v2443[1] = t2271
		end
		t2270.actions = v2443
		t2270.ndfb = true
		t2270.nbfb = false
		t2270._id = "rbxassetid://7543558046"
		t2270.mat = 2000
		t2270.rpue = false
		t2270.srpn = false
		t2270.punishable = 0
		t2270.name = "FlameAssault"
		do
		local t2273 = { Y = 16, X = 16, Z = 18 }
		t2270.hitbox = t2273
		end
		t2270.fhb = true
		t2270.imdd = 0
		t2270.duih = true
		t2270.rsd = 0
		t2270.umoa = false
		t2270.ibfc = false
		t2270.bfht = 0.3
		t2270.pfh = false
		t2270.pfht = 0.15
		t2270.after = 0
		t2270.dp = false
		t2270.imb = false
		t2270.phd = false
		t2270.smn = false
		t2270.phds = 0
		t2270.iae = true
		t2270.ha = false
		t2270.smod = v194
		t2270.imxd = 193
		t2270.drl = true
		t2270.nvfb = false
		t2270.aatk = false
		t2270.tag = "Mantra"
		t1049["rbxassetid://7543558046"] = t2270
		end
		do
		local t2274 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2444 = table.create(1)
		do
		local t2275 = { _type = v193, name = "1" }
		local t2276 = { Y = 72, X = 72, Z = 71 }
		t2275.hitbox = t2276
		t2275.when = 1000
		t2275.ihbc = false
		v2444[1] = t2275
		end
		t2274.actions = v2444
		t2274.ndfb = false
		t2274.nbfb = false
		t2274._id = "rbxassetid://84773513700650"
		t2274.mat = 2000
		t2274.rpue = false
		t2274.srpn = false
		t2274.punishable = 0
		t2274.name = "BloodCurdle"
		do
		local t2277 = { Y = 0, X = 0, Z = 0 }
		t2274.hitbox = t2277
		end
		t2274.fhb = false
		t2274.imdd = 0
		t2274.duih = false
		t2274.rsd = 0
		t2274.umoa = false
		t2274.ibfc = false
		t2274.bfht = 0.3
		t2274.pfh = false
		t2274.pfht = 0.15
		t2274.after = 0
		t2274.dp = false
		t2274.imb = false
		t2274.phd = false
		t2274.smn = false
		t2274.phds = 0
		t2274.iae = false
		t2274.ha = false
		t2274.smod = v194
		t2274.imxd = 64
		t2274.drl = true
		t2274.nvfb = false
		t2274.aatk = false
		t2274.tag = "Mantra"
		t1049["rbxassetid://84773513700650"] = t2274
		end
		do
		local t2278 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2445 = table.create(1)
		do
		local t2279 = { _type = v193, name = "1" }
		local t2280 = { Y = 25, X = 21, Z = 19 }
		t2279.hitbox = t2280
		t2279.when = 300
		t2279.ihbc = false
		v2445[1] = t2279
		end
		t2278.actions = v2445
		t2278.ndfb = false
		t2278.nbfb = true
		t2278._id = "rbxassetid://90021911048794"
		t2278.mat = 2000
		t2278.rpue = false
		t2278.srpn = false
		t2278.punishable = 0
		t2278.name = "ToonsCritAerial"
		do
		local t2281 = { Y = 0, X = 0, Z = 0 }
		t2278.hitbox = t2281
		end
		t2278.fhb = false
		t2278.imdd = 0
		t2278.duih = false
		t2278.rsd = 0
		t2278.umoa = false
		t2278.ibfc = false
		t2278.bfht = 0.3
		t2278.pfh = false
		t2278.pfht = 0.207
		t2278.after = 0
		t2278.dp = false
		t2278.imb = false
		t2278.phd = false
		t2278.smn = false
		t2278.phds = 0
		t2278.iae = false
		t2278.ha = true
		t2278.smod = "WeaponTest"
		t2278.imxd = 64
		t2278.drl = true
		t2278.nvfb = false
		t2278.aatk = false
		t2278.tag = "Critical"
		t1049["rbxassetid://90021911048794"] = t2278
		end
		do
		local t2282 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8365199156",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "PrimadonMidPunch"
		}
		do
		local t2283 = { Y = 0, X = 0, Z = 0 }
		t2282.hitbox = t2283
		end
		t2282.fhb = true
		t2282.imdd = 0
		t2282.duih = false
		t2282.rsd = 0
		t2282.umoa = true
		t2282.ibfc = false
		t2282.bfht = 0.3
		t2282.pfh = false
		t2282.pfht = 0.15
		t2282.after = 0
		t2282.dp = false
		t2282.imb = false
		t2282.phd = false
		t2282.smn = false
		t2282.phds = 0
		t2282.iae = false
		t2282.ha = false
		t2282.smod = "PrimadonMidPunch"
		t2282.imxd = 107
		t2282.drl = true
		t2282.nvfb = false
		t2282.aatk = false
		t2282.tag = v195
		t1049["rbxassetid://8365199156"] = t2282
		end
		do
		local t2284 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2446 = table.create(1)
		do
		local t2285 = { _type = v193, name = "Release" }
		local t2286 = { Y = 12, X = 16, Z = 16 }
		t2285.hitbox = t2286
		t2285.when = 300
		t2285.ihbc = false
		v2446[1] = t2285
		end
		t2284.actions = v2446
		t2284.ndfb = false
		t2284.nbfb = false
		t2284._id = "rbxassetid://11493920418"
		t2284.mat = 2000
		t2284.rpue = false
		t2284.srpn = false
		t2284.punishable = 0
		t2284.name = "Scythe_1"
		do
		local t2287 = { Y = 0, X = 0, Z = 0 }
		t2284.hitbox = t2287
		end
		t2284.fhb = false
		t2284.imdd = 0
		t2284.duih = false
		t2284.rsd = 0
		t2284.umoa = true
		t2284.ibfc = false
		t2284.bfht = 0.3
		t2284.pfh = true
		t2284.pfht = 0.5000000596046448
		t2284.after = 0
		t2284.dp = false
		t2284.imb = false
		t2284.phd = false
		t2284.smn = false
		t2284.phds = 0.6
		t2284.iae = false
		t2284.ha = false
		t2284.smod = "WeaponTest"
		t2284.imxd = 72
		t2284.drl = true
		t2284.nvfb = true
		t2284.aatk = false
		t2284.tag = "M1"
		t1049["rbxassetid://11493920418"] = t2284
		end
		do
		local t2288 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2447 = table.create(1)
		do
		local t2289 = { _type = v193, name = "Release" }
		local t2290 = { Y = 10, X = 14, Z = 12 }
		t2289.hitbox = t2290
		t2289.when = 400
		t2289.ihbc = false
		v2447[1] = t2289
		end
		t2288.actions = v2447
		t2288.ndfb = false
		t2288.nbfb = false
		t2288._id = "rbxassetid://18592050844"
		t2288.mat = 2000
		t2288.rpue = false
		t2288.srpn = false
		t2288.punishable = 0
		t2288.name = "Rupture2"
		do
		local t2291 = { Y = 0, X = 0, Z = 0 }
		t2288.hitbox = t2291
		end
		t2288.fhb = true
		t2288.imdd = 0
		t2288.duih = false
		t2288.rsd = 0
		t2288.umoa = false
		t2288.ibfc = false
		t2288.bfht = 0.3
		t2288.pfh = false
		t2288.pfht = 0.15
		t2288.after = 0
		t2288.dp = false
		t2288.imb = false
		t2288.phd = false
		t2288.smn = false
		t2288.phds = 0
		t2288.iae = false
		t2288.ha = false
		t2288.smod = v194
		t2288.imxd = 43
		t2288.drl = true
		t2288.nvfb = false
		t2288.aatk = false
		t2288.tag = "Mantra"
		t1049["rbxassetid://18592050844"] = t2288
		end
		do
		local t2292 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2448 = table.create(1)
		do
		local t2293 = { _type = v193, name = "1" }
		local t2294 = { Y = 14, X = 14, Z = 15 }
		t2293.hitbox = t2294
		t2293.when = 400
		t2293.ihbc = false
		v2448[1] = t2293
		end
		t2292.actions = v2448
		t2292.ndfb = false
		t2292.nbfb = false
		t2292._id = "rbxassetid://12496640760"
		t2292.mat = 2000
		t2292.rpue = false
		t2292.srpn = false
		t2292.punishable = 0
		t2292.name = "MaliceAerial"
		do
		local t2295 = { Y = 15, X = 16, Z = 20 }
		t2292.hitbox = t2295
		end
		t2292.fhb = true
		t2292.imdd = 0
		t2292.duih = false
		t2292.rsd = 0
		t2292.umoa = true
		t2292.ibfc = false
		t2292.bfht = 0.3
		t2292.pfh = true
		t2292.pfht = 0.15
		t2292.after = 0
		t2292.dp = false
		t2292.imb = false
		t2292.phd = true
		t2292.smn = false
		t2292.phds = 0
		t2292.iae = false
		t2292.ha = false
		t2292.smod = "WeaponAerialAttackTest"
		t2292.imxd = 72
		t2292.drl = true
		t2292.nvfb = true
		t2292.aatk = false
		t2292.tag = "M1"
		t1049["rbxassetid://12496640760"] = t2292
		end
		do
		local t2296 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2449 = table.create(1)
		do
		local t2297 = { _type = v193, name = "1" }
		local t2298 = { Y = 20, X = 20, Z = 22 }
		t2297.hitbox = t2298
		t2297.when = 425
		t2297.ihbc = false
		v2449[1] = t2297
		end
		t2296.actions = v2449
		t2296.ndfb = false
		t2296.nbfb = false
		t2296._id = "rbxassetid://17481307114"
		t2296.mat = 2000
		t2296.rpue = false
		t2296.srpn = false
		t2296.punishable = 0
		t2296.name = "ArdourSlicer"
		do
		local t2299 = { Y = 0, X = 0, Z = 0 }
		t2296.hitbox = t2299
		end
		t2296.fhb = true
		t2296.imdd = 0
		t2296.duih = false
		t2296.rsd = 0
		t2296.umoa = false
		t2296.ibfc = false
		t2296.bfht = 0.3
		t2296.pfh = false
		t2296.pfht = 0.15
		t2296.after = 0
		t2296.dp = false
		t2296.imb = false
		t2296.phd = false
		t2296.smn = false
		t2296.phds = 0
		t2296.iae = false
		t2296.ha = false
		t2296.smod = "ArdourSlicer"
		t2296.imxd = 75
		t2296.drl = true
		t2296.nvfb = false
		t2296.aatk = false
		t2296.tag = "Mantra"
		t1049["rbxassetid://17481307114"] = t2296
		end
		do
		local t2300 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9551012380",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "IceEruption"
		}
		do
		local t2301 = { Y = 0, X = 0, Z = 0 }
		t2300.hitbox = t2301
		end
		t2300.fhb = true
		t2300.imdd = 0
		t2300.duih = false
		t2300.rsd = 0
		t2300.umoa = true
		t2300.ibfc = false
		t2300.bfht = 0.3
		t2300.pfh = false
		t2300.pfht = 0.15
		t2300.after = 0
		t2300.dp = false
		t2300.imb = false
		t2300.phd = false
		t2300.smn = false
		t2300.phds = 0
		t2300.iae = false
		t2300.ha = false
		t2300.smod = "IceEruption"
		t2300.imxd = 64
		t2300.drl = true
		t2300.nvfb = false
		t2300.aatk = false
		t2300.tag = "Mantra"
		t1049["rbxassetid://9551012380"] = t2300
		end
		do
		local t2302 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2450 = table.create(1)
		do
		local t2303 = { _type = v193, name = "Release" }
		local t2304 = { Y = 20, X = 15, Z = 20 }
		t2303.hitbox = t2304
		t2303.when = 450
		t2303.ihbc = false
		v2450[1] = t2303
		end
		t2302.actions = v2450
		t2302.ndfb = false
		t2302.nbfb = false
		t2302._id = "rbxassetid://7018083796"
		t2302.mat = 2000
		t2302.rpue = false
		t2302.srpn = false
		t2302.punishable = 0
		t2302.name = "EnforcerSwing2"
		do
		local t2305 = { Y = 0, X = 0, Z = 0 }
		t2302.hitbox = t2305
		end
		t2302.fhb = true
		t2302.imdd = 0
		t2302.duih = false
		t2302.rsd = 0
		t2302.umoa = false
		t2302.ibfc = false
		t2302.bfht = 0.3
		t2302.pfh = false
		t2302.pfht = 0.15
		t2302.after = 0
		t2302.dp = false
		t2302.imb = false
		t2302.phd = false
		t2302.smn = false
		t2302.phds = 0
		t2302.iae = false
		t2302.ha = true
		t2302.smod = v194
		t2302.imxd = 32
		t2302.drl = true
		t2302.nvfb = false
		t2302.aatk = false
		t2302.tag = v195
		t1049["rbxassetid://7018083796"] = t2302
		end
		do
		local t2306 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2451 = table.create(1)
		do
		local t2307 = { _type = v193, name = "1" }
		local t2308 = { Y = 31, X = 28, Z = 28 }
		t2307.hitbox = t2308
		t2307.when = 550
		t2307.ihbc = false
		v2451[1] = t2307
		end
		t2306.actions = v2451
		t2306.ndfb = false
		t2306.nbfb = true
		t2306._id = "rbxassetid://16746044904"
		t2306.mat = 2000
		t2306.rpue = false
		t2306.srpn = false
		t2306.punishable = 0
		t2306.name = "ImperialSlam"
		do
		local t2309 = { Y = 0, X = 0, Z = 0 }
		t2306.hitbox = t2309
		end
		t2306.fhb = false
		t2306.imdd = 0
		t2306.duih = false
		t2306.rsd = 0
		t2306.umoa = false
		t2306.ibfc = false
		t2306.bfht = 0.3
		t2306.pfh = false
		t2306.pfht = 0.15
		t2306.after = 0
		t2306.dp = false
		t2306.imb = false
		t2306.phd = false
		t2306.smn = false
		t2306.phds = 0
		t2306.iae = false
		t2306.ha = true
		t2306.smod = v194
		t2306.imxd = 96
		t2306.drl = true
		t2306.nvfb = false
		t2306.aatk = false
		t2306.tag = "Critical"
		t1049["rbxassetid://16746044904"] = t2306
		end
		do
		local t2310 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2452 = table.create(1)
		do
		local t2311 = { _type = v193, name = "1" }
		local t2312 = { Y = 11, X = 11, Z = 15 }
		t2311.hitbox = t2312
		t2311.when = 500
		t2311.ihbc = false
		v2452[1] = t2311
		end
		t2310.actions = v2452
		t2310.ndfb = false
		t2310.nbfb = true
		t2310._id = "rbxassetid://8095864854"
		t2310.mat = 2000
		t2310.rpue = false
		t2310.srpn = false
		t2310.punishable = 0
		t2310.name = "SerpentCrit1"
		do
		local t2313 = { Y = 0, X = 0, Z = 0 }
		t2310.hitbox = t2313
		end
		t2310.fhb = true
		t2310.imdd = 0
		t2310.duih = false
		t2310.rsd = 0
		t2310.umoa = false
		t2310.ibfc = false
		t2310.bfht = 0.3
		t2310.pfh = false
		t2310.pfht = 0.15
		t2310.after = 0
		t2310.dp = false
		t2310.imb = false
		t2310.phd = false
		t2310.smn = false
		t2310.phds = 0
		t2310.iae = true
		t2310.ha = true
		t2310.smod = v194
		t2310.imxd = 64
		t2310.drl = true
		t2310.nvfb = false
		t2310.aatk = false
		t2310.tag = "Critical"
		t1049["rbxassetid://8095864854"] = t2310
		end
		do
		local t2314 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2453 = table.create(1)
		do
		local t2315 = { _type = v193, name = "1" }
		local t2316 = { Y = 20, X = 20, Z = 21 }
		t2315.hitbox = t2316
		t2315.when = 800
		t2315.ihbc = false
		v2453[1] = t2315
		end
		t2314.actions = v2453
		t2314.ndfb = false
		t2314.nbfb = true
		t2314._id = "rbxassetid://7367818208"
		t2314.mat = 2000
		t2314.rpue = false
		t2314.srpn = false
		t2314.punishable = 0
		t2314.name = "GreatswordCritical"
		do
		local t2317 = { Y = 0, X = 0, Z = 0 }
		t2314.hitbox = t2317
		end
		t2314.fhb = true
		t2314.imdd = 0
		t2314.duih = false
		t2314.rsd = 0
		t2314.umoa = false
		t2314.ibfc = false
		t2314.bfht = 0
		t2314.pfh = true
		t2314.pfht = 0.302
		t2314.after = 0
		t2314.dp = false
		t2314.imb = false
		t2314.phd = false
		t2314.smn = false
		t2314.phds = 0
		t2314.iae = false
		t2314.ha = true
		t2314.smod = "GreatswordCritical"
		t2314.imxd = 118
		t2314.drl = true
		t2314.nvfb = false
		t2314.aatk = false
		t2314.tag = "Critical"
		t1049["rbxassetid://7367818208"] = t2314
		end
		do
		local t2318 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2454 = table.create(1)
		do
		local t2319 = { _type = v193, name = "1" }
		local t2320 = { Y = 11, X = 14, Z = 20 }
		t2319.hitbox = t2320
		t2319.when = 370
		t2319.ihbc = false
		v2454[1] = t2319
		end
		t2318.actions = v2454
		t2318.ndfb = false
		t2318.nbfb = true
		t2318._id = "rbxassetid://8172871094"
		t2318.mat = 2000
		t2318.rpue = false
		t2318.srpn = false
		t2318.punishable = 0
		t2318.name = "RifleSpearCrit"
		do
		local t2321 = { Y = 0, X = 0, Z = 0 }
		t2318.hitbox = t2321
		end
		t2318.fhb = true
		t2318.imdd = 0
		t2318.duih = false
		t2318.rsd = 0
		t2318.umoa = true
		t2318.ibfc = false
		t2318.bfht = 0.3
		t2318.pfh = false
		t2318.pfht = 0.15
		t2318.after = 0
		t2318.dp = false
		t2318.imb = false
		t2318.phd = false
		t2318.smn = false
		t2318.phds = 0
		t2318.iae = false
		t2318.ha = true
		t2318.smod = "RifleSpear"
		t2318.imxd = 86
		t2318.drl = true
		t2318.nvfb = false
		t2318.aatk = false
		t2318.tag = "Critical"
		t1049["rbxassetid://8172871094"] = t2318
		end
		do
		local t2322 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2455 = table.create(1)
		do
		local t2323 = { _type = v193, name = "1" }
		local t2324 = { Y = 14, X = 14, Z = 85 }
		t2323.hitbox = t2324
		t2323.when = 700
		t2323.ihbc = false
		v2455[1] = t2323
		end
		t2322.actions = v2455
		t2322.ndfb = false
		t2322.nbfb = false
		t2322._id = "rbxassetid://7616100008"
		t2322.mat = 2000
		t2322.rpue = false
		t2322.srpn = false
		t2322.punishable = 0
		t2322.name = "IceBeam"
		do
		local t2325 = { Y = 15, X = 15, Z = 85 }
		t2322.hitbox = t2325
		end
		t2322.fhb = true
		t2322.imdd = 0
		t2322.duih = false
		t2322.rsd = 0
		t2322.umoa = true
		t2322.ibfc = false
		t2322.bfht = 0.3
		t2322.pfh = true
		t2322.pfht = 0.15
		t2322.after = 0
		t2322.dp = false
		t2322.imb = false
		t2322.phd = false
		t2322.smn = false
		t2322.phds = 0
		t2322.iae = false
		t2322.ha = false
		t2322.smod = "IceBeam"
		t2322.imxd = 129
		t2322.drl = true
		t2322.nvfb = false
		t2322.aatk = false
		t2322.tag = "Mantra"
		t1049["rbxassetid://7616100008"] = t2322
		end
		do
		local t2326 = { rpd = 300, hso = 0, ieae = false, iapf = false }
		local v2456 = table.create(1)
		do
		local t2327 = { _type = "Dodge", name = "Release" }
		local t2328 = { Y = 100, X = 100, Z = 100 }
		t2327.hitbox = t2328
		t2327.when = 400
		t2327.ihbc = false
		v2456[1] = t2327
		end
		t2326.actions = v2456
		t2326.ndfb = false
		t2326.nbfb = false
		t2326._id = "rbxassetid://7019018522"
		t2326.mat = 2000
		t2326.rpue = true
		t2326.srpn = false
		t2326.punishable = 0
		t2326.name = "EnforcerSpin"
		do
		local t2329 = { Y = 25, X = 25, Z = 25 }
		t2326.hitbox = t2329
		end
		t2326.fhb = false
		t2326.imdd = 0
		t2326.duih = true
		t2326.rsd = 500
		t2326.umoa = false
		t2326.ibfc = false
		t2326.bfht = 0.3
		t2326.pfh = false
		t2326.pfht = 0.15
		t2326.after = 0
		t2326.dp = false
		t2326.imb = false
		t2326.phd = false
		t2326.smn = false
		t2326.phds = 0
		t2326.iae = false
		t2326.ha = true
		t2326.smod = v194
		t2326.imxd = 107
		t2326.drl = true
		t2326.nvfb = false
		t2326.aatk = false
		t2326.tag = v195
		t1049["rbxassetid://7019018522"] = t2326
		end
		do
		local t2330 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2457 = table.create(1)
		do
		local t2331 = { _type = v193, name = "Release" }
		local t2332 = { Y = 11, X = 15, Z = 18 }
		t2331.hitbox = t2332
		t2331.when = 600
		t2331.ihbc = false
		v2457[1] = t2331
		end
		t2330.actions = v2457
		t2330.ndfb = false
		t2330.nbfb = true
		t2330._id = "rbxassetid://96751478415634"
		t2330.mat = 2000
		t2330.rpue = false
		t2330.srpn = false
		t2330.punishable = 0
		t2330.name = "WealnWoeCrit"
		do
		local t2333 = { Y = 0, X = 0, Z = 0 }
		t2330.hitbox = t2333
		end
		t2330.fhb = false
		t2330.imdd = 0
		t2330.duih = false
		t2330.rsd = 0
		t2330.umoa = false
		t2330.ibfc = false
		t2330.bfht = 0
		t2330.pfh = false
		t2330.pfht = 0.15
		t2330.after = 0
		t2330.dp = false
		t2330.imb = false
		t2330.phd = false
		t2330.smn = false
		t2330.phds = 0
		t2330.iae = false
		t2330.ha = true
		t2330.smod = v194
		t2330.imxd = 75
		t2330.drl = true
		t2330.nvfb = false
		t2330.aatk = false
		t2330.tag = "Critical"
		t1049["rbxassetid://96751478415634"] = t2330
		end
		do
		local t2334 = {
			rpd = 150,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6501497627",
			mat = 2000,
			rpue = true,
			srpn = false,
			punishable = 0,
			name = "GolemCyclone"
		}
		do
		local t2335 = { Y = 40, X = 15, Z = 25 }
		t2334.hitbox = t2335
		end
		t2334.fhb = true
		t2334.imdd = 0
		t2334.duih = true
		t2334.rsd = 3600
		t2334.umoa = false
		t2334.ibfc = false
		t2334.bfht = 0.3
		t2334.pfh = false
		t2334.pfht = 0.15
		t2334.after = 0
		t2334.dp = false
		t2334.imb = false
		t2334.phd = false
		t2334.smn = false
		t2334.phds = 0
		t2334.iae = false
		t2334.ha = true
		t2334.smod = v194
		t2334.imxd = 107
		t2334.drl = true
		t2334.nvfb = false
		t2334.aatk = false
		t2334.tag = v195
		t1049["rbxassetid://6501497627"] = t2334
		end
		do
		local t2336 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://95071929775027",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericTwinbladeAerial"
		}
		do
		local t2337 = { Y = 0, X = 0, Z = 0 }
		t2336.hitbox = t2337
		end
		t2336.fhb = true
		t2336.imdd = 0
		t2336.duih = false
		t2336.rsd = 0
		t2336.umoa = true
		t2336.ibfc = false
		t2336.bfht = 0.3
		t2336.pfh = true
		t2336.pfht = 0.15
		t2336.after = 0
		t2336.dp = false
		t2336.imb = false
		t2336.phd = true
		t2336.smn = false
		t2336.phds = 0
		t2336.iae = false
		t2336.ha = false
		t2336.smod = "WeaponAerialAttackTest"
		t2336.imxd = 72
		t2336.drl = true
		t2336.nvfb = true
		t2336.aatk = false
		t2336.tag = "M1"
		t1049["rbxassetid://95071929775027"] = t2336
		end
		do
		local t2338 = { rpd = 0, hso = 7, ieae = false, iapf = false }
		local v2458 = table.create(1)
		do
		local t2339 = { _type = "Dodge", name = "Release" }
		local t2340 = { Y = 40, X = 40, Z = 43 }
		t2339.hitbox = t2340
		t2339.when = 500
		t2339.ihbc = false
		v2458[1] = t2339
		end
		t2338.actions = v2458
		t2338.ndfb = false
		t2338.nbfb = false
		t2338._id = "rbxassetid://106711913879378"
		t2338.mat = 2000
		t2338.rpue = false
		t2338.srpn = false
		t2338.punishable = 0
		t2338.name = "StoneKnightKick"
		do
		local t2341 = { Y = 0, X = 0, Z = 0 }
		t2338.hitbox = t2341
		end
		t2338.fhb = true
		t2338.imdd = 0
		t2338.duih = false
		t2338.rsd = 0
		t2338.umoa = false
		t2338.ibfc = false
		t2338.bfht = 0.3
		t2338.pfh = false
		t2338.pfht = 0.15
		t2338.after = 0
		t2338.dp = false
		t2338.imb = false
		t2338.phd = false
		t2338.smn = false
		t2338.phds = 0
		t2338.iae = false
		t2338.ha = true
		t2338.smod = v194
		t2338.imxd = 96
		t2338.drl = true
		t2338.nvfb = false
		t2338.aatk = false
		t2338.tag = v195
		t1049["rbxassetid://106711913879378"] = t2338
		end
		do
		local t2342 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2459 = table.create(1)
		do
		local t2343 = { _type = v193, name = "Release" }
		local t2344 = { Y = 20, X = 18, Z = 21 }
		t2343.hitbox = t2344
		t2343.when = 550
		t2343.ihbc = false
		v2459[1] = t2343
		end
		t2342.actions = v2459
		t2342.ndfb = false
		t2342.nbfb = true
		t2342._id = "rbxassetid://7861135817"
		t2342.mat = 2000
		t2342.rpue = false
		t2342.srpn = false
		t2342.punishable = 0
		t2342.name = "LightningKick"
		do
		local t2345 = { Y = 0, X = 0, Z = 0 }
		t2342.hitbox = t2345
		end
		t2342.fhb = true
		t2342.imdd = 0
		t2342.duih = false
		t2342.rsd = 0
		t2342.umoa = false
		t2342.ibfc = false
		t2342.bfht = 0
		t2342.pfh = false
		t2342.pfht = 0.15
		t2342.after = 0
		t2342.dp = false
		t2342.imb = false
		t2342.phd = false
		t2342.smn = false
		t2342.phds = 0
		t2342.iae = false
		t2342.ha = false
		t2342.smod = v194
		t2342.imxd = 64
		t2342.drl = true
		t2342.nvfb = false
		t2342.aatk = false
		t2342.tag = "Mantra"
		t1049["rbxassetid://7861135817"] = t2342
		end
		do
		local t2346 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2460 = table.create(1)
		do
		local t2347 = { _type = v193, name = "1" }
		local t2348 = { Y = 43, X = 42, Z = 41 }
		t2347.hitbox = t2348
		t2347.when = 0
		t2347.ihbc = false
		v2460[1] = t2347
		end
		t2346.actions = v2460
		t2346.ndfb = false
		t2346.nbfb = false
		t2346._id = "rbxassetid://5828315760"
		t2346.mat = 2000
		t2346.rpue = false
		t2346.srpn = false
		t2346.punishable = 0
		t2346.name = "AirForce"
		do
		local t2349 = { Y = 0, X = 0, Z = 0 }
		t2346.hitbox = t2349
		end
		t2346.fhb = true
		t2346.imdd = 0
		t2346.duih = false
		t2346.rsd = 0
		t2346.umoa = true
		t2346.ibfc = false
		t2346.bfht = 0.3
		t2346.pfh = true
		t2346.pfht = 0.15
		t2346.after = 0
		t2346.dp = false
		t2346.imb = false
		t2346.phd = false
		t2346.smn = false
		t2346.phds = 0
		t2346.iae = false
		t2346.ha = false
		t2346.smod = "AirForce"
		t2346.imxd = 107
		t2346.drl = true
		t2346.nvfb = false
		t2346.aatk = false
		t2346.tag = "Mantra"
		t1049["rbxassetid://5828315760"] = t2346
		end
		do
		local t2350 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2461 = table.create(1)
		do
		local t2351 = { _type = v193, name = "1" }
		local t2352 = { Y = 31, X = 33, Z = 33 }
		t2351.hitbox = t2352
		t2351.when = 500
		t2351.ihbc = false
		v2461[1] = t2351
		end
		t2350.actions = v2461
		t2350.ndfb = false
		t2350.nbfb = true
		t2350._id = "rbxassetid://6500291394"
		t2350.mat = 2000
		t2350.rpue = false
		t2350.srpn = false
		t2350.punishable = 0
		t2350.name = "LightningImpact"
		do
		local t2353 = { Y = 31, X = 33, Z = 33 }
		t2350.hitbox = t2353
		end
		t2350.fhb = false
		t2350.imdd = 0
		t2350.duih = true
		t2350.rsd = 0
		t2350.umoa = false
		t2350.ibfc = false
		t2350.bfht = 0.3
		t2350.pfh = false
		t2350.pfht = 0.15
		t2350.after = 0
		t2350.dp = false
		t2350.imb = false
		t2350.phd = false
		t2350.smn = false
		t2350.phds = 0
		t2350.iae = true
		t2350.ha = false
		t2350.smod = "LightningImpact"
		t2350.imxd = 107
		t2350.drl = true
		t2350.nvfb = false
		t2350.aatk = false
		t2350.tag = "Mantra"
		t1049["rbxassetid://6500291394"] = t2350
		end
		do
		local t2354 = {
			rpd = 200,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://128929685763553",
			mat = 2000,
			rpue = true,
			srpn = false,
			punishable = 0,
			name = "FlamethrowerCrit"
		}
		do
		local t2355 = { Y = 31, X = 12, Z = 16 }
		t2354.hitbox = t2355
		end
		t2354.fhb = true
		t2354.imdd = 0
		t2354.duih = true
		t2354.rsd = 400
		t2354.umoa = false
		t2354.ibfc = false
		t2354.bfht = 0.3
		t2354.pfh = false
		t2354.pfht = 0.15
		t2354.after = 0
		t2354.dp = false
		t2354.imb = false
		t2354.phd = false
		t2354.smn = false
		t2354.phds = 0
		t2354.iae = false
		t2354.ha = true
		t2354.smod = v194
		t2354.imxd = 21
		t2354.drl = true
		t2354.nvfb = false
		t2354.aatk = false
		t2354.tag = "Critical"
		t1049["rbxassetid://128929685763553"] = t2354
		end
		do
		local t2356 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2462 = table.create(1)
		do
		local t2357 = { _type = v193, name = "Release" }
		local t2358 = { Y = 32.000003814697266, X = 16.000001907348633, Z = 32.000003814697266 }
		t2357.hitbox = t2358
		t2357.when = 450
		t2357.ihbc = false
		v2462[1] = t2357
		end
		t2356.actions = v2462
		t2356.ndfb = false
		t2356.nbfb = false
		t2356._id = "rbxassetid://7018046790"
		t2356.mat = 2000
		t2356.rpue = false
		t2356.srpn = false
		t2356.punishable = 0
		t2356.name = "EnforcerSwing1"
		do
		local t2359 = { Y = 0, X = 0, Z = 0 }
		t2356.hitbox = t2359
		end
		t2356.fhb = true
		t2356.imdd = 0
		t2356.duih = false
		t2356.rsd = 0
		t2356.umoa = false
		t2356.ibfc = false
		t2356.bfht = 0.3
		t2356.pfh = false
		t2356.pfht = 0.15
		t2356.after = 0
		t2356.dp = false
		t2356.imb = false
		t2356.phd = false
		t2356.smn = false
		t2356.phds = 0
		t2356.iae = false
		t2356.ha = true
		t2356.smod = v194
		t2356.imxd = 32
		t2356.drl = true
		t2356.nvfb = false
		t2356.aatk = false
		t2356.tag = v195
		t1049["rbxassetid://7018046790"] = t2356
		end
		do
		local t2360 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2463 = table.create(1)
		do
		local t2361 = { _type = v193, name = "1" }
		local t2362 = { Y = 20, X = 21, Z = 21 }
		t2361.hitbox = t2362
		t2361.when = 400
		t2361.ihbc = false
		v2463[1] = t2361
		end
		t2360.actions = v2463
		t2360.ndfb = false
		t2360.nbfb = true
		t2360._id = "rbxassetid://95605722077074"
		t2360.mat = 2000
		t2360.rpue = false
		t2360.srpn = false
		t2360.punishable = 0
		t2360.name = "FangRunningCrit"
		do
		local t2363 = { Y = 0, X = 0, Z = 0 }
		t2360.hitbox = t2363
		end
		t2360.fhb = false
		t2360.imdd = 0
		t2360.duih = false
		t2360.rsd = 0
		t2360.umoa = false
		t2360.ibfc = false
		t2360.bfht = 0.3
		t2360.pfh = true
		t2360.pfht = 0.15
		t2360.after = 0
		t2360.dp = false
		t2360.imb = false
		t2360.phd = false
		t2360.smn = false
		t2360.phds = 0
		t2360.iae = false
		t2360.ha = true
		t2360.smod = v194
		t2360.imxd = 96
		t2360.drl = true
		t2360.nvfb = false
		t2360.aatk = false
		t2360.tag = "Critical"
		t1049["rbxassetid://95605722077074"] = t2360
		end
		do
		local t2364 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2464 = table.create(1)
		do
		local t2365 = { _type = v193, name = "1" }
		local t2366 = { Y = 16, X = 16, Z = 30 }
		t2365.hitbox = t2366
		t2365.when = 520
		t2365.ihbc = false
		v2464[1] = t2365
		end
		t2364.actions = v2464
		t2364.ndfb = false
		t2364.nbfb = false
		t2364._id = "rbxassetid://137313477686049"
		t2364.mat = 2000
		t2364.rpue = false
		t2364.srpn = false
		t2364.punishable = 0
		t2364.name = "BloodOrb"
		do
		local t2367 = { Y = 0, X = 0, Z = 0 }
		t2364.hitbox = t2367
		end
		t2364.fhb = true
		t2364.imdd = 0
		t2364.duih = false
		t2364.rsd = 0
		t2364.umoa = false
		t2364.ibfc = false
		t2364.bfht = 0.3
		t2364.pfh = false
		t2364.pfht = 0.15
		t2364.after = 0
		t2364.dp = false
		t2364.imb = false
		t2364.phd = false
		t2364.smn = false
		t2364.phds = 0
		t2364.iae = false
		t2364.ha = false
		t2364.smod = v194
		t2364.imxd = 70
		t2364.drl = true
		t2364.nvfb = false
		t2364.aatk = false
		t2364.tag = "Mantra"
		t1049["rbxassetid://137313477686049"] = t2364
		end
		do
		local t2368 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2465 = table.create(1)
		do
		local t2369 = { _type = "Jump", name = "1" }
		local t2370 = { Y = 16, X = 16, Z = 16 }
		t2369.hitbox = t2370
		t2369.when = 533
		t2369.ihbc = false
		v2465[1] = t2369
		end
		t2368.actions = v2465
		t2368.ndfb = false
		t2368.nbfb = false
		t2368._id = "rbxassetid://6607519294"
		t2368.mat = 2000
		t2368.rpue = false
		t2368.srpn = false
		t2368.punishable = 0
		t2368.name = "1_GenericGreatsword1"
		do
		local t2371 = { Y = 0, X = 0, Z = 0 }
		t2368.hitbox = t2371
		end
		t2368.fhb = false
		t2368.imdd = 0
		t2368.duih = false
		t2368.rsd = 0
		t2368.umoa = true
		t2368.ibfc = false
		t2368.bfht = 0.3
		t2368.pfh = true
		t2368.pfht = 0.5000000596046448
		t2368.after = 0
		t2368.dp = false
		t2368.imb = false
		t2368.phd = false
		t2368.smn = false
		t2368.phds = 0.6
		t2368.iae = false
		t2368.ha = false
		t2368.smod = "WeaponTest"
		t2368.imxd = 72
		t2368.drl = true
		t2368.nvfb = true
		t2368.aatk = false
		t2368.tag = "M1"
		t1049["rbxassetid://6607519294"] = t2368
		end
		do
		local t2372 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2466 = table.create(1)
		do
		local t2373 = { _type = v193, name = "1" }
		local t2374 = { Y = 16, X = 16, Z = 16 }
		t2373.hitbox = t2374
		t2373.when = 533
		t2373.ihbc = false
		v2466[1] = t2373
		end
		t2372.actions = v2466
		t2372.ndfb = false
		t2372.nbfb = false
		t2372._id = "rbxassetid://5067090007"
		t2372.mat = 2000
		t2372.rpue = false
		t2372.srpn = false
		t2372.punishable = 0
		t2372.name = "1_GenericGreatAxe2"
		do
		local t2375 = { Y = 0, X = 0, Z = 0 }
		t2372.hitbox = t2375
		end
		t2372.fhb = false
		t2372.imdd = 0
		t2372.duih = false
		t2372.rsd = 0
		t2372.umoa = true
		t2372.ibfc = false
		t2372.bfht = 0.3
		t2372.pfh = true
		t2372.pfht = 0.5
		t2372.after = 0
		t2372.dp = false
		t2372.imb = false
		t2372.phd = false
		t2372.smn = false
		t2372.phds = 0.6
		t2372.iae = false
		t2372.ha = false
		t2372.smod = "WeaponTest"
		t2372.imxd = 72
		t2372.drl = true
		t2372.nvfb = true
		t2372.aatk = false
		t2372.tag = "M1"
		t1049["rbxassetid://5067090007"] = t2372
		end
		do
		local t2376 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2467 = table.create(1)
		do
		local t2377 = { _type = v193, name = "Release" }
		local t2378 = { Y = 300, X = 40, Z = 40 }
		t2377.hitbox = t2378
		t2377.when = 575
		t2377.ihbc = false
		v2467[1] = t2377
		end
		t2376.actions = v2467
		t2376.ndfb = false
		t2376.nbfb = true
		t2376._id = "rbxassetid://17120101081"
		t2376.mat = 2000
		t2376.rpue = false
		t2376.srpn = false
		t2376.punishable = 0
		t2376.name = "CoralSmash"
		do
		local t2379 = { Y = 0, X = 0, Z = 0 }
		t2376.hitbox = t2379
		end
		t2376.fhb = true
		t2376.imdd = 0
		t2376.duih = false
		t2376.rsd = 0
		t2376.umoa = false
		t2376.ibfc = false
		t2376.bfht = 0.3
		t2376.pfh = false
		t2376.pfht = 0.2500000298023224
		t2376.after = 0
		t2376.dp = false
		t2376.imb = false
		t2376.phd = false
		t2376.smn = false
		t2376.phds = 0
		t2376.iae = false
		t2376.ha = true
		t2376.smod = v194
		t2376.imxd = 161
		t2376.drl = true
		t2376.nvfb = false
		t2376.aatk = false
		t2376.tag = "Critical"
		t1049["rbxassetid://17120101081"] = t2376
		end
		do
		local t2380 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2468 = table.create(1)
		do
		local t2381 = { _type = "Forced Full Dodge", name = "1" }
		local t2382 = { Y = 50, X = 51, Z = 50 }
		t2381.hitbox = t2382
		t2381.when = 1020
		t2381.ihbc = false
		v2468[1] = t2381
		end
		t2380.actions = v2468
		t2380.ndfb = false
		t2380.nbfb = false
		t2380._id = "rbxassetid://123260957812568"
		t2380.mat = 2000
		t2380.rpue = false
		t2380.srpn = false
		t2380.punishable = 0
		t2380.name = "TitusGroundPound"
		do
		local t2383 = { Y = 0, X = 0, Z = 0 }
		t2380.hitbox = t2383
		end
		t2380.fhb = false
		t2380.imdd = 0
		t2380.duih = false
		t2380.rsd = 0
		t2380.umoa = false
		t2380.ibfc = false
		t2380.bfht = 0.3
		t2380.pfh = false
		t2380.pfht = 0.15
		t2380.after = 0
		t2380.dp = false
		t2380.imb = false
		t2380.phd = false
		t2380.smn = false
		t2380.phds = 0
		t2380.iae = false
		t2380.ha = true
		t2380.smod = v194
		t2380.imxd = 129
		t2380.drl = true
		t2380.nvfb = false
		t2380.aatk = false
		t2380.tag = v195
		t1049["rbxassetid://123260957812568"] = t2380
		end
		do
		local t2384 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2469 = table.create(2)
		do
		local t2385 = { _type = v193, name = "Release" }
		local t2386 = { Y = 14, X = 15, Z = 14 }
		t2385.hitbox = t2386
		t2385.when = 500
		t2385.ihbc = false
		local t2387 = { _type = v193, name = "2" }
		local t2388 = { Y = 14, X = 15, Z = 19 }
		t2387.hitbox = t2388
		t2387.when = 950
		t2387.ihbc = false
		v2469[1] = t2385
		end
		v2469[2] = t2387
		t2384.actions = v2469
		t2384.ndfb = false
		t2384.nbfb = true
		t2384._id = "rbxassetid://99308528426034"
		t2384.mat = 2000
		t2384.rpue = false
		t2384.srpn = false
		t2384.punishable = 0
		t2384.name = "UmbriteCrit"
		do
		local t2389 = { Y = 0, X = 0, Z = 0 }
		t2384.hitbox = t2389
		end
		t2384.fhb = true
		t2384.imdd = 0
		t2384.duih = false
		t2384.rsd = 0
		t2384.umoa = false
		t2384.ibfc = false
		t2384.bfht = 0.3
		t2384.pfh = true
		t2384.pfht = 0.15
		t2384.after = 0
		t2384.dp = false
		t2384.imb = false
		t2384.phd = false
		t2384.smn = false
		t2384.phds = 0
		t2384.iae = false
		t2384.ha = true
		t2384.smod = v194
		t2384.imxd = 86
		t2384.drl = true
		t2384.nvfb = false
		t2384.aatk = false
		t2384.tag = "Critical"
		t1049["rbxassetid://99308528426034"] = t2384
		end
		do
		local t2390 = { rpd = 0, hso = 8, ieae = false, iapf = false }
		local v2470 = table.create(1)
		do
		local t2391 = { _type = v193, name = "Release" }
		local t2392 = { Y = 25, X = 10, Z = 20 }
		t2391.hitbox = t2392
		t2391.when = 450
		t2391.ihbc = false
		v2470[1] = t2391
		end
		t2390.actions = v2470
		t2390.ndfb = false
		t2390.nbfb = false
		t2390._id = "rbxassetid://17108258606"
		t2390.mat = 2000
		t2390.rpue = false
		t2390.srpn = false
		t2390.punishable = 0
		t2390.name = "BrutePunch1"
		do
		local t2393 = { Y = 0, X = 0, Z = 0 }
		t2390.hitbox = t2393
		end
		t2390.fhb = true
		t2390.imdd = 0
		t2390.duih = false
		t2390.rsd = 0
		t2390.umoa = true
		t2390.ibfc = false
		t2390.bfht = 0.3
		t2390.pfh = false
		t2390.pfht = 0.15
		t2390.after = 0
		t2390.dp = false
		t2390.imb = false
		t2390.phd = false
		t2390.smn = false
		t2390.phds = 0
		t2390.iae = false
		t2390.ha = false
		t2390.smod = "BrutePunch"
		t2390.imxd = 43
		t2390.drl = true
		t2390.nvfb = false
		t2390.aatk = false
		t2390.tag = v195
		t1049["rbxassetid://17108258606"] = t2390
		end
		do
		local t2394 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2471 = table.create(1)
		do
		local t2395 = { _type = v193, name = "1" }
		local t2396 = { Y = 18, X = 18, Z = 18 }
		t2395.hitbox = t2396
		t2395.when = 300
		t2395.ihbc = false
		v2471[1] = t2395
		end
		t2394.actions = v2471
		t2394.ndfb = false
		t2394.nbfb = false
		t2394._id = "rbxassetid://9422599069"
		t2394.mat = 2000
		t2394.rpue = false
		t2394.srpn = false
		t2394.punishable = 0
		t2394.name = "ShoulderBashWindup"
		do
		local t2397 = { Y = 0, X = 0, Z = 0 }
		t2394.hitbox = t2397
		end
		t2394.fhb = true
		t2394.imdd = 0
		t2394.duih = false
		t2394.rsd = 0
		t2394.umoa = false
		t2394.ibfc = false
		t2394.bfht = 0.3
		t2394.pfh = false
		t2394.pfht = 0.15
		t2394.after = 0
		t2394.dp = false
		t2394.imb = false
		t2394.phd = false
		t2394.smn = false
		t2394.phds = 0
		t2394.iae = false
		t2394.ha = false
		t2394.smod = v194
		t2394.imxd = 72
		t2394.drl = true
		t2394.nvfb = false
		t2394.aatk = false
		t2394.tag = "Mantra"
		t1049["rbxassetid://9422599069"] = t2394
		end
		do
		local t2398 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2472 = table.create(1)
		do
		local t2399 = { _type = v193, name = "1" }
		local t2400 = { Y = 16, X = 23, Z = 23 }
		t2399.hitbox = t2400
		t2399.when = 0
		t2399.ihbc = false
		v2472[1] = t2399
		end
		t2398.actions = v2472
		t2398.ndfb = false
		t2398.nbfb = false
		t2398._id = "rbxassetid://5053295423"
		t2398.mat = 2000
		t2398.rpue = false
		t2398.srpn = false
		t2398.punishable = 0
		t2398.name = "DarkBladeSpin"
		do
		local t2401 = { Y = 0, X = 0, Z = 0 }
		t2398.hitbox = t2401
		end
		t2398.fhb = false
		t2398.imdd = 0
		t2398.duih = false
		t2398.rsd = 0
		t2398.umoa = false
		t2398.ibfc = false
		t2398.bfht = 0.3
		t2398.pfh = false
		t2398.pfht = 0.15
		t2398.after = 0
		t2398.dp = false
		t2398.imb = false
		t2398.phd = false
		t2398.smn = false
		t2398.phds = 0
		t2398.iae = false
		t2398.ha = false
		t2398.smod = v194
		t2398.imxd = 75
		t2398.drl = true
		t2398.nvfb = false
		t2398.aatk = false
		t2398.tag = "Mantra"
		t1049["rbxassetid://5053295423"] = t2398
		end
		do
		local t2402 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2473 = table.create(1)
		do
		local t2403 = { _type = "Dodge", name = "1" }
		local t2404 = { Y = 40, X = 20, Z = 32 }
		t2403.hitbox = t2404
		t2403.when = 700
		t2403.ihbc = false
		v2473[1] = t2403
		end
		t2402.actions = v2473
		t2402.ndfb = false
		t2402.nbfb = false
		t2402._id = "rbxassetid://75119009295288"
		t2402.mat = 2000
		t2402.rpue = false
		t2402.srpn = false
		t2402.punishable = 0
		t2402.name = "OwlPrimeSwipe"
		do
		local t2405 = { Y = 0, X = 0, Z = 0 }
		t2402.hitbox = t2405
		end
		t2402.fhb = true
		t2402.imdd = 0
		t2402.duih = false
		t2402.rsd = 0
		t2402.umoa = false
		t2402.ibfc = false
		t2402.bfht = 0.3
		t2402.pfh = false
		t2402.pfht = 0.15
		t2402.after = 0
		t2402.dp = false
		t2402.imb = false
		t2402.phd = false
		t2402.smn = false
		t2402.phds = 0
		t2402.iae = false
		t2402.ha = false
		t2402.smod = v194
		t2402.imxd = 107
		t2402.drl = true
		t2402.nvfb = false
		t2402.aatk = false
		t2402.tag = v195
		t1049["rbxassetid://75119009295288"] = t2402
		end
		do
		local t2406 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2474 = table.create(1)
		do
		local t2407 = { _type = v193, name = "1" }
		local t2408 = { Y = 32, X = 40, Z = 40 }
		t2407.hitbox = t2408
		t2407.when = 0
		t2407.ihbc = false
		v2474[1] = t2407
		end
		t2406.actions = v2474
		t2406.ndfb = false
		t2406.nbfb = true
		t2406._id = "rbxassetid://81791470214091"
		t2406.mat = 2000
		t2406.rpue = false
		t2406.srpn = false
		t2406.punishable = 0
		t2406.name = "RiteCritSlam"
		do
		local t2409 = { Y = 0, X = 0, Z = 0 }
		t2406.hitbox = t2409
		end
		t2406.fhb = false
		t2406.imdd = 0
		t2406.duih = false
		t2406.rsd = 0
		t2406.umoa = false
		t2406.ibfc = false
		t2406.bfht = 0.3
		t2406.pfh = false
		t2406.pfht = 0.15
		t2406.after = 0
		t2406.dp = false
		t2406.imb = false
		t2406.phd = false
		t2406.smn = false
		t2406.phds = 0
		t2406.iae = false
		t2406.ha = true
		t2406.smod = v194
		t2406.imxd = 64
		t2406.drl = true
		t2406.nvfb = false
		t2406.aatk = false
		t2406.tag = "Critical"
		t1049["rbxassetid://81791470214091"] = t2406
		end
		do
		local t2410 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2475 = table.create(1)
		do
		local t2411 = { _type = v193, name = "1" }
		local t2412 = { Y = 300, X = 300, Z = 300 }
		t2411.hitbox = t2412
		t2411.when = 225
		t2411.ihbc = false
		v2475[1] = t2411
		end
		t2410.actions = v2475
		t2410.ndfb = false
		t2410.nbfb = false
		t2410._id = "rbxassetid://117389921732038"
		t2410.mat = 2000
		t2410.rpue = false
		t2410.srpn = false
		t2410.punishable = 0
		t2410.name = "RegentFinalHit"
		do
		local t2413 = { Y = 0, X = 0, Z = 0 }
		t2410.hitbox = t2413
		end
		t2410.fhb = false
		t2410.imdd = 0
		t2410.duih = false
		t2410.rsd = 0
		t2410.umoa = false
		t2410.ibfc = false
		t2410.bfht = 0.3
		t2410.pfh = false
		t2410.pfht = 0.15
		t2410.after = 0
		t2410.dp = false
		t2410.imb = false
		t2410.phd = false
		t2410.smn = false
		t2410.phds = 0
		t2410.iae = false
		t2410.ha = true
		t2410.smod = v194
		t2410.imxd = 1012
		t2410.drl = true
		t2410.nvfb = false
		t2410.aatk = false
		t2410.tag = v195
		t1049["rbxassetid://117389921732038"] = t2410
		end
		do
		local t2414 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://7599113567",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "DaggerThrow"
		}
		do
		local t2415 = { Y = 0, X = 0, Z = 0 }
		t2414.hitbox = t2415
		end
		t2414.fhb = false
		t2414.imdd = 0
		t2414.duih = false
		t2414.rsd = 0
		t2414.umoa = true
		t2414.ibfc = false
		t2414.bfht = 0.3
		t2414.pfh = false
		t2414.pfht = 0.15
		t2414.after = 0
		t2414.dp = false
		t2414.imb = false
		t2414.phd = false
		t2414.smn = false
		t2414.phds = 0
		t2414.iae = true
		t2414.ha = false
		t2414.smod = "IceDaggers"
		t2414.imxd = 107
		t2414.drl = true
		t2414.nvfb = true
		t2414.aatk = false
		t2414.tag = "Mantra"
		t1049["rbxassetid://7599113567"] = t2414
		end
		do
		local t2416 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://15714151635",
			mat = 1000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "IceCarve"
		}
		do
		local t2417 = { Y = 32, X = 40, Z = 50 }
		t2416.hitbox = t2417
		end
		t2416.fhb = true
		t2416.imdd = 0
		t2416.duih = true
		t2416.rsd = 0
		t2416.umoa = true
		t2416.ibfc = false
		t2416.bfht = 0
		t2416.pfh = true
		t2416.pfht = 0.15
		t2416.after = 0
		t2416.dp = false
		t2416.imb = false
		t2416.phd = false
		t2416.smn = false
		t2416.phds = 0
		t2416.iae = true
		t2416.ha = false
		t2416.smod = "IceCarve"
		t2416.imxd = 193
		t2416.drl = false
		t2416.nvfb = false
		t2416.aatk = false
		t2416.tag = "Mantra"
		t1049["rbxassetid://15714151635"] = t2416
		end
		do
		local t2418 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2476 = table.create(1)
		do
		local t2419 = { _type = v193, name = "1" }
		local t2420 = { Y = 15, X = 15, Z = 20 }
		t2419.hitbox = t2420
		t2419.when = 660
		t2419.ihbc = false
		v2476[1] = t2419
		end
		t2418.actions = v2476
		t2418.ndfb = false
		t2418.nbfb = true
		t2418._id = "rbxassetid://76842464533258"
		t2418.mat = 1350
		t2418.rpue = false
		t2418.srpn = false
		t2418.punishable = 0
		t2418.name = "RedDeathCrit"
		do
		local t2421 = { Y = 15, X = 29, Z = 20 }
		t2418.hitbox = t2421
		end
		t2418.fhb = true
		t2418.imdd = 0
		t2418.duih = true
		t2418.rsd = 0
		t2418.umoa = false
		t2418.ibfc = false
		t2418.bfht = 0.3
		t2418.pfh = false
		t2418.pfht = 0.15
		t2418.after = 0
		t2418.dp = false
		t2418.imb = false
		t2418.phd = false
		t2418.smn = false
		t2418.phds = 0
		t2418.iae = true
		t2418.ha = true
		t2418.smod = v194
		t2418.imxd = 75
		t2418.drl = true
		t2418.nvfb = false
		t2418.aatk = false
		t2418.tag = "Critical"
		t1049["rbxassetid://76842464533258"] = t2418
		end
		do
		local t2422 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://13408478146",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "MetalRain"
		}
		do
		local t2423 = { Y = 0, X = 0, Z = 0 }
		t2422.hitbox = t2423
		end
		t2422.fhb = true
		t2422.imdd = 0
		t2422.duih = false
		t2422.rsd = 0
		t2422.umoa = true
		t2422.ibfc = false
		t2422.bfht = 0.3
		t2422.pfh = false
		t2422.pfht = 0.15
		t2422.after = 0
		t2422.dp = false
		t2422.imb = false
		t2422.phd = false
		t2422.smn = false
		t2422.phds = 0
		t2422.iae = false
		t2422.ha = false
		t2422.smod = "MetalRain"
		t2422.imxd = 88
		t2422.drl = true
		t2422.nvfb = false
		t2422.aatk = false
		t2422.tag = "Mantra"
		t1049["rbxassetid://13408478146"] = t2422
		end
		do
		local t2424 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8249175106",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericRapier1"
		}
		do
		local t2425 = { Y = 0, X = 0, Z = 0 }
		t2424.hitbox = t2425
		end
		t2424.fhb = false
		t2424.imdd = 0
		t2424.duih = false
		t2424.rsd = 0
		t2424.umoa = true
		t2424.ibfc = false
		t2424.bfht = 0.3
		t2424.pfh = true
		t2424.pfht = 0.25
		t2424.after = 0
		t2424.dp = false
		t2424.imb = false
		t2424.phd = true
		t2424.smn = false
		t2424.phds = 0.6
		t2424.iae = false
		t2424.ha = false
		t2424.smod = "WeaponTest"
		t2424.imxd = 72
		t2424.drl = true
		t2424.nvfb = true
		t2424.aatk = false
		t2424.tag = "M1"
		t1049["rbxassetid://8249175106"] = t2424
		end
		do
		local t2426 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://12969986902",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ShadowEncircle"
		}
		do
		local t2427 = { Y = 0, X = 0, Z = 0 }
		t2426.hitbox = t2427
		end
		t2426.fhb = false
		t2426.imdd = 0
		t2426.duih = false
		t2426.rsd = 0
		t2426.umoa = true
		t2426.ibfc = false
		t2426.bfht = 0.3
		t2426.pfh = false
		t2426.pfht = 0.15
		t2426.after = 0
		t2426.dp = false
		t2426.imb = false
		t2426.phd = false
		t2426.smn = true
		t2426.phds = 0
		t2426.iae = false
		t2426.ha = false
		t2426.smod = "ShadowEncircle"
		t2426.imxd = 64
		t2426.drl = true
		t2426.nvfb = false
		t2426.aatk = false
		t2426.tag = "Mantra"
		t1049["rbxassetid://12969986902"] = t2426
		end
		do
		local t2428 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2477 = table.create(1)
		do
		local t2429 = { _type = v193, name = "1" }
		local t2430 = { Y = 31, X = 10, Z = 20 }
		t2429.hitbox = t2430
		t2429.when = 500
		t2429.ihbc = false
		v2477[1] = t2429
		end
		t2428.actions = v2477
		t2428.ndfb = false
		t2428.nbfb = false
		t2428._id = "rbxassetid://126513657913280"
		t2428.mat = 600
		t2428.rpue = false
		t2428.srpn = false
		t2428.punishable = 0
		t2428.name = "RosenJumpCrit"
		do
		local t2431 = { Y = 0, X = 0, Z = 0 }
		t2428.hitbox = t2431
		end
		t2428.fhb = true
		t2428.imdd = 0
		t2428.duih = false
		t2428.rsd = 0
		t2428.umoa = false
		t2428.ibfc = false
		t2428.bfht = 0.3
		t2428.pfh = true
		t2428.pfht = 0.15
		t2428.after = 0
		t2428.dp = false
		t2428.imb = false
		t2428.phd = false
		t2428.smn = false
		t2428.phds = 0
		t2428.iae = true
		t2428.ha = false
		t2428.smod = v194
		t2428.imxd = 107
		t2428.drl = true
		t2428.nvfb = false
		t2428.aatk = false
		t2428.tag = v195
		t1049["rbxassetid://126513657913280"] = t2428
		end
		do
		local t2432 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6437665734",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "2_GenericPistol1"
		}
		do
		local t2433 = { Y = 0, X = 0, Z = 0 }
		t2432.hitbox = t2433
		end
		t2432.fhb = false
		t2432.imdd = 0
		t2432.duih = false
		t2432.rsd = 0
		t2432.umoa = true
		t2432.ibfc = false
		t2432.bfht = 0.3
		t2432.pfh = true
		t2432.pfht = 0.5000000596046448
		t2432.after = 0
		t2432.dp = false
		t2432.imb = false
		t2432.phd = false
		t2432.smn = false
		t2432.phds = 0.6
		t2432.iae = false
		t2432.ha = false
		t2432.smod = "WeaponTest"
		t2432.imxd = 72
		t2432.drl = true
		t2432.nvfb = true
		t2432.aatk = false
		t2432.tag = "M1"
		t1049["rbxassetid://6437665734"] = t2432
		end
		do
		local t2434 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2478 = table.create(1)
		do
		local t2435 = { _type = v193, name = "1" }
		local t2436 = { Y = 100, X = 100, Z = 100 }
		t2435.hitbox = t2436
		t2435.when = 430
		t2435.ihbc = false
		v2478[1] = t2435
		end
		t2434.actions = v2478
		t2434.ndfb = false
		t2434.nbfb = true
		t2434._id = "rbxassetid://12990989418"
		t2434.mat = 2000
		t2434.rpue = false
		t2434.srpn = false
		t2434.punishable = 0
		t2434.name = "FlarebloodCrit"
		do
		local t2437 = { Y = 0, X = 0, Z = 0 }
		t2434.hitbox = t2437
		end
		t2434.fhb = false
		t2434.imdd = 0
		t2434.duih = false
		t2434.rsd = 0
		t2434.umoa = false
		t2434.ibfc = false
		t2434.bfht = 0.3
		t2434.pfh = false
		t2434.pfht = 0.15
		t2434.after = 0
		t2434.dp = false
		t2434.imb = false
		t2434.phd = false
		t2434.smn = false
		t2434.phds = 0
		t2434.iae = false
		t2434.ha = true
		t2434.smod = v194
		t2434.imxd = 129
		t2434.drl = true
		t2434.nvfb = false
		t2434.aatk = false
		t2434.tag = "Critical"
		t1049["rbxassetid://12990989418"] = t2434
		end
		do
		local t2438 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2479 = table.create(1)
		do
		local t2439 = { _type = v193, name = "1" }
		local t2440 = { Y = 102, X = 103, Z = 102 }
		t2439.hitbox = t2440
		t2439.when = 700
		t2439.ihbc = false
		v2479[1] = t2439
		end
		t2438.actions = v2479
		t2438.ndfb = false
		t2438.nbfb = false
		t2438._id = "rbxassetid://10880473795"
		t2438.mat = 2000
		t2438.rpue = false
		t2438.srpn = false
		t2438.punishable = 0
		t2438.name = "EnforcerPullHuman"
		do
		local t2441 = { Y = 0, X = 0, Z = 0 }
		t2438.hitbox = t2441
		end
		t2438.fhb = false
		t2438.imdd = 0
		t2438.duih = false
		t2438.rsd = 0
		t2438.umoa = true
		t2438.ibfc = false
		t2438.bfht = 0.3
		t2438.pfh = false
		t2438.pfht = 0.15
		t2438.after = 0
		t2438.dp = false
		t2438.imb = false
		t2438.phd = false
		t2438.smn = false
		t2438.phds = 0
		t2438.iae = false
		t2438.ha = false
		t2438.smod = "EnforcerPullHuman"
		t2438.imxd = 150
		t2438.drl = true
		t2438.nvfb = false
		t2438.aatk = false
		t2438.tag = "Mantra"
		t1049["rbxassetid://10880473795"] = t2438
		end
		do
		local t2442 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2480 = table.create(1)
		do
		local t2443 = { _type = v193, name = "1" }
		local t2444 = { Y = 11, X = 11, Z = 15 }
		t2443.hitbox = t2444
		t2443.when = 150
		t2443.ihbc = false
		v2480[1] = t2443
		end
		t2442.actions = v2480
		t2442.ndfb = false
		t2442.nbfb = true
		t2442._id = "rbxassetid://8095873745"
		t2442.mat = 2000
		t2442.rpue = false
		t2442.srpn = false
		t2442.punishable = 0
		t2442.name = "SerpentCrit3"
		do
		local t2445 = { Y = 0, X = 0, Z = 0 }
		t2442.hitbox = t2445
		end
		t2442.fhb = false
		t2442.imdd = 0
		t2442.duih = false
		t2442.rsd = 0
		t2442.umoa = false
		t2442.ibfc = false
		t2442.bfht = 0.3
		t2442.pfh = false
		t2442.pfht = 0.15
		t2442.after = 0
		t2442.dp = false
		t2442.imb = false
		t2442.phd = false
		t2442.smn = false
		t2442.phds = 0
		t2442.iae = true
		t2442.ha = true
		t2442.smod = v194
		t2442.imxd = 64
		t2442.drl = true
		t2442.nvfb = false
		t2442.aatk = false
		t2442.tag = "Critical"
		t1049["rbxassetid://8095873745"] = t2442
		end
		do
		local t2446 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2481 = table.create(1)
		do
		local t2447 = { _type = v193, name = "1" }
		local t2448 = { Y = 300, X = 300, Z = 300 }
		t2447.hitbox = t2448
		t2447.when = 1300
		t2447.ihbc = false
		v2481[1] = t2447
		end
		t2446.actions = v2481
		t2446.ndfb = false
		t2446.nbfb = false
		t2446._id = "rbxassetod://92111402670314"
		t2446.mat = 2000
		t2446.rpue = false
		t2446.srpn = false
		t2446.punishable = 0
		t2446.name = "ENMITYFLYSMASH"
		do
		local t2449 = { Y = 0, X = 0, Z = 0 }
		t2446.hitbox = t2449
		end
		t2446.fhb = false
		t2446.imdd = 0
		t2446.duih = false
		t2446.rsd = 0
		t2446.umoa = false
		t2446.ibfc = false
		t2446.bfht = 0.3
		t2446.pfh = false
		t2446.pfht = 0.509
		t2446.after = 0
		t2446.dp = false
		t2446.imb = false
		t2446.phd = false
		t2446.smn = false
		t2446.phds = 0
		t2446.iae = false
		t2446.ha = true
		t2446.smod = v194
		t2446.imxd = 1540
		t2446.drl = true
		t2446.nvfb = false
		t2446.aatk = false
		t2446.tag = v195
		t1049["rbxassetod://92111402670314"] = t2446
		end
		do
		local t2450 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2482 = table.create(1)
		do
		local t2451 = { _type = v193, name = "1" }
		local t2452 = { Y = 18, X = 18, Z = 18 }
		t2451.hitbox = t2452
		t2451.when = 500
		t2451.ihbc = false
		v2482[1] = t2451
		end
		t2450.actions = v2482
		t2450.ndfb = false
		t2450.nbfb = true
		t2450._id = "rbxassetid://125702527468447"
		t2450.mat = 2000
		t2450.rpue = false
		t2450.srpn = false
		t2450.punishable = 0
		t2450.name = "PyreKeeperCritRunningHit"
		do
		local t2453 = { Y = 0, X = 0, Z = 0 }
		t2450.hitbox = t2453
		end
		t2450.fhb = false
		t2450.imdd = 0
		t2450.duih = false
		t2450.rsd = 0
		t2450.umoa = false
		t2450.ibfc = false
		t2450.bfht = 0.3
		t2450.pfh = false
		t2450.pfht = 0.15
		t2450.after = 0
		t2450.dp = false
		t2450.imb = false
		t2450.phd = false
		t2450.smn = false
		t2450.phds = 0
		t2450.iae = false
		t2450.ha = true
		t2450.smod = v194
		t2450.imxd = 43
		t2450.drl = true
		t2450.nvfb = false
		t2450.aatk = false
		t2450.tag = "Critical"
		t1049["rbxassetid://125702527468447"] = t2450
		end
		do
		local t2454 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2483 = table.create(1)
		do
		local t2455 = { _type = v193, name = "1" }
		local t2456 = { Y = 12, X = 15, Z = 12 }
		t2455.hitbox = t2456
		t2455.when = 325
		t2455.ihbc = false
		v2483[1] = t2455
		end
		t2454.actions = v2483
		t2454.ndfb = false
		t2454.nbfb = false
		t2454._id = "rbxassetid://16372412925"
		t2454.mat = 2000
		t2454.rpue = false
		t2454.srpn = false
		t2454.punishable = 0
		t2454.name = "PurpleCloud1"
		do
		local t2457 = { Y = 0, X = 0, Z = 0 }
		t2454.hitbox = t2457
		end
		t2454.fhb = false
		t2454.imdd = 0
		t2454.duih = false
		t2454.rsd = 0
		t2454.umoa = true
		t2454.ibfc = false
		t2454.bfht = 0.3
		t2454.pfh = true
		t2454.pfht = 0.5000000596046448
		t2454.after = 0
		t2454.dp = false
		t2454.imb = false
		t2454.phd = false
		t2454.smn = false
		t2454.phds = 0.6
		t2454.iae = false
		t2454.ha = false
		t2454.smod = "WeaponTest"
		t2454.imxd = 72
		t2454.drl = true
		t2454.nvfb = true
		t2454.aatk = false
		t2454.tag = "M1"
		t1049["rbxassetid://16372412925"] = t2454
		end
		do
		local t2458 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2484 = table.create(1)
		do
		local t2459 = { _type = v193, name = "Release" }
		local t2460 = { Y = 25, X = 25, Z = 25 }
		t2459.hitbox = t2460
		t2459.when = 50
		t2459.ihbc = false
		v2484[1] = t2459
		end
		t2458.actions = v2484
		t2458.ndfb = false
		t2458.nbfb = false
		t2458._id = "rbxassetid://8018953639"
		t2458.mat = 2000
		t2458.rpue = false
		t2458.srpn = false
		t2458.punishable = 0
		t2458.name = "ShadowEruptionCast"
		do
		local t2461 = { Y = 0, X = 0, Z = 0 }
		t2458.hitbox = t2461
		end
		t2458.fhb = false
		t2458.imdd = 0
		t2458.duih = false
		t2458.rsd = 0
		t2458.umoa = true
		t2458.ibfc = false
		t2458.bfht = 0.3
		t2458.pfh = false
		t2458.pfht = 0.15
		t2458.after = 0
		t2458.dp = false
		t2458.imb = false
		t2458.phd = false
		t2458.smn = false
		t2458.phds = 0
		t2458.iae = true
		t2458.ha = false
		t2458.smod = "ShadowEruptionCast"
		t2458.imxd = 64
		t2458.drl = true
		t2458.nvfb = false
		t2458.aatk = false
		t2458.tag = "Mantra"
		t1049["rbxassetid://8018953639"] = t2458
		end
		do
		local t2462 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2485 = table.create(1)
		do
		local t2463 = { _type = v193, name = "1" }
		local t2464 = { Y = 16, X = 16, Z = 23 }
		t2463.hitbox = t2464
		t2463.when = 300
		t2463.ihbc = false
		v2485[1] = t2463
		end
		t2462.actions = v2485
		t2462.ndfb = false
		t2462.nbfb = false
		t2462._id = "rbxassetid://7608480718"
		t2462.mat = 1000
		t2462.rpue = false
		t2462.srpn = false
		t2462.punishable = 0
		t2462.name = "FireForgeWindup"
		do
		local t2465 = { Y = 0, X = 0, Z = 0 }
		t2462.hitbox = t2465
		end
		t2462.fhb = true
		t2462.imdd = 0
		t2462.duih = false
		t2462.rsd = 0
		t2462.umoa = true
		t2462.ibfc = false
		t2462.bfht = 0.3
		t2462.pfh = false
		t2462.pfht = 0.15
		t2462.after = 0
		t2462.dp = false
		t2462.imb = false
		t2462.phd = false
		t2462.smn = false
		t2462.phds = 0
		t2462.iae = true
		t2462.ha = false
		t2462.smod = "FireForge"
		t2462.imxd = 140
		t2462.drl = true
		t2462.nvfb = false
		t2462.aatk = false
		t2462.tag = "Mantra"
		t1049["rbxassetid://7608480718"] = t2462
		end
		do
		local t2466 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2486 = table.create(1)
		do
		local t2467 = { _type = v193, name = "1" }
		local t2468 = { Y = 10, X = 15, Z = 15 }
		t2467.hitbox = t2468
		t2467.when = 400
		t2467.ihbc = false
		v2486[1] = t2467
		end
		t2466.actions = v2486
		t2466.ndfb = false
		t2466.nbfb = true
		t2466._id = "rbxassetid://131207934895342"
		t2466.mat = 2000
		t2466.rpue = false
		t2466.srpn = false
		t2466.punishable = 0
		t2466.name = "SpectralCrit"
		do
		local t2469 = { Y = 0, X = 0, Z = 0 }
		t2466.hitbox = t2469
		end
		t2466.fhb = true
		t2466.imdd = 0
		t2466.duih = false
		t2466.rsd = 0
		t2466.umoa = false
		t2466.ibfc = false
		t2466.bfht = 0.3
		t2466.pfh = false
		t2466.pfht = 0.15
		t2466.after = 0
		t2466.dp = false
		t2466.imb = false
		t2466.phd = false
		t2466.smn = false
		t2466.phds = 0
		t2466.iae = false
		t2466.ha = true
		t2466.smod = v194
		t2466.imxd = 32
		t2466.drl = true
		t2466.nvfb = false
		t2466.aatk = false
		t2466.tag = "Critical"
		t1049["rbxassetid://131207934895342"] = t2466
		end
		do
		local t2470 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://101584283427561",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericCannonRunning"
		}
		do
		local t2471 = { Y = 0, X = 0, Z = 0 }
		t2470.hitbox = t2471
		end
		t2470.fhb = true
		t2470.imdd = 0
		t2470.duih = false
		t2470.rsd = 0
		t2470.umoa = true
		t2470.ibfc = false
		t2470.bfht = 0.3
		t2470.pfh = true
		t2470.pfht = 0.15
		t2470.after = 0
		t2470.dp = false
		t2470.imb = false
		t2470.phd = false
		t2470.smn = false
		t2470.phds = 0
		t2470.iae = false
		t2470.ha = false
		t2470.smod = "WeaponRunningAttackTest"
		t2470.imxd = 72
		t2470.drl = true
		t2470.nvfb = true
		t2470.aatk = false
		t2470.tag = "M1"
		t1049["rbxassetid://101584283427561"] = t2470
		end
		do
		local t2472 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2487 = table.create(1)
		do
		local t2473 = { _type = v193, name = "1" }
		local t2474 = { Y = 20, X = 20, Z = 24 }
		t2473.hitbox = t2474
		t2473.when = 330
		t2473.ihbc = false
		v2487[1] = t2473
		end
		t2472.actions = v2487
		t2472.ndfb = false
		t2472.nbfb = true
		t2472._id = "rbxassetid://17134046321"
		t2472.mat = 2000
		t2472.rpue = false
		t2472.srpn = false
		t2472.punishable = 0
		t2472.name = "PyreKeeperCritSliding"
		do
		local t2475 = { Y = 20, X = 21, Z = 42 }
		t2472.hitbox = t2475
		end
		t2472.fhb = true
		t2472.imdd = 0
		t2472.duih = false
		t2472.rsd = 0
		t2472.umoa = true
		t2472.ibfc = false
		t2472.bfht = 0.3
		t2472.pfh = false
		t2472.pfht = 0.15
		t2472.after = 0
		t2472.dp = false
		t2472.imb = false
		t2472.phd = false
		t2472.smn = false
		t2472.phds = 0
		t2472.iae = false
		t2472.ha = true
		t2472.smod = "PyreKeeperCritSliding"
		t2472.imxd = 75
		t2472.drl = true
		t2472.nvfb = false
		t2472.aatk = false
		t2472.tag = "Critical"
		t1049["rbxassetid://17134046321"] = t2472
		end
		do
		local t2476 = { rpd = 0, hso = 7, ieae = false, iapf = false }
		local v2488 = table.create(1)
		do
		local t2477 = { _type = v193, name = "Release" }
		local t2478 = { Y = 15, X = 20, Z = 19 }
		t2477.hitbox = t2478
		t2477.when = 400
		t2477.ihbc = false
		v2488[1] = t2477
		end
		t2476.actions = v2488
		t2476.ndfb = false
		t2476.nbfb = true
		t2476._id = "rbxassetid://129221485664326"
		t2476.mat = 2000
		t2476.rpue = false
		t2476.srpn = false
		t2476.punishable = 0
		t2476.name = "FalchionCrit"
		do
		local t2479 = { Y = 0, X = 0, Z = 0 }
		t2476.hitbox = t2479
		end
		t2476.fhb = true
		t2476.imdd = 0
		t2476.duih = false
		t2476.rsd = 0
		t2476.umoa = false
		t2476.ibfc = false
		t2476.bfht = 0.3
		t2476.pfh = false
		t2476.pfht = 0.15
		t2476.after = 0
		t2476.dp = false
		t2476.imb = false
		t2476.phd = false
		t2476.smn = false
		t2476.phds = 0
		t2476.iae = false
		t2476.ha = true
		t2476.smod = v194
		t2476.imxd = 53
		t2476.drl = true
		t2476.nvfb = false
		t2476.aatk = false
		t2476.tag = "Critical"
		t1049["rbxassetid://129221485664326"] = t2476
		end
		do
		local t2480 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2489 = table.create(1)
		do
		local t2481 = { _type = v193, name = "Release" }
		local t2482 = { Y = 10, X = 6, Z = 9 }
		t2481.hitbox = t2482
		t2481.when = 200
		t2481.ihbc = false
		v2489[1] = t2481
		end
		t2480.actions = v2489
		t2480.ndfb = false
		t2480.nbfb = false
		t2480._id = "rbxassetid://11573034823"
		t2480.mat = 2000
		t2480.rpue = false
		t2480.srpn = false
		t2480.punishable = 0
		t2480.name = "MudskipperSlash2"
		do
		local t2483 = { Y = 0, X = 0, Z = 0 }
		t2480.hitbox = t2483
		end
		t2480.fhb = true
		t2480.imdd = 0
		t2480.duih = false
		t2480.rsd = 0
		t2480.umoa = false
		t2480.ibfc = false
		t2480.bfht = 0.3
		t2480.pfh = false
		t2480.pfht = 0.15
		t2480.after = 0
		t2480.dp = false
		t2480.imb = false
		t2480.phd = false
		t2480.smn = false
		t2480.phds = 0
		t2480.iae = false
		t2480.ha = false
		t2480.smod = v194
		t2480.imxd = 72
		t2480.drl = true
		t2480.nvfb = false
		t2480.aatk = false
		t2480.tag = "M1"
		t1049["rbxassetid://11573034823"] = t2480
		end
		do
		local t2484 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://12106093579",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1CurvedSwing4?"
		}
		do
		local t2485 = { Y = 0, X = 0, Z = 0 }
		t2484.hitbox = t2485
		end
		t2484.fhb = false
		t2484.imdd = 0
		t2484.duih = false
		t2484.rsd = 0
		t2484.umoa = true
		t2484.ibfc = false
		t2484.bfht = 0.3
		t2484.pfh = true
		t2484.pfht = 0.5000000596046448
		t2484.after = 0
		t2484.dp = false
		t2484.imb = false
		t2484.phd = false
		t2484.smn = false
		t2484.phds = 0.6
		t2484.iae = false
		t2484.ha = false
		t2484.smod = "WeaponTest"
		t2484.imxd = 72
		t2484.drl = true
		t2484.nvfb = true
		t2484.aatk = false
		t2484.tag = "M1"
		t1049["rbxassetid://12106093579"] = t2484
		end
		do
		local t2486 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://18109641443",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "SoulthornCrit2"
		}
		do
		local t2487 = { Y = 0, X = 0, Z = 0 }
		t2486.hitbox = t2487
		end
		t2486.fhb = false
		t2486.imdd = 0
		t2486.duih = false
		t2486.rsd = 0
		t2486.umoa = true
		t2486.ibfc = false
		t2486.bfht = 0.3
		t2486.pfh = false
		t2486.pfht = 0.15
		t2486.after = 0
		t2486.dp = false
		t2486.imb = false
		t2486.phd = false
		t2486.smn = false
		t2486.phds = 0
		t2486.iae = false
		t2486.ha = true
		t2486.smod = "SoulthornCrit"
		t2486.imxd = 140
		t2486.drl = true
		t2486.nvfb = false
		t2486.aatk = false
		t2486.tag = "Critical"
		t1049["rbxassetid://18109641443"] = t2486
		end
		do
		local t2488 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://5827250000",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericRapierRunning"
		}
		do
		local t2489 = { Y = 0, X = 0, Z = 0 }
		t2488.hitbox = t2489
		end
		t2488.fhb = true
		t2488.imdd = 0
		t2488.duih = false
		t2488.rsd = 0
		t2488.umoa = true
		t2488.ibfc = false
		t2488.bfht = 0.3
		t2488.pfh = true
		t2488.pfht = 0.15
		t2488.after = 0
		t2488.dp = false
		t2488.imb = false
		t2488.phd = false
		t2488.smn = false
		t2488.phds = 0
		t2488.iae = false
		t2488.ha = false
		t2488.smod = "WeaponRunningAttackTest"
		t2488.imxd = 72
		t2488.drl = true
		t2488.nvfb = true
		t2488.aatk = false
		t2488.tag = "M1"
		t1049["rbxassetid://5827250000"] = t2488
		end
		do
		local t2490 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2490 = table.create(3)
		do
		local t2491 = { _type = v193, name = "Release" }
		local t2492 = { Y = 20, X = 15, Z = 15 }
		t2491.hitbox = t2492
		t2491.when = 300
		t2491.ihbc = false
		local t2493 = { _type = v193, name = "3" }
		local t2494 = { Y = 20, X = 40, Z = 40 }
		t2493.hitbox = t2494
		t2493.when = 1780
		t2493.ihbc = false
		local t2495 = { _type = v193, name = "2" }
		local t2496 = { Y = 20, X = 15, Z = 15 }
		t2495.hitbox = t2496
		t2495.when = 800
		t2495.ihbc = false
		v2490[1] = t2491
		end
		v2490[2] = t2493
		v2490[3] = t2495
		t2490.actions = v2490
		t2490.ndfb = false
		t2490.nbfb = false
		t2490._id = "rbxassetid://139374497695456"
		t2490.mat = 2000
		t2490.rpue = false
		t2490.srpn = false
		t2490.punishable = 0
		t2490.name = "SquidwardTriple"
		do
		local t2497 = { Y = 0, X = 0, Z = 0 }
		t2490.hitbox = t2497
		end
		t2490.fhb = true
		t2490.imdd = 0
		t2490.duih = false
		t2490.rsd = 0
		t2490.umoa = false
		t2490.ibfc = false
		t2490.bfht = 0.3
		t2490.pfh = false
		t2490.pfht = 0.15
		t2490.after = 0
		t2490.dp = false
		t2490.imb = false
		t2490.phd = false
		t2490.smn = false
		t2490.phds = 0
		t2490.iae = false
		t2490.ha = false
		t2490.smod = v194
		t2490.imxd = 75
		t2490.drl = true
		t2490.nvfb = false
		t2490.aatk = false
		t2490.tag = v195
		t1049["rbxassetid://139374497695456"] = t2490
		end
		do
		local t2498 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9930447958",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericMusket3"
		}
		do
		local t2499 = { Y = 0, X = 0, Z = 0 }
		t2498.hitbox = t2499
		end
		t2498.fhb = false
		t2498.imdd = 0
		t2498.duih = false
		t2498.rsd = 0
		t2498.umoa = true
		t2498.ibfc = false
		t2498.bfht = 0.3
		t2498.pfh = true
		t2498.pfht = 0.5
		t2498.after = 0
		t2498.dp = false
		t2498.imb = false
		t2498.phd = false
		t2498.smn = false
		t2498.phds = 0.6
		t2498.iae = false
		t2498.ha = false
		t2498.smod = "WeaponTest"
		t2498.imxd = 72
		t2498.drl = true
		t2498.nvfb = true
		t2498.aatk = false
		t2498.tag = "M1"
		t1049["rbxassetid://9930447958"] = t2498
		end
		do
		local t2500 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2491 = table.create(1)
		do
		local t2501 = { _type = v193, name = "1" }
		local t2502 = { Y = 126, X = 128, Z = 128 }
		t2501.hitbox = t2502
		t2501.when = 600
		t2501.ihbc = false
		v2491[1] = t2501
		end
		t2500.actions = v2491
		t2500.ndfb = false
		t2500.nbfb = false
		t2500._id = "rbxassetid://18442438270"
		t2500.mat = 2000
		t2500.rpue = false
		t2500.srpn = false
		t2500.punishable = 0
		t2500.name = "FlamingScourgeReversal"
		do
		local t2503 = { Y = 0, X = 0, Z = 0 }
		t2500.hitbox = t2503
		end
		t2500.fhb = false
		t2500.imdd = 0
		t2500.duih = false
		t2500.rsd = 0
		t2500.umoa = false
		t2500.ibfc = false
		t2500.bfht = 0.3
		t2500.pfh = false
		t2500.pfht = 0.15
		t2500.after = 0
		t2500.dp = false
		t2500.imb = false
		t2500.phd = false
		t2500.smn = false
		t2500.phds = 0
		t2500.iae = false
		t2500.ha = false
		t2500.smod = v194
		t2500.imxd = 140
		t2500.drl = true
		t2500.nvfb = false
		t2500.aatk = false
		t2500.tag = "Mantra"
		t1049["rbxassetid://18442438270"] = t2500
		end
		do
		local t2504 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2492 = table.create(1)
		do
		local t2505 = { _type = "Dodge", name = "Release" }
		local t2506 = { Y = 25, X = 15, Z = 20 }
		t2505.hitbox = t2506
		t2505.when = 750
		t2505.ihbc = false
		v2492[1] = t2505
		end
		t2504.actions = v2492
		t2504.ndfb = false
		t2504.nbfb = false
		t2504._id = "rbxassetid://9710538334"
		t2504.mat = 2000
		t2504.rpue = false
		t2504.srpn = false
		t2504.punishable = 0
		t2504.name = "BoneBoyChoke"
		do
		local t2507 = { Y = 0, X = 0, Z = 0 }
		t2504.hitbox = t2507
		end
		t2504.fhb = true
		t2504.imdd = 0
		t2504.duih = false
		t2504.rsd = 0
		t2504.umoa = false
		t2504.ibfc = false
		t2504.bfht = 0.3
		t2504.pfh = false
		t2504.pfht = 0.15
		t2504.after = 0
		t2504.dp = false
		t2504.imb = false
		t2504.phd = false
		t2504.smn = false
		t2504.phds = 0
		t2504.iae = false
		t2504.ha = true
		t2504.smod = v194
		t2504.imxd = 96
		t2504.drl = true
		t2504.nvfb = false
		t2504.aatk = false
		t2504.tag = v195
		t1049["rbxassetid://9710538334"] = t2504
		end
		do
		local t2508 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2493 = table.create(1)
		do
		local t2509 = { _type = "Dodge", name = "Release" }
		local t2510 = { Y = 20, X = 15, Z = 50 }
		t2509.hitbox = t2510
		t2509.when = 750
		t2509.ihbc = false
		v2493[1] = t2509
		end
		t2508.actions = v2493
		t2508.ndfb = false
		t2508.nbfb = false
		t2508._id = "rbxassetid://8290626574"
		t2508.mat = 2000
		t2508.rpue = false
		t2508.srpn = false
		t2508.punishable = 0
		t2508.name = "DukeStomp"
		do
		local t2511 = { Y = 0, X = 0, Z = 0 }
		t2508.hitbox = t2511
		end
		t2508.fhb = true
		t2508.imdd = 0
		t2508.duih = false
		t2508.rsd = 0
		t2508.umoa = true
		t2508.ibfc = false
		t2508.bfht = 0.3
		t2508.pfh = false
		t2508.pfht = 0.15
		t2508.after = 0
		t2508.dp = false
		t2508.imb = false
		t2508.phd = false
		t2508.smn = false
		t2508.phds = 0
		t2508.iae = true
		t2508.ha = false
		t2508.smod = "DukeStomp"
		t2508.imxd = 161
		t2508.drl = true
		t2508.nvfb = false
		t2508.aatk = false
		t2508.tag = v195
		t1049["rbxassetid://8290626574"] = t2508
		end
		do
		local t2512 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2494 = table.create(3)
		do
		local t2513 = { _type = v193, name = "Release" }
		local t2514 = { Y = 46, X = 42, Z = 43 }
		t2513.hitbox = t2514
		t2513.when = 600
		t2513.ihbc = false
		local t2515 = { _type = v193, name = "3" }
		local t2516 = { Y = 46, X = 42, Z = 43 }
		t2515.hitbox = t2516
		t2515.when = 1750
		t2515.ihbc = false
		local t2517 = { _type = v193, name = "2" }
		local t2518 = { Y = 46, X = 42, Z = 43 }
		t2517.hitbox = t2518
		t2517.when = 1000
		t2517.ihbc = false
		v2494[1] = t2513
		end
		v2494[2] = t2515
		v2494[3] = t2517
		t2512.actions = v2494
		t2512.ndfb = false
		t2512.nbfb = false
		t2512._id = "rbxassetid://16261490439"
		t2512.mat = 2000
		t2512.rpue = false
		t2512.srpn = false
		t2512.punishable = 0
		t2512.name = "MaestroTripleSlash"
		do
		local t2519 = { Y = 0, X = 0, Z = 0 }
		t2512.hitbox = t2519
		end
		t2512.fhb = false
		t2512.imdd = 0
		t2512.duih = false
		t2512.rsd = 0
		t2512.umoa = false
		t2512.ibfc = false
		t2512.bfht = 0.3
		t2512.pfh = false
		t2512.pfht = 0.15
		t2512.after = 0
		t2512.dp = false
		t2512.imb = false
		t2512.phd = false
		t2512.smn = false
		t2512.phds = 0
		t2512.iae = false
		t2512.ha = false
		t2512.smod = v194
		t2512.imxd = 150
		t2512.drl = true
		t2512.nvfb = false
		t2512.aatk = false
		t2512.tag = v195
		t1049["rbxassetid://16261490439"] = t2512
		end
		do
		local t2520 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2495 = table.create(1)
		do
		local t2521 = { _type = v193, name = "1" }
		local t2522 = { Y = 16, X = 23, Z = 25 }
		t2521.hitbox = t2522
		t2521.when = 650
		t2521.ihbc = false
		v2495[1] = t2521
		end
		t2520.actions = v2495
		t2520.ndfb = false
		t2520.nbfb = true
		t2520._id = "rbxassetid://109165501462354"
		t2520.mat = 2000
		t2520.rpue = false
		t2520.srpn = false
		t2520.punishable = 0
		t2520.name = "KyrsglaiveCrit"
		do
		local t2523 = { Y = 0, X = 0, Z = 0 }
		t2520.hitbox = t2523
		end
		t2520.fhb = true
		t2520.imdd = 0
		t2520.duih = false
		t2520.rsd = 0
		t2520.umoa = false
		t2520.ibfc = false
		t2520.bfht = 0
		t2520.pfh = false
		t2520.pfht = 0.15
		t2520.after = 0
		t2520.dp = false
		t2520.imb = false
		t2520.phd = false
		t2520.smn = false
		t2520.phds = 0
		t2520.iae = false
		t2520.ha = true
		t2520.smod = v194
		t2520.imxd = 80
		t2520.drl = true
		t2520.nvfb = false
		t2520.aatk = false
		t2520.tag = "Critical"
		t1049["rbxassetid://109165501462354"] = t2520
		end
		do
		local t2524 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2496 = table.create(1)
		do
		local t2525 = { _type = v193, name = "1" }
		local t2526 = { Y = 71, X = 71, Z = 71 }
		t2525.hitbox = t2526
		t2525.when = 500
		t2525.ihbc = false
		v2496[1] = t2525
		end
		t2524.actions = v2496
		t2524.ndfb = false
		t2524.nbfb = false
		t2524._id = "rbxassetid://10739102450"
		t2524.mat = 2000
		t2524.rpue = false
		t2524.srpn = false
		t2524.punishable = 0
		t2524.name = "CoralSpear"
		do
		local t2527 = { Y = 50, X = 62, Z = 62 }
		t2524.hitbox = t2527
		end
		t2524.fhb = false
		t2524.imdd = 0
		t2524.duih = false
		t2524.rsd = 0
		t2524.umoa = false
		t2524.ibfc = false
		t2524.bfht = 0.3
		t2524.pfh = false
		t2524.pfht = 0.15
		t2524.after = 0
		t2524.dp = false
		t2524.imb = false
		t2524.phd = false
		t2524.smn = false
		t2524.phds = 0
		t2524.iae = false
		t2524.ha = false
		t2524.smod = v194
		t2524.imxd = 75
		t2524.drl = true
		t2524.nvfb = false
		t2524.aatk = false
		t2524.tag = v195
		t1049["rbxassetid://10739102450"] = t2524
		end
		do
		local t2528 = { rpd = 0, hso = 9, ieae = false, iapf = false }
		local v2497 = table.create(1)
		do
		local t2529 = { _type = "Dodge", name = "Release" }
		local t2530 = { Y = 25, X = 18, Z = 28 }
		t2529.hitbox = t2530
		t2529.when = 700
		t2529.ihbc = false
		v2497[1] = t2529
		end
		t2528.actions = v2497
		t2528.ndfb = false
		t2528.nbfb = false
		t2528._id = "rbxassetid://17108566269"
		t2528.mat = 2000
		t2528.rpue = false
		t2528.srpn = false
		t2528.punishable = 0
		t2528.name = "BruteHeavyPunch"
		do
		local t2531 = { Y = 0, X = 0, Z = 0 }
		t2528.hitbox = t2531
		end
		t2528.fhb = true
		t2528.imdd = 0
		t2528.duih = false
		t2528.rsd = 0
		t2528.umoa = false
		t2528.ibfc = false
		t2528.bfht = 0.3
		t2528.pfh = false
		t2528.pfht = 0.15
		t2528.after = 0
		t2528.dp = false
		t2528.imb = false
		t2528.phd = false
		t2528.smn = false
		t2528.phds = 0
		t2528.iae = false
		t2528.ha = false
		t2528.smod = v194
		t2528.imxd = 43
		t2528.drl = true
		t2528.nvfb = false
		t2528.aatk = false
		t2528.tag = v195
		t1049["rbxassetid://17108566269"] = t2528
		end
		do
		local t2532 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2498 = table.create(1)
		do
		local t2533 = { _type = v193, name = "Release" }
		local t2534 = { Y = 20, X = 20, Z = 20 }
		t2533.hitbox = t2534
		t2533.when = 350
		t2533.ihbc = false
		v2498[1] = t2533
		end
		t2532.actions = v2498
		t2532.ndfb = false
		t2532.nbfb = true
		t2532._id = "rbxassetid://9863424290"
		t2532.mat = 2000
		t2532.rpue = false
		t2532.srpn = false
		t2532.punishable = 0
		t2532.name = "RailbladeCrit"
		do
		local t2535 = { Y = 15, X = 20, Z = 20 }
		t2532.hitbox = t2535
		end
		t2532.fhb = true
		t2532.imdd = 0
		t2532.duih = true
		t2532.rsd = 0
		t2532.umoa = true
		t2532.ibfc = false
		t2532.bfht = 0.3
		t2532.pfh = false
		t2532.pfht = 0.15
		t2532.after = 0
		t2532.dp = false
		t2532.imb = false
		t2532.phd = false
		t2532.smn = false
		t2532.phds = 0
		t2532.iae = false
		t2532.ha = true
		t2532.smod = "RailbladeCrit"
		t2532.imxd = 118
		t2532.drl = true
		t2532.nvfb = false
		t2532.aatk = false
		t2532.tag = "Critical"
		t1049["rbxassetid://9863424290"] = t2532
		end
		do
		local t2536 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://12106091136",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1CurvedSwing1"
		}
		do
		local t2537 = { Y = 0, X = 0, Z = 0 }
		t2536.hitbox = t2537
		end
		t2536.fhb = false
		t2536.imdd = 0
		t2536.duih = false
		t2536.rsd = 0
		t2536.umoa = true
		t2536.ibfc = false
		t2536.bfht = 0.3
		t2536.pfh = true
		t2536.pfht = 0.5000000596046448
		t2536.after = 0
		t2536.dp = false
		t2536.imb = false
		t2536.phd = false
		t2536.smn = false
		t2536.phds = 0.6
		t2536.iae = false
		t2536.ha = false
		t2536.smod = "WeaponTest"
		t2536.imxd = 72
		t2536.drl = true
		t2536.nvfb = true
		t2536.aatk = false
		t2536.tag = "M1"
		t1049["rbxassetid://12106091136"] = t2536
		end
		do
		local t2538 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2499 = table.create(1)
		do
		local t2539 = { _type = v193, name = "Release" }
		local t2540 = { Y = 10, X = 10, Z = 25 }
		t2539.hitbox = t2540
		t2539.when = 400
		t2539.ihbc = false
		v2499[1] = t2539
		end
		t2538.actions = v2499
		t2538.ndfb = false
		t2538.nbfb = false
		t2538._id = "rbxassetid://11862841821"
		t2538.mat = 2000
		t2538.rpue = false
		t2538.srpn = false
		t2538.punishable = 0
		t2538.name = "ContractorWhip"
		do
		local t2541 = { Y = 0, X = 0, Z = 0 }
		t2538.hitbox = t2541
		end
		t2538.fhb = false
		t2538.imdd = 0
		t2538.duih = false
		t2538.rsd = 0
		t2538.umoa = false
		t2538.ibfc = false
		t2538.bfht = 0.3
		t2538.pfh = false
		t2538.pfht = 0.15
		t2538.after = 0
		t2538.dp = false
		t2538.imb = false
		t2538.phd = false
		t2538.smn = false
		t2538.phds = 0
		t2538.iae = false
		t2538.ha = false
		t2538.smod = v194
		t2538.imxd = 96
		t2538.drl = true
		t2538.nvfb = false
		t2538.aatk = false
		t2538.tag = "Mantra"
		t1049["rbxassetid://11862841821"] = t2538
		end
		do
		local t2542 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2500 = table.create(1)
		do
		local t2543 = { _type = v193, name = "1" }
		local t2544 = { Y = 16, X = 16, Z = 16 }
		t2543.hitbox = t2544
		t2543.when = 533
		t2543.ihbc = false
		v2500[1] = t2543
		end
		t2542.actions = v2500
		t2542.ndfb = false
		t2542.nbfb = false
		t2542._id = "rbxassetid://87039001813522"
		t2542.mat = 2000
		t2542.rpue = false
		t2542.srpn = false
		t2542.punishable = 0
		t2542.name = "WealnWoeM1_1"
		do
		local t2545 = { Y = 0, X = 0, Z = 0 }
		t2542.hitbox = t2545
		end
		t2542.fhb = false
		t2542.imdd = 0
		t2542.duih = false
		t2542.rsd = 0
		t2542.umoa = true
		t2542.ibfc = false
		t2542.bfht = 0.3
		t2542.pfh = true
		t2542.pfht = 0.5000000596046448
		t2542.after = 0
		t2542.dp = false
		t2542.imb = false
		t2542.phd = false
		t2542.smn = false
		t2542.phds = 0.6
		t2542.iae = false
		t2542.ha = false
		t2542.smod = "WeaponTest"
		t2542.imxd = 72
		t2542.drl = true
		t2542.nvfb = true
		t2542.aatk = false
		t2542.tag = "M1"
		t1049["rbxassetid://87039001813522"] = t2542
		end
		do
		local t2546 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2501 = table.create(1)
		do
		local t2547 = { _type = v193, name = "Release" }
		local t2548 = { Y = 25, X = 25, Z = 25 }
		t2547.hitbox = t2548
		t2547.when = 550
		t2547.ihbc = false
		v2501[1] = t2547
		end
		t2546.actions = v2501
		t2546.ndfb = false
		t2546.nbfb = false
		t2546._id = "rbxassetid://8286153000"
		t2546.mat = 2000
		t2546.rpue = false
		t2546.srpn = false
		t2546.punishable = 0
		t2546.name = "DukeWindBlast"
		do
		local t2549 = { Y = 0, X = 0, Z = 0 }
		t2546.hitbox = t2549
		end
		t2546.fhb = true
		t2546.imdd = 0
		t2546.duih = false
		t2546.rsd = 0
		t2546.umoa = false
		t2546.ibfc = false
		t2546.bfht = 0.3
		t2546.pfh = false
		t2546.pfht = 0.15
		t2546.after = 0
		t2546.dp = false
		t2546.imb = false
		t2546.phd = false
		t2546.smn = false
		t2546.phds = 0
		t2546.iae = false
		t2546.ha = false
		t2546.smod = "DukeArrow"
		t2546.imxd = 53
		t2546.drl = true
		t2546.nvfb = false
		t2546.aatk = false
		t2546.tag = v195
		t1049["rbxassetid://8286153000"] = t2546
		end
		do
		local t2550 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8265980703",
			mat = 200,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "IceLance"
		}
		do
		local t2551 = { Y = 18, X = 15, Z = 30 }
		t2550.hitbox = t2551
		end
		t2550.fhb = true
		t2550.imdd = 0
		t2550.duih = true
		t2550.rsd = 0
		t2550.umoa = true
		t2550.ibfc = false
		t2550.bfht = 0.3
		t2550.pfh = false
		t2550.pfht = 0.15
		t2550.after = 0
		t2550.dp = false
		t2550.imb = false
		t2550.phd = false
		t2550.smn = false
		t2550.phds = 0
		t2550.iae = true
		t2550.ha = false
		t2550.smod = "IceLance"
		t2550.imxd = 64
		t2550.drl = true
		t2550.nvfb = false
		t2550.aatk = false
		t2550.tag = "Mantra"
		t1049["rbxassetid://8265980703"] = t2550
		end
		do
		local t2552 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2502 = table.create(3)
		do
		local t2553 = { _type = v193, name = "1" }
		local t2554 = { Y = 11, X = 15, Z = 20 }
		t2553.hitbox = t2554
		t2553.when = 500
		t2553.ihbc = false
		local t2555 = { _type = v193, name = "3" }
		local t2556 = { Y = 11, X = 15, Z = 20 }
		t2555.hitbox = t2556
		t2555.when = 1400
		t2555.ihbc = false
		local t2557 = { _type = v193, name = "2" }
		local t2558 = { Y = 11, X = 15, Z = 20 }
		t2557.hitbox = t2558
		t2557.when = 1000
		t2557.ihbc = false
		v2502[1] = t2553
		end
		v2502[2] = t2555
		v2502[3] = t2557
		t2552.actions = v2502
		t2552.ndfb = true
		t2552.nbfb = true
		t2552._id = "rbxassetid://123321475025790"
		t2552.mat = 2000
		t2552.rpue = false
		t2552.srpn = false
		t2552.punishable = 0
		t2552.name = "AraneaCrit"
		do
		local t2559 = { Y = 0, X = 0, Z = 0 }
		t2552.hitbox = t2559
		end
		t2552.fhb = true
		t2552.imdd = 0
		t2552.duih = false
		t2552.rsd = 0
		t2552.umoa = false
		t2552.ibfc = false
		t2552.bfht = 0.3
		t2552.pfh = false
		t2552.pfht = 0.15
		t2552.after = 0
		t2552.dp = false
		t2552.imb = false
		t2552.phd = false
		t2552.smn = false
		t2552.phds = 0
		t2552.iae = false
		t2552.ha = true
		t2552.smod = v194
		t2552.imxd = 96
		t2552.drl = true
		t2552.nvfb = false
		t2552.aatk = false
		t2552.tag = "Critical"
		t1049["rbxassetid://123321475025790"] = t2552
		end
		do
		local t2560 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2503 = table.create(1)
		do
		local t2561 = { _type = "Dodge", name = "1" }
		local t2562 = { Y = 62, X = 62, Z = 62 }
		t2561.hitbox = t2562
		t2561.when = 150
		t2561.ihbc = false
		v2503[1] = t2561
		end
		t2560.actions = v2503
		t2560.ndfb = false
		t2560.nbfb = false
		t2560._id = "rbxassetid://82898164556000"
		t2560.mat = 2000
		t2560.rpue = false
		t2560.srpn = false
		t2560.punishable = 0
		t2560.name = "TitusStormbound"
		do
		local t2563 = { Y = 81, X = 60, Z = 89 }
		t2560.hitbox = t2563
		end
		t2560.fhb = false
		t2560.imdd = 0
		t2560.duih = false
		t2560.rsd = 0
		t2560.umoa = true
		t2560.ibfc = false
		t2560.bfht = 0.3
		t2560.pfh = false
		t2560.pfht = 0.2500000298023224
		t2560.after = 0
		t2560.dp = false
		t2560.imb = false
		t2560.phd = false
		t2560.smn = false
		t2560.phds = 0
		t2560.iae = false
		t2560.ha = true
		t2560.smod = "TitusSkycrash"
		t2560.imxd = 53
		t2560.drl = true
		t2560.nvfb = false
		t2560.aatk = false
		t2560.tag = "Mantra"
		t1049["rbxassetid://82898164556000"] = t2560
		end
		do
		local t2564 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2504 = table.create(1)
		do
		local t2565 = { _type = "Dodge", name = "1" }
		local t2566 = { Y = 20, X = 19, Z = 19 }
		t2565.hitbox = t2566
		t2565.when = 450
		t2565.ihbc = false
		v2504[1] = t2565
		end
		t2564.actions = v2504
		t2564.ndfb = false
		t2564.nbfb = true
		t2564._id = "rbxassetid://15106225064"
		t2564.mat = 2000
		t2564.rpue = false
		t2564.srpn = false
		t2564.punishable = 0
		t2564.name = "LFTCrit3"
		do
		local t2567 = { Y = 0, X = 0, Z = 0 }
		t2564.hitbox = t2567
		end
		t2564.fhb = true
		t2564.imdd = 0
		t2564.duih = false
		t2564.rsd = 0
		t2564.umoa = false
		t2564.ibfc = false
		t2564.bfht = 0.3
		t2564.pfh = false
		t2564.pfht = 0.15
		t2564.after = 0
		t2564.dp = false
		t2564.imb = false
		t2564.phd = false
		t2564.smn = false
		t2564.phds = 0
		t2564.iae = false
		t2564.ha = true
		t2564.smod = v194
		t2564.imxd = 53
		t2564.drl = true
		t2564.nvfb = false
		t2564.aatk = false
		t2564.tag = "Critical"
		t1049["rbxassetid://15106225064"] = t2564
		end
		do
		local t2568 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2505 = table.create(1)
		do
		local t2569 = { _type = v193, name = "Release" }
		local t2570 = { Y = 10, X = 10, Z = 15 }
		t2569.hitbox = t2570
		t2569.when = 500
		t2569.ihbc = false
		v2505[1] = t2569
		end
		t2568.actions = v2505
		t2568.ndfb = false
		t2568.nbfb = true
		t2568._id = "rbxassetid://17363185033"
		t2568.mat = 2000
		t2568.rpue = false
		t2568.srpn = false
		t2568.punishable = 0
		t2568.name = "TridentSpearCrit"
		do
		local t2571 = { Y = 10, X = 10, Z = 15 }
		t2568.hitbox = t2571
		end
		t2568.fhb = true
		t2568.imdd = 0
		t2568.duih = true
		t2568.rsd = 0
		t2568.umoa = false
		t2568.ibfc = false
		t2568.bfht = 0.3
		t2568.pfh = false
		t2568.pfht = 0.15
		t2568.after = 0
		t2568.dp = false
		t2568.imb = false
		t2568.phd = false
		t2568.smn = false
		t2568.phds = 0
		t2568.iae = false
		t2568.ha = true
		t2568.smod = v194
		t2568.imxd = 96
		t2568.drl = true
		t2568.nvfb = false
		t2568.aatk = false
		t2568.tag = "Critical"
		t1049["rbxassetid://17363185033"] = t2568
		end
		do
		local t2572 = { rpd = 0, hso = 25, ieae = false, iapf = false }
		local v2506 = table.create(2)
		do
		local t2573 = { _type = v193, name = "1" }
		local t2574 = { Y = 203, X = 102, Z = 102 }
		t2573.hitbox = t2574
		t2573.when = 750
		t2573.ihbc = false
		local t2575 = { _type = v193, name = "2" }
		local t2576 = { Y = 203, X = 103, Z = 102 }
		t2575.hitbox = t2576
		t2575.when = 1950
		t2575.ihbc = false
		v2506[1] = t2573
		end
		v2506[2] = t2575
		t2572.actions = v2506
		t2572.ndfb = false
		t2572.nbfb = false
		t2572._id = "rbxassetid://18967389067"
		t2572.mat = 2000
		t2572.rpue = false
		t2572.srpn = false
		t2572.punishable = 0
		t2572.name = "ENMITYSTOMPSLICE"
		do
		local t2577 = { Y = 0, X = 0, Z = 0 }
		t2572.hitbox = t2577
		end
		t2572.fhb = true
		t2572.imdd = 0
		t2572.duih = false
		t2572.rsd = 0
		t2572.umoa = false
		t2572.ibfc = false
		t2572.bfht = 0.3
		t2572.pfh = false
		t2572.pfht = 0.15
		t2572.after = 0
		t2572.dp = false
		t2572.imb = false
		t2572.phd = false
		t2572.smn = false
		t2572.phds = 0
		t2572.iae = false
		t2572.ha = true
		t2572.smod = v194
		t2572.imxd = 323
		t2572.drl = true
		t2572.nvfb = false
		t2572.aatk = false
		t2572.tag = v195
		t1049["rbxassetid://18967389067"] = t2572
		end
		do
		local t2578 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2507 = table.create(1)
		do
		local t2579 = { _type = v193, name = "1" }
		local t2580 = { Y = 27, X = 25, Z = 25 }
		t2579.hitbox = t2580
		t2579.when = 370
		t2579.ihbc = false
		v2507[1] = t2579
		end
		t2578.actions = v2507
		t2578.ndfb = false
		t2578.nbfb = false
		t2578._id = "rbxassetid://108775350619127"
		t2578.mat = 2000
		t2578.rpue = false
		t2578.srpn = false
		t2578.punishable = 0
		t2578.name = "Updraft"
		do
		local t2581 = { Y = 0, X = 0, Z = 0 }
		t2578.hitbox = t2581
		end
		t2578.fhb = false
		t2578.imdd = 0
		t2578.duih = false
		t2578.rsd = 0
		t2578.umoa = false
		t2578.ibfc = false
		t2578.bfht = 0.73
		t2578.pfh = false
		t2578.pfht = 0.15
		t2578.after = 0
		t2578.dp = false
		t2578.imb = false
		t2578.phd = false
		t2578.smn = false
		t2578.phds = 0
		t2578.iae = false
		t2578.ha = false
		t2578.smod = "Updraft"
		t2578.imxd = 53
		t2578.drl = true
		t2578.nvfb = false
		t2578.aatk = false
		t2578.tag = "Mantra"
		t1049["rbxassetid://108775350619127"] = t2578
		end
		do
		local t2582 = {
			rpd = 0,
			hso = 5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://11363599835",
			mat = 1200,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericHeavyAerial"
		}
		do
		local t2583 = { Y = 19, X = 16.000001907348633, Z = 19 }
		t2582.hitbox = t2583
		end
		t2582.fhb = true
		t2582.imdd = 0
		t2582.duih = false
		t2582.rsd = 0
		t2582.umoa = true
		t2582.ibfc = false
		t2582.bfht = 0.3
		t2582.pfh = true
		t2582.pfht = 0.15
		t2582.after = 0
		t2582.dp = false
		t2582.imb = false
		t2582.phd = true
		t2582.smn = false
		t2582.phds = 0
		t2582.iae = false
		t2582.ha = false
		t2582.smod = "WeaponAerialAttackTest"
		t2582.imxd = 72
		t2582.drl = true
		t2582.nvfb = true
		t2582.aatk = false
		t2582.tag = "M1"
		t1049["rbxassetid://11363599835"] = t2582
		end
		do
		local t2584 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2508 = table.create(1)
		do
		local t2585 = { _type = v193, name = "1" }
		local t2586 = { Y = 20, X = 20, Z = 15 }
		t2585.hitbox = t2586
		t2585.when = 150
		t2585.ihbc = false
		v2508[1] = t2585
		end
		t2584.actions = v2508
		t2584.ndfb = false
		t2584.nbfb = false
		t2584._id = "rbxassetid://9690822091"
		t2584.mat = 2000
		t2584.rpue = false
		t2584.srpn = false
		t2584.punishable = 0
		t2584.name = "BoneBoyRushGo"
		do
		local t2587 = { Y = 20, X = 20, Z = 20 }
		t2584.hitbox = t2587
		end
		t2584.fhb = true
		t2584.imdd = 14
		t2584.duih = true
		t2584.rsd = 0
		t2584.umoa = false
		t2584.ibfc = false
		t2584.bfht = 0.3
		t2584.pfh = false
		t2584.pfht = 0.15
		t2584.after = 0
		t2584.dp = false
		t2584.imb = false
		t2584.phd = false
		t2584.smn = false
		t2584.phds = 0
		t2584.iae = false
		t2584.ha = true
		t2584.smod = v194
		t2584.imxd = 204
		t2584.drl = true
		t2584.nvfb = false
		t2584.aatk = false
		t2584.tag = v195
		t1049["rbxassetid://9690822091"] = t2584
		end
		do
		local t2588 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2509 = table.create(1)
		do
		local t2589 = { _type = v193, name = "1" }
		local t2590 = { Y = 15, X = 19, Z = 19 }
		t2589.hitbox = t2590
		t2589.when = 400
		t2589.ihbc = false
		v2509[1] = t2589
		end
		t2588.actions = v2509
		t2588.ndfb = false
		t2588.nbfb = true
		t2588._id = "rbxassetid://12138869158"
		t2588.mat = 2000
		t2588.rpue = false
		t2588.srpn = false
		t2588.punishable = 0
		t2588.name = "MaliceCrit"
		do
		local t2591 = { Y = 18, X = 23, Z = 23 }
		t2588.hitbox = t2591
		end
		t2588.fhb = true
		t2588.imdd = 0
		t2588.duih = true
		t2588.rsd = 0
		t2588.umoa = false
		t2588.ibfc = false
		t2588.bfht = 0.3
		t2588.pfh = false
		t2588.pfht = 0.15
		t2588.after = 0
		t2588.dp = false
		t2588.imb = false
		t2588.phd = false
		t2588.smn = false
		t2588.phds = 0
		t2588.iae = false
		t2588.ha = true
		t2588.smod = v194
		t2588.imxd = 75
		t2588.drl = true
		t2588.nvfb = false
		t2588.aatk = false
		t2588.tag = "Critical"
		t1049["rbxassetid://12138869158"] = t2588
		end
		do
		local t2592 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2510 = table.create(2)
		do
		local t2593 = { _type = v193, name = "1" }
		local t2594 = { Y = 51, X = 50, Z = 50 }
		t2593.hitbox = t2594
		t2593.when = 50
		t2593.ihbc = false
		local t2595 = { _type = v193, name = "2" }
		local t2596 = { Y = 51, X = 50, Z = 50 }
		t2595.hitbox = t2596
		t2595.when = 500
		t2595.ihbc = false
		v2510[1] = t2593
		end
		v2510[2] = t2595
		t2592.actions = v2510
		t2592.ndfb = false
		t2592.nbfb = false
		t2592._id = "rbxassetid://127923998122186"
		t2592.mat = 2000
		t2592.rpue = false
		t2592.srpn = false
		t2592.punishable = 0
		t2592.name = "RatKingTPSlash"
		do
		local t2597 = { Y = 0, X = 0, Z = 0 }
		t2592.hitbox = t2597
		end
		t2592.fhb = false
		t2592.imdd = 0
		t2592.duih = false
		t2592.rsd = 0
		t2592.umoa = false
		t2592.ibfc = false
		t2592.bfht = 0.3
		t2592.pfh = false
		t2592.pfht = 0.147
		t2592.after = 0
		t2592.dp = false
		t2592.imb = false
		t2592.phd = false
		t2592.smn = false
		t2592.phds = 0
		t2592.iae = false
		t2592.ha = true
		t2592.smod = v194
		t2592.imxd = 301
		t2592.drl = true
		t2592.nvfb = false
		t2592.aatk = false
		t2592.tag = v195
		t1049["rbxassetid://127923998122186"] = t2592
		end
		do
		local t2598 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2511 = table.create(1)
		do
		local t2599 = { _type = "Forced Full Dodge", name = "1" }
		local t2600 = { Y = 15, X = 20, Z = 80 }
		t2599.hitbox = t2600
		t2599.when = 500
		t2599.ihbc = false
		v2511[1] = t2599
		end
		t2598.actions = v2511
		t2598.ndfb = false
		t2598.nbfb = false
		t2598._id = "rbxassetid://105119461600751"
		t2598.mat = 2000
		t2598.rpue = false
		t2598.srpn = false
		t2598.punishable = 0
		t2598.name = "IceEruptionBoss"
		do
		local t2601 = { Y = 0, X = 0, Z = 0 }
		t2598.hitbox = t2601
		end
		t2598.fhb = true
		t2598.imdd = 0
		t2598.duih = false
		t2598.rsd = 0
		t2598.umoa = false
		t2598.ibfc = false
		t2598.bfht = 0.3
		t2598.pfh = false
		t2598.pfht = 0.15
		t2598.after = 0
		t2598.dp = false
		t2598.imb = false
		t2598.phd = false
		t2598.smn = false
		t2598.phds = 0
		t2598.iae = false
		t2598.ha = false
		t2598.smod = v194
		t2598.imxd = 0
		t2598.drl = true
		t2598.nvfb = false
		t2598.aatk = false
		t2598.tag = v195
		t1049["rbxassetid://105119461600751"] = t2598
		end
		do
		local t2602 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2512 = table.create(1)
		do
		local t2603 = { _type = v193, name = "1" }
		local t2604 = { Y = 12, X = 24, Z = 21 }
		t2603.hitbox = t2604
		t2603.when = 500
		t2603.ihbc = false
		v2512[1] = t2603
		end
		t2602.actions = v2512
		t2602.ndfb = false
		t2602.nbfb = true
		t2602._id = "rbxassetid://16955614856"
		t2602.mat = 2000
		t2602.rpue = false
		t2602.srpn = false
		t2602.punishable = 0
		t2602.name = "WyrmCrit"
		do
		local t2605 = { Y = 0, X = 0, Z = 0 }
		t2602.hitbox = t2605
		end
		t2602.fhb = true
		t2602.imdd = 0
		t2602.duih = false
		t2602.rsd = 0
		t2602.umoa = true
		t2602.ibfc = false
		t2602.bfht = 0.3
		t2602.pfh = false
		t2602.pfht = 0.15
		t2602.after = 0
		t2602.dp = false
		t2602.imb = false
		t2602.phd = false
		t2602.smn = false
		t2602.phds = 0
		t2602.iae = false
		t2602.ha = true
		t2602.smod = "WyrmCrit"
		t2602.imxd = 86
		t2602.drl = true
		t2602.nvfb = false
		t2602.aatk = false
		t2602.tag = "Critical"
		t1049["rbxassetid://16955614856"] = t2602
		end
		do
		local t2606 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2513 = table.create(1)
		do
		local t2607 = { _type = v193, name = "Release" }
		local t2608 = { Y = 15, X = 12, Z = 14 }
		t2607.hitbox = t2608
		t2607.when = 400
		t2607.ihbc = false
		v2513[1] = t2607
		end
		t2606.actions = v2513
		t2606.ndfb = false
		t2606.nbfb = true
		t2606._id = "rbxassetid://8169914770"
		t2606.mat = 2000
		t2606.rpue = false
		t2606.srpn = false
		t2606.punishable = 0
		t2606.name = "Grappler"
		do
		local t2609 = { Y = 0, X = 0, Z = 0 }
		t2606.hitbox = t2609
		end
		t2606.fhb = true
		t2606.imdd = 0
		t2606.duih = false
		t2606.rsd = 0
		t2606.umoa = false
		t2606.ibfc = false
		t2606.bfht = 0.3
		t2606.pfh = false
		t2606.pfht = 0.15
		t2606.after = 0
		t2606.dp = false
		t2606.imb = false
		t2606.phd = false
		t2606.smn = false
		t2606.phds = 0
		t2606.iae = false
		t2606.ha = true
		t2606.smod = v194
		t2606.imxd = 64
		t2606.drl = true
		t2606.nvfb = false
		t2606.aatk = false
		t2606.tag = "Critical"
		t1049["rbxassetid://8169914770"] = t2606
		end
		do
		local t2610 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://119672037814127",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "UmbriteSwing2"
		}
		do
		local t2611 = { Y = 0, X = 0, Z = 0 }
		t2610.hitbox = t2611
		end
		t2610.fhb = false
		t2610.imdd = 0
		t2610.duih = false
		t2610.rsd = 0
		t2610.umoa = true
		t2610.ibfc = false
		t2610.bfht = 0.3
		t2610.pfh = true
		t2610.pfht = 0.5000000596046448
		t2610.after = 0
		t2610.dp = false
		t2610.imb = false
		t2610.phd = false
		t2610.smn = false
		t2610.phds = 0.6
		t2610.iae = false
		t2610.ha = false
		t2610.smod = "WeaponTest"
		t2610.imxd = 72
		t2610.drl = true
		t2610.nvfb = true
		t2610.aatk = false
		t2610.tag = "M1"
		t1049["rbxassetid://119672037814127"] = t2610
		end
		do
		local t2612 = { rpd = 0, hso = 4, ieae = false, iapf = false }
		local v2514 = table.create(1)
		do
		local t2613 = { _type = v193, name = "Release" }
		local t2614 = { Y = 21, X = 14, Z = 19 }
		t2613.hitbox = t2614
		t2613.when = 550
		t2613.ihbc = false
		v2514[1] = t2613
		end
		t2612.actions = v2514
		t2612.ndfb = false
		t2612.nbfb = false
		t2612._id = "rbxassetid://18589175041"
		t2612.mat = 2000
		t2612.rpue = false
		t2612.srpn = false
		t2612.punishable = 0
		t2612.name = "Restrain"
		do
		local t2615 = { Y = 0, X = 0, Z = 0 }
		t2612.hitbox = t2615
		end
		t2612.fhb = true
		t2612.imdd = 0
		t2612.duih = false
		t2612.rsd = 0
		t2612.umoa = false
		t2612.ibfc = false
		t2612.bfht = 0.3
		t2612.pfh = false
		t2612.pfht = 0.15
		t2612.after = 0
		t2612.dp = false
		t2612.imb = false
		t2612.phd = false
		t2612.smn = false
		t2612.phds = 0
		t2612.iae = false
		t2612.ha = false
		t2612.smod = v194
		t2612.imxd = 75
		t2612.drl = true
		t2612.nvfb = false
		t2612.aatk = false
		t2612.tag = "Mantra"
		t1049["rbxassetid://18589175041"] = t2612
		end
		do
		local t2616 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2515 = table.create(1)
		do
		local t2617 = { _type = v193, name = "Release" }
		local t2618 = { Y = 20, X = 15, Z = 15 }
		t2617.hitbox = t2618
		t2617.when = 250
		t2617.ihbc = false
		v2515[1] = t2617
		end
		t2616.actions = v2515
		t2616.ndfb = true
		t2616.nbfb = false
		t2616._id = "rbxassetid://13799655062"
		t2616.mat = 2000
		t2616.rpue = false
		t2616.srpn = false
		t2616.punishable = 0
		t2616.name = "SquidwardSlash2"
		do
		local t2619 = { Y = 0, X = 0, Z = 0 }
		t2616.hitbox = t2619
		end
		t2616.fhb = true
		t2616.imdd = 0
		t2616.duih = false
		t2616.rsd = 0
		t2616.umoa = false
		t2616.ibfc = false
		t2616.bfht = 0.5000000596046448
		t2616.pfh = false
		t2616.pfht = 0.15
		t2616.after = 0
		t2616.dp = false
		t2616.imb = false
		t2616.phd = false
		t2616.smn = false
		t2616.phds = 0
		t2616.iae = false
		t2616.ha = false
		t2616.smod = v194
		t2616.imxd = 43
		t2616.drl = true
		t2616.nvfb = false
		t2616.aatk = false
		t2616.tag = v195
		t1049["rbxassetid://13799655062"] = t2616
		end
		do
		local t2620 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2516 = table.create(1)
		do
		local t2621 = { _type = v193, name = "1" }
		local t2622 = { Y = 16, X = 16, Z = 15 }
		t2621.hitbox = t2622
		t2621.when = 480
		t2621.ihbc = false
		v2516[1] = t2621
		end
		t2620.actions = v2516
		t2620.ndfb = false
		t2620.nbfb = true
		t2620._id = "rbxassetid://91060638385027"
		t2620.mat = 2000
		t2620.rpue = false
		t2620.srpn = false
		t2620.punishable = 0
		t2620.name = "DuskguardAxeCrit"
		do
		local t2623 = { Y = 0, X = 0, Z = 0 }
		t2620.hitbox = t2623
		end
		t2620.fhb = true
		t2620.imdd = 0
		t2620.duih = false
		t2620.rsd = 0
		t2620.umoa = false
		t2620.ibfc = false
		t2620.bfht = 0.3
		t2620.pfh = false
		t2620.pfht = 0.15
		t2620.after = 0
		t2620.dp = false
		t2620.imb = false
		t2620.phd = false
		t2620.smn = false
		t2620.phds = 0
		t2620.iae = false
		t2620.ha = true
		t2620.smod = v194
		t2620.imxd = 64
		t2620.drl = true
		t2620.nvfb = false
		t2620.aatk = false
		t2620.tag = "Critical"
		t1049["rbxassetid://91060638385027"] = t2620
		end
		do
		local t2624 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2517 = table.create(1)
		do
		local t2625 = { _type = v193, name = "Release" }
		local t2626 = { Y = 20, X = 15, Z = 15 }
		t2625.hitbox = t2626
		t2625.when = 250
		t2625.ihbc = false
		v2517[1] = t2625
		end
		t2624.actions = v2517
		t2624.ndfb = true
		t2624.nbfb = false
		t2624._id = "rbxassetid://13799614234"
		t2624.mat = 2000
		t2624.rpue = false
		t2624.srpn = false
		t2624.punishable = 0
		t2624.name = "SquidwardSlash1"
		do
		local t2627 = { Y = 0, X = 0, Z = 0 }
		t2624.hitbox = t2627
		end
		t2624.fhb = true
		t2624.imdd = 0
		t2624.duih = false
		t2624.rsd = 0
		t2624.umoa = false
		t2624.ibfc = false
		t2624.bfht = 0.5000000596046448
		t2624.pfh = false
		t2624.pfht = 0.15
		t2624.after = 0
		t2624.dp = false
		t2624.imb = false
		t2624.phd = false
		t2624.smn = false
		t2624.phds = 0
		t2624.iae = false
		t2624.ha = false
		t2624.smod = v194
		t2624.imxd = 43
		t2624.drl = true
		t2624.nvfb = false
		t2624.aatk = false
		t2624.tag = v195
		t1049["rbxassetid://13799614234"] = t2624
		end
		do
		local t2628 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2518 = table.create(1)
		do
		local t2629 = { _type = v193, name = "1" }
		local t2630 = { Y = 12, X = 16, Z = 12 }
		t2629.hitbox = t2630
		t2629.when = 300
		t2629.ihbc = false
		v2518[1] = t2629
		end
		t2628.actions = v2518
		t2628.ndfb = false
		t2628.nbfb = false
		t2628._id = "rbxassetid://17197704130"
		t2628.mat = 2000
		t2628.rpue = false
		t2628.srpn = false
		t2628.punishable = 0
		t2628.name = "PyreKeeperM1_2"
		do
		local t2631 = { Y = 0, X = 0, Z = 0 }
		t2628.hitbox = t2631
		end
		t2628.fhb = false
		t2628.imdd = 0
		t2628.duih = false
		t2628.rsd = 0
		t2628.umoa = true
		t2628.ibfc = false
		t2628.bfht = 0.3
		t2628.pfh = true
		t2628.pfht = 0.5000000596046448
		t2628.after = 0
		t2628.dp = false
		t2628.imb = false
		t2628.phd = false
		t2628.smn = false
		t2628.phds = 0.6
		t2628.iae = false
		t2628.ha = false
		t2628.smod = "WeaponTest"
		t2628.imxd = 72
		t2628.drl = true
		t2628.nvfb = true
		t2628.aatk = false
		t2628.tag = "M1"
		t1049["rbxassetid://17197704130"] = t2628
		end
		do
		local t2632 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2519 = table.create(3)
		do
		local t2633 = { _type = v193, name = "Release" }
		local t2634 = { Y = 16, X = 18, Z = 15 }
		t2633.hitbox = t2634
		t2633.when = 350
		t2633.ihbc = false
		local t2635 = { _type = v193, name = "3" }
		local t2636 = { Y = 16, X = 18, Z = 15 }
		t2635.hitbox = t2636
		t2635.when = 2000
		t2635.ihbc = false
		local t2637 = { _type = v193, name = "2" }
		local t2638 = { Y = 16, X = 18, Z = 15 }
		t2637.hitbox = t2638
		t2637.when = 950
		t2637.ihbc = false
		v2519[1] = t2633
		end
		v2519[2] = t2635
		v2519[3] = t2637
		t2632.actions = v2519
		t2632.ndfb = false
		t2632.nbfb = true
		t2632._id = "rbxassetid://117160121128317"
		t2632.mat = 2000
		t2632.rpue = false
		t2632.srpn = false
		t2632.punishable = 0
		t2632.name = "GreatMaulCrit"
		do
		local t2639 = { Y = 0, X = 0, Z = 0 }
		t2632.hitbox = t2639
		end
		t2632.fhb = true
		t2632.imdd = 0
		t2632.duih = false
		t2632.rsd = 0
		t2632.umoa = false
		t2632.ibfc = false
		t2632.bfht = 0.3
		t2632.pfh = false
		t2632.pfht = 0.15
		t2632.after = 0
		t2632.dp = false
		t2632.imb = false
		t2632.phd = false
		t2632.smn = false
		t2632.phds = 0
		t2632.iae = false
		t2632.ha = true
		t2632.smod = v194
		t2632.imxd = 75
		t2632.drl = true
		t2632.nvfb = false
		t2632.aatk = false
		t2632.tag = "Critical"
		t1049["rbxassetid://117160121128317"] = t2632
		end
		do
		local t2640 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2520 = table.create(1)
		do
		local t2641 = { _type = v193, name = "1" }
		local t2642 = { Y = 34, X = 33, Z = 33 }
		t2641.hitbox = t2642
		t2641.when = 480
		t2641.ihbc = false
		v2520[1] = t2641
		end
		t2640.actions = v2520
		t2640.ndfb = false
		t2640.nbfb = false
		t2640._id = "rbxassetid://18129125142"
		t2640.mat = 2000
		t2640.rpue = false
		t2640.srpn = false
		t2640.punishable = 0
		t2640.name = "SkyshatterRound"
		do
		local t2643 = { Y = 0, X = 0, Z = 0 }
		t2640.hitbox = t2643
		end
		t2640.fhb = false
		t2640.imdd = 0
		t2640.duih = false
		t2640.rsd = 0
		t2640.umoa = false
		t2640.ibfc = false
		t2640.bfht = 0.3
		t2640.pfh = false
		t2640.pfht = 0.15
		t2640.after = 0
		t2640.dp = false
		t2640.imb = false
		t2640.phd = false
		t2640.smn = false
		t2640.phds = 0
		t2640.iae = false
		t2640.ha = false
		t2640.smod = v194
		t2640.imxd = 107
		t2640.drl = true
		t2640.nvfb = false
		t2640.aatk = false
		t2640.tag = "Mantra"
		t1049["rbxassetid://18129125142"] = t2640
		end
		do
		local t2644 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://13241958217",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "FirstLight1"
		}
		do
		local t2645 = { Y = 0, X = 0, Z = 0 }
		t2644.hitbox = t2645
		end
		t2644.fhb = false
		t2644.imdd = 0
		t2644.duih = false
		t2644.rsd = 0
		t2644.umoa = true
		t2644.ibfc = false
		t2644.bfht = 0.3
		t2644.pfh = true
		t2644.pfht = 0.5000000596046448
		t2644.after = 0
		t2644.dp = false
		t2644.imb = false
		t2644.phd = false
		t2644.smn = false
		t2644.phds = 0.6
		t2644.iae = false
		t2644.ha = false
		t2644.smod = "WeaponTest"
		t2644.imxd = 72
		t2644.drl = true
		t2644.nvfb = true
		t2644.aatk = false
		t2644.tag = "M1"
		t1049["rbxassetid://13241958217"] = t2644
		end
		do
		local t2646 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2521 = table.create(1)
		do
		local t2647 = { _type = v193, name = "1" }
		local t2648 = { Y = 16.000001907348633, X = 32.000003814697266, Z = 16.000001907348633 }
		t2647.hitbox = t2648
		t2647.when = 100
		t2647.ihbc = false
		v2521[1] = t2647
		end
		t2646.actions = v2521
		t2646.ndfb = false
		t2646.nbfb = false
		t2646._id = "rbxassetid://7612116246"
		t2646.mat = 2000
		t2646.rpue = false
		t2646.srpn = false
		t2646.punishable = 0
		t2646.name = "IceSaber1"
		do
		local t2649 = { Y = 0, X = 0, Z = 0 }
		t2646.hitbox = t2649
		end
		t2646.fhb = true
		t2646.imdd = 0
		t2646.duih = false
		t2646.rsd = 0
		t2646.umoa = false
		t2646.ibfc = false
		t2646.bfht = 0.3
		t2646.pfh = false
		t2646.pfht = 0.15
		t2646.after = 0
		t2646.dp = false
		t2646.imb = false
		t2646.phd = false
		t2646.smn = false
		t2646.phds = 0
		t2646.iae = false
		t2646.ha = false
		t2646.smod = v194
		t2646.imxd = 86
		t2646.drl = true
		t2646.nvfb = false
		t2646.aatk = false
		t2646.tag = v195
		t1049["rbxassetid://7612116246"] = t2646
		end
		do
		local t2650 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2522 = table.create(1)
		do
		local t2651 = { _type = v193, name = "1" }
		local t2652 = { Y = 12, X = 21, Z = 14 }
		t2651.hitbox = t2652
		t2651.when = 630
		t2651.ihbc = false
		v2522[1] = t2651
		end
		t2650.actions = v2522
		t2650.ndfb = false
		t2650.nbfb = true
		t2650._id = "rbxassetid://130566156191218"
		t2650.mat = 2000
		t2650.rpue = false
		t2650.srpn = false
		t2650.punishable = 0
		t2650.name = "ReverieCrit"
		do
		local t2653 = { Y = 0, X = 0, Z = 0 }
		t2650.hitbox = t2653
		end
		t2650.fhb = true
		t2650.imdd = 0
		t2650.duih = false
		t2650.rsd = 0
		t2650.umoa = false
		t2650.ibfc = false
		t2650.bfht = 0.3
		t2650.pfh = true
		t2650.pfht = 0.15
		t2650.after = 0
		t2650.dp = false
		t2650.imb = false
		t2650.phd = false
		t2650.smn = false
		t2650.phds = 0
		t2650.iae = false
		t2650.ha = true
		t2650.smod = v194
		t2650.imxd = 53
		t2650.drl = true
		t2650.nvfb = false
		t2650.aatk = false
		t2650.tag = "Critical"
		t1049["rbxassetid://130566156191218"] = t2650
		end
		do
		local t2654 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://14435778571",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericPistolShot3"
		}
		do
		local t2655 = { Y = 0, X = 0, Z = 0 }
		t2654.hitbox = t2655
		end
		t2654.fhb = false
		t2654.imdd = 0
		t2654.duih = false
		t2654.rsd = 0
		t2654.umoa = true
		t2654.ibfc = false
		t2654.bfht = 0.3
		t2654.pfh = true
		t2654.pfht = 0.5000000596046448
		t2654.after = 0
		t2654.dp = false
		t2654.imb = false
		t2654.phd = false
		t2654.smn = false
		t2654.phds = 0.6
		t2654.iae = false
		t2654.ha = false
		t2654.smod = "WeaponTest"
		t2654.imxd = 72
		t2654.drl = true
		t2654.nvfb = true
		t2654.aatk = false
		t2654.tag = "M1"
		t1049["rbxassetid://14435778571"] = t2654
		end
		do
		local t2656 = { rpd = 0, hso = 20, ieae = false, iapf = false }
		local v2523 = table.create(1)
		do
		local t2657 = { _type = v193, name = "1" }
		local t2658 = { Y = 153, X = 100, Z = 100 }
		t2657.hitbox = t2658
		t2657.when = 1250
		t2657.ihbc = false
		v2523[1] = t2657
		end
		t2656.actions = v2523
		t2656.ndfb = false
		t2656.nbfb = false
		t2656._id = "rbxassetid://109851130526576"
		t2656.mat = 2000
		t2656.rpue = false
		t2656.srpn = false
		t2656.punishable = 0
		t2656.name = "ENMITYNEWSLASH"
		do
		local t2659 = { Y = 0, X = 0, Z = 0 }
		t2656.hitbox = t2659
		end
		t2656.fhb = true
		t2656.imdd = 0
		t2656.duih = false
		t2656.rsd = 0
		t2656.umoa = false
		t2656.ibfc = false
		t2656.bfht = 0.3
		t2656.pfh = false
		t2656.pfht = 0.15
		t2656.after = 0
		t2656.dp = false
		t2656.imb = false
		t2656.phd = false
		t2656.smn = false
		t2656.phds = 0
		t2656.iae = false
		t2656.ha = true
		t2656.smod = v194
		t2656.imxd = 528
		t2656.drl = true
		t2656.nvfb = false
		t2656.aatk = false
		t2656.tag = v195
		t1049["rbxassetid://109851130526576"] = t2656
		end
		do
		local t2660 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://7391446645",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "NavaeCritical"
		}
		do
		local t2661 = { Y = 0, X = 0, Z = 0 }
		t2660.hitbox = t2661
		end
		t2660.fhb = true
		t2660.imdd = 0
		t2660.duih = false
		t2660.rsd = 0
		t2660.umoa = true
		t2660.ibfc = false
		t2660.bfht = 0
		t2660.pfh = false
		t2660.pfht = 0.15
		t2660.after = 0
		t2660.dp = false
		t2660.imb = false
		t2660.phd = false
		t2660.smn = false
		t2660.phds = 0
		t2660.iae = false
		t2660.ha = true
		t2660.smod = "NavaeCritical"
		t2660.imxd = 32
		t2660.drl = true
		t2660.nvfb = false
		t2660.aatk = false
		t2660.tag = "Critical"
		t1049["rbxassetid://7391446645"] = t2660
		end
		do
		local t2662 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2524 = table.create(1)
		do
		local t2663 = { _type = v193, name = "1" }
		local t2664 = { Y = 32, X = 31, Z = 31 }
		t2663.hitbox = t2664
		t2663.when = 640
		t2663.ihbc = false
		v2524[1] = t2663
		end
		t2662.actions = v2524
		t2662.ndfb = false
		t2662.nbfb = false
		t2662._id = "rbxassetid://80723899174789"
		t2662.mat = 2000
		t2662.rpue = false
		t2662.srpn = false
		t2662.punishable = 0
		t2662.name = "RatKingSpinStart"
		do
		local t2665 = { Y = 0, X = 0, Z = 0 }
		t2662.hitbox = t2665
		end
		t2662.fhb = true
		t2662.imdd = 0
		t2662.duih = false
		t2662.rsd = 0
		t2662.umoa = false
		t2662.ibfc = false
		t2662.bfht = 0.3
		t2662.pfh = false
		t2662.pfht = 0.15
		t2662.after = 0
		t2662.dp = false
		t2662.imb = false
		t2662.phd = false
		t2662.smn = false
		t2662.phds = 0
		t2662.iae = false
		t2662.ha = true
		t2662.smod = v194
		t2662.imxd = 150
		t2662.drl = true
		t2662.nvfb = false
		t2662.aatk = false
		t2662.tag = v195
		t1049["rbxassetid://80723899174789"] = t2662
		end
		do
		local t2666 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2525 = table.create(1)
		do
		local t2667 = { _type = v193, name = "1" }
		local t2668 = { Y = 14, X = 19, Z = 18 }
		t2667.hitbox = t2668
		t2667.when = 600
		t2667.ihbc = false
		v2525[1] = t2667
		end
		t2666.actions = v2525
		t2666.ndfb = false
		t2666.nbfb = false
		t2666._id = "rbxassetid://101420289979512"
		t2666.mat = 2000
		t2666.rpue = false
		t2666.srpn = false
		t2666.punishable = 0
		t2666.name = "Twinstrikes"
		do
		local t2669 = { Y = 0, X = 0, Z = 0 }
		t2666.hitbox = t2669
		end
		t2666.fhb = true
		t2666.imdd = 0
		t2666.duih = false
		t2666.rsd = 0
		t2666.umoa = false
		t2666.ibfc = false
		t2666.bfht = 0.3
		t2666.pfh = false
		t2666.pfht = 0.15
		t2666.after = 0
		t2666.dp = false
		t2666.imb = false
		t2666.phd = false
		t2666.smn = false
		t2666.phds = 0
		t2666.iae = false
		t2666.ha = false
		t2666.smod = v194
		t2666.imxd = 43
		t2666.drl = true
		t2666.nvfb = false
		t2666.aatk = false
		t2666.tag = "Mantra"
		t1049["rbxassetid://101420289979512"] = t2666
		end
		do
		local t2670 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2526 = table.create(1)
		do
		local t2671 = { _type = v193, name = "1" }
		local t2672 = { Y = 9, X = 10, Z = 14 }
		t2671.hitbox = t2672
		t2671.when = 250
		t2671.ihbc = false
		v2526[1] = t2671
		end
		t2670.actions = v2526
		t2670.ndfb = false
		t2670.nbfb = false
		t2670._id = "rbxassetid://137565901647190"
		t2670.mat = 2000
		t2670.rpue = false
		t2670.srpn = false
		t2670.punishable = 0
		t2670.name = "SpectralM1_3"
		do
		local t2673 = { Y = 0, X = 0, Z = 0 }
		t2670.hitbox = t2673
		end
		t2670.fhb = false
		t2670.imdd = 0
		t2670.duih = false
		t2670.rsd = 0
		t2670.umoa = true
		t2670.ibfc = false
		t2670.bfht = 0.6
		t2670.pfh = false
		t2670.pfht = 0.2500000298023224
		t2670.after = 0
		t2670.dp = true
		t2670.imb = false
		t2670.phd = true
		t2670.smn = false
		t2670.phds = 0.6
		t2670.iae = false
		t2670.ha = false
		t2670.smod = "WeaponTest"
		t2670.imxd = 72
		t2670.drl = true
		t2670.nvfb = true
		t2670.aatk = false
		t2670.tag = "M1"
		t1049["rbxassetid://137565901647190"] = t2670
		end
		do
		local t2674 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2527 = table.create(1)
		do
		local t2675 = { _type = v193, name = "1" }
		local t2676 = { Y = 32, X = 19, Z = 19 }
		t2675.hitbox = t2676
		t2675.when = 350
		t2675.ihbc = false
		v2527[1] = t2675
		end
		t2674.actions = v2527
		t2674.ndfb = false
		t2674.nbfb = false
		t2674._id = "rbxassetid://6054920207"
		t2674.mat = 2000
		t2674.rpue = false
		t2674.srpn = false
		t2674.punishable = 0
		t2674.name = "CrystalImpaleWindup"
		do
		local t2677 = { Y = 0, X = 0, Z = 0 }
		t2674.hitbox = t2677
		end
		t2674.fhb = false
		t2674.imdd = 0
		t2674.duih = false
		t2674.rsd = 0
		t2674.umoa = false
		t2674.ibfc = false
		t2674.bfht = 0.3
		t2674.pfh = false
		t2674.pfht = 0.15
		t2674.after = 0
		t2674.dp = false
		t2674.imb = false
		t2674.phd = false
		t2674.smn = false
		t2674.phds = 0
		t2674.iae = true
		t2674.ha = false
		t2674.smod = v194
		t2674.imxd = 96
		t2674.drl = true
		t2674.nvfb = false
		t2674.aatk = false
		t2674.tag = "Mantra"
		t1049["rbxassetid://6054920207"] = t2674
		end
		do
		local t2678 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://122173613929787",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ElderPrimaStompFeint"
		}
		do
		local t2679 = { Y = 0, X = 0, Z = 0 }
		t2678.hitbox = t2679
		end
		t2678.fhb = false
		t2678.imdd = 0
		t2678.duih = false
		t2678.rsd = 0
		t2678.umoa = true
		t2678.ibfc = false
		t2678.bfht = 0.3
		t2678.pfh = false
		t2678.pfht = 0.15
		t2678.after = 0
		t2678.dp = false
		t2678.imb = false
		t2678.phd = false
		t2678.smn = false
		t2678.phds = 0
		t2678.iae = false
		t2678.ha = true
		t2678.smod = "ElderPrimaStompFeint"
		t2678.imxd = 290
		t2678.drl = true
		t2678.nvfb = false
		t2678.aatk = false
		t2678.tag = v195
		t1049["rbxassetid://122173613929787"] = t2678
		end
		do
		local t2680 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2528 = table.create(1)
		do
		local t2681 = { _type = "Dodge", name = "1" }
		local t2682 = { Y = 23, X = 33, Z = 27 }
		t2681.hitbox = t2682
		t2681.when = 350
		t2681.ihbc = false
		v2528[1] = t2681
		end
		t2680.actions = v2528
		t2680.ndfb = false
		t2680.nbfb = false
		t2680._id = "rbxassetid://137620474756361"
		t2680.mat = 2000
		t2680.rpue = false
		t2680.srpn = false
		t2680.punishable = 0
		t2680.name = "Ice Champion Thrust"
		do
		local t2683 = { Y = 0, X = 0, Z = 0 }
		t2680.hitbox = t2683
		end
		t2680.fhb = true
		t2680.imdd = 0
		t2680.duih = false
		t2680.rsd = 0
		t2680.umoa = false
		t2680.ibfc = false
		t2680.bfht = 0.3
		t2680.pfh = false
		t2680.pfht = 0.15
		t2680.after = 0
		t2680.dp = false
		t2680.imb = false
		t2680.phd = false
		t2680.smn = false
		t2680.phds = 0
		t2680.iae = false
		t2680.ha = true
		t2680.smod = v194
		t2680.imxd = 1002
		t2680.drl = true
		t2680.nvfb = false
		t2680.aatk = false
		t2680.tag = v195
		t1049["rbxassetid://137620474756361"] = t2680
		end
		do
		local t2684 = {
			rpd = 0,
			hso = -5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8278933540",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericKaritaFlourish"
		}
		do
		local t2685 = { Y = 0, X = 0, Z = 0 }
		t2684.hitbox = t2685
		end
		t2684.fhb = false
		t2684.imdd = 0
		t2684.duih = false
		t2684.rsd = 0
		t2684.umoa = true
		t2684.ibfc = false
		t2684.bfht = 0.6
		t2684.pfh = true
		t2684.pfht = 0.2500000298023224
		t2684.after = 0
		t2684.dp = false
		t2684.imb = false
		t2684.phd = false
		t2684.smn = false
		t2684.phds = 0.6
		t2684.iae = true
		t2684.ha = false
		t2684.smod = "WeaponFlourishTest"
		t2684.imxd = 72
		t2684.drl = true
		t2684.nvfb = true
		t2684.aatk = false
		t2684.tag = "M1"
		t1049["rbxassetid://8278933540"] = t2684
		end
		do
		local t2686 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2529 = table.create(1)
		do
		local t2687 = { _type = v193, name = "Release" }
		local t2688 = { Y = 25, X = 25, Z = 25 }
		t2687.hitbox = t2688
		t2687.when = 400
		t2687.ihbc = false
		v2529[1] = t2687
		end
		t2686.actions = v2529
		t2686.ndfb = false
		t2686.nbfb = false
		t2686._id = "rbxassetid://100709561068031"
		t2686.mat = 1000
		t2686.rpue = false
		t2686.srpn = false
		t2686.punishable = 0
		t2686.name = "RisingStarLightSilentheart"
		do
		local t2689 = { Y = 0, X = 0, Z = 0 }
		t2686.hitbox = t2689
		end
		t2686.fhb = true
		t2686.imdd = 0
		t2686.duih = false
		t2686.rsd = 0
		t2686.umoa = true
		t2686.ibfc = false
		t2686.bfht = 0.3
		t2686.pfh = false
		t2686.pfht = 0.15
		t2686.after = 0
		t2686.dp = false
		t2686.imb = false
		t2686.phd = false
		t2686.smn = false
		t2686.phds = 0
		t2686.iae = false
		t2686.ha = false
		t2686.smod = "SilentheartLightRisingStar"
		t2686.imxd = 53
		t2686.drl = true
		t2686.nvfb = false
		t2686.aatk = false
		t2686.tag = v195
		t1049["rbxassetid://100709561068031"] = t2686
		end
		do
		local t2690 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2530 = table.create(1)
		do
		local t2691 = { _type = v193, name = "1" }
		local t2692 = { Y = 16, X = 16, Z = 16 }
		t2691.hitbox = t2692
		t2691.when = 533
		t2691.ihbc = false
		v2530[1] = t2691
		end
		t2690.actions = v2530
		t2690.ndfb = false
		t2690.nbfb = false
		t2690._id = "rbxassetid://107653610777693"
		t2690.mat = 2000
		t2690.rpue = false
		t2690.srpn = false
		t2690.punishable = 0
		t2690.name = "2_GenericTwinblade2"
		do
		local t2693 = { Y = 0, X = 0, Z = 0 }
		t2690.hitbox = t2693
		end
		t2690.fhb = false
		t2690.imdd = 0
		t2690.duih = false
		t2690.rsd = 0
		t2690.umoa = true
		t2690.ibfc = false
		t2690.bfht = 0.3
		t2690.pfh = true
		t2690.pfht = 0.5
		t2690.after = 0
		t2690.dp = false
		t2690.imb = false
		t2690.phd = false
		t2690.smn = false
		t2690.phds = 0.6
		t2690.iae = false
		t2690.ha = false
		t2690.smod = "WeaponTest"
		t2690.imxd = 72
		t2690.drl = true
		t2690.nvfb = true
		t2690.aatk = false
		t2690.tag = "M1"
		t1049["rbxassetid://107653610777693"] = t2690
		end
		do
		local t2694 = {
			rpd = 0,
			hso = 6,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://11887874227",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericSwordUppercut"
		}
		do
		local t2695 = { Y = 0, X = 0, Z = 0 }
		t2694.hitbox = t2695
		end
		t2694.fhb = true
		t2694.imdd = 0
		t2694.duih = false
		t2694.rsd = 0
		t2694.umoa = true
		t2694.ibfc = false
		t2694.bfht = 0.3
		t2694.pfh = true
		t2694.pfht = 0.25
		t2694.after = 0
		t2694.dp = false
		t2694.imb = false
		t2694.phd = true
		t2694.smn = false
		t2694.phds = 1
		t2694.iae = false
		t2694.ha = false
		t2694.smod = "WeaponUppercutTest"
		t2694.imxd = 72
		t2694.drl = true
		t2694.nvfb = true
		t2694.aatk = false
		t2694.tag = "M1"
		t1049["rbxassetid://11887874227"] = t2694
		end
		do
		local t2696 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2531 = table.create(1)
		do
		local t2697 = { _type = v193, name = "1" }
		local t2698 = { Y = 0, X = 0, Z = 0 }
		t2697.hitbox = t2698
		t2697.when = 0
		t2697.ihbc = false
		v2531[1] = t2697
		end
		t2696.actions = v2531
		t2696.ndfb = false
		t2696.nbfb = false
		t2696._id = "rbxassetid://139109176874463"
		t2696.mat = 2000
		t2696.rpue = false
		t2696.srpn = false
		t2696.punishable = 0
		t2696.name = "1_GenericUntrainedFist1"
		do
		local t2699 = { Y = 0, X = 0, Z = 0 }
		t2696.hitbox = t2699
		end
		t2696.fhb = false
		t2696.imdd = 0
		t2696.duih = false
		t2696.rsd = 0
		t2696.umoa = true
		t2696.ibfc = false
		t2696.bfht = 0.6
		t2696.pfh = false
		t2696.pfht = 0.2500000298023224
		t2696.after = 0
		t2696.dp = true
		t2696.imb = false
		t2696.phd = true
		t2696.smn = false
		t2696.phds = 0.2500000298023224
		t2696.iae = false
		t2696.ha = false
		t2696.smod = "WeaponTest"
		t2696.imxd = 72
		t2696.drl = true
		t2696.nvfb = true
		t2696.aatk = false
		t2696.tag = "M1"
		t1049["rbxassetid://139109176874463"] = t2696
		end
		do
		local t2700 = { rpd = 750, hso = 0, ieae = false, iapf = false }
		local v2532 = table.create(7)
		do
		local t2701 = { _type = v193, name = "1" }
		local t2702 = { Y = 56, X = 100, Z = 100 }
		t2701.hitbox = t2702
		t2701.when = 600
		t2701.ihbc = false
		local t2703 = { _type = v193, name = "3" }
		local t2704 = { Y = 56, X = 100, Z = 100 }
		t2703.hitbox = t2704
		t2703.when = 2100
		t2703.ihbc = false
		local t2705 = { _type = v193, name = "2" }
		local t2706 = { Y = 56, X = 100, Z = 100 }
		t2705.hitbox = t2706
		t2705.when = 1350
		t2705.ihbc = false
		local t2707 = { _type = v193, name = "5" }
		local t2708 = { Y = 56, X = 100, Z = 100 }
		t2707.hitbox = t2708
		t2707.when = 2800
		t2707.ihbc = false
		local t2709 = { _type = v193, name = "4" }
		local t2710 = { Y = 56, X = 100, Z = 100 }
		t2709.hitbox = t2710
		t2709.when = 2800
		t2709.ihbc = false
		local t2711 = { _type = v193, name = "7" }
		local t2712 = { Y = 56, X = 100, Z = 100 }
		t2711.hitbox = t2712
		t2711.when = 4250
		t2711.ihbc = false
		local t2713 = { _type = v193, name = "6" }
		local t2714 = { Y = 56, X = 100, Z = 100 }
		t2713.hitbox = t2714
		t2713.when = 3550
		t2713.ihbc = false
		v2532[1] = t2701
		end
		v2532[2] = t2703
		v2532[3] = t2705
		v2532[4] = t2707
		v2532[5] = t2709
		v2532[6] = t2711
		v2532[7] = t2713
		t2700.actions = v2532
		t2700.ndfb = false
		t2700.nbfb = false
		t2700._id = "rbxassetid://90136907973692"
		t2700.mat = 2000
		t2700.rpue = false
		t2700.srpn = false
		t2700.punishable = 0
		t2700.name = "BloodtideRitual"
		do
		local t2715 = { Y = 54, X = 56, Z = 54 }
		t2700.hitbox = t2715
		end
		t2700.fhb = false
		t2700.imdd = 0
		t2700.duih = false
		t2700.rsd = 600
		t2700.umoa = false
		t2700.ibfc = false
		t2700.bfht = 0.3
		t2700.pfh = false
		t2700.pfht = 0.15
		t2700.after = 0
		t2700.dp = true
		t2700.imb = false
		t2700.phd = false
		t2700.smn = false
		t2700.phds = 0
		t2700.iae = false
		t2700.ha = false
		t2700.smod = v194
		t2700.imxd = 140
		t2700.drl = true
		t2700.nvfb = false
		t2700.aatk = false
		t2700.tag = "Mantra"
		t1049["rbxassetid://90136907973692"] = t2700
		end
		do
		local t2716 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2533 = table.create(1)
		do
		local t2717 = { _type = v193, name = "1" }
		local t2718 = { Y = 32, X = 18, Z = 33 }
		t2717.hitbox = t2718
		t2717.when = 350
		t2717.ihbc = false
		v2533[1] = t2717
		end
		t2716.actions = v2533
		t2716.ndfb = false
		t2716.nbfb = false
		t2716._id = "rbxassetid://6922103707"
		t2716.mat = 2000
		t2716.rpue = false
		t2716.srpn = false
		t2716.punishable = 0
		t2716.name = "SquibboAxeKick"
		do
		local t2719 = { Y = 0, X = 0, Z = 0 }
		t2716.hitbox = t2719
		end
		t2716.fhb = true
		t2716.imdd = 0
		t2716.duih = false
		t2716.rsd = 0
		t2716.umoa = true
		t2716.ibfc = false
		t2716.bfht = 0.3
		t2716.pfh = false
		t2716.pfht = 0.15
		t2716.after = 0
		t2716.dp = false
		t2716.imb = false
		t2716.phd = false
		t2716.smn = false
		t2716.phds = 0
		t2716.iae = false
		t2716.ha = true
		t2716.smod = "SquibboAxeKick"
		t2716.imxd = 107
		t2716.drl = true
		t2716.nvfb = false
		t2716.aatk = false
		t2716.tag = v195
		t1049["rbxassetid://6922103707"] = t2716
		end
		do
		local t2720 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8161043368",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericGaleKata2"
		}
		do
		local t2721 = { Y = 0, X = 0, Z = 0 }
		t2720.hitbox = t2721
		end
		t2720.fhb = false
		t2720.imdd = 0
		t2720.duih = false
		t2720.rsd = 0
		t2720.umoa = true
		t2720.ibfc = false
		t2720.bfht = 0.6
		t2720.pfh = false
		t2720.pfht = 0.2500000298023224
		t2720.after = 0
		t2720.dp = true
		t2720.imb = false
		t2720.phd = true
		t2720.smn = false
		t2720.phds = 0.2500000298023224
		t2720.iae = false
		t2720.ha = false
		t2720.smod = "WeaponTest"
		t2720.imxd = 72
		t2720.drl = true
		t2720.nvfb = true
		t2720.aatk = false
		t2720.tag = "M1"
		t1049["rbxassetid://8161043368"] = t2720
		end
		do
		local t2722 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2534 = table.create(1)
		do
		local t2723 = { _type = v193, name = "Release" }
		local t2724 = { Y = 20, X = 12, Z = 21 }
		t2723.hitbox = t2724
		t2723.when = 440
		t2723.ihbc = false
		v2534[1] = t2723
		end
		t2722.actions = v2534
		t2722.ndfb = false
		t2722.nbfb = false
		t2722._id = "rbxassetid://8204924934"
		t2722.mat = 2000
		t2722.rpue = false
		t2722.srpn = false
		t2722.punishable = 0
		t2722.name = "BrainsuckerKick"
		do
		local t2725 = { Y = 0, X = 0, Z = 0 }
		t2722.hitbox = t2725
		end
		t2722.fhb = false
		t2722.imdd = 0
		t2722.duih = false
		t2722.rsd = 0
		t2722.umoa = false
		t2722.ibfc = false
		t2722.bfht = 0.3
		t2722.pfh = false
		t2722.pfht = 0.15
		t2722.after = 0
		t2722.dp = false
		t2722.imb = false
		t2722.phd = false
		t2722.smn = false
		t2722.phds = 0
		t2722.iae = false
		t2722.ha = true
		t2722.smod = v194
		t2722.imxd = 53
		t2722.drl = true
		t2722.nvfb = false
		t2722.aatk = false
		t2722.tag = v195
		t1049["rbxassetid://8204924934"] = t2722
		end
		do
		local t2726 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2535 = table.create(1)
		do
		local t2727 = { _type = v193, name = "Release" }
		local t2728 = { Y = 300, X = 300, Z = 300 }
		t2727.hitbox = t2728
		t2727.when = 500
		t2727.ihbc = false
		v2535[1] = t2727
		end
		t2726.actions = v2535
		t2726.ndfb = false
		t2726.nbfb = false
		t2726._id = "rbxassetid://5968288116"
		t2726.mat = 2000
		t2726.rpue = false
		t2726.srpn = false
		t2726.punishable = 0
		t2726.name = "LightningSlash"
		do
		local t2729 = { Y = 0, X = 0, Z = 0 }
		t2726.hitbox = t2729
		end
		t2726.fhb = true
		t2726.imdd = 0
		t2726.duih = false
		t2726.rsd = 0
		t2726.umoa = true
		t2726.ibfc = false
		t2726.bfht = 0.3
		t2726.pfh = false
		t2726.pfht = 0.15
		t2726.after = 0
		t2726.dp = false
		t2726.imb = false
		t2726.phd = false
		t2726.smn = true
		t2726.phds = 0
		t2726.iae = false
		t2726.ha = false
		t2726.smod = "LightningSlash"
		t2726.imxd = 323
		t2726.drl = true
		t2726.nvfb = false
		t2726.aatk = false
		t2726.tag = "Mantra"
		t1049["rbxassetid://5968288116"] = t2726
		end
		do
		local t2730 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2536 = table.create(1)
		do
		local t2731 = { _type = v193, name = "1" }
		local t2732 = { Y = 14, X = 15, Z = 18 }
		t2731.hitbox = t2732
		t2731.when = 550
		t2731.ihbc = false
		v2536[1] = t2731
		end
		t2730.actions = v2536
		t2730.ndfb = false
		t2730.nbfb = true
		t2730._id = "rbxassetid://18867175628"
		t2730.mat = 2000
		t2730.rpue = false
		t2730.srpn = false
		t2730.punishable = 0
		t2730.name = "BoltcrusherCrit"
		do
		local t2733 = { Y = 14, X = 15, Z = 18 }
		t2730.hitbox = t2733
		end
		t2730.fhb = true
		t2730.imdd = 0
		t2730.duih = true
		t2730.rsd = 0
		t2730.umoa = false
		t2730.ibfc = false
		t2730.bfht = 0.3
		t2730.pfh = false
		t2730.pfht = 0.15
		t2730.after = 0
		t2730.dp = false
		t2730.imb = false
		t2730.phd = false
		t2730.smn = false
		t2730.phds = 0
		t2730.iae = false
		t2730.ha = true
		t2730.smod = v194
		t2730.imxd = 75
		t2730.drl = true
		t2730.nvfb = false
		t2730.aatk = false
		t2730.tag = "Critical"
		t1049["rbxassetid://18867175628"] = t2730
		end
		do
		local t2734 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://7608490737",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "Galetrap"
		}
		do
		local t2735 = { Y = 0, X = 0, Z = 0 }
		t2734.hitbox = t2735
		end
		t2734.fhb = true
		t2734.imdd = 0
		t2734.duih = false
		t2734.rsd = 0
		t2734.umoa = true
		t2734.ibfc = false
		t2734.bfht = 0.3
		t2734.pfh = true
		t2734.pfht = 0.15
		t2734.after = 0
		t2734.dp = false
		t2734.imb = false
		t2734.phd = false
		t2734.smn = false
		t2734.phds = 0
		t2734.iae = false
		t2734.ha = false
		t2734.smod = "FireForgeCast"
		t2734.imxd = 118
		t2734.drl = true
		t2734.nvfb = true
		t2734.aatk = false
		t2734.tag = v195
		t1049["rbxassetid://7608490737"] = t2734
		end
		do
		local t2736 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2537 = table.create(1)
		do
		local t2737 = { _type = v193, name = "1" }
		local t2738 = { Y = 15, X = 16, Z = 15 }
		t2737.hitbox = t2738
		t2737.when = 300
		t2737.ihbc = false
		v2537[1] = t2737
		end
		t2736.actions = v2537
		t2736.ndfb = false
		t2736.nbfb = false
		t2736._id = "rbxassetid://17208601112"
		t2736.mat = 2000
		t2736.rpue = false
		t2736.srpn = false
		t2736.punishable = 0
		t2736.name = "PyreKeeperM1_Aerial"
		do
		local t2739 = { Y = 15, X = 15, Z = 16 }
		t2736.hitbox = t2739
		end
		t2736.fhb = true
		t2736.imdd = 0
		t2736.duih = false
		t2736.rsd = 0
		t2736.umoa = true
		t2736.ibfc = false
		t2736.bfht = 0.3
		t2736.pfh = true
		t2736.pfht = 0.15
		t2736.after = 0
		t2736.dp = false
		t2736.imb = false
		t2736.phd = true
		t2736.smn = false
		t2736.phds = 0
		t2736.iae = false
		t2736.ha = false
		t2736.smod = "WeaponAerialAttackTest"
		t2736.imxd = 72
		t2736.drl = true
		t2736.nvfb = true
		t2736.aatk = false
		t2736.tag = "M1"
		t1049["rbxassetid://17208601112"] = t2736
		end
		do
		local t2740 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2538 = table.create(1)
		do
		local t2741 = { _type = v193, name = "1" }
		local t2742 = { Y = 37, X = 37, Z = 37 }
		t2741.hitbox = t2742
		t2741.when = 500
		t2741.ihbc = false
		v2538[1] = t2741
		end
		t2740.actions = v2538
		t2740.ndfb = false
		t2740.nbfb = false
		t2740._id = "rbxassetid://9236612216"
		t2740.mat = 600
		t2740.rpue = false
		t2740.srpn = false
		t2740.punishable = 0
		t2740.name = "ShardBowWindup"
		do
		local t2743 = { Y = 0, X = 0, Z = 0 }
		t2740.hitbox = t2743
		end
		t2740.fhb = false
		t2740.imdd = 0
		t2740.duih = false
		t2740.rsd = 0
		t2740.umoa = false
		t2740.ibfc = false
		t2740.bfht = 0.3
		t2740.pfh = false
		t2740.pfht = 0.15
		t2740.after = 0
		t2740.dp = false
		t2740.imb = false
		t2740.phd = false
		t2740.smn = false
		t2740.phds = 0
		t2740.iae = true
		t2740.ha = false
		t2740.smod = "ShardBow"
		t2740.imxd = 161
		t2740.drl = true
		t2740.nvfb = false
		t2740.aatk = false
		t2740.tag = v195
		t1049["rbxassetid://9236612216"] = t2740
		end
		do
		local t2744 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2539 = table.create(1)
		do
		local t2745 = { _type = v193, name = "1" }
		local t2746 = { Y = 16, X = 16, Z = 16 }
		t2745.hitbox = t2746
		t2745.when = 533
		t2745.ihbc = false
		v2539[1] = t2745
		end
		t2744.actions = v2539
		t2744.ndfb = false
		t2744.nbfb = false
		t2744._id = "rbxassetid://115757796989607"
		t2744.mat = 2000
		t2744.rpue = false
		t2744.srpn = false
		t2744.punishable = 0
		t2744.name = "WealnWoeM1_2"
		do
		local t2747 = { Y = 0, X = 0, Z = 0 }
		t2744.hitbox = t2747
		end
		t2744.fhb = false
		t2744.imdd = 0
		t2744.duih = false
		t2744.rsd = 0
		t2744.umoa = true
		t2744.ibfc = false
		t2744.bfht = 0.3
		t2744.pfh = true
		t2744.pfht = 0.5000000596046448
		t2744.after = 0
		t2744.dp = false
		t2744.imb = false
		t2744.phd = false
		t2744.smn = false
		t2744.phds = 0.6
		t2744.iae = false
		t2744.ha = false
		t2744.smod = "WeaponTest"
		t2744.imxd = 72
		t2744.drl = true
		t2744.nvfb = true
		t2744.aatk = false
		t2744.tag = "M1"
		t1049["rbxassetid://115757796989607"] = t2744
		end
		do
		local t2748 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2540 = table.create(1)
		do
		local t2749 = { _type = "Dodge", name = "Release" }
		local t2750 = { Y = 25, X = 29, Z = 25 }
		t2749.hitbox = t2750
		t2749.when = 1200
		t2749.ihbc = false
		v2540[1] = t2749
		end
		t2748.actions = v2540
		t2748.ndfb = false
		t2748.nbfb = false
		t2748._id = "rbxassetid://11834551880"
		t2748.mat = 2000
		t2748.rpue = false
		t2748.srpn = false
		t2748.punishable = 0
		t2748.name = "RogueConstructSwipe\r"
		do
		local t2751 = { Y = 0, X = 0, Z = 0 }
		t2748.hitbox = t2751
		end
		t2748.fhb = true
		t2748.imdd = 0
		t2748.duih = false
		t2748.rsd = 0
		t2748.umoa = false
		t2748.ibfc = false
		t2748.bfht = 0.3
		t2748.pfh = false
		t2748.pfht = 0.15
		t2748.after = 0
		t2748.dp = false
		t2748.imb = false
		t2748.phd = false
		t2748.smn = false
		t2748.phds = 0
		t2748.iae = false
		t2748.ha = false
		t2748.smod = v194
		t2748.imxd = 53
		t2748.drl = true
		t2748.nvfb = false
		t2748.aatk = false
		t2748.tag = v195
		t1049["rbxassetid://11834551880"] = t2748
		end
		do
		local t2752 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2541 = table.create(1)
		do
		local t2753 = { _type = v193, name = "1" }
		local t2754 = { Y = 24, X = 24, Z = 21 }
		t2753.hitbox = t2754
		t2753.when = 500
		t2753.ihbc = false
		v2541[1] = t2753
		end
		t2752.actions = v2541
		t2752.ndfb = false
		t2752.nbfb = false
		t2752._id = "rbxassetid://16372476897"
		t2752.mat = 2000
		t2752.rpue = false
		t2752.srpn = false
		t2752.punishable = 0
		t2752.name = "1_GenericKarita1"
		do
		local t2755 = { Y = 0, X = 0, Z = 0 }
		t2752.hitbox = t2755
		end
		t2752.fhb = false
		t2752.imdd = 0
		t2752.duih = false
		t2752.rsd = 0
		t2752.umoa = true
		t2752.ibfc = false
		t2752.bfht = 0.6
		t2752.pfh = false
		t2752.pfht = 0.2500000298023224
		t2752.after = 0
		t2752.dp = true
		t2752.imb = false
		t2752.phd = true
		t2752.smn = false
		t2752.phds = 0.2500000298023224
		t2752.iae = false
		t2752.ha = false
		t2752.smod = "WeaponTest"
		t2752.imxd = 72
		t2752.drl = true
		t2752.nvfb = true
		t2752.aatk = false
		t2752.tag = "M1"
		t1049["rbxassetid://16372476897"] = t2752
		end
		do
		local t2756 = { rpd = 150, hso = 0, ieae = true, iapf = false }
		local v2542 = table.create(1)
		do
		local t2757 = { _type = v193, name = "1" }
		local t2758 = { Y = 300, X = 300, Z = 300 }
		t2757.hitbox = t2758
		t2757.when = 1100
		t2757.ihbc = false
		v2542[1] = t2757
		end
		t2756.actions = v2542
		t2756.ndfb = false
		t2756.nbfb = false
		t2756._id = "rbxassetid://11876148070"
		t2756.mat = 3000
		t2756.rpue = true
		t2756.srpn = false
		t2756.punishable = 0
		t2756.name = "EthironBeam"
		do
		local t2759 = { Y = 800, X = 800, Z = 800 }
		t2756.hitbox = t2759
		end
		t2756.fhb = false
		t2756.imdd = 0
		t2756.duih = false
		t2756.rsd = 800
		t2756.umoa = true
		t2756.ibfc = false
		t2756.bfht = 0.3
		t2756.pfh = false
		t2756.pfht = 0.15
		t2756.after = 0
		t2756.dp = false
		t2756.imb = false
		t2756.phd = false
		t2756.smn = false
		t2756.phds = 0
		t2756.iae = true
		t2756.ha = false
		t2756.smod = "EthironBeam"
		t2756.imxd = 1000
		t2756.drl = true
		t2756.nvfb = false
		t2756.aatk = false
		t2756.tag = v195
		t1049["rbxassetid://11876148070"] = t2756
		end
		do
		local t2760 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2543 = table.create(1)
		do
		local t2761 = { _type = v193, name = "1" }
		local t2762 = { Y = 9, X = 9, Z = 10 }
		t2761.hitbox = t2762
		t2761.when = 200
		t2761.ihbc = false
		v2543[1] = t2761
		end
		t2760.actions = v2543
		t2760.ndfb = false
		t2760.nbfb = false
		t2760._id = "rbxassetid://7968088101"
		t2760.mat = 2000
		t2760.rpue = false
		t2760.srpn = false
		t2760.punishable = 0
		t2760.name = "Headbutt"
		do
		local t2763 = { Y = 0, X = 0, Z = 0 }
		t2760.hitbox = t2763
		end
		t2760.fhb = true
		t2760.imdd = 0
		t2760.duih = false
		t2760.rsd = 0
		t2760.umoa = false
		t2760.ibfc = false
		t2760.bfht = 0.3
		t2760.pfh = false
		t2760.pfht = 0.15
		t2760.after = 0
		t2760.dp = false
		t2760.imb = false
		t2760.phd = false
		t2760.smn = false
		t2760.phds = 0
		t2760.iae = false
		t2760.ha = false
		t2760.smod = v194
		t2760.imxd = 21
		t2760.drl = true
		t2760.nvfb = false
		t2760.aatk = false
		t2760.tag = v195
		t1049["rbxassetid://7968088101"] = t2760
		end
		do
		local t2764 = {
			rpd = 0,
			hso = 0,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8066909599",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "Revenge"
		}
		do
		local t2765 = { Y = 0, X = 0, Z = 0 }
		t2764.hitbox = t2765
		end
		t2764.fhb = true
		t2764.imdd = 0
		t2764.duih = false
		t2764.rsd = 0
		t2764.umoa = true
		t2764.ibfc = false
		t2764.bfht = 0.3
		t2764.pfh = true
		t2764.pfht = 0.405
		t2764.after = 0
		t2764.dp = false
		t2764.imb = false
		t2764.phd = false
		t2764.smn = false
		t2764.phds = 0
		t2764.iae = true
		t2764.ha = false
		t2764.smod = "Revenge"
		t2764.imxd = 185
		t2764.drl = true
		t2764.nvfb = false
		t2764.aatk = false
		t2764.tag = "Mantra"
		t1049["rbxassetid://8066909599"] = t2764
		end
		do
		local t2766 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2544 = table.create(1)
		do
		local t2767 = { _type = v193, name = "1" }
		local t2768 = { Y = 15, X = 15, Z = 25 }
		t2767.hitbox = t2768
		t2767.when = 400
		t2767.ihbc = false
		v2544[1] = t2767
		end
		t2766.actions = v2544
		t2766.ndfb = false
		t2766.nbfb = true
		t2766._id = "rbxassetid://92562352733890"
		t2766.mat = 2000
		t2766.rpue = false
		t2766.srpn = false
		t2766.punishable = 0
		t2766.name = "UntrainedFistCrit"
		do
		local t2769 = { Y = 0, X = 0, Z = 0 }
		t2766.hitbox = t2769
		end
		t2766.fhb = true
		t2766.imdd = 0
		t2766.duih = false
		t2766.rsd = 0
		t2766.umoa = false
		t2766.ibfc = false
		t2766.bfht = 0.3
		t2766.pfh = false
		t2766.pfht = 0.15
		t2766.after = 0
		t2766.dp = false
		t2766.imb = false
		t2766.phd = false
		t2766.smn = false
		t2766.phds = 0
		t2766.iae = false
		t2766.ha = true
		t2766.smod = v194
		t2766.imxd = 161
		t2766.drl = true
		t2766.nvfb = false
		t2766.aatk = false
		t2766.tag = "Critical"
		t1049["rbxassetid://92562352733890"] = t2766
		end
		do
		local t2770 = { rpd = 0, hso = 2, ieae = false, iapf = false }
		local v2545 = table.create(1)
		do
		local t2771 = { _type = "Forced Full Dodge", name = "Release" }
		local t2772 = { Y = 38, X = 40, Z = 40 }
		t2771.hitbox = t2772
		t2771.when = 600
		t2771.ihbc = false
		v2545[1] = t2771
		end
		t2770.actions = v2545
		t2770.ndfb = false
		t2770.nbfb = false
		t2770._id = "rbxassetid://6428530032"
		t2770.mat = 2000
		t2770.rpue = false
		t2770.srpn = false
		t2770.punishable = 0
		t2770.name = "DeepSpiderSpit"
		do
		local t2773 = { Y = 0, X = 0, Z = 0 }
		t2770.hitbox = t2773
		end
		t2770.fhb = true
		t2770.imdd = 0
		t2770.duih = false
		t2770.rsd = 0
		t2770.umoa = false
		t2770.ibfc = false
		t2770.bfht = 0.3
		t2770.pfh = false
		t2770.pfht = 0.15
		t2770.after = 0
		t2770.dp = false
		t2770.imb = false
		t2770.phd = false
		t2770.smn = false
		t2770.phds = 0
		t2770.iae = false
		t2770.ha = false
		t2770.smod = v194
		t2770.imxd = 75
		t2770.drl = true
		t2770.nvfb = false
		t2770.aatk = false
		t2770.tag = v195
		t1049["rbxassetid://6428530032"] = t2770
		end
		do
		local t2774 = { rpd = 300, hso = 0, ieae = false, iapf = false }
		local v2546 = table.create(3)
		do
		local t2775 = { _type = v193, name = "1" }
		local t2776 = { Y = 106, X = 106, Z = 106 }
		t2775.hitbox = t2776
		t2775.when = 220
		t2775.ihbc = false
		local t2777 = { _type = v193, name = "3" }
		local t2778 = { Y = 106, X = 106, Z = 106 }
		t2777.hitbox = t2778
		t2777.when = 820
		t2777.ihbc = false
		local t2779 = { _type = v193, name = "2" }
		local t2780 = { Y = 106, X = 106, Z = 106 }
		t2779.hitbox = t2780
		t2779.when = 520
		t2779.ihbc = false
		v2546[1] = t2775
		end
		v2546[2] = t2777
		v2546[3] = t2779
		t2774.actions = v2546
		t2774.ndfb = false
		t2774.nbfb = false
		t2774._id = "rbxassetid://100615685249881"
		t2774.mat = 2000
		t2774.rpue = false
		t2774.srpn = false
		t2774.punishable = 0
		t2774.name = "RatKingSpinMove"
		do
		local t2781 = { Y = 102, X = 100, Z = 100 }
		t2774.hitbox = t2781
		end
		t2774.fhb = false
		t2774.imdd = 0
		t2774.duih = false
		t2774.rsd = 220
		t2774.umoa = false
		t2774.ibfc = false
		t2774.bfht = 0.3
		t2774.pfh = false
		t2774.pfht = 0.15
		t2774.after = 0
		t2774.dp = false
		t2774.imb = false
		t2774.phd = false
		t2774.smn = false
		t2774.phds = 0
		t2774.iae = false
		t2774.ha = true
		t2774.smod = v194
		t2774.imxd = 150
		t2774.drl = true
		t2774.nvfb = false
		t2774.aatk = false
		t2774.tag = v195
		t1049["rbxassetid://100615685249881"] = t2774
		end
		do
		local t2782 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = true,
			nbfb = true,
			_id = "rbxassetid://10053070573",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "CrescentCrit"
		}
		do
		local t2783 = { Y = 25, X = 25, Z = 25 }
		t2782.hitbox = t2783
		end
		t2782.fhb = true
		t2782.imdd = 0
		t2782.duih = true
		t2782.rsd = 0
		t2782.umoa = true
		t2782.ibfc = false
		t2782.bfht = 0.3
		t2782.pfh = true
		t2782.pfht = 0.15
		t2782.after = 0
		t2782.dp = false
		t2782.imb = false
		t2782.phd = false
		t2782.smn = false
		t2782.phds = 0
		t2782.iae = false
		t2782.ha = true
		t2782.smod = "CrescentCrit"
		t2782.imxd = 102
		t2782.drl = true
		t2782.nvfb = false
		t2782.aatk = false
		t2782.tag = "Critical"
		t1049["rbxassetid://10053070573"] = t2782
		end
		do
		local t2784 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9149348937",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "RisingShadow"
		}
		do
		local t2785 = { Y = 0, X = 0, Z = 0 }
		t2784.hitbox = t2785
		end
		t2784.fhb = false
		t2784.imdd = 0
		t2784.duih = false
		t2784.rsd = 0
		t2784.umoa = true
		t2784.ibfc = false
		t2784.bfht = 0.3
		t2784.pfh = false
		t2784.pfht = 0.15
		t2784.after = 0
		t2784.dp = false
		t2784.imb = false
		t2784.phd = false
		t2784.smn = false
		t2784.phds = 0
		t2784.iae = false
		t2784.ha = false
		t2784.smod = "RisingShadow"
		t2784.imxd = 75
		t2784.drl = true
		t2784.nvfb = false
		t2784.aatk = false
		t2784.tag = "Mantra"
		t1049["rbxassetid://9149348937"] = t2784
		end
		do
		local t2786 = {
			rpd = 0,
			hso = 0,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9681908909",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "BoneKeeperBoneThrow\r"
		}
		do
		local t2787 = { Y = 0, X = 0, Z = 0 }
		t2786.hitbox = t2787
		end
		t2786.fhb = true
		t2786.imdd = 0
		t2786.duih = false
		t2786.rsd = 0
		t2786.umoa = true
		t2786.ibfc = false
		t2786.bfht = 0.3
		t2786.pfh = false
		t2786.pfht = 0.15
		t2786.after = 0
		t2786.dp = false
		t2786.imb = false
		t2786.phd = false
		t2786.smn = false
		t2786.phds = 0
		t2786.iae = true
		t2786.ha = false
		t2786.smod = "BoneBoyThrowBone"
		t2786.imxd = 215
		t2786.drl = true
		t2786.nvfb = false
		t2786.aatk = false
		t2786.tag = v195
		t1049["rbxassetid://9681908909"] = t2786
		end
		do
		local t2788 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2547 = table.create(1)
		do
		local t2789 = { _type = "Jump", name = "Release" }
		local t2790 = { Y = 25, X = 20, Z = 99 }
		t2789.hitbox = t2790
		t2789.when = 900
		t2789.ihbc = false
		v2547[1] = t2789
		end
		t2788.actions = v2547
		t2788.ndfb = false
		t2788.nbfb = false
		t2788._id = "rbxassetid://9681916972"
		t2788.mat = 2000
		t2788.rpue = false
		t2788.srpn = false
		t2788.punishable = 0
		t2788.name = "BoneBoySpikeFloor"
		do
		local t2791 = { Y = 0, X = 0, Z = 0 }
		t2788.hitbox = t2791
		end
		t2788.fhb = true
		t2788.imdd = 0
		t2788.duih = false
		t2788.rsd = 0
		t2788.umoa = true
		t2788.ibfc = false
		t2788.bfht = 0.3
		t2788.pfh = false
		t2788.pfht = 0.15
		t2788.after = 0
		t2788.dp = false
		t2788.imb = false
		t2788.phd = false
		t2788.smn = false
		t2788.phds = 0
		t2788.iae = true
		t2788.ha = false
		t2788.smod = "BoneBoyBoneFloor"
		t2788.imxd = 161
		t2788.drl = true
		t2788.nvfb = false
		t2788.aatk = false
		t2788.tag = v195
		t1049["rbxassetid://9681916972"] = t2788
		end
		do
		local t2792 = { rpd = 0, hso = 2, ieae = false, iapf = false }
		local v2548 = table.create(2)
		do
		local t2793 = { _type = v193, name = "1" }
		local t2794 = { Y = 15, X = 25, Z = 34 }
		t2793.hitbox = t2794
		t2793.when = 400
		t2793.ihbc = false
		local t2795 = { _type = v193, name = "2" }
		local t2796 = { Y = 15, X = 16, Z = 18 }
		t2795.hitbox = t2796
		t2795.when = 750
		t2795.ihbc = false
		v2548[1] = t2793
		end
		v2548[2] = t2795
		t2792.actions = v2548
		t2792.ndfb = false
		t2792.nbfb = false
		t2792._id = "rbxassetid://16213151807"
		t2792.mat = 2000
		t2792.rpue = false
		t2792.srpn = false
		t2792.punishable = 0
		t2792.name = "Twincleave"
		do
		local t2797 = { Y = 0, X = 0, Z = 0 }
		t2792.hitbox = t2797
		end
		t2792.fhb = true
		t2792.imdd = 0
		t2792.duih = false
		t2792.rsd = 0
		t2792.umoa = false
		t2792.ibfc = false
		t2792.bfht = 0.3
		t2792.pfh = true
		t2792.pfht = 0.15
		t2792.after = 0
		t2792.dp = false
		t2792.imb = false
		t2792.phd = false
		t2792.smn = false
		t2792.phds = 0
		t2792.iae = false
		t2792.ha = false
		t2792.smod = v194
		t2792.imxd = 86
		t2792.drl = true
		t2792.nvfb = false
		t2792.aatk = false
		t2792.tag = "Mantra"
		t1049["rbxassetid://16213151807"] = t2792
		end
		do
		local t2798 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2549 = table.create(1)
		do
		local t2799 = { _type = v193, name = "1" }
		local t2800 = { Y = 31, X = 40, Z = 40 }
		t2799.hitbox = t2800
		t2799.when = 500
		t2799.ihbc = false
		v2549[1] = t2799
		end
		t2798.actions = v2549
		t2798.ndfb = false
		t2798.nbfb = true
		t2798._id = "rbxassetid://13199310081"
		t2798.mat = 2000
		t2798.rpue = false
		t2798.srpn = false
		t2798.punishable = 0
		t2798.name = "CryptCrit"
		do
		local t2801 = { Y = 0, X = 0, Z = 0 }
		t2798.hitbox = t2801
		end
		t2798.fhb = false
		t2798.imdd = 0
		t2798.duih = false
		t2798.rsd = 0
		t2798.umoa = false
		t2798.ibfc = false
		t2798.bfht = 0.3
		t2798.pfh = false
		t2798.pfht = 0.259
		t2798.after = 0
		t2798.dp = false
		t2798.imb = false
		t2798.phd = false
		t2798.smn = false
		t2798.phds = 0
		t2798.iae = false
		t2798.ha = true
		t2798.smod = v194
		t2798.imxd = 64
		t2798.drl = true
		t2798.nvfb = false
		t2798.aatk = false
		t2798.tag = "Critical"
		t1049["rbxassetid://13199310081"] = t2798
		end
		do
		local t2802 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://113419264758259",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "UmbriteSwing3"
		}
		do
		local t2803 = { Y = 0, X = 0, Z = 0 }
		t2802.hitbox = t2803
		end
		t2802.fhb = false
		t2802.imdd = 0
		t2802.duih = false
		t2802.rsd = 0
		t2802.umoa = true
		t2802.ibfc = false
		t2802.bfht = 0.3
		t2802.pfh = true
		t2802.pfht = 0.5000000596046448
		t2802.after = 0
		t2802.dp = false
		t2802.imb = false
		t2802.phd = false
		t2802.smn = false
		t2802.phds = 0.6
		t2802.iae = false
		t2802.ha = false
		t2802.smod = "WeaponTest"
		t2802.imxd = 72
		t2802.drl = true
		t2802.nvfb = true
		t2802.aatk = false
		t2802.tag = "M1"
		t1049["rbxassetid://113419264758259"] = t2802
		end
		do
		local t2804 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2550 = table.create(1)
		do
		local t2805 = { _type = v193, name = "1" }
		local t2806 = { Y = 12, X = 12, Z = 12 }
		t2805.hitbox = t2806
		t2805.when = 300
		t2805.ihbc = false
		v2550[1] = t2805
		end
		t2804.actions = v2550
		t2804.ndfb = false
		t2804.nbfb = false
		t2804._id = "rbxassetid://85186188251021"
		t2804.mat = 2000
		t2804.rpue = false
		t2804.srpn = false
		t2804.punishable = 0
		t2804.name = "AuthorityOppressive"
		do
		local t2807 = { Y = 0, X = 0, Z = 0 }
		t2804.hitbox = t2807
		end
		t2804.fhb = false
		t2804.imdd = 0
		t2804.duih = false
		t2804.rsd = 0
		t2804.umoa = true
		t2804.ibfc = false
		t2804.bfht = 0.6
		t2804.pfh = false
		t2804.pfht = 0.2500000298023224
		t2804.after = 0
		t2804.dp = true
		t2804.imb = false
		t2804.phd = true
		t2804.smn = false
		t2804.phds = 0.6
		t2804.iae = false
		t2804.ha = false
		t2804.smod = "WeaponFlourishTest"
		t2804.imxd = 204
		t2804.drl = true
		t2804.nvfb = true
		t2804.aatk = false
		t2804.tag = v195
		t1049["rbxassetid://85186188251021"] = t2804
		end
		do
		local t2808 = { rpd = 0, hso = 13, ieae = false, iapf = false }
		local v2551 = table.create(2)
		do
		local t2809 = { _type = v193, name = "1" }
		local t2810 = { Y = 15, X = 31, Z = 43 }
		t2809.hitbox = t2810
		t2809.when = 400
		t2809.ihbc = false
		local t2811 = { _type = v193, name = "2" }
		local t2812 = { Y = 15, X = 31, Z = 34 }
		t2811.hitbox = t2812
		t2811.when = 600
		t2811.ihbc = false
		v2551[1] = t2809
		end
		v2551[2] = t2811
		t2808.actions = v2551
		t2808.ndfb = true
		t2808.nbfb = false
		t2808._id = "rbxassetid://8199600822"
		t2808.mat = 2000
		t2808.rpue = false
		t2808.srpn = false
		t2808.punishable = 0
		t2808.name = "AshSlam"
		do
		local t2813 = { Y = 12, X = 16, Z = 19 }
		t2808.hitbox = t2813
		end
		t2808.fhb = true
		t2808.imdd = 0
		t2808.duih = false
		t2808.rsd = 0
		t2808.umoa = false
		t2808.ibfc = false
		t2808.bfht = 0.3
		t2808.pfh = false
		t2808.pfht = 0.207
		t2808.after = 0
		t2808.dp = false
		t2808.imb = false
		t2808.phd = false
		t2808.smn = false
		t2808.phds = 0
		t2808.iae = false
		t2808.ha = false
		t2808.smod = v194
		t2808.imxd = 75
		t2808.drl = true
		t2808.nvfb = false
		t2808.aatk = false
		t2808.tag = "Mantra"
		t1049["rbxassetid://8199600822"] = t2808
		end
		do
		local t2814 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2552 = table.create(1)
		do
		local t2815 = { _type = v193, name = "1" }
		local t2816 = { Y = 20, X = 20, Z = 20 }
		t2815.hitbox = t2816
		t2815.when = 400
		t2815.ihbc = false
		v2552[1] = t2815
		end
		t2814.actions = v2552
		t2814.ndfb = false
		t2814.nbfb = false
		t2814._id = "rbxassetid://122286859045617"
		t2814.mat = 2000
		t2814.rpue = false
		t2814.srpn = false
		t2814.punishable = 0
		t2814.name = "RazorBlitz"
		do
		local t2817 = { Y = 0, X = 0, Z = 0 }
		t2814.hitbox = t2817
		end
		t2814.fhb = true
		t2814.imdd = 0
		t2814.duih = false
		t2814.rsd = 0
		t2814.umoa = false
		t2814.ibfc = false
		t2814.bfht = 0.3
		t2814.pfh = false
		t2814.pfht = 0.15
		t2814.after = 0
		t2814.dp = false
		t2814.imb = false
		t2814.phd = false
		t2814.smn = false
		t2814.phds = 0
		t2814.iae = false
		t2814.ha = false
		t2814.smod = v194
		t2814.imxd = 64
		t2814.drl = true
		t2814.nvfb = false
		t2814.aatk = false
		t2814.tag = "Mantra"
		t1049["rbxassetid://122286859045617"] = t2814
		end
		do
		local t2818 = {
			rpd = 0,
			hso = 6,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://11887876811",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericPistolUppercut"
		}
		do
		local t2819 = { Y = 0, X = 0, Z = 0 }
		t2818.hitbox = t2819
		end
		t2818.fhb = true
		t2818.imdd = 0
		t2818.duih = false
		t2818.rsd = 0
		t2818.umoa = true
		t2818.ibfc = false
		t2818.bfht = 0.3
		t2818.pfh = true
		t2818.pfht = 0.25
		t2818.after = 0
		t2818.dp = false
		t2818.imb = false
		t2818.phd = true
		t2818.smn = false
		t2818.phds = 1
		t2818.iae = false
		t2818.ha = false
		t2818.smod = "WeaponUppercutTest"
		t2818.imxd = 72
		t2818.drl = true
		t2818.nvfb = true
		t2818.aatk = false
		t2818.tag = "M1"
		t1049["rbxassetid://11887876811"] = t2818
		end
		do
		local t2820 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2553 = table.create(3)
		do
		local t2821 = { _type = v193, name = "1" }
		local t2822 = { Y = 20, X = 20, Z = 20 }
		t2821.hitbox = t2822
		t2821.when = 300
		t2821.ihbc = false
		local t2823 = { _type = v193, name = "3" }
		local t2824 = { Y = 20, X = 20, Z = 40 }
		t2823.hitbox = t2824
		t2823.when = 1000
		t2823.ihbc = false
		local t2825 = { _type = v193, name = "2" }
		local t2826 = { Y = 20, X = 20, Z = 40 }
		t2825.hitbox = t2826
		t2825.when = 500
		t2825.ihbc = false
		v2553[1] = t2821
		end
		v2553[2] = t2823
		v2553[3] = t2825
		t2820.actions = v2553
		t2820.ndfb = false
		t2820.nbfb = false
		t2820._id = "rbxassetid://16926301301"
		t2820.mat = 2000
		t2820.rpue = false
		t2820.srpn = false
		t2820.punishable = 0
		t2820.name = "JetstrikerFakeStrike"
		do
		local t2827 = { Y = 0, X = 0, Z = 0 }
		t2820.hitbox = t2827
		end
		t2820.fhb = false
		t2820.imdd = 0
		t2820.duih = false
		t2820.rsd = 0
		t2820.umoa = false
		t2820.ibfc = false
		t2820.bfht = 0.3
		t2820.pfh = false
		t2820.pfht = 0.15
		t2820.after = 0
		t2820.dp = false
		t2820.imb = false
		t2820.phd = false
		t2820.smn = false
		t2820.phds = 0
		t2820.iae = true
		t2820.ha = false
		t2820.smod = "JetsrikerFakeStrike"
		t2820.imxd = 107
		t2820.drl = true
		t2820.nvfb = false
		t2820.aatk = false
		t2820.tag = "Mantra"
		t1049["rbxassetid://16926301301"] = t2820
		end
		do
		local t2828 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://17666279427",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "2_GenericBow1"
		}
		do
		local t2829 = { Y = 0, X = 0, Z = 0 }
		t2828.hitbox = t2829
		end
		t2828.fhb = false
		t2828.imdd = 0
		t2828.duih = false
		t2828.rsd = 0
		t2828.umoa = true
		t2828.ibfc = false
		t2828.bfht = 0.3
		t2828.pfh = true
		t2828.pfht = 0.2500000298023224
		t2828.after = 0
		t2828.dp = false
		t2828.imb = false
		t2828.phd = true
		t2828.smn = false
		t2828.phds = 0.6
		t2828.iae = false
		t2828.ha = false
		t2828.smod = "WeaponTest"
		t2828.imxd = 72
		t2828.drl = true
		t2828.nvfb = true
		t2828.aatk = false
		t2828.tag = "M1"
		t1049["rbxassetid://17666279427"] = t2828
		end
		do
		local t2830 = {
			rpd = 0,
			hso = 0,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://131644145409708",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ShadeStep"
		}
		do
		local t2831 = { Y = 0, X = 0, Z = 0 }
		t2830.hitbox = t2831
		end
		t2830.fhb = false
		t2830.imdd = 0
		t2830.duih = false
		t2830.rsd = 0
		t2830.umoa = true
		t2830.ibfc = false
		t2830.bfht = 0.3
		t2830.pfh = false
		t2830.pfht = 0.15
		t2830.after = 0
		t2830.dp = false
		t2830.imb = false
		t2830.phd = false
		t2830.smn = false
		t2830.phds = 0
		t2830.iae = true
		t2830.ha = false
		t2830.smod = "Shadestep"
		t2830.imxd = 112
		t2830.drl = true
		t2830.nvfb = false
		t2830.aatk = false
		t2830.tag = "Mantra"
		t1049["rbxassetid://131644145409708"] = t2830
		end
		do
		local t2832 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2554 = table.create(1)
		do
		local t2833 = { _type = v193, name = "1" }
		local t2834 = { Y = 14, X = 16, Z = 12 }
		t2833.hitbox = t2834
		t2833.when = 400
		t2833.ihbc = false
		v2554[1] = t2833
		end
		t2832.actions = v2554
		t2832.ndfb = false
		t2832.nbfb = false
		t2832._id = "rbxassetid://104616759679357"
		t2832.mat = 2000
		t2832.rpue = false
		t2832.srpn = false
		t2832.punishable = 0
		t2832.name = "2Inferno3"
		do
		local t2835 = { Y = 0, X = 0, Z = 0 }
		t2832.hitbox = t2835
		end
		t2832.fhb = false
		t2832.imdd = 0
		t2832.duih = false
		t2832.rsd = 0
		t2832.umoa = true
		t2832.ibfc = false
		t2832.bfht = 0.3
		t2832.pfh = true
		t2832.pfht = 0.5000000596046448
		t2832.after = 0
		t2832.dp = false
		t2832.imb = false
		t2832.phd = false
		t2832.smn = false
		t2832.phds = 0.6
		t2832.iae = false
		t2832.ha = false
		t2832.smod = "WeaponTest"
		t2832.imxd = 72
		t2832.drl = true
		t2832.nvfb = true
		t2832.aatk = false
		t2832.tag = "M1"
		t1049["rbxassetid://104616759679357"] = t2832
		end
		do
		local t2836 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2555 = table.create(2)
		do
		local t2837 = { _type = "Forced Full Dodge", name = "1" }
		local t2838 = { Y = 87, X = 54, Z = 142 }
		t2837.hitbox = t2838
		t2837.when = 2920
		t2837.ihbc = false
		local t2839 = { _type = "Forced Full Dodge", name = "2" }
		local t2840 = { Y = 87, X = 54, Z = 142 }
		t2839.hitbox = t2840
		t2839.when = 4850
		t2839.ihbc = false
		v2555[1] = t2837
		end
		v2555[2] = t2839
		t2836.actions = v2555
		t2836.ndfb = false
		t2836.nbfb = false
		t2836._id = "rbxassetid://91389074160755"
		t2836.mat = 2000
		t2836.rpue = false
		t2836.srpn = false
		t2836.punishable = 0
		t2836.name = "SharkoBeam"
		do
		local t2841 = { Y = 0, X = 0, Z = 0 }
		t2836.hitbox = t2841
		end
		t2836.fhb = true
		t2836.imdd = 0
		t2836.duih = false
		t2836.rsd = 0
		t2836.umoa = true
		t2836.ibfc = false
		t2836.bfht = 0.3
		t2836.pfh = false
		t2836.pfht = 0.15
		t2836.after = 0
		t2836.dp = false
		t2836.imb = false
		t2836.phd = false
		t2836.smn = false
		t2836.phds = 0
		t2836.iae = false
		t2836.ha = true
		t2836.smod = "SharkoCero"
		t2836.imxd = 183
		t2836.drl = true
		t2836.nvfb = false
		t2836.aatk = false
		t2836.tag = v195
		t1049["rbxassetid://91389074160755"] = t2836
		end
		do
		local t2842 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2556 = table.create(1)
		do
		local t2843 = { _type = v193, name = "1" }
		local t2844 = { Y = 14, X = 15, Z = 19 }
		t2843.hitbox = t2844
		t2843.when = 350
		t2843.ihbc = false
		v2556[1] = t2843
		end
		t2842.actions = v2556
		t2842.ndfb = false
		t2842.nbfb = false
		t2842._id = "rbxassetid://7004327185"
		t2842.mat = 2000
		t2842.rpue = false
		t2842.srpn = false
		t2842.punishable = 0
		t2842.name = "CrazySword"
		do
		local t2845 = { Y = 0, X = 0, Z = 0 }
		t2842.hitbox = t2845
		end
		t2842.fhb = true
		t2842.imdd = 0
		t2842.duih = false
		t2842.rsd = 0
		t2842.umoa = false
		t2842.ibfc = false
		t2842.bfht = 0.3
		t2842.pfh = false
		t2842.pfht = 0.15
		t2842.after = 0
		t2842.dp = false
		t2842.imb = false
		t2842.phd = false
		t2842.smn = false
		t2842.phds = 0
		t2842.iae = false
		t2842.ha = false
		t2842.smod = v194
		t2842.imxd = 75
		t2842.drl = true
		t2842.nvfb = false
		t2842.aatk = false
		t2842.tag = v195
		t1049["rbxassetid://7004327185"] = t2842
		end
		do
		local t2846 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2557 = table.create(2)
		do
		local t2847 = { _type = v193, name = "1" }
		local t2848 = { Y = 14, X = 15, Z = 18 }
		t2847.hitbox = t2848
		t2847.when = 0
		t2847.ihbc = false
		local t2849 = { _type = v193, name = "2" }
		local t2850 = { Y = 14, X = 15, Z = 16 }
		t2849.hitbox = t2850
		t2849.when = 300
		t2849.ihbc = false
		v2557[1] = t2847
		end
		v2557[2] = t2849
		t2846.actions = v2557
		t2846.ndfb = false
		t2846.nbfb = false
		t2846._id = "rbxassetid://7599155704"
		t2846.mat = 2000
		t2846.rpue = false
		t2846.srpn = false
		t2846.punishable = 0
		t2846.name = "LightningBlade"
		do
		local t2851 = { Y = 0, X = 0, Z = 0 }
		t2846.hitbox = t2851
		end
		t2846.fhb = true
		t2846.imdd = 0
		t2846.duih = false
		t2846.rsd = 0
		t2846.umoa = false
		t2846.ibfc = false
		t2846.bfht = 0.3
		t2846.pfh = false
		t2846.pfht = 0.043
		t2846.after = 0
		t2846.dp = false
		t2846.imb = false
		t2846.phd = false
		t2846.smn = false
		t2846.phds = 0
		t2846.iae = false
		t2846.ha = false
		t2846.smod = v194
		t2846.imxd = 64
		t2846.drl = true
		t2846.nvfb = false
		t2846.aatk = false
		t2846.tag = v195
		t1049["rbxassetid://7599155704"] = t2846
		end
		do
		local t2852 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2558 = table.create(1)
		do
		local t2853 = { _type = v193, name = "1" }
		local t2854 = { Y = 24, X = 19, Z = 25 }
		t2853.hitbox = t2854
		t2853.when = 550
		t2853.ihbc = false
		v2558[1] = t2853
		end
		t2852.actions = v2558
		t2852.ndfb = false
		t2852.nbfb = false
		t2852._id = "rbxassetid://14428785439"
		t2852.mat = 2000
		t2852.rpue = false
		t2852.srpn = false
		t2852.punishable = 0
		t2852.name = "CrimsonSurge"
		do
		local t2855 = { Y = 0, X = 0, Z = 0 }
		t2852.hitbox = t2855
		end
		t2852.fhb = true
		t2852.imdd = 0
		t2852.duih = false
		t2852.rsd = 0
		t2852.umoa = false
		t2852.ibfc = false
		t2852.bfht = 0.3
		t2852.pfh = false
		t2852.pfht = 0.15
		t2852.after = 0
		t2852.dp = false
		t2852.imb = false
		t2852.phd = false
		t2852.smn = false
		t2852.phds = 0
		t2852.iae = false
		t2852.ha = false
		t2852.smod = v194
		t2852.imxd = 53
		t2852.drl = true
		t2852.nvfb = false
		t2852.aatk = false
		t2852.tag = "Mantra"
		t1049["rbxassetid://14428785439"] = t2852
		end
		do
		local t2856 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2559 = table.create(1)
		do
		local t2857 = { _type = v193, name = "1" }
		local t2858 = { Y = 21, X = 32, Z = 31 }
		t2857.hitbox = t2858
		t2857.when = 700
		t2857.ihbc = false
		v2559[1] = t2857
		end
		t2856.actions = v2559
		t2856.ndfb = false
		t2856.nbfb = false
		t2856._id = "rbxassetid://86527092652774"
		t2856.mat = 2000
		t2856.rpue = false
		t2856.srpn = false
		t2856.punishable = 0
		t2856.name = "ShogunUpsweep"
		do
		local t2859 = { Y = 0, X = 0, Z = 0 }
		t2856.hitbox = t2859
		end
		t2856.fhb = true
		t2856.imdd = 0
		t2856.duih = false
		t2856.rsd = 0
		t2856.umoa = false
		t2856.ibfc = false
		t2856.bfht = 0.3
		t2856.pfh = false
		t2856.pfht = 0.15
		t2856.after = 0
		t2856.dp = false
		t2856.imb = false
		t2856.phd = false
		t2856.smn = false
		t2856.phds = 0
		t2856.iae = false
		t2856.ha = true
		t2856.smod = v194
		t2856.imxd = 118
		t2856.drl = true
		t2856.nvfb = false
		t2856.aatk = false
		t2856.tag = v195
		t1049["rbxassetid://86527092652774"] = t2856
		end
		do
		local t2860 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2560 = table.create(5)
		do
		local t2861 = { _type = v193, name = "1" }
		local t2862 = { Y = 23, X = 33, Z = 27 }
		t2861.hitbox = t2862
		t2861.when = 640
		t2861.ihbc = false
		local t2863 = { _type = v193, name = "3" }
		local t2864 = { Y = 24, X = 32, Z = 25 }
		t2863.hitbox = t2864
		t2863.when = 2140
		t2863.ihbc = false
		local t2865 = { _type = v193, name = "2" }
		local t2866 = { Y = 21, X = 32, Z = 25 }
		t2865.hitbox = t2866
		t2865.when = 1210
		t2865.ihbc = false
		local t2867 = { _type = "Dodge", name = "5" }
		local t2868 = { Y = 21, X = 31, Z = 25 }
		t2867.hitbox = t2868
		t2867.when = 3940
		t2867.ihbc = false
		local t2869 = { _type = "Dodge", name = "4" }
		local t2870 = { Y = 21, X = 32, Z = 24 }
		t2869.hitbox = t2870
		t2869.when = 2800
		t2869.ihbc = false
		v2560[1] = t2861
		end
		v2560[2] = t2863
		v2560[3] = t2865
		v2560[4] = t2867
		v2560[5] = t2869
		t2860.actions = v2560
		t2860.ndfb = false
		t2860.nbfb = false
		t2860._id = "rbxassetid://132499670118034"
		t2860.mat = 2000
		t2860.rpue = false
		t2860.srpn = false
		t2860.punishable = 0
		t2860.name = "Ice Champion 5 Hit Combo"
		do
		local t2871 = { Y = 0, X = 0, Z = 0 }
		t2860.hitbox = t2871
		end
		t2860.fhb = true
		t2860.imdd = 0
		t2860.duih = false
		t2860.rsd = 0
		t2860.umoa = false
		t2860.ibfc = false
		t2860.bfht = 0.3
		t2860.pfh = false
		t2860.pfht = 0.15
		t2860.after = 0
		t2860.dp = false
		t2860.imb = false
		t2860.phd = false
		t2860.smn = false
		t2860.phds = 0
		t2860.iae = false
		t2860.ha = true
		t2860.smod = v194
		t2860.imxd = 1002
		t2860.drl = true
		t2860.nvfb = false
		t2860.aatk = false
		t2860.tag = v195
		t1049["rbxassetid://132499670118034"] = t2860
		end
		do
		local t2872 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2561 = table.create(1)
		do
		local t2873 = { _type = v193, name = "1" }
		local t2874 = { Y = 10, X = 12, Z = 14 }
		t2873.hitbox = t2874
		t2873.when = 450
		t2873.ihbc = false
		v2561[1] = t2873
		end
		t2872.actions = v2561
		t2872.ndfb = false
		t2872.nbfb = true
		t2872._id = "rbxassetid://15104780537"
		t2872.mat = 2000
		t2872.rpue = false
		t2872.srpn = false
		t2872.punishable = 0
		t2872.name = "LFTCrit1"
		do
		local t2875 = { Y = 0, X = 0, Z = 0 }
		t2872.hitbox = t2875
		end
		t2872.fhb = true
		t2872.imdd = 0
		t2872.duih = false
		t2872.rsd = 0
		t2872.umoa = false
		t2872.ibfc = false
		t2872.bfht = 0.3
		t2872.pfh = false
		t2872.pfht = 0.15
		t2872.after = 0
		t2872.dp = false
		t2872.imb = false
		t2872.phd = false
		t2872.smn = false
		t2872.phds = 0
		t2872.iae = false
		t2872.ha = true
		t2872.smod = v194
		t2872.imxd = 75
		t2872.drl = true
		t2872.nvfb = false
		t2872.aatk = false
		t2872.tag = "Critical"
		t1049["rbxassetid://15104780537"] = t2872
		end
		do
		local t2876 = { rpd = 150, hso = 0, ieae = false, iapf = false }
		local v2562 = table.create(1)
		do
		local t2877 = { _type = v193, name = "Release" }
		local t2878 = { Y = 25, X = 15, Z = 25 }
		t2877.hitbox = t2878
		t2877.when = 300
		t2877.ihbc = false
		v2562[1] = t2877
		end
		t2876.actions = v2562
		t2876.ndfb = false
		t2876.nbfb = false
		t2876._id = "rbxassetid://9474995715"
		t2876.mat = 2000
		t2876.rpue = true
		t2876.srpn = false
		t2876.punishable = 0
		t2876.name = "CroccoPoisonThrow"
		do
		local t2879 = { Y = 0, X = 0, Z = 0 }
		t2876.hitbox = t2879
		end
		t2876.fhb = true
		t2876.imdd = 0
		t2876.duih = false
		t2876.rsd = 50
		t2876.umoa = false
		t2876.ibfc = false
		t2876.bfht = 0.3
		t2876.pfh = false
		t2876.pfht = 0.15
		t2876.after = 0
		t2876.dp = false
		t2876.imb = false
		t2876.phd = false
		t2876.smn = false
		t2876.phds = 0
		t2876.iae = false
		t2876.ha = true
		t2876.smod = "CroccoTripleBite"
		t2876.imxd = 107
		t2876.drl = true
		t2876.nvfb = false
		t2876.aatk = false
		t2876.tag = v195
		t1049["rbxassetid://9474995715"] = t2876
		end
		do
		local t2880 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2563 = table.create(1)
		do
		local t2881 = { _type = v193, name = "1" }
		local t2882 = { Y = 16, X = 16, Z = 16 }
		t2881.hitbox = t2882
		t2881.when = 533
		t2881.ihbc = false
		v2563[1] = t2881
		end
		t2880.actions = v2563
		t2880.ndfb = false
		t2880.nbfb = false
		t2880._id = "rbxassetid://107771611881875"
		t2880.mat = 2000
		t2880.rpue = false
		t2880.srpn = false
		t2880.punishable = 0
		t2880.name = "WealnWoeM1_3"
		do
		local t2883 = { Y = 0, X = 0, Z = 0 }
		t2880.hitbox = t2883
		end
		t2880.fhb = false
		t2880.imdd = 0
		t2880.duih = false
		t2880.rsd = 0
		t2880.umoa = true
		t2880.ibfc = false
		t2880.bfht = 0.3
		t2880.pfh = true
		t2880.pfht = 0.5000000596046448
		t2880.after = 0
		t2880.dp = false
		t2880.imb = false
		t2880.phd = false
		t2880.smn = false
		t2880.phds = 0.6
		t2880.iae = false
		t2880.ha = false
		t2880.smod = "WeaponTest"
		t2880.imxd = 72
		t2880.drl = true
		t2880.nvfb = true
		t2880.aatk = false
		t2880.tag = "M1"
		t1049["rbxassetid://107771611881875"] = t2880
		end
		do
		local t2884 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://123115833203242",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericLegionKata1"
		}
		do
		local t2885 = { Y = 0, X = 0, Z = 0 }
		t2884.hitbox = t2885
		end
		t2884.fhb = false
		t2884.imdd = 0
		t2884.duih = false
		t2884.rsd = 0
		t2884.umoa = true
		t2884.ibfc = false
		t2884.bfht = 0.6
		t2884.pfh = false
		t2884.pfht = 0.2500000298023224
		t2884.after = 0
		t2884.dp = true
		t2884.imb = false
		t2884.phd = true
		t2884.smn = false
		t2884.phds = 0.2500000298023224
		t2884.iae = false
		t2884.ha = false
		t2884.smod = "WeaponTest"
		t2884.imxd = 72
		t2884.drl = true
		t2884.nvfb = true
		t2884.aatk = false
		t2884.tag = "M1"
		t1049["rbxassetid://123115833203242"] = t2884
		end
		do
		local t2886 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2564 = table.create(1)
		do
		local t2887 = { _type = v193, name = "1" }
		local t2888 = { Y = 19, X = 21, Z = 21 }
		t2887.hitbox = t2888
		t2887.when = 50
		t2887.ihbc = false
		v2564[1] = t2887
		end
		t2886.actions = v2564
		t2886.ndfb = false
		t2886.nbfb = true
		t2886._id = "rbxassetid://109984038425740"
		t2886.mat = 2000
		t2886.rpue = false
		t2886.srpn = false
		t2886.punishable = 0
		t2886.name = "RiteCrit"
		do
		local t2889 = { Y = 0, X = 0, Z = 0 }
		t2886.hitbox = t2889
		end
		t2886.fhb = false
		t2886.imdd = 0
		t2886.duih = false
		t2886.rsd = 0
		t2886.umoa = false
		t2886.ibfc = false
		t2886.bfht = 0.3
		t2886.pfh = false
		t2886.pfht = 0.15
		t2886.after = 0
		t2886.dp = false
		t2886.imb = false
		t2886.phd = false
		t2886.smn = false
		t2886.phds = 0
		t2886.iae = false
		t2886.ha = true
		t2886.smod = v194
		t2886.imxd = 53
		t2886.drl = true
		t2886.nvfb = false
		t2886.aatk = false
		t2886.tag = "Critical"
		t1049["rbxassetid://109984038425740"] = t2886
		end
		do
		local t2890 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2565 = table.create(1)
		do
		local t2891 = { _type = v193, name = "1" }
		local t2892 = { Y = 12, X = 20, Z = 40 }
		t2891.hitbox = t2892
		t2891.when = 480
		t2891.ihbc = false
		v2565[1] = t2891
		end
		t2890.actions = v2565
		t2890.ndfb = false
		t2890.nbfb = false
		t2890._id = "rbxassetid://7005236296"
		t2890.mat = 2000
		t2890.rpue = false
		t2890.srpn = false
		t2890.punishable = 0
		t2890.name = "CrazyDagger"
		do
		local t2893 = { Y = 0, X = 0, Z = 0 }
		t2890.hitbox = t2893
		end
		t2890.fhb = true
		t2890.imdd = 0
		t2890.duih = false
		t2890.rsd = 0
		t2890.umoa = false
		t2890.ibfc = false
		t2890.bfht = 0.3
		t2890.pfh = false
		t2890.pfht = 0.15
		t2890.after = 0
		t2890.dp = false
		t2890.imb = false
		t2890.phd = false
		t2890.smn = false
		t2890.phds = 0
		t2890.iae = false
		t2890.ha = false
		t2890.smod = v194
		t2890.imxd = 96
		t2890.drl = true
		t2890.nvfb = false
		t2890.aatk = false
		t2890.tag = v195
		t1049["rbxassetid://7005236296"] = t2890
		end
		do
		local t2894 = { rpd = 0, hso = 2, ieae = false, iapf = false }
		local v2566 = table.create(1)
		do
		local t2895 = { _type = v193, name = "Release" }
		local t2896 = { Y = 38, X = 40, Z = 40 }
		t2895.hitbox = t2896
		t2895.when = 600
		t2895.ihbc = false
		v2566[1] = t2895
		end
		t2894.actions = v2566
		t2894.ndfb = false
		t2894.nbfb = false
		t2894._id = "rbxassetid://6428533082"
		t2894.mat = 2000
		t2894.rpue = false
		t2894.srpn = false
		t2894.punishable = 0
		t2894.name = "DeepSpiderBite"
		do
		local t2897 = { Y = 0, X = 0, Z = 0 }
		t2894.hitbox = t2897
		end
		t2894.fhb = true
		t2894.imdd = 0
		t2894.duih = false
		t2894.rsd = 0
		t2894.umoa = true
		t2894.ibfc = false
		t2894.bfht = 0.3
		t2894.pfh = false
		t2894.pfht = 0.15
		t2894.after = 0
		t2894.dp = false
		t2894.imb = false
		t2894.phd = false
		t2894.smn = false
		t2894.phds = 0
		t2894.iae = false
		t2894.ha = false
		t2894.smod = "DeepSpiderBite"
		t2894.imxd = 107
		t2894.drl = true
		t2894.nvfb = false
		t2894.aatk = false
		t2894.tag = v195
		t1049["rbxassetid://6428533082"] = t2894
		end
		do
		local t2898 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2567 = table.create(1)
		do
		local t2899 = { _type = v193, name = "1" }
		local t2900 = { Y = 0, X = 0, Z = 0 }
		t2899.hitbox = t2900
		t2899.when = 0
		t2899.ihbc = false
		v2567[1] = t2899
		end
		t2898.actions = v2567
		t2898.ndfb = false
		t2898.nbfb = false
		t2898._id = "rbxassetid://15382135299"
		t2898.mat = 2000
		t2898.rpue = false
		t2898.srpn = false
		t2898.punishable = 0
		t2898.name = "GolemHammer"
		do
		local t2901 = { Y = 0, X = 0, Z = 0 }
		t2898.hitbox = t2901
		end
		t2898.fhb = false
		t2898.imdd = 0
		t2898.duih = false
		t2898.rsd = 0
		t2898.umoa = true
		t2898.ibfc = false
		t2898.bfht = 0.3
		t2898.pfh = false
		t2898.pfht = 0.15
		t2898.after = 0
		t2898.dp = false
		t2898.imb = false
		t2898.phd = false
		t2898.smn = false
		t2898.phds = 0
		t2898.iae = false
		t2898.ha = true
		t2898.smod = "GolemGreathammer"
		t2898.imxd = 96
		t2898.drl = true
		t2898.nvfb = false
		t2898.aatk = false
		t2898.tag = v195
		t1049["rbxassetid://15382135299"] = t2898
		end
		do
		local t2902 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2568 = table.create(1)
		do
		local t2903 = { _type = v193, name = "1" }
		local t2904 = { Y = 60, X = 60, Z = 60 }
		t2903.hitbox = t2904
		t2903.when = 820
		t2903.ihbc = false
		v2568[1] = t2903
		end
		t2902.actions = v2568
		t2902.ndfb = true
		t2902.nbfb = false
		t2902._id = "rbxassetid://96701006735071"
		t2902.mat = 2000
		t2902.rpue = false
		t2902.srpn = false
		t2902.punishable = 0
		t2902.name = "OwlPrimeStomp"
		do
		local t2905 = { Y = 0, X = 0, Z = 0 }
		t2902.hitbox = t2905
		end
		t2902.fhb = false
		t2902.imdd = 0
		t2902.duih = false
		t2902.rsd = 0
		t2902.umoa = false
		t2902.ibfc = false
		t2902.bfht = 0.28
		t2902.pfh = false
		t2902.pfht = 0.15
		t2902.after = 0
		t2902.dp = false
		t2902.imb = false
		t2902.phd = false
		t2902.smn = false
		t2902.phds = 0
		t2902.iae = false
		t2902.ha = true
		t2902.smod = v194
		t2902.imxd = 172
		t2902.drl = true
		t2902.nvfb = false
		t2902.aatk = false
		t2902.tag = v195
		t1049["rbxassetid://96701006735071"] = t2902
		end
		do
		local t2906 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://17108126093",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericRifleRunning"
		}
		do
		local t2907 = { Y = 0, X = 0, Z = 0 }
		t2906.hitbox = t2907
		end
		t2906.fhb = true
		t2906.imdd = 0
		t2906.duih = false
		t2906.rsd = 0
		t2906.umoa = true
		t2906.ibfc = false
		t2906.bfht = 0.3
		t2906.pfh = true
		t2906.pfht = 0.15
		t2906.after = 0
		t2906.dp = false
		t2906.imb = false
		t2906.phd = false
		t2906.smn = false
		t2906.phds = 0
		t2906.iae = false
		t2906.ha = false
		t2906.smod = "WeaponRunningAttackTest"
		t2906.imxd = 72
		t2906.drl = true
		t2906.nvfb = true
		t2906.aatk = false
		t2906.tag = "M1"
		t1049["rbxassetid://17108126093"] = t2906
		end
		do
		local t2908 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2569 = table.create(1)
		do
		local t2909 = { _type = "Dodge", name = "1" }
		local t2910 = { Y = 19, X = 25, Z = 25 }
		t2909.hitbox = t2910
		t2909.when = 550
		t2909.ihbc = false
		v2569[1] = t2909
		end
		t2908.actions = v2569
		t2908.ndfb = false
		t2908.nbfb = false
		t2908._id = "rbxassetid://17758627105"
		t2908.mat = 2000
		t2908.rpue = false
		t2908.srpn = false
		t2908.punishable = 0
		t2908.name = "EmotionWave"
		do
		local t2911 = { Y = 0, X = 0, Z = 0 }
		t2908.hitbox = t2911
		end
		t2908.fhb = false
		t2908.imdd = 0
		t2908.duih = false
		t2908.rsd = 0
		t2908.umoa = false
		t2908.ibfc = false
		t2908.bfht = 0.3
		t2908.pfh = false
		t2908.pfht = 0.15
		t2908.after = 0
		t2908.dp = false
		t2908.imb = false
		t2908.phd = false
		t2908.smn = false
		t2908.phds = 0
		t2908.iae = false
		t2908.ha = false
		t2908.smod = v194
		t2908.imxd = 53
		t2908.drl = true
		t2908.nvfb = false
		t2908.aatk = false
		t2908.tag = "Mantra"
		t1049["rbxassetid://17758627105"] = t2908
		end
		do
		local t2912 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2570 = table.create(3)
		do
		local t2913 = { _type = v193, name = "1" }
		local t2914 = { Y = 32, X = 34, Z = 34 }
		t2913.hitbox = t2914
		t2913.when = 580
		t2913.ihbc = false
		local t2915 = { _type = v193, name = "3" }
		local t2916 = { Y = 42, X = 42, Z = 42 }
		t2915.hitbox = t2916
		t2915.when = 2300
		t2915.ihbc = false
		local t2917 = { _type = v193, name = "2" }
		local t2918 = { Y = 32, X = 34, Z = 34 }
		t2917.hitbox = t2918
		t2917.when = 1390
		t2917.ihbc = false
		v2570[1] = t2913
		end
		v2570[2] = t2915
		v2570[3] = t2917
		t2912.actions = v2570
		t2912.ndfb = false
		t2912.nbfb = false
		t2912._id = "rbxassetid://76066030388144"
		t2912.mat = 2000
		t2912.rpue = false
		t2912.srpn = false
		t2912.punishable = 0
		t2912.name = "RatKingDoubleSlashDash"
		do
		local t2919 = { Y = 0, X = 0, Z = 0 }
		t2912.hitbox = t2919
		end
		t2912.fhb = true
		t2912.imdd = 0
		t2912.duih = false
		t2912.rsd = 0
		t2912.umoa = true
		t2912.ibfc = false
		t2912.bfht = 0.3
		t2912.pfh = false
		t2912.pfht = 0.15
		t2912.after = 0
		t2912.dp = false
		t2912.imb = false
		t2912.phd = false
		t2912.smn = false
		t2912.phds = 0
		t2912.iae = false
		t2912.ha = true
		t2912.smod = "RatKingSlashDash"
		t2912.imxd = 118
		t2912.drl = true
		t2912.nvfb = false
		t2912.aatk = false
		t2912.tag = v195
		t1049["rbxassetid://76066030388144"] = t2912
		end
		do
		local t2920 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2571 = table.create(1)
		do
		local t2921 = { _type = v193, name = "1" }
		local t2922 = { Y = 11, X = 14, Z = 16 }
		t2921.hitbox = t2922
		t2921.when = 380
		t2921.ihbc = false
		v2571[1] = t2921
		end
		t2920.actions = v2571
		t2920.ndfb = false
		t2920.nbfb = false
		t2920._id = "rbxassetid://18939487172"
		t2920.mat = 2000
		t2920.rpue = false
		t2920.srpn = false
		t2920.punishable = 0
		t2920.name = "PalmStrike"
		do
		local t2923 = { Y = 0, X = 0, Z = 0 }
		t2920.hitbox = t2923
		end
		t2920.fhb = true
		t2920.imdd = 0
		t2920.duih = false
		t2920.rsd = 0
		t2920.umoa = false
		t2920.ibfc = false
		t2920.bfht = 0.3
		t2920.pfh = false
		t2920.pfht = 0.15
		t2920.after = 0
		t2920.dp = false
		t2920.imb = false
		t2920.phd = false
		t2920.smn = false
		t2920.phds = 0
		t2920.iae = false
		t2920.ha = false
		t2920.smod = v194
		t2920.imxd = 75
		t2920.drl = true
		t2920.nvfb = false
		t2920.aatk = false
		t2920.tag = "Mantra"
		t1049["rbxassetid://18939487172"] = t2920
		end
		do
		local t2924 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2572 = table.create(1)
		do
		local t2925 = { _type = v193, name = "1" }
		local t2926 = { Y = 16, X = 16, Z = 16 }
		t2925.hitbox = t2926
		t2925.when = 533
		t2925.ihbc = false
		v2572[1] = t2925
		end
		t2924.actions = v2572
		t2924.ndfb = false
		t2924.nbfb = false
		t2924._id = "rbxassetid://7627558238"
		t2924.mat = 2000
		t2924.rpue = false
		t2924.srpn = false
		t2924.punishable = 0
		t2924.name = "2_GenericSpear2"
		do
		local t2927 = { Y = 0, X = 0, Z = 0 }
		t2924.hitbox = t2927
		end
		t2924.fhb = false
		t2924.imdd = 0
		t2924.duih = false
		t2924.rsd = 0
		t2924.umoa = true
		t2924.ibfc = false
		t2924.bfht = 0.3
		t2924.pfh = true
		t2924.pfht = 0.5
		t2924.after = 0
		t2924.dp = false
		t2924.imb = false
		t2924.phd = false
		t2924.smn = false
		t2924.phds = 0.6
		t2924.iae = false
		t2924.ha = false
		t2924.smod = "WeaponTest"
		t2924.imxd = 72
		t2924.drl = true
		t2924.nvfb = true
		t2924.aatk = false
		t2924.tag = "M1"
		t1049["rbxassetid://7627558238"] = t2924
		end
		do
		local t2928 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2573 = table.create(1)
		do
		local t2929 = { _type = v193, name = "1" }
		local t2930 = { Y = 14, X = 18, Z = 31 }
		t2929.hitbox = t2930
		t2929.when = 320
		t2929.ihbc = false
		v2573[1] = t2929
		end
		t2928.actions = v2573
		t2928.ndfb = false
		t2928.nbfb = false
		t2928._id = "rbxassetid://9366093103"
		t2928.mat = 2000
		t2928.rpue = false
		t2928.srpn = false
		t2928.punishable = 0
		t2928.name = "ShadeBringerSpring"
		do
		local t2931 = { Y = 0, X = 0, Z = 0 }
		t2928.hitbox = t2931
		end
		t2928.fhb = true
		t2928.imdd = 0
		t2928.duih = false
		t2928.rsd = 0
		t2928.umoa = false
		t2928.ibfc = false
		t2928.bfht = 0.3
		t2928.pfh = false
		t2928.pfht = 0.15
		t2928.after = 0
		t2928.dp = false
		t2928.imb = false
		t2928.phd = false
		t2928.smn = false
		t2928.phds = 0
		t2928.iae = false
		t2928.ha = false
		t2928.smod = v194
		t2928.imxd = 53
		t2928.drl = true
		t2928.nvfb = false
		t2928.aatk = false
		t2928.tag = "Mantra"
		t1049["rbxassetid://9366093103"] = t2928
		end
		do
		local t2932 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2574 = table.create(1)
		do
		local t2933 = { _type = v193, name = "1" }
		local t2934 = { Y = 11, X = 16, Z = 28 }
		t2933.hitbox = t2934
		t2933.when = 450
		t2933.ihbc = false
		v2574[1] = t2933
		end
		t2932.actions = v2574
		t2932.ndfb = false
		t2932.nbfb = false
		t2932._id = "rbxassetid://10357806593"
		t2932.mat = 1200
		t2932.rpue = false
		t2932.srpn = false
		t2932.punishable = 0
		t2932.name = "WindKick"
		do
		local t2935 = { Y = 0, X = 0, Z = 0 }
		t2932.hitbox = t2935
		end
		t2932.fhb = true
		t2932.imdd = 0
		t2932.duih = false
		t2932.rsd = 0
		t2932.umoa = true
		t2932.ibfc = false
		t2932.bfht = 0.3
		t2932.pfh = false
		t2932.pfht = 0.15
		t2932.after = 0
		t2932.dp = false
		t2932.imb = false
		t2932.phd = false
		t2932.smn = false
		t2932.phds = 0
		t2932.iae = true
		t2932.ha = false
		t2932.smod = "TornadoKick"
		t2932.imxd = 150
		t2932.drl = true
		t2932.nvfb = false
		t2932.aatk = false
		t2932.tag = "Mantra"
		t1049["rbxassetid://10357806593"] = t2932
		end
		do
		local t2936 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2575 = table.create(1)
		do
		local t2937 = { _type = v193, name = "Release" }
		local t2938 = { Y = 300, X = 300, Z = 300 }
		t2937.hitbox = t2938
		t2937.when = 1000
		t2937.ihbc = false
		v2575[1] = t2937
		end
		t2936.actions = v2575
		t2936.ndfb = false
		t2936.nbfb = false
		t2936._id = "rbxassetid://14531935090"
		t2936.mat = 2000
		t2936.rpue = false
		t2936.srpn = false
		t2936.punishable = 0
		t2936.name = "ChaserSlam"
		do
		local t2939 = { Y = 0, X = 0, Z = 0 }
		t2936.hitbox = t2939
		end
		t2936.fhb = false
		t2936.imdd = 0
		t2936.duih = false
		t2936.rsd = 0
		t2936.umoa = true
		t2936.ibfc = false
		t2936.bfht = 0.3
		t2936.pfh = false
		t2936.pfht = 0.15
		t2936.after = 0
		t2936.dp = false
		t2936.imb = false
		t2936.phd = false
		t2936.smn = false
		t2936.phds = 0
		t2936.iae = false
		t2936.ha = false
		t2936.smod = "ChaserSlam"
		t2936.imxd = 204
		t2936.drl = true
		t2936.nvfb = false
		t2936.aatk = false
		t2936.tag = v195
		t1049["rbxassetid://14531935090"] = t2936
		end
		do
		local t2940 = {
			rpd = 0,
			hso = -5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://106333512017575",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "StaffFlourish"
		}
		do
		local t2941 = { Y = 0, X = 0, Z = 0 }
		t2940.hitbox = t2941
		end
		t2940.fhb = false
		t2940.imdd = 0
		t2940.duih = false
		t2940.rsd = 0
		t2940.umoa = true
		t2940.ibfc = false
		t2940.bfht = 0.6
		t2940.pfh = true
		t2940.pfht = 0.2500000298023224
		t2940.after = 0
		t2940.dp = false
		t2940.imb = false
		t2940.phd = false
		t2940.smn = false
		t2940.phds = 0.6
		t2940.iae = true
		t2940.ha = false
		t2940.smod = "WeaponFlourishTest"
		t2940.imxd = 72
		t2940.drl = true
		t2940.nvfb = true
		t2940.aatk = false
		t2940.tag = "M1"
		t1049["rbxassetid://106333512017575"] = t2940
		end
		do
		local t2942 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2576 = table.create(1)
		do
		local t2943 = { _type = v193, name = "1" }
		local t2944 = { Y = 12, X = 12, Z = 15 }
		t2943.hitbox = t2944
		t2943.when = 500
		t2943.ihbc = false
		v2576[1] = t2943
		end
		t2942.actions = v2576
		t2942.ndfb = false
		t2942.nbfb = true
		t2942._id = "rbxassetid://83123470732503"
		t2942.mat = 2000
		t2942.rpue = false
		t2942.srpn = false
		t2942.punishable = 0
		t2942.name = "NightAxeCrit"
		do
		local t2945 = { Y = 0, X = 0, Z = 0 }
		t2942.hitbox = t2945
		end
		t2942.fhb = true
		t2942.imdd = 0
		t2942.duih = false
		t2942.rsd = 0
		t2942.umoa = false
		t2942.ibfc = false
		t2942.bfht = 0
		t2942.pfh = false
		t2942.pfht = 0.15
		t2942.after = 0
		t2942.dp = false
		t2942.imb = false
		t2942.phd = false
		t2942.smn = false
		t2942.phds = 0
		t2942.iae = false
		t2942.ha = true
		t2942.smod = v194
		t2942.imxd = 53
		t2942.drl = true
		t2942.nvfb = false
		t2942.aatk = false
		t2942.tag = "Critical"
		t1049["rbxassetid://83123470732503"] = t2942
		end
		do
		local t2946 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2577 = table.create(1)
		do
		local t2947 = { _type = v193, name = "1" }
		local t2948 = { Y = 13, X = 19, Z = 16 }
		t2947.hitbox = t2948
		t2947.when = 400
		t2947.ihbc = false
		v2577[1] = t2947
		end
		t2946.actions = v2577
		t2946.ndfb = false
		t2946.nbfb = false
		t2946._id = "rbxassetid://9832724876"
		t2946.mat = 2000
		t2946.rpue = false
		t2946.srpn = false
		t2946.punishable = 0
		t2946.name = "RailbladeM1_2"
		do
		local t2949 = { Y = 0, X = 0, Z = 0 }
		t2946.hitbox = t2949
		end
		t2946.fhb = false
		t2946.imdd = 0
		t2946.duih = false
		t2946.rsd = 0
		t2946.umoa = true
		t2946.ibfc = false
		t2946.bfht = 0.3
		t2946.pfh = true
		t2946.pfht = 0.5000000596046448
		t2946.after = 0
		t2946.dp = false
		t2946.imb = false
		t2946.phd = false
		t2946.smn = false
		t2946.phds = 0.6
		t2946.iae = false
		t2946.ha = false
		t2946.smod = "WeaponTest"
		t2946.imxd = 72
		t2946.drl = true
		t2946.nvfb = true
		t2946.aatk = false
		t2946.tag = "M1"
		t1049["rbxassetid://9832724876"] = t2946
		end
		do
		local t2950 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2578 = table.create(1)
		do
		local t2951 = { _type = v193, name = "1" }
		local t2952 = { Y = 21, X = 14, Z = 11 }
		t2951.hitbox = t2952
		t2951.when = 800
		t2951.ihbc = false
		v2578[1] = t2951
		end
		t2950.actions = v2578
		t2950.ndfb = false
		t2950.nbfb = false
		t2950._id = "rbxassetid://9681905891"
		t2950.mat = 2000
		t2950.rpue = false
		t2950.srpn = false
		t2950.punishable = 0
		t2950.name = "BoneBoyRushWindup"
		do
		local t2953 = { Y = 20, X = 20, Z = 20 }
		t2950.hitbox = t2953
		end
		t2950.fhb = true
		t2950.imdd = 0
		t2950.duih = false
		t2950.rsd = 0
		t2950.umoa = false
		t2950.ibfc = false
		t2950.bfht = 0.3
		t2950.pfh = false
		t2950.pfht = 0.15
		t2950.after = 0
		t2950.dp = false
		t2950.imb = false
		t2950.phd = false
		t2950.smn = false
		t2950.phds = 0
		t2950.iae = false
		t2950.ha = true
		t2950.smod = "BoneBoyRun"
		t2950.imxd = 129
		t2950.drl = true
		t2950.nvfb = false
		t2950.aatk = false
		t2950.tag = v195
		t1049["rbxassetid://9681905891"] = t2950
		end
		do
		local t2954 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://121199564710724",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "RockmallerCritAerial"
		}
		do
		local t2955 = { Y = 0, X = 0, Z = 0 }
		t2954.hitbox = t2955
		end
		t2954.fhb = true
		t2954.imdd = 0
		t2954.duih = false
		t2954.rsd = 0
		t2954.umoa = true
		t2954.ibfc = false
		t2954.bfht = 0.3
		t2954.pfh = false
		t2954.pfht = 0.15
		t2954.after = 0
		t2954.dp = false
		t2954.imb = false
		t2954.phd = false
		t2954.smn = false
		t2954.phds = 0
		t2954.iae = false
		t2954.ha = true
		t2954.smod = "RockmallerAerial"
		t2954.imxd = 140
		t2954.drl = true
		t2954.nvfb = false
		t2954.aatk = false
		t2954.tag = "Critical"
		t1049["rbxassetid://121199564710724"] = t2954
		end
		do
		local t2956 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2579 = table.create(2)
		do
		local t2957 = { _type = v193, name = "1" }
		local t2958 = { Y = 15, X = 21, Z = 23 }
		t2957.hitbox = t2958
		t2957.when = 300
		t2957.ihbc = false
		local t2959 = { _type = v193, name = "2" }
		local t2960 = { Y = 15, X = 16, Z = 23 }
		t2959.hitbox = t2960
		t2959.when = 600
		t2959.ihbc = false
		v2579[1] = t2957
		end
		v2579[2] = t2959
		t2956.actions = v2579
		t2956.ndfb = false
		t2956.nbfb = false
		t2956._id = "rbxassetid://15881820093"
		t2956.mat = 2000
		t2956.rpue = false
		t2956.srpn = false
		t2956.punishable = 0
		t2956.name = "FlashfireSweep"
		do
		local t2961 = { Y = 15, X = 15, Z = 29 }
		t2956.hitbox = t2961
		end
		t2956.fhb = false
		t2956.imdd = 0
		t2956.duih = false
		t2956.rsd = 0
		t2956.umoa = false
		t2956.ibfc = false
		t2956.bfht = 0.3
		t2956.pfh = false
		t2956.pfht = 0.15
		t2956.after = 0
		t2956.dp = false
		t2956.imb = false
		t2956.phd = false
		t2956.smn = false
		t2956.phds = 0
		t2956.iae = false
		t2956.ha = false
		t2956.smod = v194
		t2956.imxd = 53
		t2956.drl = true
		t2956.nvfb = false
		t2956.aatk = false
		t2956.tag = "Mantra"
		t1049["rbxassetid://15881820093"] = t2956
		end
		do
		local t2962 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2580 = table.create(1)
		do
		local t2963 = { _type = v193, name = "Lololololo" }
		local t2964 = { Y = 51, X = 50, Z = 50 }
		t2963.hitbox = t2964
		t2963.when = 550
		t2963.ihbc = false
		v2580[1] = t2963
		end
		t2962.actions = v2580
		t2962.ndfb = false
		t2962.nbfb = false
		t2962._id = "rbxassetid://5750296638"
		t2962.mat = 2000
		t2962.rpue = false
		t2962.srpn = false
		t2962.punishable = 0
		t2962.name = "LightningChoke"
		do
		local t2965 = { Y = 0, X = 0, Z = 0 }
		t2962.hitbox = t2965
		end
		t2962.fhb = true
		t2962.imdd = 0
		t2962.duih = false
		t2962.rsd = 0
		t2962.umoa = false
		t2962.ibfc = false
		t2962.bfht = 0.3
		t2962.pfh = false
		t2962.pfht = 0.15
		t2962.after = 0
		t2962.dp = false
		t2962.imb = false
		t2962.phd = false
		t2962.smn = false
		t2962.phds = 0
		t2962.iae = false
		t2962.ha = false
		t2962.smod = "LightningImpact"
		t2962.imxd = 107
		t2962.drl = true
		t2962.nvfb = false
		t2962.aatk = false
		t2962.tag = "Mantra"
		t1049["rbxassetid://5750296638"] = t2962
		end
		do
		local t2966 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2581 = table.create(1)
		do
		local t2967 = { _type = v193, name = "1" }
		local t2968 = { Y = 26, X = 27, Z = 27 }
		t2967.hitbox = t2968
		t2967.when = 550
		t2967.ihbc = false
		v2581[1] = t2967
		end
		t2966.actions = v2581
		t2966.ndfb = false
		t2966.nbfb = true
		t2966._id = "rbxassetid://13989464729"
		t2966.mat = 2000
		t2966.rpue = false
		t2966.srpn = false
		t2966.punishable = 0
		t2966.name = "GransudaCrit"
		do
		local t2969 = { Y = 18, X = 17, Z = 17 }
		t2966.hitbox = t2969
		end
		t2966.fhb = false
		t2966.imdd = 0
		t2966.duih = true
		t2966.rsd = 0
		t2966.umoa = false
		t2966.ibfc = false
		t2966.bfht = 0
		t2966.pfh = false
		t2966.pfht = 0.15
		t2966.after = 0
		t2966.dp = false
		t2966.imb = false
		t2966.phd = false
		t2966.smn = false
		t2966.phds = 0
		t2966.iae = false
		t2966.ha = true
		t2966.smod = v194
		t2966.imxd = 70
		t2966.drl = true
		t2966.nvfb = false
		t2966.aatk = false
		t2966.tag = "Critical"
		t1049["rbxassetid://13989464729"] = t2966
		end
		do
		local t2970 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2582 = table.create(2)
		do
		local t2971 = { _type = v193, name = "1" }
		local t2972 = { Y = 16, X = 16, Z = 21 }
		t2971.hitbox = t2972
		t2971.when = 450
		t2971.ihbc = false
		local t2973 = { _type = v193, name = "2" }
		local t2974 = { Y = 16, X = 16, Z = 21 }
		t2973.hitbox = t2974
		t2973.when = 1250
		t2973.ihbc = false
		v2582[1] = t2971
		end
		v2582[2] = t2973
		t2970.actions = v2582
		t2970.ndfb = false
		t2970.nbfb = false
		t2970._id = "rbxassetid://10413822826"
		t2970.mat = 2000
		t2970.rpue = false
		t2970.srpn = false
		t2970.punishable = 0
		t2970.name = "IceGuyCombo"
		do
		local t2975 = { Y = 0, X = 0, Z = 0 }
		t2970.hitbox = t2975
		end
		t2970.fhb = true
		t2970.imdd = 0
		t2970.duih = false
		t2970.rsd = 0
		t2970.umoa = false
		t2970.ibfc = false
		t2970.bfht = 0.3
		t2970.pfh = false
		t2970.pfht = 0.15
		t2970.after = 0
		t2970.dp = false
		t2970.imb = false
		t2970.phd = false
		t2970.smn = false
		t2970.phds = 0
		t2970.iae = false
		t2970.ha = true
		t2970.smod = v194
		t2970.imxd = 86
		t2970.drl = true
		t2970.nvfb = false
		t2970.aatk = false
		t2970.tag = v195
		t1049["rbxassetid://10413822826"] = t2970
		end
		do
		local t2976 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2583 = table.create(1)
		do
		local t2977 = { _type = v193, name = "1" }
		local t2978 = { Y = 40, X = 40, Z = 40 }
		t2977.hitbox = t2978
		t2977.when = 50
		t2977.ihbc = false
		v2583[1] = t2977
		end
		t2976.actions = v2583
		t2976.ndfb = false
		t2976.nbfb = false
		t2976._id = "rbxassetid://15789927733"
		t2976.mat = 2000
		t2976.rpue = false
		t2976.srpn = false
		t2976.punishable = 0
		t2976.name = "TempestBlitz"
		do
		local t2979 = { Y = 50, X = 65, Z = 65 }
		t2976.hitbox = t2979
		end
		t2976.fhb = false
		t2976.imdd = 0
		t2976.duih = true
		t2976.rsd = 0
		t2976.umoa = true
		t2976.ibfc = false
		t2976.bfht = 0.3
		t2976.pfh = false
		t2976.pfht = 0.15
		t2976.after = 0
		t2976.dp = false
		t2976.imb = false
		t2976.phd = false
		t2976.smn = false
		t2976.phds = 0
		t2976.iae = false
		t2976.ha = false
		t2976.smod = "Blitz"
		t2976.imxd = 86
		t2976.drl = true
		t2976.nvfb = false
		t2976.aatk = false
		t2976.tag = "Mantra"
		t1049["rbxassetid://15789927733"] = t2976
		end
		do
		local t2980 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2584 = table.create(1)
		do
		local t2981 = { _type = v193, name = "1" }
		local t2982 = { Y = 16, X = 16, Z = 16 }
		t2981.hitbox = t2982
		t2981.when = 533
		t2981.ihbc = false
		v2584[1] = t2981
		end
		t2980.actions = v2584
		t2980.ndfb = false
		t2980.nbfb = false
		t2980._id = "rbxassetid://114108670383026"
		t2980.mat = 2000
		t2980.rpue = false
		t2980.srpn = false
		t2980.punishable = 0
		t2980.name = "1_GenericTwinblade3"
		do
		local t2983 = { Y = 0, X = 0, Z = 0 }
		t2980.hitbox = t2983
		end
		t2980.fhb = false
		t2980.imdd = 0
		t2980.duih = false
		t2980.rsd = 0
		t2980.umoa = true
		t2980.ibfc = false
		t2980.bfht = 0.3
		t2980.pfh = true
		t2980.pfht = 0.5000000596046448
		t2980.after = 0
		t2980.dp = false
		t2980.imb = false
		t2980.phd = false
		t2980.smn = false
		t2980.phds = 0.6
		t2980.iae = false
		t2980.ha = false
		t2980.smod = "WeaponTest"
		t2980.imxd = 72
		t2980.drl = true
		t2980.nvfb = true
		t2980.aatk = false
		t2980.tag = "M1"
		t1049["rbxassetid://114108670383026"] = t2980
		end
		do
		local t2984 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2585 = table.create(2)
		do
		local t2985 = { _type = v193, name = "1" }
		local t2986 = { Y = 28, X = 28, Z = 40 }
		t2985.hitbox = t2986
		t2985.when = 1450
		t2985.ihbc = false
		local t2987 = { _type = v193, name = "2" }
		local t2988 = { Y = 28, X = 28, Z = 40 }
		t2987.hitbox = t2988
		t2987.when = 1750
		t2987.ihbc = false
		v2585[1] = t2985
		end
		v2585[2] = t2987
		t2984.actions = v2585
		t2984.ndfb = false
		t2984.nbfb = false
		t2984._id = "rbxassetid://16214012662"
		t2984.mat = 2000
		t2984.rpue = false
		t2984.srpn = false
		t2984.punishable = 0
		t2984.name = "SkyshatterKick"
		do
		local t2989 = { Y = 0, X = 0, Z = 0 }
		t2984.hitbox = t2989
		end
		t2984.fhb = true
		t2984.imdd = 0
		t2984.duih = false
		t2984.rsd = 0
		t2984.umoa = false
		t2984.ibfc = false
		t2984.bfht = 0.3
		t2984.pfh = false
		t2984.pfht = 0.15
		t2984.after = 0
		t2984.dp = false
		t2984.imb = false
		t2984.phd = false
		t2984.smn = false
		t2984.phds = 0
		t2984.iae = false
		t2984.ha = false
		t2984.smod = v194
		t2984.imxd = 161
		t2984.drl = true
		t2984.nvfb = false
		t2984.aatk = false
		t2984.tag = "Mantra"
		t1049["rbxassetid://16214012662"] = t2984
		end
		do
		local t2990 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://5827423063",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "2_GenericSpearRunning"
		}
		do
		local t2991 = { Y = 0, X = 0, Z = 0 }
		t2990.hitbox = t2991
		end
		t2990.fhb = true
		t2990.imdd = 0
		t2990.duih = false
		t2990.rsd = 0
		t2990.umoa = true
		t2990.ibfc = false
		t2990.bfht = 0.3
		t2990.pfh = true
		t2990.pfht = 0.15
		t2990.after = 0
		t2990.dp = false
		t2990.imb = false
		t2990.phd = false
		t2990.smn = false
		t2990.phds = 0
		t2990.iae = false
		t2990.ha = false
		t2990.smod = "WeaponRunningAttackTest"
		t2990.imxd = 72
		t2990.drl = true
		t2990.nvfb = true
		t2990.aatk = false
		t2990.tag = "M1"
		t1049["rbxassetid://5827423063"] = t2990
		end
		do
		local t2992 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2586 = table.create(1)
		do
		local t2993 = { _type = "Dodge", name = "1" }
		local t2994 = { Y = 29, X = 28, Z = 60 }
		t2993.hitbox = t2994
		t2993.when = 740
		t2993.ihbc = false
		v2586[1] = t2993
		end
		t2992.actions = v2586
		t2992.ndfb = false
		t2992.nbfb = false
		t2992._id = "rbxassetid://93803643628347"
		t2992.mat = 2000
		t2992.rpue = false
		t2992.srpn = false
		t2992.punishable = 0
		t2992.name = "TitusLariat"
		do
		local t2995 = { Y = 0, X = 0, Z = 0 }
		t2992.hitbox = t2995
		end
		t2992.fhb = true
		t2992.imdd = 0
		t2992.duih = false
		t2992.rsd = 0
		t2992.umoa = true
		t2992.ibfc = false
		t2992.bfht = 0.3
		t2992.pfh = true
		t2992.pfht = 0.15
		t2992.after = 0
		t2992.dp = false
		t2992.imb = false
		t2992.phd = false
		t2992.smn = false
		t2992.phds = 0
		t2992.iae = false
		t2992.ha = true
		t2992.smod = "TitusDrive"
		t2992.imxd = 204
		t2992.drl = true
		t2992.nvfb = false
		t2992.aatk = false
		t2992.tag = v195
		t1049["rbxassetid://93803643628347"] = t2992
		end
		do
		local t2996 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2587 = table.create(1)
		do
		local t2997 = { _type = v193, name = "1" }
		local t2998 = { Y = 11, X = 11, Z = 15 }
		t2997.hitbox = t2998
		t2997.when = 150
		t2997.ihbc = false
		v2587[1] = t2997
		end
		t2996.actions = v2587
		t2996.ndfb = false
		t2996.nbfb = true
		t2996._id = "rbxassetid://8095869307"
		t2996.mat = 2000
		t2996.rpue = false
		t2996.srpn = false
		t2996.punishable = 0
		t2996.name = "SerpentCrit2"
		do
		local t2999 = { Y = 0, X = 0, Z = 0 }
		t2996.hitbox = t2999
		end
		t2996.fhb = false
		t2996.imdd = 0
		t2996.duih = false
		t2996.rsd = 0
		t2996.umoa = false
		t2996.ibfc = false
		t2996.bfht = 0.3
		t2996.pfh = false
		t2996.pfht = 0.15
		t2996.after = 0
		t2996.dp = false
		t2996.imb = false
		t2996.phd = false
		t2996.smn = false
		t2996.phds = 0
		t2996.iae = true
		t2996.ha = true
		t2996.smod = v194
		t2996.imxd = 64
		t2996.drl = true
		t2996.nvfb = false
		t2996.aatk = false
		t2996.tag = "Critical"
		t1049["rbxassetid://8095869307"] = t2996
		end
		do
		local t3000 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2588 = table.create(1)
		do
		local t3001 = { _type = v193, name = "1" }
		local t3002 = { Y = 25, X = 25, Z = 85 }
		t3001.hitbox = t3002
		t3001.when = 550
		t3001.ihbc = false
		v2588[1] = t3001
		end
		t3000.actions = v2588
		t3000.ndfb = false
		t3000.nbfb = false
		t3000._id = "rbxassetid://11219902982"
		t3000.mat = 2000
		t3000.rpue = false
		t3000.srpn = false
		t3000.punishable = 0
		t3000.name = "DreadBreath"
		do
		local t3003 = { Y = 25, X = 20, Z = 85 }
		t3000.hitbox = t3003
		end
		t3000.fhb = true
		t3000.imdd = 0
		t3000.duih = true
		t3000.rsd = 0
		t3000.umoa = true
		t3000.ibfc = false
		t3000.bfht = 0.3
		t3000.pfh = false
		t3000.pfht = 0.15
		t3000.after = 0
		t3000.dp = false
		t3000.imb = false
		t3000.phd = false
		t3000.smn = false
		t3000.phds = 0
		t3000.iae = false
		t3000.ha = false
		t3000.smod = "DreadBreath"
		t3000.imxd = 172
		t3000.drl = true
		t3000.nvfb = false
		t3000.aatk = false
		t3000.tag = "Mantra"
		t1049["rbxassetid://11219902982"] = t3000
		end
		do
		local t3004 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2589 = table.create(1)
		do
		local t3005 = { _type = v193, name = "1" }
		local t3006 = { Y = 62, X = 62, Z = 75 }
		t3005.hitbox = t3006
		t3005.when = 350
		t3005.ihbc = false
		v2589[1] = t3005
		end
		t3004.actions = v2589
		t3004.ndfb = false
		t3004.nbfb = false
		t3004._id = "rbxassetid://13253662736"
		t3004.mat = 2000
		t3004.rpue = false
		t3004.srpn = false
		t3004.punishable = 0
		t3004.name = "NeedleBarrage"
		do
		local t3007 = { Y = 0, X = 0, Z = 0 }
		t3004.hitbox = t3007
		end
		t3004.fhb = false
		t3004.imdd = 0
		t3004.duih = false
		t3004.rsd = 0
		t3004.umoa = true
		t3004.ibfc = false
		t3004.bfht = 0.3
		t3004.pfh = false
		t3004.pfht = 0.15
		t3004.after = 0
		t3004.dp = false
		t3004.imb = false
		t3004.phd = false
		t3004.smn = false
		t3004.phds = 0
		t3004.iae = false
		t3004.ha = false
		t3004.smod = "NeedleBarrage"
		t3004.imxd = 193
		t3004.drl = true
		t3004.nvfb = false
		t3004.aatk = false
		t3004.tag = "Mantra"
		t1049["rbxassetid://13253662736"] = t3004
		end
		do
		local t3008 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2590 = table.create(2)
		do
		local t3009 = { _type = v193, name = "Release" }
		local t3010 = { Y = 69, X = 21, Z = 29 }
		t3009.hitbox = t3010
		t3009.when = 450
		t3009.ihbc = false
		local t3011 = { _type = v193, name = "2" }
		local t3012 = { Y = 69, X = 21, Z = 29 }
		t3011.hitbox = t3012
		t3011.when = 950
		t3011.ihbc = false
		v2590[1] = t3009
		end
		v2590[2] = t3011
		t3008.actions = v2590
		t3008.ndfb = false
		t3008.nbfb = false
		t3008._id = "rbxassetid://5121733951"
		t3008.mat = 2000
		t3008.rpue = false
		t3008.srpn = false
		t3008.punishable = 0
		t3008.name = "DoubleSharkoSwipe"
		do
		local t3013 = { Y = 0, X = 0, Z = 0 }
		t3008.hitbox = t3013
		end
		t3008.fhb = true
		t3008.imdd = 0
		t3008.duih = false
		t3008.rsd = 0
		t3008.umoa = false
		t3008.ibfc = false
		t3008.bfht = 0.3
		t3008.pfh = false
		t3008.pfht = 0.15
		t3008.after = 0
		t3008.dp = false
		t3008.imb = false
		t3008.phd = false
		t3008.smn = false
		t3008.phds = 0
		t3008.iae = false
		t3008.ha = true
		t3008.smod = v194
		t3008.imxd = 86
		t3008.drl = true
		t3008.nvfb = false
		t3008.aatk = false
		t3008.tag = v195
		t1049["rbxassetid://5121733951"] = t3008
		end
		do
		local t3014 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8249177669",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericRapier2"
		}
		do
		local t3015 = { Y = 0, X = 0, Z = 0 }
		t3014.hitbox = t3015
		end
		t3014.fhb = false
		t3014.imdd = 0
		t3014.duih = false
		t3014.rsd = 0
		t3014.umoa = true
		t3014.ibfc = false
		t3014.bfht = 0.3
		t3014.pfh = true
		t3014.pfht = 0.25
		t3014.after = 0
		t3014.dp = false
		t3014.imb = false
		t3014.phd = true
		t3014.smn = false
		t3014.phds = 0.6
		t3014.iae = false
		t3014.ha = false
		t3014.smod = "WeaponTest"
		t3014.imxd = 72
		t3014.drl = true
		t3014.nvfb = true
		t3014.aatk = false
		t3014.tag = "M1"
		t1049["rbxassetid://8249177669"] = t3014
		end
		do
		local t3016 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2591 = table.create(4)
		do
		local t3017 = { _type = v193, name = "1" }
		local t3018 = { Y = 15, X = 10, Z = 15 }
		t3017.hitbox = t3018
		t3017.when = 900
		t3017.ihbc = false
		local t3019 = { _type = v193, name = "4" }
		local t3020 = { Y = 15, X = 10, Z = 15 }
		t3019.hitbox = t3020
		t3019.when = 2400
		t3019.ihbc = false
		local t3021 = { _type = v193, name = "3" }
		local t3022 = { Y = 15, X = 10, Z = 15 }
		t3021.hitbox = t3022
		t3021.when = 2000
		t3021.ihbc = false
		local t3023 = { _type = v193, name = "2" }
		local t3024 = { Y = 15, X = 10, Z = 15 }
		t3023.hitbox = t3024
		t3023.when = 1500
		t3023.ihbc = false
		v2591[1] = t3017
		end
		v2591[2] = t3019
		v2591[3] = t3021
		v2591[4] = t3023
		t3016.actions = v2591
		t3016.ndfb = false
		t3016.nbfb = false
		t3016._id = "rbxassetid://9422278968"
		t3016.mat = 2000
		t3016.rpue = false
		t3016.srpn = false
		t3016.punishable = 0
		t3016.name = "CarbuncleFlail"
		do
		local t3025 = { Y = 0, X = 0, Z = 0 }
		t3016.hitbox = t3025
		end
		t3016.fhb = true
		t3016.imdd = 0
		t3016.duih = false
		t3016.rsd = 0
		t3016.umoa = false
		t3016.ibfc = false
		t3016.bfht = 0.3
		t3016.pfh = true
		t3016.pfht = 0.15
		t3016.after = 0
		t3016.dp = false
		t3016.imb = false
		t3016.phd = false
		t3016.smn = false
		t3016.phds = 0
		t3016.iae = false
		t3016.ha = true
		t3016.smod = v194
		t3016.imxd = 53
		t3016.drl = true
		t3016.nvfb = false
		t3016.aatk = false
		t3016.tag = v195
		t1049["rbxassetid://9422278968"] = t3016
		end
		do
		local t3026 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2592 = table.create(1)
		do
		local t3027 = { _type = v193, name = "1" }
		local t3028 = { Y = 20, X = 20, Z = 31 }
		t3027.hitbox = t3028
		t3027.when = 300
		t3027.ihbc = false
		v2592[1] = t3027
		end
		t3026.actions = v2592
		t3026.ndfb = false
		t3026.nbfb = true
		t3026._id = "rbxassetid://95420340174143"
		t3026.mat = 2000
		t3026.rpue = false
		t3026.srpn = false
		t3026.punishable = 0
		t3026.name = "WealnWoeAirCrit"
		do
		local t3029 = { Y = 25, X = 20, Z = 41 }
		t3026.hitbox = t3029
		end
		t3026.fhb = true
		t3026.imdd = 0
		t3026.duih = true
		t3026.rsd = 0
		t3026.umoa = false
		t3026.ibfc = false
		t3026.bfht = 0.3
		t3026.pfh = false
		t3026.pfht = 0.15
		t3026.after = 0
		t3026.dp = false
		t3026.imb = false
		t3026.phd = false
		t3026.smn = false
		t3026.phds = 0
		t3026.iae = false
		t3026.ha = true
		t3026.smod = v194
		t3026.imxd = 64
		t3026.drl = true
		t3026.nvfb = false
		t3026.aatk = false
		t3026.tag = "Critical"
		t1049["rbxassetid://95420340174143"] = t3026
		end
		do
		local t3030 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2593 = table.create(1)
		do
		local t3031 = { _type = v193, name = "1" }
		local t3032 = { Y = 16, X = 16, Z = 16 }
		t3031.hitbox = t3032
		t3031.when = 533
		t3031.ihbc = false
		v2593[1] = t3031
		end
		t3030.actions = v2593
		t3030.ndfb = false
		t3030.nbfb = false
		t3030._id = "rbxassetid://6675698010"
		t3030.mat = 2000
		t3030.rpue = false
		t3030.srpn = false
		t3030.punishable = 0
		t3030.name = "2_GenericGreatsword1"
		do
		local t3033 = { Y = 0, X = 0, Z = 0 }
		t3030.hitbox = t3033
		end
		t3030.fhb = false
		t3030.imdd = 0
		t3030.duih = false
		t3030.rsd = 0
		t3030.umoa = true
		t3030.ibfc = false
		t3030.bfht = 0.3
		t3030.pfh = true
		t3030.pfht = 0.5
		t3030.after = 0
		t3030.dp = false
		t3030.imb = false
		t3030.phd = false
		t3030.smn = false
		t3030.phds = 0.6
		t3030.iae = false
		t3030.ha = false
		t3030.smod = "WeaponTest"
		t3030.imxd = 72
		t3030.drl = true
		t3030.nvfb = true
		t3030.aatk = false
		t3030.tag = "M1"
		t1049["rbxassetid://6675698010"] = t3030
		end
		do
		local t3034 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2594 = table.create(1)
		do
		local t3035 = { _type = v193, name = "Release" }
		local t3036 = { Y = 20, X = 14, Z = 40 }
		t3035.hitbox = t3036
		t3035.when = 450
		t3035.ihbc = false
		v2594[1] = t3035
		end
		t3034.actions = v2594
		t3034.ndfb = false
		t3034.nbfb = true
		t3034._id = "rbxassetid://10904625331"
		t3034.mat = 2000
		t3034.rpue = false
		t3034.srpn = false
		t3034.punishable = 0
		t3034.name = "LightningHb"
		do
		local t3037 = { Y = 0, X = 0, Z = 0 }
		t3034.hitbox = t3037
		end
		t3034.fhb = true
		t3034.imdd = 0
		t3034.duih = false
		t3034.rsd = 0
		t3034.umoa = true
		t3034.ibfc = false
		t3034.bfht = 0.3
		t3034.pfh = false
		t3034.pfht = 0.15
		t3034.after = 0
		t3034.dp = false
		t3034.imb = false
		t3034.phd = false
		t3034.smn = false
		t3034.phds = 0
		t3034.iae = false
		t3034.ha = true
		t3034.smod = "LightningHerCrit"
		t3034.imxd = 183
		t3034.drl = true
		t3034.nvfb = false
		t3034.aatk = false
		t3034.tag = "Critical"
		t1049["rbxassetid://10904625331"] = t3034
		end
		do
		local t3038 = { rpd = 150, hso = 0, ieae = false, iapf = false }
		local v2595 = table.create(1)
		do
		local t3039 = { _type = v193, name = "1" }
		local t3040 = { Y = 14, X = 14, Z = 14 }
		t3039.hitbox = t3040
		t3039.when = 875
		t3039.ihbc = false
		v2595[1] = t3039
		end
		t3038.actions = v2595
		t3038.ndfb = false
		t3038.nbfb = true
		t3038._id = "rbxassetid://10768748584"
		t3038.mat = 1250
		t3038.rpue = false
		t3038.srpn = false
		t3038.punishable = 0
		t3038.name = "EnforcersAxeCrit"
		do
		local t3041 = { Y = 12, X = 18, Z = 18 }
		t3038.hitbox = t3041
		end
		t3038.fhb = false
		t3038.imdd = 0
		t3038.duih = true
		t3038.rsd = 800
		t3038.umoa = false
		t3038.ibfc = false
		t3038.bfht = 0.3
		t3038.pfh = false
		t3038.pfht = 0.15
		t3038.after = 0
		t3038.dp = false
		t3038.imb = false
		t3038.phd = false
		t3038.smn = false
		t3038.phds = 0
		t3038.iae = true
		t3038.ha = true
		t3038.smod = v194
		t3038.imxd = 96
		t3038.drl = true
		t3038.nvfb = false
		t3038.aatk = false
		t3038.tag = "Critical"
		t1049["rbxassetid://10768748584"] = t3038
		end
		do
		local t3042 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9928429385",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericMusket1"
		}
		do
		local t3043 = { Y = 0, X = 0, Z = 0 }
		t3042.hitbox = t3043
		end
		t3042.fhb = false
		t3042.imdd = 0
		t3042.duih = false
		t3042.rsd = 0
		t3042.umoa = true
		t3042.ibfc = false
		t3042.bfht = 0.3
		t3042.pfh = true
		t3042.pfht = 0.5
		t3042.after = 0
		t3042.dp = false
		t3042.imb = false
		t3042.phd = false
		t3042.smn = false
		t3042.phds = 0.6
		t3042.iae = false
		t3042.ha = false
		t3042.smod = "WeaponTest"
		t3042.imxd = 72
		t3042.drl = true
		t3042.nvfb = true
		t3042.aatk = false
		t3042.tag = "M1"
		t1049["rbxassetid://9928429385"] = t3042
		end
		do
		local t3044 = { rpd = 500, hso = 0, ieae = false, iapf = false }
		local v2596 = table.create(1)
		do
		local t3045 = { _type = v193, name = "1" }
		local t3046 = { Y = 50, X = 102, Z = 100 }
		t3045.hitbox = t3046
		t3045.when = 275
		t3045.ihbc = false
		v2596[1] = t3045
		end
		t3044.actions = v2596
		t3044.ndfb = false
		t3044.nbfb = false
		t3044._id = "rbxassetid://76185225375967"
		t3044.mat = 2000
		t3044.rpue = false
		t3044.srpn = false
		t3044.punishable = 0
		t3044.name = "BloodtideRitualStart"
		do
		local t3047 = { Y = 54, X = 56, Z = 54 }
		t3044.hitbox = t3047
		end
		t3044.fhb = false
		t3044.imdd = 0
		t3044.duih = false
		t3044.rsd = 400
		t3044.umoa = false
		t3044.ibfc = false
		t3044.bfht = 0.3
		t3044.pfh = false
		t3044.pfht = 0.15
		t3044.after = 0
		t3044.dp = false
		t3044.imb = false
		t3044.phd = false
		t3044.smn = false
		t3044.phds = 0
		t3044.iae = false
		t3044.ha = false
		t3044.smod = v194
		t3044.imxd = 129
		t3044.drl = true
		t3044.nvfb = false
		t3044.aatk = false
		t3044.tag = "Mantra"
		t1049["rbxassetid://76185225375967"] = t3044
		end
		do
		local t3048 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2597 = table.create(1)
		do
		local t3049 = { _type = v193, name = "1" }
		local t3050 = { Y = 14, X = 18, Z = 15 }
		t3049.hitbox = t3050
		t3049.when = 500
		t3049.ihbc = false
		v2597[1] = t3049
		end
		t3048.actions = v2597
		t3048.ndfb = false
		t3048.nbfb = true
		t3048._id = "rbxassetid://7318254065"
		t3048.mat = 2000
		t3048.rpue = false
		t3048.srpn = false
		t3048.punishable = 0
		t3048.name = "SwordCritical"
		do
		local t3051 = { Y = 0, X = 0, Z = 0 }
		t3048.hitbox = t3051
		end
		t3048.fhb = true
		t3048.imdd = 0
		t3048.duih = false
		t3048.rsd = 0
		t3048.umoa = false
		t3048.ibfc = false
		t3048.bfht = 0.3
		t3048.pfh = true
		t3048.pfht = 0.3
		t3048.after = 0
		t3048.dp = false
		t3048.imb = false
		t3048.phd = true
		t3048.smn = false
		t3048.phds = 1
		t3048.iae = false
		t3048.ha = true
		t3048.smod = "SwordCritical"
		t3048.imxd = 32
		t3048.drl = true
		t3048.nvfb = false
		t3048.aatk = false
		t3048.tag = "Critical"
		t1049["rbxassetid://7318254065"] = t3048
		end
		do
		local t3052 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2598 = table.create(1)
		do
		local t3053 = { _type = v193, name = "1" }
		local t3054 = { Y = 16, X = 16, Z = 16 }
		t3053.hitbox = t3054
		t3053.when = 533
		t3053.ihbc = false
		v2598[1] = t3053
		end
		t3052.actions = v2598
		t3052.ndfb = false
		t3052.nbfb = false
		t3052._id = "rbxassetid://7627049402"
		t3052.mat = 2000
		t3052.rpue = false
		t3052.srpn = false
		t3052.punishable = 0
		t3052.name = "1_GenericSpear2"
		do
		local t3055 = { Y = 0, X = 0, Z = 0 }
		t3052.hitbox = t3055
		end
		t3052.fhb = false
		t3052.imdd = 0
		t3052.duih = false
		t3052.rsd = 0
		t3052.umoa = true
		t3052.ibfc = false
		t3052.bfht = 0.3
		t3052.pfh = true
		t3052.pfht = 0.5000000596046448
		t3052.after = 0
		t3052.dp = false
		t3052.imb = false
		t3052.phd = false
		t3052.smn = false
		t3052.phds = 0.6
		t3052.iae = false
		t3052.ha = false
		t3052.smod = "WeaponTest"
		t3052.imxd = 72
		t3052.drl = true
		t3052.nvfb = true
		t3052.aatk = false
		t3052.tag = "M1"
		t1049["rbxassetid://7627049402"] = t3052
		end
		do
		local t3056 = {
			rpd = 0,
			hso = 10,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://7827886914",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "KatanaCritical"
		}
		do
		local t3057 = { Y = 0, X = 0, Z = 0 }
		t3056.hitbox = t3057
		end
		t3056.fhb = true
		t3056.imdd = 0
		t3056.duih = false
		t3056.rsd = 0
		t3056.umoa = true
		t3056.ibfc = false
		t3056.bfht = 0.3
		t3056.pfh = false
		t3056.pfht = 0.15
		t3056.after = 0
		t3056.dp = false
		t3056.imb = false
		t3056.phd = false
		t3056.smn = false
		t3056.phds = 0
		t3056.iae = false
		t3056.ha = true
		t3056.smod = "KatanaCritical"
		t3056.imxd = 129
		t3056.drl = true
		t3056.nvfb = false
		t3056.aatk = false
		t3056.tag = "Critical"
		t1049["rbxassetid://7827886914"] = t3056
		end
		do
		local t3058 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2599 = table.create(1)
		do
		local t3059 = { _type = v193, name = "1" }
		local t3060 = { Y = 29, X = 33, Z = 33 }
		t3059.hitbox = t3060
		t3059.when = 400
		t3059.ihbc = false
		v2599[1] = t3059
		end
		t3058.actions = v2599
		t3058.ndfb = false
		t3058.nbfb = false
		t3058._id = "rbxassetid://5953326460"
		t3058.mat = 2000
		t3058.rpue = false
		t3058.srpn = false
		t3058.punishable = 0
		t3058.name = "RisingFlameWindup"
		do
		local t3061 = { Y = 25, X = 31, Z = 31 }
		t3058.hitbox = t3061
		end
		t3058.fhb = false
		t3058.imdd = 0
		t3058.duih = false
		t3058.rsd = 0
		t3058.umoa = true
		t3058.ibfc = false
		t3058.bfht = 0.3
		t3058.pfh = false
		t3058.pfht = 0.15
		t3058.after = 0
		t3058.dp = false
		t3058.imb = false
		t3058.phd = false
		t3058.smn = false
		t3058.phds = 0
		t3058.iae = false
		t3058.ha = false
		t3058.smod = "RisingFlame"
		t3058.imxd = 64
		t3058.drl = true
		t3058.nvfb = false
		t3058.aatk = false
		t3058.tag = "Mantra"
		t1049["rbxassetid://5953326460"] = t3058
		end
		do
		local t3062 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2600 = table.create(1)
		do
		local t3063 = { _type = v193, name = "1" }
		local t3064 = { Y = 23, X = 23, Z = 23 }
		t3063.hitbox = t3064
		t3063.when = 0
		t3063.ihbc = false
		v2600[1] = t3063
		end
		t3062.actions = v2600
		t3062.ndfb = false
		t3062.nbfb = false
		t3062._id = "rbxassetid://15302935464"
		t3062.mat = 2000
		t3062.rpue = false
		t3062.srpn = false
		t3062.punishable = 0
		t3062.name = "FlashdrawStrike"
		do
		local t3065 = { Y = 16, X = 23, Z = 25 }
		t3062.hitbox = t3065
		end
		t3062.fhb = false
		t3062.imdd = 0
		t3062.duih = true
		t3062.rsd = 0
		t3062.umoa = false
		t3062.ibfc = false
		t3062.bfht = 0.3
		t3062.pfh = false
		t3062.pfht = 0.15
		t3062.after = 0
		t3062.dp = false
		t3062.imb = false
		t3062.phd = false
		t3062.smn = false
		t3062.phds = 0
		t3062.iae = false
		t3062.ha = false
		t3062.smod = v194
		t3062.imxd = 161
		t3062.drl = true
		t3062.nvfb = false
		t3062.aatk = false
		t3062.tag = "Mantra"
		t1049["rbxassetid://15302935464"] = t3062
		end
		do
		local t3066 = { rpd = 0, hso = 2, ieae = false, iapf = false }
		local v2601 = table.create(1)
		do
		local t3067 = { _type = v193, name = "Release" }
		local t3068 = { Y = 38, X = 40, Z = 40 }
		t3067.hitbox = t3068
		t3067.when = 500
		t3067.ihbc = false
		v2601[1] = t3067
		end
		t3066.actions = v2601
		t3066.ndfb = false
		t3066.nbfb = false
		t3066._id = "rbxassetid://6428514850"
		t3066.mat = 2000
		t3066.rpue = false
		t3066.srpn = false
		t3066.punishable = 0
		t3066.name = "DeepSpiderRightSwing"
		do
		local t3069 = { Y = 0, X = 0, Z = 0 }
		t3066.hitbox = t3069
		end
		t3066.fhb = true
		t3066.imdd = 0
		t3066.duih = false
		t3066.rsd = 0
		t3066.umoa = true
		t3066.ibfc = false
		t3066.bfht = 0.3
		t3066.pfh = false
		t3066.pfht = 0.15
		t3066.after = 0
		t3066.dp = false
		t3066.imb = false
		t3066.phd = false
		t3066.smn = false
		t3066.phds = 0
		t3066.iae = false
		t3066.ha = false
		t3066.smod = "DeepSpiderSwing"
		t3066.imxd = 107
		t3066.drl = true
		t3066.nvfb = false
		t3066.aatk = false
		t3066.tag = v195
		t1049["rbxassetid://6428514850"] = t3066
		end
		do
		local t3070 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://18953687294",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "Decimate"
		}
		do
		local t3071 = { Y = 0, X = 0, Z = 0 }
		t3070.hitbox = t3071
		end
		t3070.fhb = true
		t3070.imdd = 0
		t3070.duih = false
		t3070.rsd = 0
		t3070.umoa = true
		t3070.ibfc = false
		t3070.bfht = 0.3
		t3070.pfh = false
		t3070.pfht = 0.15
		t3070.after = 0
		t3070.dp = false
		t3070.imb = false
		t3070.phd = false
		t3070.smn = false
		t3070.phds = 0
		t3070.iae = true
		t3070.ha = false
		t3070.smod = "Decimate"
		t3070.imxd = 150
		t3070.drl = true
		t3070.nvfb = false
		t3070.aatk = false
		t3070.tag = "Mantra"
		t1049["rbxassetid://18953687294"] = t3070
		end
		do
		local t3072 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8367730650",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericKaritaRunning"
		}
		do
		local t3073 = { Y = 0, X = 0, Z = 0 }
		t3072.hitbox = t3073
		end
		t3072.fhb = true
		t3072.imdd = 0
		t3072.duih = false
		t3072.rsd = 0
		t3072.umoa = true
		t3072.ibfc = false
		t3072.bfht = 0.3
		t3072.pfh = true
		t3072.pfht = 0.15
		t3072.after = 0
		t3072.dp = false
		t3072.imb = false
		t3072.phd = false
		t3072.smn = false
		t3072.phds = 0
		t3072.iae = false
		t3072.ha = false
		t3072.smod = "WeaponRunningAttackTest"
		t3072.imxd = 72
		t3072.drl = true
		t3072.nvfb = true
		t3072.aatk = false
		t3072.tag = "M1"
		t1049["rbxassetid://8367730650"] = t3072
		end
		do
		local t3074 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://18637932235",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "EtherBarrage"
		}
		do
		local t3075 = { Y = 0, X = 0, Z = 0 }
		t3074.hitbox = t3075
		end
		t3074.fhb = true
		t3074.imdd = 0
		t3074.duih = false
		t3074.rsd = 0
		t3074.umoa = true
		t3074.ibfc = false
		t3074.bfht = 0.3
		t3074.pfh = false
		t3074.pfht = 0.15
		t3074.after = 0
		t3074.dp = false
		t3074.imb = false
		t3074.phd = false
		t3074.smn = false
		t3074.phds = 0
		t3074.iae = true
		t3074.ha = false
		t3074.smod = "EtherBarrage"
		t3074.imxd = 204
		t3074.drl = true
		t3074.nvfb = false
		t3074.aatk = false
		t3074.tag = v195
		t1049["rbxassetid://18637932235"] = t3074
		end
		do
		local t3076 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2602 = table.create(1)
		do
		local t3077 = { _type = v193, name = "Release" }
		local t3078 = { Y = 10, X = 14, Z = 12 }
		t3077.hitbox = t3078
		t3077.when = 400
		t3077.ihbc = false
		v2602[1] = t3077
		end
		t3076.actions = v2602
		t3076.ndfb = false
		t3076.nbfb = true
		t3076._id = "rbxassetid://97570885662399"
		t3076.mat = 2000
		t3076.rpue = false
		t3076.srpn = false
		t3076.punishable = 0
		t3076.name = "LegionKataMasteryCrit"
		do
		local t3079 = { Y = 0, X = 0, Z = 0 }
		t3076.hitbox = t3079
		end
		t3076.fhb = true
		t3076.imdd = 0
		t3076.duih = false
		t3076.rsd = 0
		t3076.umoa = false
		t3076.ibfc = false
		t3076.bfht = 0.3
		t3076.pfh = false
		t3076.pfht = 0.15
		t3076.after = 0
		t3076.dp = false
		t3076.imb = false
		t3076.phd = false
		t3076.smn = false
		t3076.phds = 0
		t3076.iae = false
		t3076.ha = true
		t3076.smod = "Flourish"
		t3076.imxd = 129
		t3076.drl = true
		t3076.nvfb = false
		t3076.aatk = false
		t3076.tag = "Critical"
		t1049["rbxassetid://97570885662399"] = t3076
		end
		do
		local t3080 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2603 = table.create(1)
		do
		local t3081 = { _type = v193, name = "1" }
		local t3082 = { Y = 50, X = 50, Z = 50 }
		t3081.hitbox = t3082
		t3081.when = 450
		t3081.ihbc = false
		v2603[1] = t3081
		end
		t3080.actions = v2603
		t3080.ndfb = false
		t3080.nbfb = true
		t3080._id = "rbxassetid://18556305100"
		t3080.mat = 2000
		t3080.rpue = false
		t3080.srpn = false
		t3080.punishable = 0
		t3080.name = "NocturneCritFollowup"
		do
		local t3083 = { Y = 0, X = 0, Z = 0 }
		t3080.hitbox = t3083
		end
		t3080.fhb = false
		t3080.imdd = 0
		t3080.duih = false
		t3080.rsd = 0
		t3080.umoa = false
		t3080.ibfc = false
		t3080.bfht = 0.3
		t3080.pfh = false
		t3080.pfht = 0.15
		t3080.after = 0
		t3080.dp = false
		t3080.imb = false
		t3080.phd = false
		t3080.smn = false
		t3080.phds = 0
		t3080.iae = false
		t3080.ha = true
		t3080.smod = v194
		t3080.imxd = 96
		t3080.drl = true
		t3080.nvfb = false
		t3080.aatk = false
		t3080.tag = "Critical"
		t1049["rbxassetid://18556305100"] = t3080
		end
		do
		local t3084 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2604 = table.create(3)
		do
		local t3085 = { _type = v193, name = "1" }
		local t3086 = { Y = 12, X = 19, Z = 15 }
		t3085.hitbox = t3086
		t3085.when = 2100
		t3085.ihbc = false
		local t3087 = { _type = v193, name = "3" }
		local t3088 = { Y = 12, X = 19, Z = 16 }
		t3087.hitbox = t3088
		t3087.when = 1280
		t3087.ihbc = false
		local t3089 = { _type = v193, name = "2" }
		local t3090 = { Y = 12, X = 19, Z = 16 }
		t3089.hitbox = t3090
		t3089.when = 800
		t3089.ihbc = false
		v2604[1] = t3085
		end
		v2604[2] = t3087
		v2604[3] = t3089
		t3084.actions = v2604
		t3084.ndfb = false
		t3084.nbfb = true
		t3084._id = "rbxassetid://18441684191"
		t3084.mat = 2000
		t3084.rpue = false
		t3084.srpn = false
		t3084.punishable = 0
		t3084.name = "KanaboCritRunning"
		do
		local t3091 = { Y = 0, X = 0, Z = 0 }
		t3084.hitbox = t3091
		end
		t3084.fhb = true
		t3084.imdd = 0
		t3084.duih = false
		t3084.rsd = 0
		t3084.umoa = false
		t3084.ibfc = false
		t3084.bfht = 0.3
		t3084.pfh = false
		t3084.pfht = 0.15
		t3084.after = 0
		t3084.dp = false
		t3084.imb = false
		t3084.phd = false
		t3084.smn = false
		t3084.phds = 0
		t3084.iae = false
		t3084.ha = true
		t3084.smod = v194
		t3084.imxd = 64
		t3084.drl = true
		t3084.nvfb = false
		t3084.aatk = false
		t3084.tag = "Critical"
		t1049["rbxassetid://18441684191"] = t3084
		end
		do
		local t3092 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2605 = table.create(1)
		do
		local t3093 = { _type = "Dodge", name = "1" }
		local t3094 = { Y = 18, X = 18, Z = 90 }
		t3093.hitbox = t3094
		t3093.when = 50
		t3093.ihbc = false
		v2605[1] = t3093
		end
		t3092.actions = v2605
		t3092.ndfb = false
		t3092.nbfb = false
		t3092._id = "rbxassetid://5832842794"
		t3092.mat = 2000
		t3092.rpue = false
		t3092.srpn = false
		t3092.punishable = 0
		t3092.name = "MudskipperBlast"
		do
		local t3095 = { Y = 0, X = 0, Z = 0 }
		t3092.hitbox = t3095
		end
		t3092.fhb = true
		t3092.imdd = 0
		t3092.duih = false
		t3092.rsd = 0
		t3092.umoa = false
		t3092.ibfc = false
		t3092.bfht = 0.3
		t3092.pfh = false
		t3092.pfht = 0.15
		t3092.after = 0
		t3092.dp = false
		t3092.imb = false
		t3092.phd = false
		t3092.smn = false
		t3092.phds = 0
		t3092.iae = false
		t3092.ha = false
		t3092.smod = v194
		t3092.imxd = 86
		t3092.drl = true
		t3092.nvfb = false
		t3092.aatk = false
		t3092.tag = v195
		t1049["rbxassetid://5832842794"] = t3092
		end
		do
		local t3096 = { rpd = 300, hso = 0, ieae = false, iapf = false }
		local v2606 = table.create(1)
		do
		local t3097 = { _type = v193, name = "1" }
		local t3098 = { Y = 40, X = 40, Z = 40 }
		t3097.hitbox = t3098
		t3097.when = 300
		t3097.ihbc = false
		v2606[1] = t3097
		end
		t3096.actions = v2606
		t3096.ndfb = true
		t3096.nbfb = false
		t3096._id = "rbxassetid://7620630583"
		t3096.mat = 2000
		t3096.rpue = true
		t3096.srpn = false
		t3096.punishable = 0
		t3096.name = "ShadowRoar"
		do
		local t3099 = { Y = 34, X = 34, Z = 36 }
		t3096.hitbox = t3099
		end
		t3096.fhb = true
		t3096.imdd = 0
		t3096.duih = true
		t3096.rsd = 100
		t3096.umoa = false
		t3096.ibfc = false
		t3096.bfht = 0.3
		t3096.pfh = false
		t3096.pfht = 0.15
		t3096.after = 0
		t3096.dp = false
		t3096.imb = false
		t3096.phd = false
		t3096.smn = false
		t3096.phds = 0
		t3096.iae = false
		t3096.ha = false
		t3096.smod = "ShadowRoar"
		t3096.imxd = 140
		t3096.drl = true
		t3096.nvfb = false
		t3096.aatk = false
		t3096.tag = "Mantra"
		t1049["rbxassetid://7620630583"] = t3096
		end
		do
		local t3100 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2607 = table.create(1)
		do
		local t3101 = { _type = v193, name = "1" }
		local t3102 = { Y = 32, X = 31, Z = 31 }
		t3101.hitbox = t3102
		t3101.when = 400
		t3101.ihbc = false
		v2607[1] = t3101
		end
		t3100.actions = v2607
		t3100.ndfb = false
		t3100.nbfb = false
		t3100._id = "rbxassetid://7542502881"
		t3100.mat = 2000
		t3100.rpue = false
		t3100.srpn = false
		t3100.punishable = 0
		t3100.name = "FlameLeap"
		do
		local t3103 = { Y = 0, X = 0, Z = 0 }
		t3100.hitbox = t3103
		end
		t3100.fhb = false
		t3100.imdd = 0
		t3100.duih = false
		t3100.rsd = 0
		t3100.umoa = false
		t3100.ibfc = false
		t3100.bfht = 0.3
		t3100.pfh = false
		t3100.pfht = 0.2500000298023224
		t3100.after = 0
		t3100.dp = false
		t3100.imb = false
		t3100.phd = false
		t3100.smn = false
		t3100.phds = 0
		t3100.iae = false
		t3100.ha = false
		t3100.smod = v194
		t3100.imxd = 75
		t3100.drl = true
		t3100.nvfb = false
		t3100.aatk = false
		t3100.tag = "Mantra"
		t1049["rbxassetid://7542502881"] = t3100
		end
		do
		local t3104 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2608 = table.create(2)
		do
		local t3105 = { _type = v193, name = "1" }
		local t3106 = { Y = 32, X = 32, Z = 31 }
		t3105.hitbox = t3106
		t3105.when = 1550
		t3105.ihbc = false
		local t3107 = { _type = v193, name = "2" }
		local t3108 = { Y = 32, X = 32, Z = 31 }
		t3107.hitbox = t3108
		t3107.when = 450
		t3107.ihbc = false
		v2608[1] = t3105
		end
		v2608[2] = t3107
		t3104.actions = v2608
		t3104.ndfb = false
		t3104.nbfb = true
		t3104._id = "rbxassetid://73539621266914"
		t3104.mat = 2000
		t3104.rpue = false
		t3104.srpn = false
		t3104.punishable = 0
		t3104.name = "CrescendoCrit"
		do
		local t3109 = { Y = 0, X = 0, Z = 0 }
		t3104.hitbox = t3109
		end
		t3104.fhb = false
		t3104.imdd = 0
		t3104.duih = false
		t3104.rsd = 0
		t3104.umoa = false
		t3104.ibfc = false
		t3104.bfht = 0.3
		t3104.pfh = false
		t3104.pfht = 0.15
		t3104.after = 0
		t3104.dp = false
		t3104.imb = false
		t3104.phd = false
		t3104.smn = false
		t3104.phds = 0
		t3104.iae = false
		t3104.ha = true
		t3104.smod = v194
		t3104.imxd = 75
		t3104.drl = true
		t3104.nvfb = false
		t3104.aatk = false
		t3104.tag = "Critical"
		t1049["rbxassetid://73539621266914"] = t3104
		end
		do
		local t3110 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2609 = table.create(1)
		do
		local t3111 = { _type = v193, name = "Release" }
		local t3112 = { Y = 10, X = 6, Z = 9 }
		t3111.hitbox = t3112
		t3111.when = 200
		t3111.ihbc = false
		v2609[1] = t3111
		end
		t3110.actions = v2609
		t3110.ndfb = false
		t3110.nbfb = false
		t3110._id = "rbxassetid://11572468462"
		t3110.mat = 2000
		t3110.rpue = false
		t3110.srpn = false
		t3110.punishable = 0
		t3110.name = "MudskipperSlash1"
		do
		local t3113 = { Y = 0, X = 0, Z = 0 }
		t3110.hitbox = t3113
		end
		t3110.fhb = true
		t3110.imdd = 0
		t3110.duih = false
		t3110.rsd = 0
		t3110.umoa = false
		t3110.ibfc = false
		t3110.bfht = 0.3
		t3110.pfh = false
		t3110.pfht = 0.15
		t3110.after = 0
		t3110.dp = false
		t3110.imb = false
		t3110.phd = false
		t3110.smn = false
		t3110.phds = 0
		t3110.iae = false
		t3110.ha = false
		t3110.smod = v194
		t3110.imxd = 72
		t3110.drl = true
		t3110.nvfb = false
		t3110.aatk = false
		t3110.tag = "M1"
		t1049["rbxassetid://11572468462"] = t3110
		end
		do
		local t3114 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2610 = table.create(1)
		do
		local t3115 = { _type = "Dodge", name = "Release" }
		local t3116 = { Y = 75, X = 18, Z = 18 }
		t3115.hitbox = t3116
		t3115.when = 1000
		t3115.ihbc = false
		v2610[1] = t3115
		end
		t3114.actions = v2610
		t3114.ndfb = false
		t3114.nbfb = false
		t3114._id = "rbxassetid://9544203895"
		t3114.mat = 2000
		t3114.rpue = false
		t3114.srpn = false
		t3114.punishable = 0
		t3114.name = "BounderChargePrep"
		do
		local t3117 = { Y = 0, X = 0, Z = 0 }
		t3114.hitbox = t3117
		end
		t3114.fhb = true
		t3114.imdd = 0
		t3114.duih = false
		t3114.rsd = 0
		t3114.umoa = false
		t3114.ibfc = false
		t3114.bfht = 0.3
		t3114.pfh = false
		t3114.pfht = 0.15
		t3114.after = 0
		t3114.dp = false
		t3114.imb = false
		t3114.phd = false
		t3114.smn = false
		t3114.phds = 0
		t3114.iae = true
		t3114.ha = false
		t3114.smod = "BounderRun"
		t3114.imxd = 118
		t3114.drl = true
		t3114.nvfb = false
		t3114.aatk = false
		t3114.tag = v195
		t1049["rbxassetid://9544203895"] = t3114
		end
		do
		local t3118 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2611 = table.create(2)
		do
		local t3119 = { _type = v193, name = "Release" }
		local t3120 = { Y = 40, X = 40, Z = 40 }
		t3119.hitbox = t3120
		t3119.when = 500
		t3119.ihbc = false
		local t3121 = { _type = v193, name = "2" }
		local t3122 = { Y = 40, X = 40, Z = 40 }
		t3121.hitbox = t3122
		t3121.when = 1050
		t3121.ihbc = false
		v2611[1] = t3119
		end
		v2611[2] = t3121
		t3118.actions = v2611
		t3118.ndfb = false
		t3118.nbfb = false
		t3118._id = "rbxassetid://7942002115"
		t3118.mat = 2000
		t3118.rpue = false
		t3118.srpn = false
		t3118.punishable = 0
		t3118.name = "CrabboDoubleSlash"
		do
		local t3123 = { Y = 0, X = 0, Z = 0 }
		t3118.hitbox = t3123
		end
		t3118.fhb = true
		t3118.imdd = 0
		t3118.duih = false
		t3118.rsd = 0
		t3118.umoa = false
		t3118.ibfc = false
		t3118.bfht = 0.3
		t3118.pfh = false
		t3118.pfht = 0.15
		t3118.after = 0
		t3118.dp = false
		t3118.imb = false
		t3118.phd = false
		t3118.smn = false
		t3118.phds = 0
		t3118.iae = false
		t3118.ha = false
		t3118.smod = v194
		t3118.imxd = 107
		t3118.drl = true
		t3118.nvfb = false
		t3118.aatk = false
		t3118.tag = v195
		t1049["rbxassetid://7942002115"] = t3118
		end
		do
		local t3124 = {
			rpd = 0,
			hso = 3,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://83367609184503",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "CrimsonRain"
		}
		do
		local t3125 = { Y = 0, X = 0, Z = 0 }
		t3124.hitbox = t3125
		end
		t3124.fhb = true
		t3124.imdd = 0
		t3124.duih = false
		t3124.rsd = 0
		t3124.umoa = true
		t3124.ibfc = false
		t3124.bfht = 0.3
		t3124.pfh = false
		t3124.pfht = 0.15
		t3124.after = 0
		t3124.dp = false
		t3124.imb = false
		t3124.phd = false
		t3124.smn = false
		t3124.phds = 0
		t3124.iae = true
		t3124.ha = false
		t3124.smod = "CrimsonRain"
		t3124.imxd = 75
		t3124.drl = true
		t3124.nvfb = false
		t3124.aatk = false
		t3124.tag = "Mantra"
		t1049["rbxassetid://83367609184503"] = t3124
		end
		do
		local t3126 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "6415085564",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ShadowGun"
		}
		do
		local t3127 = { Y = 0, X = 0, Z = 0 }
		t3126.hitbox = t3127
		end
		t3126.fhb = true
		t3126.imdd = 0
		t3126.duih = false
		t3126.rsd = 0
		t3126.umoa = true
		t3126.ibfc = false
		t3126.bfht = 0.3
		t3126.pfh = true
		t3126.pfht = 0.15
		t3126.after = 0
		t3126.dp = false
		t3126.imb = false
		t3126.phd = false
		t3126.smn = false
		t3126.phds = 0
		t3126.iae = false
		t3126.ha = false
		t3126.smod = "ShadowGun"
		t3126.imxd = 64
		t3126.drl = true
		t3126.nvfb = false
		t3126.aatk = false
		t3126.tag = v195
		t1049["6415085564"] = t3126
		end
		do
		local t3128 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6372560712",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "LionfishBeam"
		}
		do
		local t3129 = { Y = 0, X = 0, Z = 0 }
		t3128.hitbox = t3129
		end
		t3128.fhb = true
		t3128.imdd = 0
		t3128.duih = false
		t3128.rsd = 0
		t3128.umoa = true
		t3128.ibfc = false
		t3128.bfht = 0.3
		t3128.pfh = false
		t3128.pfht = 0.15
		t3128.after = 0
		t3128.dp = false
		t3128.imb = true
		t3128.phd = false
		t3128.smn = false
		t3128.phds = 0
		t3128.iae = false
		t3128.ha = false
		t3128.smod = "LionfishBeam"
		t3128.imxd = 387
		t3128.drl = true
		t3128.nvfb = false
		t3128.aatk = false
		t3128.tag = v195
		t1049["rbxassetid://6372560712"] = t3128
		end
		do
		local t3130 = { rpd = 200, hso = 0, ieae = false, iapf = false }
		local v2612 = table.create(1)
		do
		local t3131 = { _type = v193, name = "1" }
		local t3132 = { Y = 10, X = 10, Z = 10 }
		t3131.hitbox = t3132
		t3131.when = 0
		t3131.ihbc = false
		v2612[1] = t3131
		end
		t3130.actions = v2612
		t3130.ndfb = false
		t3130.nbfb = true
		t3130._id = "rbxassetid://16707905895"
		t3130.mat = 2000
		t3130.rpue = true
		t3130.srpn = false
		t3130.punishable = 0
		t3130.name = "ImperialVortexGo"
		do
		local t3133 = { Y = 12, X = 12, Z = 12 }
		t3130.hitbox = t3133
		end
		t3130.fhb = true
		t3130.imdd = 0
		t3130.duih = true
		t3130.rsd = 0
		t3130.umoa = false
		t3130.ibfc = false
		t3130.bfht = 0.3
		t3130.pfh = false
		t3130.pfht = 0.15
		t3130.after = 0
		t3130.dp = false
		t3130.imb = false
		t3130.phd = false
		t3130.smn = false
		t3130.phds = 0
		t3130.iae = false
		t3130.ha = true
		t3130.smod = v194
		t3130.imxd = 129
		t3130.drl = true
		t3130.nvfb = false
		t3130.aatk = false
		t3130.tag = "Critical"
		t1049["rbxassetid://16707905895"] = t3130
		end
		do
		local t3134 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2613 = table.create(1)
		do
		local t3135 = { _type = v193, name = "1" }
		local t3136 = { Y = 300, X = 300, Z = 300 }
		t3135.hitbox = t3136
		t3135.when = 0
		t3135.ihbc = false
		v2613[1] = t3135
		end
		t3134.actions = v2613
		t3134.ndfb = false
		t3134.nbfb = false
		t3134._id = "rbxassetid://134709369301367"
		t3134.mat = 2000
		t3134.rpue = false
		t3134.srpn = false
		t3134.punishable = 0
		t3134.name = "RegentUnreactableStrike"
		do
		local t3137 = { Y = 0, X = 0, Z = 0 }
		t3134.hitbox = t3137
		end
		t3134.fhb = false
		t3134.imdd = 0
		t3134.duih = false
		t3134.rsd = 0
		t3134.umoa = false
		t3134.ibfc = false
		t3134.bfht = 0.3
		t3134.pfh = false
		t3134.pfht = 0.15
		t3134.after = 0
		t3134.dp = false
		t3134.imb = false
		t3134.phd = false
		t3134.smn = false
		t3134.phds = 0
		t3134.iae = false
		t3134.ha = true
		t3134.smod = v194
		t3134.imxd = 1077
		t3134.drl = true
		t3134.nvfb = false
		t3134.aatk = false
		t3134.tag = v195
		t1049["rbxassetid://134709369301367"] = t3134
		end
		do
		local t3138 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2614 = table.create(1)
		do
		local t3139 = { _type = v193, name = "1" }
		local t3140 = { Y = 50, X = 32, Z = 33 }
		t3139.hitbox = t3140
		t3139.when = 1000
		t3139.ihbc = false
		v2614[1] = t3139
		end
		t3138.actions = v2614
		t3138.ndfb = false
		t3138.nbfb = false
		t3138._id = "rbxassetid://10437902558"
		t3138.mat = 2000
		t3138.rpue = false
		t3138.srpn = false
		t3138.punishable = 0
		t3138.name = "IceGuyFlip"
		do
		local t3141 = { Y = 0, X = 0, Z = 0 }
		t3138.hitbox = t3141
		end
		t3138.fhb = true
		t3138.imdd = 0
		t3138.duih = false
		t3138.rsd = 0
		t3138.umoa = false
		t3138.ibfc = false
		t3138.bfht = 0.3
		t3138.pfh = false
		t3138.pfht = 0.15
		t3138.after = 0
		t3138.dp = false
		t3138.imb = false
		t3138.phd = false
		t3138.smn = false
		t3138.phds = 0
		t3138.iae = false
		t3138.ha = true
		t3138.smod = v194
		t3138.imxd = 129
		t3138.drl = true
		t3138.nvfb = false
		t3138.aatk = false
		t3138.tag = v195
		t1049["rbxassetid://10437902558"] = t3138
		end
		do
		local t3142 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2615 = table.create(1)
		do
		local t3143 = { _type = v193, name = "1" }
		local t3144 = { Y = 102, X = 100, Z = 300 }
		t3143.hitbox = t3144
		t3143.when = 6400
		t3143.ihbc = false
		v2615[1] = t3143
		end
		t3142.actions = v2615
		t3142.ndfb = false
		t3142.nbfb = false
		t3142._id = "rbxassetid://98206272834105"
		t3142.mat = 2000
		t3142.rpue = false
		t3142.srpn = false
		t3142.punishable = 0
		t3142.name = "WSRoll"
		do
		local t3145 = { Y = 0, X = 0, Z = 0 }
		t3142.hitbox = t3145
		end
		t3142.fhb = false
		t3142.imdd = 0
		t3142.duih = false
		t3142.rsd = 0
		t3142.umoa = false
		t3142.ibfc = false
		t3142.bfht = 0.3
		t3142.pfh = false
		t3142.pfht = 0.15
		t3142.after = 0
		t3142.dp = false
		t3142.imb = false
		t3142.phd = false
		t3142.smn = false
		t3142.phds = 0
		t3142.iae = false
		t3142.ha = true
		t3142.smod = v194
		t3142.imxd = 431
		t3142.drl = true
		t3142.nvfb = false
		t3142.aatk = false
		t3142.tag = v195
		t1049["rbxassetid://98206272834105"] = t3142
		end
		do
		local t3146 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2616 = table.create(1)
		do
		local t3147 = { _type = v193, name = "1" }
		local t3148 = { Y = 14, X = 20, Z = 16 }
		t3147.hitbox = t3148
		t3147.when = 330
		t3147.ihbc = false
		v2616[1] = t3147
		end
		t3146.actions = v2616
		t3146.ndfb = false
		t3146.nbfb = false
		t3146._id = "rbxassetid://12138857946"
		t3146.mat = 2000
		t3146.rpue = false
		t3146.srpn = false
		t3146.punishable = 0
		t3146.name = "MaliceM1_1"
		do
		local t3149 = { Y = 0, X = 0, Z = 0 }
		t3146.hitbox = t3149
		end
		t3146.fhb = false
		t3146.imdd = 0
		t3146.duih = false
		t3146.rsd = 0
		t3146.umoa = true
		t3146.ibfc = false
		t3146.bfht = 0.3
		t3146.pfh = true
		t3146.pfht = 0.5000000596046448
		t3146.after = 0
		t3146.dp = false
		t3146.imb = false
		t3146.phd = false
		t3146.smn = false
		t3146.phds = 0.6
		t3146.iae = false
		t3146.ha = false
		t3146.smod = "WeaponTest"
		t3146.imxd = 72
		t3146.drl = true
		t3146.nvfb = true
		t3146.aatk = false
		t3146.tag = "M1"
		t1049["rbxassetid://12138857946"] = t3146
		end
		do
		local t3150 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2617 = table.create(1)
		do
		local t3151 = { _type = v193, name = "1" }
		local t3152 = { Y = 16, X = 31, Z = 46 }
		t3151.hitbox = t3152
		t3151.when = 650
		t3151.ihbc = false
		v2617[1] = t3151
		end
		t3150.actions = v2617
		t3150.ndfb = false
		t3150.nbfb = true
		t3150._id = "rbxassetid://9212883524"
		t3150.mat = 2000
		t3150.rpue = false
		t3150.srpn = false
		t3150.punishable = 0
		t3150.name = "HalbertCrit"
		do
		local t3153 = { Y = 0, X = 0, Z = 0 }
		t3150.hitbox = t3153
		end
		t3150.fhb = false
		t3150.imdd = 0
		t3150.duih = false
		t3150.rsd = 0
		t3150.umoa = false
		t3150.ibfc = false
		t3150.bfht = 0.3
		t3150.pfh = false
		t3150.pfht = 0.15
		t3150.after = 0
		t3150.dp = false
		t3150.imb = false
		t3150.phd = false
		t3150.smn = false
		t3150.phds = 0
		t3150.iae = false
		t3150.ha = true
		t3150.smod = v194
		t3150.imxd = 64
		t3150.drl = true
		t3150.nvfb = false
		t3150.aatk = false
		t3150.tag = "Critical"
		t1049["rbxassetid://9212883524"] = t3150
		end
		do
		local t3154 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2618 = table.create(1)
		do
		local t3155 = { _type = v193, name = "1" }
		local t3156 = { Y = 15, X = 15, Z = 18 }
		t3155.hitbox = t3156
		t3155.when = 300
		t3155.ihbc = false
		v2618[1] = t3155
		end
		t3154.actions = v2618
		t3154.ndfb = false
		t3154.nbfb = true
		t3154._id = "rbxassetid://93913813469029"
		t3154.mat = 2000
		t3154.rpue = false
		t3154.srpn = false
		t3154.punishable = 0
		t3154.name = "PyreKeeperCritRunningWindup"
		do
		local t3157 = { Y = 0, X = 0, Z = 0 }
		t3154.hitbox = t3157
		end
		t3154.fhb = false
		t3154.imdd = 0
		t3154.duih = false
		t3154.rsd = 0
		t3154.umoa = false
		t3154.ibfc = false
		t3154.bfht = 0.3
		t3154.pfh = true
		t3154.pfht = 0.15
		t3154.after = 0
		t3154.dp = false
		t3154.imb = false
		t3154.phd = false
		t3154.smn = false
		t3154.phds = 0
		t3154.iae = false
		t3154.ha = true
		t3154.smod = v194
		t3154.imxd = 32
		t3154.drl = true
		t3154.nvfb = false
		t3154.aatk = false
		t3154.tag = "Critical"
		t1049["rbxassetid://93913813469029"] = t3154
		end
		do
		local t3158 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2619 = table.create(1)
		do
		local t3159 = { _type = "Dodge", name = "1" }
		local t3160 = { Y = 31, X = 31, Z = 25 }
		t3159.hitbox = t3160
		t3159.when = 1900
		t3159.ihbc = false
		v2619[1] = t3159
		end
		t3158.actions = v2619
		t3158.ndfb = false
		t3158.nbfb = true
		t3158._id = "rbxassetid://80841795666744"
		t3158.mat = 2000
		t3158.rpue = false
		t3158.srpn = false
		t3158.punishable = 0
		t3158.name = "EdenbrandCrit"
		do
		local t3161 = { Y = 0, X = 0, Z = 0 }
		t3158.hitbox = t3161
		end
		t3158.fhb = true
		t3158.imdd = 0
		t3158.duih = false
		t3158.rsd = 0
		t3158.umoa = false
		t3158.ibfc = false
		t3158.bfht = 0
		t3158.pfh = false
		t3158.pfht = 0.15
		t3158.after = 0
		t3158.dp = false
		t3158.imb = false
		t3158.phd = false
		t3158.smn = false
		t3158.phds = 0
		t3158.iae = false
		t3158.ha = true
		t3158.smod = v194
		t3158.imxd = 107
		t3158.drl = true
		t3158.nvfb = false
		t3158.aatk = false
		t3158.tag = "Critical"
		t1049["rbxassetid://80841795666744"] = t3158
		end
		do
		local t3162 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2620 = table.create(1)
		do
		local t3163 = { _type = v193, name = "1" }
		local t3164 = { Y = 300, X = 300, Z = 300 }
		t3163.hitbox = t3164
		t3163.when = 1280
		t3163.ihbc = false
		v2620[1] = t3163
		end
		t3162.actions = v2620
		t3162.ndfb = false
		t3162.nbfb = false
		t3162._id = "rbxassetid://92111402678314"
		t3162.mat = 2000
		t3162.rpue = false
		t3162.srpn = false
		t3162.punishable = 0
		t3162.name = "ENMITYLEAP"
		do
		local t3165 = { Y = 0, X = 0, Z = 0 }
		t3162.hitbox = t3165
		end
		t3162.fhb = false
		t3162.imdd = 0
		t3162.duih = false
		t3162.rsd = 0
		t3162.umoa = false
		t3162.ibfc = false
		t3162.bfht = 0.3
		t3162.pfh = false
		t3162.pfht = 0.509
		t3162.after = 0
		t3162.dp = false
		t3162.imb = false
		t3162.phd = false
		t3162.smn = false
		t3162.phds = 0
		t3162.iae = false
		t3162.ha = true
		t3162.smod = v194
		t3162.imxd = 2101
		t3162.drl = true
		t3162.nvfb = false
		t3162.aatk = false
		t3162.tag = v195
		t1049["rbxassetid://92111402678314"] = t3162
		end
		do
		local t3166 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://16372479940",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericKarita3"
		}
		do
		local t3167 = { Y = 0, X = 0, Z = 0 }
		t3166.hitbox = t3167
		end
		t3166.fhb = false
		t3166.imdd = 0
		t3166.duih = false
		t3166.rsd = 0
		t3166.umoa = true
		t3166.ibfc = false
		t3166.bfht = 0.3
		t3166.pfh = true
		t3166.pfht = 0.5000000596046448
		t3166.after = 0
		t3166.dp = false
		t3166.imb = false
		t3166.phd = false
		t3166.smn = false
		t3166.phds = 0.6
		t3166.iae = false
		t3166.ha = false
		t3166.smod = "WeaponTest"
		t3166.imxd = 72
		t3166.drl = true
		t3166.nvfb = true
		t3166.aatk = false
		t3166.tag = "M1"
		t1049["rbxassetid://16372479940"] = t3166
		end
		do
		local t3168 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2621 = table.create(1)
		do
		local t3169 = { _type = "Dodge", name = "1" }
		local t3170 = { Y = 20, X = 20, Z = 20 }
		t3169.hitbox = t3170
		t3169.when = 0
		t3169.ihbc = false
		v2621[1] = t3169
		end
		t3168.actions = v2621
		t3168.ndfb = false
		t3168.nbfb = false
		t3168._id = "rbxassetid://7774139807"
		t3168.mat = 2000
		t3168.rpue = false
		t3168.srpn = false
		t3168.punishable = 0
		t3168.name = "PortalsKick"
		do
		local t3171 = { Y = 0, X = 0, Z = 0 }
		t3168.hitbox = t3171
		end
		t3168.fhb = false
		t3168.imdd = 0
		t3168.duih = false
		t3168.rsd = 0
		t3168.umoa = false
		t3168.ibfc = false
		t3168.bfht = 0.3
		t3168.pfh = false
		t3168.pfht = 0.15
		t3168.after = 0
		t3168.dp = false
		t3168.imb = false
		t3168.phd = false
		t3168.smn = false
		t3168.phds = 0
		t3168.iae = false
		t3168.ha = false
		t3168.smod = v194
		t3168.imxd = 64
		t3168.drl = true
		t3168.nvfb = false
		t3168.aatk = false
		t3168.tag = v195
		t1049["rbxassetid://7774139807"] = t3168
		end
		do
		local t3172 = { rpd = 0, hso = -5, ieae = true, iapf = false }
		local v2622 = table.create(1)
		do
		local t3173 = { _type = v193, name = "1" }
		local t3174 = { Y = 14, X = 18, Z = 16 }
		t3173.hitbox = t3174
		t3173.when = 330
		t3173.ihbc = false
		v2622[1] = t3173
		end
		t3172.actions = v2622
		t3172.ndfb = false
		t3172.nbfb = false
		t3172._id = "rbxassetid://12138863931"
		t3172.mat = 2000
		t3172.rpue = false
		t3172.srpn = false
		t3172.punishable = 0
		t3172.name = "MaliceM1_4"
		do
		local t3175 = { Y = 0, X = 0, Z = 0 }
		t3172.hitbox = t3175
		end
		t3172.fhb = false
		t3172.imdd = 0
		t3172.duih = false
		t3172.rsd = 0
		t3172.umoa = true
		t3172.ibfc = false
		t3172.bfht = 0.6
		t3172.pfh = true
		t3172.pfht = 0.2500000298023224
		t3172.after = 0
		t3172.dp = false
		t3172.imb = false
		t3172.phd = false
		t3172.smn = false
		t3172.phds = 0.6
		t3172.iae = true
		t3172.ha = false
		t3172.smod = "WeaponFlourishTest"
		t3172.imxd = 72
		t3172.drl = true
		t3172.nvfb = true
		t3172.aatk = false
		t3172.tag = "M1"
		t1049["rbxassetid://12138863931"] = t3172
		end
		do
		local t3176 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2623 = table.create(2)
		do
		local t3177 = { _type = v193, name = "1" }
		local t3178 = { Y = 51, X = 50, Z = 51 }
		t3177.hitbox = t3178
		t3177.when = 180
		t3177.ihbc = false
		local t3179 = { _type = v193, name = "2" }
		local t3180 = { Y = 51, X = 50, Z = 51 }
		t3179.hitbox = t3180
		t3179.when = 1050
		t3179.ihbc = false
		v2623[1] = t3177
		end
		v2623[2] = t3179
		t3176.actions = v2623
		t3176.ndfb = false
		t3176.nbfb = false
		t3176._id = "rbxassetid://94401200412230"
		t3176.mat = 2000
		t3176.rpue = false
		t3176.srpn = false
		t3176.punishable = 0
		t3176.name = "RatKingStabSlash"
		do
		local t3181 = { Y = 0, X = 0, Z = 0 }
		t3176.hitbox = t3181
		end
		t3176.fhb = true
		t3176.imdd = 0
		t3176.duih = false
		t3176.rsd = 0
		t3176.umoa = false
		t3176.ibfc = false
		t3176.bfht = 0.3
		t3176.pfh = false
		t3176.pfht = 0.15
		t3176.after = 0
		t3176.dp = false
		t3176.imb = false
		t3176.phd = false
		t3176.smn = false
		t3176.phds = 0
		t3176.iae = false
		t3176.ha = true
		t3176.smod = v194
		t3176.imxd = 312
		t3176.drl = true
		t3176.nvfb = false
		t3176.aatk = false
		t3176.tag = v195
		t1049["rbxassetid://94401200412230"] = t3176
		end
		do
		local t3182 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2624 = table.create(1)
		do
		local t3183 = { _type = v193, name = "1" }
		local t3184 = { Y = 0, X = 0, Z = 0 }
		t3183.hitbox = t3184
		t3183.when = 200
		t3183.ihbc = false
		v2624[1] = t3183
		end
		t3182.actions = v2624
		t3182.ndfb = false
		t3182.nbfb = true
		t3182._id = "rbxassetid://12071557016"
		t3182.mat = 2000
		t3182.rpue = false
		t3182.srpn = false
		t3182.punishable = 0
		t3182.name = "PetrasCritGo"
		do
		local t3185 = { Y = 20, X = 20, Z = 31 }
		t3182.hitbox = t3185
		end
		t3182.fhb = true
		t3182.imdd = 10
		t3182.duih = true
		t3182.rsd = 0
		t3182.umoa = false
		t3182.ibfc = false
		t3182.bfht = 0.3
		t3182.pfh = false
		t3182.pfht = 0.15
		t3182.after = 0
		t3182.dp = false
		t3182.imb = false
		t3182.phd = false
		t3182.smn = false
		t3182.phds = 0
		t3182.iae = true
		t3182.ha = true
		t3182.smod = v194
		t3182.imxd = 86
		t3182.drl = true
		t3182.nvfb = false
		t3182.aatk = false
		t3182.tag = "Critical"
		t1049["rbxassetid://12071557016"] = t3182
		end
		do
		local t3186 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2625 = table.create(1)
		do
		local t3187 = { _type = v193, name = "1" }
		local t3188 = { Y = 14, X = 16, Z = 12 }
		t3187.hitbox = t3188
		t3187.when = 400
		t3187.ihbc = false
		v2625[1] = t3187
		end
		t3186.actions = v2625
		t3186.ndfb = false
		t3186.nbfb = false
		t3186._id = "rbxassetid://80513922848003"
		t3186.mat = 2000
		t3186.rpue = false
		t3186.srpn = false
		t3186.punishable = 0
		t3186.name = "1Inferno1"
		do
		local t3189 = { Y = 0, X = 0, Z = 0 }
		t3186.hitbox = t3189
		end
		t3186.fhb = false
		t3186.imdd = 0
		t3186.duih = false
		t3186.rsd = 0
		t3186.umoa = true
		t3186.ibfc = false
		t3186.bfht = 0.3
		t3186.pfh = true
		t3186.pfht = 0.5000000596046448
		t3186.after = 0
		t3186.dp = false
		t3186.imb = false
		t3186.phd = false
		t3186.smn = false
		t3186.phds = 0.6
		t3186.iae = false
		t3186.ha = false
		t3186.smod = "WeaponTest"
		t3186.imxd = 72
		t3186.drl = true
		t3186.nvfb = true
		t3186.aatk = false
		t3186.tag = "M1"
		t1049["rbxassetid://80513922848003"] = t3186
		end
		do
		local t3190 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2626 = table.create(1)
		do
		local t3191 = { _type = v193, name = "1" }
		local t3192 = { Y = 11, X = 12, Z = 18 }
		t3191.hitbox = t3192
		t3191.when = 500
		t3191.ihbc = false
		v2626[1] = t3191
		end
		t3190.actions = v2626
		t3190.ndfb = false
		t3190.nbfb = true
		t3190._id = "rbxassetid://101606363724786"
		t3190.mat = 2000
		t3190.rpue = false
		t3190.srpn = false
		t3190.punishable = 0
		t3190.name = "ImperatorsCrit"
		do
		local t3193 = { Y = 14, X = 16, Z = 18 }
		t3190.hitbox = t3193
		end
		t3190.fhb = true
		t3190.imdd = 0
		t3190.duih = true
		t3190.rsd = 0
		t3190.umoa = false
		t3190.ibfc = false
		t3190.bfht = 0.3
		t3190.pfh = false
		t3190.pfht = 0.15
		t3190.after = 0
		t3190.dp = false
		t3190.imb = false
		t3190.phd = false
		t3190.smn = false
		t3190.phds = 0
		t3190.iae = false
		t3190.ha = true
		t3190.smod = v194
		t3190.imxd = 75
		t3190.drl = true
		t3190.nvfb = false
		t3190.aatk = false
		t3190.tag = "Critical"
		t1049["rbxassetid://101606363724786"] = t3190
		end
		do
		local t3194 = {
			rpd = 600,
			hso = 0,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8150828674",
			mat = 500,
			rpue = true,
			srpn = false,
			punishable = 0,
			name = "RapidPunches"
		}
		do
		local t3195 = { Y = 10, X = 16, Z = 18 }
		t3194.hitbox = t3195
		end
		t3194.fhb = true
		t3194.imdd = 0
		t3194.duih = true
		t3194.rsd = 0
		t3194.umoa = true
		t3194.ibfc = true
		t3194.bfht = 0.45
		t3194.pfh = false
		t3194.pfht = 0.15
		t3194.after = 0
		t3194.dp = false
		t3194.imb = false
		t3194.phd = false
		t3194.smn = false
		t3194.phds = 0
		t3194.iae = true
		t3194.ha = false
		t3194.smod = "RapidPunches"
		t3194.imxd = 204
		t3194.drl = true
		t3194.nvfb = false
		t3194.aatk = false
		t3194.tag = "Mantra"
		t1049["rbxassetid://8150828674"] = t3194
		end
		do
		local t3196 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2627 = table.create(3)
		do
		local t3197 = { _type = v193, name = "1" }
		local t3198 = { Y = 50, X = 43, Z = 43 }
		t3197.hitbox = t3198
		t3197.when = 3100
		t3197.ihbc = false
		local t3199 = { _type = v193, name = "3" }
		local t3200 = { Y = 46, X = 45, Z = 45 }
		t3199.hitbox = t3200
		t3199.when = 1800
		t3199.ihbc = false
		local t3201 = { _type = v193, name = "2" }
		local t3202 = { Y = 41, X = 41, Z = 41 }
		t3201.hitbox = t3202
		t3201.when = 950
		t3201.ihbc = false
		v2627[1] = t3197
		end
		v2627[2] = t3199
		v2627[3] = t3201
		t3196.actions = v2627
		t3196.ndfb = false
		t3196.nbfb = true
		t3196._id = "rbxassetid://121688591791316"
		t3196.mat = 2000
		t3196.rpue = false
		t3196.srpn = false
		t3196.punishable = 0
		t3196.name = "LumensplitterCrit"
		do
		local t3203 = { Y = 40, X = 36, Z = 36 }
		t3196.hitbox = t3203
		end
		t3196.fhb = false
		t3196.imdd = 0
		t3196.duih = true
		t3196.rsd = 0
		t3196.umoa = false
		t3196.ibfc = false
		t3196.bfht = 0.3
		t3196.pfh = false
		t3196.pfht = 0.15
		t3196.after = 0
		t3196.dp = false
		t3196.imb = false
		t3196.phd = false
		t3196.smn = false
		t3196.phds = 0
		t3196.iae = false
		t3196.ha = true
		t3196.smod = v194
		t3196.imxd = 140
		t3196.drl = true
		t3196.nvfb = false
		t3196.aatk = false
		t3196.tag = "Critical"
		t1049["rbxassetid://121688591791316"] = t3196
		end
		do
		local t3204 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2628 = table.create(1)
		do
		local t3205 = { _type = v193, name = "PourLikesmen" }
		local t3206 = { Y = 46, X = 60, Z = 60 }
		t3205.hitbox = t3206
		t3205.when = 450
		t3205.ihbc = false
		v2628[1] = t3205
		end
		t3204.actions = v2628
		t3204.ndfb = false
		t3204.nbfb = false
		t3204._id = "rbxassetid://9536688585"
		t3204.mat = 2000
		t3204.rpue = false
		t3204.srpn = false
		t3204.punishable = 0
		t3204.name = "ArcWave"
		do
		local t3207 = { Y = 0, X = 0, Z = 0 }
		t3204.hitbox = t3207
		end
		t3204.fhb = false
		t3204.imdd = 0
		t3204.duih = false
		t3204.rsd = 0
		t3204.umoa = false
		t3204.ibfc = false
		t3204.bfht = 0.3
		t3204.pfh = false
		t3204.pfht = 0.15
		t3204.after = 0
		t3204.dp = false
		t3204.imb = false
		t3204.phd = false
		t3204.smn = false
		t3204.phds = 0
		t3204.iae = false
		t3204.ha = false
		t3204.smod = "ArcBeam"
		t3204.imxd = 183
		t3204.drl = true
		t3204.nvfb = false
		t3204.aatk = false
		t3204.tag = "Mantra"
		t1049["rbxassetid://9536688585"] = t3204
		end
		do
		local t3208 = {
			rpd = 0,
			hso = 10,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://85523657178401",
			mat = 1000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "SilentheartLightMayhem"
		}
		do
		local t3209 = { Y = 0, X = 0, Z = 0 }
		t3208.hitbox = t3209
		end
		t3208.fhb = true
		t3208.imdd = 0
		t3208.duih = false
		t3208.rsd = 0
		t3208.umoa = true
		t3208.ibfc = false
		t3208.bfht = 0.3
		t3208.pfh = true
		t3208.pfht = 0.15
		t3208.after = 0
		t3208.dp = false
		t3208.imb = false
		t3208.phd = false
		t3208.smn = false
		t3208.phds = 0
		t3208.iae = true
		t3208.ha = false
		t3208.smod = "SilentheartLightMayhem"
		t3208.imxd = 96
		t3208.drl = true
		t3208.nvfb = false
		t3208.aatk = false
		t3208.tag = v195
		t1049["rbxassetid://85523657178401"] = t3208
		end
		do
		local t3210 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2629 = table.create(1)
		do
		local t3211 = { _type = v193, name = "Release" }
		local t3212 = { Y = 69, X = 20, Z = 31 }
		t3211.hitbox = t3212
		t3211.when = 450
		t3211.ihbc = false
		v2629[1] = t3211
		end
		t3210.actions = v2629
		t3210.ndfb = false
		t3210.nbfb = false
		t3210._id = "rbxassetid://5117879514"
		t3210.mat = 2000
		t3210.rpue = false
		t3210.srpn = false
		t3210.punishable = 0
		t3210.name = "SharkoSwipe"
		do
		local t3213 = { Y = 0, X = 0, Z = 0 }
		t3210.hitbox = t3213
		end
		t3210.fhb = true
		t3210.imdd = 0
		t3210.duih = false
		t3210.rsd = 0
		t3210.umoa = false
		t3210.ibfc = false
		t3210.bfht = 0.3
		t3210.pfh = false
		t3210.pfht = 0.15
		t3210.after = 0
		t3210.dp = false
		t3210.imb = false
		t3210.phd = false
		t3210.smn = false
		t3210.phds = 0
		t3210.iae = false
		t3210.ha = true
		t3210.smod = v194
		t3210.imxd = 86
		t3210.drl = true
		t3210.nvfb = false
		t3210.aatk = false
		t3210.tag = v195
		t1049["rbxassetid://5117879514"] = t3210
		end
		do
		local t3214 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2630 = table.create(2)
		do
		local t3215 = { _type = v193, name = "1" }
		local t3216 = { Y = 25, X = 41, Z = 40 }
		t3215.hitbox = t3216
		t3215.when = 380
		t3215.ihbc = false
		local t3217 = { _type = v193, name = "2" }
		local t3218 = { Y = 25, X = 41, Z = 40 }
		t3217.hitbox = t3218
		t3217.when = 1150
		t3217.ihbc = false
		v2630[1] = t3215
		end
		v2630[2] = t3217
		t3214.actions = v2630
		t3214.ndfb = false
		t3214.nbfb = false
		t3214._id = "rbxassetid://8378263543"
		t3214.mat = 2000
		t3214.rpue = false
		t3214.srpn = false
		t3214.punishable = 0
		t3214.name = "FireEruption"
		do
		local t3219 = { Y = 0, X = 0, Z = 0 }
		t3214.hitbox = t3219
		end
		t3214.fhb = false
		t3214.imdd = 0
		t3214.duih = false
		t3214.rsd = 0
		t3214.umoa = true
		t3214.ibfc = false
		t3214.bfht = 0.3
		t3214.pfh = false
		t3214.pfht = 0.224
		t3214.after = 0
		t3214.dp = false
		t3214.imb = false
		t3214.phd = false
		t3214.smn = false
		t3214.phds = 0
		t3214.iae = false
		t3214.ha = false
		t3214.smod = "FireEruption"
		t3214.imxd = 64
		t3214.drl = true
		t3214.nvfb = false
		t3214.aatk = false
		t3214.tag = "Mantra"
		t1049["rbxassetid://8378263543"] = t3214
		end
		do
		local t3220 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://17666287806",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "2_GenericBow3"
		}
		do
		local t3221 = { Y = 0, X = 0, Z = 0 }
		t3220.hitbox = t3221
		end
		t3220.fhb = false
		t3220.imdd = 0
		t3220.duih = false
		t3220.rsd = 0
		t3220.umoa = true
		t3220.ibfc = false
		t3220.bfht = 0.3
		t3220.pfh = true
		t3220.pfht = 0.5000000596046448
		t3220.after = 0
		t3220.dp = false
		t3220.imb = false
		t3220.phd = false
		t3220.smn = false
		t3220.phds = 0.6
		t3220.iae = false
		t3220.ha = false
		t3220.smod = "WeaponTest"
		t3220.imxd = 72
		t3220.drl = true
		t3220.nvfb = true
		t3220.aatk = false
		t3220.tag = "M1"
		t1049["rbxassetid://17666287806"] = t3220
		end
		do
		local t3222 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2631 = table.create(1)
		do
		local t3223 = { _type = v193, name = "1" }
		local t3224 = { Y = 50, X = 50, Z = 25 }
		t3223.hitbox = t3224
		t3223.when = 450
		t3223.ihbc = false
		v2631[1] = t3223
		end
		t3222.actions = v2631
		t3222.ndfb = false
		t3222.nbfb = false
		t3222._id = "rbxassetid://100947251441923"
		t3222.mat = 2000
		t3222.rpue = false
		t3222.srpn = false
		t3222.punishable = 0
		t3222.name = "RatKingTurnDash"
		do
		local t3225 = { Y = 43, X = 55, Z = 56 }
		t3222.hitbox = t3225
		end
		t3222.fhb = true
		t3222.imdd = 0
		t3222.duih = true
		t3222.rsd = 0
		t3222.umoa = true
		t3222.ibfc = false
		t3222.bfht = 0.3
		t3222.pfh = false
		t3222.pfht = 0.15
		t3222.after = 0
		t3222.dp = false
		t3222.imb = false
		t3222.phd = false
		t3222.smn = false
		t3222.phds = 0
		t3222.iae = false
		t3222.ha = true
		t3222.smod = "RatKingTurnDash"
		t3222.imxd = 204
		t3222.drl = true
		t3222.nvfb = false
		t3222.aatk = false
		t3222.tag = v195
		t1049["rbxassetid://100947251441923"] = t3222
		end
		do
		local t3226 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://12106095892",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1CurvedSwing2"
		}
		do
		local t3227 = { Y = 0, X = 0, Z = 0 }
		t3226.hitbox = t3227
		end
		t3226.fhb = false
		t3226.imdd = 0
		t3226.duih = false
		t3226.rsd = 0
		t3226.umoa = true
		t3226.ibfc = false
		t3226.bfht = 0.3
		t3226.pfh = true
		t3226.pfht = 0.5000000596046448
		t3226.after = 0
		t3226.dp = false
		t3226.imb = false
		t3226.phd = false
		t3226.smn = false
		t3226.phds = 0.6
		t3226.iae = false
		t3226.ha = false
		t3226.smod = "WeaponTest"
		t3226.imxd = 72
		t3226.drl = true
		t3226.nvfb = true
		t3226.aatk = false
		t3226.tag = "M1"
		t1049["rbxassetid://12106095892"] = t3226
		end
		do
		local t3228 = {
			rpd = 0,
			hso = 10,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://132164383275060",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "SilentheartMediumMayhem"
		}
		do
		local t3229 = { Y = 0, X = 0, Z = 0 }
		t3228.hitbox = t3229
		end
		t3228.fhb = true
		t3228.imdd = 0
		t3228.duih = false
		t3228.rsd = 0
		t3228.umoa = true
		t3228.ibfc = false
		t3228.bfht = 0.3
		t3228.pfh = true
		t3228.pfht = 0.15
		t3228.after = 0
		t3228.dp = false
		t3228.imb = false
		t3228.phd = true
		t3228.smn = false
		t3228.phds = 0
		t3228.iae = true
		t3228.ha = false
		t3228.smod = "SilentheartMediumMayhem"
		t3228.imxd = 96
		t3228.drl = true
		t3228.nvfb = false
		t3228.aatk = false
		t3228.tag = v195
		t1049["rbxassetid://132164383275060"] = t3228
		end
		do
		local t3230 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2632 = table.create(1)
		do
		local t3231 = { _type = v193, name = "1" }
		local t3232 = { Y = 31, X = 32, Z = 40 }
		t3231.hitbox = t3232
		t3231.when = 1500
		t3231.ihbc = false
		v2632[1] = t3231
		end
		t3230.actions = v2632
		t3230.ndfb = false
		t3230.nbfb = true
		t3230._id = "rbxassetid://15250125394"
		t3230.mat = 650
		t3230.rpue = false
		t3230.srpn = false
		t3230.punishable = 0
		t3230.name = "EdenstaffCrit"
		do
		local t3233 = { Y = 0, X = 0, Z = 0 }
		t3230.hitbox = t3233
		end
		t3230.fhb = false
		t3230.imdd = 0
		t3230.duih = false
		t3230.rsd = 0
		t3230.umoa = true
		t3230.ibfc = false
		t3230.bfht = 0.3
		t3230.pfh = false
		t3230.pfht = 0.15
		t3230.after = 0
		t3230.dp = false
		t3230.imb = false
		t3230.phd = false
		t3230.smn = false
		t3230.phds = 0
		t3230.iae = true
		t3230.ha = true
		t3230.smod = "Edenstaff"
		t3230.imxd = 204
		t3230.drl = true
		t3230.nvfb = false
		t3230.aatk = false
		t3230.tag = "Critical"
		t1049["rbxassetid://15250125394"] = t3230
		end
		do
		local t3234 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2633 = table.create(1)
		do
		local t3235 = { _type = "Dodge", name = "1" }
		local t3236 = { Y = 25, X = 21, Z = 21 }
		t3235.hitbox = t3236
		t3235.when = 780
		t3235.ihbc = false
		v2633[1] = t3235
		end
		t3234.actions = v2633
		t3234.ndfb = false
		t3234.nbfb = false
		t3234._id = "rbxassetid://10451129790"
		t3234.mat = 2000
		t3234.rpue = false
		t3234.srpn = false
		t3234.punishable = 0
		t3234.name = "BruteSlam"
		do
		local t3237 = { Y = 0, X = 0, Z = 0 }
		t3234.hitbox = t3237
		end
		t3234.fhb = true
		t3234.imdd = 0
		t3234.duih = false
		t3234.rsd = 0
		t3234.umoa = false
		t3234.ibfc = false
		t3234.bfht = 0.3
		t3234.pfh = false
		t3234.pfht = 0.15
		t3234.after = 0
		t3234.dp = false
		t3234.imb = false
		t3234.phd = false
		t3234.smn = false
		t3234.phds = 0
		t3234.iae = false
		t3234.ha = true
		t3234.smod = v194
		t3234.imxd = 75
		t3234.drl = true
		t3234.nvfb = false
		t3234.aatk = false
		t3234.tag = v195
		t1049["rbxassetid://10451129790"] = t3234
		end
		do
		local t3238 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2634 = table.create(1)
		do
		local t3239 = { _type = v193, name = "1" }
		local t3240 = { Y = 12, X = 15, Z = 16 }
		t3239.hitbox = t3240
		t3239.when = 280
		t3239.ihbc = false
		v2634[1] = t3239
		end
		t3238.actions = v2634
		t3238.ndfb = false
		t3238.nbfb = true
		t3238._id = "rbxassetid://71282727175994"
		t3238.mat = 2000
		t3238.rpue = false
		t3238.srpn = false
		t3238.punishable = 0
		t3238.name = "PyreKeeperCritCrouch"
		do
		local t3241 = { Y = 0, X = 0, Z = 0 }
		t3238.hitbox = t3241
		end
		t3238.fhb = true
		t3238.imdd = 0
		t3238.duih = false
		t3238.rsd = 0
		t3238.umoa = false
		t3238.ibfc = false
		t3238.bfht = 0.3
		t3238.pfh = false
		t3238.pfht = 0.15
		t3238.after = 0
		t3238.dp = false
		t3238.imb = false
		t3238.phd = false
		t3238.smn = false
		t3238.phds = 0
		t3238.iae = false
		t3238.ha = true
		t3238.smod = v194
		t3238.imxd = 75
		t3238.drl = true
		t3238.nvfb = false
		t3238.aatk = false
		t3238.tag = "Critical"
		t1049["rbxassetid://71282727175994"] = t3238
		end
		do
		local t3242 = {
			rpd = 0,
			hso = 5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://17108040817",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericPistolRunning"
		}
		do
		local t3243 = { Y = 0, X = 0, Z = 0 }
		t3242.hitbox = t3243
		end
		t3242.fhb = true
		t3242.imdd = 0
		t3242.duih = false
		t3242.rsd = 0
		t3242.umoa = true
		t3242.ibfc = false
		t3242.bfht = 0.3
		t3242.pfh = true
		t3242.pfht = 0.15
		t3242.after = 0
		t3242.dp = false
		t3242.imb = false
		t3242.phd = false
		t3242.smn = false
		t3242.phds = 0
		t3242.iae = true
		t3242.ha = false
		t3242.smod = "WeaponRunningAttackTest"
		t3242.imxd = 72
		t3242.drl = true
		t3242.nvfb = true
		t3242.aatk = false
		t3242.tag = "M1"
		t1049["rbxassetid://17108040817"] = t3242
		end
		do
		local t3244 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2635 = table.create(1)
		do
		local t3245 = { _type = v193, name = "1" }
		local t3246 = { Y = 14, X = 16, Z = 14 }
		t3245.hitbox = t3246
		t3245.when = 300
		t3245.ihbc = false
		v2635[1] = t3245
		end
		t3244.actions = v2635
		t3244.ndfb = false
		t3244.nbfb = true
		t3244._id = "rbxassetid://123780310762764"
		t3244.mat = 2000
		t3244.rpue = false
		t3244.srpn = false
		t3244.punishable = 0
		t3244.name = "ToonsCrit"
		do
		local t3247 = { Y = 0, X = 0, Z = 0 }
		t3244.hitbox = t3247
		end
		t3244.fhb = true
		t3244.imdd = 0
		t3244.duih = false
		t3244.rsd = 0
		t3244.umoa = false
		t3244.ibfc = false
		t3244.bfht = 0.3
		t3244.pfh = false
		t3244.pfht = 0.207
		t3244.after = 0
		t3244.dp = false
		t3244.imb = false
		t3244.phd = false
		t3244.smn = false
		t3244.phds = 0
		t3244.iae = false
		t3244.ha = true
		t3244.smod = "WeaponTest"
		t3244.imxd = 64
		t3244.drl = true
		t3244.nvfb = false
		t3244.aatk = false
		t3244.tag = "Critical"
		t1049["rbxassetid://123780310762764"] = t3244
		end
		do
		local t3248 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2636 = table.create(1)
		do
		local t3249 = { _type = v193, name = "1" }
		local t3250 = { Y = 40, X = 53, Z = 53 }
		t3249.hitbox = t3250
		t3249.when = 500
		t3249.ihbc = false
		v2636[1] = t3249
		end
		t3248.actions = v2636
		t3248.ndfb = false
		t3248.nbfb = true
		t3248._id = "rbxassetid://11183196198"
		t3248.mat = 2000
		t3248.rpue = false
		t3248.srpn = false
		t3248.punishable = 0
		t3248.name = "IceHeroCrit"
		do
		local t3251 = { Y = 0, X = 0, Z = 0 }
		t3248.hitbox = t3251
		end
		t3248.fhb = false
		t3248.imdd = 0
		t3248.duih = false
		t3248.rsd = 0
		t3248.umoa = false
		t3248.ibfc = false
		t3248.bfht = 0.3
		t3248.pfh = false
		t3248.pfht = 0.15
		t3248.after = 0
		t3248.dp = false
		t3248.imb = false
		t3248.phd = false
		t3248.smn = false
		t3248.phds = 0
		t3248.iae = false
		t3248.ha = true
		t3248.smod = v194
		t3248.imxd = 59
		t3248.drl = true
		t3248.nvfb = false
		t3248.aatk = false
		t3248.tag = "Critical"
		t1049["rbxassetid://11183196198"] = t3248
		end
		do
		local t3252 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2637 = table.create(4)
		do
		local t3253 = { _type = v193, name = "1" }
		local t3254 = { Y = 51, X = 51, Z = 50 }
		t3253.hitbox = t3254
		t3253.when = 530
		t3253.ihbc = false
		local t3255 = { _type = v193, name = "4" }
		local t3256 = { Y = 51, X = 51, Z = 50 }
		t3255.hitbox = t3256
		t3255.when = 1980
		t3255.ihbc = false
		local t3257 = { _type = v193, name = "3" }
		local t3258 = { Y = 51, X = 51, Z = 50 }
		t3257.hitbox = t3258
		t3257.when = 1600
		t3257.ihbc = false
		local t3259 = { _type = v193, name = "2" }
		local t3260 = { Y = 51, X = 51, Z = 50 }
		t3259.hitbox = t3260
		t3259.when = 950
		t3259.ihbc = false
		v2637[1] = t3253
		end
		v2637[2] = t3255
		v2637[3] = t3257
		v2637[4] = t3259
		t3252.actions = v2637
		t3252.ndfb = false
		t3252.nbfb = false
		t3252._id = "rbxassetid://87084893315096"
		t3252.mat = 2000
		t3252.rpue = false
		t3252.srpn = false
		t3252.punishable = 0
		t3252.name = "ShogunEightHeavens"
		do
		local t3261 = { Y = 0, X = 0, Z = 0 }
		t3252.hitbox = t3261
		end
		t3252.fhb = false
		t3252.imdd = 0
		t3252.duih = false
		t3252.rsd = 0
		t3252.umoa = false
		t3252.ibfc = false
		t3252.bfht = 0.3
		t3252.pfh = false
		t3252.pfht = 0.15
		t3252.after = 0
		t3252.dp = false
		t3252.imb = false
		t3252.phd = false
		t3252.smn = false
		t3252.phds = 0
		t3252.iae = false
		t3252.ha = true
		t3252.smod = v194
		t3252.imxd = 118
		t3252.drl = true
		t3252.nvfb = false
		t3252.aatk = false
		t3252.tag = v195
		t1049["rbxassetid://87084893315096"] = t3252
		end
		do
		local t3262 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2638 = table.create(1)
		do
		local t3263 = { _type = v193, name = "1" }
		local t3264 = { Y = 11, X = 14, Z = 14 }
		t3263.hitbox = t3264
		t3263.when = 430
		t3263.ihbc = false
		v2638[1] = t3263
		end
		t3262.actions = v2638
		t3262.ndfb = false
		t3262.nbfb = true
		t3262._id = "rbxassetid://7830946229"
		t3262.mat = 2000
		t3262.rpue = false
		t3262.srpn = false
		t3262.punishable = 0
		t3262.name = "ShotelCrit"
		do
		local t3265 = { Y = 0, X = 0, Z = 0 }
		t3262.hitbox = t3265
		end
		t3262.fhb = true
		t3262.imdd = 0
		t3262.duih = false
		t3262.rsd = 0
		t3262.umoa = false
		t3262.ibfc = false
		t3262.bfht = 0.3
		t3262.pfh = false
		t3262.pfht = 0.15
		t3262.after = 0
		t3262.dp = false
		t3262.imb = false
		t3262.phd = false
		t3262.smn = false
		t3262.phds = 0
		t3262.iae = false
		t3262.ha = true
		t3262.smod = v194
		t3262.imxd = 53
		t3262.drl = true
		t3262.nvfb = false
		t3262.aatk = false
		t3262.tag = "Critical"
		t1049["rbxassetid://7830946229"] = t3262
		end
		do
		local t3266 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2639 = table.create(1)
		do
		local t3267 = { _type = v193, name = "1" }
		local t3268 = { Y = 16, X = 16, Z = 16 }
		t3267.hitbox = t3268
		t3267.when = 533
		t3267.ihbc = false
		v2639[1] = t3267
		end
		t3266.actions = v2639
		t3266.ndfb = false
		t3266.nbfb = false
		t3266._id = "rbxassetid://5064195992"
		t3266.mat = 2000
		t3266.rpue = false
		t3266.srpn = false
		t3266.punishable = 0
		t3266.name = "1_GenericGreatAxe1"
		do
		local t3269 = { Y = 0, X = 0, Z = 0 }
		t3266.hitbox = t3269
		end
		t3266.fhb = false
		t3266.imdd = 0
		t3266.duih = false
		t3266.rsd = 0
		t3266.umoa = true
		t3266.ibfc = false
		t3266.bfht = 0.3
		t3266.pfh = true
		t3266.pfht = 0.5
		t3266.after = 0
		t3266.dp = false
		t3266.imb = false
		t3266.phd = false
		t3266.smn = false
		t3266.phds = 0.6
		t3266.iae = false
		t3266.ha = false
		t3266.smod = "WeaponTest"
		t3266.imxd = 72
		t3266.drl = true
		t3266.nvfb = true
		t3266.aatk = false
		t3266.tag = "M1"
		t1049["rbxassetid://5064195992"] = t3266
		end
		do
		local t3270 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://7616407967",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericNavae1"
		}
		do
		local t3271 = { Y = 0, X = 0, Z = 0 }
		t3270.hitbox = t3271
		end
		t3270.fhb = false
		t3270.imdd = 0
		t3270.duih = false
		t3270.rsd = 0
		t3270.umoa = true
		t3270.ibfc = false
		t3270.bfht = 0.6
		t3270.pfh = false
		t3270.pfht = 0.2500000298023224
		t3270.after = 0
		t3270.dp = true
		t3270.imb = false
		t3270.phd = true
		t3270.smn = false
		t3270.phds = 0.2500000298023224
		t3270.iae = false
		t3270.ha = false
		t3270.smod = "WeaponTest"
		t3270.imxd = 72
		t3270.drl = true
		t3270.nvfb = true
		t3270.aatk = false
		t3270.tag = "M1"
		t1049["rbxassetid://7616407967"] = t3270
		end
		do
		local t3272 = { rpd = 0, hso = 10, ieae = false, iapf = false }
		local v2640 = table.create(1)
		do
		local t3273 = { _type = v193, name = "1" }
		local t3274 = { Y = 40, X = 40, Z = 72 }
		t3273.hitbox = t3274
		t3273.when = 600
		t3273.ihbc = false
		v2640[1] = t3273
		end
		t3272.actions = v2640
		t3272.ndfb = false
		t3272.nbfb = false
		t3272._id = "rbxassetid://72778500832762"
		t3272.mat = 2000
		t3272.rpue = false
		t3272.srpn = false
		t3272.punishable = 0
		t3272.name = "RatKingLeapSlash"
		do
		local t3275 = { Y = 0, X = 0, Z = 0 }
		t3272.hitbox = t3275
		end
		t3272.fhb = true
		t3272.imdd = 0
		t3272.duih = false
		t3272.rsd = 0
		t3272.umoa = false
		t3272.ibfc = false
		t3272.bfht = 0.3
		t3272.pfh = true
		t3272.pfht = 0.302
		t3272.after = 0
		t3272.dp = false
		t3272.imb = false
		t3272.phd = true
		t3272.smn = false
		t3272.phds = 0.5000000596046448
		t3272.iae = false
		t3272.ha = true
		t3272.smod = v194
		t3272.imxd = 290
		t3272.drl = true
		t3272.nvfb = false
		t3272.aatk = false
		t3272.tag = v195
		t1049["rbxassetid://72778500832762"] = t3272
		end
		do
		local t3276 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2641 = table.create(1)
		do
		local t3277 = { _type = v193, name = "Release" }
		local t3278 = { Y = 10, X = 14, Z = 12 }
		t3277.hitbox = t3278
		t3277.when = 400
		t3277.ihbc = false
		v2641[1] = t3277
		end
		t3276.actions = v2641
		t3276.ndfb = false
		t3276.nbfb = false
		t3276._id = "rbxassetid://18592047703"
		t3276.mat = 2000
		t3276.rpue = false
		t3276.srpn = false
		t3276.punishable = 0
		t3276.name = "Rupture"
		do
		local t3279 = { Y = 0, X = 0, Z = 0 }
		t3276.hitbox = t3279
		end
		t3276.fhb = true
		t3276.imdd = 0
		t3276.duih = false
		t3276.rsd = 0
		t3276.umoa = false
		t3276.ibfc = false
		t3276.bfht = 0.3
		t3276.pfh = false
		t3276.pfht = 0.15
		t3276.after = 0
		t3276.dp = false
		t3276.imb = false
		t3276.phd = false
		t3276.smn = false
		t3276.phds = 0
		t3276.iae = false
		t3276.ha = false
		t3276.smod = v194
		t3276.imxd = 64
		t3276.drl = true
		t3276.nvfb = false
		t3276.aatk = false
		t3276.tag = "Mantra"
		t1049["rbxassetid://18592047703"] = t3276
		end
		do
		local t3280 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2642 = table.create(1)
		do
		local t3281 = { _type = v193, name = "1" }
		local t3282 = { Y = 25, X = 25, Z = 25 }
		t3281.hitbox = t3282
		t3281.when = 530
		t3281.ihbc = false
		v2642[1] = t3281
		end
		t3280.actions = v2642
		t3280.ndfb = false
		t3280.nbfb = true
		t3280._id = "rbxassetid://13472893499"
		t3280.mat = 2000
		t3280.rpue = false
		t3280.srpn = false
		t3280.punishable = 0
		t3280.name = "IronSlam"
		do
		local t3283 = { Y = 0, X = 0, Z = 0 }
		t3280.hitbox = t3283
		end
		t3280.fhb = true
		t3280.imdd = 0
		t3280.duih = false
		t3280.rsd = 0
		t3280.umoa = true
		t3280.ibfc = false
		t3280.bfht = 0
		t3280.pfh = false
		t3280.pfht = 0.15
		t3280.after = 0
		t3280.dp = false
		t3280.imb = false
		t3280.phd = false
		t3280.smn = false
		t3280.phds = 0
		t3280.iae = false
		t3280.ha = false
		t3280.smod = "IronSlam"
		t3280.imxd = 75
		t3280.drl = true
		t3280.nvfb = false
		t3280.aatk = false
		t3280.tag = "Mantra"
		t1049["rbxassetid://13472893499"] = t3280
		end
		do
		local t3284 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2643 = table.create(1)
		do
		local t3285 = { _type = v193, name = "1" }
		local t3286 = { Y = 14, X = 20, Z = 16 }
		t3285.hitbox = t3286
		t3285.when = 330
		t3285.ihbc = false
		v2643[1] = t3285
		end
		t3284.actions = v2643
		t3284.ndfb = false
		t3284.nbfb = false
		t3284._id = "rbxassetid://12138861998"
		t3284.mat = 2000
		t3284.rpue = false
		t3284.srpn = false
		t3284.punishable = 0
		t3284.name = "MaliceM1_3"
		do
		local t3287 = { Y = 0, X = 0, Z = 0 }
		t3284.hitbox = t3287
		end
		t3284.fhb = false
		t3284.imdd = 0
		t3284.duih = false
		t3284.rsd = 0
		t3284.umoa = true
		t3284.ibfc = false
		t3284.bfht = 0.3
		t3284.pfh = true
		t3284.pfht = 0.5000000596046448
		t3284.after = 0
		t3284.dp = false
		t3284.imb = false
		t3284.phd = false
		t3284.smn = false
		t3284.phds = 0.6
		t3284.iae = false
		t3284.ha = false
		t3284.smod = "WeaponTest"
		t3284.imxd = 72
		t3284.drl = true
		t3284.nvfb = true
		t3284.aatk = false
		t3284.tag = "M1"
		t1049["rbxassetid://12138861998"] = t3284
		end
		do
		local t3288 = {
			rpd = 0,
			hso = 3,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8375571405",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "PressureBlast"
		}
		do
		local t3289 = { Y = 0, X = 0, Z = 0 }
		t3288.hitbox = t3289
		end
		t3288.fhb = true
		t3288.imdd = 0
		t3288.duih = false
		t3288.rsd = 0
		t3288.umoa = true
		t3288.ibfc = false
		t3288.bfht = 0.3
		t3288.pfh = true
		t3288.pfht = 0.15
		t3288.after = 0
		t3288.dp = false
		t3288.imb = false
		t3288.phd = false
		t3288.smn = false
		t3288.phds = 0
		t3288.iae = true
		t3288.ha = false
		t3288.smod = "PressureBlast"
		t3288.imxd = 75
		t3288.drl = true
		t3288.nvfb = false
		t3288.aatk = false
		t3288.tag = "Mantra"
		t1049["rbxassetid://8375571405"] = t3288
		end
		do
		local t3290 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2644 = table.create(1)
		do
		local t3291 = { _type = v193, name = "Release" }
		local t3292 = { Y = 53, X = 53, Z = 53 }
		t3291.hitbox = t3292
		t3291.when = 850
		t3291.ihbc = false
		v2644[1] = t3291
		end
		t3290.actions = v2644
		t3290.ndfb = false
		t3290.nbfb = false
		t3290._id = "rbxassetid://11867360757"
		t3290.mat = 2000
		t3290.rpue = false
		t3290.srpn = false
		t3290.punishable = 0
		t3290.name = "RogueConstructGroundPound"
		do
		local t3293 = { Y = 0, X = 0, Z = 0 }
		t3290.hitbox = t3293
		end
		t3290.fhb = false
		t3290.imdd = 0
		t3290.duih = false
		t3290.rsd = 0
		t3290.umoa = false
		t3290.ibfc = false
		t3290.bfht = 0.3
		t3290.pfh = false
		t3290.pfht = 0.15
		t3290.after = 0
		t3290.dp = false
		t3290.imb = false
		t3290.phd = false
		t3290.smn = false
		t3290.phds = 0
		t3290.iae = false
		t3290.ha = false
		t3290.smod = v194
		t3290.imxd = 86
		t3290.drl = true
		t3290.nvfb = false
		t3290.aatk = false
		t3290.tag = v195
		t1049["rbxassetid://11867360757"] = t3290
		end
		do
		local t3294 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2645 = table.create(1)
		do
		local t3295 = { _type = v193, name = "1" }
		local t3296 = { Y = 10, X = 20, Z = 45 }
		t3295.hitbox = t3296
		t3295.when = 600
		t3295.ihbc = false
		v2645[1] = t3295
		end
		t3294.actions = v2645
		t3294.ndfb = false
		t3294.nbfb = true
		t3294._id = "rbxassetid://100635703599003"
		t3294.mat = 2000
		t3294.rpue = false
		t3294.srpn = false
		t3294.punishable = 0
		t3294.name = "RapierPierce"
		do
		local t3297 = { Y = 0, X = 0, Z = 0 }
		t3294.hitbox = t3297
		end
		t3294.fhb = true
		t3294.imdd = 0
		t3294.duih = false
		t3294.rsd = 0
		t3294.umoa = false
		t3294.ibfc = false
		t3294.bfht = 0.3
		t3294.pfh = false
		t3294.pfht = 0.15
		t3294.after = 0
		t3294.dp = false
		t3294.imb = false
		t3294.phd = false
		t3294.smn = false
		t3294.phds = 0
		t3294.iae = false
		t3294.ha = true
		t3294.smod = v194
		t3294.imxd = 64
		t3294.drl = true
		t3294.nvfb = true
		t3294.aatk = false
		t3294.tag = "Critical"
		t1049["rbxassetid://100635703599003"] = t3294
		end
		do
		local t3298 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2646 = table.create(1)
		do
		local t3299 = { _type = v193, name = "Release" }
		local t3300 = { Y = 10, X = 18, Z = 15 }
		t3299.hitbox = t3300
		t3299.when = 500
		t3299.ihbc = false
		v2646[1] = t3299
		end
		t3298.actions = v2646
		t3298.ndfb = false
		t3298.nbfb = false
		t3298._id = "rbxassetid://6318273143"
		t3298.mat = 1350
		t3298.rpue = false
		t3298.srpn = false
		t3298.punishable = 0
		t3298.name = "ShadowAssault"
		do
		local t3301 = { Y = 19, X = 19, Z = 20 }
		t3298.hitbox = t3301
		end
		t3298.fhb = true
		t3298.imdd = 0
		t3298.duih = true
		t3298.rsd = 0
		t3298.umoa = false
		t3298.ibfc = false
		t3298.bfht = 0.3
		t3298.pfh = false
		t3298.pfht = 0.15
		t3298.after = 0
		t3298.dp = false
		t3298.imb = false
		t3298.phd = false
		t3298.smn = false
		t3298.phds = 0
		t3298.iae = true
		t3298.ha = false
		t3298.smod = v194
		t3298.imxd = 107
		t3298.drl = true
		t3298.nvfb = false
		t3298.aatk = false
		t3298.tag = "Mantra"
		t1049["rbxassetid://6318273143"] = t3298
		end
		do
		local t3302 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2647 = table.create(2)
		do
		local t3303 = { _type = v193, name = "1" }
		local t3304 = { Y = 21, X = 85, Z = 81 }
		t3303.hitbox = t3304
		t3303.when = 820
		t3303.ihbc = false
		local t3305 = { _type = v193, name = "2" }
		local t3306 = { Y = 21, X = 96, Z = 91 }
		t3305.hitbox = t3306
		t3305.when = 1620
		t3305.ihbc = false
		v2647[1] = t3303
		end
		v2647[2] = t3305
		t3302.actions = v2647
		t3302.ndfb = true
		t3302.nbfb = false
		t3302._id = "rbxassetid://118154222392812"
		t3302.mat = 2000
		t3302.rpue = false
		t3302.srpn = false
		t3302.punishable = 0
		t3302.name = "ShogunAerialDoubleSwing"
		do
		local t3307 = { Y = 0, X = 0, Z = 0 }
		t3302.hitbox = t3307
		end
		t3302.fhb = false
		t3302.imdd = 0
		t3302.duih = false
		t3302.rsd = 0
		t3302.umoa = false
		t3302.ibfc = false
		t3302.bfht = 0.3
		t3302.pfh = false
		t3302.pfht = 0.15
		t3302.after = 0
		t3302.dp = false
		t3302.imb = false
		t3302.phd = false
		t3302.smn = false
		t3302.phds = 0
		t3302.iae = false
		t3302.ha = true
		t3302.smod = v194
		t3302.imxd = 118
		t3302.drl = true
		t3302.nvfb = false
		t3302.aatk = false
		t3302.tag = v195
		t1049["rbxassetid://118154222392812"] = t3302
		end
		do
		local t3308 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2648 = table.create(1)
		do
		local t3309 = { _type = v193, name = "1" }
		local t3310 = { Y = 47, X = 50, Z = 50 }
		t3309.hitbox = t3310
		t3309.when = 420
		t3309.ihbc = false
		v2648[1] = t3309
		end
		t3308.actions = v2648
		t3308.ndfb = false
		t3308.nbfb = false
		t3308._id = "rbxassetid://8379406836"
		t3308.mat = 2000
		t3308.rpue = false
		t3308.srpn = false
		t3308.punishable = 0
		t3308.name = "RapidSlashes"
		do
		local t3311 = { Y = 50, X = 60, Z = 60 }
		t3308.hitbox = t3311
		end
		t3308.fhb = false
		t3308.imdd = 0
		t3308.duih = false
		t3308.rsd = 0
		t3308.umoa = true
		t3308.ibfc = false
		t3308.bfht = 0.3
		t3308.pfh = false
		t3308.pfht = 0.353
		t3308.after = 0
		t3308.dp = false
		t3308.imb = false
		t3308.phd = false
		t3308.smn = false
		t3308.phds = 0
		t3308.iae = false
		t3308.ha = false
		t3308.smod = "RapidSlashes"
		t3308.imxd = 185
		t3308.drl = true
		t3308.nvfb = false
		t3308.aatk = false
		t3308.tag = "Mantra"
		t1049["rbxassetid://8379406836"] = t3308
		end
		do
		local t3312 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2649 = table.create(1)
		do
		local t3313 = { _type = v193, name = "1" }
		local t3314 = { Y = 11, X = 11, Z = 11 }
		t3313.hitbox = t3314
		t3313.when = 200
		t3313.ihbc = false
		v2649[1] = t3313
		end
		t3312.actions = v2649
		t3312.ndfb = false
		t3312.nbfb = false
		t3312._id = "rbxassetid://5052240252"
		t3312.mat = 2000
		t3312.rpue = false
		t3312.srpn = false
		t3312.punishable = 0
		t3312.name = "LightningBladeMagnet"
		do
		local t3315 = { Y = 0, X = 0, Z = 0 }
		t3312.hitbox = t3315
		end
		t3312.fhb = false
		t3312.imdd = 0
		t3312.duih = false
		t3312.rsd = 0
		t3312.umoa = false
		t3312.ibfc = false
		t3312.bfht = 0.3
		t3312.pfh = false
		t3312.pfht = 0.15
		t3312.after = 0
		t3312.dp = false
		t3312.imb = false
		t3312.phd = false
		t3312.smn = false
		t3312.phds = 0
		t3312.iae = false
		t3312.ha = false
		t3312.smod = v194
		t3312.imxd = 43
		t3312.drl = true
		t3312.nvfb = false
		t3312.aatk = false
		t3312.tag = v195
		t1049["rbxassetid://5052240252"] = t3312
		end
		do
		local t3316 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2650 = table.create(1)
		do
		local t3317 = { _type = v193, name = "1" }
		local t3318 = { Y = 16.000001907348633, X = 16.000001907348633, Z = 16.000001907348633 }
		t3317.hitbox = t3318
		t3317.when = 200
		t3317.ihbc = false
		v2650[1] = t3317
		end
		t3316.actions = v2650
		t3316.ndfb = false
		t3316.nbfb = false
		t3316._id = "rbxassetid://7612564657"
		t3316.mat = 2000
		t3316.rpue = false
		t3316.srpn = false
		t3316.punishable = 0
		t3316.name = "IceSaber3"
		do
		local t3319 = { Y = 0, X = 0, Z = 0 }
		t3316.hitbox = t3319
		end
		t3316.fhb = true
		t3316.imdd = 0
		t3316.duih = false
		t3316.rsd = 0
		t3316.umoa = false
		t3316.ibfc = false
		t3316.bfht = 0.3
		t3316.pfh = false
		t3316.pfht = 0.15
		t3316.after = 0
		t3316.dp = false
		t3316.imb = false
		t3316.phd = false
		t3316.smn = false
		t3316.phds = 0
		t3316.iae = false
		t3316.ha = false
		t3316.smod = v194
		t3316.imxd = 86
		t3316.drl = true
		t3316.nvfb = false
		t3316.aatk = false
		t3316.tag = v195
		t1049["rbxassetid://7612564657"] = t3316
		end
		do
		local t3320 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2651 = table.create(1)
		do
		local t3321 = { _type = v193, name = "Release" }
		local t3322 = { Y = 25, X = 40, Z = 40 }
		t3321.hitbox = t3322
		t3321.when = 900
		t3321.ihbc = false
		v2651[1] = t3321
		end
		t3320.actions = v2651
		t3320.ndfb = false
		t3320.nbfb = false
		t3320._id = "rbxassetid://11834549387"
		t3320.mat = 2000
		t3320.rpue = false
		t3320.srpn = false
		t3320.punishable = 0
		t3320.name = "RogueConstructStomp"
		do
		local t3323 = { Y = 0, X = 0, Z = 0 }
		t3320.hitbox = t3323
		end
		t3320.fhb = false
		t3320.imdd = 0
		t3320.duih = false
		t3320.rsd = 0
		t3320.umoa = false
		t3320.ibfc = false
		t3320.bfht = 0.3
		t3320.pfh = false
		t3320.pfht = 0.15
		t3320.after = 0
		t3320.dp = false
		t3320.imb = false
		t3320.phd = false
		t3320.smn = false
		t3320.phds = 0
		t3320.iae = false
		t3320.ha = false
		t3320.smod = v194
		t3320.imxd = 86
		t3320.drl = true
		t3320.nvfb = false
		t3320.aatk = false
		t3320.tag = v195
		t1049["rbxassetid://11834549387"] = t3320
		end
		do
		local t3324 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2652 = table.create(1)
		do
		local t3325 = { _type = v193, name = "1" }
		local t3326 = { Y = 14, X = 16, Z = 12 }
		t3325.hitbox = t3326
		t3325.when = 400
		t3325.ihbc = false
		v2652[1] = t3325
		end
		t3324.actions = v2652
		t3324.ndfb = false
		t3324.nbfb = false
		t3324._id = "rbxassetid://117058220308511"
		t3324.mat = 2000
		t3324.rpue = false
		t3324.srpn = false
		t3324.punishable = 0
		t3324.name = "2Inferno2"
		do
		local t3327 = { Y = 0, X = 0, Z = 0 }
		t3324.hitbox = t3327
		end
		t3324.fhb = false
		t3324.imdd = 0
		t3324.duih = false
		t3324.rsd = 0
		t3324.umoa = true
		t3324.ibfc = false
		t3324.bfht = 0.3
		t3324.pfh = true
		t3324.pfht = 0.5000000596046448
		t3324.after = 0
		t3324.dp = false
		t3324.imb = false
		t3324.phd = false
		t3324.smn = false
		t3324.phds = 0.6
		t3324.iae = false
		t3324.ha = false
		t3324.smod = "WeaponTest"
		t3324.imxd = 72
		t3324.drl = true
		t3324.nvfb = true
		t3324.aatk = false
		t3324.tag = "M1"
		t1049["rbxassetid://117058220308511"] = t3324
		end
		do
		local t3328 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2653 = table.create(1)
		do
		local t3329 = { _type = v193, name = "1" }
		local t3330 = { Y = 16, X = 16, Z = 16 }
		t3329.hitbox = t3330
		t3329.when = 533
		t3329.ihbc = false
		v2653[1] = t3329
		end
		t3328.actions = v2653
		t3328.ndfb = false
		t3328.nbfb = false
		t3328._id = "rbxassetid://6675703249"
		t3328.mat = 2000
		t3328.rpue = false
		t3328.srpn = false
		t3328.punishable = 0
		t3328.name = "2_GenericGreatsword2"
		do
		local t3331 = { Y = 0, X = 0, Z = 0 }
		t3328.hitbox = t3331
		end
		t3328.fhb = false
		t3328.imdd = 0
		t3328.duih = false
		t3328.rsd = 0
		t3328.umoa = true
		t3328.ibfc = false
		t3328.bfht = 0.3
		t3328.pfh = true
		t3328.pfht = 0.5
		t3328.after = 0
		t3328.dp = false
		t3328.imb = false
		t3328.phd = false
		t3328.smn = false
		t3328.phds = 0.6
		t3328.iae = false
		t3328.ha = false
		t3328.smod = "WeaponTest"
		t3328.imxd = 72
		t3328.drl = true
		t3328.nvfb = true
		t3328.aatk = false
		t3328.tag = "M1"
		t1049["rbxassetid://6675703249"] = t3328
		end
		do
		local t3332 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2654 = table.create(1)
		do
		local t3333 = { _type = v193, name = "1" }
		local t3334 = { Y = 19, X = 19, Z = 19 }
		t3333.hitbox = t3334
		t3333.when = 500
		t3333.ihbc = false
		v2654[1] = t3333
		end
		t3332.actions = v2654
		t3332.ndfb = false
		t3332.nbfb = false
		t3332._id = "rbxassetid://18742913661"
		t3332.mat = 1100
		t3332.rpue = false
		t3332.srpn = false
		t3332.punishable = 0
		t3332.name = "TableFlip"
		do
		local t3335 = { Y = 0, X = 0, Z = 0 }
		t3332.hitbox = t3335
		end
		t3332.fhb = true
		t3332.imdd = 0
		t3332.duih = false
		t3332.rsd = 0
		t3332.umoa = true
		t3332.ibfc = false
		t3332.bfht = 0.3
		t3332.pfh = false
		t3332.pfht = 0.15
		t3332.after = 0
		t3332.dp = false
		t3332.imb = false
		t3332.phd = false
		t3332.smn = false
		t3332.phds = 0
		t3332.iae = true
		t3332.ha = false
		t3332.smod = "TableFlip"
		t3332.imxd = 75
		t3332.drl = true
		t3332.nvfb = false
		t3332.aatk = false
		t3332.tag = "Mantra"
		t1049["rbxassetid://18742913661"] = t3332
		end
		do
		local t3336 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2655 = table.create(1)
		do
		local t3337 = { _type = v193, name = "1" }
		local t3338 = { Y = 20, X = 25, Z = 20 }
		t3337.hitbox = t3338
		t3337.when = 300
		t3337.ihbc = false
		v2655[1] = t3337
		end
		t3336.actions = v2655
		t3336.ndfb = false
		t3336.nbfb = true
		t3336._id = "rbxassetid://17481296528"
		t3336.mat = 2000
		t3336.rpue = false
		t3336.srpn = false
		t3336.punishable = 0
		t3336.name = "SaintShadow"
		do
		local t3339 = { Y = 0, X = 0, Z = 0 }
		t3336.hitbox = t3339
		end
		t3336.fhb = true
		t3336.imdd = 0
		t3336.duih = false
		t3336.rsd = 0
		t3336.umoa = true
		t3336.ibfc = false
		t3336.bfht = 0.3
		t3336.pfh = false
		t3336.pfht = 0.15
		t3336.after = 0
		t3336.dp = false
		t3336.imb = false
		t3336.phd = false
		t3336.smn = false
		t3336.phds = 0
		t3336.iae = false
		t3336.ha = false
		t3336.smod = "ShadowSaintsworn"
		t3336.imxd = 193
		t3336.drl = true
		t3336.nvfb = false
		t3336.aatk = false
		t3336.tag = "Mantra"
		t1049["rbxassetid://17481296528"] = t3336
		end
		do
		local t3340 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://14435773739",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericPistolShot2\r"
		}
		do
		local t3341 = { Y = 0, X = 0, Z = 0 }
		t3340.hitbox = t3341
		end
		t3340.fhb = false
		t3340.imdd = 0
		t3340.duih = false
		t3340.rsd = 0
		t3340.umoa = true
		t3340.ibfc = false
		t3340.bfht = 0.3
		t3340.pfh = true
		t3340.pfht = 0.5000000596046448
		t3340.after = 0
		t3340.dp = false
		t3340.imb = false
		t3340.phd = false
		t3340.smn = false
		t3340.phds = 0.6
		t3340.iae = false
		t3340.ha = false
		t3340.smod = "WeaponTest"
		t3340.imxd = 72
		t3340.drl = true
		t3340.nvfb = true
		t3340.aatk = false
		t3340.tag = "M1"
		t1049["rbxassetid://14435773739"] = t3340
		end
		do
		local t3342 = { rpd = 0, hso = 25, ieae = false, iapf = false }
		local v2656 = table.create(1)
		do
		local t3343 = { _type = "Dodge", name = "1" }
		local t3344 = { Y = 155, X = 100, Z = 100 }
		t3343.hitbox = t3344
		t3343.when = 530
		t3343.ihbc = false
		v2656[1] = t3343
		end
		t3342.actions = v2656
		t3342.ndfb = false
		t3342.nbfb = false
		t3342._id = "rbxassetid://18967397842"
		t3342.mat = 2000
		t3342.rpue = false
		t3342.srpn = false
		t3342.punishable = 0
		t3342.name = "ENMITYHOMERUN"
		do
		local t3345 = { Y = 0, X = 0, Z = 0 }
		t3342.hitbox = t3345
		end
		t3342.fhb = true
		t3342.imdd = 0
		t3342.duih = false
		t3342.rsd = 0
		t3342.umoa = false
		t3342.ibfc = false
		t3342.bfht = 0.3
		t3342.pfh = false
		t3342.pfht = 0.15
		t3342.after = 0
		t3342.dp = false
		t3342.imb = false
		t3342.phd = false
		t3342.smn = false
		t3342.phds = 0
		t3342.iae = false
		t3342.ha = true
		t3342.smod = v194
		t3342.imxd = 226
		t3342.drl = true
		t3342.nvfb = false
		t3342.aatk = false
		t3342.tag = v195
		t1049["rbxassetid://18967397842"] = t3342
		end
		do
		local t3346 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2657 = table.create(2)
		do
		local t3347 = { _type = v193, name = "1" }
		local t3348 = { Y = 16, X = 16, Z = 27 }
		t3347.hitbox = t3348
		t3347.when = 870
		t3347.ihbc = false
		local t3349 = { _type = v193, name = "2" }
		local t3350 = { Y = 16, X = 20, Z = 28 }
		t3349.hitbox = t3350
		t3349.when = 340
		t3349.ihbc = false
		v2657[1] = t3347
		end
		v2657[2] = t3349
		t3346.actions = v2657
		t3346.ndfb = false
		t3346.nbfb = false
		t3346._id = "rbxassetid://9941118927"
		t3346.mat = 2000
		t3346.rpue = false
		t3346.srpn = false
		t3346.punishable = 0
		t3346.name = "CelestialAssault"
		do
		local t3351 = { Y = 0, X = 0, Z = 0 }
		t3346.hitbox = t3351
		end
		t3346.fhb = false
		t3346.imdd = 0
		t3346.duih = false
		t3346.rsd = 0
		t3346.umoa = false
		t3346.ibfc = false
		t3346.bfht = 0.3
		t3346.pfh = false
		t3346.pfht = 0.15
		t3346.after = 0
		t3346.dp = false
		t3346.imb = false
		t3346.phd = false
		t3346.smn = false
		t3346.phds = 0
		t3346.iae = false
		t3346.ha = false
		t3346.smod = v194
		t3346.imxd = 75
		t3346.drl = true
		t3346.nvfb = false
		t3346.aatk = false
		t3346.tag = "Mantra"
		t1049["rbxassetid://9941118927"] = t3346
		end
		do
		local t3352 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2658 = table.create(1)
		do
		local t3353 = { _type = v193, name = "1" }
		local t3354 = { Y = 14, X = 14, Z = 31 }
		t3353.hitbox = t3354
		t3353.when = 500
		t3353.ihbc = false
		v2658[1] = t3353
		end
		t3352.actions = v2658
		t3352.ndfb = false
		t3352.nbfb = false
		t3352._id = "rbxassetid://6396523003"
		t3352.mat = 2000
		t3352.rpue = false
		t3352.srpn = false
		t3352.punishable = 0
		t3352.name = "CrystalKick"
		do
		local t3355 = { Y = 0, X = 0, Z = 0 }
		t3352.hitbox = t3355
		end
		t3352.fhb = false
		t3352.imdd = 0
		t3352.duih = false
		t3352.rsd = 0
		t3352.umoa = false
		t3352.ibfc = false
		t3352.bfht = 0.3
		t3352.pfh = false
		t3352.pfht = 0.15
		t3352.after = 0
		t3352.dp = false
		t3352.imb = false
		t3352.phd = false
		t3352.smn = false
		t3352.phds = 0
		t3352.iae = false
		t3352.ha = false
		t3352.smod = v194
		t3352.imxd = 107
		t3352.drl = true
		t3352.nvfb = false
		t3352.aatk = false
		t3352.tag = "Mantra"
		t1049["rbxassetid://6396523003"] = t3352
		end
		do
		local t3356 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8183996606",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "GrandJavelin"
		}
		do
		local t3357 = { Y = 0, X = 0, Z = 0 }
		t3356.hitbox = t3357
		end
		t3356.fhb = true
		t3356.imdd = 0
		t3356.duih = false
		t3356.rsd = 0
		t3356.umoa = true
		t3356.ibfc = false
		t3356.bfht = 0.3
		t3356.pfh = false
		t3356.pfht = 0.15
		t3356.after = 0
		t3356.dp = false
		t3356.imb = false
		t3356.phd = false
		t3356.smn = false
		t3356.phds = 0
		t3356.iae = false
		t3356.ha = false
		t3356.smod = "GrandJavelin"
		t3356.imxd = 258
		t3356.drl = true
		t3356.nvfb = false
		t3356.aatk = false
		t3356.tag = "Mantra"
		t1049["rbxassetid://8183996606"] = t3356
		end
		do
		local t3358 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://9225081967",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "PrimadonPunch"
		}
		do
		local t3359 = { Y = 0, X = 0, Z = 0 }
		t3358.hitbox = t3359
		end
		t3358.fhb = true
		t3358.imdd = 0
		t3358.duih = false
		t3358.rsd = 0
		t3358.umoa = true
		t3358.ibfc = false
		t3358.bfht = 0.3
		t3358.pfh = false
		t3358.pfht = 0.15
		t3358.after = 0
		t3358.dp = false
		t3358.imb = false
		t3358.phd = false
		t3358.smn = false
		t3358.phds = 0
		t3358.iae = false
		t3358.ha = false
		t3358.smod = "PrimadonPunch"
		t3358.imxd = 258
		t3358.drl = true
		t3358.nvfb = false
		t3358.aatk = false
		t3358.tag = v195
		t1049["rbxassetid://9225081967"] = t3358
		end
		do
		local t3360 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://7600485223",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1SwordSwing2"
		}
		do
		local t3361 = { Y = 0, X = 0, Z = 0 }
		t3360.hitbox = t3361
		end
		t3360.fhb = false
		t3360.imdd = 0
		t3360.duih = false
		t3360.rsd = 0
		t3360.umoa = true
		t3360.ibfc = false
		t3360.bfht = 0.3
		t3360.pfh = true
		t3360.pfht = 0.5000000596046448
		t3360.after = 0
		t3360.dp = false
		t3360.imb = false
		t3360.phd = false
		t3360.smn = false
		t3360.phds = 0.6
		t3360.iae = false
		t3360.ha = false
		t3360.smod = "WeaponTest"
		t3360.imxd = 72
		t3360.drl = true
		t3360.nvfb = true
		t3360.aatk = false
		t3360.tag = "M1"
		t1049["rbxassetid://7600485223"] = t3360
		end
		do
		local t3362 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2659 = table.create(1)
		do
		local t3363 = { _type = v193, name = "1" }
		local t3364 = { Y = 20, X = 20, Z = 20 }
		t3363.hitbox = t3364
		t3363.when = 550
		t3363.ihbc = false
		v2659[1] = t3363
		end
		t3362.actions = v2659
		t3362.ndfb = false
		t3362.nbfb = true
		t3362._id = "rbxassetid://12071495751"
		t3362.mat = 600
		t3362.rpue = false
		t3362.srpn = false
		t3362.punishable = 0
		t3362.name = "PetrasCritWindup"
		do
		local t3365 = { Y = 0, X = 0, Z = 0 }
		t3362.hitbox = t3365
		end
		t3362.fhb = true
		t3362.imdd = 0
		t3362.duih = false
		t3362.rsd = 0
		t3362.umoa = false
		t3362.ibfc = false
		t3362.bfht = 0.3
		t3362.pfh = false
		t3362.pfht = 0.15
		t3362.after = 0
		t3362.dp = false
		t3362.imb = false
		t3362.phd = false
		t3362.smn = false
		t3362.phds = 0
		t3362.iae = true
		t3362.ha = true
		t3362.smod = v194
		t3362.imxd = 91
		t3362.drl = true
		t3362.nvfb = false
		t3362.aatk = false
		t3362.tag = "Critical"
		t1049["rbxassetid://12071495751"] = t3362
		end
		do
		local t3366 = {
			rpd = 0,
			hso = 3,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8467835626",
			mat = 5000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "IceForgeCast"
		}
		do
		local t3367 = { Y = 0, X = 0, Z = 0 }
		t3366.hitbox = t3367
		end
		t3366.fhb = true
		t3366.imdd = 0
		t3366.duih = false
		t3366.rsd = 0
		t3366.umoa = true
		t3366.ibfc = false
		t3366.bfht = 0.3
		t3366.pfh = false
		t3366.pfht = 0.15
		t3366.after = 0
		t3366.dp = false
		t3366.imb = false
		t3366.phd = false
		t3366.smn = false
		t3366.phds = 0
		t3366.iae = false
		t3366.ha = false
		t3366.smod = "IceForgeCast"
		t3366.imxd = 161
		t3366.drl = true
		t3366.nvfb = false
		t3366.aatk = false
		t3366.tag = "Mantra"
		t1049["rbxassetid://8467835626"] = t3366
		end
		do
		local t3368 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2660 = table.create(2)
		do
		local t3369 = { _type = v193, name = "Release" }
		local t3370 = { Y = 15, X = 14, Z = 14 }
		t3369.hitbox = t3370
		t3369.when = 500
		t3369.ihbc = false
		local t3371 = { _type = v193, name = "2" }
		local t3372 = { Y = 20, X = 16, Z = 15 }
		t3371.hitbox = t3372
		t3371.when = 1700
		t3371.ihbc = false
		v2660[1] = t3369
		end
		v2660[2] = t3371
		t3368.actions = v2660
		t3368.ndfb = false
		t3368.nbfb = true
		t3368._id = "rbxassetid://123056759322514"
		t3368.mat = 2000
		t3368.rpue = false
		t3368.srpn = false
		t3368.punishable = 0
		t3368.name = "SkyreapCrit"
		do
		local t3373 = { Y = 0, X = 0, Z = 0 }
		t3368.hitbox = t3373
		end
		t3368.fhb = true
		t3368.imdd = 0
		t3368.duih = false
		t3368.rsd = 0
		t3368.umoa = false
		t3368.ibfc = false
		t3368.bfht = 0
		t3368.pfh = false
		t3368.pfht = 0.15
		t3368.after = 0
		t3368.dp = false
		t3368.imb = false
		t3368.phd = false
		t3368.smn = false
		t3368.phds = 0
		t3368.iae = false
		t3368.ha = true
		t3368.smod = v194
		t3368.imxd = 53
		t3368.drl = true
		t3368.nvfb = false
		t3368.aatk = false
		t3368.tag = "Critical"
		t1049["rbxassetid://123056759322514"] = t3368
		end
		do
		local t3374 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://133871771843754",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "WealnWoeRunningAttack"
		}
		do
		local t3375 = { Y = 19, X = 16.000001907348633, Z = 16.000001907348633 }
		t3374.hitbox = t3375
		end
		t3374.fhb = true
		t3374.imdd = 0
		t3374.duih = false
		t3374.rsd = 0
		t3374.umoa = true
		t3374.ibfc = false
		t3374.bfht = 0.3
		t3374.pfh = true
		t3374.pfht = 0.15
		t3374.after = 0
		t3374.dp = false
		t3374.imb = false
		t3374.phd = false
		t3374.smn = false
		t3374.phds = 0
		t3374.iae = false
		t3374.ha = false
		t3374.smod = "WeaponRunningAttackTest"
		t3374.imxd = 72
		t3374.drl = true
		t3374.nvfb = true
		t3374.aatk = false
		t3374.tag = "M1"
		t1049["rbxassetid://133871771843754"] = t3374
		end
		do
		local t3376 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2661 = table.create(1)
		do
		local t3377 = { _type = v193, name = "1" }
		local t3378 = { Y = 40, X = 40, Z = 40 }
		t3377.hitbox = t3378
		t3377.when = 300
		t3377.ihbc = false
		v2661[1] = t3377
		end
		t3376.actions = v2661
		t3376.ndfb = false
		t3376.nbfb = true
		t3376._id = "rbxassetid://72826158592698"
		t3376.mat = 2000
		t3376.rpue = false
		t3376.srpn = false
		t3376.punishable = 0
		t3376.name = "UppercutRimbreaker"
		do
		local t3379 = { Y = 0, X = 0, Z = 0 }
		t3376.hitbox = t3379
		end
		t3376.fhb = false
		t3376.imdd = 0
		t3376.duih = false
		t3376.rsd = 0
		t3376.umoa = false
		t3376.ibfc = false
		t3376.bfht = 0.3
		t3376.pfh = false
		t3376.pfht = 0.15
		t3376.after = 0
		t3376.dp = false
		t3376.imb = false
		t3376.phd = false
		t3376.smn = false
		t3376.phds = 0
		t3376.iae = false
		t3376.ha = true
		t3376.smod = v194
		t3376.imxd = 120
		t3376.drl = true
		t3376.nvfb = false
		t3376.aatk = false
		t3376.tag = "Critical"
		t1049["rbxassetid://72826158592698"] = t3376
		end
		do
		local t3380 = { rpd = 0, hso = -6, ieae = false, iapf = false }
		local v2662 = table.create(1)
		do
		local t3381 = { _type = v193, name = "1" }
		local t3382 = { Y = 14, X = 12, Z = 23 }
		t3381.hitbox = t3382
		t3381.when = 600
		t3381.ihbc = false
		v2662[1] = t3381
		end
		t3380.actions = v2662
		t3380.ndfb = false
		t3380.nbfb = false
		t3380._id = "rbxassetid://14976640312"
		t3380.mat = 2000
		t3380.rpue = false
		t3380.srpn = false
		t3380.punishable = 0
		t3380.name = "WhirlingBlade"
		do
		local t3383 = { Y = 12, X = 12, Z = 31 }
		t3380.hitbox = t3383
		end
		t3380.fhb = false
		t3380.imdd = 0
		t3380.duih = true
		t3380.rsd = 0
		t3380.umoa = false
		t3380.ibfc = false
		t3380.bfht = 0.3
		t3380.pfh = false
		t3380.pfht = 0.15
		t3380.after = 0
		t3380.dp = false
		t3380.imb = false
		t3380.phd = false
		t3380.smn = false
		t3380.phds = 0
		t3380.iae = false
		t3380.ha = false
		t3380.smod = v194
		t3380.imxd = 96
		t3380.drl = true
		t3380.nvfb = false
		t3380.aatk = false
		t3380.tag = "Mantra"
		t1049["rbxassetid://14976640312"] = t3380
		end
		do
		local t3384 = {
			rpd = 0,
			hso = 0,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://15214200859",
			mat = 2500,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "RisingThunder"
		}
		do
		local t3385 = { Y = 20, X = 20, Z = 20 }
		t3384.hitbox = t3385
		end
		t3384.fhb = true
		t3384.imdd = 0
		t3384.duih = true
		t3384.rsd = 0
		t3384.umoa = true
		t3384.ibfc = false
		t3384.bfht = 0.3
		t3384.pfh = false
		t3384.pfht = 0.15
		t3384.after = 0
		t3384.dp = false
		t3384.imb = false
		t3384.phd = false
		t3384.smn = false
		t3384.phds = 0
		t3384.iae = true
		t3384.ha = false
		t3384.smod = "RisingThunder"
		t3384.imxd = 86
		t3384.drl = true
		t3384.nvfb = false
		t3384.aatk = false
		t3384.tag = "Mantra"
		t1049["rbxassetid://15214200859"] = t3384
		end
		do
		local t3386 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://103284896140202",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericFangCoil2"
		}
		do
		local t3387 = { Y = 0, X = 0, Z = 0 }
		t3386.hitbox = t3387
		end
		t3386.fhb = false
		t3386.imdd = 0
		t3386.duih = false
		t3386.rsd = 0
		t3386.umoa = true
		t3386.ibfc = false
		t3386.bfht = 0.3
		t3386.pfh = true
		t3386.pfht = 0.5000000596046448
		t3386.after = 0
		t3386.dp = false
		t3386.imb = false
		t3386.phd = false
		t3386.smn = false
		t3386.phds = 0.6
		t3386.iae = false
		t3386.ha = false
		t3386.smod = "WeaponTest"
		t3386.imxd = 72
		t3386.drl = true
		t3386.nvfb = true
		t3386.aatk = false
		t3386.tag = "M1"
		t1049["rbxassetid://103284896140202"] = t3386
		end
		do
		local t3388 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2663 = table.create(1)
		do
		local t3389 = { _type = v193, name = "1" }
		local t3390 = { Y = 72, X = 72, Z = 71 }
		t3389.hitbox = t3390
		t3389.when = 850
		t3389.ihbc = false
		v2663[1] = t3389
		end
		t3388.actions = v2663
		t3388.ndfb = false
		t3388.nbfb = true
		t3388._id = "rbxassetid://18510057229"
		t3388.mat = 2000
		t3388.rpue = false
		t3388.srpn = false
		t3388.punishable = 0
		t3388.name = "SoulthornCrit"
		do
		local t3391 = { Y = 0, X = 0, Z = 0 }
		t3388.hitbox = t3391
		end
		t3388.fhb = false
		t3388.imdd = 0
		t3388.duih = false
		t3388.rsd = 0
		t3388.umoa = false
		t3388.ibfc = false
		t3388.bfht = 0.3
		t3388.pfh = false
		t3388.pfht = 0.15
		t3388.after = 0
		t3388.dp = false
		t3388.imb = false
		t3388.phd = false
		t3388.smn = false
		t3388.phds = 0
		t3388.iae = false
		t3388.ha = true
		t3388.smod = v194
		t3388.imxd = 75
		t3388.drl = true
		t3388.nvfb = false
		t3388.aatk = false
		t3388.tag = "Critical"
		t1049["rbxassetid://18510057229"] = t3388
		end
		do
		local t3392 = {
			rpd = 0,
			hso = 5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://4699358112",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "RunningAttackKatana"
		}
		do
		local t3393 = { Y = 16, X = 14, Z = 20 }
		t3392.hitbox = t3393
		end
		t3392.fhb = true
		t3392.imdd = 0
		t3392.duih = false
		t3392.rsd = 0
		t3392.umoa = true
		t3392.ibfc = false
		t3392.bfht = 0.3
		t3392.pfh = true
		t3392.pfht = 0.15
		t3392.after = 0
		t3392.dp = false
		t3392.imb = false
		t3392.phd = false
		t3392.smn = false
		t3392.phds = 0
		t3392.iae = true
		t3392.ha = false
		t3392.smod = "WeaponRunningAttackTest"
		t3392.imxd = 72
		t3392.drl = true
		t3392.nvfb = true
		t3392.aatk = false
		t3392.tag = "M1"
		t1049["rbxassetid://4699358112"] = t3392
		end
		do
		local t3394 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2664 = table.create(1)
		do
		local t3395 = { _type = v193, name = "1" }
		local t3396 = { Y = 11, X = 16, Z = 14 }
		t3395.hitbox = t3396
		t3395.when = 350
		t3395.ihbc = false
		v2664[1] = t3395
		end
		t3394.actions = v2664
		t3394.ndfb = false
		t3394.nbfb = false
		t3394._id = "rbxassetid://16654113357"
		t3394.mat = 2000
		t3394.rpue = false
		t3394.srpn = false
		t3394.punishable = 0
		t3394.name = "ImperialM1_3"
		do
		local t3397 = { Y = 0, X = 0, Z = 0 }
		t3394.hitbox = t3397
		end
		t3394.fhb = false
		t3394.imdd = 0
		t3394.duih = false
		t3394.rsd = 0
		t3394.umoa = true
		t3394.ibfc = false
		t3394.bfht = 0.3
		t3394.pfh = true
		t3394.pfht = 0.5000000596046448
		t3394.after = 0
		t3394.dp = false
		t3394.imb = false
		t3394.phd = false
		t3394.smn = false
		t3394.phds = 0.6
		t3394.iae = false
		t3394.ha = false
		t3394.smod = "WeaponTest"
		t3394.imxd = 72
		t3394.drl = true
		t3394.nvfb = true
		t3394.aatk = false
		t3394.tag = "M1"
		t1049["rbxassetid://16654113357"] = t3394
		end
		do
		local t3398 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2665 = table.create(1)
		do
		local t3399 = { _type = v193, name = "1" }
		local t3400 = { Y = 10, X = 12, Z = 13 }
		t3399.hitbox = t3400
		t3399.when = 350
		t3399.ihbc = false
		v2665[1] = t3399
		end
		t3398.actions = v2665
		t3398.ndfb = false
		t3398.nbfb = false
		t3398._id = "rbxassetid://11493924588"
		t3398.mat = 2000
		t3398.rpue = false
		t3398.srpn = false
		t3398.punishable = 0
		t3398.name = "ScytheRunning"
		do
		local t3401 = { Y = 10, X = 12, Z = 16 }
		t3398.hitbox = t3401
		end
		t3398.fhb = true
		t3398.imdd = 0
		t3398.duih = true
		t3398.rsd = 0
		t3398.umoa = false
		t3398.ibfc = false
		t3398.bfht = 0.3
		t3398.pfh = true
		t3398.pfht = 0.1
		t3398.after = 0
		t3398.dp = false
		t3398.imb = false
		t3398.phd = false
		t3398.smn = false
		t3398.phds = 0
		t3398.iae = false
		t3398.ha = false
		t3398.smod = "WeaponRunningAttackTest"
		t3398.imxd = 72
		t3398.drl = true
		t3398.nvfb = false
		t3398.aatk = false
		t3398.tag = "M1"
		t1049["rbxassetid://11493924588"] = t3398
		end
		do
		local t3402 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2666 = table.create(1)
		do
		local t3403 = { _type = v193, name = "Release" }
		local t3404 = { Y = 16, X = 16, Z = 16 }
		t3403.hitbox = t3404
		t3403.when = 550
		t3403.ihbc = false
		v2666[1] = t3403
		end
		t3402.actions = v2666
		t3402.ndfb = false
		t3402.nbfb = false
		t3402._id = "rbxassetid://7599175716"
		t3402.mat = 2000
		t3402.rpue = false
		t3402.srpn = false
		t3402.punishable = 0
		t3402.name = "StormcallerSlash"
		do
		local t3405 = { Y = 0, X = 0, Z = 0 }
		t3402.hitbox = t3405
		end
		t3402.fhb = true
		t3402.imdd = 0
		t3402.duih = false
		t3402.rsd = 0
		t3402.umoa = false
		t3402.ibfc = false
		t3402.bfht = 0.3
		t3402.pfh = false
		t3402.pfht = 0.15
		t3402.after = 0
		t3402.dp = false
		t3402.imb = false
		t3402.phd = false
		t3402.smn = false
		t3402.phds = 0
		t3402.iae = false
		t3402.ha = false
		t3402.smod = v194
		t3402.imxd = 43
		t3402.drl = true
		t3402.nvfb = false
		t3402.aatk = false
		t3402.tag = "Mantra"
		t1049["rbxassetid://7599175716"] = t3402
		end
		do
		local t3406 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2667 = table.create(1)
		do
		local t3407 = { _type = v193, name = "1" }
		local t3408 = { Y = 14, X = 23, Z = 27 }
		t3407.hitbox = t3408
		t3407.when = 500
		t3407.ihbc = false
		v2667[1] = t3407
		end
		t3406.actions = v2667
		t3406.ndfb = false
		t3406.nbfb = true
		t3406._id = "rbxassetid://11312302005"
		t3406.mat = 2000
		t3406.rpue = false
		t3406.srpn = false
		t3406.punishable = 0
		t3406.name = "WindHerCrit"
		do
		local t3409 = { Y = 0, X = 0, Z = 0 }
		t3406.hitbox = t3409
		end
		t3406.fhb = true
		t3406.imdd = 0
		t3406.duih = false
		t3406.rsd = 0
		t3406.umoa = true
		t3406.ibfc = false
		t3406.bfht = 0.3
		t3406.pfh = true
		t3406.pfht = 0.15
		t3406.after = 0
		t3406.dp = false
		t3406.imb = false
		t3406.phd = false
		t3406.smn = false
		t3406.phds = 0
		t3406.iae = false
		t3406.ha = true
		t3406.smod = "GaleHeroblade"
		t3406.imxd = 86
		t3406.drl = true
		t3406.nvfb = false
		t3406.aatk = false
		t3406.tag = "Critical"
		t1049["rbxassetid://11312302005"] = t3406
		end
		do
		local t3410 = {
			rpd = 0,
			hso = -5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://93362023058024",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericLegionKataFlourish"
		}
		do
		local t3411 = { Y = 0, X = 0, Z = 0 }
		t3410.hitbox = t3411
		end
		t3410.fhb = false
		t3410.imdd = 0
		t3410.duih = false
		t3410.rsd = 0
		t3410.umoa = true
		t3410.ibfc = false
		t3410.bfht = 0.6
		t3410.pfh = true
		t3410.pfht = 0.2500000298023224
		t3410.after = 0
		t3410.dp = false
		t3410.imb = false
		t3410.phd = false
		t3410.smn = false
		t3410.phds = 0.6
		t3410.iae = true
		t3410.ha = false
		t3410.smod = "WeaponFlourishTest"
		t3410.imxd = 72
		t3410.drl = true
		t3410.nvfb = true
		t3410.aatk = false
		t3410.tag = "M1"
		t1049["rbxassetid://93362023058024"] = t3410
		end
		do
		local t3412 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2668 = table.create(1)
		do
		local t3413 = { _type = v193, name = "1" }
		local t3414 = { Y = 15, X = 19, Z = 24 }
		t3413.hitbox = t3414
		t3413.when = 700
		t3413.ihbc = false
		v2668[1] = t3413
		end
		t3412.actions = v2668
		t3412.ndfb = false
		t3412.nbfb = true
		t3412._id = "rbxassetid://15229223629"
		t3412.mat = 2000
		t3412.rpue = false
		t3412.srpn = false
		t3412.punishable = 0
		t3412.name = "Onslaught"
		do
		local t3415 = { Y = 0, X = 0, Z = 0 }
		t3412.hitbox = t3415
		end
		t3412.fhb = false
		t3412.imdd = 0
		t3412.duih = false
		t3412.rsd = 0
		t3412.umoa = false
		t3412.ibfc = false
		t3412.bfht = 0
		t3412.pfh = true
		t3412.pfht = 0.15
		t3412.after = 0
		t3412.dp = false
		t3412.imb = false
		t3412.phd = false
		t3412.smn = false
		t3412.phds = 0
		t3412.iae = false
		t3412.ha = false
		t3412.smod = v194
		t3412.imxd = 86
		t3412.drl = true
		t3412.nvfb = false
		t3412.aatk = false
		t3412.tag = "Mantra"
		t1049["rbxassetid://15229223629"] = t3412
		end
		do
		local t3416 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://5063313656",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericDaggerRunning"
		}
		do
		local t3417 = { Y = 0, X = 0, Z = 0 }
		t3416.hitbox = t3417
		end
		t3416.fhb = true
		t3416.imdd = 0
		t3416.duih = false
		t3416.rsd = 0
		t3416.umoa = true
		t3416.ibfc = false
		t3416.bfht = 0.3
		t3416.pfh = true
		t3416.pfht = 0.15
		t3416.after = 0
		t3416.dp = false
		t3416.imb = false
		t3416.phd = false
		t3416.smn = false
		t3416.phds = 0
		t3416.iae = false
		t3416.ha = false
		t3416.smod = "WeaponRunningAttackTest"
		t3416.imxd = 72
		t3416.drl = true
		t3416.nvfb = true
		t3416.aatk = false
		t3416.tag = "M1"
		t1049["rbxassetid://5063313656"] = t3416
		end
		do
		local t3418 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2669 = table.create(1)
		do
		local t3419 = { _type = v193, name = "1" }
		local t3420 = { Y = 16, X = 16, Z = 40 }
		t3419.hitbox = t3420
		t3419.when = 400
		t3419.ihbc = false
		v2669[1] = t3419
		end
		t3418.actions = v2669
		t3418.ndfb = false
		t3418.nbfb = false
		t3418._id = "rbxassetid://15433825224"
		t3418.mat = 2000
		t3418.rpue = false
		t3418.srpn = false
		t3418.punishable = 0
		t3418.name = "ElectroCarveMagnet"
		do
		local t3421 = { Y = 0, X = 0, Z = 0 }
		t3418.hitbox = t3421
		end
		t3418.fhb = true
		t3418.imdd = 0
		t3418.duih = false
		t3418.rsd = 0
		t3418.umoa = true
		t3418.ibfc = false
		t3418.bfht = 0.3
		t3418.pfh = false
		t3418.pfht = 0.15
		t3418.after = 0
		t3418.dp = false
		t3418.imb = false
		t3418.phd = false
		t3418.smn = false
		t3418.phds = 0
		t3418.iae = true
		t3418.ha = false
		t3418.smod = "ElectroCarveMagnet"
		t3418.imxd = 204
		t3418.drl = true
		t3418.nvfb = false
		t3418.aatk = false
		t3418.tag = "Mantra"
		t1049["rbxassetid://15433825224"] = t3418
		end
		do
		local t3422 = { rpd = 0, hso = 10, ieae = false, iapf = false }
		local v2670 = table.create(2)
		do
		local t3423 = { _type = v193, name = "1" }
		local t3424 = { Y = 15, X = 24, Z = 21 }
		t3423.hitbox = t3424
		t3423.when = 1300
		t3423.ihbc = false
		local t3425 = { _type = v193, name = "2" }
		local t3426 = { Y = 15, X = 24, Z = 27 }
		t3425.hitbox = t3426
		t3425.when = 500
		t3425.ihbc = false
		v2670[1] = t3423
		end
		v2670[2] = t3425
		t3422.actions = v2670
		t3422.ndfb = false
		t3422.nbfb = true
		t3422._id = "rbxassetid://74575549085897"
		t3422.mat = 2000
		t3422.rpue = false
		t3422.srpn = false
		t3422.punishable = 0
		t3422.name = "FractineCrit"
		do
		local t3427 = { Y = 0, X = 0, Z = 0 }
		t3422.hitbox = t3427
		end
		t3422.fhb = true
		t3422.imdd = 0
		t3422.duih = false
		t3422.rsd = 0
		t3422.umoa = true
		t3422.ibfc = false
		t3422.bfht = 0.3
		t3422.pfh = false
		t3422.pfht = 0.15
		t3422.after = 0
		t3422.dp = false
		t3422.imb = false
		t3422.phd = false
		t3422.smn = false
		t3422.phds = 0
		t3422.iae = false
		t3422.ha = true
		t3422.smod = "Fractine"
		t3422.imxd = 64
		t3422.drl = true
		t3422.nvfb = false
		t3422.aatk = false
		t3422.tag = "Critical"
		t1049["rbxassetid://74575549085897"] = t3422
		end
		do
		local t3428 = { rpd = 0, hso = 2, ieae = false, iapf = false }
		local v2671 = table.create(1)
		do
		local t3429 = { _type = v193, name = "Release" }
		local t3430 = { Y = 38, X = 40, Z = 40 }
		t3429.hitbox = t3430
		t3429.when = 500
		t3429.ihbc = false
		v2671[1] = t3429
		end
		t3428.actions = v2671
		t3428.ndfb = false
		t3428.nbfb = false
		t3428._id = "rbxassetid://6428519131"
		t3428.mat = 2000
		t3428.rpue = false
		t3428.srpn = false
		t3428.punishable = 0
		t3428.name = "DeepSpiderLeftSwing"
		do
		local t3431 = { Y = 0, X = 0, Z = 0 }
		t3428.hitbox = t3431
		end
		t3428.fhb = true
		t3428.imdd = 0
		t3428.duih = false
		t3428.rsd = 0
		t3428.umoa = true
		t3428.ibfc = false
		t3428.bfht = 0.3
		t3428.pfh = false
		t3428.pfht = 0.15
		t3428.after = 0
		t3428.dp = false
		t3428.imb = false
		t3428.phd = false
		t3428.smn = false
		t3428.phds = 0
		t3428.iae = false
		t3428.ha = false
		t3428.smod = "DeepSpiderSwing"
		t3428.imxd = 107
		t3428.drl = true
		t3428.nvfb = false
		t3428.aatk = false
		t3428.tag = v195
		t1049["rbxassetid://6428519131"] = t3428
		end
		do
		local t3432 = { rpd = 300, hso = 0, ieae = false, iapf = false }
		local v2672 = table.create(6)
		do
		local t3433 = { _type = v193, name = "1" }
		local t3434 = { Y = 90, X = 25, Z = 45 }
		t3433.hitbox = t3434
		t3433.when = 900
		t3433.ihbc = false
		local t3435 = { _type = v193, name = "3" }
		local t3436 = { Y = 90, X = 25, Z = 45 }
		t3435.hitbox = t3436
		t3435.when = 1200
		t3435.ihbc = false
		local t3437 = { _type = v193, name = "2" }
		local t3438 = { Y = 90, X = 25, Z = 45 }
		t3437.hitbox = t3438
		t3437.when = 1050
		t3437.ihbc = false
		local t3439 = { _type = v193, name = "5" }
		local t3440 = { Y = 90, X = 25, Z = 45 }
		t3439.hitbox = t3440
		t3439.when = 1500
		t3439.ihbc = false
		local t3441 = { _type = v193, name = "4" }
		local t3442 = { Y = 90, X = 25, Z = 45 }
		t3441.hitbox = t3442
		t3441.when = 1350
		t3441.ihbc = false
		local t3443 = { _type = v193, name = "6" }
		local t3444 = { Y = 90, X = 25, Z = 45 }
		t3443.hitbox = t3444
		t3443.when = 1650
		t3443.ihbc = false
		v2672[1] = t3433
		end
		v2672[2] = t3435
		v2672[3] = t3437
		v2672[4] = t3439
		v2672[5] = t3441
		v2672[6] = t3443
		t3432.actions = v2672
		t3432.ndfb = false
		t3432.nbfb = false
		t3432._id = "rbxassetid://9717753391"
		t3432.mat = 3400
		t3432.rpue = true
		t3432.srpn = false
		t3432.punishable = 0
		t3432.name = "FireBladeStarkindred"
		do
		local t3445 = { Y = 0, X = 0, Z = 0 }
		t3432.hitbox = t3445
		end
		t3432.fhb = true
		t3432.imdd = 0
		t3432.duih = false
		t3432.rsd = 900
		t3432.umoa = false
		t3432.ibfc = false
		t3432.bfht = 0.3
		t3432.pfh = false
		t3432.pfht = 0.15
		t3432.after = 0
		t3432.dp = false
		t3432.imb = false
		t3432.phd = false
		t3432.smn = false
		t3432.phds = 0
		t3432.iae = true
		t3432.ha = false
		t3432.smod = v194
		t3432.imxd = 96
		t3432.drl = true
		t3432.nvfb = false
		t3432.aatk = false
		t3432.tag = "Mantra"
		t1049["rbxassetid://9717753391"] = t3432
		end
		do
		local t3446 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2673 = table.create(1)
		do
		local t3447 = { _type = "Dodge", name = "1" }
		local t3448 = { Y = 102, X = 60, Z = 60 }
		t3447.hitbox = t3448
		t3447.when = 1450
		t3447.ihbc = false
		v2673[1] = t3447
		end
		t3446.actions = v2673
		t3446.ndfb = false
		t3446.nbfb = false
		t3446._id = "rbxassetid://118932415770119"
		t3446.mat = 2000
		t3446.rpue = false
		t3446.srpn = false
		t3446.punishable = 0
		t3446.name = "TitusVault"
		do
		local t3449 = { Y = 0, X = 0, Z = 0 }
		t3446.hitbox = t3449
		end
		t3446.fhb = false
		t3446.imdd = 0
		t3446.duih = false
		t3446.rsd = 0
		t3446.umoa = true
		t3446.ibfc = false
		t3446.bfht = 0.3
		t3446.pfh = false
		t3446.pfht = 0.15
		t3446.after = 0
		t3446.dp = false
		t3446.imb = false
		t3446.phd = false
		t3446.smn = false
		t3446.phds = 0
		t3446.iae = false
		t3446.ha = true
		t3446.smod = "TitusVault"
		t3446.imxd = 215
		t3446.drl = true
		t3446.nvfb = false
		t3446.aatk = false
		t3446.tag = v195
		t1049["rbxassetid://118932415770119"] = t3446
		end
		do
		local t3450 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2674 = table.create(2)
		do
		local t3451 = { _type = v193, name = "1" }
		local t3452 = { Y = 20, X = 24, Z = 24 }
		t3451.hitbox = t3452
		t3451.when = 400
		t3451.ihbc = false
		local t3453 = { _type = v193, name = "2" }
		local t3454 = { Y = 20, X = 24, Z = 24 }
		t3453.hitbox = t3454
		t3453.when = 1150
		t3453.ihbc = false
		v2674[1] = t3451
		end
		v2674[2] = t3453
		t3450.actions = v2674
		t3450.ndfb = false
		t3450.nbfb = false
		t3450._id = "rbxassetid://11438175479"
		t3450.mat = 2000
		t3450.rpue = false
		t3450.srpn = false
		t3450.punishable = 0
		t3450.name = "CrawlerSwipes"
		do
		local t3455 = { Y = 0, X = 0, Z = 0 }
		t3450.hitbox = t3455
		end
		t3450.fhb = true
		t3450.imdd = 0
		t3450.duih = false
		t3450.rsd = 0
		t3450.umoa = false
		t3450.ibfc = false
		t3450.bfht = 0.3
		t3450.pfh = false
		t3450.pfht = 0.15
		t3450.after = 0
		t3450.dp = false
		t3450.imb = false
		t3450.phd = false
		t3450.smn = false
		t3450.phds = 0
		t3450.iae = false
		t3450.ha = true
		t3450.smod = v194
		t3450.imxd = 64
		t3450.drl = true
		t3450.nvfb = false
		t3450.aatk = false
		t3450.tag = v195
		t1049["rbxassetid://11438175479"] = t3450
		end
		do
		local t3456 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2675 = table.create(2)
		do
		local t3457 = { _type = v193, name = "1" }
		local t3458 = { Y = 34, X = 19, Z = 19 }
		t3457.hitbox = t3458
		t3457.when = 400
		t3457.ihbc = false
		local t3459 = { _type = "Dodge", name = "2" }
		local t3460 = { Y = 20, X = 25, Z = 25 }
		t3459.hitbox = t3460
		t3459.when = 900
		t3459.ihbc = false
		v2675[1] = t3457
		end
		v2675[2] = t3459
		t3456.actions = v2675
		t3456.ndfb = false
		t3456.nbfb = true
		t3456._id = "rbxassetid://17119287814"
		t3456.mat = 2000
		t3456.rpue = false
		t3456.srpn = false
		t3456.punishable = 0
		t3456.name = "PyreKeeperCritAerial"
		do
		local t3461 = { Y = 32, X = 32, Z = 32 }
		t3456.hitbox = t3461
		end
		t3456.fhb = false
		t3456.imdd = 0
		t3456.duih = false
		t3456.rsd = 0
		t3456.umoa = false
		t3456.ibfc = false
		t3456.bfht = 0.3
		t3456.pfh = false
		t3456.pfht = 0.15
		t3456.after = 0
		t3456.dp = false
		t3456.imb = false
		t3456.phd = false
		t3456.smn = false
		t3456.phds = 0
		t3456.iae = true
		t3456.ha = true
		t3456.smod = v194
		t3456.imxd = 161
		t3456.drl = true
		t3456.nvfb = false
		t3456.aatk = false
		t3456.tag = "Critical"
		t1049["rbxassetid://17119287814"] = t3456
		end
		do
		local t3462 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2676 = table.create(1)
		do
		local t3463 = { _type = v193, name = "1" }
		local t3464 = { Y = 12, X = 16, Z = 12 }
		t3463.hitbox = t3464
		t3463.when = 300
		t3463.ihbc = false
		v2676[1] = t3463
		end
		t3462.actions = v2676
		t3462.ndfb = false
		t3462.nbfb = false
		t3462._id = "rbxassetid://17197732174"
		t3462.mat = 2000
		t3462.rpue = false
		t3462.srpn = false
		t3462.punishable = 0
		t3462.name = "PyreKeeperM1_3"
		do
		local t3465 = { Y = 0, X = 0, Z = 0 }
		t3462.hitbox = t3465
		end
		t3462.fhb = false
		t3462.imdd = 0
		t3462.duih = false
		t3462.rsd = 0
		t3462.umoa = true
		t3462.ibfc = false
		t3462.bfht = 0.3
		t3462.pfh = true
		t3462.pfht = 0.5000000596046448
		t3462.after = 0
		t3462.dp = false
		t3462.imb = false
		t3462.phd = false
		t3462.smn = false
		t3462.phds = 0.6
		t3462.iae = false
		t3462.ha = false
		t3462.smod = "WeaponTest"
		t3462.imxd = 72
		t3462.drl = true
		t3462.nvfb = true
		t3462.aatk = false
		t3462.tag = "M1"
		t1049["rbxassetid://17197732174"] = t3462
		end
		do
		local t3466 = {
			rpd = 150,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://10621877046",
			mat = 2000,
			rpue = true,
			srpn = false,
			punishable = 0,
			name = "BlindingDawn"
		}
		do
		local t3467 = { Y = 20, X = 60, Z = 60 }
		t3466.hitbox = t3467
		end
		t3466.fhb = false
		t3466.imdd = 0
		t3466.duih = true
		t3466.rsd = 500
		t3466.umoa = true
		t3466.ibfc = false
		t3466.bfht = 0.3
		t3466.pfh = false
		t3466.pfht = 0.15
		t3466.after = 0
		t3466.dp = false
		t3466.imb = false
		t3466.phd = false
		t3466.smn = false
		t3466.phds = 0
		t3466.iae = false
		t3466.ha = false
		t3466.smod = "BlindingDawn"
		t3466.imxd = 172
		t3466.drl = true
		t3466.nvfb = false
		t3466.aatk = false
		t3466.tag = "Mantra"
		t1049["rbxassetid://10621877046"] = t3466
		end
		do
		local t3468 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2677 = table.create(1)
		do
		local t3469 = { _type = v193, name = "1" }
		local t3470 = { Y = 12, X = 14, Z = 25 }
		t3469.hitbox = t3470
		t3469.when = 350
		t3469.ihbc = false
		v2677[1] = t3469
		end
		t3468.actions = v2677
		t3468.ndfb = false
		t3468.nbfb = false
		t3468._id = "rbxassetid://17481300369"
		t3468.mat = 2000
		t3468.rpue = false
		t3468.srpn = false
		t3468.punishable = 0
		t3468.name = "SaintIce"
		do
		local t3471 = { Y = 0, X = 0, Z = 0 }
		t3468.hitbox = t3471
		end
		t3468.fhb = true
		t3468.imdd = 0
		t3468.duih = false
		t3468.rsd = 0
		t3468.umoa = false
		t3468.ibfc = false
		t3468.bfht = 0.3
		t3468.pfh = false
		t3468.pfht = 0.15
		t3468.after = 0
		t3468.dp = false
		t3468.imb = false
		t3468.phd = false
		t3468.smn = false
		t3468.phds = 0
		t3468.iae = false
		t3468.ha = false
		t3468.smod = v194
		t3468.imxd = 75
		t3468.drl = true
		t3468.nvfb = false
		t3468.aatk = false
		t3468.tag = v195
		t1049["rbxassetid://17481300369"] = t3468
		end
		do
		local t3472 = { rpd = 0, hso = 2, ieae = false, iapf = false }
		local v2678 = table.create(1)
		do
		local t3473 = { _type = v193, name = "1" }
		local t3474 = { Y = 14, X = 19, Z = 12 }
		t3473.hitbox = t3474
		t3473.when = 200
		t3473.ihbc = false
		v2678[1] = t3473
		end
		t3472.actions = v2678
		t3472.ndfb = false
		t3472.nbfb = false
		t3472._id = "rbxassetid://84099118348290"
		t3472.mat = 2000
		t3472.rpue = false
		t3472.srpn = false
		t3472.punishable = 0
		t3472.name = "SanguineDive"
		do
		local t3475 = { Y = 0, X = 0, Z = 0 }
		t3472.hitbox = t3475
		end
		t3472.fhb = true
		t3472.imdd = 0
		t3472.duih = false
		t3472.rsd = 0
		t3472.umoa = true
		t3472.ibfc = false
		t3472.bfht = 0.3
		t3472.pfh = false
		t3472.pfht = 0.15
		t3472.after = 0
		t3472.dp = false
		t3472.imb = false
		t3472.phd = false
		t3472.smn = false
		t3472.phds = 0
		t3472.iae = false
		t3472.ha = false
		t3472.smod = "SanguineDive"
		t3472.imxd = 32
		t3472.drl = true
		t3472.nvfb = false
		t3472.aatk = false
		t3472.tag = "Mantra"
		t1049["rbxassetid://84099118348290"] = t3472
		end
		do
		local t3476 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2679 = table.create(1)
		do
		local t3477 = { _type = "Forced Full Dodge", name = "1" }
		local t3478 = { Y = 15, X = 122, Z = 14 }
		t3477.hitbox = t3478
		t3477.when = 1250
		t3477.ihbc = false
		v2679[1] = t3477
		end
		t3476.actions = v2679
		t3476.ndfb = false
		t3476.nbfb = false
		t3476._id = "rbxassetid://118532593654437"
		t3476.mat = 2000
		t3476.rpue = false
		t3476.srpn = false
		t3476.punishable = 0
		t3476.name = "ChorusDivide"
		do
		local t3479 = { Y = 16, X = 121, Z = 18 }
		t3476.hitbox = t3479
		end
		t3476.fhb = false
		t3476.imdd = 0
		t3476.duih = true
		t3476.rsd = 0
		t3476.umoa = false
		t3476.ibfc = false
		t3476.bfht = 0.3
		t3476.pfh = false
		t3476.pfht = 0.15
		t3476.after = 0
		t3476.dp = false
		t3476.imb = false
		t3476.phd = false
		t3476.smn = false
		t3476.phds = 0
		t3476.iae = false
		t3476.ha = false
		t3476.smod = v194
		t3476.imxd = 226
		t3476.drl = true
		t3476.nvfb = false
		t3476.aatk = false
		t3476.tag = "Mantra"
		t1049["rbxassetid://118532593654437"] = t3476
		end
		do
		local t3480 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2680 = table.create(1)
		do
		local t3481 = { _type = v193, name = "Release" }
		local t3482 = { Y = 40, X = 20, Z = 31 }
		t3481.hitbox = t3482
		t3481.when = 450
		t3481.ihbc = false
		v2680[1] = t3481
		end
		t3480.actions = v2680
		t3480.ndfb = false
		t3480.nbfb = false
		t3480._id = "rbxassetid://7639648215"
		t3480.mat = 2000
		t3480.rpue = false
		t3480.srpn = false
		t3480.punishable = 0
		t3480.name = "DeepOwlSwipe1"
		do
		local t3483 = { Y = 0, X = 0, Z = 0 }
		t3480.hitbox = t3483
		end
		t3480.fhb = true
		t3480.imdd = 0
		t3480.duih = false
		t3480.rsd = 0
		t3480.umoa = false
		t3480.ibfc = false
		t3480.bfht = 0.3
		t3480.pfh = false
		t3480.pfht = 0.15
		t3480.after = 0
		t3480.dp = false
		t3480.imb = false
		t3480.phd = false
		t3480.smn = false
		t3480.phds = 0
		t3480.iae = false
		t3480.ha = false
		t3480.smod = v194
		t3480.imxd = 86
		t3480.drl = true
		t3480.nvfb = false
		t3480.aatk = false
		t3480.tag = v195
		t1049["rbxassetid://7639648215"] = t3480
		end
		do
		local t3484 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2681 = table.create(1)
		do
		local t3485 = { _type = v193, name = "Release" }
		local t3486 = { Y = 108, X = 108, Z = 109 }
		t3485.hitbox = t3486
		t3485.when = 450
		t3485.ihbc = false
		v2681[1] = t3485
		end
		t3484.actions = v2681
		t3484.ndfb = false
		t3484.nbfb = false
		t3484._id = "rbxassetid://9726608174"
		t3484.mat = 2000
		t3484.rpue = false
		t3484.srpn = false
		t3484.punishable = 0
		t3484.name = "ContractorGrab"
		do
		local t3487 = { Y = 0, X = 0, Z = 0 }
		t3484.hitbox = t3487
		end
		t3484.fhb = false
		t3484.imdd = 0
		t3484.duih = false
		t3484.rsd = 0
		t3484.umoa = false
		t3484.ibfc = false
		t3484.bfht = 0.3
		t3484.pfh = false
		t3484.pfht = 0.15
		t3484.after = 0
		t3484.dp = false
		t3484.imb = false
		t3484.phd = false
		t3484.smn = false
		t3484.phds = 0
		t3484.iae = true
		t3484.ha = false
		t3484.smod = v194
		t3484.imxd = 140
		t3484.drl = true
		t3484.nvfb = false
		t3484.aatk = false
		t3484.tag = "Mantra"
		t1049["rbxassetid://9726608174"] = t3484
		end
		do
		local t3488 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2682 = table.create(1)
		do
		local t3489 = { _type = v193, name = "1" }
		local t3490 = { Y = 0, X = 0, Z = 0 }
		t3489.hitbox = t3490
		t3489.when = 475
		t3489.ihbc = false
		v2682[1] = t3489
		end
		t3488.actions = v2682
		t3488.ndfb = false
		t3488.nbfb = false
		t3488._id = "rbxassetid://16873988732"
		t3488.mat = 2000
		t3488.rpue = false
		t3488.srpn = false
		t3488.punishable = 0
		t3488.name = "JetstrikerKick"
		do
		local t3491 = { Y = 20, X = 23, Z = 27 }
		t3488.hitbox = t3491
		end
		t3488.fhb = true
		t3488.imdd = 0
		t3488.duih = true
		t3488.rsd = 0
		t3488.umoa = false
		t3488.ibfc = false
		t3488.bfht = 0.3
		t3488.pfh = false
		t3488.pfht = 0.15
		t3488.after = 0
		t3488.dp = false
		t3488.imb = false
		t3488.phd = false
		t3488.smn = false
		t3488.phds = 0
		t3488.iae = false
		t3488.ha = false
		t3488.smod = "JetKick"
		t3488.imxd = 107
		t3488.drl = true
		t3488.nvfb = false
		t3488.aatk = false
		t3488.tag = "Mantra"
		t1049["rbxassetid://16873988732"] = t3488
		end
		do
		local t3492 = { rpd = 0, hso = -10, ieae = false, iapf = false }
		local v2683 = table.create(3)
		do
		local t3493 = { _type = v193, name = "Release" }
		local t3494 = { Y = 25, X = 24, Z = 31 }
		t3493.hitbox = t3494
		t3493.when = 500
		t3493.ihbc = false
		local t3495 = { _type = v193, name = "3" }
		local t3496 = { Y = 25, X = 24, Z = 31 }
		t3495.hitbox = t3496
		t3495.when = 1800
		t3495.ihbc = false
		local t3497 = { _type = v193, name = "2" }
		local t3498 = { Y = 25, X = 24, Z = 31 }
		t3497.hitbox = t3498
		t3497.when = 1150
		t3497.ihbc = false
		v2683[1] = t3493
		end
		v2683[2] = t3495
		v2683[3] = t3497
		t3492.actions = v2683
		t3492.ndfb = false
		t3492.nbfb = false
		t3492._id = "rbxassetid://6728950754"
		t3492.mat = 2000
		t3492.rpue = false
		t3492.srpn = false
		t3492.punishable = 0
		t3492.name = "TerrapodTripleSwipe"
		do
		local t3499 = { Y = 0, X = 0, Z = 0 }
		t3492.hitbox = t3499
		end
		t3492.fhb = false
		t3492.imdd = 0
		t3492.duih = false
		t3492.rsd = 0
		t3492.umoa = false
		t3492.ibfc = false
		t3492.bfht = 0.3
		t3492.pfh = false
		t3492.pfht = 0.15
		t3492.after = 0
		t3492.dp = false
		t3492.imb = false
		t3492.phd = false
		t3492.smn = false
		t3492.phds = 0
		t3492.iae = false
		t3492.ha = false
		t3492.smod = v194
		t3492.imxd = 80
		t3492.drl = true
		t3492.nvfb = false
		t3492.aatk = false
		t3492.tag = v195
		t1049["rbxassetid://6728950754"] = t3492
		end
		do
		local t3500 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://7627854272",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericDagger1"
		}
		do
		local t3501 = { Y = 0, X = 0, Z = 0 }
		t3500.hitbox = t3501
		end
		t3500.fhb = false
		t3500.imdd = 0
		t3500.duih = false
		t3500.rsd = 0
		t3500.umoa = true
		t3500.ibfc = false
		t3500.bfht = 0.6
		t3500.pfh = false
		t3500.pfht = 0.2500000298023224
		t3500.after = 0
		t3500.dp = true
		t3500.imb = false
		t3500.phd = true
		t3500.smn = false
		t3500.phds = 0.6
		t3500.iae = false
		t3500.ha = false
		t3500.smod = "WeaponTest"
		t3500.imxd = 72
		t3500.drl = true
		t3500.nvfb = true
		t3500.aatk = false
		t3500.tag = "M1"
		t1049["rbxassetid://7627854272"] = t3500
		end
		do
		local t3502 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2684 = table.create(1)
		do
		local t3503 = { _type = v193, name = "Release" }
		local t3504 = { Y = 25, X = 28, Z = 25 }
		t3503.hitbox = t3504
		t3503.when = 500
		t3503.ihbc = false
		v2684[1] = t3503
		end
		t3502.actions = v2684
		t3502.ndfb = false
		t3502.nbfb = false
		t3502._id = "rbxassetid://6728862735"
		t3502.mat = 2000
		t3502.rpue = false
		t3502.srpn = false
		t3502.punishable = 0
		t3502.name = "TerrapodStandSwipe"
		do
		local t3505 = { Y = 0, X = 0, Z = 0 }
		t3502.hitbox = t3505
		end
		t3502.fhb = true
		t3502.imdd = 0
		t3502.duih = false
		t3502.rsd = 0
		t3502.umoa = false
		t3502.ibfc = false
		t3502.bfht = 0.3
		t3502.pfh = false
		t3502.pfht = 0.15
		t3502.after = 0
		t3502.dp = false
		t3502.imb = false
		t3502.phd = false
		t3502.smn = false
		t3502.phds = 0
		t3502.iae = false
		t3502.ha = false
		t3502.smod = v194
		t3502.imxd = 60
		t3502.drl = true
		t3502.nvfb = false
		t3502.aatk = false
		t3502.tag = v195
		t1049["rbxassetid://6728862735"] = t3502
		end
		do
		local t3506 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2685 = table.create(1)
		do
		local t3507 = { _type = v193, name = "1" }
		local t3508 = { Y = 11, X = 16, Z = 14 }
		t3507.hitbox = t3508
		t3507.when = 350
		t3507.ihbc = false
		v2685[1] = t3507
		end
		t3506.actions = v2685
		t3506.ndfb = false
		t3506.nbfb = false
		t3506._id = "rbxassetid://16654099937"
		t3506.mat = 2000
		t3506.rpue = false
		t3506.srpn = false
		t3506.punishable = 0
		t3506.name = "ImperialM1_1"
		do
		local t3509 = { Y = 11, X = 16, Z = 14 }
		t3506.hitbox = t3509
		end
		t3506.fhb = false
		t3506.imdd = 0
		t3506.duih = false
		t3506.rsd = 0
		t3506.umoa = true
		t3506.ibfc = false
		t3506.bfht = 0.3
		t3506.pfh = true
		t3506.pfht = 0.5000000596046448
		t3506.after = 0
		t3506.dp = false
		t3506.imb = false
		t3506.phd = false
		t3506.smn = false
		t3506.phds = 0.6
		t3506.iae = false
		t3506.ha = false
		t3506.smod = "WeaponTest"
		t3506.imxd = 72
		t3506.drl = true
		t3506.nvfb = true
		t3506.aatk = false
		t3506.tag = "M1"
		t1049["rbxassetid://16654099937"] = t3506
		end
		do
		local t3510 = { rpd = 0, hso = 9, ieae = false, iapf = false }
		local v2686 = table.create(1)
		do
		local t3511 = { _type = v193, name = "1" }
		local t3512 = { Y = 26, X = 25, Z = 23 }
		t3511.hitbox = t3512
		t3511.when = 0
		t3511.ihbc = false
		v2686[1] = t3511
		end
		t3510.actions = v2686
		t3510.ndfb = false
		t3510.nbfb = false
		t3510._id = "rbxassetid://7794268358"
		t3510.mat = 2000
		t3510.rpue = false
		t3510.srpn = false
		t3510.punishable = 0
		t3510.name = "RisingWind"
		do
		local t3513 = { Y = 0, X = 0, Z = 0 }
		t3510.hitbox = t3513
		end
		t3510.fhb = true
		t3510.imdd = 0
		t3510.duih = false
		t3510.rsd = 0
		t3510.umoa = false
		t3510.ibfc = false
		t3510.bfht = 0.3
		t3510.pfh = false
		t3510.pfht = 0.15
		t3510.after = 0
		t3510.dp = false
		t3510.imb = false
		t3510.phd = false
		t3510.smn = false
		t3510.phds = 0
		t3510.iae = false
		t3510.ha = false
		t3510.smod = v194
		t3510.imxd = 65
		t3510.drl = true
		t3510.nvfb = false
		t3510.aatk = false
		t3510.tag = "Mantra"
		t1049["rbxassetid://7794268358"] = t3510
		end
		do
		local t3514 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://13065094279",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1CurvedSwing3"
		}
		do
		local t3515 = { Y = 0, X = 0, Z = 0 }
		t3514.hitbox = t3515
		end
		t3514.fhb = true
		t3514.imdd = 0
		t3514.duih = false
		t3514.rsd = 0
		t3514.umoa = true
		t3514.ibfc = false
		t3514.bfht = 0.3
		t3514.pfh = false
		t3514.pfht = 0.216
		t3514.after = 0
		t3514.dp = false
		t3514.imb = false
		t3514.phd = false
		t3514.smn = false
		t3514.phds = 0
		t3514.iae = false
		t3514.ha = false
		t3514.smod = "WeaponTest"
		t3514.imxd = 72
		t3514.drl = true
		t3514.nvfb = false
		t3514.aatk = false
		t3514.tag = "M1"
		t1049["rbxassetid://13065094279"] = t3514
		end
		do
		local t3516 = { rpd = 0, hso = 0, ieae = false, iapf = true }
		local v2687 = table.create(1)
		do
		local t3517 = { _type = v193, name = "1" }
		local t3518 = { Y = 268, X = 260, Z = 296 }
		t3517.hitbox = t3518
		t3517.when = 0
		t3517.ihbc = false
		v2687[1] = t3517
		end
		t3516.actions = v2687
		t3516.ndfb = false
		t3516.nbfb = true
		t3516._id = "rbxassetid://102826072183074"
		t3516.mat = 2000
		t3516.rpue = false
		t3516.srpn = false
		t3516.punishable = 0
		t3516.name = "AirCounter"
		do
		local t3519 = { Y = 0, X = 0, Z = 0 }
		t3516.hitbox = t3519
		end
		t3516.fhb = false
		t3516.imdd = 0
		t3516.duih = false
		t3516.rsd = 0
		t3516.umoa = false
		t3516.ibfc = false
		t3516.bfht = 0
		t3516.pfh = false
		t3516.pfht = 0.15
		t3516.after = 0
		t3516.dp = false
		t3516.imb = false
		t3516.phd = false
		t3516.smn = false
		t3516.phds = 0
		t3516.iae = false
		t3516.ha = true
		t3516.smod = v194
		t3516.imxd = 935
		t3516.drl = true
		t3516.nvfb = false
		t3516.aatk = false
		t3516.tag = v195
		t1049["rbxassetid://102826072183074"] = t3516
		end
		do
		local t3520 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2688 = table.create(1)
		do
		local t3521 = { _type = v193, name = "1" }
		local t3522 = { Y = 10, X = 10, Z = 10 }
		t3521.hitbox = t3522
		t3521.when = 400
		t3521.ihbc = false
		v2688[1] = t3521
		end
		t3520.actions = v2688
		t3520.ndfb = false
		t3520.nbfb = false
		t3520._id = "rbxassetid://18675722274"
		t3520.mat = 2000
		t3520.rpue = false
		t3520.srpn = false
		t3520.punishable = 0
		t3520.name = "ChainFollowup"
		do
		local t3523 = { Y = 0, X = 0, Z = 0 }
		t3520.hitbox = t3523
		end
		t3520.fhb = true
		t3520.imdd = 0
		t3520.duih = false
		t3520.rsd = 0
		t3520.umoa = false
		t3520.ibfc = false
		t3520.bfht = 0.3
		t3520.pfh = false
		t3520.pfht = 0.15
		t3520.after = 0
		t3520.dp = false
		t3520.imb = false
		t3520.phd = false
		t3520.smn = false
		t3520.phds = 0
		t3520.iae = false
		t3520.ha = false
		t3520.smod = v194
		t3520.imxd = 72
		t3520.drl = true
		t3520.nvfb = false
		t3520.aatk = false
		t3520.tag = "M1"
		t1049["rbxassetid://18675722274"] = t3520
		end
		do
		local t3524 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://11493923277",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "Scythe_2"
		}
		do
		local t3525 = { Y = 15, X = 20, Z = 25 }
		t3524.hitbox = t3525
		end
		t3524.fhb = false
		t3524.imdd = 0
		t3524.duih = false
		t3524.rsd = 0
		t3524.umoa = true
		t3524.ibfc = false
		t3524.bfht = 0.3
		t3524.pfh = true
		t3524.pfht = 0.5000000596046448
		t3524.after = 0
		t3524.dp = false
		t3524.imb = false
		t3524.phd = false
		t3524.smn = false
		t3524.phds = 0.6
		t3524.iae = false
		t3524.ha = false
		t3524.smod = "Scythe"
		t3524.imxd = 72
		t3524.drl = true
		t3524.nvfb = true
		t3524.aatk = false
		t3524.tag = "M1"
		t1049["rbxassetid://11493923277"] = t3524
		end
		do
		local t3526 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2689 = table.create(1)
		do
		local t3527 = { _type = v193, name = "1" }
		local t3528 = { Y = 16, X = 16, Z = 16 }
		t3527.hitbox = t3528
		t3527.when = 533
		t3527.ihbc = false
		v2689[1] = t3527
		end
		t3526.actions = v2689
		t3526.ndfb = false
		t3526.nbfb = false
		t3526._id = "rbxassetid://106608030834708"
		t3526.mat = 2000
		t3526.rpue = false
		t3526.srpn = false
		t3526.punishable = 0
		t3526.name = "ToonsM1_2"
		do
		local t3529 = { Y = 0, X = 0, Z = 0 }
		t3526.hitbox = t3529
		end
		t3526.fhb = false
		t3526.imdd = 0
		t3526.duih = false
		t3526.rsd = 0
		t3526.umoa = true
		t3526.ibfc = false
		t3526.bfht = 0.3
		t3526.pfh = true
		t3526.pfht = 0.5000000596046448
		t3526.after = 0
		t3526.dp = false
		t3526.imb = false
		t3526.phd = false
		t3526.smn = false
		t3526.phds = 0.6
		t3526.iae = false
		t3526.ha = false
		t3526.smod = "WeaponTest"
		t3526.imxd = 72
		t3526.drl = true
		t3526.nvfb = true
		t3526.aatk = false
		t3526.tag = "M1"
		t1049["rbxassetid://106608030834708"] = t3526
		end
		do
		local t3530 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2690 = table.create(1)
		do
		local t3531 = { _type = v193, name = "1" }
		local t3532 = { Y = 12, X = 16, Z = 20 }
		t3531.hitbox = t3532
		t3531.when = 700
		t3531.ihbc = false
		v2690[1] = t3531
		end
		t3530.actions = v2690
		t3530.ndfb = false
		t3530.nbfb = false
		t3530._id = "rbxassetid://7599400319"
		t3530.mat = 2000
		t3530.rpue = false
		t3530.srpn = false
		t3530.punishable = 0
		t3530.name = "IceSmashFollowup"
		do
		local t3533 = { Y = 0, X = 0, Z = 0 }
		t3530.hitbox = t3533
		end
		t3530.fhb = true
		t3530.imdd = 0
		t3530.duih = false
		t3530.rsd = 0
		t3530.umoa = false
		t3530.ibfc = false
		t3530.bfht = 0.3
		t3530.pfh = false
		t3530.pfht = 0.15
		t3530.after = 0
		t3530.dp = false
		t3530.imb = false
		t3530.phd = false
		t3530.smn = false
		t3530.phds = 0
		t3530.iae = false
		t3530.ha = false
		t3530.smod = v194
		t3530.imxd = 64
		t3530.drl = true
		t3530.nvfb = false
		t3530.aatk = false
		t3530.tag = "Mantra"
		t1049["rbxassetid://7599400319"] = t3530
		end
		do
		local t3534 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2691 = table.create(4)
		do
		local t3535 = { _type = "Jump", name = "1" }
		local t3536 = { Y = 21, X = 32, Z = 31 }
		t3535.hitbox = t3536
		t3535.when = 500
		t3535.ihbc = false
		local t3537 = { _type = "Jump", name = "4" }
		local t3538 = { Y = 21, X = 32, Z = 31 }
		t3537.hitbox = t3538
		t3537.when = 2700
		t3537.ihbc = false
		local t3539 = { _type = v193, name = "3" }
		local t3540 = { Y = 21, X = 32, Z = 31 }
		t3539.hitbox = t3540
		t3539.when = 1900
		t3539.ihbc = false
		local t3541 = { _type = v193, name = "2" }
		local t3542 = { Y = 21, X = 32, Z = 31 }
		t3541.hitbox = t3542
		t3541.when = 1350
		t3541.ihbc = false
		v2691[1] = t3535
		end
		v2691[2] = t3537
		v2691[3] = t3539
		v2691[4] = t3541
		t3534.actions = v2691
		t3534.ndfb = false
		t3534.nbfb = false
		t3534._id = "rbxassetid://112423929319383"
		t3534.mat = 2000
		t3534.rpue = false
		t3534.srpn = false
		t3534.punishable = 0
		t3534.name = "ShogunTripleFang"
		do
		local t3543 = { Y = 0, X = 0, Z = 0 }
		t3534.hitbox = t3543
		end
		t3534.fhb = true
		t3534.imdd = 0
		t3534.duih = false
		t3534.rsd = 0
		t3534.umoa = false
		t3534.ibfc = false
		t3534.bfht = 0.3
		t3534.pfh = false
		t3534.pfht = 0.15
		t3534.after = 0
		t3534.dp = false
		t3534.imb = false
		t3534.phd = false
		t3534.smn = false
		t3534.phds = 0
		t3534.iae = false
		t3534.ha = true
		t3534.smod = v194
		t3534.imxd = 118
		t3534.drl = true
		t3534.nvfb = false
		t3534.aatk = false
		t3534.tag = v195
		t1049["rbxassetid://112423929319383"] = t3534
		end
		do
		local t3544 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2692 = table.create(1)
		do
		local t3545 = { _type = v193, name = "1" }
		local t3546 = { Y = 8.000000953674316, X = 16.000001907348633, Z = 8.000000953674316 }
		t3545.hitbox = t3546
		t3545.when = 200
		t3545.ihbc = false
		v2692[1] = t3545
		end
		t3544.actions = v2692
		t3544.ndfb = false
		t3544.nbfb = false
		t3544._id = "rbxassetid://7612146010"
		t3544.mat = 2000
		t3544.rpue = false
		t3544.srpn = false
		t3544.punishable = 0
		t3544.name = "IceSaber2"
		do
		local t3547 = { Y = 0, X = 0, Z = 0 }
		t3544.hitbox = t3547
		end
		t3544.fhb = true
		t3544.imdd = 0
		t3544.duih = false
		t3544.rsd = 0
		t3544.umoa = false
		t3544.ibfc = false
		t3544.bfht = 0.3
		t3544.pfh = false
		t3544.pfht = 0.15
		t3544.after = 0
		t3544.dp = false
		t3544.imb = false
		t3544.phd = false
		t3544.smn = false
		t3544.phds = 0
		t3544.iae = false
		t3544.ha = false
		t3544.smod = v194
		t3544.imxd = 86
		t3544.drl = true
		t3544.nvfb = false
		t3544.aatk = false
		t3544.tag = v195
		t1049["rbxassetid://7612146010"] = t3544
		end
		do
		local t3548 = { rpd = 300, hso = 0, ieae = false, iapf = false }
		local v2693 = table.create(1)
		do
		local t3549 = { _type = v193, name = "1" }
		local t3550 = { Y = 34, X = 34, Z = 36 }
		t3549.hitbox = t3550
		t3549.when = 450
		t3549.ihbc = false
		v2693[1] = t3549
		end
		t3548.actions = v2693
		t3548.ndfb = false
		t3548.nbfb = false
		t3548._id = "rbxassetid://7620633231"
		t3548.mat = 2000
		t3548.rpue = false
		t3548.srpn = false
		t3548.punishable = 0
		t3548.name = "ShadowRoarWindup"
		do
		local t3551 = { Y = 20, X = 20, Z = 40 }
		t3548.hitbox = t3551
		end
		t3548.fhb = true
		t3548.imdd = 0
		t3548.duih = false
		t3548.rsd = 100
		t3548.umoa = false
		t3548.ibfc = false
		t3548.bfht = 0.3
		t3548.pfh = false
		t3548.pfht = 0.15
		t3548.after = 0
		t3548.dp = false
		t3548.imb = false
		t3548.phd = false
		t3548.smn = false
		t3548.phds = 0
		t3548.iae = false
		t3548.ha = false
		t3548.smod = "ShadowRoar"
		t3548.imxd = 53
		t3548.drl = true
		t3548.nvfb = false
		t3548.aatk = false
		t3548.tag = "Mantra"
		t1049["rbxassetid://7620633231"] = t3548
		end
		do
		local t3552 = { rpd = 0, hso = 4, ieae = false, iapf = false }
		local v2694 = table.create(1)
		do
		local t3553 = { _type = v193, name = "1" }
		local t3554 = { Y = 15, X = 31, Z = 31 }
		t3553.hitbox = t3554
		t3553.when = 0
		t3553.ihbc = false
		v2694[1] = t3553
		end
		t3552.actions = v2694
		t3552.ndfb = false
		t3552.nbfb = false
		t3552._id = "rbxassetid://17665624417"
		t3552.mat = 2000
		t3552.rpue = false
		t3552.srpn = false
		t3552.punishable = 0
		t3552.name = "RhythmAdvance"
		do
		local t3555 = { Y = 0, X = 0, Z = 0 }
		t3552.hitbox = t3555
		end
		t3552.fhb = false
		t3552.imdd = 0
		t3552.duih = false
		t3552.rsd = 0
		t3552.umoa = false
		t3552.ibfc = false
		t3552.bfht = 0.3
		t3552.pfh = false
		t3552.pfht = 0.207
		t3552.after = 0
		t3552.dp = false
		t3552.imb = false
		t3552.phd = false
		t3552.smn = false
		t3552.phds = 0
		t3552.iae = false
		t3552.ha = false
		t3552.smod = v194
		t3552.imxd = 43
		t3552.drl = true
		t3552.nvfb = false
		t3552.aatk = false
		t3552.tag = "Mantra"
		t1049["rbxassetid://17665624417"] = t3552
		end
		do
		local t3556 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2695 = table.create(1)
		do
		local t3557 = { _type = v193, name = "Release" }
		local t3558 = { Y = 15, X = 21, Z = 28 }
		t3557.hitbox = t3558
		t3557.when = 200
		t3557.ihbc = false
		v2695[1] = t3557
		end
		t3556.actions = v2695
		t3556.ndfb = false
		t3556.nbfb = true
		t3556._id = "rbxassetid://12883012690"
		t3556.mat = 2000
		t3556.rpue = false
		t3556.srpn = false
		t3556.punishable = 0
		t3556.name = "GremorianLongSpearCrit"
		do
		local t3559 = { Y = 0, X = 0, Z = 0 }
		t3556.hitbox = t3559
		end
		t3556.fhb = false
		t3556.imdd = 0
		t3556.duih = false
		t3556.rsd = 0
		t3556.umoa = false
		t3556.ibfc = false
		t3556.bfht = 0.3
		t3556.pfh = false
		t3556.pfht = 0.15
		t3556.after = 0
		t3556.dp = false
		t3556.imb = false
		t3556.phd = false
		t3556.smn = false
		t3556.phds = 0
		t3556.iae = false
		t3556.ha = true
		t3556.smod = "GremorianLongSpear"
		t3556.imxd = 312
		t3556.drl = true
		t3556.nvfb = false
		t3556.aatk = false
		t3556.tag = "Critical"
		t1049["rbxassetid://12883012690"] = t3556
		end
		do
		local t3560 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://8161044711",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericGaleKata3"
		}
		do
		local t3561 = { Y = 0, X = 0, Z = 0 }
		t3560.hitbox = t3561
		end
		t3560.fhb = false
		t3560.imdd = 0
		t3560.duih = false
		t3560.rsd = 0
		t3560.umoa = true
		t3560.ibfc = false
		t3560.bfht = 0.6
		t3560.pfh = false
		t3560.pfht = 0.2500000298023224
		t3560.after = 0
		t3560.dp = true
		t3560.imb = false
		t3560.phd = true
		t3560.smn = false
		t3560.phds = 0.2500000298023224
		t3560.iae = false
		t3560.ha = false
		t3560.smod = "WeaponTest"
		t3560.imxd = 72
		t3560.drl = true
		t3560.nvfb = true
		t3560.aatk = false
		t3560.tag = "M1"
		t1049["rbxassetid://8161044711"] = t3560
		end
		do
		local t3562 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2696 = table.create(1)
		do
		local t3563 = { _type = "Dodge", name = "1" }
		local t3564 = { Y = 20, X = 20, Z = 20 }
		t3563.hitbox = t3564
		t3563.when = 300
		t3563.ihbc = false
		v2696[1] = t3563
		end
		t3562.actions = v2696
		t3562.ndfb = false
		t3562.nbfb = false
		t3562._id = "rbxassetid://132988395977398"
		t3562.mat = 2000
		t3562.rpue = false
		t3562.srpn = false
		t3562.punishable = 0
		t3562.name = "ParalyticDustAOE"
		do
		local t3565 = { Y = 0, X = 0, Z = 0 }
		t3562.hitbox = t3565
		end
		t3562.fhb = false
		t3562.imdd = 0
		t3562.duih = false
		t3562.rsd = 0
		t3562.umoa = false
		t3562.ibfc = false
		t3562.bfht = 0.3
		t3562.pfh = false
		t3562.pfht = 0.15
		t3562.after = 0
		t3562.dp = false
		t3562.imb = false
		t3562.phd = false
		t3562.smn = false
		t3562.phds = 0
		t3562.iae = false
		t3562.ha = false
		t3562.smod = v194
		t3562.imxd = 64
		t3562.drl = true
		t3562.nvfb = false
		t3562.aatk = false
		t3562.tag = v195
		t1049["rbxassetid://132988395977398"] = t3562
		end
		do
		local t3566 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2697 = table.create(1)
		do
		local t3567 = { _type = v193, name = "Release" }
		local t3568 = { Y = 0, X = 0, Z = 0 }
		t3567.hitbox = t3568
		t3567.when = 0
		t3567.ihbc = false
		v2697[1] = t3567
		end
		t3566.actions = v2697
		t3566.ndfb = false
		t3566.nbfb = false
		t3566._id = "rbxassetid://15577323908"
		t3566.mat = 2000
		t3566.rpue = false
		t3566.srpn = false
		t3566.punishable = 0
		t3566.name = "KaritaDiveBomb"
		do
		local t3569 = { Y = 14, X = 16, Z = 16 }
		t3566.hitbox = t3569
		end
		t3566.fhb = false
		t3566.imdd = 0
		t3566.duih = true
		t3566.rsd = 0
		t3566.umoa = false
		t3566.ibfc = false
		t3566.bfht = 0.3
		t3566.pfh = false
		t3566.pfht = 0.15
		t3566.after = 0
		t3566.dp = false
		t3566.imb = false
		t3566.phd = false
		t3566.smn = false
		t3566.phds = 0
		t3566.iae = false
		t3566.ha = false
		t3566.smod = v194
		t3566.imxd = 172
		t3566.drl = true
		t3566.nvfb = false
		t3566.aatk = false
		t3566.tag = v195
		t1049["rbxassetid://15577323908"] = t3566
		end
		do
		local t3570 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://95084976730503",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericFangCoilFlourish"
		}
		do
		local t3571 = { Y = 0, X = 0, Z = 0 }
		t3570.hitbox = t3571
		end
		t3570.fhb = false
		t3570.imdd = 0
		t3570.duih = false
		t3570.rsd = 0
		t3570.umoa = true
		t3570.ibfc = false
		t3570.bfht = 0.6
		t3570.pfh = false
		t3570.pfht = 0.2500000298023224
		t3570.after = 0
		t3570.dp = true
		t3570.imb = false
		t3570.phd = true
		t3570.smn = false
		t3570.phds = 0.2500000298023224
		t3570.iae = false
		t3570.ha = false
		t3570.smod = "WeaponFlourishTest"
		t3570.imxd = 72
		t3570.drl = true
		t3570.nvfb = true
		t3570.aatk = false
		t3570.tag = "M1"
		t1049["rbxassetid://95084976730503"] = t3570
		end
		do
		local t3572 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2698 = table.create(1)
		do
		local t3573 = { _type = v193, name = "1" }
		local t3574 = { Y = 101, X = 102, Z = 101 }
		t3573.hitbox = t3574
		t3573.when = 800
		t3573.ihbc = false
		v2698[1] = t3573
		end
		t3572.actions = v2698
		t3572.ndfb = false
		t3572.nbfb = false
		t3572._id = "rbxassetid://137539842058795"
		t3572.mat = 1000
		t3572.rpue = false
		t3572.srpn = false
		t3572.punishable = 0
		t3572.name = "VeinTendrils"
		do
		local t3575 = { Y = 0, X = 0, Z = 0 }
		t3572.hitbox = t3575
		end
		t3572.fhb = false
		t3572.imdd = 0
		t3572.duih = false
		t3572.rsd = 0
		t3572.umoa = false
		t3572.ibfc = false
		t3572.bfht = 0.3
		t3572.pfh = false
		t3572.pfht = 0.15
		t3572.after = 0
		t3572.dp = false
		t3572.imb = false
		t3572.phd = false
		t3572.smn = false
		t3572.phds = 0
		t3572.iae = true
		t3572.ha = false
		t3572.smod = v194
		t3572.imxd = 156
		t3572.drl = true
		t3572.nvfb = false
		t3572.aatk = false
		t3572.tag = "Mantra"
		t1049["rbxassetid://137539842058795"] = t3572
		end
		do
		local t3576 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://131576892263777",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericLegionKata2"
		}
		do
		local t3577 = { Y = 0, X = 0, Z = 0 }
		t3576.hitbox = t3577
		end
		t3576.fhb = false
		t3576.imdd = 0
		t3576.duih = false
		t3576.rsd = 0
		t3576.umoa = true
		t3576.ibfc = false
		t3576.bfht = 0.6
		t3576.pfh = false
		t3576.pfht = 0.2500000298023224
		t3576.after = 0
		t3576.dp = true
		t3576.imb = false
		t3576.phd = true
		t3576.smn = false
		t3576.phds = 0.2500000298023224
		t3576.iae = false
		t3576.ha = false
		t3576.smod = "WeaponTest"
		t3576.imxd = 72
		t3576.drl = true
		t3576.nvfb = true
		t3576.aatk = false
		t3576.tag = "M1"
		t1049["rbxassetid://131576892263777"] = t3576
		end
		do
		local t3578 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2699 = table.create(1)
		do
		local t3579 = { _type = v193, name = "1" }
		local t3580 = { Y = 0, X = 0, Z = 0 }
		t3579.hitbox = t3580
		t3579.when = 350
		t3579.ihbc = false
		v2699[1] = t3579
		end
		t3578.actions = v2699
		t3578.ndfb = false
		t3578.nbfb = false
		t3578._id = "rbxassetid://6030770341"
		t3578.mat = 2000
		t3578.rpue = false
		t3578.srpn = false
		t3578.punishable = 0
		t3578.name = "HeavenlyWind"
		do
		local t3581 = { Y = 152, X = 45, Z = 46 }
		t3578.hitbox = t3581
		end
		t3578.fhb = true
		t3578.imdd = 0
		t3578.duih = true
		t3578.rsd = 0
		t3578.umoa = false
		t3578.ibfc = true
		t3578.bfht = 0.3
		t3578.pfh = false
		t3578.pfht = 0.15
		t3578.after = 0
		t3578.dp = false
		t3578.imb = false
		t3578.phd = false
		t3578.smn = false
		t3578.phds = 0
		t3578.iae = true
		t3578.ha = false
		t3578.smod = "HeavenlyWind"
		t3578.imxd = 161
		t3578.drl = true
		t3578.nvfb = false
		t3578.aatk = false
		t3578.tag = "Mantra"
		t1049["rbxassetid://6030770341"] = t3578
		end
		do
		local t3582 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2700 = table.create(3)
		do
		local t3583 = { _type = "Start Block", name = "1" }
		local t3584 = { Y = 12, X = 14, Z = 27 }
		t3583.hitbox = t3584
		t3583.when = 100
		t3583.ihbc = false
		local t3585 = { _type = v193, name = "3" }
		local t3586 = { Y = 15, X = 18, Z = 50 }
		t3585.hitbox = t3586
		t3585.when = 1300
		t3585.ihbc = false
		local t3587 = { _type = "End Block", name = "2" }
		local t3588 = { Y = 51, X = 53, Z = 56 }
		t3587.hitbox = t3588
		t3587.when = 900
		t3587.ihbc = false
		v2700[1] = t3583
		end
		v2700[2] = t3585
		v2700[3] = t3587
		t3582.actions = v2700
		t3582.ndfb = false
		t3582.nbfb = false
		t3582._id = "rbxassetid://7007974914"
		t3582.mat = 2000
		t3582.rpue = false
		t3582.srpn = false
		t3582.punishable = 0
		t3582.name = "CrazyGuns"
		do
		local t3589 = { Y = 0, X = 0, Z = 0 }
		t3582.hitbox = t3589
		end
		t3582.fhb = true
		t3582.imdd = 0
		t3582.duih = false
		t3582.rsd = 0
		t3582.umoa = false
		t3582.ibfc = false
		t3582.bfht = 0.3
		t3582.pfh = false
		t3582.pfht = 0.15
		t3582.after = 0
		t3582.dp = false
		t3582.imb = false
		t3582.phd = false
		t3582.smn = false
		t3582.phds = 0
		t3582.iae = false
		t3582.ha = false
		t3582.smod = v194
		t3582.imxd = 64
		t3582.drl = true
		t3582.nvfb = false
		t3582.aatk = false
		t3582.tag = v195
		t1049["rbxassetid://7007974914"] = t3582
		end
		do
		local t3590 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://5786525661",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "LightningClones"
		}
		do
		local t3591 = { Y = 0, X = 0, Z = 0 }
		t3590.hitbox = t3591
		end
		t3590.fhb = true
		t3590.imdd = 0
		t3590.duih = false
		t3590.rsd = 0
		t3590.umoa = true
		t3590.ibfc = false
		t3590.bfht = 0.3
		t3590.pfh = false
		t3590.pfht = 0.15
		t3590.after = 0
		t3590.dp = false
		t3590.imb = false
		t3590.phd = true
		t3590.smn = false
		t3590.phds = 0.5000000596046448
		t3590.iae = true
		t3590.ha = false
		t3590.smod = "LightningClones"
		t3590.imxd = 59
		t3590.drl = true
		t3590.nvfb = false
		t3590.aatk = false
		t3590.tag = "Mantra"
		t1049["rbxassetid://5786525661"] = t3590
		end
		do
		local t3592 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2701 = table.create(1)
		do
		local t3593 = { _type = v193, name = "1" }
		local t3594 = { Y = 29, X = 31, Z = 31 }
		t3593.hitbox = t3594
		t3593.when = 400
		t3593.ihbc = false
		v2701[1] = t3593
		end
		t3592.actions = v2701
		t3592.ndfb = false
		t3592.nbfb = false
		t3592._id = "rbxassetid://5773977536"
		t3592.mat = 2000
		t3592.rpue = false
		t3592.srpn = false
		t3592.punishable = 0
		t3592.name = "Chainwarden Pull"
		do
		local t3595 = { Y = 0, X = 0, Z = 0 }
		t3592.hitbox = t3595
		end
		t3592.fhb = true
		t3592.imdd = 0
		t3592.duih = false
		t3592.rsd = 0
		t3592.umoa = false
		t3592.ibfc = false
		t3592.bfht = 0.3
		t3592.pfh = false
		t3592.pfht = 0.15
		t3592.after = 0
		t3592.dp = false
		t3592.imb = false
		t3592.phd = false
		t3592.smn = false
		t3592.phds = 0
		t3592.iae = false
		t3592.ha = false
		t3592.smod = v194
		t3592.imxd = 0
		t3592.drl = true
		t3592.nvfb = false
		t3592.aatk = false
		t3592.tag = v195
		t1049["rbxassetid://5773977536"] = t3592
		end
		do
		local t3596 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://73745318478429",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "CrimsonRainRecall"
		}
		do
		local t3597 = { Y = 0, X = 0, Z = 0 }
		t3596.hitbox = t3597
		end
		t3596.fhb = false
		t3596.imdd = 0
		t3596.duih = false
		t3596.rsd = 0
		t3596.umoa = true
		t3596.ibfc = false
		t3596.bfht = 0.3
		t3596.pfh = false
		t3596.pfht = 0.15
		t3596.after = 0
		t3596.dp = false
		t3596.imb = false
		t3596.phd = false
		t3596.smn = false
		t3596.phds = 0
		t3596.iae = true
		t3596.ha = false
		t3596.smod = "CrimsonRainRecall"
		t3596.imxd = 96
		t3596.drl = true
		t3596.nvfb = false
		t3596.aatk = false
		t3596.tag = "Mantra"
		t1049["rbxassetid://73745318478429"] = t3596
		end
		do
		local t3598 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2702 = table.create(2)
		do
		local t3599 = { _type = v193, name = "1" }
		local t3600 = { Y = 18, X = 20, Z = 31 }
		t3599.hitbox = t3600
		t3599.when = 600
		t3599.ihbc = false
		local t3601 = { _type = v193, name = "2" }
		local t3602 = { Y = 24, X = 32, Z = 31 }
		t3601.hitbox = t3602
		t3601.when = 1600
		t3601.ihbc = false
		v2702[1] = t3599
		end
		v2702[2] = t3601
		t3598.actions = v2702
		t3598.ndfb = false
		t3598.nbfb = true
		t3598._id = "rbxassetid://96388262269233"
		t3598.mat = 2000
		t3598.rpue = false
		t3598.srpn = false
		t3598.punishable = 0
		t3598.name = "HailbreakerCritHit"
		do
		local t3603 = { Y = 0, X = 0, Z = 0 }
		t3598.hitbox = t3603
		end
		t3598.fhb = false
		t3598.imdd = 0
		t3598.duih = false
		t3598.rsd = 0
		t3598.umoa = false
		t3598.ibfc = false
		t3598.bfht = 0.3
		t3598.pfh = false
		t3598.pfht = 0.15
		t3598.after = 0
		t3598.dp = false
		t3598.imb = false
		t3598.phd = true
		t3598.smn = false
		t3598.phds = 3
		t3598.iae = true
		t3598.ha = true
		t3598.smod = v194
		t3598.imxd = 86
		t3598.drl = true
		t3598.nvfb = false
		t3598.aatk = false
		t3598.tag = "Critical"
		t1049["rbxassetid://96388262269233"] = t3598
		end
		do
		local t3604 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6063188218",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericNavae2"
		}
		do
		local t3605 = { Y = 0, X = 0, Z = 0 }
		t3604.hitbox = t3605
		end
		t3604.fhb = false
		t3604.imdd = 0
		t3604.duih = false
		t3604.rsd = 0
		t3604.umoa = true
		t3604.ibfc = false
		t3604.bfht = 0.6
		t3604.pfh = false
		t3604.pfht = 0.2500000298023224
		t3604.after = 0
		t3604.dp = true
		t3604.imb = false
		t3604.phd = true
		t3604.smn = false
		t3604.phds = 0.2500000298023224
		t3604.iae = false
		t3604.ha = false
		t3604.smod = "WeaponTest"
		t3604.imxd = 72
		t3604.drl = true
		t3604.nvfb = true
		t3604.aatk = false
		t3604.tag = "M1"
		t1049["rbxassetid://6063188218"] = t3604
		end
		do
		local t3606 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2703 = table.create(2)
		do
		local t3607 = { _type = "Start Block", name = "1" }
		local t3608 = { Y = 15, X = 18, Z = 24 }
		t3607.hitbox = t3608
		t3607.when = 200
		t3607.ihbc = false
		local t3609 = { _type = "End Block", name = "2" }
		local t3610 = { Y = 103, X = 103, Z = 100 }
		t3609.hitbox = t3610
		t3609.when = 2500
		t3609.ihbc = false
		v2703[1] = t3607
		end
		v2703[2] = t3609
		t3606.actions = v2703
		t3606.ndfb = false
		t3606.nbfb = false
		t3606._id = "rbxassetid://11638263796"
		t3606.mat = 2000
		t3606.rpue = false
		t3606.srpn = false
		t3606.punishable = 0
		t3606.name = "MechaGatling"
		do
		local t3611 = { Y = 12, X = 19, Z = 25 }
		t3606.hitbox = t3611
		end
		t3606.fhb = true
		t3606.imdd = 0
		t3606.duih = true
		t3606.rsd = 0
		t3606.umoa = false
		t3606.ibfc = false
		t3606.bfht = 0.3
		t3606.pfh = false
		t3606.pfht = 0.15
		t3606.after = 0
		t3606.dp = false
		t3606.imb = false
		t3606.phd = false
		t3606.smn = false
		t3606.phds = 0
		t3606.iae = true
		t3606.ha = false
		t3606.smod = v194
		t3606.imxd = 150
		t3606.drl = true
		t3606.nvfb = false
		t3606.aatk = false
		t3606.tag = "Mantra"
		t1049["rbxassetid://11638263796"] = t3606
		end
		do
		local t3612 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2704 = table.create(2)
		do
		local t3613 = { _type = "Start Block", name = "1" }
		local t3614 = { Y = 36, X = 36, Z = 36 }
		t3613.hitbox = t3614
		t3613.when = 450
		t3613.ihbc = false
		local t3615 = { _type = "End Block", name = "2" }
		local t3616 = { Y = 50, X = 53, Z = 51 }
		t3615.hitbox = t3616
		t3615.when = 1150
		t3615.ihbc = false
		v2704[1] = t3613
		end
		v2704[2] = t3615
		t3612.actions = v2704
		t3612.ndfb = false
		t3612.nbfb = false
		t3612._id = "rbxassetid://137594192318552"
		t3612.mat = 2000
		t3612.rpue = false
		t3612.srpn = false
		t3612.punishable = 0
		t3612.name = "Impel"
		do
		local t3617 = { Y = 0, X = 0, Z = 0 }
		t3612.hitbox = t3617
		end
		t3612.fhb = false
		t3612.imdd = 0
		t3612.duih = false
		t3612.rsd = 0
		t3612.umoa = false
		t3612.ibfc = false
		t3612.bfht = 0.3
		t3612.pfh = false
		t3612.pfht = 0.15
		t3612.after = 0
		t3612.dp = false
		t3612.imb = false
		t3612.phd = false
		t3612.smn = false
		t3612.phds = 0
		t3612.iae = false
		t3612.ha = false
		t3612.smod = v194
		t3612.imxd = 53
		t3612.drl = true
		t3612.nvfb = false
		t3612.aatk = false
		t3612.tag = "Mantra"
		t1049["rbxassetid://137594192318552"] = t3612
		end
		do
		local t3618 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2705 = table.create(1)
		do
		local t3619 = { _type = "Dodge", name = "Release" }
		local t3620 = { Y = 29, X = 15, Z = 31 }
		t3619.hitbox = t3620
		t3619.when = 600
		t3619.ihbc = false
		v2705[1] = t3619
		end
		t3618.actions = v2705
		t3618.ndfb = false
		t3618.nbfb = false
		t3618._id = "rbxassetid://8228293862"
		t3618.mat = 2000
		t3618.rpue = false
		t3618.srpn = false
		t3618.punishable = 0
		t3618.name = "KingCroccoPoisonBreath"
		do
		local t3621 = { Y = 0, X = 0, Z = 0 }
		t3618.hitbox = t3621
		end
		t3618.fhb = true
		t3618.imdd = 0
		t3618.duih = false
		t3618.rsd = 0
		t3618.umoa = false
		t3618.ibfc = false
		t3618.bfht = 0.3
		t3618.pfh = false
		t3618.pfht = 0.15
		t3618.after = 0
		t3618.dp = false
		t3618.imb = false
		t3618.phd = false
		t3618.smn = false
		t3618.phds = 0
		t3618.iae = false
		t3618.ha = false
		t3618.smod = v194
		t3618.imxd = 86
		t3618.drl = true
		t3618.nvfb = false
		t3618.aatk = false
		t3618.tag = v195
		t1049["rbxassetid://8228293862"] = t3618
		end
		do
		local t3622 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2706 = table.create(1)
		do
		local t3623 = { _type = v193, name = "1" }
		local t3624 = { Y = 16, X = 16, Z = 16 }
		t3623.hitbox = t3624
		t3623.when = 533
		t3623.ihbc = false
		v2706[1] = t3623
		end
		t3622.actions = v2706
		t3622.ndfb = false
		t3622.nbfb = false
		t3622._id = "rbxassetid://7627372304"
		t3622.mat = 2000
		t3622.rpue = false
		t3622.srpn = false
		t3622.punishable = 0
		t3622.name = "2_GenericSpear1"
		do
		local t3625 = { Y = 0, X = 0, Z = 0 }
		t3622.hitbox = t3625
		end
		t3622.fhb = false
		t3622.imdd = 0
		t3622.duih = false
		t3622.rsd = 0
		t3622.umoa = true
		t3622.ibfc = false
		t3622.bfht = 0.3
		t3622.pfh = true
		t3622.pfht = 0.5
		t3622.after = 0
		t3622.dp = false
		t3622.imb = false
		t3622.phd = false
		t3622.smn = false
		t3622.phds = 0.6
		t3622.iae = false
		t3622.ha = false
		t3622.smod = "WeaponTest"
		t3622.imxd = 72
		t3622.drl = true
		t3622.nvfb = true
		t3622.aatk = false
		t3622.tag = "M1"
		t1049["rbxassetid://7627372304"] = t3622
		end
		do
		local t3626 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2707 = table.create(2)
		do
		local t3627 = { _type = "Start Block", name = "1" }
		local t3628 = { Y = 30, X = 30, Z = 30 }
		t3627.hitbox = t3628
		t3627.when = 300
		t3627.ihbc = false
		local t3629 = { _type = "End Block", name = "2" }
		local t3630 = { Y = 83, X = 88, Z = 84 }
		t3629.hitbox = t3630
		t3629.when = 900
		t3629.ihbc = false
		v2707[1] = t3627
		end
		v2707[2] = t3629
		t3626.actions = v2707
		t3626.ndfb = false
		t3626.nbfb = true
		t3626._id = "rbxassetid://11308969885"
		t3626.mat = 2000
		t3626.rpue = false
		t3626.srpn = false
		t3626.punishable = 0
		t3626.name = "FireHeroCrit"
		do
		local t3631 = { Y = 0, X = 0, Z = 0 }
		t3626.hitbox = t3631
		end
		t3626.fhb = false
		t3626.imdd = 0
		t3626.duih = false
		t3626.rsd = 0
		t3626.umoa = false
		t3626.ibfc = false
		t3626.bfht = 0.6
		t3626.pfh = false
		t3626.pfht = 0.15
		t3626.after = 0
		t3626.dp = false
		t3626.imb = false
		t3626.phd = false
		t3626.smn = false
		t3626.phds = 0
		t3626.iae = true
		t3626.ha = true
		t3626.smod = v194
		t3626.imxd = 59
		t3626.drl = true
		t3626.nvfb = false
		t3626.aatk = false
		t3626.tag = "Critical"
		t1049["rbxassetid://11308969885"] = t3626
		end
		do
		local t3632 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2708 = table.create(1)
		do
		local t3633 = { _type = v193, name = "1" }
		local t3634 = { Y = 20, X = 19, Z = 24 }
		t3633.hitbox = t3634
		t3633.when = 875
		t3633.ihbc = false
		v2708[1] = t3633
		end
		t3632.actions = v2708
		t3632.ndfb = false
		t3632.nbfb = true
		t3632._id = "rbxassetid://11959603858"
		t3632.mat = 2000
		t3632.rpue = false
		t3632.srpn = false
		t3632.punishable = 0
		t3632.name = "EclipseKick"
		do
		local t3635 = { Y = 0, X = 0, Z = 0 }
		t3632.hitbox = t3635
		end
		t3632.fhb = false
		t3632.imdd = 0
		t3632.duih = false
		t3632.rsd = 0
		t3632.umoa = false
		t3632.ibfc = false
		t3632.bfht = 0
		t3632.pfh = false
		t3632.pfht = 0.15
		t3632.after = 0
		t3632.dp = false
		t3632.imb = false
		t3632.phd = false
		t3632.smn = false
		t3632.phds = 0
		t3632.iae = false
		t3632.ha = true
		t3632.smod = v194
		t3632.imxd = 86
		t3632.drl = true
		t3632.nvfb = true
		t3632.aatk = false
		t3632.tag = "Mantra"
		t1049["rbxassetid://11959603858"] = t3632
		end
		do
		local t3636 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2709 = table.create(1)
		do
		local t3637 = { _type = v193, name = "Release" }
		local t3638 = { Y = 20, X = 20, Z = 20 }
		t3637.hitbox = t3638
		t3637.when = 500
		t3637.ihbc = false
		v2709[1] = t3637
		end
		t3636.actions = v2709
		t3636.ndfb = false
		t3636.nbfb = false
		t3636._id = "rbxassetid://12564120372"
		t3636.mat = 2000
		t3636.rpue = false
		t3636.srpn = false
		t3636.punishable = 0
		t3636.name = "GroundSlideSilentheart"
		do
		local t3639 = { Y = 0, X = 0, Z = 0 }
		t3636.hitbox = t3639
		end
		t3636.fhb = false
		t3636.imdd = 0
		t3636.duih = false
		t3636.rsd = 0
		t3636.umoa = true
		t3636.ibfc = false
		t3636.bfht = 0.3
		t3636.pfh = false
		t3636.pfht = 0.2500000298023224
		t3636.after = 0
		t3636.dp = false
		t3636.imb = false
		t3636.phd = true
		t3636.smn = false
		t3636.phds = 0.21
		t3636.iae = false
		t3636.ha = false
		t3636.smod = "GroundSlideSilentheart"
		t3636.imxd = 201
		t3636.drl = true
		t3636.nvfb = false
		t3636.aatk = false
		t3636.tag = v195
		t1049["rbxassetid://12564120372"] = t3636
		end
		do
		local t3640 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2710 = table.create(1)
		do
		local t3641 = { _type = v193, name = "1" }
		local t3642 = { Y = 51, X = 53, Z = 80 }
		t3641.hitbox = t3642
		t3641.when = 450
		t3641.ihbc = false
		v2710[1] = t3641
		end
		t3640.actions = v2710
		t3640.ndfb = false
		t3640.nbfb = false
		t3640._id = "rbxassetid://7014547998"
		t3640.mat = 2000
		t3640.rpue = false
		t3640.srpn = false
		t3640.punishable = 0
		t3640.name = "KaidoWhip"
		do
		local t3643 = { Y = 0, X = 0, Z = 0 }
		t3640.hitbox = t3643
		end
		t3640.fhb = true
		t3640.imdd = 0
		t3640.duih = false
		t3640.rsd = 0
		t3640.umoa = false
		t3640.ibfc = false
		t3640.bfht = 0.3
		t3640.pfh = false
		t3640.pfht = 0.15
		t3640.after = 0
		t3640.dp = false
		t3640.imb = false
		t3640.phd = false
		t3640.smn = false
		t3640.phds = 0
		t3640.iae = false
		t3640.ha = true
		t3640.smod = v194
		t3640.imxd = 204
		t3640.drl = true
		t3640.nvfb = false
		t3640.aatk = false
		t3640.tag = v195
		t1049["rbxassetid://7014547998"] = t3640
		end
		do
		local t3644 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2711 = table.create(1)
		do
		local t3645 = { _type = v193, name = "Release" }
		local t3646 = { Y = 25, X = 25, Z = 25 }
		t3645.hitbox = t3646
		t3645.when = 250
		t3645.ihbc = false
		v2711[1] = t3645
		end
		t3644.actions = v2711
		t3644.ndfb = false
		t3644.nbfb = true
		t3644._id = "rbxassetid://17293877605"
		t3644.mat = 2000
		t3644.rpue = false
		t3644.srpn = false
		t3644.punishable = 0
		t3644.name = "WardensBladeCrit2"
		do
		local t3647 = { Y = 0, X = 0, Z = 0 }
		t3644.hitbox = t3647
		end
		t3644.fhb = false
		t3644.imdd = 0
		t3644.duih = false
		t3644.rsd = 0
		t3644.umoa = false
		t3644.ibfc = false
		t3644.bfht = 0.3
		t3644.pfh = false
		t3644.pfht = 0.15
		t3644.after = 0
		t3644.dp = false
		t3644.imb = false
		t3644.phd = false
		t3644.smn = false
		t3644.phds = 0
		t3644.iae = false
		t3644.ha = true
		t3644.smod = v194
		t3644.imxd = 75
		t3644.drl = true
		t3644.nvfb = false
		t3644.aatk = false
		t3644.tag = "Critical"
		t1049["rbxassetid://17293877605"] = t3644
		end
		do
		local t3648 = { rpd = 150, hso = -16, ieae = false, iapf = false }
		local v2712 = table.create(2)
		do
		local t3649 = { _type = "Start Block", name = "Release" }
		local t3650 = { Y = 40, X = 40, Z = 40 }
		t3649.hitbox = t3650
		t3649.when = 900
		t3649.ihbc = false
		local t3651 = { _type = "End Block", name = "2" }
		local t3652 = { Y = 75, X = 72, Z = 71 }
		t3651.hitbox = t3652
		t3651.when = 2000
		t3651.ihbc = false
		v2712[1] = t3649
		end
		v2712[2] = t3651
		t3648.actions = v2712
		t3648.ndfb = false
		t3648.nbfb = false
		t3648._id = "rbxassetid://7960934455"
		t3648.mat = 2000
		t3648.rpue = false
		t3648.srpn = false
		t3648.punishable = 0
		t3648.name = "CrabboRexBeam"
		do
		local t3653 = { Y = 0, X = 0, Z = 0 }
		t3648.hitbox = t3653
		end
		t3648.fhb = true
		t3648.imdd = 0
		t3648.duih = false
		t3648.rsd = 1000
		t3648.umoa = false
		t3648.ibfc = false
		t3648.bfht = 0.3
		t3648.pfh = false
		t3648.pfht = 0.15
		t3648.after = 0
		t3648.dp = false
		t3648.imb = false
		t3648.phd = false
		t3648.smn = false
		t3648.phds = 0
		t3648.iae = true
		t3648.ha = false
		t3648.smod = v194
		t3648.imxd = 118
		t3648.drl = true
		t3648.nvfb = false
		t3648.aatk = false
		t3648.tag = v195
		t1049["rbxassetid://7960934455"] = t3648
		end
		do
		local t3654 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://7388133473",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "GreataxeCritical"
		}
		do
		local t3655 = { Y = 0, X = 0, Z = 0 }
		t3654.hitbox = t3655
		end
		t3654.fhb = true
		t3654.imdd = 0
		t3654.duih = false
		t3654.rsd = 0
		t3654.umoa = true
		t3654.ibfc = false
		t3654.bfht = 0
		t3654.pfh = true
		t3654.pfht = 0.3
		t3654.after = 0
		t3654.dp = false
		t3654.imb = false
		t3654.phd = true
		t3654.smn = false
		t3654.phds = 1
		t3654.iae = false
		t3654.ha = true
		t3654.smod = "GreataxeCritical"
		t3654.imxd = 72
		t3654.drl = true
		t3654.nvfb = false
		t3654.aatk = false
		t3654.tag = "Critical"
		t1049["rbxassetid://7388133473"] = t3654
		end
		do
		local t3656 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://14435766591",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericPistol2"
		}
		do
		local t3657 = { Y = 0, X = 0, Z = 0 }
		t3656.hitbox = t3657
		end
		t3656.fhb = false
		t3656.imdd = 0
		t3656.duih = false
		t3656.rsd = 0
		t3656.umoa = true
		t3656.ibfc = false
		t3656.bfht = 0.3
		t3656.pfh = true
		t3656.pfht = 0.5000000596046448
		t3656.after = 0
		t3656.dp = false
		t3656.imb = false
		t3656.phd = false
		t3656.smn = false
		t3656.phds = 0.6
		t3656.iae = false
		t3656.ha = false
		t3656.smod = "WeaponTest"
		t3656.imxd = 72
		t3656.drl = true
		t3656.nvfb = true
		t3656.aatk = false
		t3656.tag = "M1"
		t1049["rbxassetid://14435766591"] = t3656
		end
		do
		local t3658 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2713 = table.create(1)
		do
		local t3659 = { _type = v193, name = "1" }
		local t3660 = { Y = 16, X = 16, Z = 16 }
		t3659.hitbox = t3660
		t3659.when = 533
		t3659.ihbc = false
		v2713[1] = t3659
		end
		t3658.actions = v2713
		t3658.ndfb = false
		t3658.nbfb = false
		t3658._id = "rbxassetid://7626771915"
		t3658.mat = 2000
		t3658.rpue = false
		t3658.srpn = false
		t3658.punishable = 0
		t3658.name = "1_GenericSpear1"
		do
		local t3661 = { Y = 0, X = 0, Z = 0 }
		t3658.hitbox = t3661
		end
		t3658.fhb = false
		t3658.imdd = 0
		t3658.duih = false
		t3658.rsd = 0
		t3658.umoa = true
		t3658.ibfc = false
		t3658.bfht = 0.3
		t3658.pfh = true
		t3658.pfht = 0.5000000596046448
		t3658.after = 0
		t3658.dp = false
		t3658.imb = false
		t3658.phd = false
		t3658.smn = false
		t3658.phds = 0.6
		t3658.iae = false
		t3658.ha = false
		t3658.smod = "WeaponTest"
		t3658.imxd = 72
		t3658.drl = true
		t3658.nvfb = true
		t3658.aatk = false
		t3658.tag = "M1"
		t1049["rbxassetid://7626771915"] = t3658
		end
		do
		local t3662 = { rpd = 0, hso = 4, ieae = false, iapf = false }
		local v2714 = table.create(1)
		do
		local t3663 = { _type = v193, name = "1" }
		local t3664 = { Y = 10, X = 14, Z = 19 }
		t3663.hitbox = t3664
		t3663.when = 350
		t3663.ihbc = false
		v2714[1] = t3663
		end
		t3662.actions = v2714
		t3662.ndfb = false
		t3662.nbfb = false
		t3662._id = "rbxassetid://115289020018430"
		t3662.mat = 2000
		t3662.rpue = false
		t3662.srpn = false
		t3662.punishable = 0
		t3662.name = "DreadWhisper"
		do
		local t3665 = { Y = 0, X = 0, Z = 0 }
		t3662.hitbox = t3665
		end
		t3662.fhb = true
		t3662.imdd = 0
		t3662.duih = false
		t3662.rsd = 0
		t3662.umoa = false
		t3662.ibfc = false
		t3662.bfht = 0.3
		t3662.pfh = false
		t3662.pfht = 0.15
		t3662.after = 0
		t3662.dp = false
		t3662.imb = false
		t3662.phd = false
		t3662.smn = false
		t3662.phds = 0
		t3662.iae = false
		t3662.ha = false
		t3662.smod = v194
		t3662.imxd = 59
		t3662.drl = true
		t3662.nvfb = false
		t3662.aatk = false
		t3662.tag = "Mantra"
		t1049["rbxassetid://115289020018430"] = t3662
		end
		do
		local t3666 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2715 = table.create(1)
		do
		local t3667 = { _type = v193, name = "1" }
		local t3668 = { Y = 11, X = 12, Z = 14 }
		t3667.hitbox = t3668
		t3667.when = 570
		t3667.ihbc = false
		v2715[1] = t3667
		end
		t3666.actions = v2715
		t3666.ndfb = false
		t3666.nbfb = true
		t3666._id = "rbxassetid://80709298050884"
		t3666.mat = 2000
		t3666.rpue = false
		t3666.srpn = false
		t3666.punishable = 0
		t3666.name = "PastryPasterCrit"
		do
		local t3669 = { Y = 0, X = 0, Z = 0 }
		t3666.hitbox = t3669
		end
		t3666.fhb = true
		t3666.imdd = 0
		t3666.duih = false
		t3666.rsd = 0
		t3666.umoa = true
		t3666.ibfc = false
		t3666.bfht = 0
		t3666.pfh = true
		t3666.pfht = 0.3
		t3666.after = 0
		t3666.dp = false
		t3666.imb = false
		t3666.phd = true
		t3666.smn = false
		t3666.phds = 1
		t3666.iae = false
		t3666.ha = true
		t3666.smod = "SwordCritical"
		t3666.imxd = 64
		t3666.drl = true
		t3666.nvfb = false
		t3666.aatk = false
		t3666.tag = "Critical"
		t1049["rbxassetid://80709298050884"] = t3666
		end
		do
		local t3670 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2716 = table.create(1)
		do
		local t3671 = { _type = v193, name = "1" }
		local t3672 = { Y = 21, X = 34, Z = 34 }
		t3671.hitbox = t3672
		t3671.when = 400
		t3671.ihbc = false
		v2716[1] = t3671
		end
		t3670.actions = v2716
		t3670.ndfb = false
		t3670.nbfb = true
		t3670._id = "rbxassetid://16961331275"
		t3670.mat = 2000
		t3670.rpue = false
		t3670.srpn = false
		t3670.punishable = 0
		t3670.name = "WyrmCritSlide"
		do
		local t3673 = { Y = 0, X = 0, Z = 0 }
		t3670.hitbox = t3673
		end
		t3670.fhb = false
		t3670.imdd = 0
		t3670.duih = false
		t3670.rsd = 0
		t3670.umoa = false
		t3670.ibfc = false
		t3670.bfht = 0.3
		t3670.pfh = false
		t3670.pfht = 0.15
		t3670.after = 0
		t3670.dp = false
		t3670.imb = false
		t3670.phd = false
		t3670.smn = false
		t3670.phds = 0
		t3670.iae = false
		t3670.ha = true
		t3670.smod = v194
		t3670.imxd = 53
		t3670.drl = true
		t3670.nvfb = false
		t3670.aatk = false
		t3670.tag = "Critical"
		t1049["rbxassetid://16961331275"] = t3670
		end
		do
		local t3674 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2717 = table.create(1)
		do
		local t3675 = { _type = "Dodge", name = "Release" }
		local t3676 = { Y = 300, X = 50, Z = 50 }
		t3675.hitbox = t3676
		t3675.when = 200
		t3675.ihbc = false
		v2717[1] = t3675
		end
		t3674.actions = v2717
		t3674.ndfb = false
		t3674.nbfb = false
		t3674._id = "rbxassetid://7961600084"
		t3674.mat = 2000
		t3674.rpue = false
		t3674.srpn = false
		t3674.punishable = 0
		t3674.name = "CrabboRexFall"
		do
		local t3677 = { Y = 0, X = 0, Z = 0 }
		t3674.hitbox = t3677
		end
		t3674.fhb = false
		t3674.imdd = 0
		t3674.duih = false
		t3674.rsd = 0
		t3674.umoa = false
		t3674.ibfc = false
		t3674.bfht = 0.3
		t3674.pfh = false
		t3674.pfht = 0.15
		t3674.after = 0
		t3674.dp = false
		t3674.imb = false
		t3674.phd = false
		t3674.smn = false
		t3674.phds = 0
		t3674.iae = false
		t3674.ha = false
		t3674.smod = v194
		t3674.imxd = 86
		t3674.drl = true
		t3674.nvfb = false
		t3674.aatk = false
		t3674.tag = v195
		t1049["rbxassetid://7961600084"] = t3674
		end
		do
		local t3678 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2718 = table.create(1)
		do
		local t3679 = { _type = v193, name = "1" }
		local t3680 = { Y = 14, X = 16, Z = 12 }
		t3679.hitbox = t3680
		t3679.when = 400
		t3679.ihbc = false
		v2718[1] = t3679
		end
		t3678.actions = v2718
		t3678.ndfb = false
		t3678.nbfb = false
		t3678._id = "rbxassetid://137978211994071"
		t3678.mat = 2000
		t3678.rpue = false
		t3678.srpn = false
		t3678.punishable = 0
		t3678.name = "2Inferno1"
		do
		local t3681 = { Y = 0, X = 0, Z = 0 }
		t3678.hitbox = t3681
		end
		t3678.fhb = false
		t3678.imdd = 0
		t3678.duih = false
		t3678.rsd = 0
		t3678.umoa = true
		t3678.ibfc = false
		t3678.bfht = 0.3
		t3678.pfh = true
		t3678.pfht = 0.5000000596046448
		t3678.after = 0
		t3678.dp = false
		t3678.imb = false
		t3678.phd = false
		t3678.smn = false
		t3678.phds = 0.6
		t3678.iae = false
		t3678.ha = false
		t3678.smod = "WeaponTest"
		t3678.imxd = 72
		t3678.drl = true
		t3678.nvfb = true
		t3678.aatk = false
		t3678.tag = "M1"
		t1049["rbxassetid://137978211994071"] = t3678
		end
		do
		local t3682 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2719 = table.create(1)
		do
		local t3683 = { _type = v193, name = "Release" }
		local t3684 = { Y = 15, X = 10, Z = 10 }
		t3683.hitbox = t3684
		t3683.when = 450
		t3683.ihbc = false
		v2719[1] = t3683
		end
		t3682.actions = v2719
		t3682.ndfb = false
		t3682.nbfb = false
		t3682._id = "rbxassetid://74422917176963"
		t3682.mat = 2000
		t3682.rpue = false
		t3682.srpn = false
		t3682.punishable = 0
		t3682.name = "BlooudFoulerM1_3"
		do
		local t3685 = { Y = 0, X = 0, Z = 0 }
		t3682.hitbox = t3685
		end
		t3682.fhb = false
		t3682.imdd = 0
		t3682.duih = false
		t3682.rsd = 0
		t3682.umoa = true
		t3682.ibfc = false
		t3682.bfht = 0.3
		t3682.pfh = true
		t3682.pfht = 0.5000000596046448
		t3682.after = 0
		t3682.dp = false
		t3682.imb = false
		t3682.phd = false
		t3682.smn = false
		t3682.phds = 0.6
		t3682.iae = false
		t3682.ha = false
		t3682.smod = "WeaponTest"
		t3682.imxd = 72
		t3682.drl = true
		t3682.nvfb = true
		t3682.aatk = false
		t3682.tag = "M1"
		t1049["rbxassetid://74422917176963"] = t3682
		end
		do
		local t3686 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2720 = table.create(1)
		do
		local t3687 = { _type = v193, name = "1" }
		local t3688 = { Y = 20, X = 23, Z = 14 }
		t3687.hitbox = t3688
		t3687.when = 400
		t3687.ihbc = false
		v2720[1] = t3687
		end
		t3686.actions = v2720
		t3686.ndfb = false
		t3686.nbfb = false
		t3686._id = "rbxassetid://132405692502171"
		t3686.mat = 2000
		t3686.rpue = false
		t3686.srpn = false
		t3686.punishable = 0
		t3686.name = "ScarletCyclone"
		do
		local t3689 = { Y = 0, X = 0, Z = 0 }
		t3686.hitbox = t3689
		end
		t3686.fhb = true
		t3686.imdd = 0
		t3686.duih = false
		t3686.rsd = 0
		t3686.umoa = false
		t3686.ibfc = false
		t3686.bfht = 0.3
		t3686.pfh = false
		t3686.pfht = 0.15
		t3686.after = 0
		t3686.dp = false
		t3686.imb = false
		t3686.phd = false
		t3686.smn = false
		t3686.phds = 0
		t3686.iae = false
		t3686.ha = false
		t3686.smod = v194
		t3686.imxd = 43
		t3686.drl = true
		t3686.nvfb = false
		t3686.aatk = false
		t3686.tag = "Mantra"
		t1049["rbxassetid://132405692502171"] = t3686
		end
		do
		local t3690 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2721 = table.create(1)
		do
		local t3691 = { _type = v193, name = "1" }
		local t3692 = { Y = 12, X = 14, Z = 18 }
		t3691.hitbox = t3692
		t3691.when = 0
		t3691.ihbc = false
		v2721[1] = t3691
		end
		t3690.actions = v2721
		t3690.ndfb = false
		t3690.nbfb = false
		t3690._id = "rbxassetid://128614295452457"
		t3690.mat = 2000
		t3690.rpue = false
		t3690.srpn = false
		t3690.punishable = 0
		t3690.name = "IronRunningCrit"
		do
		local t3693 = { Y = 14, X = 14, Z = 20 }
		t3690.hitbox = t3693
		end
		t3690.fhb = false
		t3690.imdd = 0
		t3690.duih = true
		t3690.rsd = 0
		t3690.umoa = false
		t3690.ibfc = false
		t3690.bfht = 0.3
		t3690.pfh = false
		t3690.pfht = 0.15
		t3690.after = 0
		t3690.dp = false
		t3690.imb = false
		t3690.phd = false
		t3690.smn = false
		t3690.phds = 0
		t3690.iae = false
		t3690.ha = false
		t3690.smod = v194
		t3690.imxd = 53
		t3690.drl = true
		t3690.nvfb = false
		t3690.aatk = false
		t3690.tag = v195
		t1049["rbxassetid://128614295452457"] = t3690
		end
		do
		local t3694 = { rpd = 0, hso = 3, ieae = false, iapf = false }
		local v2722 = table.create(1)
		do
		local t3695 = { _type = v193, name = "1" }
		local t3696 = { Y = 12, X = 18, Z = 18 }
		t3695.hitbox = t3696
		t3695.when = 500
		t3695.ihbc = false
		v2722[1] = t3695
		end
		t3694.actions = v2722
		t3694.ndfb = false
		t3694.nbfb = true
		t3694._id = "rbxassetid://7598898608"
		t3694.mat = 2000
		t3694.rpue = false
		t3694.srpn = false
		t3694.punishable = 0
		t3694.name = "IceSmashWindup"
		do
		local t3697 = { Y = 0, X = 0, Z = 0 }
		t3694.hitbox = t3697
		end
		t3694.fhb = true
		t3694.imdd = 0
		t3694.duih = false
		t3694.rsd = 0
		t3694.umoa = false
		t3694.ibfc = false
		t3694.bfht = 0
		t3694.pfh = false
		t3694.pfht = 0.15
		t3694.after = 0
		t3694.dp = false
		t3694.imb = false
		t3694.phd = false
		t3694.smn = false
		t3694.phds = 0
		t3694.iae = false
		t3694.ha = false
		t3694.smod = v194
		t3694.imxd = 53
		t3694.drl = true
		t3694.nvfb = false
		t3694.aatk = false
		t3694.tag = "Mantra"
		t1049["rbxassetid://7598898608"] = t3694
		end
		do
		local t3698 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2723 = table.create(1)
		do
		local t3699 = { _type = v193, name = "Release" }
		local t3700 = { Y = 10, X = 14, Z = 10 }
		t3699.hitbox = t3700
		t3699.when = 400
		t3699.ihbc = false
		v2723[1] = t3699
		end
		t3698.actions = v2723
		t3698.ndfb = false
		t3698.nbfb = true
		t3698._id = "rbxassetid://133484657892607"
		t3698.mat = 2000
		t3698.rpue = false
		t3698.srpn = false
		t3698.punishable = 0
		t3698.name = "CanorFangCrit"
		do
		local t3701 = { Y = 10, X = 14, Z = 10 }
		t3698.hitbox = t3701
		end
		t3698.fhb = true
		t3698.imdd = 0
		t3698.duih = true
		t3698.rsd = 0
		t3698.umoa = false
		t3698.ibfc = false
		t3698.bfht = 0.3
		t3698.pfh = false
		t3698.pfht = 0.15
		t3698.after = 0
		t3698.dp = false
		t3698.imb = false
		t3698.phd = false
		t3698.smn = false
		t3698.phds = 0
		t3698.iae = false
		t3698.ha = true
		t3698.smod = "Flourish"
		t3698.imxd = 129
		t3698.drl = true
		t3698.nvfb = false
		t3698.aatk = false
		t3698.tag = "Critical"
		t1049["rbxassetid://133484657892607"] = t3698
		end
		do
		local t3702 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2724 = table.create(1)
		do
		local t3703 = { _type = v193, name = "1" }
		local t3704 = { Y = 16, X = 16, Z = 16 }
		t3703.hitbox = t3704
		t3703.when = 533
		t3703.ihbc = false
		v2724[1] = t3703
		end
		t3702.actions = v2724
		t3702.ndfb = false
		t3702.nbfb = false
		t3702._id = "rbxassetid://123456225328134"
		t3702.mat = 2000
		t3702.rpue = false
		t3702.srpn = false
		t3702.punishable = 0
		t3702.name = "2_GenericTwinblade1"
		do
		local t3705 = { Y = 0, X = 0, Z = 0 }
		t3702.hitbox = t3705
		end
		t3702.fhb = false
		t3702.imdd = 0
		t3702.duih = false
		t3702.rsd = 0
		t3702.umoa = true
		t3702.ibfc = false
		t3702.bfht = 0.3
		t3702.pfh = true
		t3702.pfht = 0.5
		t3702.after = 0
		t3702.dp = false
		t3702.imb = false
		t3702.phd = false
		t3702.smn = false
		t3702.phds = 0.6
		t3702.iae = false
		t3702.ha = false
		t3702.smod = "WeaponTest"
		t3702.imxd = 72
		t3702.drl = true
		t3702.nvfb = true
		t3702.aatk = false
		t3702.tag = "M1"
		t1049["rbxassetid://123456225328134"] = t3702
		end
		do
		local t3706 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2725 = table.create(1)
		do
		local t3707 = { _type = v193, name = "1" }
		local t3708 = { Y = 10, X = 15, Z = 18 }
		t3707.hitbox = t3708
		t3707.when = 330
		t3707.ihbc = false
		v2725[1] = t3707
		end
		t3706.actions = v2725
		t3706.ndfb = false
		t3706.nbfb = true
		t3706._id = "rbxassetid://15248806343"
		t3706.mat = 2000
		t3706.rpue = false
		t3706.srpn = false
		t3706.punishable = 0
		t3706.name = "DrakemawCrit"
		do
		local t3709 = { Y = 0, X = 0, Z = 0 }
		t3706.hitbox = t3709
		end
		t3706.fhb = true
		t3706.imdd = 0
		t3706.duih = false
		t3706.rsd = 0
		t3706.umoa = false
		t3706.ibfc = false
		t3706.bfht = 0.3
		t3706.pfh = false
		t3706.pfht = 0.15
		t3706.after = 0
		t3706.dp = false
		t3706.imb = false
		t3706.phd = false
		t3706.smn = false
		t3706.phds = 0
		t3706.iae = false
		t3706.ha = true
		t3706.smod = v194
		t3706.imxd = 32
		t3706.drl = true
		t3706.nvfb = false
		t3706.aatk = false
		t3706.tag = "Critical"
		t1049["rbxassetid://15248806343"] = t3706
		end
		do
		local t3710 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2726 = table.create(3)
		do
		local t3711 = { _type = v193, name = "1" }
		local t3712 = { Y = 32, X = 32, Z = 40 }
		t3711.hitbox = t3712
		t3711.when = 480
		t3711.ihbc = false
		local t3713 = { _type = v193, name = "3" }
		local t3714 = { Y = 71, X = 71, Z = 71 }
		t3713.hitbox = t3714
		t3713.when = 2400
		t3713.ihbc = false
		local t3715 = { _type = v193, name = "2" }
		local t3716 = { Y = 32, X = 32, Z = 40 }
		t3715.hitbox = t3716
		t3715.when = 980
		t3715.ihbc = false
		v2726[1] = t3711
		end
		v2726[2] = t3713
		v2726[3] = t3715
		t3710.actions = v2726
		t3710.ndfb = false
		t3710.nbfb = false
		t3710._id = "rbxassetid://114805982806619"
		t3710.mat = 2000
		t3710.rpue = false
		t3710.srpn = false
		t3710.punishable = 0
		t3710.name = "RatKingGoldenSlamCombo"
		do
		local t3717 = { Y = 0, X = 0, Z = 0 }
		t3710.hitbox = t3717
		end
		t3710.fhb = false
		t3710.imdd = 0
		t3710.duih = false
		t3710.rsd = 0
		t3710.umoa = false
		t3710.ibfc = false
		t3710.bfht = 0.3
		t3710.pfh = false
		t3710.pfht = 0.15
		t3710.after = 0
		t3710.dp = false
		t3710.imb = false
		t3710.phd = false
		t3710.smn = false
		t3710.phds = 0
		t3710.iae = false
		t3710.ha = true
		t3710.smod = v194
		t3710.imxd = 107
		t3710.drl = true
		t3710.nvfb = false
		t3710.aatk = false
		t3710.tag = v195
		t1049["rbxassetid://114805982806619"] = t3710
		end
		do
		local t3718 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2727 = table.create(1)
		do
		local t3719 = { _type = "Forced Full Dodge", name = "1" }
		local t3720 = { Y = 68, X = 40, Z = 42 }
		t3719.hitbox = t3720
		t3719.when = 420
		t3719.ihbc = false
		v2727[1] = t3719
		end
		t3718.actions = v2727
		t3718.ndfb = false
		t3718.nbfb = false
		t3718._id = "rbxassetid://9903097211"
		t3718.mat = 2000
		t3718.rpue = false
		t3718.srpn = false
		t3718.punishable = 0
		t3718.name = "SharkoDropKick"
		do
		local t3721 = { Y = 0, X = 0, Z = 0 }
		t3718.hitbox = t3721
		end
		t3718.fhb = false
		t3718.imdd = 0
		t3718.duih = false
		t3718.rsd = 0
		t3718.umoa = false
		t3718.ibfc = false
		t3718.bfht = 0.3
		t3718.pfh = false
		t3718.pfht = 0.15
		t3718.after = 0
		t3718.dp = false
		t3718.imb = false
		t3718.phd = false
		t3718.smn = false
		t3718.phds = 0
		t3718.iae = false
		t3718.ha = false
		t3718.smod = v194
		t3718.imxd = 150
		t3718.drl = true
		t3718.nvfb = false
		t3718.aatk = false
		t3718.tag = v195
		t1049["rbxassetid://9903097211"] = t3718
		end
		do
		local t3722 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2728 = table.create(1)
		do
		local t3723 = { _type = "Forced Full Dodge", name = "Release" }
		local t3724 = { Y = 40, X = 40, Z = 40 }
		t3723.hitbox = t3724
		t3723.when = 500
		t3723.ihbc = false
		v2728[1] = t3723
		end
		t3722.actions = v2728
		t3722.ndfb = false
		t3722.nbfb = false
		t3722._id = "rbxassetid://7938093143"
		t3722.mat = 2000
		t3722.rpue = false
		t3722.srpn = false
		t3722.punishable = 0
		t3722.name = "CrabboGrab"
		do
		local t3725 = { Y = 0, X = 0, Z = 0 }
		t3722.hitbox = t3725
		end
		t3722.fhb = true
		t3722.imdd = 0
		t3722.duih = false
		t3722.rsd = 0
		t3722.umoa = false
		t3722.ibfc = false
		t3722.bfht = 0.3
		t3722.pfh = false
		t3722.pfht = 0.15
		t3722.after = 0
		t3722.dp = false
		t3722.imb = false
		t3722.phd = false
		t3722.smn = false
		t3722.phds = 0
		t3722.iae = false
		t3722.ha = false
		t3722.smod = v194
		t3722.imxd = 107
		t3722.drl = true
		t3722.nvfb = false
		t3722.aatk = false
		t3722.tag = v195
		t1049["rbxassetid://7938093143"] = t3722
		end
		do
		local t3726 = { rpd = 0, hso = 5, ieae = false, iapf = false }
		local v2729 = table.create(1)
		do
		local t3727 = { _type = "Jump", name = "Release" }
		local t3728 = { Y = 40, X = 18, Z = 25 }
		t3727.hitbox = t3728
		t3727.when = 550
		t3727.ihbc = false
		v2729[1] = t3727
		end
		t3726.actions = v2729
		t3726.ndfb = false
		t3726.nbfb = false
		t3726._id = "rbxassetid://82335285372711"
		t3726.mat = 2000
		t3726.rpue = false
		t3726.srpn = false
		t3726.punishable = 0
		t3726.name = "GolemStompNew"
		do
		local t3729 = { Y = 0, X = 0, Z = 0 }
		t3726.hitbox = t3729
		end
		t3726.fhb = true
		t3726.imdd = 0
		t3726.duih = false
		t3726.rsd = 0
		t3726.umoa = false
		t3726.ibfc = false
		t3726.bfht = 0.3
		t3726.pfh = false
		t3726.pfht = 0.15
		t3726.after = 0
		t3726.dp = false
		t3726.imb = false
		t3726.phd = false
		t3726.smn = false
		t3726.phds = 0
		t3726.iae = false
		t3726.ha = true
		t3726.smod = v194
		t3726.imxd = 43
		t3726.drl = true
		t3726.nvfb = false
		t3726.aatk = false
		t3726.tag = v195
		t1049["rbxassetid://82335285372711"] = t3726
		end
		do
		local t3730 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2730 = table.create(3)
		do
		local t3731 = { _type = v193, name = "1" }
		local t3732 = { Y = 40, X = 40, Z = 50 }
		t3731.hitbox = t3732
		t3731.when = 550
		t3731.ihbc = false
		local t3733 = { _type = v193, name = "3" }
		local t3734 = { Y = 40, X = 40, Z = 40 }
		t3733.hitbox = t3734
		t3733.when = 1250
		t3733.ihbc = false
		local t3735 = { _type = v193, name = "2" }
		local t3736 = { Y = 40, X = 40, Z = 40 }
		t3735.hitbox = t3736
		t3735.when = 650
		t3735.ihbc = false
		v2730[1] = t3731
		end
		v2730[2] = t3733
		v2730[3] = t3735
		t3730.actions = v2730
		t3730.ndfb = false
		t3730.nbfb = true
		t3730._id = "rbxassetid://13610101542"
		t3730.mat = 1200
		t3730.rpue = false
		t3730.srpn = false
		t3730.punishable = 0
		t3730.name = "StormseyeCrit"
		do
		local t3737 = { Y = 0, X = 0, Z = 0 }
		t3730.hitbox = t3737
		end
		t3730.fhb = false
		t3730.imdd = 0
		t3730.duih = false
		t3730.rsd = 0
		t3730.umoa = false
		t3730.ibfc = false
		t3730.bfht = 0.3
		t3730.pfh = false
		t3730.pfht = 0.15
		t3730.after = 0
		t3730.dp = false
		t3730.imb = false
		t3730.phd = true
		t3730.smn = false
		t3730.phds = 1.18
		t3730.iae = true
		t3730.ha = true
		t3730.smod = v194
		t3730.imxd = 96
		t3730.drl = true
		t3730.nvfb = false
		t3730.aatk = false
		t3730.tag = "Critical"
		t1049["rbxassetid://13610101542"] = t3730
		end
		do
		local t3738 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2731 = table.create(1)
		do
		local t3739 = { _type = v193, name = "1" }
		local t3740 = { Y = 14, X = 15, Z = 15 }
		t3739.hitbox = t3740
		t3739.when = 430
		t3739.ihbc = false
		v2731[1] = t3739
		end
		t3738.actions = v2731
		t3738.ndfb = false
		t3738.nbfb = false
		t3738._id = "rbxassetid://13319847815"
		t3738.mat = 2000
		t3738.rpue = false
		t3738.srpn = false
		t3738.punishable = 0
		t3738.name = "MetalRampart"
		do
		local t3741 = { Y = 0, X = 0, Z = 0 }
		t3738.hitbox = t3741
		end
		t3738.fhb = false
		t3738.imdd = 0
		t3738.duih = false
		t3738.rsd = 0
		t3738.umoa = false
		t3738.ibfc = false
		t3738.bfht = 0.3
		t3738.pfh = false
		t3738.pfht = 0.15
		t3738.after = 0
		t3738.dp = false
		t3738.imb = false
		t3738.phd = false
		t3738.smn = false
		t3738.phds = 0
		t3738.iae = false
		t3738.ha = false
		t3738.smod = v194
		t3738.imxd = 53
		t3738.drl = true
		t3738.nvfb = false
		t3738.aatk = false
		t3738.tag = "Mantra"
		t1049["rbxassetid://13319847815"] = t3738
		end
		do
		local t3742 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2732 = table.create(1)
		do
		local t3743 = { _type = v193, name = "1" }
		local t3744 = { Y = 16, X = 34, Z = 34 }
		t3743.hitbox = t3744
		t3743.when = 210
		t3743.ihbc = false
		v2732[1] = t3743
		end
		t3742.actions = v2732
		t3742.ndfb = false
		t3742.nbfb = false
		t3742._id = "rbxassetid://12772036355"
		t3742.mat = 2000
		t3742.rpue = false
		t3742.srpn = false
		t3742.punishable = 0
		t3742.name = "Punishment"
		do
		local t3745 = { Y = 0, X = 0, Z = 0 }
		t3742.hitbox = t3745
		end
		t3742.fhb = false
		t3742.imdd = 0
		t3742.duih = false
		t3742.rsd = 0
		t3742.umoa = false
		t3742.ibfc = false
		t3742.bfht = 0.3
		t3742.pfh = false
		t3742.pfht = 0.15
		t3742.after = 0
		t3742.dp = false
		t3742.imb = false
		t3742.phd = false
		t3742.smn = false
		t3742.phds = 0
		t3742.iae = false
		t3742.ha = false
		t3742.smod = v194
		t3742.imxd = 86
		t3742.drl = true
		t3742.nvfb = false
		t3742.aatk = false
		t3742.tag = "Mantra"
		t1049["rbxassetid://12772036355"] = t3742
		end
		do
		local t3746 = { rpd = 0, hso = 0, ieae = true, iapf = false }
		local v2733 = table.create(1)
		do
		local t3747 = { _type = v193, name = "1" }
		local t3748 = { Y = 115, X = 118, Z = 118 }
		t3747.hitbox = t3748
		t3747.when = 1750
		t3747.ihbc = false
		v2733[1] = t3747
		end
		t3746.actions = v2733
		t3746.ndfb = false
		t3746.nbfb = false
		t3746._id = "rbxassetid://15449613429"
		t3746.mat = 2000
		t3746.rpue = false
		t3746.srpn = false
		t3746.punishable = 0
		t3746.name = "WindForge"
		do
		local t3749 = { Y = 0, X = 0, Z = 0 }
		t3746.hitbox = t3749
		end
		t3746.fhb = false
		t3746.imdd = 0
		t3746.duih = false
		t3746.rsd = 0
		t3746.umoa = false
		t3746.ibfc = false
		t3746.bfht = 0.3
		t3746.pfh = false
		t3746.pfht = 0.15
		t3746.after = 0
		t3746.dp = false
		t3746.imb = false
		t3746.phd = false
		t3746.smn = false
		t3746.phds = 0
		t3746.iae = true
		t3746.ha = false
		t3746.smod = "WindForge"
		t3746.imxd = 167
		t3746.drl = true
		t3746.nvfb = false
		t3746.aatk = false
		t3746.tag = "Mantra"
		t1049["rbxassetid://15449613429"] = t3746
		end
		do
		local t3750 = {
			rpd = 0,
			hso = 5,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6669352471",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericGreatswordRunning"
		}
		do
		local t3751 = { Y = 19, X = 16.000001907348633, Z = 16.000001907348633 }
		t3750.hitbox = t3751
		end
		t3750.fhb = true
		t3750.imdd = 0
		t3750.duih = false
		t3750.rsd = 0
		t3750.umoa = true
		t3750.ibfc = false
		t3750.bfht = 0.3
		t3750.pfh = true
		t3750.pfht = 0.15
		t3750.after = 0
		t3750.dp = false
		t3750.imb = false
		t3750.phd = false
		t3750.smn = false
		t3750.phds = 0
		t3750.iae = true
		t3750.ha = false
		t3750.smod = "WeaponRunningAttackTest"
		t3750.imxd = 72
		t3750.drl = true
		t3750.nvfb = true
		t3750.aatk = false
		t3750.tag = "M1"
		t1049["rbxassetid://6669352471"] = t3750
		end
		do
		local t3752 = {
			rpd = 0,
			hso = 0,
			ieae = true,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://6415074870",
			mat = 1000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ShadowGunWindup"
		}
		do
		local t3753 = { Y = 10, X = 10, Z = 20 }
		t3752.hitbox = t3753
		end
		t3752.fhb = true
		t3752.imdd = 0
		t3752.duih = false
		t3752.rsd = 0
		t3752.umoa = true
		t3752.ibfc = false
		t3752.bfht = 0
		t3752.pfh = true
		t3752.pfht = 0.15
		t3752.after = 0
		t3752.dp = false
		t3752.imb = false
		t3752.phd = false
		t3752.smn = false
		t3752.phds = 0
		t3752.iae = true
		t3752.ha = false
		t3752.smod = "ShadowGun"
		t3752.imxd = 75
		t3752.drl = true
		t3752.nvfb = false
		t3752.aatk = false
		t3752.tag = "Mantra"
		t1049["rbxassetid://6415074870"] = t3752
		end
		do
		local t3754 = { rpd = 0, hso = 6, ieae = false, iapf = false }
		local v2734 = table.create(1)
		do
		local t3755 = { _type = v193, name = "Release" }
		local t3756 = { Y = 20, X = 18, Z = 21 }
		t3755.hitbox = t3756
		t3755.when = 300
		t3755.ihbc = false
		v2734[1] = t3755
		end
		t3754.actions = v2734
		t3754.ndfb = false
		t3754.nbfb = false
		t3754._id = "rbxassetid://81210323594166"
		t3754.mat = 2000
		t3754.rpue = false
		t3754.srpn = false
		t3754.punishable = 0
		t3754.name = "KaritaUpKick"
		do
		local t3757 = { Y = 0, X = 0, Z = 0 }
		t3754.hitbox = t3757
		end
		t3754.fhb = true
		t3754.imdd = 0
		t3754.duih = false
		t3754.rsd = 0
		t3754.umoa = false
		t3754.ibfc = false
		t3754.bfht = 0
		t3754.pfh = false
		t3754.pfht = 0.15
		t3754.after = 0
		t3754.dp = false
		t3754.imb = false
		t3754.phd = false
		t3754.smn = false
		t3754.phds = 0
		t3754.iae = false
		t3754.ha = false
		t3754.smod = v194
		t3754.imxd = 64
		t3754.drl = true
		t3754.nvfb = false
		t3754.aatk = false
		t3754.tag = "Mantra"
		t1049["rbxassetid://81210323594166"] = t3754
		end
		do
		local t3758 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://82589408775991",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "ElderPrimaSixStomp"
		}
		do
		local t3759 = { Y = 0, X = 0, Z = 0 }
		t3758.hitbox = t3759
		end
		t3758.fhb = false
		t3758.imdd = 0
		t3758.duih = false
		t3758.rsd = 0
		t3758.umoa = true
		t3758.ibfc = false
		t3758.bfht = 0.3
		t3758.pfh = false
		t3758.pfht = 0.15
		t3758.after = 0
		t3758.dp = false
		t3758.imb = false
		t3758.phd = false
		t3758.smn = false
		t3758.phds = 0
		t3758.iae = false
		t3758.ha = true
		t3758.smod = "ElderPrimaSixStomp"
		t3758.imxd = 280
		t3758.drl = true
		t3758.nvfb = false
		t3758.aatk = false
		t3758.tag = v195
		t1049["rbxassetid://82589408775991"] = t3758
		end
		do
		local t3760 = { rpd = 0, hso = 4, ieae = false, iapf = false }
		local v2735 = table.create(3)
		do
		local t3761 = { _type = v193, name = "1" }
		local t3762 = { Y = 15, X = 19, Z = 23 }
		t3761.hitbox = t3762
		t3761.when = 450
		t3761.ihbc = false
		local t3763 = { _type = v193, name = "3" }
		local t3764 = { Y = 18, X = 20, Z = 23 }
		t3763.hitbox = t3764
		t3763.when = 1550
		t3763.ihbc = false
		local t3765 = { _type = v193, name = "2" }
		local t3766 = { Y = 15, X = 19, Z = 23 }
		t3765.hitbox = t3766
		t3765.when = 850
		t3765.ihbc = false
		v2735[1] = t3761
		end
		v2735[2] = t3763
		v2735[3] = t3765
		t3760.actions = v2735
		t3760.ndfb = false
		t3760.nbfb = false
		t3760._id = "rbxassetid://121029419529086"
		t3760.mat = 2000
		t3760.rpue = false
		t3760.srpn = false
		t3760.punishable = 0
		t3760.name = "DeathFromAbove"
		do
		local t3767 = { Y = 0, X = 0, Z = 0 }
		t3760.hitbox = t3767
		end
		t3760.fhb = true
		t3760.imdd = 0
		t3760.duih = false
		t3760.rsd = 0
		t3760.umoa = false
		t3760.ibfc = false
		t3760.bfht = 0.3
		t3760.pfh = false
		t3760.pfht = 0.15
		t3760.after = 0
		t3760.dp = true
		t3760.imb = false
		t3760.phd = false
		t3760.smn = false
		t3760.phds = 0
		t3760.iae = false
		t3760.ha = false
		t3760.smod = v194
		t3760.imxd = 96
		t3760.drl = true
		t3760.nvfb = false
		t3760.aatk = false
		t3760.tag = v195
		t1049["rbxassetid://121029419529086"] = t3760
		end
		do
		local t3768 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://112381112390648",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericBowRunning"
		}
		do
		local t3769 = { Y = 0, X = 0, Z = 0 }
		t3768.hitbox = t3769
		end
		t3768.fhb = true
		t3768.imdd = 0
		t3768.duih = false
		t3768.rsd = 0
		t3768.umoa = true
		t3768.ibfc = false
		t3768.bfht = 0.3
		t3768.pfh = true
		t3768.pfht = 0.15
		t3768.after = 0
		t3768.dp = false
		t3768.imb = false
		t3768.phd = false
		t3768.smn = false
		t3768.phds = 0
		t3768.iae = false
		t3768.ha = false
		t3768.smod = "WeaponRunningAttackTest"
		t3768.imxd = 72
		t3768.drl = true
		t3768.nvfb = true
		t3768.aatk = false
		t3768.tag = "M1"
		t1049["rbxassetid://112381112390648"] = t3768
		end
		do
		local t3770 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2736 = table.create(1)
		do
		local t3771 = { _type = v193, name = "Release" }
		local t3772 = { Y = 20, X = 20, Z = 20 }
		t3771.hitbox = t3772
		t3771.when = 400
		t3771.ihbc = false
		v2736[1] = t3771
		end
		t3770.actions = v2736
		t3770.ndfb = false
		t3770.nbfb = true
		t3770._id = "rbxassetid://104396998895690"
		t3770.mat = 2000
		t3770.rpue = false
		t3770.srpn = false
		t3770.punishable = 0
		t3770.name = "FangCoilCritical"
		do
		local t3773 = { Y = 0, X = 0, Z = 0 }
		t3770.hitbox = t3773
		end
		t3770.fhb = false
		t3770.imdd = 0
		t3770.duih = false
		t3770.rsd = 0
		t3770.umoa = false
		t3770.ibfc = false
		t3770.bfht = 0.3
		t3770.pfh = false
		t3770.pfht = 0.15
		t3770.after = 0
		t3770.dp = false
		t3770.imb = false
		t3770.phd = false
		t3770.smn = false
		t3770.phds = 0
		t3770.iae = false
		t3770.ha = true
		t3770.smod = "Flourish"
		t3770.imxd = 43
		t3770.drl = true
		t3770.nvfb = false
		t3770.aatk = false
		t3770.tag = "Critical"
		t1049["rbxassetid://104396998895690"] = t3770
		end
		do
		local t3774 = { rpd = 0, hso = 10, ieae = false, iapf = false }
		local v2737 = table.create(1)
		do
		local t3775 = { _type = v193, name = "1" }
		local t3776 = { Y = 15, X = 32, Z = 21 }
		t3775.hitbox = t3776
		t3775.when = 250
		t3775.ihbc = false
		v2737[1] = t3775
		end
		t3774.actions = v2737
		t3774.ndfb = false
		t3774.nbfb = true
		t3774._id = "rbxassetid://130981453118493"
		t3774.mat = 2000
		t3774.rpue = false
		t3774.srpn = false
		t3774.punishable = 0
		t3774.name = "SpinAttack"
		do
		local t3777 = { Y = 10, X = 29, Z = 23 }
		t3774.hitbox = t3777
		end
		t3774.fhb = true
		t3774.imdd = 0
		t3774.duih = true
		t3774.rsd = 0
		t3774.umoa = false
		t3774.ibfc = false
		t3774.bfht = 0.3
		t3774.pfh = false
		t3774.pfht = 0.15
		t3774.after = 0
		t3774.dp = false
		t3774.imb = false
		t3774.phd = false
		t3774.smn = false
		t3774.phds = 0
		t3774.iae = false
		t3774.ha = true
		t3774.smod = v194
		t3774.imxd = 53
		t3774.drl = true
		t3774.nvfb = false
		t3774.aatk = false
		t3774.tag = "Critical"
		t1049["rbxassetid://130981453118493"] = t3774
		end
		do
		local t3778 = { rpd = 0, hso = 8, ieae = false, iapf = false }
		local v2738 = table.create(1)
		do
		local t3779 = { _type = v193, name = "Release" }
		local t3780 = { Y = 25, X = 10, Z = 20 }
		t3779.hitbox = t3780
		t3779.when = 450
		t3779.ihbc = false
		v2738[1] = t3779
		end
		t3778.actions = v2738
		t3778.ndfb = false
		t3778.nbfb = false
		t3778._id = "rbxassetid://17108275299"
		t3778.mat = 2000
		t3778.rpue = false
		t3778.srpn = false
		t3778.punishable = 0
		t3778.name = "BrutePunch2"
		do
		local t3781 = { Y = 0, X = 0, Z = 0 }
		t3778.hitbox = t3781
		end
		t3778.fhb = true
		t3778.imdd = 0
		t3778.duih = false
		t3778.rsd = 0
		t3778.umoa = true
		t3778.ibfc = false
		t3778.bfht = 0.3
		t3778.pfh = false
		t3778.pfht = 0.15
		t3778.after = 0
		t3778.dp = false
		t3778.imb = false
		t3778.phd = false
		t3778.smn = false
		t3778.phds = 0
		t3778.iae = false
		t3778.ha = false
		t3778.smod = "BrutePunch"
		t3778.imxd = 43
		t3778.drl = true
		t3778.nvfb = false
		t3778.aatk = false
		t3778.tag = v195
		t1049["rbxassetid://17108275299"] = t3778
		end
		do
		local t3782 = {
			rpd = 0,
			hso = -5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://14435763579",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "1_GenericPistol1"
		}
		do
		local t3783 = { Y = 0, X = 0, Z = 0 }
		t3782.hitbox = t3783
		end
		t3782.fhb = false
		t3782.imdd = 0
		t3782.duih = false
		t3782.rsd = 0
		t3782.umoa = true
		t3782.ibfc = false
		t3782.bfht = 0.3
		t3782.pfh = true
		t3782.pfht = 0.5000000596046448
		t3782.after = 0
		t3782.dp = false
		t3782.imb = false
		t3782.phd = false
		t3782.smn = false
		t3782.phds = 0.6
		t3782.iae = false
		t3782.ha = false
		t3782.smod = "WeaponTest"
		t3782.imxd = 72
		t3782.drl = true
		t3782.nvfb = true
		t3782.aatk = false
		t3782.tag = "M1"
		t1049["rbxassetid://14435763579"] = t3782
		end
		do
		local t3784 = { rpd = 0, hso = 0, ieae = false, iapf = false }
		local v2739 = table.create(1)
		do
		local t3785 = { _type = v193, name = "1" }
		local t3786 = { Y = 14, X = 14, Z = 14 }
		t3785.hitbox = t3786
		t3785.when = 130
		t3785.ihbc = false
		v2739[1] = t3785
		end
		t3784.actions = v2739
		t3784.ndfb = false
		t3784.nbfb = false
		t3784._id = "rbxassetid://17665602554"
		t3784.mat = 2000
		t3784.rpue = false
		t3784.srpn = false
		t3784.punishable = 0
		t3784.name = "TacetKick"
		do
		local t3787 = { Y = 14, X = 14, Z = 14 }
		t3784.hitbox = t3787
		end
		t3784.fhb = false
		t3784.imdd = 0
		t3784.duih = true
		t3784.rsd = 0
		t3784.umoa = false
		t3784.ibfc = false
		t3784.bfht = 0.3
		t3784.pfh = false
		t3784.pfht = 0.15
		t3784.after = 0
		t3784.dp = false
		t3784.imb = false
		t3784.phd = false
		t3784.smn = false
		t3784.phds = 0
		t3784.iae = false
		t3784.ha = false
		t3784.smod = v194
		t3784.imxd = 86
		t3784.drl = true
		t3784.nvfb = false
		t3784.aatk = false
		t3784.tag = "Mantra"
		t1049["rbxassetid://17665602554"] = t3784
		end
		do
		local t3788 = {
			rpd = 0,
			hso = 0,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = true,
			_id = "rbxassetid://85298007288557",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "RockmallerCrit"
		}
		do
		local t3789 = { Y = 0, X = 0, Z = 0 }
		t3788.hitbox = t3789
		end
		t3788.fhb = true
		t3788.imdd = 0
		t3788.duih = false
		t3788.rsd = 0
		t3788.umoa = true
		t3788.ibfc = false
		t3788.bfht = 0.3
		t3788.pfh = false
		t3788.pfht = 0.15
		t3788.after = 0
		t3788.dp = false
		t3788.imb = false
		t3788.phd = false
		t3788.smn = false
		t3788.phds = 0
		t3788.iae = false
		t3788.ha = true
		t3788.smod = "Rockmaller"
		t3788.imxd = 86
		t3788.drl = true
		t3788.nvfb = false
		t3788.aatk = false
		t3788.tag = "Critical"
		t1049["rbxassetid://85298007288557"] = t3788
		end
		do
		local t3790 = {
			rpd = 0,
			hso = 5,
			ieae = false,
			iapf = false,
			actions = {},
			ndfb = false,
			nbfb = false,
			_id = "rbxassetid://17742747596",
			mat = 2000,
			rpue = false,
			srpn = false,
			punishable = 0,
			name = "2_GenericPistolAerial"
		}
		do
		local t3791 = { Y = 0, X = 0, Z = 0 }
		t3790.hitbox = t3791
		end
		t3790.fhb = true
		t3790.imdd = 0
		t3790.duih = false
		t3790.rsd = 0
		t3790.umoa = true
		t3790.ibfc = false
		t3790.bfht = 0.3
		t3790.pfh = true
		t3790.pfht = 0.15
		t3790.after = 0
		t3790.dp = false
		t3790.imb = false
		t3790.phd = true
		t3790.smn = false
		t3790.phds = 0
		t3790.iae = false
		t3790.ha = false
		t3790.smod = "WeaponAerialAttackTest"
		t3790.imxd = 64
		t3790.drl = true
		t3790.nvfb = true
		t3790.aatk = false
		t3790.tag = v195
		t1049["rbxassetid://17742747596"] = t3790
		end
		do
		local t3792 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2740 = table.create(1)
		do
		local t3793 = { _type = v193, name = "1" }
		local t3794 = { Y = 16, X = 16, Z = 16 }
		t3793.hitbox = t3794
		t3793.when = 533
		t3793.ihbc = false
		v2740[1] = t3793
		end
		t3792.actions = v2740
		t3792.ndfb = false
		t3792.nbfb = false
		t3792._id = "rbxassetid://119153579346494"
		t3792.mat = 2000
		t3792.rpue = false
		t3792.srpn = false
		t3792.punishable = 0
		t3792.name = "2_GenericStaff3"
		do
		local t3795 = { Y = 0, X = 0, Z = 0 }
		t3792.hitbox = t3795
		end
		t3792.fhb = false
		t3792.imdd = 0
		t3792.duih = false
		t3792.rsd = 0
		t3792.umoa = true
		t3792.ibfc = false
		t3792.bfht = 0.3
		t3792.pfh = true
		t3792.pfht = 0.5000000596046448
		t3792.after = 0
		t3792.dp = false
		t3792.imb = false
		t3792.phd = false
		t3792.smn = false
		t3792.phds = 0.6
		t3792.iae = false
		t3792.ha = false
		t3792.smod = "WeaponTest"
		t3792.imxd = 72
		t3792.drl = true
		t3792.nvfb = true
		t3792.aatk = false
		t3792.tag = "M1"
		t1049["rbxassetid://119153579346494"] = t3792
		end
		do
		local t3796 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2741 = table.create(1)
		do
		local t3797 = { _type = v193, name = "1" }
		local t3798 = { Y = 16, X = 16, Z = 16 }
		t3797.hitbox = t3798
		t3797.when = 533
		t3797.ihbc = false
		v2741[1] = t3797
		end
		t3796.actions = v2741
		t3796.ndfb = false
		t3796.nbfb = false
		t3796._id = "rbxassetid://86466909898596"
		t3796.mat = 2000
		t3796.rpue = false
		t3796.srpn = false
		t3796.punishable = 0
		t3796.name = "2_GenericStaff2"
		do
		local t3799 = { Y = 0, X = 0, Z = 0 }
		t3796.hitbox = t3799
		end
		t3796.fhb = false
		t3796.imdd = 0
		t3796.duih = false
		t3796.rsd = 0
		t3796.umoa = true
		t3796.ibfc = false
		t3796.bfht = 0.3
		t3796.pfh = true
		t3796.pfht = 0.5000000596046448
		t3796.after = 0
		t3796.dp = false
		t3796.imb = false
		t3796.phd = false
		t3796.smn = false
		t3796.phds = 0.6
		t3796.iae = false
		t3796.ha = false
		t3796.smod = "WeaponTest"
		t3796.imxd = 72
		t3796.drl = true
		t3796.nvfb = true
		t3796.aatk = false
		t3796.tag = "M1"
		t1049["rbxassetid://86466909898596"] = t3796
		end
		do
		local t3800 = { rpd = 0, hso = -5, ieae = false, iapf = false }
		local v2742 = table.create(1)
		do
		local t3801 = { _type = v193, name = "1" }
		local t3802 = { Y = 16, X = 16, Z = 16 }
		t3801.hitbox = t3802
		t3801.when = 533
		t3801.ihbc = false
		v2742[1] = t3801
		end
		t3800.actions = v2742
		t3800.ndfb = false
		t3800.nbfb = false
		t3800._id = "rbxassetid://93964938784148"
		t3800.mat = 2000
		t3800.rpue = false
		t3800.srpn = false
		t3800.punishable = 0
		t3800.name = "2_genericStaff1"
		do
		local t3803 = { Y = 0, X = 0, Z = 0 }
		t3800.hitbox = t3803
		end
		t3800.fhb = false
		t3800.imdd = 0
		t3800.duih = false
		t3800.rsd = 0
		t3800.umoa = true
		t3800.ibfc = false
		t3800.bfht = 0.3
		t3800.pfh = true
		t3800.pfht = 0.5000000596046448
		t3800.after = 0
		t3800.dp = false
		t3800.imb = false
		t3800.phd = false
		t3800.smn = false
		t3800.phds = 0.6
		t3800.iae = false
		t3800.ha = false
		t3800.smod = "WeaponTest"
		t3800.imxd = 72
		t3800.drl = true
		t3800.nvfb = true
		t3800.aatk = false
		t3800.tag = "M1"
		t1049["rbxassetid://93964938784148"] = t3800
		end
		load(t1044, t1049)
		local load2 = t1045.load
		local t3804 = {}
		do
		local t3805 = {
			umoa = false,
			ibfc = false,
			ilp = false,
			rpd = 0,
			ename = "GenericTelegraph",
			smod = v194,
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = false,
			rsd = 0,
			after = 0,
			duih = true,
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t3806 = { Y = 0, X = 0, Z = 0 }
		t3805.hitbox = t3806
		t3805.punishable = 0
		t3805.name = "GenericTelegraph"
		t3805.imxd = 0
		t3805.drl = true
		t3805.fhb = true
		t3805.imdd = 0
		t3805.tag = v195
		t3804.GenericTelegraph = t3805
		end
		do
		local t3807 = {
			umoa = true,
			ibfc = false,
			ilp = false,
			rpd = 0,
			ename = "SilentheartWarn",
			smod = "SilentheartWarn",
			hso = 0,
			flp = true,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.5000000596046448
		}
		local v2743 = table.create(2)
		local t3808 = { _type = "Start Block", name = "1" }
		local t3809 = { Y = 300, X = 300, Z = 300 }
		t3808.hitbox = t3809
		t3808.when = 250
		t3808.ihbc = false
		local t3810 = { _type = "End Block", name = "2" }
		local t3811 = { Y = 300, X = 300, Z = 300 }
		t3810.hitbox = t3811
		t3810.when = 400
		t3810.ihbc = false
		v2743[1] = t3808
		v2743[2] = t3810
		t3807.actions = v2743
		t3807.ndfb = false
		t3807.rsd = 0
		t3807.after = 0
		t3807.duih = false
		t3807.nvfb = false
		t3807.rpue = false
		t3807.srpn = false
		t3807.aatk = false
		local t3812 = { Y = 0, X = 0, Z = 0 }
		t3807.hitbox = t3812
		t3807.punishable = 0
		t3807.name = "SilentheartWarn"
		t3807.imxd = 56
		t3807.drl = true
		t3807.fhb = false
		t3807.imdd = 0
		t3807.tag = v195
		t3804.SilentheartWarn = t3807
		end
		do
		local t3813 = {
			umoa = false,
			ibfc = false,
			ilp = false,
			rpd = 0,
			ename = "StringClusterIndicator",
			smod = v194,
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2744 = table.create(1)
		local t3814 = { _type = v193, name = "1" }
		local t3815 = { Y = 28, X = 25, Z = 25 }
		t3814.hitbox = t3815
		t3814.when = 400
		t3814.ihbc = false
		v2744[1] = t3814
		t3813.actions = v2744
		t3813.ndfb = false
		t3813.rsd = 0
		t3813.after = 0
		t3813.duih = false
		t3813.nvfb = false
		t3813.rpue = false
		t3813.srpn = false
		t3813.aatk = false
		local t3816 = { Y = 0, X = 0, Z = 0 }
		t3813.hitbox = t3816
		t3813.punishable = 0
		t3813.name = "StringClusterIndicator"
		t3813.imxd = 204
		t3813.drl = true
		t3813.fhb = true
		t3813.imdd = 0
		t3813.tag = v195
		t3804.StringClusterIndicator = t3813
		end
		do
		local t3817 = {
			umoa = false,
			ibfc = false,
			ilp = false,
			rpd = 0,
			ename = "DodgePlsIndicator",
			smod = v194,
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2745 = table.create(1)
		local t3818 = { _type = "Forced Full Dodge", name = "1" }
		local t3819 = { Y = 28, X = 25, Z = 25 }
		t3818.hitbox = t3819
		t3818.when = 450
		t3818.ihbc = false
		v2745[1] = t3818
		t3817.actions = v2745
		t3817.ndfb = false
		t3817.rsd = 0
		t3817.after = 0
		t3817.duih = false
		t3817.nvfb = false
		t3817.rpue = false
		t3817.srpn = false
		t3817.aatk = false
		local t3820 = { Y = 0, X = 0, Z = 0 }
		t3817.hitbox = t3820
		t3817.punishable = 0
		t3817.name = "DodgePlsIndicator"
		t3817.imxd = 204
		t3817.drl = true
		t3817.fhb = true
		t3817.imdd = 0
		t3817.tag = v195
		t3804.DodgePlsIndicator = t3817
		end
		do
		local t3821 = {
			umoa = true,
			ibfc = false,
			ilp = false,
			rpd = 0,
			ename = "GolemLaserCharge",
			smod = "GolemBeam",
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2746 = table.create(1)
		local t3822 = { _type = "Dodge", name = "Release" }
		local t3823 = { Y = 40, X = 15, Z = 25 }
		t3822.hitbox = t3823
		t3822.when = 2300
		t3822.ihbc = false
		v2746[1] = t3822
		t3821.actions = v2746
		t3821.ndfb = false
		t3821.rsd = 0
		t3821.after = 0
		t3821.duih = false
		t3821.nvfb = false
		t3821.rpue = true
		t3821.srpn = false
		t3821.aatk = false
		local t3824 = { Y = 0, X = 0, Z = 0 }
		t3821.hitbox = t3824
		t3821.punishable = 0
		t3821.name = "GolemBeam"
		t3821.imxd = 107
		t3821.drl = true
		t3821.fhb = true
		t3821.imdd = 0
		t3821.tag = v195
		t3804.GolemLaserCharge = t3821
		end
		do
		local t3825 = {
			umoa = true,
			ibfc = false,
			ilp = false,
			rpd = 0,
			ename = "DisplayThorns",
			smod = "DisplayThorns",
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = false,
			rsd = 0,
			after = 0,
			duih = false,
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t3826 = { Y = 0, X = 0, Z = 0 }
		t3825.hitbox = t3826
		t3825.punishable = 0
		t3825.name = "DisplayThorns"
		t3825.imxd = 193
		t3825.drl = true
		t3825.fhb = false
		t3825.imdd = 0
		t3825.tag = v195
		t3804.DisplayThorns = t3825
		end
		do
		local t3827 = {
			umoa = true,
			ibfc = false,
			ilp = false,
			rpd = 250,
			ename = "OwlDisperse",
			smod = "OwlDisperse",
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = true,
			rsd = 800,
			after = 0,
			duih = true,
			nvfb = false,
			rpue = true,
			srpn = false,
			aatk = false
		}
		local t3828 = { Y = 120, X = 120, Z = 120 }
		t3827.hitbox = t3828
		t3827.punishable = 0
		t3827.name = "OwlDisperse"
		t3827.imxd = 120
		t3827.drl = true
		t3827.fhb = false
		t3827.imdd = 0
		t3827.tag = v195
		t3804.OwlDisperse = t3827
		end
		do
		local t3829 = {
			umoa = false,
			ibfc = false,
			ilp = false,
			rpd = 0,
			ename = "JumpClusterIndicator",
			smod = v194,
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2747 = table.create(1)
		local t3830 = { _type = "Jump", name = "1" }
		local t3831 = { Y = 28, X = 25, Z = 25 }
		t3830.hitbox = t3831
		t3830.when = 450
		t3830.ihbc = false
		v2747[1] = t3830
		t3829.actions = v2747
		t3829.ndfb = false
		t3829.rsd = 0
		t3829.after = 0
		t3829.duih = false
		t3829.nvfb = false
		t3829.rpue = false
		t3829.srpn = false
		t3829.aatk = false
		local t3832 = { Y = 0, X = 0, Z = 0 }
		t3829.hitbox = t3832
		t3829.punishable = 0
		t3829.name = "JumpClusterIndicator"
		t3829.imxd = 204
		t3829.drl = true
		t3829.fhb = true
		t3829.imdd = 0
		t3829.tag = v195
		t3804.JumpClusterIndicator = t3829
		end
		do
		local t3833 = {
			umoa = false,
			ibfc = false,
			ilp = false,
			rpd = 0,
			ename = "ManiWindup",
			smod = v194,
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2748 = table.create(1)
		local t3834 = { _type = v193, name = "1" }
		local t3835 = { Y = 300, X = 300, Z = 300 }
		t3834.hitbox = t3835
		t3834.when = 400
		t3834.ihbc = false
		v2748[1] = t3834
		t3833.actions = v2748
		t3833.ndfb = true
		t3833.rsd = 0
		t3833.after = 0
		t3833.duih = false
		t3833.nvfb = false
		t3833.rpue = false
		t3833.srpn = false
		t3833.aatk = false
		local t3836 = { Y = 0, X = 0, Z = 0 }
		t3833.hitbox = t3836
		t3833.punishable = 0
		t3833.name = "ManiWindup"
		t3833.imxd = 107
		t3833.drl = true
		t3833.fhb = false
		t3833.imdd = 0
		t3833.tag = v195
		t3804.ManiWindup = t3833
		end
		do
		local t3837 = {
			umoa = false,
			ibfc = false,
			ilp = true,
			rpd = 0,
			ename = "MetalArmaSwing",
			smod = v194,
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2749 = table.create(1)
		local t3838 = { _type = v193, name = "1" }
		local t3839 = { Y = 31, X = 31, Z = 31 }
		t3838.hitbox = t3839
		t3838.when = 400
		t3838.ihbc = false
		v2749[1] = t3838
		t3837.actions = v2749
		t3837.ndfb = false
		t3837.rsd = 0
		t3837.after = 0
		t3837.duih = false
		t3837.nvfb = false
		t3837.rpue = false
		t3837.srpn = false
		t3837.aatk = false
		local t3840 = { Y = 0, X = 0, Z = 0 }
		t3837.hitbox = t3840
		t3837.punishable = 0
		t3837.name = "MetalArmament"
		t3837.imxd = 53
		t3837.drl = true
		t3837.fhb = false
		t3837.imdd = 0
		t3837.tag = v195
		t3804.MetalArmaSwing = t3837
		end
		do
		local t3841 = {
			umoa = true,
			ibfc = false,
			ilp = false,
			rpd = 0,
			ename = "DisplayThornsRed",
			smod = "DisplayThornsRed",
			hso = 0,
			flp = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = false,
			rsd = 0,
			after = 0,
			duih = false,
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t3842 = { Y = 0, X = 0, Z = 0 }
		t3841.hitbox = t3842
		t3841.punishable = 0
		t3841.name = "DisplayThornsRed"
		t3841.imxd = 193
		t3841.drl = true
		t3841.fhb = false
		t3841.imdd = 0
		t3841.tag = v195
		t3804.DisplayThornsRed = t3841
		end
		load2(t1045, t3804)
		local load3 = t1046.load
		local t3843 = {}
		do
		local t3844 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "BlueBall",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2750 = table.create(1)
		local t3845 = { _type = v193, name = "1" }
		local t3846 = { Y = 0, X = 0, Z = 0 }
		t3845.hitbox = t3846
		t3845.when = 0
		t3845.ihbc = false
		v2750[1] = t3845
		t3844.actions = v2750
		t3844.ndfb = false
		t3844.rsd = 0
		t3844.after = 0
		t3844.uhc = true
		t3844.nvfb = false
		t3844.rpue = false
		t3844.srpn = false
		t3844.aatk = false
		local t3847 = { Y = 9, X = 9, Z = 13 }
		t3844.hitbox = t3847
		t3844.punishable = 0
		t3844.name = "FlameSentinelAzure"
		t3844.imxd = 80
		t3844.drl = true
		t3844.fhb = true
		t3844.imdd = 0
		t3844.tag = v195
		t3843.BlueBall = t3844
		end
		do
		local t3848 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "SnareTrap",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2751 = table.create(1)
		local t3849 = { _type = v193, name = "1" }
		local t3850 = { Y = 18, X = 18, Z = 18 }
		t3849.hitbox = t3850
		t3849.when = 630
		t3849.ihbc = false
		v2751[1] = t3849
		t3848.actions = v2751
		t3848.ndfb = false
		t3848.rsd = 0
		t3848.after = 0
		t3848.uhc = false
		t3848.nvfb = false
		t3848.rpue = false
		t3848.srpn = false
		t3848.aatk = false
		local t3851 = { Y = 0, X = 0, Z = 0 }
		t3848.hitbox = t3851
		t3848.punishable = 0
		t3848.name = "SnareTrap"
		t3848.imxd = 80
		t3848.drl = true
		t3848.fhb = false
		t3848.imdd = 0
		t3848.tag = v195
		t3843.SnareTrap = t3848
		end
		do
		local t3852 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "PhoenixFlash",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2752 = table.create(1)
		local t3853 = { _type = v193, name = "1" }
		local t3854 = { Y = 148, X = 150, Z = 150 }
		t3853.hitbox = t3854
		t3853.when = 400
		t3853.ihbc = false
		v2752[1] = t3853
		t3852.actions = v2752
		t3852.ndfb = false
		t3852.rsd = 0
		t3852.after = 0
		t3852.uhc = false
		t3852.nvfb = false
		t3852.rpue = false
		t3852.srpn = false
		t3852.aatk = false
		local t3855 = { Y = 0, X = 0, Z = 0 }
		t3852.hitbox = t3855
		t3852.punishable = 0
		t3852.name = "FlameBlind"
		t3852.imxd = 183
		t3852.drl = true
		t3852.fhb = false
		t3852.imdd = 0
		t3852.tag = v195
		t3843.PhoenixFlash = t3852
		end
		do
		local t3856 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "WindSlashProjectile",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2753 = table.create(1)
		local t3857 = { _type = v193, name = "1" }
		local t3858 = { Y = 0, X = 0, Z = 0 }
		t3857.hitbox = t3858
		t3857.when = 0
		t3857.ihbc = false
		v2753[1] = t3857
		t3856.actions = v2753
		t3856.ndfb = false
		t3856.rsd = 0
		t3856.after = 0
		t3856.uhc = true
		t3856.nvfb = false
		t3856.rpue = false
		t3856.srpn = false
		t3856.aatk = false
		local t3859 = { Y = 18, X = 18, Z = 52 }
		t3856.hitbox = t3859
		t3856.punishable = 0
		t3856.name = "WindBlade"
		t3856.imxd = 134
		t3856.drl = true
		t3856.fhb = true
		t3856.imdd = 15
		t3856.tag = v195
		t3843.WindSlashProjectile = t3856
		end
		do
		local t3860 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Iceberg",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2754 = table.create(1)
		local t3861 = { _type = v193, name = "Release" }
		local t3862 = { Y = 0, X = 0, Z = 0 }
		t3861.hitbox = t3862
		t3861.when = 0
		t3861.ihbc = false
		v2754[1] = t3861
		t3860.actions = v2754
		t3860.ndfb = false
		t3860.rsd = 0
		t3860.after = 0
		t3860.uhc = false
		t3860.nvfb = false
		t3860.rpue = false
		t3860.srpn = false
		t3860.aatk = false
		local t3863 = { Y = 0, X = 0, Z = 40 }
		t3860.hitbox = t3863
		t3860.punishable = 0
		t3860.name = "Iceberg"
		t3860.imxd = 129
		t3860.drl = true
		t3860.fhb = true
		t3860.imdd = 0
		t3860.tag = v195
		t3843.Iceberg = t3860
		end
		do
		local t3864 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "CrystalLaser",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2755 = table.create(1)
		local t3865 = { _type = v193, name = "1" }
		local t3866 = { Y = 0, X = 0, Z = 0 }
		t3865.hitbox = t3866
		t3865.when = 0
		t3865.ihbc = false
		v2755[1] = t3865
		t3864.actions = v2755
		t3864.ndfb = false
		t3864.rsd = 0
		t3864.after = 0
		t3864.uhc = true
		t3864.nvfb = false
		t3864.rpue = false
		t3864.srpn = false
		t3864.aatk = false
		local t3867 = { Y = 6, X = 7, Z = 20 }
		t3864.hitbox = t3867
		t3864.punishable = 0
		t3864.name = "CrystalLaser"
		t3864.imxd = 409
		t3864.drl = true
		t3864.fhb = false
		t3864.imdd = 25
		t3864.tag = v195
		t3843.CrystalLaser = t3864
		end
		do
		local t3868 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "IceBird",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2756 = table.create(1)
		local t3869 = { _type = v193, name = "1" }
		local t3870 = { Y = 0, X = 0, Z = 0 }
		t3869.hitbox = t3870
		t3869.when = 0
		t3869.ihbc = false
		v2756[1] = t3869
		t3868.actions = v2756
		t3868.ndfb = false
		t3868.rsd = 0
		t3868.after = 0
		t3868.uhc = true
		t3868.nvfb = false
		t3868.rpue = false
		t3868.srpn = false
		t3868.aatk = false
		local t3871 = { Y = 7, X = 7, Z = 31 }
		t3868.hitbox = t3871
		t3868.punishable = 0
		t3868.name = "IceBird"
		t3868.imxd = 86
		t3868.drl = true
		t3868.fhb = true
		t3868.imdd = 0
		t3868.tag = v195
		t3843.IceBird = t3868
		end
		do
		local t3872 = {
			pis = false,
			umoa = true,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "ArcSpell",
			smod = "GlacialArc",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = true,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = false,
			rsd = 0,
			after = 0,
			uhc = false,
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t3873 = { Y = 0, X = 0, Z = 0 }
		t3872.hitbox = t3873
		t3872.punishable = 0
		t3872.name = "ArcSpell"
		t3872.imxd = 140
		t3872.drl = true
		t3872.fhb = true
		t3872.imdd = 0
		t3872.tag = v195
		t3843.ArcSpell = t3872
		end
		do
		local t3874 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "SpearPartSplinter",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2757 = table.create(1)
		local t3875 = { _type = v193, name = "1" }
		local t3876 = { Y = 0, X = 0, Z = 0 }
		t3875.hitbox = t3876
		t3875.when = 0
		t3875.ihbc = false
		v2757[1] = t3875
		t3874.actions = v2757
		t3874.ndfb = false
		t3874.rsd = 0
		t3874.after = 0
		t3874.uhc = true
		t3874.nvfb = false
		t3874.rpue = false
		t3874.srpn = false
		t3874.aatk = false
		local t3877 = { Y = 20, X = 20, Z = 71 }
		t3874.hitbox = t3877
		t3874.punishable = 0
		t3874.name = "GrandSpark"
		t3874.imxd = 258
		t3874.drl = true
		t3874.fhb = true
		t3874.imdd = 20
		t3874.tag = v195
		t3843.SpearPartSplinter = t3874
		end
		do
		local t3878 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Rock",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2758 = table.create(1)
		local t3879 = { _type = v193, name = "1" }
		local t3880 = { Y = 0, X = 0, Z = 0 }
		t3879.hitbox = t3880
		t3879.when = 0
		t3879.ihbc = false
		v2758[1] = t3879
		t3878.actions = v2758
		t3878.ndfb = false
		t3878.rsd = 0
		t3878.after = 0
		t3878.uhc = true
		t3878.nvfb = false
		t3878.rpue = false
		t3878.srpn = false
		t3878.aatk = false
		local t3881 = { Y = 54, X = 54, Z = 54 }
		t3878.hitbox = t3881
		t3878.punishable = 0
		t3878.name = "Rock"
		t3878.imxd = 0
		t3878.drl = true
		t3878.fhb = false
		t3878.imdd = 18
		t3878.tag = v195
		t3843.Rock = t3878
		end
		do
		local t3882 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "BoulderProjectile",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2759 = table.create(1)
		local t3883 = { _type = "Forced Full Dodge", name = "Contact" }
		local t3884 = { Y = 0, X = 0, Z = 0 }
		t3883.hitbox = t3884
		t3883.when = 0
		t3883.ihbc = false
		v2759[1] = t3883
		t3882.actions = v2759
		t3882.ndfb = false
		t3882.rsd = 0
		t3882.after = 0
		t3882.uhc = true
		t3882.nvfb = false
		t3882.rpue = false
		t3882.srpn = false
		t3882.aatk = false
		local t3885 = { Y = 33, X = 33, Z = 60 }
		t3882.hitbox = t3885
		t3882.punishable = 0
		t3882.name = "BoulderProjectile"
		t3882.imxd = 506
		t3882.drl = true
		t3882.fhb = false
		t3882.imdd = 10
		t3882.tag = v195
		t3843.BoulderProjectile = t3882
		end
		do
		local t3886 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Hitb",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2760 = table.create(1)
		local t3887 = { _type = v193, name = "1" }
		local t3888 = { Y = 0, X = 0, Z = 0 }
		t3887.hitbox = t3888
		t3887.when = 0
		t3887.ihbc = false
		v2760[1] = t3887
		t3886.actions = v2760
		t3886.ndfb = false
		t3886.rsd = 0
		t3886.after = 0
		t3886.uhc = true
		t3886.nvfb = false
		t3886.rpue = false
		t3886.srpn = false
		t3886.aatk = false
		local t3889 = { Y = 15, X = 15, Z = 40 }
		t3886.hitbox = t3889
		t3886.punishable = 0
		t3886.name = "FlameBallista"
		t3886.imxd = 506
		t3886.drl = true
		t3886.fhb = true
		t3886.imdd = 23
		t3886.tag = v195
		t3843.Hitb = t3886
		end
		do
		local t3890 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "WaterComing",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2761 = table.create(1)
		local t3891 = { _type = "Dodge", name = "1" }
		local t3892 = { Y = 0, X = 0, Z = 0 }
		t3891.hitbox = t3892
		t3891.when = 50
		t3891.ihbc = false
		v2761[1] = t3891
		t3890.actions = v2761
		t3890.ndfb = false
		t3890.rsd = 0
		t3890.after = 0
		t3890.uhc = true
		t3890.nvfb = false
		t3890.rpue = false
		t3890.srpn = false
		t3890.aatk = false
		local t3893 = { Y = 12, X = 12, Z = 12 }
		t3890.hitbox = t3893
		t3890.punishable = 0
		t3890.name = "AbyssalRidge"
		t3890.imxd = 140
		t3890.drl = true
		t3890.fhb = false
		t3890.imdd = 3
		t3890.tag = v195
		t3843.WaterComing = t3890
		end
		do
		local t3894 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "SoulBeamPart",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2762 = table.create(1)
		local t3895 = { _type = v193, name = "1" }
		local t3896 = { Y = 15, X = 14, Z = 27 }
		t3895.hitbox = t3896
		t3895.when = 550
		t3895.ihbc = false
		v2762[1] = t3895
		t3894.actions = v2762
		t3894.ndfb = false
		t3894.rsd = 0
		t3894.after = 0
		t3894.uhc = true
		t3894.nvfb = false
		t3894.rpue = false
		t3894.srpn = false
		t3894.aatk = false
		local t3897 = { Y = 14, X = 14, Z = 27 }
		t3894.hitbox = t3897
		t3894.punishable = 0
		t3894.name = "SoulBeamPart"
		t3894.imxd = 140
		t3894.drl = true
		t3894.fhb = true
		t3894.imdd = 0
		t3894.tag = v195
		t3843.SoulBeamPart = t3894
		end
		do
		local t3898 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "WindKickBrick",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2763 = table.create(1)
		local t3899 = { _type = v193, name = "Release" }
		local t3900 = { Y = 0, X = 0, Z = 0 }
		t3899.hitbox = t3900
		t3899.when = 0
		t3899.ihbc = false
		v2763[1] = t3899
		t3898.actions = v2763
		t3898.ndfb = false
		t3898.rsd = 0
		t3898.after = 0
		t3898.uhc = true
		t3898.nvfb = false
		t3898.rpue = false
		t3898.srpn = false
		t3898.aatk = false
		local t3901 = { Y = 20, X = 20, Z = 46 }
		t3898.hitbox = t3901
		t3898.punishable = 0
		t3898.name = "WindKickBrick"
		t3898.imxd = 150
		t3898.drl = true
		t3898.fhb = false
		t3898.imdd = 41
		t3898.tag = v195
		t3843.WindKickBrick = t3898
		end
		do
		local t3902 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Cannonball",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2764 = table.create(1)
		local t3903 = { _type = "Dodge", name = "1" }
		local t3904 = { Y = 0, X = 0, Z = 0 }
		t3903.hitbox = t3904
		t3903.when = 0
		t3903.ihbc = false
		v2764[1] = t3903
		t3902.actions = v2764
		t3902.ndfb = false
		t3902.rsd = 0
		t3902.after = 0
		t3902.uhc = true
		t3902.nvfb = false
		t3902.rpue = false
		t3902.srpn = false
		t3902.aatk = false
		local t3905 = { Y = 32, X = 32, Z = 68 }
		t3902.hitbox = t3905
		t3902.punishable = 0
		t3902.name = "Cannonball"
		t3902.imxd = 614
		t3902.drl = true
		t3902.fhb = false
		t3902.imdd = 31
		t3902.tag = v195
		t3843.Cannonball = t3902
		end
		do
		local t3906 = {
			pis = false,
			umoa = true,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "PerilousAttack",
			smod = "PerilousAttack",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = true,
			nbfb = false,
			bfht = 0.3
		}
		local v2765 = table.create(1)
		local t3907 = { _type = "Forced Full Dodge", name = "Release" }
		local t3908 = { Y = 300, X = 300, Z = 300 }
		t3907.hitbox = t3908
		t3907.when = 585
		t3907.ihbc = false
		v2765[1] = t3907
		t3906.actions = v2765
		t3906.ndfb = false
		t3906.rsd = 0
		t3906.after = 0
		t3906.uhc = false
		t3906.nvfb = false
		t3906.rpue = false
		t3906.srpn = false
		t3906.aatk = false
		local t3909 = { Y = 0, X = 0, Z = 0 }
		t3906.hitbox = t3909
		t3906.punishable = 0
		t3906.name = "PerilousAttack"
		t3906.imxd = 140
		t3906.drl = true
		t3906.fhb = false
		t3906.imdd = 0
		t3906.tag = v195
		t3843.PerilousAttack = t3906
		end
		do
		local t3910 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "IceSlash",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2766 = table.create(1)
		local t3911 = { _type = v193, name = "1" }
		local t3912 = { Y = 15, X = 15, Z = 34 }
		t3911.hitbox = t3912
		t3911.when = 200
		t3911.ihbc = false
		v2766[1] = t3911
		t3910.actions = v2766
		t3910.ndfb = false
		t3910.rsd = 0
		t3910.after = 0
		t3910.uhc = true
		t3910.nvfb = false
		t3910.rpue = false
		t3910.srpn = false
		t3910.aatk = false
		local t3913 = { Y = 14, X = 14, Z = 67 }
		t3910.hitbox = t3913
		t3910.punishable = 0
		t3910.name = "IceSlash"
		t3910.imxd = 118
		t3910.drl = true
		t3910.fhb = false
		t3910.imdd = 23
		t3910.tag = v195
		t3843.IceSlash = t3910
		end
		do
		local t3914 = {
			pis = false,
			umoa = true,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "EruptionPart",
			smod = "Tornado",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2767 = table.create(2)
		local t3915 = { _type = "Start Block", name = "1" }
		local t3916 = { Y = 32, X = 31, Z = 31 }
		t3915.hitbox = t3916
		t3915.when = 100
		t3915.ihbc = false
		local t3917 = { _type = "End Block", name = "2" }
		local t3918 = { Y = 32, X = 31, Z = 31 }
		t3917.hitbox = t3918
		t3917.when = 4200
		t3917.ihbc = false
		v2767[1] = t3915
		v2767[2] = t3917
		t3914.actions = v2767
		t3914.ndfb = false
		t3914.rsd = 0
		t3914.after = 0
		t3914.uhc = false
		t3914.nvfb = false
		t3914.rpue = false
		t3914.srpn = false
		t3914.aatk = false
		local t3919 = { Y = 20, X = 20, Z = 20 }
		t3914.hitbox = t3919
		t3914.punishable = 0
		t3914.name = "Tornado"
		t3914.imxd = 129
		t3914.drl = true
		t3914.fhb = false
		t3914.imdd = 0
		t3914.tag = v195
		t3843.EruptionPart = t3914
		end
		do
		local t3920 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "WindTrap",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2768 = table.create(1)
		local t3921 = { _type = "Dodge", name = "1" }
		local t3922 = { Y = 0, X = 0, Z = 0 }
		t3921.hitbox = t3922
		t3921.when = 0
		t3921.ihbc = false
		v2768[1] = t3921
		t3920.actions = v2768
		t3920.ndfb = false
		t3920.rsd = 0
		t3920.after = 0
		t3920.uhc = true
		t3920.nvfb = false
		t3920.rpue = false
		t3920.srpn = false
		t3920.aatk = false
		local t3923 = { Y = 15, X = 15, Z = 15 }
		t3920.hitbox = t3923
		t3920.punishable = 0
		t3920.name = "GaleTrap"
		t3920.imxd = 172
		t3920.drl = true
		t3920.fhb = false
		t3920.imdd = 0
		t3920.tag = v195
		t3843.WindTrap = t3920
		end
		do
		local t3924 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "ForgedBlade",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2769 = table.create(1)
		local t3925 = { _type = v193, name = "1" }
		local t3926 = { Y = 0, X = 0, Z = 0 }
		t3925.hitbox = t3926
		t3925.when = 0
		t3925.ihbc = false
		v2769[1] = t3925
		t3924.actions = v2769
		t3924.ndfb = false
		t3924.rsd = 0
		t3924.after = 0
		t3924.uhc = true
		t3924.nvfb = false
		t3924.rpue = false
		t3924.srpn = false
		t3924.aatk = false
		local t3927 = { Y = 70, X = 13, Z = 12 }
		t3924.hitbox = t3927
		t3924.punishable = 0
		t3924.name = "WindForgeMultiplying"
		t3924.imxd = 210
		t3924.drl = true
		t3924.fhb = true
		t3924.imdd = 16
		t3924.tag = v195
		t3843.ForgedBlade = t3924
		end
		do
		local t3928 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "IceBirdRed",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2770 = table.create(1)
		local t3929 = { _type = v193, name = "1" }
		local t3930 = { Y = 0, X = 0, Z = 0 }
		t3929.hitbox = t3930
		t3929.when = 0
		t3929.ihbc = false
		v2770[1] = t3929
		t3928.actions = v2770
		t3928.ndfb = false
		t3928.rsd = 0
		t3928.after = 0
		t3928.uhc = true
		t3928.nvfb = false
		t3928.rpue = false
		t3928.srpn = false
		t3928.aatk = false
		local t3931 = { Y = 7, X = 7, Z = 29 }
		t3928.hitbox = t3931
		t3928.punishable = 0
		t3928.name = "IceBirdRed"
		t3928.imxd = 86
		t3928.drl = true
		t3928.fhb = true
		t3928.imdd = 0
		t3928.tag = v195
		t3843.IceBirdRed = t3928
		end
		do
		local t3932 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Shard",
			smod = "ShardBow",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2771 = table.create(2)
		local t3933 = { _type = "Start Block", name = "1" }
		local t3934 = { Y = 0, X = 0, Z = 0 }
		t3933.hitbox = t3934
		t3933.when = 0
		t3933.ihbc = false
		local t3935 = { _type = "End Block", name = "2" }
		local t3936 = { Y = 71, X = 72, Z = 76 }
		t3935.hitbox = t3936
		t3935.when = 900
		t3935.ihbc = false
		v2771[1] = t3933
		v2771[2] = t3935
		t3932.actions = v2771
		t3932.ndfb = false
		t3932.rsd = 0
		t3932.after = 0
		t3932.uhc = false
		t3932.nvfb = false
		t3932.rpue = false
		t3932.srpn = false
		t3932.aatk = false
		local t3937 = { Y = 45, X = 46, Z = 31 }
		t3932.hitbox = t3937
		t3932.punishable = 0
		t3932.name = "Shard"
		t3932.imxd = 161
		t3932.drl = true
		t3932.fhb = false
		t3932.imdd = 19
		t3932.tag = v195
		t3843.Shard = t3932
		end
		do
		local t3938 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "COOL_DETONATE2",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2772 = table.create(1)
		local t3939 = { _type = "Teleport Up", name = "1" }
		local t3940 = { Y = 29, X = 49, Z = 14 }
		t3939.hitbox = t3940
		t3939.when = 0
		t3939.ihbc = false
		v2772[1] = t3939
		t3938.actions = v2772
		t3938.ndfb = false
		t3938.rsd = 0
		t3938.after = 0
		t3938.uhc = false
		t3938.nvfb = false
		t3938.rpue = false
		t3938.srpn = false
		t3938.aatk = false
		local t3941 = { Y = 0, X = 0, Z = 0 }
		t3938.hitbox = t3941
		t3938.punishable = 0
		t3938.name = "L2ORB"
		t3938.imxd = 129
		t3938.drl = true
		t3938.fhb = true
		t3938.imdd = 0
		t3938.tag = v195
		t3843.COOL_DETONATE2 = t3938
		end
		do
		local t3942 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Gun",
			smod = v194,
			hso = 32,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2773 = table.create(1)
		local t3943 = { _type = v193, name = "1" }
		local t3944 = { Y = 0, X = 0, Z = 0 }
		t3943.hitbox = t3944
		t3943.when = 300
		t3943.ihbc = false
		v2773[1] = t3943
		t3942.actions = v2773
		t3942.ndfb = false
		t3942.rsd = 0
		t3942.after = 0
		t3942.uhc = true
		t3942.nvfb = false
		t3942.rpue = false
		t3942.srpn = false
		t3942.aatk = false
		local t3945 = { Y = 7, X = 7, Z = 32 }
		t3942.hitbox = t3945
		t3942.punishable = 0
		t3942.name = "MetalTurret"
		t3942.imxd = 75
		t3942.drl = true
		t3942.fhb = true
		t3942.imdd = 9
		t3942.tag = v195
		t3843.Gun = t3942
		end
		do
		local t3946 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "ArdourBall2",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2774 = table.create(1)
		local t3947 = { _type = v193, name = "1" }
		local t3948 = { Y = 0, X = 0, Z = 0 }
		t3947.hitbox = t3948
		t3947.when = 0
		t3947.ihbc = false
		v2774[1] = t3947
		t3946.actions = v2774
		t3946.ndfb = true
		t3946.rsd = 0
		t3946.after = 0
		t3946.uhc = false
		t3946.nvfb = true
		t3946.rpue = false
		t3946.srpn = false
		t3946.aatk = false
		local t3949 = { Y = 20, X = 20, Z = 20 }
		t3946.hitbox = t3949
		t3946.punishable = 0
		t3946.name = "TrialOrbs"
		t3946.imxd = 420
		t3946.drl = true
		t3946.fhb = false
		t3946.imdd = 15
		t3946.tag = v195
		t3843.ArdourBall2 = t3946
		end
		do
		local t3950 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "IceCircle",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2775 = table.create(1)
		local t3951 = { _type = v193, name = "1" }
		local t3952 = { Y = 20, X = 20, Z = 20 }
		t3951.hitbox = t3952
		t3951.when = 300
		t3951.ihbc = false
		v2775[1] = t3951
		t3950.actions = v2775
		t3950.ndfb = false
		t3950.rsd = 0
		t3950.after = 0
		t3950.uhc = true
		t3950.nvfb = false
		t3950.rpue = false
		t3950.srpn = false
		t3950.aatk = false
		local t3953 = { Y = 0, X = 0, Z = 0 }
		t3950.hitbox = t3953
		t3950.punishable = 0
		t3950.name = "IceSpike"
		t3950.imxd = 75
		t3950.drl = true
		t3950.fhb = false
		t3950.imdd = 0
		t3950.tag = v195
		t3843.IceCircle = t3950
		end
		do
		local t3954 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Bangles",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2776 = table.create(1)
		local t3955 = { _type = v193, name = "1" }
		local t3956 = { Y = 32, X = 24, Z = 25 }
		t3955.hitbox = t3956
		t3955.when = 500
		t3955.ihbc = false
		v2776[1] = t3955
		t3954.actions = v2776
		t3954.ndfb = true
		t3954.rsd = 0
		t3954.after = 0
		t3954.uhc = false
		t3954.nvfb = false
		t3954.rpue = false
		t3954.srpn = false
		t3954.aatk = false
		local t3957 = { Y = 20, X = 42, Z = 36 }
		t3954.hitbox = t3957
		t3954.punishable = 0
		t3954.name = "GaleSaintsworn"
		t3954.imxd = 96
		t3954.drl = true
		t3954.fhb = true
		t3954.imdd = 0
		t3954.tag = "Mantra"
		t3843.Bangles = t3954
		end
		do
		local t3958 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "sphereinner",
			smod = "ScarletCannon",
			hso = 0,
			ibfc = true,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2777 = table.create(2)
		local t3959 = { _type = "Start Block", name = "1" }
		local t3960 = { Y = 0, X = 0, Z = 0 }
		t3959.hitbox = t3960
		t3959.when = 0
		t3959.ihbc = false
		local t3961 = { _type = "End Block", name = "2" }
		local t3962 = { Y = 0, X = 0, Z = 0 }
		t3961.hitbox = t3962
		t3961.when = 1900
		t3961.ihbc = false
		v2777[1] = t3959
		v2777[2] = t3961
		t3958.actions = v2777
		t3958.ndfb = false
		t3958.rsd = 0
		t3958.after = 0
		t3958.uhc = true
		t3958.nvfb = false
		t3958.rpue = false
		t3958.srpn = false
		t3958.aatk = false
		local t3963 = { Y = 15, X = 15, Z = 81 }
		t3958.hitbox = t3963
		t3958.punishable = 0
		t3958.name = "ScarletCannon"
		t3958.imxd = 215
		t3958.drl = true
		t3958.fhb = false
		t3958.imdd = 5
		t3958.tag = v195
		t3843.sphereinner = t3958
		end
		do
		local t3964 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Bubble",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2778 = table.create(1)
		local t3965 = { _type = v193, name = "Contact" }
		local t3966 = { Y = 15, X = 15, Z = 15 }
		t3965.hitbox = t3966
		t3965.when = 0
		t3965.ihbc = false
		v2778[1] = t3965
		t3964.actions = v2778
		t3964.ndfb = false
		t3964.rsd = 0
		t3964.after = 0
		t3964.uhc = false
		t3964.nvfb = false
		t3964.rpue = false
		t3964.srpn = false
		t3964.aatk = false
		local t3967 = { Y = 7, X = 7, Z = 7 }
		t3964.hitbox = t3967
		t3964.punishable = 0
		t3964.name = "Bubble"
		t3964.imxd = 64
		t3964.drl = true
		t3964.fhb = false
		t3964.imdd = 0
		t3964.tag = v195
		t3843.Bubble = t3964
		end
		do
		local t3968 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "SpikeStabEff",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2779 = table.create(1)
		local t3969 = { _type = v193, name = "Release" }
		local t3970 = { Y = 25, X = 25, Z = 25 }
		t3969.hitbox = t3970
		t3969.when = 625
		t3969.ihbc = false
		v2779[1] = t3969
		t3968.actions = v2779
		t3968.ndfb = false
		t3968.rsd = 0
		t3968.after = 0
		t3968.uhc = false
		t3968.nvfb = false
		t3968.rpue = false
		t3968.srpn = false
		t3968.aatk = false
		local t3971 = { Y = 0, X = 0, Z = 0 }
		t3968.hitbox = t3971
		t3968.punishable = 0
		t3968.name = "SpikeStabEff"
		t3968.imxd = 75
		t3968.drl = true
		t3968.fhb = false
		t3968.imdd = 0
		t3968.tag = v195
		t3843.SpikeStabEff = t3968
		end
		do
		local t3972 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "BluePart",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2780 = table.create(1)
		local t3973 = { _type = v193, name = "1" }
		local t3974 = { Y = 0, X = 0, Z = 0 }
		t3973.hitbox = t3974
		t3973.when = 0
		t3973.ihbc = false
		v2780[1] = t3973
		t3972.actions = v2780
		t3972.ndfb = false
		t3972.rsd = 0
		t3972.after = 0
		t3972.uhc = true
		t3972.nvfb = false
		t3972.rpue = false
		t3972.srpn = false
		t3972.aatk = false
		local t3975 = { Y = 15, X = 15, Z = 40 }
		t3972.hitbox = t3975
		t3972.punishable = 0
		t3972.name = "FlameBallistaBlue"
		t3972.imxd = 506
		t3972.drl = true
		t3972.fhb = true
		t3972.imdd = 23
		t3972.tag = v195
		t3843.BluePart = t3972
		end
		do
		local t3976 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "StaticBall",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.13
		}
		local v2781 = table.create(1)
		local t3977 = { _type = v193, name = "1" }
		local t3978 = { Y = 0, X = 0, Z = 0 }
		t3977.hitbox = t3978
		t3977.when = 0
		t3977.ihbc = false
		v2781[1] = t3977
		t3976.actions = v2781
		t3976.ndfb = false
		t3976.rsd = 0
		t3976.after = 0
		t3976.uhc = true
		t3976.nvfb = false
		t3976.rpue = false
		t3976.srpn = false
		t3976.aatk = false
		local t3979 = { Y = 25, X = 20, Z = 20 }
		t3976.hitbox = t3979
		t3976.punishable = 0
		t3976.name = "StaticBall"
		t3976.imxd = 150
		t3976.drl = true
		t3976.fhb = false
		t3976.imdd = 10
		t3976.tag = v195
		t3843.StaticBall = t3976
		end
		do
		local t3980 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "ShadowShot",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2782 = table.create(1)
		local t3981 = { _type = v193, name = "1" }
		local t3982 = { Y = 0, X = 0, Z = 0 }
		t3981.hitbox = t3982
		t3981.when = 0
		t3981.ihbc = false
		v2782[1] = t3981
		t3980.actions = v2782
		t3980.ndfb = false
		t3980.rsd = 0
		t3980.after = 0
		t3980.uhc = true
		t3980.nvfb = false
		t3980.rpue = false
		t3980.srpn = false
		t3980.aatk = false
		local t3983 = { Y = 15, X = 15, Z = 71 }
		t3980.hitbox = t3983
		t3980.punishable = 0
		t3980.name = "DeepspindleProjectile"
		t3980.imxd = 183
		t3980.drl = true
		t3980.fhb = false
		t3980.imdd = 38
		t3980.tag = v195
		t3843.ShadowShot = t3980
		end
		do
		local t3984 = {
			pis = false,
			umoa = true,
			pfx = false,
			duih = true,
			rpd = 120,
			pname = "DiskPart",
			smod = "SinisterHalo",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = true,
			rsd = 200,
			after = 0,
			uhc = false,
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t3985 = { Y = 20, X = 20, Z = 20 }
		t3984.hitbox = t3985
		t3984.punishable = 0
		t3984.name = "SinisterHalo"
		t3984.imxd = 120
		t3984.drl = true
		t3984.fhb = false
		t3984.imdd = 0
		t3984.tag = v195
		t3843.DiskPart = t3984
		end
		do
		local t3986 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "SlotBall",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2783 = table.create(1)
		local t3987 = { _type = v193, name = "Contact" }
		local t3988 = { Y = 0, X = 0, Z = 0 }
		t3987.hitbox = t3988
		t3987.when = 0
		t3987.ihbc = false
		v2783[1] = t3987
		t3986.actions = v2783
		t3986.ndfb = false
		t3986.rsd = 0
		t3986.after = 0
		t3986.uhc = false
		t3986.nvfb = false
		t3986.rpue = false
		t3986.srpn = false
		t3986.aatk = false
		local t3989 = { Y = 29, X = 29, Z = 29 }
		t3986.hitbox = t3989
		t3986.punishable = 0
		t3986.name = "SlotBall"
		t3986.imxd = 107
		t3986.drl = true
		t3986.fhb = false
		t3986.imdd = 10
		t3986.tag = v195
		t3843.SlotBall = t3986
		end
		do
		local t3990 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "SeekerOrb",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2784 = table.create(1)
		local t3991 = { _type = v193, name = "1" }
		local t3992 = { Y = 0, X = 0, Z = 0 }
		t3991.hitbox = t3992
		t3991.when = 300
		t3991.ihbc = false
		v2784[1] = t3991
		t3990.actions = v2784
		t3990.ndfb = true
		t3990.rsd = 0
		t3990.after = 0
		t3990.uhc = false
		t3990.nvfb = false
		t3990.rpue = false
		t3990.srpn = false
		t3990.aatk = false
		local t3993 = { Y = 2, X = 2, Z = 2 }
		t3990.hitbox = t3993
		t3990.punishable = 0
		t3990.name = "ShadowSeekers"
		t3990.imxd = 247
		t3990.drl = true
		t3990.fhb = false
		t3990.imdd = 5
		t3990.tag = v195
		t3843.SeekerOrb = t3990
		end
		do
		local t3994 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "BoneSpear",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2785 = table.create(1)
		local t3995 = { _type = v193, name = "1" }
		local t3996 = { Y = 0, X = 0, Z = 0 }
		t3995.hitbox = t3996
		t3995.when = 0
		t3995.ihbc = false
		v2785[1] = t3995
		t3994.actions = v2785
		t3994.ndfb = true
		t3994.rsd = 0
		t3994.after = 0
		t3994.uhc = true
		t3994.nvfb = false
		t3994.rpue = false
		t3994.srpn = false
		t3994.aatk = false
		local t3997 = { Y = 18, X = 102, Z = 18 }
		t3994.hitbox = t3997
		t3994.punishable = 0
		t3994.name = "BoneSpear"
		t3994.imxd = 657
		t3994.drl = true
		t3994.fhb = false
		t3994.imdd = 31
		t3994.tag = v195
		t3843.BoneSpear = t3994
		end
		do
		local t3998 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "MetalGatling2",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2786 = table.create(1)
		local t3999 = { _type = v193, name = "1" }
		local t4000 = { Y = 19, X = 6, Z = 6 }
		t3999.hitbox = t4000
		t3999.when = 400
		t3999.ihbc = false
		v2786[1] = t3999
		t3998.actions = v2786
		t3998.ndfb = true
		t3998.rsd = 0
		t3998.after = 0
		t3998.uhc = true
		t3998.nvfb = false
		t3998.rpue = false
		t3998.srpn = false
		t3998.aatk = false
		local t4001 = { Y = 0, X = 0, Z = 0 }
		t3998.hitbox = t4001
		t3998.punishable = 0
		t3998.name = "MetalGatling"
		t3998.imxd = 53
		t3998.drl = true
		t3998.fhb = false
		t3998.imdd = 0
		t3998.tag = v195
		t3843.MetalGatling2 = t3998
		end
		do
		local t4002 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "WindSlashProjectileBig",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2787 = table.create(1)
		local t4003 = { _type = v193, name = "Contact" }
		local t4004 = { Y = 0, X = 0, Z = 0 }
		t4003.hitbox = t4004
		t4003.when = 150
		t4003.ihbc = false
		v2787[1] = t4003
		t4002.actions = v2787
		t4002.ndfb = false
		t4002.rsd = 0
		t4002.after = 0
		t4002.uhc = false
		t4002.nvfb = false
		t4002.rpue = false
		t4002.srpn = false
		t4002.aatk = false
		local t4005 = { Y = 29, X = 29, Z = 29 }
		t4002.hitbox = t4005
		t4002.punishable = 0
		t4002.name = "WindSlashProjectile"
		t4002.imxd = 107
		t4002.drl = true
		t4002.fhb = false
		t4002.imdd = 0
		t4002.tag = v195
		t3843.WindSlashProjectileBig = t4002
		end
		do
		local t4006 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "DukeBlast",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2788 = table.create(1)
		local t4007 = { _type = v193, name = "1" }
		local t4008 = { Y = 0, X = 0, Z = 0 }
		t4007.hitbox = t4008
		t4007.when = 100
		t4007.ihbc = false
		v2788[1] = t4007
		t4006.actions = v2788
		t4006.ndfb = false
		t4006.rsd = 0
		t4006.after = 0
		t4006.uhc = true
		t4006.nvfb = false
		t4006.rpue = false
		t4006.srpn = false
		t4006.aatk = false
		local t4009 = { Y = 15, X = 15, Z = 10 }
		t4006.hitbox = t4009
		t4006.punishable = 0
		t4006.name = "DukeBlast"
		t4006.imxd = 431
		t4006.drl = true
		t4006.fhb = true
		t4006.imdd = 23
		t4006.tag = v195
		t3843.DukeBlast = t4006
		end
		do
		local t4010 = {
			pis = false,
			umoa = true,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "HitTendril",
			smod = "HitTendril",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = true,
			nbfb = false,
			bfht = 0.3
		}
		local v2789 = table.create(1)
		local t4011 = { _type = "Dodge", name = "(0.08) (4.2, 4.2, 4.2) Hit Tendril Contact" }
		local t4012 = { Y = 8.000000953674316, X = 16.000001907348633, Z = 16.000001907348633 }
		t4011.hitbox = t4012
		t4011.when = 0
		t4011.ihbc = false
		v2789[1] = t4011
		t4010.actions = v2789
		t4010.ndfb = false
		t4010.rsd = 0
		t4010.after = 0
		t4010.uhc = false
		t4010.nvfb = false
		t4010.rpue = false
		t4010.srpn = false
		t4010.aatk = false
		local t4013 = { Y = 8.000000953674316, X = 16.000001907348633, Z = 16.000001907348633 }
		t4010.hitbox = t4013
		t4010.punishable = 0
		t4010.name = "HitTendril"
		t4010.imxd = 204
		t4010.drl = true
		t4010.fhb = false
		t4010.imdd = 0
		t4010.tag = v195
		t3843.HitTendril = t4010
		end
		do
		local t4014 = {
			pis = false,
			umoa = true,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "bigbell",
			smod = "BigBell",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2790 = table.create(1)
		local t4015 = { _type = "Dodge", name = "1" }
		local t4016 = { Y = 10, X = 11, Z = 27 }
		t4015.hitbox = t4016
		t4015.when = 200
		t4015.ihbc = false
		v2790[1] = t4015
		t4014.actions = v2790
		t4014.ndfb = false
		t4014.rsd = 0
		t4014.after = 0
		t4014.uhc = false
		t4014.nvfb = false
		t4014.rpue = false
		t4014.srpn = false
		t4014.aatk = false
		local t4017 = { Y = 20, X = 20, Z = 20 }
		t4014.hitbox = t4017
		t4014.punishable = 0
		t4014.name = "Bell"
		t4014.imxd = 75
		t4014.drl = true
		t4014.fhb = false
		t4014.imdd = 0
		t4014.tag = "Critical"
		t3843.bigbell = t4014
		end
		do
		local t4018 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "VengefulSlashes",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2791 = table.create(1)
		local t4019 = { _type = v193, name = "1" }
		local t4020 = { Y = 0, X = 0, Z = 0 }
		t4019.hitbox = t4020
		t4019.when = 0
		t4019.ihbc = false
		v2791[1] = t4019
		t4018.actions = v2791
		t4018.ndfb = false
		t4018.rsd = 0
		t4018.after = 0
		t4018.uhc = true
		t4018.nvfb = true
		t4018.rpue = false
		t4018.srpn = false
		t4018.aatk = false
		local t4021 = { Y = 15, X = 10, Z = 25 }
		t4018.hitbox = t4021
		t4018.punishable = 0
		t4018.name = "VengefulSlashes"
		t4018.imxd = 183
		t4018.drl = true
		t4018.fhb = true
		t4018.imdd = 0
		t4018.tag = v195
		t3843.VengefulSlashes = t4018
		end
		do
		local t4022 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "CBNormal",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2792 = table.create(1)
		local t4023 = { _type = v193, name = "1" }
		local t4024 = { Y = 0, X = 0, Z = 0 }
		t4023.hitbox = t4024
		t4023.when = 0
		t4023.ihbc = false
		v2792[1] = t4023
		t4022.actions = v2792
		t4022.ndfb = false
		t4022.rsd = 0
		t4022.after = 0
		t4022.uhc = false
		t4022.nvfb = false
		t4022.rpue = false
		t4022.srpn = false
		t4022.aatk = false
		local t4025 = { Y = 20, X = 20, Z = 20 }
		t4022.hitbox = t4025
		t4022.punishable = 0
		t4022.name = "CurvedCrit"
		t4022.imxd = 150
		t4022.drl = true
		t4022.fhb = false
		t4022.imdd = 0
		t4022.tag = v195
		t3843.CBNormal = t4022
		end
		do
		local t4026 = {
			pis = false,
			umoa = true,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "EruptPlacement",
			smod = "EruptionModule",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2793 = table.create(1)
		local t4027 = { _type = v193, name = "1" }
		local t4028 = { Y = 0, X = 0, Z = 0 }
		t4027.hitbox = t4028
		t4027.when = 0
		t4027.ihbc = false
		v2793[1] = t4027
		t4026.actions = v2793
		t4026.ndfb = false
		t4026.rsd = 0
		t4026.after = 0
		t4026.uhc = false
		t4026.nvfb = true
		t4026.rpue = false
		t4026.srpn = false
		t4026.aatk = false
		local t4029 = { Y = 0, X = 0, Z = 0 }
		t4026.hitbox = t4029
		t4026.punishable = 0
		t4026.name = "EruptPlacement"
		t4026.imxd = 75
		t4026.drl = true
		t4026.fhb = false
		t4026.imdd = 0
		t4026.tag = v195
		t3843.EruptPlacement = t4026
		end
		do
		local t4030 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "ImpactIndicator",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = true,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2794 = table.create(1)
		local t4031 = { _type = v193, name = "1" }
		local t4032 = { Y = 34, X = 31, Z = 30 }
		t4031.hitbox = t4032
		t4031.when = 500
		t4031.ihbc = false
		v2794[1] = t4031
		t4030.actions = v2794
		t4030.ndfb = false
		t4030.rsd = 0
		t4030.after = 0
		t4030.uhc = true
		t4030.nvfb = false
		t4030.rpue = false
		t4030.srpn = false
		t4030.aatk = false
		local t4033 = { Y = 30, X = 30, Z = 30 }
		t4030.hitbox = t4033
		t4030.punishable = 0
		t4030.name = "ShadowMetero"
		t4030.imxd = 225
		t4030.drl = true
		t4030.fhb = false
		t4030.imdd = 0
		t4030.tag = "Mantra"
		t3843.ImpactIndicator = t4030
		end
		do
		local t4034 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "SpearPart2",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2795 = table.create(1)
		local t4035 = { _type = v193, name = "Contact\r" }
		local t4036 = { Y = 0, X = 0, Z = 0 }
		t4035.hitbox = t4036
		t4035.when = 0
		t4035.ihbc = false
		v2795[1] = t4035
		t4034.actions = v2795
		t4034.ndfb = false
		t4034.rsd = 0
		t4034.after = 0
		t4034.uhc = true
		t4034.nvfb = false
		t4034.rpue = false
		t4034.srpn = false
		t4034.aatk = false
		local t4037 = { Y = 20, X = 20, Z = 80 }
		t4034.hitbox = t4037
		t4034.punishable = 0
		t4034.name = "SpearPart2"
		t4034.imxd = 215
		t4034.drl = true
		t4034.fhb = false
		t4034.imdd = 0
		t4034.tag = v195
		t3843.SpearPart2 = t4034
		end
		do
		local t4038 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "BladePart",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = true,
			bfht = 0.3
		}
		local v2796 = table.create(1)
		local t4039 = { _type = v193, name = "1" }
		local t4040 = { Y = 40, X = 40, Z = 40 }
		t4039.hitbox = t4040
		t4039.when = 750
		t4039.ihbc = false
		v2796[1] = t4039
		t4038.actions = v2796
		t4038.ndfb = false
		t4038.rsd = 0
		t4038.after = 0
		t4038.uhc = true
		t4038.nvfb = false
		t4038.rpue = false
		t4038.srpn = false
		t4038.aatk = false
		local t4041 = { Y = 0, X = 0, Z = 0 }
		t4038.hitbox = t4041
		t4038.punishable = 0
		t4038.name = "WardenAxe"
		t4038.imxd = 129
		t4038.drl = true
		t4038.fhb = false
		t4038.imdd = 0
		t4038.tag = v195
		t3843.BladePart = t4038
		end
		do
		local t4042 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "FireBullet",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2797 = table.create(1)
		local t4043 = { _type = v193, name = "1" }
		local t4044 = { Y = 0, X = 0, Z = 0 }
		t4043.hitbox = t4044
		t4043.when = 0
		t4043.ihbc = false
		v2797[1] = t4043
		t4042.actions = v2797
		t4042.ndfb = true
		t4042.rsd = 0
		t4042.after = 0
		t4042.uhc = true
		t4042.nvfb = false
		t4042.rpue = false
		t4042.srpn = false
		t4042.aatk = false
		local t4045 = { Y = 5, X = 5, Z = 20 }
		t4042.hitbox = t4045
		t4042.punishable = 0
		t4042.name = "FireBullet"
		t4042.imxd = 210
		t4042.drl = true
		t4042.fhb = true
		t4042.imdd = 1
		t4042.tag = v195
		t3843.FireBullet = t4042
		end
		do
		local t4046 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "ExplosionPartPhoenix",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2798 = table.create(1)
		local t4047 = { _type = v193, name = "1" }
		local t4048 = { Y = 50, X = 50, Z = 50 }
		t4047.hitbox = t4048
		t4047.when = 0
		t4047.ihbc = false
		v2798[1] = t4047
		t4046.actions = v2798
		t4046.ndfb = false
		t4046.rsd = 0
		t4046.after = 0
		t4046.uhc = true
		t4046.nvfb = false
		t4046.rpue = false
		t4046.srpn = false
		t4046.aatk = false
		local t4049 = { Y = 0, X = 0, Z = 0 }
		t4046.hitbox = t4049
		t4046.punishable = 0
		t4046.name = "ExplosionPartPhoenix"
		t4046.imxd = 183
		t4046.drl = true
		t4046.fhb = false
		t4046.imdd = 0
		t4046.tag = v195
		t3843.ExplosionPartPhoenix = t4046
		end
		do
		local t4050 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "StarHail",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2799 = table.create(15)
		local t4051 = { _type = v193, name = "1" }
		local t4052 = { Y = 24, X = 40, Z = 24 }
		t4051.hitbox = t4052
		t4051.when = 120
		t4051.ihbc = false
		local t4053 = { _type = v193, name = "3" }
		local t4054 = { Y = 24, X = 40, Z = 24 }
		t4053.hitbox = t4054
		t4053.when = 500
		t4053.ihbc = false
		local t4055 = { _type = v193, name = "2" }
		local t4056 = { Y = 24, X = 40, Z = 24 }
		t4055.hitbox = t4056
		t4055.when = 250
		t4055.ihbc = false
		local t4057 = { _type = v193, name = "5" }
		local t4058 = { Y = 24, X = 40, Z = 24 }
		t4057.hitbox = t4058
		t4057.when = 1000
		t4057.ihbc = false
		local t4059 = { _type = v193, name = "4" }
		local t4060 = { Y = 24, X = 40, Z = 24 }
		t4059.hitbox = t4060
		t4059.when = 750
		t4059.ihbc = false
		local t4061 = { _type = v193, name = "7" }
		local t4062 = { Y = 24, X = 40, Z = 24 }
		t4061.hitbox = t4062
		t4061.when = 1500
		t4061.ihbc = false
		local t4063 = { _type = v193, name = "6" }
		local t4064 = { Y = 24, X = 40, Z = 24 }
		t4063.hitbox = t4064
		t4063.when = 1250
		t4063.ihbc = false
		local t4065 = { _type = v193, name = "9" }
		local t4066 = { Y = 24, X = 40, Z = 24 }
		t4065.hitbox = t4066
		t4065.when = 2000
		t4065.ihbc = false
		local t4067 = { _type = v193, name = "8" }
		local t4068 = { Y = 24, X = 40, Z = 24 }
		t4067.hitbox = t4068
		t4067.when = 1750
		t4067.ihbc = false
		local t4069 = { _type = v193, name = "15" }
		local t4070 = { Y = 24, X = 40, Z = 24 }
		t4069.hitbox = t4070
		t4069.when = 3500
		t4069.ihbc = false
		local t4071 = { _type = v193, name = "14" }
		local t4072 = { Y = 24, X = 40, Z = 24 }
		t4071.hitbox = t4072
		t4071.when = 3250
		t4071.ihbc = false
		local t4073 = { _type = v193, name = "13" }
		local t4074 = { Y = 24, X = 40, Z = 24 }
		t4073.hitbox = t4074
		t4073.when = 3000
		t4073.ihbc = false
		local t4075 = { _type = v193, name = "12" }
		local t4076 = { Y = 24, X = 40, Z = 24 }
		t4075.hitbox = t4076
		t4075.when = 2750
		t4075.ihbc = false
		local t4077 = { _type = v193, name = "11" }
		local t4078 = { Y = 24, X = 40, Z = 24 }
		t4077.hitbox = t4078
		t4077.when = 2500
		t4077.ihbc = false
		local t4079 = { _type = v193, name = "10" }
		local t4080 = { Y = 24, X = 40, Z = 24 }
		t4079.hitbox = t4080
		t4079.when = 2250
		t4079.ihbc = false
		v2799[1] = t4051
		v2799[2] = t4053
		v2799[3] = t4055
		v2799[4] = t4057
		v2799[5] = t4059
		v2799[6] = t4061
		v2799[7] = t4063
		v2799[8] = t4065
		v2799[9] = t4067
		v2799[10] = t4069
		v2799[11] = t4071
		v2799[12] = t4073
		v2799[13] = t4075
		v2799[14] = t4077
		v2799[15] = t4079
		t4050.actions = v2799
		t4050.ndfb = false
		t4050.rsd = 0
		t4050.after = 0
		t4050.uhc = true
		t4050.nvfb = false
		t4050.rpue = false
		t4050.srpn = false
		t4050.aatk = false
		local t4081 = { Y = 28, X = 49, Z = 28 }
		t4050.hitbox = t4081
		t4050.punishable = 0
		t4050.name = "PaleBriarCrit"
		t4050.imxd = 107
		t4050.drl = true
		t4050.fhb = false
		t4050.imdd = 0
		t4050.tag = v195
		t3843.StarHail = t4050
		end
		do
		local t4082 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "MoonRing",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2800 = table.create(10)
		local t4083 = { _type = v193, name = "1" }
		local t4084 = { Y = 25, X = 71, Z = 71 }
		t4083.hitbox = t4084
		t4083.when = 800
		t4083.ihbc = false
		local t4085 = { _type = v193, name = "3" }
		local t4086 = { Y = 25, X = 71, Z = 71 }
		t4085.hitbox = t4086
		t4085.when = 1400
		t4085.ihbc = false
		local t4087 = { _type = v193, name = "2" }
		local t4088 = { Y = 25, X = 71, Z = 71 }
		t4087.hitbox = t4088
		t4087.when = 1100
		t4087.ihbc = false
		local t4089 = { _type = v193, name = "5" }
		local t4090 = { Y = 25, X = 71, Z = 71 }
		t4089.hitbox = t4090
		t4089.when = 2000
		t4089.ihbc = false
		local t4091 = { _type = v193, name = "4" }
		local t4092 = { Y = 25, X = 71, Z = 71 }
		t4091.hitbox = t4092
		t4091.when = 1700
		t4091.ihbc = false
		local t4093 = { _type = v193, name = "7" }
		local t4094 = { Y = 25, X = 71, Z = 71 }
		t4093.hitbox = t4094
		t4093.when = 2600
		t4093.ihbc = false
		local t4095 = { _type = v193, name = "6" }
		local t4096 = { Y = 25, X = 71, Z = 71 }
		t4095.hitbox = t4096
		t4095.when = 2300
		t4095.ihbc = false
		local t4097 = { _type = v193, name = "9" }
		local t4098 = { Y = 25, X = 71, Z = 71 }
		t4097.hitbox = t4098
		t4097.when = 3200
		t4097.ihbc = false
		local t4099 = { _type = v193, name = "8" }
		local t4100 = { Y = 25, X = 71, Z = 71 }
		t4099.hitbox = t4100
		t4099.when = 2900
		t4099.ihbc = false
		local t4101 = { _type = v193, name = "10" }
		local t4102 = { Y = 25, X = 71, Z = 71 }
		t4101.hitbox = t4102
		t4101.when = 3500
		t4101.ihbc = false
		v2800[1] = t4083
		v2800[2] = t4085
		v2800[3] = t4087
		v2800[4] = t4089
		v2800[5] = t4091
		v2800[6] = t4093
		v2800[7] = t4095
		v2800[8] = t4097
		v2800[9] = t4099
		v2800[10] = t4101
		t4082.actions = v2800
		t4082.ndfb = true
		t4082.rsd = 0
		t4082.after = 0
		t4082.uhc = true
		t4082.nvfb = true
		t4082.rpue = false
		t4082.srpn = false
		t4082.aatk = false
		local t4103 = { Y = 0, X = 0, Z = 0 }
		t4082.hitbox = t4103
		t4082.punishable = 0
		t4082.name = "Trance"
		t4082.imxd = 150
		t4082.drl = true
		t4082.fhb = false
		t4082.imdd = 0
		t4082.tag = v195
		t3843.MoonRing = t4082
		end
		do
		local t4104 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "BombCharge",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2801 = table.create(11)
		local t4105 = { _type = v193, name = "1" }
		local t4106 = { Y = 0, X = 0, Z = 0 }
		t4105.hitbox = t4106
		t4105.when = 0
		t4105.ihbc = false
		local t4107 = { _type = v193, name = "3" }
		local t4108 = { Y = 0, X = 0, Z = 0 }
		t4107.hitbox = t4108
		t4107.when = 400
		t4107.ihbc = false
		local t4109 = { _type = v193, name = "2" }
		local t4110 = { Y = 0, X = 0, Z = 0 }
		t4109.hitbox = t4110
		t4109.when = 200
		t4109.ihbc = false
		local t4111 = { _type = v193, name = "5" }
		local t4112 = { Y = 0, X = 0, Z = 0 }
		t4111.hitbox = t4112
		t4111.when = 800
		t4111.ihbc = false
		local t4113 = { _type = v193, name = "4" }
		local t4114 = { Y = 0, X = 0, Z = 0 }
		t4113.hitbox = t4114
		t4113.when = 600
		t4113.ihbc = false
		local t4115 = { _type = v193, name = "7" }
		local t4116 = { Y = 0, X = 0, Z = 0 }
		t4115.hitbox = t4116
		t4115.when = 1200
		t4115.ihbc = false
		local t4117 = { _type = v193, name = "6" }
		local t4118 = { Y = 0, X = 0, Z = 0 }
		t4117.hitbox = t4118
		t4117.when = 1000
		t4117.ihbc = false
		local t4119 = { _type = v193, name = "9" }
		local t4120 = { Y = 0, X = 0, Z = 0 }
		t4119.hitbox = t4120
		t4119.when = 1600
		t4119.ihbc = false
		local t4121 = { _type = v193, name = "8" }
		local t4122 = { Y = 0, X = 0, Z = 0 }
		t4121.hitbox = t4122
		t4121.when = 1400
		t4121.ihbc = false
		local t4123 = { _type = v193, name = "11" }
		local t4124 = { Y = 0, X = 0, Z = 0 }
		t4123.hitbox = t4124
		t4123.when = 2000
		t4123.ihbc = false
		local t4125 = { _type = v193, name = "10" }
		local t4126 = { Y = 0, X = 0, Z = 0 }
		t4125.hitbox = t4126
		t4125.when = 1800
		t4125.ihbc = false
		v2801[1] = t4105
		v2801[2] = t4107
		v2801[3] = t4109
		v2801[4] = t4111
		v2801[5] = t4113
		v2801[6] = t4115
		v2801[7] = t4117
		v2801[8] = t4119
		v2801[9] = t4121
		v2801[10] = t4123
		v2801[11] = t4125
		t4104.actions = v2801
		t4104.ndfb = false
		t4104.rsd = 0
		t4104.after = 0
		t4104.uhc = true
		t4104.nvfb = false
		t4104.rpue = false
		t4104.srpn = false
		t4104.aatk = false
		local t4127 = { Y = 55, X = 55, Z = 55 }
		t4104.hitbox = t4127
		t4104.punishable = 0
		t4104.name = "EthironBomb"
		t4104.imxd = 2500
		t4104.drl = true
		t4104.fhb = false
		t4104.imdd = 0
		t4104.tag = v195
		t3843.BombCharge = t4104
		end
		do
		local t4128 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Cyclone",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2802 = table.create(1)
		local t4129 = { _type = v193, name = "1" }
		local t4130 = { Y = 0, X = 0, Z = 0 }
		t4129.hitbox = t4130
		t4129.when = 0
		t4129.ihbc = false
		v2802[1] = t4129
		t4128.actions = v2802
		t4128.ndfb = false
		t4128.rsd = 0
		t4128.after = 0
		t4128.uhc = false
		t4128.nvfb = false
		t4128.rpue = false
		t4128.srpn = false
		t4128.aatk = false
		local t4131 = { Y = 35, X = 13, Z = 13 }
		t4128.hitbox = t4131
		t4128.punishable = 0
		t4128.name = "BloodCyclone"
		t4128.imxd = 80
		t4128.drl = true
		t4128.fhb = false
		t4128.imdd = 12
		t4128.tag = v195
		t3843.Cyclone = t4128
		end
		do
		local t4132 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "CENTER",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2803 = table.create(1)
		local t4133 = { _type = "Dodge", name = "1" }
		local t4134 = { Y = 12, X = 12, Z = 20 }
		t4133.hitbox = t4134
		t4133.when = 800
		t4133.ihbc = false
		v2803[1] = t4133
		t4132.actions = v2803
		t4132.ndfb = false
		t4132.rsd = 0
		t4132.after = 0
		t4132.uhc = false
		t4132.nvfb = false
		t4132.rpue = false
		t4132.srpn = false
		t4132.aatk = false
		local t4135 = { Y = 0, X = 0, Z = 0 }
		t4132.hitbox = t4135
		t4132.punishable = 0
		t4132.name = "GroundBones"
		t4132.imxd = 118
		t4132.drl = true
		t4132.fhb = false
		t4132.imdd = 0
		t4132.tag = v195
		t3843.CENTER = t4132
		end
		do
		local t4136 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "WaveMesh",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2804 = table.create(1)
		local t4137 = { _type = "Dodge", name = "1" }
		local t4138 = { Y = 0, X = 0, Z = 0 }
		t4137.hitbox = t4138
		t4137.when = 0
		t4137.ihbc = false
		v2804[1] = t4137
		t4136.actions = v2804
		t4136.ndfb = false
		t4136.rsd = 0
		t4136.after = 0
		t4136.uhc = true
		t4136.nvfb = false
		t4136.rpue = false
		t4136.srpn = false
		t4136.aatk = false
		local t4139 = { Y = 24, X = 24, Z = 7 }
		t4136.hitbox = t4139
		t4136.punishable = 0
		t4136.name = "WaveMesh"
		t4136.imxd = 603
		t4136.drl = true
		t4136.fhb = true
		t4136.imdd = 0
		t4136.tag = v195
		t3843.WaveMesh = t4136
		end
		do
		local t4140 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "WindSlashProjectileBigSnow",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2805 = table.create(1)
		local t4141 = { _type = v193, name = "Contact" }
		local t4142 = { Y = 0, X = 0, Z = 0 }
		t4141.hitbox = t4142
		t4141.when = 0
		t4141.ihbc = false
		v2805[1] = t4141
		t4140.actions = v2805
		t4140.ndfb = false
		t4140.rsd = 0
		t4140.after = 0
		t4140.uhc = false
		t4140.nvfb = false
		t4140.rpue = false
		t4140.srpn = false
		t4140.aatk = false
		local t4143 = { Y = 45, X = 42, Z = 41 }
		t4140.hitbox = t4143
		t4140.punishable = 0
		t4140.name = "SnowWindSlashProjectile"
		t4140.imxd = 107
		t4140.drl = true
		t4140.fhb = false
		t4140.imdd = 0
		t4140.tag = v195
		t3843.WindSlashProjectileBigSnow = t4140
		end
		do
		local t4144 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "windyp",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2806 = table.create(1)
		local t4145 = { _type = v193, name = "1" }
		local t4146 = { Y = 31, X = 31, Z = 80 }
		t4145.hitbox = t4146
		t4145.when = 250
		t4145.ihbc = false
		v2806[1] = t4145
		t4144.actions = v2806
		t4144.ndfb = false
		t4144.rsd = 0
		t4144.after = 0
		t4144.uhc = true
		t4144.nvfb = false
		t4144.rpue = false
		t4144.srpn = false
		t4144.aatk = false
		local t4147 = { Y = 0, X = 0, Z = 0 }
		t4144.hitbox = t4147
		t4144.punishable = 0
		t4144.name = "windyp"
		t4144.imxd = 86
		t4144.drl = true
		t4144.fhb = false
		t4144.imdd = 0
		t4144.tag = v195
		t3843.windyp = t4144
		end
		do
		local t4148 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "ChainwardenProjectile",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2807 = table.create(2)
		local t4149 = { _type = "Start Block", name = "1" }
		local t4150 = { Y = 0, X = 0, Z = 0 }
		t4149.hitbox = t4150
		t4149.when = 0
		t4149.ihbc = false
		local t4151 = { _type = "End Block", name = "2" }
		local t4152 = { Y = 40, X = 40, Z = 40 }
		t4151.hitbox = t4152
		t4151.when = 150
		t4151.ihbc = false
		v2807[1] = t4149
		v2807[2] = t4151
		t4148.actions = v2807
		t4148.ndfb = false
		t4148.rsd = 0
		t4148.after = 0
		t4148.uhc = true
		t4148.nvfb = false
		t4148.rpue = false
		t4148.srpn = false
		t4148.aatk = false
		local t4153 = { Y = 10, X = 10, Z = 33 }
		t4148.hitbox = t4153
		t4148.punishable = 0
		t4148.name = "ChainwardenProjectile"
		t4148.imxd = 129
		t4148.drl = true
		t4148.fhb = true
		t4148.imdd = 13.099999999999996
		t4148.tag = v195
		t3843.ChainwardenProjectile = t4148
		end
		do
		local t4154 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Ball",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2808 = table.create(1)
		local t4155 = { _type = v193, name = "1" }
		local t4156 = { Y = 0, X = 0, Z = 0 }
		t4155.hitbox = t4156
		t4155.when = 0
		t4155.ihbc = false
		v2808[1] = t4155
		t4154.actions = v2808
		t4154.ndfb = false
		t4154.rsd = 0
		t4154.after = 0
		t4154.uhc = true
		t4154.nvfb = false
		t4154.rpue = false
		t4154.srpn = false
		t4154.aatk = false
		local t4157 = { Y = 9, X = 9, Z = 13 }
		t4154.hitbox = t4157
		t4154.punishable = 0
		t4154.name = "FlameSentinel"
		t4154.imxd = 80
		t4154.drl = true
		t4154.fhb = true
		t4154.imdd = 0
		t4154.tag = v195
		t3843.Ball = t4154
		end
		do
		local t4158 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "Bullet",
			smod = "RifleSpearCrit",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2809 = table.create(1)
		local t4159 = { _type = v193, name = "1" }
		local t4160 = { Y = 0, X = 0, Z = 0 }
		t4159.hitbox = t4160
		t4159.when = 0
		t4159.ihbc = false
		v2809[1] = t4159
		t4158.actions = v2809
		t4158.ndfb = false
		t4158.rsd = 0
		t4158.after = 0
		t4158.uhc = true
		t4158.nvfb = true
		t4158.rpue = false
		t4158.srpn = false
		t4158.aatk = false
		local t4161 = { Y = 9, X = 9, Z = 19 }
		t4158.hitbox = t4161
		t4158.punishable = 0
		t4158.name = "Bullet"
		t4158.imxd = 387
		t4158.drl = true
		t4158.fhb = true
		t4158.imdd = 0
		t4158.tag = v195
		t3843.Bullet = t4158
		end
		do
		local t4162 = {
			pis = false,
			umoa = true,
			pfx = false,
			duih = false,
			rpd = 0,
			pname = "HumanoidRootPart",
			smod = "ShadowPuppet",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = true,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = false,
			rsd = 0,
			after = 0,
			uhc = false,
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t4163 = { Y = 5, X = 5, Z = 5 }
		t4162.hitbox = t4163
		t4162.punishable = 0
		t4162.name = "ShadowPuppet"
		t4162.imxd = 140
		t4162.drl = true
		t4162.fhb = true
		t4162.imdd = 0
		t4162.tag = v195
		t3843.HumanoidRootPart = t4162
		end
		do
		local t4164 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "BloodSlash",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2810 = table.create(1)
		local t4165 = { _type = v193, name = "1" }
		local t4166 = { Y = 0, X = 0, Z = 0 }
		t4165.hitbox = t4166
		t4165.when = 0
		t4165.ihbc = false
		v2810[1] = t4165
		t4164.actions = v2810
		t4164.ndfb = false
		t4164.rsd = 0
		t4164.after = 0
		t4164.uhc = true
		t4164.nvfb = false
		t4164.rpue = false
		t4164.srpn = false
		t4164.aatk = false
		local t4167 = { Y = 50, X = 20, Z = 50 }
		t4164.hitbox = t4167
		t4164.punishable = 0
		t4164.name = "CrimsonSurge"
		t4164.imxd = 215
		t4164.drl = true
		t4164.fhb = false
		t4164.imdd = 20
		t4164.tag = v195
		t3843.BloodSlash = t4164
		end
		do
		local t4168 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			pname = "EENormal",
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2811 = table.create(1)
		local t4169 = { _type = v193, name = "1" }
		local t4170 = { Y = 0, X = 0, Z = 0 }
		t4169.hitbox = t4170
		t4169.when = 0
		t4169.ihbc = false
		v2811[1] = t4169
		t4168.actions = v2811
		t4168.ndfb = false
		t4168.rsd = 0
		t4168.after = 0
		t4168.uhc = false
		t4168.nvfb = false
		t4168.rpue = false
		t4168.srpn = false
		t4168.aatk = false
		local t4171 = { Y = 20, X = 30, Z = 25 }
		t4168.hitbox = t4171
		t4168.punishable = 0
		t4168.name = "EyesofEthironCrit"
		t4168.imxd = 150
		t4168.drl = true
		t4168.fhb = false
		t4168.imdd = 0
		t4168.tag = v195
		t3843.EENormal = t4168
		end
		load3(t1046, t3843)
		local load4 = t1047.load
		local t4172 = {}
		do
		local t4173 = {
			umoa = false,
			duih = false,
			rpd = 0,
			alp = true,
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2812 = table.create(1)
		local t4174 = { _type = v193, name = "1" }
		local t4175 = { Y = 89, X = 90, Z = 91 }
		t4174.hitbox = t4175
		t4174.when = 100
		t4174.ihbc = false
		v2812[1] = t4174
		t4173.actions = v2812
		t4173.ndfb = false
		t4173.rsd = 0
		t4173.after = 0
		t4173._id = "rbxassetid://81227290036586"
		t4173.nvfb = false
		t4173.rpue = false
		t4173.srpn = false
		t4173.aatk = false
		local t4176 = { Y = 0, X = 0, Z = 0 }
		t4173.hitbox = t4176
		t4173.punishable = 0
		t4173.name = "GoldenSnapFire"
		t4173.imxd = 32
		t4173.drl = true
		t4173.fhb = false
		t4173.imdd = 0
		t4173.tag = v195
		t4172["rbxassetid://81227290036586"] = t4173
		end
		do
		local t4177 = {
			umoa = false,
			duih = false,
			rpd = 0,
			alp = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2813 = table.create(1)
		local t4178 = { _type = v193, name = "1" }
		local t4179 = { Y = 20, X = 60, Z = 60 }
		t4178.hitbox = t4179
		t4178.when = 280
		t4178.ihbc = false
		v2813[1] = t4178
		t4177.actions = v2813
		t4177.ndfb = false
		t4177.rsd = 0
		t4177.after = 0
		t4177._id = "rbxassetid://2198217232"
		t4177.nvfb = true
		t4177.rpue = false
		t4177.srpn = false
		t4177.aatk = false
		local t4180 = { Y = 0, X = 0, Z = 0 }
		t4177.hitbox = t4180
		t4177.punishable = 0
		t4177.name = "Iceberg"
		t4177.imxd = 118
		t4177.drl = true
		t4177.fhb = false
		t4177.imdd = 0
		t4177.tag = v195
		t4172["rbxassetid://2198217232"] = t4177
		end
		do
		local t4181 = {
			umoa = false,
			duih = false,
			rpd = 0,
			alp = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = false,
			rsd = 0,
			after = 0,
			_id = "rbxassetid://16482866961",
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t4182 = { Y = 0, X = 0, Z = 0 }
		t4181.hitbox = t4182
		t4181.punishable = 0
		t4181.name = "KyrswynterCrit"
		t4181.imxd = 107
		t4181.drl = true
		t4181.fhb = false
		t4181.imdd = 0
		t4181.tag = v195
		t4172["rbxassetid://16482866961"] = t4181
		end
		do
		local t4183 = {
			umoa = false,
			duih = false,
			rpd = 0,
			alp = false,
			smod = "RifleGunMotif",
			hso = 5,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2814 = table.create(1)
		local t4184 = { _type = v193, name = "1" }
		local t4185 = { Y = 5, X = 10, Z = 10 }
		t4184.hitbox = t4185
		t4184.when = 0
		t4184.ihbc = false
		v2814[1] = t4184
		t4183.actions = v2814
		t4183.ndfb = false
		t4183.rsd = 0
		t4183.after = 0
		t4183._id = "rbxassetid://1590181673"
		t4183.nvfb = false
		t4183.rpue = false
		t4183.srpn = false
		t4183.aatk = false
		local t4186 = { Y = 0, X = 0, Z = 0 }
		t4183.hitbox = t4186
		t4183.punishable = 0
		t4183.name = "RifleMotif"
		t4183.imxd = 21
		t4183.drl = true
		t4183.fhb = true
		t4183.imdd = 0
		t4183.tag = v195
		t4172["rbxassetid://1590181673"] = t4183
		end
		do
		local t4187 = {
			umoa = true,
			duih = false,
			rpd = 0,
			alp = true,
			smod = "TelegraphMajor",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = true,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = false,
			rsd = 0,
			after = 0,
			_id = "rbxassetid://132124786551228",
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t4188 = { Y = 0, X = 0, Z = 0 }
		t4187.hitbox = t4188
		t4187.punishable = 0
		t4187.name = "TelegraphMajor"
		t4187.imxd = 215
		t4187.drl = true
		t4187.fhb = true
		t4187.imdd = 0
		t4187.tag = v195
		t4172["rbxassetid://132124786551228"] = t4187
		end
		do
		local t4189 = {
			umoa = false,
			duih = false,
			rpd = 0,
			alp = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2815 = table.create(1)
		local t4190 = { _type = v193, name = "1" }
		local t4191 = { Y = 16, X = 40, Z = 50 }
		t4190.hitbox = t4191
		t4190.when = 300
		t4190.ihbc = false
		v2815[1] = t4190
		t4189.actions = v2815
		t4189.ndfb = false
		t4189.rsd = 0
		t4189.after = 0
		t4189._id = "rbxassetid://4953084421"
		t4189.nvfb = false
		t4189.rpue = false
		t4189.srpn = false
		t4189.aatk = false
		local t4192 = { Y = 0, X = 0, Z = 0 }
		t4189.hitbox = t4192
		t4189.punishable = 0
		t4189.name = "Glare"
		t4189.imxd = 59
		t4189.drl = true
		t4189.fhb = true
		t4189.imdd = 0
		t4189.tag = v195
		t4172["rbxassetid://4953084421"] = t4189
		end
		do
		local t4193 = {
			umoa = false,
			duih = false,
			rpd = 0,
			alp = false,
			smod = v194,
			hso = 8,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2816 = table.create(1)
		local t4194 = { _type = v193, name = "1" }
		local t4195 = { Y = 25, X = 25, Z = 29 }
		t4194.hitbox = t4195
		t4194.when = 200
		t4194.ihbc = false
		v2816[1] = t4194
		t4193.actions = v2816
		t4193.ndfb = false
		t4193.rsd = 0
		t4193.after = 0
		t4193._id = "rbxassetid://108039156843653"
		t4193.nvfb = false
		t4193.rpue = false
		t4193.srpn = false
		t4193.aatk = false
		local t4196 = { Y = 0, X = 0, Z = 0 }
		t4193.hitbox = t4196
		t4193.punishable = 0
		t4193.name = "GrandWardensAxe"
		t4193.imxd = 107
		t4193.drl = true
		t4193.fhb = true
		t4193.imdd = 0
		t4193.tag = v195
		t4172["rbxassetid://108039156843653"] = t4193
		end
		do
		local t4197 = {
			umoa = true,
			duih = false,
			rpd = 0,
			alp = false,
			smod = "TelegraphMinor",
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = true,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = false,
			rsd = 0,
			after = 0,
			_id = "rbxassetid://94143618589454",
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t4198 = { Y = 0, X = 0, Z = 0 }
		t4197.hitbox = t4198
		t4197.punishable = 0
		t4197.name = "TelegraphMinor"
		t4197.imxd = 107
		t4197.drl = true
		t4197.fhb = false
		t4197.imdd = 0
		t4197.tag = v195
		t4172["rbxassetid://94143618589454"] = t4197
		end
		do
		local t4199 = {
			umoa = false,
			duih = false,
			rpd = 0,
			alp = true,
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2817 = table.create(1)
		local t4200 = { _type = v193, name = "1" }
		local t4201 = { Y = 6, X = 6, Z = 6 }
		t4200.hitbox = t4201
		t4200.when = 850
		t4200.ihbc = false
		v2817[1] = t4200
		t4199.actions = v2817
		t4199.ndfb = false
		t4199.rsd = 0
		t4199.after = 0
		t4199._id = "rbxassetid://186130717"
		t4199.nvfb = false
		t4199.rpue = false
		t4199.srpn = false
		t4199.aatk = false
		local t4202 = { Y = 0, X = 0, Z = 0 }
		t4199.hitbox = t4202
		t4199.punishable = 0
		t4199.name = "SpecialistStormStrike"
		t4199.imxd = 1
		t4199.drl = true
		t4199.fhb = false
		t4199.imdd = 0
		t4199.tag = v195
		t4172["rbxassetid://186130717"] = t4199
		end
		do
		local t4203 = {
			umoa = false,
			duih = false,
			rpd = 0,
			alp = true,
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2818 = table.create(1)
		local t4204 = { _type = v193, name = "Release" }
		local t4205 = { Y = 300, X = 300, Z = 300 }
		t4204.hitbox = t4205
		t4204.when = 900
		t4204.ihbc = false
		v2818[1] = t4204
		t4203.actions = v2818
		t4203.ndfb = false
		t4203.rsd = 0
		t4203.after = 0
		t4203._id = "rbxassetid://127506023368507"
		t4203.nvfb = false
		t4203.rpue = false
		t4203.srpn = false
		t4203.aatk = false
		local t4206 = { Y = 0, X = 0, Z = 0 }
		t4203.hitbox = t4206
		t4203.punishable = 0
		t4203.name = "Bluster"
		t4203.imxd = 64
		t4203.drl = true
		t4203.fhb = true
		t4203.imdd = 0
		t4203.tag = v195
		t4172["rbxassetid://127506023368507"] = t4203
		end
		do
		local t4207 = {
			umoa = false,
			duih = false,
			rpd = 0,
			alp = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			iapf = false,
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2819 = table.create(1)
		local t4208 = { _type = v193, name = "1" }
		local t4209 = { Y = 72, X = 72, Z = 72 }
		t4208.hitbox = t4209
		t4208.when = 460
		t4208.ihbc = false
		v2819[1] = t4208
		t4207.actions = v2819
		t4207.ndfb = false
		t4207.rsd = 0
		t4207.after = 0
		t4207._id = "rbxassetid://18591199355"
		t4207.nvfb = false
		t4207.rpue = false
		t4207.srpn = false
		t4207.aatk = false
		local t4210 = { Y = 0, X = 0, Z = 0 }
		t4207.hitbox = t4210
		t4207.punishable = 0
		t4207.name = "RuptureChained"
		t4207.imxd = 107
		t4207.drl = true
		t4207.fhb = false
		t4207.imdd = 2
		t4207.tag = "Mantra"
		t4172["rbxassetid://18591199355"] = t4207
		end
		load4(t1047, t4172)
		local load5 = t1048.load
		local t4211 = {}
		do
		local t4212 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 10,
			ibfc = false,
			tname = "TESLABALL2",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2820 = table.create(1)
		local t4213 = { _type = v193, name = "1" }
		local t4214 = { Y = 0, X = 0, Z = 0 }
		t4213.hitbox = t4214
		t4213.when = 0
		t4213.ihbc = false
		v2820[1] = t4213
		t4212.actions = v2820
		t4212.ndfb = false
		t4212.rsd = 0
		t4212.after = 0
		t4212.uhc = false
		t4212.nvfb = false
		t4212.rpue = false
		t4212.srpn = false
		t4212.aatk = false
		local t4215 = { Y = 19, X = 20, Z = 16 }
		t4212.hitbox = t4215
		t4212.punishable = 0
		t4212.name = "ElectroCarve2"
		t4212.imxd = 169
		t4212.drl = true
		t4212.fhb = true
		t4212.imdd = 0
		t4212.tag = "Mantra"
		t4211.ElectroCarve2 = t4212
		end
		do
		local t4216 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			tname = "SmiteBall",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2821 = table.create(1)
		local t4217 = { _type = v193, name = "1" }
		local t4218 = { Y = 0, X = 0, Z = 0 }
		t4217.hitbox = t4218
		t4217.when = 0
		t4217.ihbc = false
		v2821[1] = t4217
		t4216.actions = v2821
		t4216.ndfb = false
		t4216.rsd = 0
		t4216.after = 0
		t4216.uhc = false
		t4216.nvfb = false
		t4216.rpue = false
		t4216.srpn = false
		t4216.aatk = false
		local t4219 = { Y = 8, X = 8, Z = 8 }
		t4216.hitbox = t4219
		t4216.punishable = 0
		t4216.name = "Smite"
		t4216.imxd = 100
		t4216.drl = false
		t4216.fhb = false
		t4216.imdd = 0
		t4216.tag = v195
		t4211.Smite = t4216
		end
		do
		local t4220 = {
			pis = true,
			umoa = false,
			pfx = true,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			tname = "VengefulSlash_",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2822 = table.create(1)
		local t4221 = { _type = v193, name = "1" }
		local t4222 = { Y = 0, X = 0, Z = 0 }
		t4221.hitbox = t4222
		t4221.when = 0
		t4221.ihbc = false
		v2822[1] = t4221
		t4220.actions = v2822
		t4220.ndfb = false
		t4220.rsd = 0
		t4220.after = 0
		t4220.uhc = true
		t4220.nvfb = false
		t4220.rpue = false
		t4220.srpn = false
		t4220.aatk = false
		local t4223 = { Y = 21, X = 24, Z = 19 }
		t4220.hitbox = t4223
		t4220.punishable = 0
		t4220.name = "VengfulSlash"
		t4220.imxd = 169
		t4220.drl = true
		t4220.fhb = true
		t4220.imdd = 0
		t4220.tag = v195
		t4211.VengfulSlash = t4220
		end
		do
		local t4224 = {
			pis = true,
			umoa = false,
			pfx = true,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			tname = "ArdourSlash_",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2823 = table.create(1)
		local t4225 = { _type = v193, name = "1" }
		local t4226 = { Y = 27, X = 41, Z = 47 }
		t4225.hitbox = t4226
		t4225.when = 0
		t4225.ihbc = false
		v2823[1] = t4225
		t4224.actions = v2823
		t4224.ndfb = false
		t4224.rsd = 0
		t4224.after = 0
		t4224.uhc = true
		t4224.nvfb = false
		t4224.rpue = false
		t4224.srpn = false
		t4224.aatk = false
		local t4227 = { Y = 35, X = 24, Z = 30 }
		t4224.hitbox = t4227
		t4224.punishable = 0
		t4224.name = "ArdourSlash"
		t4224.imxd = 153
		t4224.drl = false
		t4224.fhb = false
		t4224.imdd = 0
		t4224.tag = "Mantra"
		t4211.ArdourSlash = t4224
		end
		do
		local t4228 = {
			pis = true,
			umoa = false,
			pfx = true,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			tname = "ArrowModel_",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2824 = table.create(1)
		local t4229 = { _type = v193, name = "1" }
		local t4230 = { Y = 0, X = 0, Z = 0 }
		t4229.hitbox = t4230
		t4229.when = 0
		t4229.ihbc = false
		v2824[1] = t4229
		t4228.actions = v2824
		t4228.ndfb = false
		t4228.rsd = 0
		t4228.after = 0
		t4228.uhc = false
		t4228.nvfb = false
		t4228.rpue = false
		t4228.srpn = false
		t4228.aatk = false
		local t4231 = { Y = 10, X = 20, Z = 20 }
		t4228.hitbox = t4231
		t4228.punishable = 0
		t4228.name = "Arrow"
		t4228.imxd = 250
		t4228.drl = true
		t4228.fhb = true
		t4228.imdd = 0
		t4228.tag = v195
		t4211.Arrow = t4228
		end
		do
		local t4232 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 10,
			ibfc = false,
			tname = "TESLABALL",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2825 = table.create(1)
		local t4233 = { _type = v193, name = "1" }
		local t4234 = { Y = 0, X = 0, Z = 0 }
		t4233.hitbox = t4234
		t4233.when = 0
		t4233.ihbc = false
		v2825[1] = t4233
		t4232.actions = v2825
		t4232.ndfb = false
		t4232.rsd = 0
		t4232.after = 0
		t4232.uhc = false
		t4232.nvfb = false
		t4232.rpue = false
		t4232.srpn = false
		t4232.aatk = false
		local t4235 = { Y = 19, X = 20, Z = 16 }
		t4232.hitbox = t4235
		t4232.punishable = 0
		t4232.name = "ElectroCarve"
		t4232.imxd = 169
		t4232.drl = true
		t4232.fhb = true
		t4232.imdd = 0
		t4232.tag = "Mantra"
		t4211.ElectroCarve = t4232
		end
		do
		local t4236 = {
			pis = false,
			umoa = true,
			pfx = false,
			duih = false,
			rpd = 0,
			iapf = false,
			smod = "WindCarve",
			hso = 0,
			ibfc = false,
			tname = "AirSwirl",
			smn = false,
			nbfb = false,
			bfht = 0.3,
			actions = {},
			ndfb = false,
			rsd = 0,
			after = 0,
			uhc = true,
			nvfb = false,
			rpue = false,
			srpn = false,
			aatk = false
		}
		local t4237 = { Y = 16, X = 16, Z = 16 }
		t4236.hitbox = t4237
		t4236.punishable = 0
		t4236.name = "WindCarve"
		t4236.imxd = 96
		t4236.drl = true
		t4236.fhb = false
		t4236.imdd = 0
		t4236.tag = "Mantra"
		t4211.WindCarve = t4236
		end
		do
		local t4238 = {
			pis = true,
			umoa = false,
			pfx = true,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			tname = "BloodtideProjectile_",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2826 = table.create(1)
		local t4239 = { _type = v193, name = "1" }
		local t4240 = { Y = 28, X = 35, Z = 31 }
		t4239.hitbox = t4240
		t4239.when = 0
		t4239.ihbc = false
		v2826[1] = t4239
		t4238.actions = v2826
		t4238.ndfb = false
		t4238.rsd = 0
		t4238.after = 0
		t4238.uhc = true
		t4238.nvfb = false
		t4238.rpue = false
		t4238.srpn = false
		t4238.aatk = false
		local t4241 = { Y = 20, X = 11, Z = 20 }
		t4238.hitbox = t4241
		t4238.punishable = 0
		t4238.name = "BloodtideProjectile"
		t4238.imxd = 483
		t4238.drl = false
		t4238.fhb = false
		t4238.imdd = 0
		t4238.tag = "Critical"
		t4211.BloodtideProjectile = t4238
		end
		do
		local t4242 = {
			pis = true,
			umoa = false,
			pfx = true,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			tname = "SuperArrow_",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2827 = table.create(1)
		local t4243 = { _type = v193, name = "1" }
		local t4244 = { Y = 0, X = 0, Z = 0 }
		t4243.hitbox = t4244
		t4243.when = 0
		t4243.ihbc = false
		v2827[1] = t4243
		t4242.actions = v2827
		t4242.ndfb = false
		t4242.rsd = 0
		t4242.after = 0
		t4242.uhc = true
		t4242.nvfb = false
		t4242.rpue = false
		t4242.srpn = false
		t4242.aatk = false
		local t4245 = { Y = 18, X = 14, Z = 18 }
		t4242.hitbox = t4245
		t4242.punishable = 0
		t4242.name = "SuperArrow"
		t4242.imxd = 250
		t4242.drl = true
		t4242.fhb = true
		t4242.imdd = 0
		t4242.tag = v195
		t4211.SuperArrow = t4242
		end
		do
		local t4246 = {
			pis = false,
			umoa = false,
			pfx = false,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			tname = "SmiteBall2",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2828 = table.create(1)
		local t4247 = { _type = v193, name = "1" }
		local t4248 = { Y = 0, X = 0, Z = 0 }
		t4247.hitbox = t4248
		t4247.when = 20
		t4247.ihbc = false
		v2828[1] = t4247
		t4246.actions = v2828
		t4246.ndfb = false
		t4246.rsd = 0
		t4246.after = 0
		t4246.uhc = true
		t4246.nvfb = false
		t4246.rpue = false
		t4246.srpn = false
		t4246.aatk = false
		local t4249 = { Y = 4.000000476837158, X = 4.000000476837158, Z = 4.000000476837158 }
		t4246.hitbox = t4249
		t4246.punishable = 0
		t4246.name = "CorruptedSmite"
		t4246.imxd = 100
		t4246.drl = false
		t4246.fhb = false
		t4246.imdd = 0
		t4246.tag = v195
		t4211.CorruptedSmite = t4246
		end
		do
		local t4250 = {
			pis = true,
			umoa = false,
			pfx = true,
			duih = true,
			rpd = 0,
			iapf = false,
			smod = v194,
			hso = 0,
			ibfc = false,
			tname = "AraneaProjectile_",
			smn = false,
			nbfb = false,
			bfht = 0.3
		}
		local v2829 = table.create(1)
		local t4251 = { _type = v193, name = "1" }
		local t4252 = { Y = 0, X = 0, Z = 0 }
		t4251.hitbox = t4252
		t4251.when = 0
		t4251.ihbc = false
		v2829[1] = t4251
		t4250.actions = v2829
		t4250.ndfb = false
		t4250.rsd = 0
		t4250.after = 0
		t4250.uhc = true
		t4250.nvfb = false
		t4250.rpue = false
		t4250.srpn = false
		t4250.aatk = false
		local t4253 = { Y = 18, X = 14, Z = 18 }
		t4250.hitbox = t4253
		t4250.punishable = 0
		t4250.name = "Aranea"
		t4250.imxd = 250
		t4250.drl = true
		t4250.fhb = true
		t4250.imdd = 0
		t4250.tag = v195
		t4211.Aranea = t4250
		end
		load5(t1048, t4211)
		local count = t1044:count()
		local count2 = t1045:count()
		local count3 = t1046:count()
		local count4 = t1047:count()
		local count5 = t1048:count()
		v2177.successNotify(
			"internal timings loaded — %i entries (%.2fs)",
			count + count2 + count3 + count4 + count5,
			os.clock() - v2202
		)
		local _, _
		_, _ = pcall(v2180.read, v2180, "autoload.txt")
		t1042.as = v2175.new(t1044, v2181:get().animation)
		t1042.es = v2175.new(t1045, v2181:get().effect)
		t1042.ps = v2175.new(t1046, v2181:get().part)
		t1042.ss = v2175.new(t1047, v2181:get().sound)
		t1042.ts = v2175.new(t1048, v2181:get().thrown)

		local function f865()
			local llc = t1042.llc
			if not llc then
				return
			end
			if not t1042.llcn then
				return
			end
			if not Configuration.expectToggleValue("PeriodicAutoSave") then
				return
			end
			if t1042.lct then
				local v2830 = os.clock()
				local lct = t1042.lct
				local v2831 = Configuration.expectOptionValue("PeriodicAutoSaveInterval")
				if not v2831 then
					v2831 = 60
				end
				if v2830 - lct < v2831 then
					return
				end
			end
			t1042.lct = os.clock()
			if v2181:equals(llc) then
				return
			end
			v2177.warn("Auto-saving timings to '%s' config file.", t1042.llcn)
			t1042.write(t1042.llcn)
			t1042.llc = v2181:clone()
			v2177.successNotify("timings auto-saved")
		end

		v2182:add(v2203:connect("SaveManager_AutoSave", f865))
	end

	function t1042.detach()
		v2182:clean()
	end

	return t1042
