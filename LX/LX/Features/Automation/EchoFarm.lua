	local t851 = { voiding = false }
	local players14 = game:GetService("Players")
	local replicatedStorage8 = game:GetService("ReplicatedStorage")
	local runService7 = game:GetService("RunService")
	local teleportService2 = game:GetService("TeleportService")
	local virtualUser2 = game:GetService("VirtualUser")
	local EchoState = "EchoState"
	local LocalPlayer12 = players14.LocalPlayer
	local Configuration = p395("Utility/Configuration")
	local v1374 = p395("Utility/PersistentData")
	local v1375 = p395("Game/Wipe")
	local KeyHandling = p395("Game/KeyHandling")
	local v1377 = p395("Features/Game/Interactions")
	local t852 = {}
	shared.__EchoBlockedRemotes = t852

	local function f518()
		table.clear(t852)
		local v1378 = KeyHandling.getRemote("OfalhPpbjgpf")
		if v1378 then
			t852[v1378] = true
		end
	end

	f518()

	local function f519()
		f518()
	end

	LocalPlayer12.CharacterAdded:Connect(f519)
	local _vim = _vim
	if not _vim then
		_vim = Instance.new("VirtualInputManager")
	end
	local v1379 = _vim
	local v1380 = shared.__EchoState
	if not v1380 then
		v1380 = {
			running = false,
			voiding = false,
			shslot = nil,
			efdata = nil,
			wdata = nil,
			sblacklist = {},
			currentData = nil,
			currentServer = nil,
			lastRetry = nil,
			lastTween = nil,
			antiAfkConnection = nil,
			pushConnection = nil,
			pathfindConnection = nil,
			noclipConnection = nil,
			pushStage = "seek",
			pushLastStep = 0,
			preRenderConnection = nil,
			teleportFailedConnection = nil,
			cycleCount = 0
		}
	end
	v1380.running = false
	shared.__EchoState = v1380
	local t853 = {}
	local Character24 = LocalPlayer12.Character
	local f520, f521, f522, f523
	local humanoidRootPart15 = Character24
	local v1381, v1382, v1383, v1384, Connect4, f524, f525, v1385
	local v1386, f526, v1387, v1388, v1389
	if Character24 then
		f520 = nil
		f521 = nil
		f522 = nil
		f523 = nil
		humanoidRootPart15 = LocalPlayer12.Character:FindFirstChild("HumanoidRootPart")
		v1381 = nil
		v1382 = nil
		v1383 = nil
		v1384 = nil
		Connect4 = nil
		f524 = nil
		f525 = nil
		v1385 = nil
		v1386 = nil
		f526 = nil
		v1387 = nil
		v1388 = nil
		v1389 = nil
	end
	local t854 = {}
	t854.__index = t854

	v1381 = function()
		local _ = setmetatable
		local t855 = {
			_data = {}
		}
		return (setmetatable(t855, t854))
	end

	t854.new = v1381

	v1381 = function(p396, p397, p398, p399)
		local key64 = tostring(p397) .. "_" .. p398
		if not p396._data[key64] then
			local _data = p396._data
			local t856 = { instance = p397, property = p398, original = p397[p398] }
			_data[key64] = t856
		end
		if p399 then
			p397[p398] = p396._data[key64].original
		else
			p397[p398] = false
		end
	end

	t854.add = v1381

	v1381 = function(p400, p401, p402)
		local text3 = tostring(p401)
		local t857 = {}
		local v1390 = p400._data[text3 .. "_" .. p402]

		function t857.get()
			local v1391 = v1390 and v1390.original or true
			return v1391
		end

		return t857
	end

	t854.get = v1381
	local v1392 = t854.new()
	v1381 = {}
	v1382 = nil
	v1383 = nil
	v1384 = nil

	local function f527(p403)
		v1381 = {}
		if not p403 then
			return
		end
		for _, value18 in ipairs(p403:GetDescendants()) do
			if value18:IsA("BasePart") then
				v1381[#v1381 + 1] = value18
			end
		end
		v1382 = p403:FindFirstChild("ControllerManager")
		if v1382 then
			v1383 = v1382:FindFirstChild("AirController")
			v1384 = v1382:FindFirstChild("GroundController")
		end
	end

	f525 = function(p404)
		humanoidRootPart15 = p404:WaitForChild("HumanoidRootPart", 5)
		f527(p404)

		local function f528(p405)
			if p405:IsA("BasePart") then
				v1381[#v1381 + 1] = p405
			end
		end

		p404.DescendantAdded:Connect(f528)
	end

	Connect4 = LocalPlayer12.CharacterAdded:Connect(f525)
	f524 = LocalPlayer12.CharacterRemoving
	f525 = f524
	f524 = f524.Connect

	local function f529()
		humanoidRootPart15 = nil
		v1381 = {}
		v1382 = nil
		v1383 = nil
		v1384 = nil
		table.clear(v1392._data)
	end

	f524 = f524(f525, f529)
	f525 = f527
	f525(LocalPlayer12.Character)
	f525 = {}

	local function f530()
		for _, value19 in ipairs(f525) do
			local v1393 = value19

			local function f531()
				v1393:Destroy()
			end

			pcall(f531)
		end
		f525 = {}
	end

	local v1394 = v1380
	local v1395 = 8668476218
	local v1396 = 6473861193
	local v1397 = 4111023553

	local function f532()
		f530()
		local v1398 = Instance.new("ScreenGui")
		v1398.Name = "EchoFarmUI"
		v1398.ResetOnSpawn = false
		v1398.IgnoreGuiInset = true
		v1398.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		v1398.Parent = LocalPlayer12:WaitForChild("PlayerGui")
		table.insert(f525, v1398)
		local v1399 = Instance.new("Frame")
		v1399.Name = "EFShadow"
		v1399.Size = UDim2.new(0, 200, 0, 120)
		v1399.AnchorPoint = Vector2.new(1, 1)
		v1399.Position = UDim2.new(1, -10, 1, -10)
		v1399.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		v1399.BackgroundTransparency = 0.5
		v1399.BorderSizePixel = 0
		v1399.Parent = v1398
		local v1400 = Instance.new("UICorner")
		v1400.CornerRadius = UDim.new(0, 6)
		v1400.Parent = v1399
		local v1401 = Instance.new("Frame")
		v1401.Name = "EFFrame"
		v1401.Size = UDim2.new(0, 200, 0, 120)
		v1401.AnchorPoint = Vector2.new(1, 1)
		v1401.Position = UDim2.new(1, -12, 1, -12)
		v1401.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
		v1401.BackgroundTransparency = 0
		v1401.BorderSizePixel = 0
		v1401.ClipsDescendants = true
		v1401.Parent = v1398
		table.insert(f525, v1399)
		local v1402 = Instance.new("UICorner")
		v1402.CornerRadius = UDim.new(0, 6)
		v1402.Parent = v1401
		local v1403 = Instance.new("UIStroke")
		v1403.Color = Color3.fromRGB(255, 255, 255)
		v1403.Thickness = 1
		v1403.Transparency = 0.82
		v1403.Parent = v1401
		local v1404 = Instance.new("Frame")
		v1404.Size = UDim2.new(1, 0, 0, 2)
		v1404.Position = UDim2.new(0, 0, 0, 0)
		v1404.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		v1404.BackgroundTransparency = 0.6
		v1404.BorderSizePixel = 0
		v1404.Parent = v1401
		local v1405 = Instance.new("TextLabel")
		v1405.Size = UDim2.new(1, -12, 0, 26)
		v1405.Position = UDim2.new(0, 12, 0, 2)
		v1405.BackgroundTransparency = 1
		v1405.Text = "ECHO FARM"
		v1405.TextColor3 = Color3.fromRGB(255, 255, 255)
		v1405.TextSize = 11
		v1405.Font = Enum.Font.GothamBold
		v1405.TextXAlignment = Enum.TextXAlignment.Left
		v1405.Parent = v1401
		local v1406 = Instance.new("Frame")
		v1406.Size = UDim2.new(1, -24, 0, 1)
		v1406.Position = UDim2.new(0, 12, 0, 28)
		v1406.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		v1406.BackgroundTransparency = 0.88
		v1406.BorderSizePixel = 0
		v1406.Parent = v1401

		local function f533(p406, p407)
			local v1407 = Instance.new("TextLabel")
			v1407.Size = UDim2.new(1, -24, 0, 16)
			v1407.Position = UDim2.new(0, 12, 0, p406)
			v1407.BackgroundTransparency = 1
			p407 = p407 and Color3.fromRGB(120, 120, 120) or Color3.fromRGB(210, 210, 210)
			v1407.TextColor3 = p407
			v1407.TextSize = 10
			v1407.Font = Enum.Font.GothamMedium
			v1407.TextXAlignment = Enum.TextXAlignment.Left
			v1407.Parent = v1401
			return v1407
		end

		local v1408 = f533(33, false)
		local v1409 = f533(51, true)
		local v1410 = f533(69, true)
		local v1411 = true
		local v1412 = f533(87, v1411)
		v1411 = 0
		local v1413 = os.clock()

		local function f534()
			if not v1398.Parent then
				return
			end
			local v1414 = os.clock()
			if v1414 - v1411 < 0.2 then
				return
			end
			v1411 = v1414
			local efdata = v1394.efdata
			local slot
			if efdata then
				slot = efdata.slot
			else
				slot = efdata
			end
			slot = slot and tostring(efdata.slot) or "-"
			v1409.Text = "Slot: " .. slot
			v1410.Text = "Cycles: " .. tostring(v1394.cycleCount)
			local v1415 = math.floor(v1414 - v1413)
			v1412.Text = string.format(
				"Uptime: %dm %02ds",
				math.floor(v1415 / 60),
				v1415 % 60
			)
			local Idle = "Idle"
			if v1394.voiding then
				Idle = "[Void] Voiding Titus"
			elseif v1394.running then
				local efdata2 = v1394.efdata
				if efdata2 and not efdata2.wiped then
					Idle = "[Wipe] Wiping Slot"
				elseif efdata2 and efdata2.tkill then
					Idle = "[Ench] Enchanting"
				else
					Idle = game.PlaceId == v1395 and "[Fight] Fighting Titus" or
						(game.PlaceId == v1396 and "[Travel] Travelling to Titus" or
							(game.PlaceId == v1397 and "[Lobby] Lobby / Hopping" or "[Run] Running"))
				end
			end
			v1408.Text = "Stage: " .. Idle
		end

		local Connect5 = runService7.Heartbeat:Connect(f534)
		table.insert(f525, Connect5)
	end

	v1385 = nil
	local v1416 = v1380
	local v1417 = ""

	local function f535(p408)
		if p408 == v1385 then
			return
		end
		v1385 = p408

		local function f536()
			local v1418 = request
			if not v1418 then
				v1418 = syn
				if v1418 then
					v1418 = syn.request
				end
			end
			if not v1418 then
				v1418 = http_request
			end
			if not v1418 then
				v1418 = http
				if v1418 then
					v1418 = http.request
				end
			end
			if not v1418 then
				return
			end
			local t858 = {
				title = ".gg/palantirdw",
				color = 16777215,
				description = "**Larpantir X Echo Farm**\n" ..
					"**Cycles :** " ..
						tostring(v1416.cycleCount) ..
							"\n" .. "**Currently doing :** " .. tostring(p408)
			}
			local t859 = {
				text = ".gg/palantirdw • if you wish to buy the product open a ticket :)"
			}
			t858.footer = t859
			local _ = pcall
			local t860 = { Url = v1417, Method = "POST" }
			local t861 = { ["Content-Type"] = "application/json" }
			t860.Headers = t861
			local httpService4 = game:GetService("HttpService")
			local JSONEncode3 = httpService4.JSONEncode
			local t862 = {}
			local t863 = { t858 }
			t862.embeds = t863
			t860.Body = JSONEncode3(httpService4, t862)
			pcall(v1418, t860)
		end

		task.spawn(f536)
	end

	local v1419 = v1380

	local function f537()
		v1419.cycleCount = v1419.cycleCount + 1
		v1385 = nil
		f535("Wipe complete ✅")
	end

	shared.__EchoWebhook = f535
	shared.__EchoIncrementCycle = f537

	local function f538(...)
		warn(...)
	end

	local v1420 = v1380

	local function f539()
		local t864 = {
			running = v1420.running,
			voiding = v1420.voiding,
			shslot = v1420.shslot,
			efdata = v1420.efdata,
			wdata = v1420.wdata,
			sblacklist = v1420.sblacklist,
			cycleCount = v1420.cycleCount
		}
		return t864
	end

	local v1421 = "echostate.json"

	local function f540()
		local v1422 = f539()

		local function f541()
			teleportService2:SetTeleportSetting(EchoState, v1422)
		end

		pcall(f541)

		local function f542()
			local httpService5 = game:GetService("HttpService")
			writefile(v1421, httpService5:JSONEncode(v1422))
		end

		pcall(f542)
	end

	local v1423 = v1380

	local function f543()
		local t865 = nil

		local function f544()
			local GetTeleportSetting = teleportService2:GetTeleportSetting(EchoState)
			if typeof(GetTeleportSetting) == "table" then
				t865 = GetTeleportSetting
			end
		end

		pcall(f544)
		if not t865 then
			local function f545()
				if isfile and isfile(v1421) then
					local JSONDecode2 = game:GetService("HttpService"):JSONDecode(readfile(v1421))
					if typeof(JSONDecode2) == "table" and JSONDecode2.running then
						t865 = JSONDecode2
					end
				end
			end

			pcall(f545)
		end
		if typeof(t865) ~= "table" then
			return
		end
		if typeof(t865.efdata) == "table" then
			v1423.efdata = t865.efdata
		end
		if typeof(t865.wdata) == "table" then
			v1423.wdata = t865.wdata
		end
		if typeof(t865.shslot) == "string" then
			v1423.shslot = t865.shslot
		end
		if typeof(t865.sblacklist) == "table" then
			v1423.sblacklist = t865.sblacklist
		end
		if typeof(t865.cycleCount) == "number" then
			v1423.cycleCount = t865.cycleCount
		end
		v1423.running = false
	end

	local function f546()
		local function f547()
			if isfile and isfile(v1421) then
				deletefile(v1421)
			end
		end

		pcall(f547)
	end

	local function f548(p409)
		if p409 and p409 ~= "" then
			return p409
		end
		local GetAttribute10 = LocalPlayer12:GetAttribute("DataSlot")
		if GetAttribute10 and GetAttribute10 ~= "" then
			return GetAttribute10
		end
		local v1424 = os.clock()
		local GetAttribute11
		repeat
			task.wait()
			GetAttribute11 = LocalPlayer12:GetAttribute("DataSlot")
		until GetAttribute11 and GetAttribute11 ~= "" or 10 <= os.clock() - v1424
		if GetAttribute11 and GetAttribute11 ~= "" then
			return GetAttribute11
		end
		error("DataSlot is missing; cannot continue echo farm.")
	end

	local v1425 = v1380

	local function f549(p410)
		v1425.efdata = p410
		f540()
	end

	local v1426 = v1380

	local function f550()
		return v1426.efdata
	end

	local v1427 = v1380

	local function f551(p411)
		v1427.voiding = p411
		t851.voiding = p411

		local function f552()
			if Toggles and Toggles.PathfindBreaker then
				Toggles.PathfindBreaker:SetValue(p411)
			end
			if Toggles and Toggles.AggressiveMode then
				Toggles.AggressiveMode:SetValue(p411)
			end
		end

		pcall(f552)
	end

	local function f553()
		f551(false)
	end

	local v1428 = v1380

	local function f554()
		if v1428.antiAfkConnection then
			return
		end

		local function f555()
			local function f556()
				virtualUser2:CaptureController()
				virtualUser2:ClickButton2(Vector2.new(0, 0))
			end

			pcall(f556)
		end

		v1428.antiAfkConnection = LocalPlayer12.Idled:Connect(f555)
	end

	local v1429 = v1380

	local function f557()
		if v1429.antiAfkConnection then
			v1429.antiAfkConnection:Disconnect()
			v1429.antiAfkConnection = nil
		end
	end

	v1386 = nil
	local v1430 = v1380

	local function f558()
		if v1430.noclipConnection then
			return
		end

		local function f559()
			if not v1430.running then
				return
			end
			if not humanoidRootPart15 then
				return
			end
			if v1382 and v1383 and v1384 then
				if Configuration.expectToggleValue("Fly") then
					v1382.ActiveController = v1383
				else
					v1382.ActiveController = v1384
				end
			end
			local FindEffect4 = false
			if not v1386 then
				local effectReplicator15 = replicatedStorage8:FindFirstChild("EffectReplicator")
				if effectReplicator15 then
					local v1431, v1432
					v1432, v1431 = pcall(p395, effectReplicator15)
					if v1432 and v1431 then
						v1386 = v1431
					end
				end
			end
			if v1386 then
				FindEffect4 = v1386:FindEffect("Knocked")
				if FindEffect4 then
					FindEffect4 = Configuration.expectToggleValue("NoClipCollisionsKnocked")
				end
				if FindEffect4 then
					FindEffect4 = v1430.lastTween == nil
				end
			end
			for _, value20 in ipairs(v1381) do
				if value20.Parent then
					if FindEffect4 then
						v1392:add(value20, "CanCollide", true)
					elseif value20.CanCollide then
						value20.CanCollide = false
					end
				end
			end
		end

		v1430.noclipConnection = runService7.Heartbeat:Connect(f559)
	end

	local v1433 = v1380

	local function f560()
		if v1433.noclipConnection then
			v1433.noclipConnection:Disconnect()
			v1433.noclipConnection = nil
		end
	end

	f520 = function(p412)
		for key65, value21 in ipairs(t853) do
			if value21.id == p412 then
				return key65, value21
			end
		end
		return nil, nil
	end

	f522 = function(p413)
		local v1434 = f520(p413)
		if v1434 then
			table.remove(t853, v1434)
		end
	end

	local v1435 = v1380

	f521 = function(p414, p415, p416)
		local v1436, _
		_, v1436 = f520(p414)
		if v1436 then
			v1436.goal = p415
			v1436.stopWhenClose = p416
			v1436.reached = false
		else
			local _ = table.insert
			local t866 = { id = p414, goal = p415, stopWhenClose = p416, reached = false }
			table.insert(t853, 1, t866)
		end
		v1435.lastTween = p414
	end

	f523 = function(p417)
		local t867, _
		_, t867 = f520(p417)
		if not t867 then
			return
		end
		repeat
			task.wait()
		until t867.reached
	end

	local v1437 = v1380

	local function f561()
		local key66 = #t853 - -1
		while true do
			key66 = key66 + -1
			if not (1 <= key66) then
				break
			end
			local id = t853[key66].id
			if id and (id:match("^EF_") or id:match("^EchoFarm")) then
				table.remove(t853, key66)
			end
		end
		v1437.lastTween = nil
	end

	f526 = runService7.Heartbeat
	local v1438 = f526
	f526 = f526.Connect
	local v1439 = v1380

	local function f562(p418)
		local t868 = t853[#t853]
		if not t868 then
			if v1439.lastTween then
				v1439.lastTween = nil
			end
			return
		end
		local t869 = humanoidRootPart15
		if not t869 then
			return
		end
		local t870 = t868.goal
		if typeof(t870) == "Instance" then
			if not t870.Parent then
				f522(t868.id)
				return
			end
			t870 = t870.CFrame
		end
		local Magnitude8 = (t870.Position - t869.Position).Magnitude
		if Magnitude8 <= 0.01 then
			t868.reached = true
			if t868.stopWhenClose then
				f522(t868.id)
			end
			return
		end
		local v1440 = 195 * p418
		local Unit2 = (t870.Position - t869.Position).Unit
		local t871
		t871 = Magnitude8 <= v1440 and t870.Position or t869.Position + Unit2 * v1440
		local v1441 = Vector3.new(t871.X, t870.Position.Y, t871.Z)
		t869.CFrame = CFrame.new(v1441) * (t870 - t870.Position)
		if (t870.Position - v1441).Magnitude <= 1 then
			t868.reached = true
			if t868.stopWhenClose then
				f522(t868.id)
			end
		end
	end

	f526 = f526(v1438, f562)

	local function f563(p419)
		if not p419 then
			return nil
		end
		local v1442 = p419:FindFirstChild("HumanoidRootPart")
		if not v1442 then
			v1442 = p419:FindFirstChild("UpperTorso")
		end
		if not v1442 then
			v1442 = p419:FindFirstChild("Torso")
		end
		if not v1442 then
			v1442 = p419.PrimaryPart
		end
		return v1442
	end

	local function f564()
		local live5 = workspace:FindFirstChild("Live")
		if not live5 then
			return nil
		end
		local t872 = LocalPlayer12.Character
		if t872 then
			t872 = t872:FindFirstChild("HumanoidRootPart")
		end
		local v1443 = nil
		local huge2 = math.huge
		for _, value22 in ipairs(live5:GetChildren()) do
			if value22:IsA("Model") and not players14:GetPlayerFromCharacter(value22) then
				local FindFirstChildOfClass10 = value22:FindFirstChildOfClass("Humanoid")
				if FindFirstChildOfClass10 then
					local v1444 = string.lower(value22.Name)
					local _ = string.lower
					local DisplayName = FindFirstChildOfClass10.DisplayName
					if not DisplayName then
						DisplayName = ""
					end
					if v1444:match("titus") or string.lower(DisplayName):match("titus") then
						if not t872 then
							return value22
						end
						local t873 = f563(value22)
						if t873 then
							local Magnitude9 = (t873.Position - t872.Position).Magnitude
							if Magnitude9 < huge2 then
								v1443 = value22
								huge2 = Magnitude9
							end
						end
					end
				end
			end
		end
		return v1443
	end

	v1387 = nil
	v1388 = nil

	local function f565()
		if v1388 then
			v1388:Disconnect()
			v1388 = nil
		end
		v1387 = nil
	end

	local function f566()
		f565()
		local t874 = humanoidRootPart15
		if not t874 then
			return
		end
		v1387 = t874.Position.Y

		local function f567()
			if not v1387 then
				return
			end
			local t875 = humanoidRootPart15
			if not t875 then
				return
			end
			t875.CFrame = CFrame.new(t875.Position.X, v1387, t875.Position.Z) * (t875.CFrame - t875.CFrame.Position)
			t875.AssemblyLinearVelocity = Vector3.new(
				t875.AssemblyLinearVelocity.X,
				0,
				t875.AssemblyLinearVelocity.Z
			)
		end

		v1388 = runService7.Heartbeat:Connect(f567)
	end

	v1389 = false
	local v1445 = v1380

	local function f568()
		v1389 = false
		f565()
		if v1445.pushConnection then
			v1445.pushConnection:Disconnect()
			v1445.pushConnection = nil
		end
		if v1445.pathfindConnection then
			v1445.pathfindConnection:Disconnect()
			v1445.pathfindConnection = nil
		end

		local function f569()
			if Toggles and Toggles.PathfindBreaker then
				Toggles.PathfindBreaker:SetValue(false)
			end
			if Toggles and Toggles.AggressiveMode then
				Toggles.AggressiveMode:SetValue(false)
			end
		end

		pcall(f569)
		f522("EF_TitusPushTween")
	end

	local v1446 = v1380

	local function f570(...)
		local v1447 = nil
		if v1389 then
			return
		end

		local function f571()
			if Toggles and Toggles.PathfindBreaker then
				Toggles.PathfindBreaker:SetValue(true)
			end
		end

		pcall(f571)
		v1389 = true
		f558()

		local function f572()
			local Character25 = LocalPlayer12.Character
			local v1448
			if Character25 then
				v1448 = Character25:FindFirstChild("CharacterHandler")
			else
				v1448 = Character25
			end
			if v1448 then
				v1448 = Character25.CharacterHandler:FindFirstChild("Requests")
			end
			if v1448 then
				v1448 = Character25.CharacterHandler.Requests:FindFirstChild("DrawWeapon")
			end
			if v1448 then
				v1448:FireServer(true)
			end
		end

		pcall(f572)
		task.wait(0.3)

		local function f573()
			local v1449 = findBestEnchantWeapon()
			if v1449 then
				equipToolRetry(v1449, 3)
			end
		end

		pcall(f573)
		local v1450 = Instance.new("VirtualInputManager")
		local v1451 = table.create(4)
		v1447 = Enum.KeyCode.W
		local v1452 = Enum.KeyCode.A
		local v1453 = Enum.KeyCode.S
		local v1454 = Enum.KeyCode.D
		v1451[1] = v1447
		v1451[2] = v1452
		v1451[3] = v1453
		v1451[4] = v1454
		v1447 = 1

		local function f574()
			while v1389 and v1446.running and v1446.voiding do
				local v1455 = v1451[v1447]
				v1450:SendKeyEvent(true, v1455, false, game)
				task.wait()
				v1450:SendKeyEvent(false, v1455, false, game)
				v1447 = v1447 % #v1451 + 1
				task.wait()
			end
			for _, value23 in ipairs(v1451) do
				local v1456 = value23

				local function f575()
					v1450:SendKeyEvent(false, v1456, false, game)
				end

				pcall(f575)
			end
		end

		task.spawn(f574)

		local function f576()
			local v1457 = 0
			local v1458 = 0
			local v1459 = 0
			while v1389 and v1446.running do
				local t876 = f564()
				if t876 then
					t876 = f563(t876)
				end
				if not (t876 and t876.Parent) then
					break
				end
				v1457 = v1457 + math.rad(60)
				v1458 = v1458 + math.rad(30)
				v1459 = v1459 + math.rad(45)
				f521(
					"EF_TitusPushTween",
					t876.CFrame * CFrame.new(0, -1, 0) * CFrame.Angles(v1458, v1457, v1459),
					false
				)
				local v1460 = t876

				local function f577()
					v1460.AssemblyLinearVelocity = Vector3.new(0, -9999, 0)
				end

				pcall(f577)
				task.wait()
			end
			f522("EF_TitusPushTween")
			v1389 = false
			if v1446.running then
				f521(
					"EF_PostKillTween",
					CFrame.new(
						-2150.41064,
						281.938477,
						1214.84106,
						-0.666367292,
						-0.00133556128,
						-0.745622456,
						-0.000789357,
						0.999999106,
						-0.00108574843,
						0.745623231,
						-0.000134944916,
						-0.666367769
					),
					true
				)
				f523("EF_PostKillTween")
				local t877 = nil
				local v1461 = os.clock()
				while os.clock() < v1461 + 8 do
					task.wait(0.15)
					local t878 = humanoidRootPart15
					if t878 then
						local v1462 = nil
						local huge3 = math.huge
						for _, value24 in ipairs(workspace:GetDescendants()) do
							if value24:IsA("ProximityPrompt") and
								value24.Name == "InteractPrompt" then
								local Parent2 = value24.Parent
								if Parent2 and Parent2:IsA("BasePart") then
									local Magnitude10 = (Parent2.Position - t878.Position).Magnitude
									if Magnitude10 < huge3 then
										v1462 = Parent2
										huge3 = Magnitude10
									end
								end
							end
						end
						if v1462 then
							t877 = v1462
							break
						end
					end
				end
				task.wait(5)
				f560()
				f553()
				if not t877 then
					local t879 = humanoidRootPart15
					if t879 then
						t877 = nil
						local huge4 = math.huge
						for _, value25 in ipairs(workspace:GetDescendants()) do
							if value25:IsA("ProximityPrompt") and
								value25.Name == "InteractPrompt" then
								local Parent3 = value25.Parent
								if Parent3 and Parent3:IsA("BasePart") then
									local Magnitude11 = (Parent3.Position - t879.Position).Magnitude
									if Magnitude11 < huge4 then
										t877 = Parent3
										huge4 = Magnitude11
									end
								end
							end
						end
					end
				end
				if t877 then
					local t880 = humanoidRootPart15
					t880 = t880 and (t880.Position - t877.Position).Magnitude or math.huge
					if 10 < t880 then
						f521(
							"EF_ChestSpawnTween",
							t877:GetPivot() * CFrame.new(0, 5, 0),
							true
						)
						f523("EF_ChestSpawnTween")
					end
				end
				f566()
			end
		end

		task.spawn(f576)
	end

	local function f578()
		local v1463 = LocalPlayer12.Character
		if not v1463 then
			v1463 = LocalPlayer12.CharacterAdded:Wait()
		end
		return v1463
	end

	local function f579()
		return (f578():WaitForChild("HumanoidRootPart"))
	end

	local function f580(p420, p421)
		local v1464
		v1464 = (f579().Position - p420).Magnitude <= p421
		return v1464
	end

	local function f581(p422, p423)
		for _, value26 in ipairs(players14:GetPlayers()) do
			if value26 ~= LocalPlayer12 then
				local t881 = value26.Character
				if t881 then
					t881 = t881:FindFirstChild("HumanoidRootPart")
				end
				if t881 and (t881.Position - p422).Magnitude <= p423 then
					return true
				end
			end
		end
		return false
	end

	local function f582(p424, p425)
		local Character26 = LocalPlayer12.Character
		if p425 and Character26 then
			for _, value27 in ipairs(Character26:GetChildren()) do
				if value27:IsA("Tool") and value27.Name == p424 then
					return value27
				end
			end
			return nil
		end
		local FindFirstChildOfClass11 = LocalPlayer12:FindFirstChildOfClass("Backpack")
		if FindFirstChildOfClass11 then
			for _, value28 in ipairs(FindFirstChildOfClass11:GetChildren()) do
				if value28:IsA("Tool") and value28.Name == p424 then
					return value28
				end
			end
		end
		if Character26 then
			for _, value29 in ipairs(Character26:GetChildren()) do
				if value29:IsA("Tool") and value29.Name == p424 then
					return value29
				end
			end
		end
		return nil
	end

	local function f583(p426)
		local FindFirstChildOfClass12 = LocalPlayer12:FindFirstChildOfClass("Backpack")

		local function f584(p427)
			if not p427 then
				return nil
			end
			for _, value30 in ipairs(p427:GetChildren()) do
				if value30:IsA("Tool") then
					if value30.Name == p426 then
						return value30
					end
					local GetAttribute12 = value30:GetAttribute("RichStats")
					if typeof(GetAttribute12) == "string" and GetAttribute12:match(p426) then
						return value30
					end
				end
			end
			return nil
		end

		local v1465 = f584(LocalPlayer12.Character)
		if not v1465 then
			v1465 = f584(FindFirstChildOfClass12)
		end
		return v1465
	end

	local function f585()
		local items9 = { "Silversix", "Silver" }
		for _, value31 in ipairs(items9) do
			local v1466 = f583(value31)
			if v1466 then
				return v1466
			end
		end
		return nil
	end

	local function f586(p428, p429)
		local FindFirstChildOfClass13 = f578():FindFirstChildOfClass("Humanoid")
		if not (FindFirstChildOfClass13 and p428) then
			return false
		end
		for _ = 1, p429 do
			FindFirstChildOfClass13:UnequipTools()
			task.wait(0.1)
			FindFirstChildOfClass13:EquipTool(p428)
			task.wait(0.12)
			if p428.Parent == f578() then
				return true
			end
		end
		return false
	end

	local function f587(p430, p431)
		local thrown3 = workspace:FindFirstChild("Thrown")
		if not thrown3 then
			return nil
		end
		local v1467 = nil
		local huge5 = math.huge
		for _, value32 in ipairs(thrown3:GetChildren()) do
			if value32:IsA("Model") and value32:FindFirstChild("InteractPrompt", true) then
				local Magnitude12 = (value32:GetPivot().Position - p430).Magnitude
				if Magnitude12 <= p431 and Magnitude12 < huge5 then
					v1467 = value32
					huge5 = Magnitude12
				end
			end
		end
		return v1467
	end

	local function f588(p432, p433)
		local function f589()
			p432:FireServer(p433)
		end

		pcall(f589)
	end

	local v1468 = 4111023553

	local function f590()
		local returnToMenu2 = replicatedStorage8:WaitForChild("Requests"):WaitForChild("ReturnToMenu")
		local playerGui4 = LocalPlayer12:WaitForChild("PlayerGui")
		while task.wait() do
			returnToMenu2:FireServer()
			local v1469 = playerGui4:FindFirstChild("ChoicePrompt")
			if v1469 then
				v1469 = v1469:FindFirstChild("Choice")
			end
			if v1469 then
				v1469:FireServer(true)
			end
			if game.PlaceId == v1468 then
				return
			end
		end
	end

	local v1470 = v1380

	local function f591()
		for key67, value33 in pairs(v1470.sblacklist) do
			if 300 <= tick() - value33 then
				v1470.sblacklist[key67] = nil
			end
		end
		return v1470.sblacklist
	end

	local v1471 = v1380

	local function f592()
		local t882 = f591()
		local stack14 = {}
		local _ = ipairs
		local items10 = v1471.currentData
		if not items10 then
			items10 = {}
		end
		for _, value34 in ipairs(items10) do
			if not t882[value34.id] then
				table.insert(stack14, value34)
			end
		end

		local function f593(p434, p435)
			local v1472
			v1472 = p434.players < p435.players
			return v1472
		end

		table.sort(stack14, f593)
		return stack14
	end

	local v1473 = v1380

	local function f594(p436)
		if not p436 then
			return
		end
		v1473.sblacklist[p436] = tick()
	end

	local v1474 = v1380

	local function f595()
		if v1474.preRenderConnection then
			v1474.preRenderConnection:Disconnect()
			v1474.preRenderConnection = nil
		end
		if v1474.teleportFailedConnection then
			v1474.teleportFailedConnection:Disconnect()
			v1474.teleportFailedConnection = nil
		end
	end

	local v1475 = v1380

	local function f596()
		f594(v1475.currentServer.id)
		local stack15 = f592()
		if #stack15 == 0 then
			error("No available servers found to hop to.")
		end
		v1475.currentServer = table.remove(stack15, 1)
		v1475.serverHopStart = os.clock()
		v1475.lastRetry = nil
	end

	local v1476 = v1380
	local v1477 = 8

	local function f597()
		if not v1476.currentServer then
			return
		end
		if v1476.serverHopStart and v1477 < os.clock() - v1476.serverHopStart then
			f596()
			return
		end
		if v1476.lastRetry and os.clock() - v1476.lastRetry <= 1 then
			return
		end
		local v1478 = replicatedStorage8:FindFirstChild("Requests")
		if v1478 then
			v1478 = v1478:FindFirstChild("StartMenu")
		end
		if v1478 then
			v1478 = v1478:FindFirstChild("PickServer")
		end
		if not v1478 then
			return
		end
		if not v1476.serverHopStart then
			v1476.serverHopStart = os.clock()
		end
		v1476.lastRetry = os.clock()
		v1478:FireServer(v1476.currentServer.id)
	end

	local v1479 = v1380

	local function f598()
		if not v1479.currentServer then
			return
		end
		f596()
	end

	local v1480 = v1380

	local function f599(p437)
		local servers2 = replicatedStorage8:WaitForChild("Servers")
		local requests9 = replicatedStorage8:WaitForChild("Requests")
		local showServers2 = requests9:WaitForChild("ShowServers")
		local pickSlot = requests9:WaitForChild("StartMenu"):WaitForChild("PickSlot")
		v1480.currentData = nil

		local function f600(p438)
			local FindFirstChild4 = servers2:FindFirstChild(p438)
			if not FindFirstChild4 then
				return
			end
			v1480.currentData = {}
			for _, value35 in ipairs(FindFirstChild4:GetChildren()) do
				if value35:IsA("Folder") then
					local numPlayers2 = value35:FindFirstChild("NumPlayers")
					if numPlayers2 and numPlayers2:IsA("IntValue") then
						local _ = table.insert
						local currentData = v1480.currentData
						local t883 = { id = value35.Name, players = numPlayers2.Value }
						table.insert(currentData, t883)
					end
				end
			end
		end

		local Connect6 = showServers2.OnClientEvent:Connect(f600)
		pickSlot:FireServer(p437)
		repeat
			task.wait()
		until v1480.currentData ~= nil
		Connect6:Disconnect()
		return (f592())
	end

	local v1481 = v1380

	local function f601(p439)
		local stack16 = f599(p439)
		if #stack16 == 0 then
			error("No available servers found to hop to.")
		end
		v1481.currentServer = table.remove(stack16, 1)
		v1481.lastRetry = nil
		v1481.serverHopStart = nil
		f595()
		v1481.teleportFailedConnection = teleportService2.TeleportInitFailed:Connect(f598)
		v1481.preRenderConnection = runService7.PreRender:Connect(f597)
	end

	local v1482 = v1380
	local v1483 = 4111023553

	local function f602(p440, p441)
		local v1484 = f548(p440)
		v1482.shslot = v1484
		f540()
		f535("Server hopping (slot: " ..
			tostring(v1484) .. ", blacklisted: " .. tostring(p441) .. ")")
		if p441 then
			f594(game.JobId)
		end
		if game.PlaceId == v1483 then
			f601(v1484)
			return
		end
		f590()
	end

	local v1485 = v1380

	local function f603(p442)
		local t884 = { slot = f548(p442) }
		local t885 = { "Battleaxe" }
		t884.weapons = t885
		v1485.wdata = t884
		f540()
		v1374.set("wdata", v1485.wdata)
		v1375.lobby()
	end

	local v1486 = v1380
	local v1487 = 4111023553

	local function f604(p443)
		local t886 = { slot = f548(p443) }
		local t887 = { "Battleaxe" }
		t886.weapons = t887
		v1486.wdata = t886
		v1486.shslot = nil
		f540()
		v1374.set("wdata", v1486.wdata)
		while true do
			local function f605()
				game:GetService("TeleportService"):Teleport(v1487)
			end

			pcall(f605)
			task.wait(3)
		end
	end

	function t851.ccreation()
		local requests10 = replicatedStorage8:WaitForChild("Requests")
		local characterCreator = requests10:WaitForChild("CharacterCreator")
		if not characterCreator:WaitForChild("PickSpawn"):InvokeServer("Merit") then
			error("Could not pick Merit spawn.")
		end
		requests10:WaitForChild("ToggleMetaModifier"):FireServer("All")
		task.wait(1)
		local t888 = { "OneBit" }
		game:GetService("ReplicatedStorage"):WaitForChild("Requests"):WaitForChild("ToggleMetaModifier"):FireServer(unpack(t888))
		task.wait(0.2)
		characterCreator:WaitForChild("RerollAttributes"):InvokeServer()
		task.wait(0.2)
		if not characterCreator:WaitForChild("ChangeWeapon"):InvokeServer("Silversix") then
			error("Could not switch to Silversix.")
		end
		local finishCreation = characterCreator:WaitForChild("FinishCreation")
		local playerGui5 = LocalPlayer12:WaitForChild("PlayerGui")
		repeat
			local v1488 = playerGui5:FindFirstChild("ChoicePrompt")
			if v1488 then
				v1488 = v1488:FindFirstChild("Choice")
			end
			if v1488 then
				v1488:FireServer(true)
			end
			task.wait()
		until finishCreation:InvokeServer()
	end

	local v1489 = v1380

	function t851.titus()
		local t889 = f550()
		if not t889 then
			error("EchoFarm data is not set.")
		end
		f558()
		local t890 = CFrame.new(-7518.7, 4825.71, 3483.19)
		local v1490 = CFrame.new(-6877.09, 4825.71, 2829.91)
		local v1491 = CFrame.new(-6877.5, 329.94, 2829.21)
		if not f580(
			Vector3.new(t890.Position.X, f579().Position.Y, t890.Position.Z),
			100
		) then
			f579().CFrame = t890
			task.wait(0.1)
		end
		f521("EF_TweenToGate_1", v1490, false)
		f523("EF_TweenToGate_1")
		f522("EF_TweenToGate_1")
		task.wait(0.1)
		f579().CFrame = v1491
		local meritEntry = workspace:WaitForChild("Map"):WaitForChild("MeritEntry")
		local FindFirstChildWhichIsA3 = meritEntry:FindFirstChildWhichIsA("ProximityPrompt")
		if not FindFirstChildWhichIsA3 then
			error("MeritEntry prompt missing.")
		end
		if not f580(meritEntry.Position, 50) then
			f579().CFrame = CFrame.new(meritEntry.Position) + Vector3.new(0, 3, 0)
			task.wait(0.2)
		end
		if f581(meritEntry.Position, 100) then
			f602(t889.slot, true)
			return
		end
		while v1489.running and task.wait() do
			fireproximityprompt(FindFirstChildWhichIsA3)
		end
	end

	local v1492 = v1380

	function t851.wfc()
		local t891 = f550()
		if not t891 then
			error("EchoFarm data is not set.")
		end
		local v1493 = os.clock()
		while v1492.running and task.wait() do
			if 60 <= os.clock() - v1493 then
				f568()
				f553()
				f602(t891.slot, false)
				return nil
			end
			local v1494 = f587(f579().Position, 300)
			if v1494 then
				return v1494
			end
		end
		return nil
	end

	local v1495 = v1380

	function t851.wcp(p444)
		local playerGui6 = LocalPlayer12:WaitForChild("PlayerGui")
		local interactPrompt3 = p444:FindFirstChild("InteractPrompt", true)
		if not interactPrompt3 then
			return nil
		end
		while v1495.running and task.wait() do
			fireproximityprompt(interactPrompt3)
			local choicePrompt2 = playerGui6:FindFirstChild("ChoicePrompt")
			if choicePrompt2 then
				return choicePrompt2
			end
		end
		return nil
	end

	local v1496 = v1380

	function t851.ktitus(...)
		local interactPrompt4 = nil
		local t892 = f550()
		if not t892 then
			error("EchoFarm data is not set.")
		end
		f560()
		local v1497 = os.clock()
		repeat
			task.wait()
		until not (f564() == nil and not (v1497 + 30 < os.clock()))
		f561()
		f535("Pushing Titus")
		f551(true)
		f570()
		if 1 < #players14:GetPlayers() then
			f568()
			f553()
			f602(t892.slot, false)
			return
		end
		local v1498 = os.clock()
		local choicePrompt3
		while true do
			task.wait()
			if 60 <= os.clock() - v1498 then
				break
			end
			if not (v1387 == nil and v1496.running) then
				if not v1496.running then
					return
				end
				f535("Titus defeated — waiting for chest")
				local playerGui7 = LocalPlayer12:WaitForChild("PlayerGui")
				local v1499 = os.clock()
				local v1500 = nil
				while v1496.running and not v1500 do
					task.wait()
					if 60 <= os.clock() - v1499 then
						f568()
						f553()
						f565()
						f602(t892.slot, false)
						return
					end
					local v1501 = f587(f579().Position, 9999)
					if v1501 then
						local GetPivot2 = v1501:GetPivot()
						local t893 = humanoidRootPart15
						t893 = t893 and (t893.Position - GetPivot2.Position).Magnitude or math.huge
						if 10 < t893 then
							f535("Chest spawned — tweening to it")
							f565()
							f521("EF_ChestApproach", GetPivot2 * CFrame.new(0, 5, 0), true)
							f523("EF_ChestApproach")
							f566()
						end
						interactPrompt4 = v1501:FindFirstChild("InteractPrompt", true)
						if interactPrompt4 then
							fireproximityprompt(interactPrompt4, 8)
							if playerGui7:WaitForChild("ChoicePrompt", 1) then
								v1501:SetAttribute("DisallowedGetClosestTarget", true)
								f535("Chest opened — picking loot")
								v1500 = v1501
							end
						end
					end
				end
				local t894 = playerGui7:WaitForChild("ChoicePrompt", 10)
				local f606 = 10
				local f607 = interactPrompt4
				if t894 then
					local choice = t894:FindFirstChild("Choice")
					local ChoiceFrame = "ChoiceFrame"
					local v1502 = t894:FindFirstChild(ChoiceFrame)
					if v1502 then
						t894 = t894.ChoiceFrame
						v1502 = t894:FindFirstChild("Options")
					end
					f606 = t894
					f607 = ChoiceFrame
					if choice then
						f606 = t894
						f607 = ChoiceFrame
						if v1502 then
							local v1503, v1504, f608
							f608, v1504, v1503 = ipairs(v1502:GetChildren())
							f606 = false
							f607 = false
							while true do
								local v1505
								v1503, v1505 = f608(v1504, v1503)
								if v1503 == nil then
									break
								end
								if v1505:IsA("TextButton") then
									local title = v1505:FindFirstChild("Title")
									if title then
										local v1506 = title
										local v1507 = v1505

										local function f609()
											if v1506.Text:match("Enchant") and not f606 then
												f606 = true
												choice:FireServer(v1507.Name)
												task.wait(1)
											elseif v1506.Text:match("Idol") and not f607 then
												f607 = true
												choice:FireServer(v1507.Name)
												task.wait(1)
											end
										end

										pcall(f609)
									end
								end
							end
							local wait3 = task.wait
							wait3(3)

							local function f610()
								choice:FireServer("EXIT")
							end

							pcall(f610)  -- FIX: task.wait expects a number
						end
					end
				end
				local t895 = humanoidRootPart15
				if t895 then
					local new6 = CFrame.new
					f606 = t895.Position.X
					f607 = t895.Position.Y + 8000
					t895.CFrame = new6(f606, f607, t895.Position.Z)
				end
				f606 = 0.1
				task.wait(f606)
				f566()
				f565()
				f568()
				f553()

				local function f611(p445)
					local FindFirstChildOfClass14 = LocalPlayer12:FindFirstChildOfClass("Backpack")
					if FindFirstChildOfClass14 then
						for _, value36 in ipairs(FindFirstChildOfClass14:GetChildren()) do
							if value36:IsA("Tool") and p445(value36.Name) then
								return value36
							end
						end
					end
					local Character27 = LocalPlayer12.Character
					if Character27 then
						for _, value37 in ipairs(Character27:GetChildren()) do
							if value37:IsA("Tool") and p445(value37.Name) then
								return value37
							end
						end
					end
					return nil
				end

				f606 = f611

				f607 = function(p446)
					local v1508
					v1508 = p446 == "Stone Enchant Stone"
					if not v1508 then
						v1508 = p446 == "Storm Enchant Stone"
					end
					return v1508
				end

				f606 = f606(f607)
				f607 = f611

				local function f612(p447)
					local v1509
					v1509 = p447 == "Idol of Yun'Shul"
					return v1509
				end

				f607 = f607(f612)
				if f606 then
					local function f613()
						game:GetService("ReplicatedStorage"):WaitForChild("Requests"):WaitForChild("Unequip"):InvokeServer("Offhand Weapon")
					end

					pcall(f613)
					task.wait(0.5)

					local function f614(p448)
						local v1510
						v1510 = p448:lower():sub(1, 9) == "silversix"
						return v1510
					end

					local v1511 = f611(f614)
					if v1511 then
						v1377.utool(v1511, "Main Weapon")
						task.wait(0.5)
					end
					v1377.utool(f606, true)
					task.wait(0.5)
				end
				if f607 then
					v1377.etool(f607)
					local playerGui8 = LocalPlayer12:WaitForChild("PlayerGui")
					local v1512 = os.clock()
					repeat
						f607:Activate()
						task.wait()
						choicePrompt3 = playerGui8:FindFirstChild("ChoicePrompt")
					until choicePrompt3 or v1512 + 3 < os.clock()
					if choicePrompt3 then
						local choice2 = choicePrompt3:FindFirstChild("Choice")
						local v1513 = choicePrompt3:FindFirstChild("ChoiceFrame")
						if v1513 then
							v1513 = choicePrompt3.ChoiceFrame:FindFirstChild("Options")
						end
						if choice2 and v1513 then
							for _, value38 in ipairs(v1513:GetChildren()) do
								if value38:IsA("TextButton") and value38.Name ~= "Cancel" and
									value38.Name ~= "[Cancel]" then
									choice2:FireServer(value38.Name)
									task.wait(0.5)
								end
							end
						end
					end
					task.wait(0.5)
				end
				task.wait(3)
				f535("Wiping slot")
				f604(t892.slot)
				return
			end
		end
		f568()
		f553()
		f602(t892.slot, false)
	end

	function t851.cend()
		local t896 = f550()
		if not t896 then
			error("EchoFarm data is not set.")
		end
		t896.tkill = false
		f549(t896)
		f535("Wiping slot")
		f604(t896.slot)
	end

	function t851.tkilled()
		local t897 = f550()
		if not t897 then
			error("EchoFarm data is not set.")
		end
		f521("EchoFarm_TitusKilledAirTween", CFrame.new(-6877.5, 4825.94, 2829.21), false)
		f523("EchoFarm_TitusKilledAirTween")
		local v1514 = f585()
		if not v1514 then
			f538("No Silversix found to enchant.")
			f602(t897.slot, false)
			return
		end
		f586(v1514, 3)
		task.wait(0.12)
		f586(v1514, 3)
		v1514:Activate()
		local v1515 = f582("Enchant Stone", false)
		if v1515 then
			f586(v1515, 3)
			task.wait(0.12)
			f586(v1515, 2)
			v1515:Activate()
		end
		f586(v1514, 3)
		repeat
			task.wait()
			local _ = tostring
			local GetAttribute13 = v1514:GetAttribute("RichStats")
			if not GetAttribute13 then
				GetAttribute13 = ""
			end
		until tostring(GetAttribute13):match("Enchant")
		local v1516 = f582("Idol", false)
		if v1516 then
			f586(v1516, 2)
			v1516:Activate()
		end
		t851.cend()
	end

	local v1517 = v1380
	local v1518 = 8668476218
	local v1519 = 4111023553
	local v1520 = 6473861193

	function t851.start()
		warn("[EF] start PlaceId=" .. tostring(game.PlaceId))
		f543()
		local t898 = f550()
		local warn3 = warn
		local _ = tostring
		local v1521
		v1521 = not (t898 == nil)
		warn("[EF] start data=" ..
			tostring(v1521) .. " state.running=" .. tostring(v1517.running))
		local f615 = warn3
		if not t898 then
			local PlaceId2 = game.PlaceId
			local f616 = v1518
			f615 = PlaceId2
			if PlaceId2 == f616 then
				f615 = nil
				f615 = pcall

				local function f617()
					f615 = f548(nil)
				end

				f616(f617)
				t898 = { tkill = false, wiped = true, slot = f615 }
				f549(t898)
			end
		end
		if not t898 then
			f615 = game.PlaceId
			if f615 == v1519 and v1517.wdata and v1517.wdata.slot then
				f615 = warn
				f615("[EF] start: no efdata but wdata present — going to wipeLobby slot=" ..
					tostring(v1517.wdata.slot))
				v1517.running = true
				f615 = f540
				f615()
				f615 = f554
				f615()
				f615 = task.spawn
				f615(f603, v1517.wdata.slot)
				return
			end
		end
		local t899 = t898
		if not t898 then
			f615 = error
			f615("EchoFarm data is not set.")
			t899 = t898
		end
		f615 = pcall

		local function f618()
			t899.slot = f548(t899.slot)
			f549(t899)
		end

		f615(f618)
		f615 = warn
		f615("[EF] start slot=" ..
			tostring(t899.slot) .. " wiped=" .. tostring(t899.wiped))
		f615 = v1517.running
		if f615 then
			return
		end
		v1517.running = true
		f615 = f540
		f615()
		f615 = f554
		f615()
		f615 = f532
		f615()
		f615 = warn
		local _ = tostring
		local v1522
		v1522 = not (v1517.wdata == nil)
		f615("[EF] start: UI up. wdata=" ..
			tostring(v1522) .. " shslot=" .. tostring(v1517.shslot))
		f615 = game.PlaceId
		if f615 == v1519 and v1517.shslot then
			f615 = warn
			f615("[EF] start: -> lobbyHop slot=" .. tostring(v1517.shslot))
			f615 = task.spawn
			f615(f601, v1517.shslot)
			return
		end
		f615 = game.PlaceId
		if f615 == v1519 and v1517.wdata and v1517.wdata.slot then
			f615 = warn
			f615("[EF] start: -> wipeLobby slot=" .. tostring(v1517.wdata.slot))
			f615 = task.spawn
			f615(f603, v1517.wdata.slot)
			return
		end
		f615 = game.PlaceId
		if f615 == v1519 and t899.wiped then
			f615 = warn
			f615("[EF] start: -> wipeLobby fallback slot=" .. tostring(t899.slot))
			f615 = task.spawn
			f615(f603, t899.slot)
			return
		end
		f615 = LocalPlayer12:GetAttribute("GameLoaded")
		if f615 == "CharacterCreation" then
			t899.wiped = true
			f615 = f549
			f615(t899)
		end
		f615 = game.PlaceId
		if f615 == v1518 then
			t899.wiped = true
			f615 = f549
			f615(t899)
			f615 = task.spawn
			f615(t851.ktitus)
			return
		end
		f615 = t899.wiped
		if not f615 then
			f615 = game.PlaceId
			if f615 == v1519 then
				f615 = task.spawn
				f615(f601, t899.slot)
			else
				f615 = task.spawn
				f615(f604, t899.slot)
			end
			return
		end
		f615 = LocalPlayer12:GetAttribute("GameLoaded")
		if f615 == "CharacterCreation" then
			f615 = task.spawn
			f615(t851.ccreation)
			return
		end
		f615 = game.PlaceId
		if f615 == v1520 and not t899.tkill then
			f615 = task.spawn
			f615(t851.titus)
			return
		end
		f615 = game.PlaceId
		if not (f615 == v1520 and t899.tkill) then
			return
		end
		f615 = task.spawn
		f615(t851.tkilled)
	end

	local v1523 = v1380
	local v1524 = 4111023553

	function t851.invoke()
		f543()
		local _ = warn
		local text4 = tostring(v1523.running)
		local _ = tostring
		local v1525
		v1525 = not (v1523.efdata == nil)
		local text5 = tostring(v1525)
		local _ = tostring
		local v1526
		v1526 = not (v1523.wdata == nil)
		warn("[EF] state after load: running=" ..
			text4 ..
				" efdata=" ..
					text5 ..
						" wdata=" .. tostring(v1526) .. " shslot=" .. tostring(v1523.shslot))
		if not v1523.wdata then
			local t900 = v1374.get("wdata")
			if typeof(t900) == "table" then
				v1523.wdata = t900
				warn("[EF] invoke: wdata recovered from PersistentData slot=" .. tostring(t900.slot))
			end
		end
		if game.PlaceId == v1524 and not v1523.efdata and not (v1523.wdata or v1523.shslot) then
			warn("[EF] invoke: lobby with no state, skipping.")
			return
		end
		local t901 = f550()
		warn("[EF] existing type=" .. typeof(t901))
		local v1527 = typeof(t901)
		local v1528 = v1527
		if v1527 == "table" then
			local function f619()
				t901.slot = f548(t901.slot)
			end

			pcall(f619)
			warn("[EF] existing slot=" ..
				tostring(t901.slot) ..
					" wiped=" .. tostring(t901.wiped) .. " tkill=" .. tostring(t901.tkill))
			f549(t901)
			t851.start()
			return
		end
		v1528 = nil

		local function f620()
			v1528 = f548(nil)
		end

		pcall(f620)
		warn("[EF] fresh slot=" .. tostring(v1528))
		local t902 = { tkill = false, wiped = false, slot = v1528 }
		f549(t902)
		t851.start()
	end

	local v1529 = v1380

	function t851.stop()
		if not v1529.running then
			return
		end
		v1529.running = false
		f530()
		f549(nil)
		v1529.shslot = nil
		v1529.wdata = nil
		v1529.currentServer = nil
		v1529.currentData = nil
		f557()
		f553()
		f560()
		f568()
		f595()
		f546()
		f540()
		local key68 = #t853 - -1
		while true do
			key68 = key68 + -1
			if not (1 <= key68) then
				break
			end
			local t903 = t853[key68]
			if t903.id:match("EF") or t903.id:match("EchoFarm") then
				table.remove(t853, key68)
			end
		end
	end

	function t851.serverHop(GetAttribute14, p449)
		local f621 = f602
		if not GetAttribute14 then
			GetAttribute14 = LocalPlayer12:GetAttribute("DataSlot")
		end
		local v1530
		v1530 = p449 == true
		f621(GetAttribute14, v1530)
	end

	function t851.wipe(GetAttribute15)
		local f622 = f604
		if not GetAttribute15 then
			GetAttribute15 = LocalPlayer12:GetAttribute("DataSlot")
		end
		f622(GetAttribute15)
	end

	function t851.returnToLobby()
		f590()
	end

	function t851.detach()
		if Connect4 then
			Connect4:Disconnect()
			Connect4 = nil
		end
		if f524 then
			f524:Disconnect()
			f524 = nil
		end
		if f526 then
			f526:Disconnect()
			f526 = nil
		end
	end

	t851.webhook = f535
	return t851
