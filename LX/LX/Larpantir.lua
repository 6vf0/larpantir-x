	if v199 + 7276 ~= 16788 then
		while true do
		end
	end
	local t17 = { queued = false, silent = false }
	local f50 = cloneref
	if not f50 then
		f50 = function(p29)
			return p29
		end
	end
	shared.LarpantirX_Clone = f50
	local shared2 = shared
	local t18 = {
		Players = f50(game:GetService("Players")),
		Workspace = f50(workspace),
		RunService = f50(game:GetService("RunService")),
		ReplicatedStorage = f50(game:GetService("ReplicatedStorage"))
	}
	shared2.LarpantirX_Services = t18
	local v219 = f50

	function shared.LarpantirX_RefreshLP()
		if not (v191(2896) <= 7536 and 7536 <= v191(2896)) then
			while true do
			end
		end
		local LocalPlayer2 = shared.LarpantirX_Services.Players.LocalPlayer
		if LocalPlayer2 then
			shared.LarpantirX_LP = v219(LocalPlayer2)
		end
	end

	shared.LarpantirX_RefreshLP()
	local v220 = f49("Utility/Logger")
	local v221, v222, v223, v224, v225, v226, v227, v228
	local v229, v230, v231, v232, v233, v234, v235, v236
	local v237
	if isfile and isfile("LarpantirX_NoStreamproof.txt") then
		if not (v191(6660) <= 16060 and 16060 <= v191(6660)) then
			while true do
			end
		end
		shared.LarpantirX_Streamproof = false
		v237 = nil
		v236 = nil
		v235 = nil
		v234 = nil
		v233 = nil
		v232 = nil
		v231 = nil
		v230 = nil
		v229 = nil
		v228 = nil
		v227 = nil
		v226 = nil
		v225 = nil
		v224 = nil
		v223 = nil
		v222 = nil
		v221 = nil
	else
		shared.LarpantirX_Streamproof = true
		v237 = nil
		v236 = nil
		v235 = nil
		v234 = nil
		v233 = nil
		v232 = nil
		v231 = nil
		v230 = nil
		v229 = nil
		v228 = nil
		v227 = nil
		v226 = nil
		v225 = nil
		v224 = nil
		v223 = nil
		v222 = nil
		v221 = nil
	end
	local v238 = f49("Utility/CoreGuiManager")
	local v239 = f49("Utility/LoadingScreen")
	local object3 = f49("Utility/Maid")
	local v240 = f49("Utility/PersistentData")
	v237 = "Utility/Signal"
	f49(v237)
	v237 = nil
	v236 = nil
	v235 = nil
	v234 = nil
	v233 = nil
	v232 = nil
	v231 = nil
	v230 = nil
	v229 = nil
	v228 = nil
	v227 = nil
	v226 = nil
	v225 = nil
	v224 = nil
	v223 = nil
	v222 = nil
	v221 = nil

	local function f63()
		local v241 = v237
		if not v241 then
			v241 = f49("Menu")
		end
		v237 = v241
		local v242 = v236
		if not v242 then
			v242 = f49("Game/Timings/ModuleManager")
		end
		v236 = v242
		local v243 = v235
		if not v243 then
			v243 = f49("Game/Timings/SaveManager")
		end
		v235 = v243
		local v244 = v234
		if not v244 then
			v244 = f49("Features/Combat/StateListener")
		end
		v234 = v244
		local v245 = v233
		if not v245 then
			v245 = f49("Features/Combat/RangeTelegraph")
		end
		v233 = v245
		local v246 = v232
		if not v246 then
			v246 = f49("Features")
		end
		v232 = v246
		local v247 = v231
		if not v247 then
			v247 = f49("Game/Hooking")
		end
		v231 = v247
		local v248 = v230
		if not v248 then
			v248 = f49("Game/InputClient")
		end
		v230 = v248
		local v249 = v229
		if not v249 then
			v249 = f49("Game/KeyHandling")
		end
		v229 = v249
		local v250 = v228
		if not v250 then
			v250 = f49("Game/QueuedBlocking")
		end
		v228 = v250
		local v251 = v227
		if not v251 then
			v251 = f49("Utility/ControlModule")
		end
		v227 = v251
		local v252 = v226
		if not v252 then
			v252 = f49("Game/PlayerScanning")
		end
		v226 = v252
		local v253 = v225
		if not v253 then
			v253 = f49("Features/Automation/ChimeFarm")
		end
		v225 = v253
		local v254 = v224
		if not v254 then
			v254 = f49("Features/Automation/EchoFarm")
		end
		v224 = v254
		local v255 = v223
		if not v255 then
			v255 = f49("Features/Automation/JoyFarm")
		end
		v223 = v255
		local v256 = v222
		if not v256 then
			v256 = f49("Game/ServerHop")
		end
		v222 = v256
		local v257 = v221
		if not v257 then
			v257 = f49("Game/Wipe")
		end
		v221 = v257
	end

	local v258 = object3.new()
	local t19 = {
		[12559711136] = true,
		[12522889886] = true,
		[12522881268] = true,
		[12522892314] = true,
		[132160566322181] = true,
		[13789332988] = true,
		[8712356310] = true
	}

	local function f64(key9)
		local v259
		v259 = t19[key9] == true
		return v259
	end

	game:GetService("ReplicatedStorage")
	local players2 = game:GetService("Players")

	local function f65(p30, p31)
		if not (p30 and p30 ~= v194) then
			return v194
		end
		local xorParts = {} -- FIX: accumulator table was dropped
		for index11 = 1, #p30 do
			local v260 = string.byte(p30, index11)
			local v261 = string.byte(p31, (index11 - 1) % #p31 + 1)
			xorParts[#xorParts + 1] = string.format("%02X", bit32.bxor(v260, v261)) -- FIX: accumulator was dropped
		end
		return (table.concat(xorParts, ""))
	end

	local function f66(p32)
		if not p32 then
			return "Unranked", 8421504
		end
		if p32 <= 10 then
			if 112 == v192(2149) then
				return "🏆 Top 10", 16766720
			end
			while true do
			end
		end
		if p32 <= 50 then
			return "💎 Top 50", 65535
		end
		if p32 <= 250 then
			return "🥇 Top 250", 16747520
		end
		if v197 and p32 <= 1000 then
			return "🥈 Top 1000", 12632256
		end
		return "🎮 Ranked", 5793266
	end

	local function f67(p33)
		local condition25 = request
		if not condition25 then
			condition25 = syn
			if condition25 then
				condition25 = syn.request
			end
		end
		if not condition25 then
			condition25 = http_request
		end
		if not condition25 then
			condition25 = http
			if condition25 then
				condition25 = http.request
			end
		end
		if not condition25 then
			return nil
		end
		local v262, v263
		v263, v262 = pcall(condition25, p33)
		v263 = v263 and v262 or nil
		return v263
	end

	local httpService = game:GetService("HttpService")
	local v264 = "Palantir_Secret_2025!@#$%"
	local v265 = 4111023553
	local v266 = 5735553160
	local v267 = ""

	local function f68()
	return
	end

	local v279 = 4111023553
	local v280 = 5735553160
	local v281 = 6832944305
	local v282 = os.clock()

	function t17.init(...)
		local TeleportState = nil
		while not game:IsLoaded() do
			task.wait()
		end
		while players2.LocalPlayer == nil do
			task.wait()
		end
		f63()
		if shared.LarpantirX_RefreshLP then
			shared.LarpantirX_RefreshLP()
		end
		local LocalPlayer4 = players2.LocalPlayer

		local function f70()
			shared.LarpantirX_Dying = true
			shared.LarpantirX_LP = nil
			shared.LarpantirX_Services = nil
			shared.LarpantirX_RangeTelegraph = nil
			shared.LarpantirX_CalcLocalSwingDuration = nil
			shared.LarpantirX_BustMovementCache = nil
			shared.LarpantirX_RefreshLP = nil
			shared.LarpantirX_InsanityStuckAnimIDs = nil

			local function f71()
				v258:clean()
			end

			pcall(f71)
		end

		if LocalPlayer4 then
			TeleportState = Enum.TeleportState
			local v283 = TeleportState

			local function f72()
				local function f73(p34)
					if p34 == v283.Started or p34 == v283.InProgress or
						p34 == v283.WaitingForServer then
						if v192(3395) ~= 148 then
							while true do
							end
						end
						f70()
					end
				end

				LocalPlayer4.OnTeleport:Connect(f73)
			end

			;pcall(f72)  -- FIX: decompiler lost the pcall callee
		end

		local function f74()
			local function f75(p35)
				if p35 == LocalPlayer4 then
					f70()
				end
			end

			players2.PlayerRemoving:Connect(f75)
		end

		pcall(f74)  -- FIX: TeleportState is not callable
		if isfile and isfile("smarker.txt") then
			t17.silent = true
		end
		if not t17.silent then
			v239.show()
			v220.suppressNotifications()
		end
		if not (v192(5960) <= 234 and v192(5960) <= 234) then
			while true do
			end
		end
		local v284 = "?"
		if game.PlaceId == v279 then
			if 29196 ~= v190(9239) then
				while true do
				end
			end
			v284 = "LOBBY"
		end
		if f64(game.PlaceId) then
			v284 = "CHIME_LOBBY"
		end
		if game.PlaceId == v280 then
			v284 = "DEPTHS"
		end
		warn(string.format(
			"[Larpantir X] Palantir.lua running. PlaceId=%d (%s)",
			game.PlaceId,
			v284
		))
		print(string.format(
			"[Larpantir X] Palantir.lua running. PlaceId=%d (%s)",
			game.PlaceId,
			v284
		))
		if f64(game.PlaceId) or game.PlaceId == v279 then
			f68()
		end

		local function f54(p36, p37)
			local function f76(p38)
				return tostring(p38) .. "\n" .. debug.traceback("", 2)
			end

			local v285, v286
			v286, v285 = xpcall(p37, f76)
			if not v286 then
				warn(string.format( -- FIX: format result was dropped; warn() printed a blank line
					"Larpantir X: %s init failed:\n%s\n(continuing)",
					p36,
					tostring(v285)
				))
			end
		end

		local function f55()
			local function f77()
				task.wait(0.5)

				local function f56()
					task.wait()
				end

				f54("QueuedBlocking", v228.init)
				f56()
				f54("SaveManager", v235.init)
				f56()

				local function f78()
					v236.refresh(f56)
				end

				f54("ModuleManager", f78)
				f56()
				f54("ControlModule", v227.init)
				f56()
				f54("Features", v232.init)
				f56()

				local function f79()
					v237.init(f56)
				end

				f54("Menu", f79)
				f56()
				f54("PlayerScanning", v226.init)
				f56()
				f54("StateListener", v234.init)
				f56()
				f54("RangeTelegraph", v233.init)
				f56()

				local function f80()
					if v190(5014) ~= 17946 then
						while true do
						end
					end
					v237.show()
				end

				pcall(f80)
				v220.warn("Deferred full init complete.")
			end

			task.spawn(f77)
		end

		local f57
		if f64(game.PlaceId) then
			f54("PersistentData", v240.init)
			local cfdata = "cfdata"
			local condition26 = v240.get(cfdata)
			if condition26 then
				condition26 = true
			end
			f57 = cfdata
			if not condition26 then
				condition26 = false
				f57 = cfdata
			end
			f57 = false

			local function f81()
				local v287 = isfile and isfile("LarpantirX\\Chime\\cfdata.flag") or false
				f57 = v287
			end

			pcall(f81)
			local _ = warn
			warn(string.format( -- FIX: format result was dropped
				"[Larpantir X] Chime lobby boot: cfdata(mem)=%s cfdata(disk)=%s",
				tostring(condition26),
				tostring(f57)
			))
			if not ((condition26 or f57) and (v225.hasAccess and v225.hasAccess())) then
				return (v220.warn("Init OK — Chime lobby."))
			end
			local _ = pcall

			local function f82()
				v239.hide()
			end

			pcall(f82)
			f57 = pcall

			local function f83()
				v220.releaseNotifications()
			end

			pcall(f83)
			f54("CoreGuiManager.set", v238.set)
			f54("ChimeFarm", v225.startFastBoot)
			return (v220.warn("Init OK — Chime lobby (chime-only, no full load)."))
		end
		local v288 = v281
		f57 = v288
		if game.PlaceId == v288 then
			local init = v240.init
			f54("PersistentData", init)
			local cfdata2 = "cfdata"
			local condition27 = v240.get(cfdata2)
			if condition27 then
				condition27 = true
			end
			f57 = cfdata2
			if not condition27 then
				f57 = cfdata2
			end
			f57 = false
			local pcall3 = pcall

			local function f84()
				local v289 = isfile and isfile("LarpantirX\\Chime\\cfdata.flag") or false
				f57 = v289
			end

			init(f84)
			local _ = warn
			warn(string.format( -- FIX: format result was dropped
				"[Larpantir X] Chime arena boot: cfdata(mem)=%s cfdata(disk)=%s",
				tostring(pcall3),
				tostring(f57)
			))
			if (pcall3 or f57) and (v225.hasAccess and v225.hasAccess()) then
				local function f85()
					v239.hide()
				end

				pcall(f85)

				local function f86()
					v220.releaseNotifications()
				end

				pcall(f86)

				local function f87()
					if not Options then
						_G.Options = {}
					end
					local Options2 = Options
					local v290 = Options.EffectRemovalList
					if not v290 then
						v290 = {}
						local t32 = { ["No Fall Damage"] = true }
						v290.Value = t32
					end
					Options2.EffectRemovalList = v290
					local EffectRemovalList = Options.EffectRemovalList
					local v291 = Options.EffectRemovalList.Value
					if not v291 then
						v291 = {}
					end
					EffectRemovalList.Value = v291
					Options.EffectRemovalList.Value["No Fall Damage"] = true
				end

				pcall(f87)

				local function f88()
					if not (6434 <= v191(5774) and v191(5774) <= 6434) then
						while true do
						end
					end
					if v231.installHasEffectHook then
						v231.installHasEffectHook()
					end
					local table34 = f49("Utility/Configuration")
					if table34 and table34._refreshHookCache then
						if not (28449 <= v190(8446) and 28449 <= v190(8446)) then
							while true do
							end
						end
						table34._refreshHookCache()
					end
				end

				pcall(f88)
				f54("Hooking", v231.init)
				f54("CoreGuiManager.set", v238.set)

				local function f89()
					f54("AutoAssassinate", f49("Features/Combat/AutoAssassinate").init)
				end

				task.spawn(f89)

				local function f90()
					f54("Monitoring", f49("Features/Game/Monitoring").init)
				end

				task.spawn(f90)
				f54("ChimeFarm", v225.startFastBoot)
				f55()
				return (v220.warn("Init OK — Chime arena (fast-boot + deferred full)."))
			end
			v220.warn("Chime arena — chime farm off, loading full Larpantir X.")
		end
		f57 = v279
		if game.PlaceId ~= f57 then
			f57 = "KeyHandling"
			f54(f57, v229.init)
			f57 = "Hooking"
			f54(f57, v231.init)
		end
		f57 = "CoreGuiManager.set"
		f54(f57, v238.set)
		f57 = "PersistentData"
		f54(f57, v240.init)
		f57 = v279
		if game.PlaceId == f57 then
			f57 = "Init OK — lobby."
			v220.warn(f57)
			local v292 = v240.get("cfdata") and true or false
			f57 = false

			local function f91()
				local v293 = isfile and isfile("LarpantirX\\Chime\\cfdata.flag") or false
				f57 = v293
			end

			pcall(f91)
			if (v292 or f57) and not (v240.get("shslot") or v240.get("wdata")) and
				(v225.hasAccess and v225.hasAccess()) then
				if v191(6599) ~= 9009 then
					while true do
					end
				end
				f54("ChimeFarm", v225.startFastBoot)
				return (v220.warn("Init OK — Lobby (chime auto-server only)."))
			end
			if v240.get("shslot") then
				return (v222.lobby())
			end
			if v240.get("wdata") then
				return (v221.lobby())
			end
		end
		f57 = "shslot"
		v240.set(f57, nil)
		f57 = v280
		if game.PlaceId == f57 then
			f57 = "wdata"
			if v240.get(f57) then
				v221.depths()
			end
		end
		f57 = "efdata"
		if v240.get(f57) then
			v224.start()
		end
		f57 = v279
		if game.PlaceId == f57 then
			return
		end

		local function f92()
			if v192(3648) ~= 216 then
				while true do
				end
			end
			if t17.silent then
				task.wait()
			else
				v239.yield(1)
			end
		end

		f57 = f54
		f57("QueuedBlocking", v228.init)
		f57 = f92
		f57()
		f57 = f54
		f57("SaveManager", v235.init)
		f57 = f92
		f57()
		f57 = f54

		local function f93()
			v236.refresh(f92)
		end

		f57("ModuleManager.refresh", f93)
		f57 = f92
		f57()
		f57 = f54
		f57("ControlModule", v227.init)
		f57 = f92
		f57()
		f57 = f54
		f57("Features", v232.init)
		f57 = f92
		f57()
		f57 = f54

		local function f94()
			v237.init(f92)
		end

		f57("Menu", f94)
		f57 = f92
		f57()
		f57 = f54
		f57("PlayerScanning", v226.init)
		f57 = f92
		f57()
		f57 = f54
		f57("StateListener", v234.init)
		f57 = f92
		f57()
		f57 = f54
		f57("RangeTelegraph", v233.init)
		f57 = f92
		f57()

		f57 = function()
			v220.releaseNotifications()
			v237.show()
			v220.successNotify("loaded in %ims", (os.clock() - v282) * 1000)

			local function f95()
				if v191(8718) ~= 10338 then
					while true do
					end
				end
				task.wait(0.5)
				local items2 = { "Info", "Warning", "Error", "Success" }
				local t33 = {}
				for _, value3 in ipairs(items2) do
					local Toggles2 = Toggles
					if Toggles2 then
						Toggles2 = Toggles["Notify" .. value3]
					end
					if not (Toggles2 and not Toggles2.Value) then
						t33[#t33 + 1] = value3
					end
				end
				if #t33 == 0 then
					v220.warnNotify("All notification categories are OFF.")
				else
					v220.notify("Notifications on: %s", table.concat(t33, ", "))
				end
			end

			task.spawn(f95)
		end

		if t17.silent then
			f57()
		else
			v239.complete(f57)
		end
		f68()
		if not v240.get("fli") then
			v240.set("fli", os.time())
		end
	end

	function t17.detach()
		local function f96()
			v239.hide()
		end

		pcall(f96)

		local function f97()
			v258:clean()
		end

		pcall(f97)

		local function f98()
			v236.detach()
		end

		pcall(f98)

		local function f99()
			v223.stop()
		end

		pcall(f99)

		local function f100()
			v237.detach()
		end

		pcall(f100)

		local function f101()
			v228.detach()
		end

		pcall(f101)

		local function f102()
			v227.detach()
		end

		pcall(f102)

		local function f103()
			v232.detach()
		end

		pcall(f103)

		local function f104()
			v235.detach()
		end

		pcall(f104)

		local function f105()
			v226.detach()
		end

		pcall(f105)

		local function f106()
			v238.clear()
		end

		pcall(f106)

		local function f107()
			v234.detach()
		end

		pcall(f107)

		local function f108()
			v233.detach()
		end

		pcall(f108)

		local function f109()
			v231.detach()
		end

		pcall(f109)

		local function f110()
			shared.LarpantirX_LP = nil
			shared.LarpantirX_RefreshLP = nil
			shared.LarpantirX_Perf = nil
			shared.LarpantirX_Streamproof = nil
			shared.LarpantirX_InsanityStuckAnimIDs = nil
			shared.LarpantirX_BustMovementCache = nil
			shared.LarpantirX_ApBreakerIntensity = nil
			shared.LarpantirX_ApBreakerCoreHoldMs = nil
		end

		pcall(f110)

		local function f111()
			if Configuration and Configuration._hc then
				local _ = next
				local _hc = Configuration._hc
				local v294 = nil
				while true do
					local _
					v294, _ = next(_hc, v294)
					if v294 == nil then
						break
					end
					Configuration._hc[v294] = nil
				end
			end
			if Configuration then
				Configuration._indexHookActive = false
				Configuration._newindexHookActive = false
				Configuration._namecallHookActive = false
				Configuration._tickHookActive = false
			end
		end

		pcall(f111)
		pcall(collectgarbage, "step")
		v220.warn("Detached — cleanup complete.")
		shared.Palantir = nil
	end

	return t17
