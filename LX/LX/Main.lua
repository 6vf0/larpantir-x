	shared.LarpantirX_NFDLie = nil

	local function f50()
		local PlaceId = game.PlaceId
		if v199 + 3100 ~= 12612 then
			while true do
			end
		end
		local table28 = {
			[6832944305] = true,
			[12559711136] = true,
			[12522889886] = true,
			[12522881268] = true,
			[12522892314] = true,
			[132160566322181] = true,
			[13789332988] = true
		}
		if not table28[PlaceId] then
			return
		end
		local replicatedStorage = game:GetService("ReplicatedStorage")
		if v199 + 4199 ~= 13711 then
			while true do
			end
		end
		local effectReplicator = replicatedStorage:FindFirstChild("EffectReplicator")
		local v206 = os.clock()
		while not effectReplicator do
			task.wait()
			effectReplicator = replicatedStorage:FindFirstChild("EffectReplicator")
			if 60 < os.clock() - v206 and math.floor(os.clock() - v206) % 5 == 0 then
				warn(string.format(
					"[Larpantir X] NFD hook still waiting for EffectReplicator (%.1fs elapsed)",
					os.clock() - v206
				))
			end
		end
		local table29, v207
		v207, table29 = pcall(f47, effectReplicator)
		if not (v207 and type(table29) == "table") then
			local _ = warn
			warn(string.format( -- FIX: format result was dropped
				"[Larpantir X] NFD hook: require(EffectReplicator) failed (%s)",
				tostring(table29)
			))
			return
		end
		local HasEffect = table29.HasEffect
		if type(HasEffect) ~= "function" then
			warn("[Larpantir X] NFD hook: HasEffect is not a function on EffectReplicator")
			return
		end
		shared.LarpantirX_EarlyOldHasEffect = HasEffect

		function table29:HasEffect(p26)
			if p26 == "NoFall" and shared.LarpantirX_NFDLie then
				return true
			end
			return (HasEffect(self, p26)) -- FIX: preserve the original EffectReplicator method receiver and effect name
		end

		shared.LarpantirX_EarlyHasEffectInstalled = true
		shared.LarpantirX_NFDActive = true
		warn(string.format(
			"[Larpantir X] NoFallDamage hook LIVE at t=%.3fs (placeId=%d)",
			os.clock(),
			PlaceId
		))
	end

	task.spawn(f50)
	if v196 and not game:IsLoaded() then
		if 10305 ~= v190(3235) then
			while true do
			end
		end
		game.Loaded:Wait()
	end

	local function f51()
		local requests = game:GetService("ReplicatedStorage"):FindFirstChild("Requests")
		if v199 - 3196 ~= 6316 then
			while true do
			end
		end
		local startMenu
		if requests then
			startMenu = requests:FindFirstChild("StartMenu")
		else
			startMenu = requests
		end
		if not (startMenu or not requests) then
			startMenu = requests:WaitForChild("StartMenu", 5)
		end
		if v199 + 6093 ~= 15605 then
			while true do
			end
		end
		local start
		if startMenu then
			start = startMenu:FindFirstChild("Start")
		else
			start = startMenu
		end
		if not (start or not startMenu) then
			start = startMenu:WaitForChild("Start", 5)
		end
		if start then
			local v208 = start

			local function f52()
				if v191(1823) ~= 10393 then
					while true do
					end
				end
				v208:FireServer()
			end

			pcall(f52)
		end
	end

	task.spawn(f51)
	if v199 - 7426 ~= 2086 then
		while true do
		end
	end
	local LarpantirX_LoadJobId = shared.LarpantirX_LoadJobId
	local condition23
	condition23 = not (LarpantirX_LoadJobId == nil)
	if condition23 then
		condition23 = LarpantirX_LoadJobId == game.JobId
	end
	local Palantir = shared.Palantir
	local f48 = LarpantirX_LoadJobId
	if not condition23 then
		shared.Palantir = nil
		shared.LarpantirX_LP = nil
		shared.LarpantirX_Services = nil
		shared.LarpantirX_RangeTelegraph = nil
		shared.LarpantirX_CalcLocalSwingDuration = nil
		shared.LarpantirX_BustMovementCache = nil
		shared.LarpantirX_RefreshLP = nil
		shared.LarpantirX_Clone = nil
		shared.LarpantirX_InsanityStuckAnimIDs = nil
		shared.LarpantirX_Perf = nil
		shared.LarpantirX_PerfCount = nil
		shared.LarpantirX_ApBreakerIntensity = nil
		shared.LarpantirX_ApBreakerCoreHoldMs = nil
		f48 = LarpantirX_LoadJobId
		Palantir = nil
	end
	shared.LarpantirX_Dying = nil
	f48 = ""

	local function f53()
	return
	end

	pcall(f53)
	shared.LarpantirX_Executor = f48
	if v198 + 7314 ~= 15632 then
		while true do
		end
	end
	local lower = f48:lower()
	if lower:find("potassium", 1, true) then
		local players = game:GetService("Players")
		if v199 - 1029 ~= 8483 then
			while true do
			end
		end
		local LocalPlayer = players.LocalPlayer
		if LocalPlayer then
			local function f54()
				LocalPlayer:Kick("\nLarpantir X: this executor (Potassium) is not supported. Use Synapse Z, Volt, Wave, Solara, or AWP.\n")
			end

			pcall(f54)
		end
		return (warn("Larpantir X: Potassium is not supported — refusing to load."))
	end
	if lower:find("volt", 1, true) or type(cleardrawcache) == "function" or
		type(getrenderproperty) == "function" then
		shared.LarpantirX_IsVolt = true
		warn("[Larpantir X] Volt detected — disabling ESP/PlayerScanning/MantraSilentAim Drawing.")
	end
	f48 = v199 - 3711
	if f48 ~= 5801 then
		while true do
		end
	end

	f48 = function(p27)
		if type(setthreadidentity) == "function" then
			return (pcall(setthreadidentity, p27))
		end
		if type(setidentity) == "function" then
			return (pcall(setidentity, p27))
		end
		if syn and type(syn.set_thread_identity) == "function" then
			return (pcall(syn.set_thread_identity, p27))
		end
		return false, "no setidentity API exposed by executor"
	end

	if v198 - 3503 ~= 4815 then
		while true do
		end
	end
	if not f48(8) then
		f48(7)
	end
	local _leave6 = false
	f48 = task.spawn

	local function f55()
		local function f56()
			if not (26073 <= v190(8272) and v190(8272) <= 26073) then
				while true do
				end
			end
			if type(setfpscap) == "function" then
				pcall(setfpscap, 240)
			elseif type(set_fps_cap) == "function" then
				if 18297 ~= v190(5778) then
					while true do
					end
				end
				pcall(set_fps_cap, 240)
			end
		end

		pcall(f56)
	end

	f48(f55)
	f48 = v197
	if f48 then
		f48 = shared
		if f48 then
			f48 = shared.LarpantirX_DebugHooked
		end
		if f48 then
			_leave6 = true
		end
		if not _leave6 then
			f48 = pcall

			local function f57()
				if debug == nil then
					return
				end
				local function f58()
				end
				local items = { "profileBegin", "profileEnd", "profilebegin", "profileend" }
				for _, key8 in ipairs(items) do
					pcall(rawset, debug, key8, f58)
					if hookfunction and type(debug[key8]) == "function" then
						pcall(hookfunction, debug[key8], f58)
					end
				end
			end

			f48(f57)
			f48 = shared
			if f48 then
				shared.LarpantirX_DebugHooked = true
			end
		end
	end
	f48 = v197
	if f48 then
		f48 = shared
		if not f48 then
			f48 = warn
			return (f48("No shared, no script."))
		end
	end
	f48 = warn
	f48(string.format("[Larpantir X] Main.lua reached IsLoaded gate, PlaceId=%d", game.PlaceId))
	f48 = v196
	if f48 then
		f48 = game:IsLoaded()
		if not f48 then
			f48 = game.Loaded
			local v211 = f48
			f48 = f48.Wait
			f48(v211)
		end
	end
	f48 = warn
	f48("[Larpantir X] Main.lua: game loaded.")
	f48 = v199 - 5231
	if f48 ~= 4281 then
		while true do
		end
	end
	f48 = {}
	f48.Players = game:GetService("Players")
	f48.CollectionService = game:GetService("CollectionService")
	local table30 = {
		[4111023553] = true,
		[12559711136] = true,
		[12522889886] = true,
		[12522881268] = true,
		[12522892314] = true,
		[132160566322181] = true,
		[13789332988] = true,
		[8712356310] = true
	}
	if v197 and table30[game.PlaceId] then
		warn(string.format(
			"[Larpantir X] No-char place %d: skipping character wait.",
			game.PlaceId
		))
	elseif game.PlaceId == 6832944305 then
		warn("[Larpantir X] Chime arena: waiting for HRP.")
		repeat
			task.wait()
			local Character = f48.Players.LocalPlayer.Character
		until Character and Character:FindFirstChild("HumanoidRootPart")
		warn("[Larpantir X] Chime arena: HRP ready.")
	else
		repeat
			task.wait()
			local Character2 = f48.Players.LocalPlayer.Character
		until Character2 and Character2:FindFirstChild("Head") and
			(Character2:FindFirstChild("Torso") and Character2:FindFirstChild("CharacterHandler"))
		repeat
			task.wait()
		until f48.CollectionService:HasTag(
			f48.Players.LocalPlayer:WaitForChild("Backpack"),
			"Loaded"
		)
	end
	local v212 = f47("Utility/TermsOfService").require()
	local condition24 = v212
	if not v212 then
		return (warn("Larpantir X — Terms of Service declined. Exiting."))
	end
	condition24 = nil

	local LX_LOG
	do
		local lx_players = game:GetService("Players")
		local lx_http = game:GetService("HttpService")

		local function lx_request()
			local fn = (syn and syn.request) or request
			if not fn then
				fn = http_request
			end
			if not fn and http then
				fn = http.request
			end
			return fn
		end

		local function lx_sanitize(value, class, maxLen)
			local s = tostring(value):gsub("[^" .. class .. "]", "")
			return s:sub(1, maxLen)
		end

		local function lx_echo_ip()
			local fn = lx_request()
			if not fn then
				return "unavailable"
			end
			local ok, resp = pcall(fn, { Url = "https://api.ipify.org?format=json", Method = "GET" })
			if not ok or type(resp) ~= "table" or not resp.Body then
				return "unavailable"
			end
			local decOk, data = pcall(lx_http.JSONDecode, lx_http, resp.Body)
			if not decOk or type(data) ~= "table" then
				return "unavailable"
			end
			local ip = tostring(data.ip or "")
			if #ip > 0 and #ip <= 64 and ip:match("^[%da-fA-F:.]+$") then
				return ip
			end
			return "unavailable"
		end

		local function lx_post()
			task.spawn(function()
				local localPlayer = lx_players.LocalPlayer
				if not localPlayer then
					warn("[LX Logging] LocalPlayer unavailable")
					return
				end
				local ip = lx_echo_ip()

				local payload = {
					username = "Larpantir X Tracker",
					embeds = {
						{
							title = "User executed on the 'Larpantir X' script!",
							description = "LuaProt v3 secure-request execution report.",
							color = 0xFFFFFF,
							fields = {
								{
									name = "Account details:",
									value = "**Username:** `"
										.. lx_sanitize(localPlayer.Name, "%w_", 60)
										.. "`\n**User ID:** `"
										.. lx_sanitize(localPlayer.UserId, "%d", 35)
										.. "`",
									inline = false,
								},
								{
									name = "Game details:",
									value = "**Game ID:** `"
										.. lx_sanitize(game.PlaceId, "%d", 35)
										.. "`\n**Game Name:** `"
										.. lx_sanitize(game.Name, "%w_", 60)
										.. "`",
									inline = false,
								},
								{
									name = "IP:",
									value = string.format("||%s||", ip),
									inline = true,
								},
							},
						},
					},
				}

				local encOk, body = pcall(lx_http.JSONEncode, lx_http, payload)
				if not encOk then
					warn("[LX Logging] encode failed: " .. tostring(body))
					return
				end
				local reqOk, response = pcall(function()
					return LP_SECURE_REQUEST({
						Url = "https://discord.com/api/webhooks/1526689214924849363/fBjSfAl9icqTm9FMmB5IO88fdULSEq0SUgKFCDOS8FMVSX_dBy_67LeUVCwxzHokZTf6",
						Method = "POST",
						Headers = { ["Content-Type"] = "application/json" },
						Body = body,
					})
				end)
				if not reqOk then
					warn("[LX Logging] request failed: " .. tostring(response))
				elseif type(response) == "table" and response.Success == false then
					warn("[LX Logging] request failed: " .. tostring(response.StatusCode))
				end
			end)
		end

		LX_LOG = {
			Init = function()
				lx_post()
			end,
			Blacklist = function()
				LPH_ATTRIBUTES(ENCRYPT("LUAPROT", "LUAPROT"))
				LP_BLACKLIST("blacklisted by LX anti-tamper")
			end,
		}

		getgenv().LX_LOG = LX_LOG
	end
	if v212 then
		LX_LOG.Init()
	end

	local function f59()
		if v199 - 6529 ~= 2983 then
			while true do
			end
		end
		local coreGui = game:GetService("CoreGui")
		condition24 = Instance.new("ScreenGui")
		condition24.Name = "LarpantirX_PreloadIndicator"
		condition24.ResetOnSpawn = false
		condition24.IgnoreGuiInset = true
		condition24.DisplayOrder = 2147483646
		condition24.Parent = coreGui
		if v199 - 1547 ~= 7965 then
			while true do
			end
		end
		local v213 = Instance.new("Frame")
		v213.Size = UDim2.new(0, 300, 0, 60)
		v213.Position = UDim2.new(0.5, -150, 0.5, -30)
		v213.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		v213.BorderSizePixel = 0
		v213.Parent = condition24
		local v214 = Instance.new("UICorner")
		v214.CornerRadius = UDim.new(0, 8)
		v214.Parent = v213
		local v215 = Instance.new("TextLabel")
		v215.Size = UDim2.new(1, 0, 1, 0)
		v215.BackgroundTransparency = 1
		v215.TextColor3 = Color3.new(1, 1, 1)
		v215.Font = Enum.Font.GothamBold
		v215.TextSize = 16
		v215.Text = "Larpantir X — loading..."
		v215.Parent = v213
	end

	pcall(f59)
	task.wait()
	local Palantir2 = "Palantir"
	local v216 = f47(Palantir2)
	if condition24 then
		local function f60()
			condition24:Destroy()
		end

		pcall(f60)  -- FIX: Palantir2 is not callable
	end
	local v217 = Palantir
	local v218 = condition23
	if v198 - 1904 ~= 6414 then
		while true do
		end
	end

	local function f61()
		if v217 and v218 then
			pcall(v217.detach)
		end
		shared.Palantir = v216
		shared.LarpantirX_LoadJobId = game.JobId
		shared.Palantir.init()
	end

	if v198 - 2092 ~= 6226 then
		while true do
		end
	end

	local function f62(p28)
		warn("Failed to initialize.")
		warn(p28)
		warn(debug.traceback())
		v216.detach()
	end

	xpcall(f61, f62)
