	local Logger = p317("Utility/Logger")
	local v1265 = p317("Utility/PersistentData")
	local v1266 = p317("Utility/Table")
	local t794 = {}
	local replicatedStorage6 = game:GetService("ReplicatedStorage")
	local players10 = game:GetService("Players")
	local v1267, v1268, v1269
	local v1270 = true

	local function f473(...)
		if not v1270 then
			return
		end
		Logger.warn(...)
	end

	local function f474(...)
		local t795 = v1265.get("sblacklist")
		if not t795 then
			t795 = {}
		end
		local _ = next
		local v1271 = nil
		while true do
			local v1272
			v1271, v1272 = next(t795, v1271)
			if v1271 == nil then
				break
			end
			if not (tick() - v1272 < 300) then
				f473(
					"(%s) Removed old entry (%s) from server blacklist.",
					tostring(v1271),
					tostring(v1272)
				)
				t795[v1271] = nil
			end
		end
		v1265.set("sblacklist", t795)
		return t795
	end

	local function f475()
		local v1273 = f474()
		local _ = next
		local v1274 = v1268
		local v1275 = nil
		while true do
			local t796
			v1275, t796 = next(v1274, v1275)
			if v1275 == nil then
				break
			end
			local v1276 = t796

			local function f476(p318)
				local v1277
				v1277 = p318 == v1276.id
				return v1277
			end

			local _, v1278
			v1278, _ = v1266.find(v1273, f476)
			if v1278 then
				f473(
					"(%s) Removed blacklisted server from available servers.",
					tostring(t796.id)
				)
				table.remove(v1268, v1275)
			end
		end

		local function f477(p319, p320)
			local v1279
			v1279 = p319.players < p320.players
			return v1279
		end

		table.sort(v1268, f477)
		return v1268
	end

	local function f478(p321)
		local v1280 = f474()
		v1280[p321] = tick()
		v1265.set("sblacklist", v1280)
	end

	local function f479()
		if not (v1268 and v1269) then
			return
		end
		local requests6 = replicatedStorage6:FindFirstChild("Requests")
		if not requests6 then
			return
		end
		local startMenu2 = requests6:FindFirstChild("StartMenu")
		if not startMenu2 then
			return
		end
		local pickServer = startMenu2:FindFirstChild("PickServer")
		if not pickServer then
			return
		end
		if v1267 and os.clock() - v1267 <= 1 then
			return
		end
		v1267 = os.clock()
		pickServer:FireServer(v1269.id)
	end

	local function f480()
		local f481 = f473
		local _ = tostring
		local v1281 = v1269 and v1269.id or v194
		f481("(%s) Teleport to server failed. Blacklisting it.", tostring(v1281))
		f478(v1269.id)
		local stack11 = f475()
		if not (stack11 and #stack11 ~= 0) then
			return (error("No available servers found to hop to."))
		end
		local value12 = table.remove(stack11, 1)
		if not value12 then
			return (error("No available servers found to hop to."))
		end
		f473(
			"(%s) Found new server with %d player(s) and now attempting to teleport there.",
			tostring(value12.id),
			value12.players
		)
		v1269 = value12
	end

	local function f482(p322)
		local servers = replicatedStorage6:WaitForChild("Servers")
		local requests7 = replicatedStorage6:WaitForChild("Requests")
		local showServers = requests7:WaitForChild("ShowServers")
		requests7:WaitForChild("StartMenu"):WaitForChild("PickSlot"):FireServer(p322)
		v1268 = nil

		local function f483(p323)
			local FindFirstChild3 = servers:FindFirstChild(p323)
			if not FindFirstChild3 then
				return
			end
			v1268 = {}
			local _ = next
			local v1282, v1283
			v1283, v1282 = FindFirstChild3:GetChildren()
			while true do
				local t797
				v1282, t797 = next(v1283, v1282)
				if v1282 == nil then
					break
				end
				if t797:IsA("Folder") then
					local numPlayers = t797:FindFirstChild("NumPlayers")
					if numPlayers and numPlayers:IsA("IntValue") then
						local t798 = { id = t797.Name, players = numPlayers.Value }
						v1268[#v1268 + 1] = t798
					end
				end
			end
		end

		local Connect3 = showServers.OnClientEvent:Connect(f483)
		repeat
			task.wait()
		until v1268
		Connect3:Disconnect()
		return (f475())
	end

	local teleportService = game:GetService("TeleportService")
	local runService6 = game:GetService("RunService")

	function t794.lobby()
		local v1284 = v1265.get("shslot")
		if not v1284 then
			return (error("No server hop slot set in PersistentData."))
		end
		f473("(%s) Waiting for filtered server data.", tostring(v1284))
		local stack12 = f482(v1284)
		if not (stack12 and #stack12 ~= 0) then
			return (error("No available servers found to hop to."))
		end
		local value13 = table.remove(stack12, 1)
		if not value13 then
			return (error("No available servers found to hop to."))
		end
		f473(
			"(%s) Found server with %d player(s) and placed handlers.",
			tostring(value13.id),
			value13.players
		)
		v1269 = value13
		teleportService.TeleportInitFailed:Connect(f480)
		runService6.PreRender:Connect(f479)
	end

	local t799 = {
		"DangerPvP",
		"Danger",
		"Knockdown",
		"Knocked",
		"Stun",
		"InCombat",
		"Combat",
		"Carried",
		"AutoParry"
	}

	local function f484()
		local effectReplicator14 = replicatedStorage6:FindFirstChild("EffectReplicator")
		if not effectReplicator14 then
			return
		end
		local t800, v1285
		v1285, t800 = pcall(p317, effectReplicator14)
		if not (v1285 and t800 and t800.Effects) then
			return
		end
		local t801 = {}
		for _, value14 in ipairs(t799) do
			t801[value14] = true
		end
		for _, value15 in pairs(t800.Effects) do
			if t801[value15.Class] then
				local v1286 = value15

				local function f485()
					v1286:Remove(true)
				end

				pcall(f485)
			end
		end
	end

	function t794.rlobby()
		f473("Returning to lobby.")
		local returnToMenu = replicatedStorage6:WaitForChild("Requests"):WaitForChild("ReturnToMenu")
		local playerGui2 = players10.LocalPlayer:WaitForChild("PlayerGui")
		while task.wait() do
			f484()
			returnToMenu:FireServer()
			local v1287 = playerGui2:FindFirstChild("ChoicePrompt")
			if v1287 then
				v1287 = v1287:FindFirstChild("Choice")
			end
			if v1287 then
				v1287:FireServer(true)
			end
		end
	end

	local v1288 = 4111023553

	function t794.hop(p324, p325)
		v1265.set("shslot", p324)
		f473("(%s, %s) Hopping to new server.", tostring(p324), tostring(p325))
		if p325 then
			local v1289 = f474()
			v1289[p324] = tick()
			v1265.set("sblacklist", v1289)
		end
		if game.PlaceId == v1288 then
			return (t794.lobby())
		end
		return (t794.rlobby())
	end

	return t794
