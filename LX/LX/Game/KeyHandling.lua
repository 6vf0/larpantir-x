	local v1216, v1217
	local t778 = {}

	local function f463(p301, p302)
		local v1218 = ""
		for _ = 1, p302 do
			local v1219 = p301 % 256
			v1218 = string.char(v1219) .. v1218
			p301 = (p301 - v1219) / 256
		end
		return v1218
	end

	local function f464(p303, p304)
		local v1220 = 0
		local v1221 = p304 - 1
		while true do
			v1221 = v1221 + 1
			if not (v1221 <= p304 + 3) then
				break
			end
			v1220 = v1220 * 256 + string.byte(p303, v1221)
		end
		return v1220
	end

	local function f465(p305, p306)
		return p305 ..
			string.char(128) ..
				string.rep(string.char(0), (64 - (p306 + 9) % 64) % 64) .. f463(8 * p306, 8) -- FIX: rep count was 64 instead of 0 when (len+9)%64==0
	end

	-- NOTE: no round-constant table here by design. The game uses SHA-256 with PER-SERVER
	-- randomised round constants; they are the 68-number table scavenged into v1217, indexed
	-- per round below. An earlier repair wrongly substituted the standard SHA-256 K constants,
	-- which made this a textbook SHA-256 and therefore permanently wrong for this game.
	local function f466(p307, p308, p309)
		local v1224, v1235, v1236, v1234
		local v1222 = 0
		local t779 = {}
		while true do
			v1222 = v1222 + 1
			if not (v1222 <= 16) then
				break
			end
			t779[v1222] = f464(p307, p308 + (v1222 - 1) * 4)
		end
		for index16 = 17, 64 do
			local v1237 = t779[index16 - 15] -- FIX: s0 source was discarded
			v1224 = bit32.bxor( -- FIX: s0 term was dropped entirely, leaving v1224 nil
				bit32.rrotate(v1237, 7),
				bit32.rrotate(v1237, 18),
				bit32.rshift(v1237, 3)
			)
			local v1223 = t779[index16 - 2]
			t779[index16] = t779[index16 - 16] + v1224 + t779[index16 - 7] + bit32.bxor(
				bit32.rrotate(v1223, 17),
				bit32.rrotate(v1223, 19),
				bit32.rshift(v1223, 10)
			)
		end
		local v1225 = p309[1]
		local v1226 = p309[2]
		local v1227 = p309[3]
		local v1228 = p309[4]
		local v1229 = p309[5]
		local v1230 = p309[6]
		local v1231 = p309[7]
		local v1232 = p309[8]
		for i = 1, 64 do -- FIX: round constant is v1217[i] (the scavenged per-server table), not standard SHA-256 K
			-- Faithful to the reference: NO bit32.band on the intermediates. The scavenged constants
			-- carry fractional parts, and masking per round would truncate them; the only masking
			-- happens on the H update below.
			local S0maj = bit32.bxor(bit32.rrotate(v1225, 2), bit32.rrotate(v1225, 13), bit32.rrotate(v1225, 22))
				+ bit32.bxor(bit32.band(v1225, v1226), bit32.band(v1225, v1227), bit32.band(v1226, v1227))
			local S1 = bit32.bxor(bit32.rrotate(v1229, 6), bit32.rrotate(v1229, 11), bit32.rrotate(v1229, 25))
			local ch = bit32.bxor(bit32.band(v1229, v1230), bit32.band(bit32.bnot(v1229), v1231))
			local temp1 = v1232 + S1 + ch + v1217[i] + t779[i]
			local oa, ob, oc, od, oe, of, og = v1225, v1226, v1227, v1228, v1229, v1230, v1231
			v1225 = temp1 + S0maj
			v1226 = oa
			v1227 = ob
			v1228 = oc
			v1229 = od + temp1
			v1230 = oe
			v1231 = of
			v1232 = og
		end
		p309[1] = bit32.band(p309[1] + v1225)
		p309[2] = bit32.band(p309[2] + v1226)
		p309[3] = bit32.band(p309[3] + v1227)
		p309[4] = bit32.band(p309[4] + v1228)
		p309[5] = bit32.band(p309[5] + v1229)
		p309[6] = bit32.band(p309[6] + v1230)
		p309[7] = bit32.band(p309[7] + v1231)
		p309[8] = bit32.band(p309[8] + v1232)
	end

	local function f467(p310)
		local v1237 = f465(p310, #p310)
		local t780 = {
			1779033703,
			3144134277,
			1013904242,
			2773480762,
			1359893119,
			2600822924,
			528734635,
			1541459225
		}
		for index17 = 1, #v1237, 64 do -- FIX: bound used the UNPADDED length, skipping the final block(s)
			f466(v1237, index17, t780)
		end
		return f463(t780[1], 4) ..
			f463(t780[2], 4) ..
				f463(t780[3], 4) ..
					f463(t780[4], 4) ..
						f463(t780[5], 4) ..
							f463(t780[6], 4) .. f463(t780[7], 4) .. f463(t780[8], 4)
	end

	local function f468(p311)
		local _ = next
		local v1238 = nil
		while true do
			local t781
			v1238, t781 = next(p311, v1238)
			if v1238 == nil then
				break
			end
			if typeof(t781) == "table" and not getrawmetatable(t781) and
				(#t781 == 0 and not t781[10]) then
				return t781
			end
		end
	end

	local function f469(p312)
		if v1216 then
			return true
		end
		if typeof(p312) ~= "function" then
			return false
		end
		if iscclosure(p312) or isexecutorclosure(p312) then
			return false
		end
		local t782, v1239
		v1239, t782 = pcall(debug.getinfo, p312)
		if not (v1239 and t782) then
			return false
		end
		if not t782.short_src:match("KeyHandler") then
			return false
		end
		local v1240, v1241
		v1241, v1240 = pcall(debug.getupvalue, p312, 10)
		if not (v1241 and typeof(v1240) == "table") then
			return false
		end
		if getrawmetatable(v1240) then
			return false
		end
		v1216 = f468(v1240)
		local v1242
		v1242 = not (v1216 == nil)
		return v1242
	end

	local function f470(p313)
		if v1217 then
			return true
		end
		if typeof(p313) ~= "table" then
			return false
		end
		if getrawmetatable(p313) then
			return false
		end
		local v1243, v1244
		v1244, v1243 = next(p313)
		if typeof(v1244) ~= "number" then
			return false
		end
		if typeof(v1243) ~= "number" then
			return false
		end
		if v1243 < 100000 or 100000000 < v1243 then
			return false
		end
		if #p313 ~= 68 then
			return false
		end
		v1217 = p313
		return true
	end

	local function f471()
		local _ = next
		local v1245, v1246
		v1246, v1245 = getgc(true)
		while true do
			local v1247
			v1245, v1247 = next(v1246, v1245)
			if v1245 == nil then
				break
			end
			if f470(v1247) and f469(v1247) then
				return true
			end
		end
	end

	local Logger = p300("Utility/Logger")

	function t778.init()
		local v1249 = 0
		while not f471() do
			Logger.warn(
				"KeyHandler retry (%i attempts) with results (%s, %s)",
				v1249,
				tostring(v1216),
				tostring(v1217)
			)
			v1249 = v1249 + 1
			if 10 <= v1249 then
				Logger.warn("KeyHandler failed to initialize after 10 attempts.")
				return (error("Please report this message to the developers."))
			end
			task.wait(0.5)
		end
		Logger.warn("KeyHandler initialized after %d retries.", v1249)
	end

	local t783 = {}

	function t778.getRemote(key58)
		-- if not v1216_probed then -- TRACE
			-- v1216_probed = true
			-- local function hex(str)
				-- return (str:gsub(".", function(c) return string.format("%02x", string.byte(c)) end))
			-- end
			-- local n = 0
			-- local samples = {}
			-- if typeof(v1216) == "table" then
				-- for k, v in next, v1216 do
					-- n = n + 1
					-- if n <= 4 then
						-- local kd
						-- if typeof(k) == "string" then
							-- kd = "#" .. #k .. ":" .. hex(k):sub(1, 24)
						-- else
							-- kd = typeof(k) .. ":" .. tostring(k)
						-- end
						-- table.insert(samples, kd .. " => " .. typeof(v) ..
							-- (typeof(v) == "Instance" and ("/" .. v.ClassName .. "/" .. v.Name) or ""))
					-- end
				-- end
			-- end
			-- warn(string.format("[PXRM] v1216=%s count=%d | v1217=%s len=%s",
				-- typeof(v1216), n, typeof(v1217),
				-- tostring(typeof(v1217) == "table" and #v1217 or "n/a")))
			-- warn("[PXRM] want '" .. tostring(key58) .. "' sha=" .. hex(f467(key58)):sub(1, 24))
			-- for _, sm in next, samples do
				-- warn("[PXRM] key " .. sm)
			-- end
		-- end
		if not (v1217 and v1216) then -- FIX: was "or"; hash() indexes v1217, so a missing random table must not reach it
			warn("[LX] getRemote('" .. tostring(key58) .. "') -> nil: KeyHandler scavenge never populated.")
			return nil
		end
		local key59 = t783[key58]
		if not key59 then
			key59 = f467(key58)
		end
		if not t783[key58] then
			t783[key58] = key59
		end
		local v1216res = v1216[key59]
		if not v1216res then
			-- Kept deliberately: the hash keys derive from per-server constants scavenged out of the
			-- game. If Deepwoken changes or rotates them this is the only symptom, and it is the
			-- difference between an obvious failure and another multi-session hunt.
			warn("[LX] getRemote('" .. tostring(key58) .. "') -> nil: hash key not in remote map (constants may have changed).")
		end
		return v1216res
	end

	return t778
