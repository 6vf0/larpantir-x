	local t4731 = { destination = nil, gdp = nil }
	local Configuration = p1379("Utility/Configuration")
	local v4664 = p1379("Utility/PlayerGuiDispatcher")
	local Maid = p1379("Utility/Maid")
	local Signal = p1379("Utility/Signal")
	local TaskSpawner = p1379("Utility/TaskSpawner")
	local replicatedStorage21 = game:GetService("ReplicatedStorage")
	local runService17 = game:GetService("RunService")
	local players57 = game:GetService("Players")
	local v4667 = Maid.new()
	local v4668 = table.create(2)
	local t4733 = { "ValleyExit", "RealmTeleport" }
	local t4734 = { "ValleyExit", "RealmTeleporter" }
	v4668[1] = t4733
	v4668[2] = t4734
	local v4669 = 1
	local v4670 = 0
	local t4735 = 0
	local t4736 = 0
	local t4737 = CFrame.new(
		-20342.0078,
		19713.9609,
		-19526.9648,
		v4669,
		v4670,
		t4735,
		t4736,
		1,
		0,
		0,
		0,
		1
	)
	local Position15 = t4737.Position
	v4669 = 0
	v4670 = 0
	t4735 = {}
	t4736 = {}

	local function f1423()
		v4669 = 0
		v4670 = 0
		t4735 = {}
		t4736 = {}
	end

	local v4671 = 1

	local function f1424(p1380, p1381)
		local v4672 = os.clock()
		local v4673 = t4735[p1380]
		if v4673 and v4672 - v4673 < v4671 then
			return
		end
		t4735[p1380] = v4672
		v4667:add(TaskSpawner.spawn(
			p1380,
			players57.LocalPlayer.RequestStreamAroundAsync,
			players57.LocalPlayer,
			p1381,
			0.1
		))
	end

	local function f1425()
		local Voidheart = t4736.Voidheart
		if Voidheart and Voidheart.Parent then
			return Voidheart
		end
		local v4674 = workspace:FindFirstChild("WarpPoints")
		if v4674 then
			v4674 = v4674:FindFirstChild("Voidheart")
		end
		if v4674 and v4674:IsA("BasePart") then
			t4736.Voidheart = v4674
			return v4674
		end
		local v4675 = workspace:FindFirstChild("Voidheart")
		if v4675 then
			v4675 = v4675:FindFirstChild("VoidheartVoidWarp", true)
		end
		if not (v4675 and v4675:IsA("BasePart")) then
			return nil
		end
		t4736.Voidheart = v4675
		return v4675
	end

	local function f1426(p1382)
		local v4676 = workspace
		local _ = next
		local v4677 = nil
		while true do
			local v4678
			v4677, v4678 = next(p1382, v4677)
			if v4677 == nil then
				break
			end
			v4676 = v4676:FindFirstChild(v4678)
			if not v4676 then
				return nil
			end
		end
		return v4676
	end

	local function f1427(p1383)
		local _ = next
		local v4679 = v4668
		local v4680 = nil
		while true do
			local v4681
			v4680, v4681 = next(v4679, v4680)
			if v4680 == nil then
				break
			end
			local v4682 = f1426(v4681)
			if v4682 and v4682:IsA("BasePart") then
				local GetAttribute33 = v4682:GetAttribute("Realm")
				if GetAttribute33 and GetAttribute33:find(p1383) then
					return v4682
				end
			end
		end
		return nil
	end

	local function f1428(p1384, p1385)
		local hrp7 = p1384:FindFirstChild("HumanoidRootPart") -- FIX: result was discarded
		if not hrp7 then
			return
		end
		pcall(firetouchinterest, hrp7, p1385, 0) -- FIX: Instance was called; args were shuffled
		pcall(firetouchinterest, hrp7, p1385, 1)
		pcall(firetouchinterest, hrp7, p1385, 0)
		pcall(firetouchinterest, hrp7, p1385, 1)
	end

	local t4738 = {}
	local t4739 = {}

	local function f1429(p1386)
		t4739 = {}
		if not p1386 then
			return
		end
		for _, value78 in ipairs(p1386:GetDescendants()) do
			if value78:IsA("BasePart") then
				t4739[#t4739 + 1] = value78
			end
		end
	end

	local LocalPlayer43 = players57.LocalPlayer
	local v4683 = LocalPlayer43.Character
	local v4684, v4685, v4686, f1430
	if v4683 then
		v4683 = LocalPlayer43.Character:FindFirstChild("HumanoidRootPart")
		v4684 = nil
		v4685 = nil
		v4686 = nil
		f1430 = nil
	end
	v4685 = v4683
	f1429(LocalPlayer43.Character)

	local function f1431(p1387)
		v4685 = p1387:WaitForChild("HumanoidRootPart", 5)
		f1429(p1387)

		local function f1432(descendant) -- FIX: parameter name was lost
			if descendant:IsA("BasePart") then
				t4739[#t4739 + 1] = descendant
			end
		end

		p1387.DescendantAdded:Connect(f1432)
	end

	LocalPlayer43.CharacterAdded:Connect(f1431)

	local function f1433()
		v4685 = nil
		t4739 = {}
	end

	LocalPlayer43.CharacterRemoving:Connect(f1433)

	local function f1434(p1388)
		for v4687, value79 in ipairs(t4738) do
			if value79.id == p1388 then
				return v4687, value79
			end
		end
		return nil, nil
	end

	local function f1435(p1389)
		local v4688 = f1434(p1389)
		if v4688 then
			table.remove(t4738, v4688)
		end
	end

	local function f1436(p1390, p1391, p1392)
		local v4689, _
		_, v4689 = f1434(p1390)
		if v4689 then
			v4689.goal = p1391
			v4689.stopWhenClose = p1392
			v4689.reached = false
		else
			local _ = table.insert
			local t4740 = { id = p1390, goal = p1391, stopWhenClose = p1392, reached = false }
			table.insert(t4738, 1, t4740)
		end
	end

	local function f1437(p1393)
		local t4741, _
		_, t4741 = f1434(p1393)
		if not t4741 then
			return
		end
		repeat
			task.wait()
		until t4741.reached
	end

	local function f1438()
		if v4684 then
			return
		end

		local function f1439()
			for _, value80 in ipairs(t4739) do
				if value80.CanCollide then
					value80.CanCollide = false
				end
			end
		end

		v4684 = runService17.Heartbeat:Connect(f1439)
	end

	local function f1440()
		if v4684 then
			v4684:Disconnect()
			v4684 = nil
		end
	end

	v4686 = false

	local function f1441()
		v4686 = true
		local v4690 = #t4738 - -1
		while true do
			v4690 = v4690 + -1
			if not (1 <= v4690) then
				break
			end
			t4738[v4690].reached = true
			table.remove(t4738, v4690)
		end
		f1440()
	end

	f1430 = runService17.Heartbeat
	local v4691 = f1430
	f1430 = f1430.Connect

	local function f1442(p1394)
		if #t4738 == 0 then
			return
		end
		local t4742 = t4738[#t4738]
		if not t4742 then
			return
		end
		local t4743 = v4685
		if not t4743 then
			return
		end
		local t4744 = t4742.goal
		if typeof(t4744) == "Instance" then
			if not t4744.Parent then
				f1435(t4742.id)
				return
			end
			t4744 = t4744.CFrame
		end
		local Magnitude18 = (t4744.Position - t4743.Position).Magnitude
		if Magnitude18 <= 0.01 then
			t4742.reached = true
			if t4742.stopWhenClose then
				f1435(t4742.id)
			end
			return
		end
		local v4692 = 200 * p1394
		local Unit8 = (t4744.Position - t4743.Position).Unit
		local t4745
		t4745 = Magnitude18 <= v4692 and t4744.Position or t4743.Position + Unit8 * v4692
		local v4693 = Vector3.new(t4745.X, t4744.Position.Y, t4745.Z)
		t4743.CFrame = CFrame.new(v4693) * (t4744 - t4744.Position)
		if (t4744.Position - v4693).Magnitude <= 1 then
			t4742.reached = true
			if t4742.stopWhenClose then
				f1435(t4742.id)
			end
		end
	end

	f1430 = f1430(v4691, f1442)

	local function f1443(p1395)
		if not p1395:IsA("TextLabel") then
			return
		end
		local t4746 = string.split(p1395.Text, ", ")
		local v4694 = tonumber(t4746[1])
		local v4695 = tonumber(t4746[2])
		local v4696 = tonumber(t4746[3])
		if not (v4694 and v4695 and v4696) then
			return
		end
		local v4697 = Vector3.new(v4694, v4695, v4696)
		if (v4697 - Vector3.new(-20000, 20000, -20000)).Magnitude <= 20 and
			t4731.destination == "Voidheart" then
			return (t4731.stop())
		end
		if (v4697 - Vector3.new(1596.1, 555.7, 2849.9)).Magnitude <= 20 and
			t4731.destination == "LowerErisia" then
			return (t4731.stop())
		end
		if t4731.gdp and (v4697 - t4731.gdp).Magnitude <= 20 and t4731.destination == "GuildDoor" then
			return (t4731.stop())
		end
	end

	local function f1444(p1396)
		local _ = next
		local v4698, v4699
		v4699, v4698 = workspace:GetChildren()
		while true do
			local t4747
			v4698, t4747 = next(v4699, v4698)
			if v4698 == nil then
				break
			end
			if t4747.Name:match("GuildDoor") then
				local GetAttribute34 = t4747:GetAttribute("GuildName")
				if GetAttribute34 then
					local f1445 = GetAttribute34:lower()
					local match6 = f1445.match
					local f1446 = p1396.lower
					local gsub3 = p1396
					while match6(f1445, f1446(gsub3)) do
						f1446 = workspace
						f1445 = f1446.FindFirstChild
						gsub3 = string.gsub
						f1445(f1446, gsub3(t4747.Name, "GuildDoor", "GuildExitDoor"))
						match6 = t4747
					end
				end
			end
		end
		return nil
	end

	local v4700 = 30
	local v4701 = 15
	local v4702 = 1000

	local function f1447()
		local Character45 = LocalPlayer43.Character
		if not Character45 then
			return
		end
		local t4748 = f1425()
		local f1448 = f1424
		local Position16
		if t4748 then
			Position16 = t4748.Position
		else
			Position16 = t4748
		end
		if not Position16 then
			Position16 = Position15
		end
		f1448("Teleport_VoidheartStream", Position16)
		if not t4748 then
			return
		end
		v4669 = v4669 + 1
		local v4703 = (v4669 - 1) % (v4700 + v4701)
		if v4703 < v4700 then
			Character45:PivotTo(t4737)
			f1428(Character45, t4748)
			return
		end
		if v4703 == v4700 + v4701 - 1 then
			local humanoidRootPart56 = Character45:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart56 and
				(humanoidRootPart56.Position - t4737.Position).Magnitude <= v4702 then
				return (t4731.stop())
			end
		end
	end

	local v4704 = 50

	local function f1449()
		local Character46 = LocalPlayer43.Character
		if not Character46 then
			return
		end
		local v4705 = Configuration.expectOptionValue("GuildDoorName")
		if not (v4705 and not (#v4705 <= 0)) then
			return
		end
		local v4706, t4749
		t4749, v4706 = f1444(v4705)
		if not (t4749 and v4706) then
			return
		end
		local GetAttribute35 = t4749:GetAttribute("TargetCFrame")
		local GetAttribute36 = v4706:GetAttribute("TargetCFrame")
		if not (GetAttribute35 and GetAttribute36) then
			return
		end
		t4731.gdp = GetAttribute36.Position
		f1424("Teleport_GuildBaseStream", GetAttribute35.Position)
		v4670 = v4670 + 1
		if 1 < v4670 then
			local humanoidRootPart57 = Character46:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart57 and
				(humanoidRootPart57.Position - t4749.Position).Magnitude <= v4704 then
				return (t4731.stop())
			end
		end
		Character46:PivotTo(CFrame.new(GetAttribute35.Position - Vector3.new(0, 150, 0)))
	end

	local function f1450()
		local destination = t4731.destination
		if not destination then
			return
		end
		if destination == "Voidheart" then
			return (f1447())
		end
		if destination == "GuildDoor" then
			return (f1449())
		end
		local Character47 = LocalPlayer43.Character
		local v4707 = Character47
		if not Character47 then
			return
		end
		t4731.destination = nil

		local function f1451(...)
			local v4708 = nil
			if destination == "EasternLuminant" then
				v4667:add(TaskSpawner.spawn(
					"Teleport_EasternLuminantStream",
					players57.LocalPlayer.RequestStreamAroundAsync,
					players57.LocalPlayer,
					Vector3.new(-2632.86084, 628.632935, -6707.99805),
					0.1
				))
				repeat
					task.wait(0)

					local function f1452()
						players57.LocalPlayer:RequestStreamAroundAsync(
							Vector3.new(-2632.86084, 628.632935, -6707.99805),
							1000
						)
					end

					task.spawn(f1452)
				until f1427("Eastern") or f1427("East")
				local t4750 = f1427("Eastern")
				if not t4750 then
					t4750 = f1427("East")
				end
				if not t4750 then
					return
				end
				local v4709 = players57.LocalPlayer.Character
				if not v4709 then
					v4709 = players57.LocalPlayer.CharacterAdded:Wait()
				end
				v4707 = v4709
				v4708 = 0
				while true do
					v4708 = v4708 + 1
					if not (v4708 <= 300) then
						break
					end
					v4707:PivotTo(t4750.CFrame)
					f1428(v4707, t4750)
					task.wait()
				end
			end
			if destination == "EtreanLuminant" then
				v4667:add(TaskSpawner.spawn(
					"Teleport_EtreanLuminantStream",
					players57.LocalPlayer.RequestStreamAroundAsync,
					players57.LocalPlayer,
					Vector3.new(-514.263, 665.174316, -4772.3208),
					0.1
				))
				repeat
					task.wait()

					local function f1453()
						players57.LocalPlayer:RequestStreamAroundAsync(
							Vector3.new(-514.263, 665.174316, -4772.3208),
							1000
						)
					end

					task.spawn(f1453)
				until f1427("Etrean")
				local t4751 = f1427("Etrean")
				if not t4751 then
					return
				end
				local v4710 = players57.LocalPlayer.Character
				if not v4710 then
					v4710 = players57.LocalPlayer.CharacterAdded:Wait()
				end
				v4707 = v4710
				v4708 = 0
				while true do
					v4708 = v4708 + 1
					if not (v4708 <= 300) then
						break
					end
					v4707:PivotTo(t4751.CFrame)
					f1428(v4707, t4751)
					task.wait()
				end
			end
			local v4711 = v4708
			local officePit
			if destination == "Depths" then
				v4667:add(TaskSpawner.spawn(
					"Teleport_DepthsStream",
					players57.LocalPlayer.RequestStreamAroundAsync,
					players57.LocalPlayer,
					Vector3.new(39911.3672, 39980.9375, 39708.3203),
					0.1
				))
				local v4712 = players57.LocalPlayer.Character
				if not v4712 then
					v4712 = players57.LocalPlayer.CharacterAdded:Wait()
				end
				v4707 = v4712
				local humanoidRootPart58 = v4707:WaitForChild("HumanoidRootPart")
				if game.PlaceId == 86761619761103 then
					v4711 = nil
					if not workspace:FindFirstChild("DepthsWhirlpool") then
						local function f1454()
							while not (v4711 or not task.wait(0.25)) do
								players57.LocalPlayer:RequestStreamAroundAsync(
									Vector3.new(-11771.1172, -0.0431976318, 2849.19189),
									1000
								)
							end
							while not (v4711:FindFirstChild("Part") or not task.wait(0.25)) do
								players57.LocalPlayer:RequestStreamAroundAsync(
									Vector3.new(-11771.1172, -0.0431976318, 2849.19189),
									1000
								)
							end
						end

						task.spawn(f1454)
					end
					v4711 = workspace:WaitForChild("DepthsWhirlpool", 9000000000)
					local part4 = v4711:WaitForChild("Part", 9000000000)
					while task.wait() do
						if humanoidRootPart58 then
							humanoidRootPart58.Velocity = Vector3.one * math.random()
							humanoidRootPart58.CFrame = part4.CFrame * CFrame.new(
								math.random(1, 10),
								0,
								math.random(1, 10)
							)
						end
					end
				else
					repeat
						task.wait()

						local function f1455()
							players57.LocalPlayer:RequestStreamAroundAsync(
								Vector3.new(39911.3672, 39980.9375, 39708.3203),
								1000
							)
						end

						task.spawn(f1455)
					until workspace:FindFirstChild("ModOffice") and
						workspace.ModOffice:FindFirstChild("OfficePit")
					local modOffice = workspace:FindFirstChild("ModOffice")
					if modOffice then
						officePit = modOffice:FindFirstChild("OfficePit")
					else
						officePit = modOffice
					end
					if not officePit then
						return
					end
					while true do
						local f1456 = task.wait()
						if not f1456 then
							break
						end
						local v4713 = officePit

						local function f1457()
							local function f1458()
								players57.LocalPlayer:RequestStreamAroundAsync(
									Vector3.new(39911.3672, 39980.9375, 39708.3203),
									1000
								)
							end

							task.spawn(f1458)
							humanoidRootPart58.CFrame = v4713.CFrame
							firetouchinterest(v4713, humanoidRootPart58, 0)
							firetouchinterest(v4713, humanoidRootPart58, 1)
							firetouchinterest(v4713, humanoidRootPart58, 0)
						end

						f1456(f1457)
					end
					v4711 = modOffice
				end
			end
			if destination == "TrialOfOne" then
				local t4752 = v4667
				v4711 = t4752
				t4752.add(
					v4711,
					TaskSpawner.spawn(
						"Teleport_TrialStream",
						players57.LocalPlayer.RequestStreamAroundAsync,
						players57.LocalPlayer,
						Vector3.new(-959.787659, 146.996887, -6659.63037),
						0.1
					)
				)
				repeat
					v4711 = 0.1
					task.wait(v4711)

					v4711 = function()
						players57.LocalPlayer:RequestStreamAroundAsync(
							Vector3.new(-959.787659, 146.996887, -6659.63037),
							1000
						)
					end

					task.spawn(v4711)
					local workspace3 = workspace
					v4711 = workspace3
				until workspace3.FindFirstChild(v4711, "OneEntrance")
				local workspace4 = workspace
				v4711 = workspace4
				local t4753 = workspace4.FindFirstChild(v4711, "OneEntrance")
				if not t4753 then
					return
				end
				v4711 = replicatedStorage21:FindFirstChild("EffectReplicator")
				if not v4711 then
					return
				end
				local v4714 = p1379(v4711)
				if not v4714 then
					return
				end
				if v4714:FindEffect("Knocked") then
					return (t4731.stop())
				end
				local v4715 = players57.LocalPlayer.Character
				if not v4715 then
					v4715 = players57.LocalPlayer.CharacterAdded:Wait()
				end
				v4707 = v4715
				local humanoidRootPart59 = v4707:WaitForChild("HumanoidRootPart")
				local CFrame4 = t4753.CFrame
				for _ = 1, 300 do
					v4707:PivotTo(CFrame4)
					firetouchinterest(t4753, humanoidRootPart59, 0)
					firetouchinterest(t4753, humanoidRootPart59, 1)
					firetouchinterest(t4753, humanoidRootPart59, 0)
					firetouchinterest(t4753, humanoidRootPart59, 1)
					task.wait()
				end
			end
		end

		task.spawn(f1451)
	end

	function t4731:start()
		if not self then
			return (error("Destination must be provided for teleporting."))
		end
		f1423()
		t4731.destination = self
	end

	function t4731.stop()
		f1423()
		t4731.destination = nil
		t4731.gdp = nil
		f1441()
		local t4754 = v4685
		if t4754 then
			local v4716 = RaycastParams.new()
			v4716.FilterType = Enum.RaycastFilterType.Exclude
			local Character48 = LocalPlayer43.Character
			if Character48 then
				local t4755 = { Character48 }
				v4716.FilterDescendantsInstances = t4755
			end
			local Raycast = workspace:Raycast(
				t4754.Position,
				Vector3.new(0, -50000, 0),
				v4716
			)
			if Raycast then
				t4754.CFrame = CFrame.new(Raycast.Position + Vector3.new(0, 3, 0))
			end
		end
	end

	function t4731.toWaypoints(p1397, p1398)
		local _ = assert
		local v4717
		v4717 = type(p1397) == "table"
		if v4717 then
			v4717 = 0 < #p1397
		end
		assert(v4717, "waypoints must be a non-empty table of CFrames")
		local v4718 = LocalPlayer43.Character
		if not v4718 then
			v4718 = LocalPlayer43.CharacterAdded:Wait()
		end
		local humanoidRootPart60 = v4718:WaitForChild("HumanoidRootPart")
		local Position17 = p1397[1].Position
		local v4719 = 1
		if (Vector3.new(Position17.X, humanoidRootPart60.Position.Y, Position17.Z) - humanoidRootPart60.Position).Magnitude <= 100 then
			v4719 = 2
		end
		f1438()

		local function f1459()
			local v4720 = p1397
			local v4721 = v4719 - 1
			local v4722
			while true do
				v4721 = v4721 + 1
				if not (v4721 <= #v4720) then
					break
				end
				v4722 = v4721 == #p1397
				f1436("Teleport_Waypoint_" .. v4721, p1397[v4721], not v4722)
			end
			f1437("Teleport_Waypoint_" .. #p1397)
			f1440()
			if p1398 then
				p1398()
			end
		end

		task.spawn(f1459)
	end

	function t4731.warp(p1399)
		local v4723 = LocalPlayer43.Character
		if not v4723 then
			v4723 = LocalPlayer43.CharacterAdded:Wait()
		end
		local humanoidRootPart61 = v4723:WaitForChild("HumanoidRootPart")

		local function f1460()
			v4686 = false
			local v4724 = humanoidRootPart61.Position.Y + 15000
			humanoidRootPart61.CFrame = CFrame.new(
				humanoidRootPart61.Position.X,
				v4724,
				humanoidRootPart61.Position.Z
			)
			f1436(
				"Teleport_Warp_Across",
				CFrame.new(p1399.Position.X, v4724, p1399.Position.Z),
				true
			)
			f1437("Teleport_Warp_Across")
			if not v4686 then
				humanoidRootPart61.CFrame = p1399
			end
		end

		task.spawn(f1460)
	end

	function t4731.cancelWaypoints()
		f1441()
	end

	function t4731.getGuildDoorNames()
		local t4756 = {}
		local t4757 = {}
		local _ = next
		local v4725, v4726
		v4726, v4725 = workspace:GetChildren()
		while true do
			local t4758
			v4725, t4758 = next(v4726, v4725)
			if v4725 == nil then
				break
			end
			if t4758.Name:sub(1, 9) == "GuildDoor" then
				local GetAttribute37 = t4758:GetAttribute("GuildName")
				if GetAttribute37 and not t4756[GetAttribute37] then
					t4756[GetAttribute37] = true
					t4757[#t4757 + 1] = GetAttribute37
				end
			end
		end
		table.sort(t4757)
		return t4757
	end

	function t4731.warpGuildDoor(p1400)
		if not (p1400 and p1400 ~= "") then
			return
		end

		local function f1461()
			local _ = next
			local v4727, v4728
			v4728, v4727 = workspace:GetChildren()
			while true do
				local t4759
				v4727, t4759 = next(v4728, v4727)
				if v4727 == nil then
					break
				end
				if t4759.Name:match("GuildDoor") then
					local GetAttribute38 = t4759:GetAttribute("GuildName")
					if GetAttribute38 and GetAttribute38:lower():match(p1400:lower()) then
						return t4759
					end
				end
			end
		end

		local v4729 = f1461()
		if not v4729 then
			return
		end
		local v4730 = LocalPlayer43.Character
		if not v4730 then
			v4730 = LocalPlayer43.CharacterAdded:Wait()
		end
		if not v4730:WaitForChild("HumanoidRootPart", 5) then
			return
		end
		local GetAttribute39 = v4729:GetAttribute("TargetCFrame")
		if not GetAttribute39 then
			return
		end
		local v4731 = v4730

		local function f1462()
			pcall(
				players57.LocalPlayer.RequestStreamAroundAsync,
				players57.LocalPlayer,
				GetAttribute39.Position,
				1000
			)
			v4731:PivotTo(CFrame.new(GetAttribute39.Position - Vector3.new(0, 100, 0)))
		end

		task.spawn(f1462)
	end

	function t4731.init()
		v4667:mark(v4664.subscribeAdded(f1443))
		v4667:mark(Signal.new(runService17.RenderStepped):connect("Teleport_RenderStepped", f1450))
	end

	function t4731.detach()
		f1441()
		if f1430 then
			f1430:Disconnect()
			f1430 = nil
		end
		v4667:clean()
	end

	return t4731
