	LPH_ATTRIBUTES(VM(NONE)) -- FIX: visual-removal toggles are performance-sensitive client code.
	local v1
	local t4823 = {}
	local Configuration = p1429("Utility/Configuration")
	local KeyHandling = p1429("Game/KeyHandling")
	local Logger = p1429("Utility/Logger")
	local Maid = p1429("Utility/Maid")
	local OriginalStore = p1429("Utility/OriginalStore")
	local OriginalStoreManager = p1429("Utility/OriginalStoreManager")
	local v4880 = p1429("Utility/Perf")
	local Signal = p1429("Utility/Signal")
	local runService21 = game:GetService("RunService")
	local players61 = game:GetService("Players")
	local replicatedStorage24 = game:GetService("ReplicatedStorage")
	local lighting4 = game:GetService("Lighting")
	local debris5 = game:GetService("Debris")
	local t4828 = Maid.new()

	local function f1561(p1430)
		local t4829 = Configuration.expectOptionValue("EffectRemovalList")
		local v4881
		v4881 = type(t4829) == "table"
		if v4881 then
			v4881 = t4829[p1430] == true
		end
		return v4881
	end

	local function f1562(p1431)
		local t4830 = Configuration.expectOptionValue("VisualRemovalList")
		local v4882
		v4882 = type(t4830) == "table"
		if v4882 then
			v4882 = t4830[p1431] == true
		end
		return v4882
	end

	local v4883 = nil
	Instance.new("RemoteEvent").Name = "AcidRemote"
	v1 = nil
	Instance.new("RemoteEvent").Name = "ClientSonar"
	local mark12 = t4828:mark(OriginalStore.new())
	local mark13 = t4828:mark(OriginalStore.new())
	local mark14 = t4828:mark(OriginalStore.new())
	local mark15 = t4828:mark(OriginalStore.new())
	t4828:mark(OriginalStore.new())
	local mark16 = t4828:mark(OriginalStoreManager.new())
	t4828:mark(OriginalStoreManager.new())
	local mark17 = t4828:mark(OriginalStoreManager.new())
	local mark18 = t4828:mark(OriginalStoreManager.new())
	local mark19 = t4828:mark(OriginalStoreManager.new())
	local mark20 = t4828:mark(OriginalStoreManager.new())
	local mark21 = t4828:mark(OriginalStoreManager.new())
	local mark22 = t4828:mark(OriginalStoreManager.new())
	local mark23 = t4828:mark(OriginalStoreManager.new())
	local v4884 = Signal.new(runService21.RenderStepped)
	Signal.new(workspace.DescendantAdded)
	Signal.new(workspace.DescendantRemoving)
	local v4885 = os.clock()
	local v4886 = -math.huge

	local function f1563(p1432)
		local backpack11 = p1432:FindFirstChild("Backpack")
		if not backpack11 then
			return
		end
		for _, value85 in pairs(backpack11:GetChildren()) do
			if value85.Name:match("EchoMod") then
				mark16:add(value85, "Parent", nil)
			end
		end
	end

	local function f1564()
		local _ = next
		local v4887, v4888
		v4888, v4887 = mark22:data()
		while true do
			local t4831
			v4887, t4831 = next(v4888, v4887)
			if v4887 == nil then
				break
			end
			if t4831.data then
				t4831:set(t4831.data, "Parent", nil)
			end
		end
	end

	local f1565 = nil

	local function f1566()
		local layer2Floor1 = workspace:FindFirstChild("Layer2Floor1")
		if layer2Floor1 then
			local _ = next
			local v4889, v4890
			v4890, v4889 = layer2Floor1:GetChildren()
			while true do
				local t4832
				v4889, t4832 = next(v4890, v4889)
				if v4889 == nil then
					break
				end
				if t4832.Name == "SuperWall" and t4832:IsA("BasePart") and not mark23:get(t4832) then
					mark23:mark(t4832, "CFrame")
					mark23:mark(t4832, "CanCollide")
					if f1565 then
						f1565(mark23, t4832)
					end
				end
			end
		end
		local _ = next
		local v4891, v4892
		v4892, v4891 = mark23:data()
		while true do
			local t4833
			v4891, t4833 = next(v4892, v4891)
			if v4891 == nil then
				break
			end
			local data3 = t4833.data
			if data3 then
				t4833:set(data3, "CanCollide", false)
				t4833:set(
					data3,
					"CFrame",
					CFrame.new(math.huge, math.huge, math.huge)
				)
			end
		end
	end

	local function f1567()
		local _ = next
		local v4893, v4894
		v4894, v4893 = mark17:data()
		while true do
			local t4834
			v4893, t4834 = next(v4894, v4893)
			if v4893 == nil then
				break
			end
			if t4834.data then
				t4834:set(
					t4834.data,
					"CFrame",
					CFrame.new(math.huge, math.huge, math.huge)
				)
			end
		end
	end

	local function f1568()
		local _ = next
		local v4895, v4896
		v4896, v4895 = mark19:data()
		while true do
			local t4835
			v4895, t4835 = next(v4896, v4895)
			if v4895 == nil then
				break
			end
			if t4835.data then
				t4835:set(
					t4835.data,
					"CFrame",
					CFrame.new(math.huge, math.huge, math.huge)
				)
			end
		end
	end

	local mark24 = t4828:mark(OriginalStore.new())
	local mark25 = t4828.mark
	local f1569 = OriginalStore.new
	local v4897 = mark25(t4828, f1569())
	f1569 = t4828
	local v4898 = t4828.mark(f1569, OriginalStore.new())
	f1569 = {}

	local function f1570(p1433, p1434, p1435)
		p1433[p1434] = p1435

		local function f1571()
			if p1433[p1434] ~= p1435 then
				p1433[p1434] = p1435
			end
		end

		f1569[#f1569 + 1] = p1433:GetPropertyChangedSignal(p1434):Connect(f1571)
	end

	local function f1572()
		for _, value86 in ipairs(f1569) do
			local v4899 = value86

			local function f1573()
				v4899:Disconnect()
			end

			pcall(f1573)
		end
		f1569 = {}
	end

	local v4900 = false

	local function f1574()
		if v4900 then
			return
		end
		v4900 = true
		mark24:set(lighting4, "FogStart", 9000000000)
		v4897:set(lighting4, "FogEnd", 9000000000)
		f1570(lighting4, "FogStart", 9000000000)
		f1570(lighting4, "FogEnd", 9000000000)
		for _, value87 in ipairs(lighting4:GetChildren()) do
			if value87:IsA("Atmosphere") then
				v4898:set(value87, "Density", 0)
				f1570(value87, "Density", 0)
			end
		end

		local function f1575(p1436)
			if p1436:IsA("Atmosphere") and v4900 then
				v4898:set(p1436, "Density", 0)
				f1570(p1436, "Density", 0)
			end
		end

		f1569[#f1569 + 1] = lighting4.ChildAdded:Connect(f1575)
	end

	local function f1576()
		if not v4900 then
			return
		end
		v4900 = false
		f1572()
		mark24:restore()
		v4897:restore()
		v4898:restore()
	end

	local _ = setmetatable
	local t4836 = { __mode = "k" }
	local v4901 = setmetatable({}, t4836)

	local function f1577()
		local t4837 = players61.LocalPlayer
		if t4837 then
			t4837 = t4837.Character
		end
		if not t4837 then
			return nil
		end
		local characterHashes2 = replicatedStorage24:FindFirstChild("CharacterHashes")
		if not characterHashes2 then
			return nil
		end
		local t4838, v4902
		v4902, t4838 = pcall(p1429, characterHashes2)
		if not (v4902 and t4838) then
			return nil
		end
		local v4903 = nil
		if type(t4838.Get) == "function" then
			local v4904, v4905
			v4905, v4904 = pcall(t4838.Get, t4837)
			if v4905 then
				v4903 = v4904
			end
		end
		if not (v4903 or type(t4838.Snap) ~= "function") then
			local v4906, v4907
			v4907, v4906 = pcall(t4838.Snap, t4837)
			if v4907 then
				v4903 = v4906
			end
		end
		return v4903
	end

	local t4839 = { "Talent:Blinded", "Flaw:Blind", "Blinded", "Blind" }

	local function f1578()
		local t4840 = f1577()
		if not t4840 then
			return
		end
		if not v4901[t4840] then
			local t4841 = {
				["Talent:Blinded"] = t4840["Talent:Blinded"],
				["Flaw:Blind"] = t4840["Flaw:Blind"],
				Blinded = t4840.Blinded,
				Blind = t4840.Blind
			}
			v4901[t4840] = t4841
		end
		for _, value88 in ipairs(t4839) do
			t4840[value88] = nil
		end
	end

	local function f1579()
		local v4908 = f1577()
		if not v4908 then
			return
		end
		local t4842 = v4901[v4908]
		if not t4842 then
			return
		end
		for _, value89 in ipairs(t4839) do
			v4908[value89] = t4842[value89]
		end
		v4901[v4908] = nil
	end

	local function f1580()
		local genericBlur = lighting4:FindFirstChild("GenericBlur")
		if genericBlur then
			mark13:set(genericBlur, "Size", 0)
		end
		local underwaterBlur = lighting4:FindFirstChild("UnderwaterBlur")
		if underwaterBlur then
			mark13:set(underwaterBlur, "Size", 0)
		end
	end

	local mark26 = t4828:mark(OriginalStore.new())
	local mark27 = t4828:mark(OriginalStore.new())
	local mark28 = t4828.mark
	local f1581 = OriginalStore.new
	local v4909 = mark28(t4828, f1581())
	f1581 = t4828
	local mark29 = t4828.mark
	local new21 = OriginalStore.new
	local v4910 = mark29(f1581, new21())
	f1581 = {}
	new21 = false

	local function f1582()
		local v4911 = Configuration.expectOptionValue("FullBrightLevel")
		if type(v4911) ~= "number" then
			return 5
		end
		if v4911 < 0 then
			return 0
		end
		if 10 < v4911 then
			return 10
		end
		return v4911
	end

	local function f1583()
		local v4912 = math.floor(f1582() * 25.5 + 0.5)
		return (Color3.fromRGB(v4912, v4912, v4912))
	end

	local function f1584()
		return (f1582())
	end

	local function f1585()
		return f1582() * 0.15
	end

	local function f1586(p1437, p1438)
		lighting4[p1437] = p1438()

		local function f1587()
			local v4913 = p1438()
			if lighting4[p1437] ~= v4913 then
				lighting4[p1437] = v4913
			end
		end

		f1581[#f1581 + 1] = lighting4:GetPropertyChangedSignal(p1437):Connect(f1587)
	end

	local function f1588()
		if new21 then
			return
		end
		new21 = true
		mark26:set(lighting4, "Ambient", f1583())
		mark27:set(lighting4, "OutdoorAmbient", f1583())
		v4909:set(lighting4, "Brightness", f1584())
		v4910:set(lighting4, "ExposureCompensation", f1585())
		f1586("Ambient", f1583)
		f1586("OutdoorAmbient", f1583)
		f1586("Brightness", f1584)
		f1586("ExposureCompensation", f1585)
	end

	local function f1589()
		if not new21 then
			return
		end
		lighting4.Ambient = f1583()
		lighting4.OutdoorAmbient = f1583()
		lighting4.Brightness = f1584()
		lighting4.ExposureCompensation = f1585()
	end

	local function f1590()
		if not new21 then
			return
		end
		new21 = false
		for _, value90 in ipairs(f1581) do
			local v4914 = value90

			local function f1591()
				v4914:Disconnect()
			end

			pcall(f1591)
		end
		f1581 = {}
		mark26:restore()
		mark27:restore()
		v4909:restore()
		v4910:restore()
	end

	t4823.syncFullBrightLevel = f1589

	local function f1592()
		local genericBlur2 = lighting4:FindFirstChild("GenericBlur")
		if not genericBlur2 then
			return
		end
		mark14:set(genericBlur2, "Size", 0)
	end

	local function f1593()
		local _ = next
		local v4915, v4916
		v4916, v4915 = mark20:data()
		while true do
			local t4843
			v4915, t4843 = next(v4916, v4915)
			if v4915 == nil then
				break
			end
			if t4843.data then
				t4843:set(
					t4843.data,
					"CFrame",
					CFrame.new(math.huge, math.huge, math.huge)
				)
			end
		end
		local _ = next
		local v4917, v4918
		v4918, v4917 = mark21:data()
		while true do
			local t4844
			v4917, t4844 = next(v4918, v4917)
			if v4917 == nil then
				break
			end
			if t4844.data then
				t4844:set(t4844.data, "Parent", nil)
			end
		end
	end

	local function f1594()
		if v4883 then
			return
		end
		local requests13 = replicatedStorage24:FindFirstChild("Requests")
		if not requests13 then
			return
		end
		local acidRemote = requests13:FindFirstChild("AcidRemote")
		if not acidRemote then
			return
		end
		v4883 = acidRemote
		v4883.Name = "AcidRemote_Original"
		v131.Parent = requests13
	end

	local function f1595()
		if not v4883 then
			return
		end
		v4883.Name = "AcidRemote"
		v131.Parent = nil
	end

	local v4919 = table.create(3)
	local v4920 = "Terror"
	local v4921 = "TerrorTendril"
	local TerrorTendril2 = "TerrorTendril2"
	v4919[1] = v4920
	v4919[2] = v4921
	v4919[3] = TerrorTendril2
	v4920 = {}
	v4921 = {}
	TerrorTendril2 = nil
	local v4922 = false

	local function f1596(p1439)
		if not (p1439 and not v4920[p1439]) then
			return
		end
		v4920[p1439] = true
		mark15:set(p1439, "Visible", false)

		local function f1597()
			if v4922 and p1439.Visible then
				p1439.Visible = false
			end
		end

		v4921[#v4921 + 1] = p1439:GetPropertyChangedSignal("Visible"):Connect(f1597)
	end

	local function f1598()
		v4922 = true
		local v4923 = players61.LocalPlayer
		if v4923 then
			v4923 = v4923:FindFirstChild("PlayerGui")
		end
		if not v4923 then
			return
		end
		local overlayGui = v4923:FindFirstChild("OverlayGui")
		if not overlayGui then
			return
		end
		local _ = next
		local v4924 = v4919
		local v4925 = nil
		while true do
			local v4926
			v4925, v4926 = next(v4924, v4925)
			if v4925 == nil then
				break
			end
			f1596(overlayGui:FindFirstChild(v4926))
		end
		if not TerrorTendril2 then
			local function f1599(p1440)
				local _ = next
				local v4927 = v4919
				local v4928 = nil
				while true do
					local v4929
					v4928, v4929 = next(v4927, v4928)
					if v4928 == nil then
						break
					end
					if p1440.Name == v4929 then
						f1596(p1440)
						break
					end
				end
			end

			TerrorTendril2 = overlayGui.ChildAdded:Connect(f1599)
		end
	end

	local function f1600()
		v4922 = false
		local _ = next
		local v4930 = v4921
		local v4931 = nil
		while true do
			local v4932
			v4931, v4932 = next(v4930, v4931)
			if v4931 == nil then
				break
			end
			v4932:Disconnect()
		end
		v4921 = {}
		if TerrorTendril2 then
			TerrorTendril2:Disconnect()
			TerrorTendril2 = nil
		end
		v4920 = {}
		mark15:restore()
	end

	local t4845 = { "Health", "Armor", "Posture" }
	local t4846 = {}
	local t4847 = {}

	local function f1601(p1441)
		if not p1441 then
			return
		end

		local function f1602()
			if p1441:IsA("GuiObject") then
				p1441.Visible = false
			end
		end

		pcall(f1602)
		local function f1603()
		end
		pcall(f1603)

		local function f1604()
			p1441:Destroy()
		end

		pcall(f1604)
	end

	local function f1605(p1442)
		if not p1442 then
			return
		end
		for _, value91 in ipairs(p1442:GetChildren()) do
			if value91.Name == "HarrowGUI" then
				f1601(value91)
			end
		end
	end

	local function f1606(p1443)
		if not p1443 then
			return
		end
		for _, value92 in ipairs(p1443:GetChildren()) do
			local Name14 = value92.Name
			if Name14 == "Hover" then
				local v4933 = value92

				local function f1607()
					v4933.Visible = true
				end

				pcall(f1607)  -- FIX: Name14 is not callable
				if not t4847[value92] then
					local v4934 = value92

					local function f1608()
						if not v4934.Visible then
							local function f1609()
								v4934.Visible = true
							end

							pcall(f1609)
						end
					end

					t4847[value92] = value92:GetPropertyChangedSignal("Visible"):Connect(f1608)
				end
			end
		end
	end

	local function f1610(p1444)
		if not p1444 then
			return
		end
		f1605(p1444)
		f1606(p1444)
		if t4846[p1444] then
			return
		end

		local function f1611(p1445)
			if p1445.Name == "HarrowGUI" then
				f1601(p1445)
			elseif p1445.Name == "Hover" and p1445.Parent == p1444 then
				f1606(p1444)
			end
		end

		t4846[p1444] = p1444.DescendantAdded:Connect(f1611)
	end

	local function f1612()
		local v4935 = players61.LocalPlayer
		if v4935 then
			v4935 = v4935:FindFirstChild("PlayerGui")
		end
		if v4935 then
			v4935 = v4935:FindFirstChild("StatsGui")
		end
		if v4935 then
			v4935 = v4935:FindFirstChild("CombatStats")
		end
		if not v4935 then
			return
		end
		for _, value93 in ipairs(t4845) do
			f1610(v4935:FindFirstChild(value93))
		end
	end

	local function f1613()
		local _ = next
		local v4936 = t4846
		local v4937 = nil
		while true do
			local v4938
			v4937, v4938 = next(v4936, v4937)
			if v4937 == nil then
				break
			end
			local v4939 = v4938

			local function f1614()
				v4939:Disconnect()
			end

			pcall(f1614)
			t4846[v4937] = nil
		end
		local _ = next
		local v4940 = t4847
		local v4941 = nil
		while true do
			local v4942
			v4941, v4942 = next(v4940, v4941)
			if v4941 == nil then
				break
			end
			local v4943 = v4942

			local function f1615()
				v4943:Disconnect()
			end

			pcall(f1615)
			t4847[v4941] = nil
		end
	end

	local function f1616()
		if v1 then
			return
		end
		local requests14 = replicatedStorage24:FindFirstChild("Requests")
		if not requests14 then
			return
		end
		local clientSonar = requests14:FindFirstChild("ClientSonar")
		if not clientSonar then
			return
		end
		v1 = clientSonar
		v1.Name = "ClientSonar_Original"
		v139.Parent = requests14
	end

	local function f1617()
		if not v1 then
			return
		end
		v1.Name = "ClientSonar"
		v139.Parent = nil
		v1 = nil
	end

	local function f1618()
		local _ = next
		local v4944, v4945
		v4945, v4944 = mark18:data()
		while true do
			local t4848
			v4944, t4848 = next(v4945, v4944)
			if v4944 == nil then
				break
			end
			if t4848.data then
				t4848:set(t4848.data, "Parent", nil)
			end
		end
	end

	local function f1619()
		mark18:restore()
		local _ = next
		local v4946, v4947
		v4947, v4946 = game:GetService("CollectionService"):GetTagged("DamageBrick")
		while true do
			local v4948
			v4946, v4948 = next(v4947, v4946)
			if v4946 == nil then
				break
			end
			v4948:Destroy()
		end
	end

	local function f1620()
		if os.clock() - v4885 <= 3 then
			return
		end
		v4885 = os.clock()
		local LocalPlayer49 = players61.LocalPlayer
		if not LocalPlayer49 then
			return
		end
		if f1562("No Fog") then
			f1574()
		else
			f1576()
		end
		if Configuration.expectToggleValue("NoEchoModifiers") then
			f1563(LocalPlayer49)
		else
			mark16:restore()
		end
		if Configuration.expectToggleValue("NoKillBricks") then
			f1567()
		else
			mark17:restore()
		end
		if Configuration.expectToggleValue("NoDamageBricks") then
			f1618()
		else
			f1619()
		end
		local t4849 = Configuration.expectOptionValue("BarrierRemovals")
		if not t4849 then
			t4849 = {}
		end
		if t4849["Hive Gate"] then
			f1564()
		else
			mark22:restore()
		end
		if t4849["Layer 2 SuperWalls"] then
			f1566()
		else
			mark23:restore()
		end
		if t4849["Castle Light Barrier"] then
			f1568()
		else
			mark19:restore()
		end
		if t4849["Yun Shul Barrier"] then
			f1593()
		else
			mark20:restore()
			mark21:restore()
		end
		if f1562("No Blind") then
			f1578()
		else
			f1579()
		end
		if f1562("No Blur") then
			f1580()
			f1592()
		else
			mark13:restore()
			mark14:restore()
		end
		if Configuration.expectToggleValue("FullBright") then
			f1588()
		else
			f1590()
		end
		if f1561("No Acid Water") then
			f1594()
		else
			f1595()
		end
		if f1562("No Insanity Overlay") then
			f1598()
		else
			f1600()
		end
		if f1562("No Harrow GUI") then
			f1612()
		else
			f1613()
		end
		if Configuration.expectToggleValue("NoRhythm") then
			f1616()
		else
			f1617()
		end
		if f1562("No Shadows") then
			mark12:set(lighting4, "GlobalShadows", false)
		else
			mark12:restore()
		end
	end

	local function f1621(p1446)
		if not p1446 then
			return
		end

		local function f1622()
			p1446:Remove(true)
		end

		pcall(f1622)
	end

	local function f1623(p1447)
		if Configuration.expectToggleValue("NoStun") then
			local t4850 = Configuration.expectOptionValue("NoStunEffects")
			if not t4850 then
				t4850 = {}
			end
			if t4850[p1447.Class] then
				f1621(p1447)
			end
		end
		if Configuration.expectToggleValue("NoInsanityStuck") then
			if p1447.Class == "Speed" and p1447.Value == 0 then
				return (f1621(p1447))
			end
			if p1447.Class == "Recuperating" then
				return (f1621(p1447))
			end
			if p1447.Class == "Action" then
				return (f1621(p1447))
			end
		end
		if (p1447.Class == "BeingWinded" or p1447.Class == "StrongWind") and f1561("No Wind") then
			v4886 = os.clock()
			return (f1621(p1447))
		end
		if f1561("No Wind") and os.clock() - v4886 <= 30 and
			(p1447.Class == "Speed" or p1447.Class == "NoJump" or
				(p1447.Class == "NoStun" or p1447.Class == "NoSprint") or p1447.Class == "NoRoll") then
			return (f1621(p1447))
		end
		if (p1447.Class == "NoJump" or p1447.Class == "NoJumpAlt") and
			Configuration.expectToggleValue("AlwaysAllowJump") then
			return (f1621(p1447))
		end
		if p1447.Class == "NoRoll" and Configuration.expectToggleValue("AlwaysAllowRoll") then
			return (f1621(p1447))
		end
		if p1447.Class == "SpeedOverride" and p1447.Value < 14 and f1561("No Speed Debuff") then
			return (f1621(p1447))
		end
		if p1447.Class == "Speed" and p1447.Value < 0 and f1561("No Speed Debuff") then
			rawset(p1447, "Value", 0)
		end
		if p1447.Class == "Burning" and f1561("No Fire") then
			local v4949 = KeyHandling.getRemote("ServerSlide")
			local v4950 = KeyHandling.getRemote("ServerSlideStop")
			if not (v4949 and v4950) then
				return (Logger.warn("ServerSlide or ServerSlideStop not found."))
			end
			v4949:FireServer(true)
			v4950:FireServer()
		end
	end

	local t4851 = {
		ResonanceDoor = true,
		HiveGate = true,
		WindPusher = true,
		LifeField = true,
		KillBrick = true,
		KillPlane = true,
		SuperWall = true,
		DeepPassage_Yun = true,
		Lava = true
	}
	local _ = setmetatable
	local t4852 = { __mode = "k" }
	local v4951 = setmetatable({}, t4852)

	f1565 = function(p1448, p1449)
		local v4952 = v4951[p1449]
		local Connect14 = v4952
		if v4952 then
			return
		end
		Connect14 = nil

		local function f1624(_, p1450)
			if p1450 ~= nil then
				return
			end
			p1448:forget(p1449)
			if Connect14 then
				Connect14:Disconnect()
				Connect14 = nil
			end
			v4951[p1449] = nil
		end

		Connect14 = p1449.AncestryChanged:Connect(f1624)
		v4951[p1449] = Connect14
	end

	local function f1625(p1451)
		if not p1451.Parent then
			return
		end
		local Name15 = p1451.Name
		if not (t4851[Name15] or string.find(Name15, "Chasm", 1, true)) then
			return
		end
		local IsA5 = p1451:IsA("Model")
		local IsA6 = not IsA5
		if IsA6 then
			IsA6 = p1451:IsA("BasePart")
		end
		if not (IsA5 or IsA6) then
			return
		end
		if IsA5 and Name15 == "ResonanceDoor" then
			mark21:mark(p1451, "Parent")
			f1565(mark21, p1451)
			return
		end
		if IsA5 and Name15 == "HiveGate" then
			mark22:mark(p1451, "Parent")
			f1565(mark22, p1451)
			return
		end
		if not IsA6 then
			return
		end
		if Name15 == "WindPusher" and f1561("No Wind") then
			debris5:AddItem(p1451, 0.01)
			return
		end
		if Name15 == "LifeField" then
			mark19:mark(p1451, "CFrame")
			f1565(mark19, p1451)
		end
		local v4953
		v4953 = Name15 == "KillBrick"
		if not v4953 then
			v4953 = Name15 == "KillPlane"
		end
		local v4954
		v4954 = not (string.find(Name15, "Chasm", 1, true) == nil)
		local v4955
		v4955 = Name15 == "SuperWall"
		local hazardous
		hazardous = Name15 == "Lava"
		if hazardous then
			hazardous = p1451:FindFirstChild("Hazardous")
		end
		if hazardous then
			hazardous = not p1451:HasTag("DamageBrick")
		end
		if v4953 or v4954 or v4955 then
			mark17:mark(p1451, "CFrame")
			f1565(mark17, p1451)
		end
		if Name15 == "DeepPassage_Yun" then
			mark20:mark(p1451, "CFrame")
			f1565(mark20, p1451)
		end
		if hazardous then
			mark18:mark(p1451, "Parent")
			f1565(mark18, p1451)
		end
	end

	local v4956 = 1
	local v4957 = 0
	t4852 = {}
	local t4853 = {
		Attachment = true,
		Bone = true,
		Weld = true,
		Motor6D = true,
		BallSocketConstraint = true,
		NoCollisionConstraint = true,
		WeldConstraint = true,
		HingeConstraint = true,
		RigidConstraint = true,
		Wire = true,
		AudioPlayer = true,
		Sound = true,
		ChorusSoundEffect = true,
		PitchShiftSoundEffect = true,
		EchoSoundEffect = true,
		DistortionSoundEffect = true,
		ReverbSoundEffect = true,
		EqualizerSoundEffect = true,
		CompressorSoundEffect = true,
		FlangeSoundEffect = true,
		TremoloSoundEffect = true,
		Trail = true,
		Beam = true,
		ParticleEmitter = true,
		PointLight = true,
		SurfaceLight = true,
		SpotLight = true,
		SpecialMesh = true,
		SurfaceAppearance = true,
		Texture = true,
		Decal = true,
		PathfindingModifier = true,
		Highlight = true,
		BillboardGui = true,
		SurfaceGui = true,
		ScreenGui = true,
		Frame = true,
		TextLabel = true,
		ImageLabel = true,
		UIStroke = true,
		UICorner = true,
		UIPadding = true,
		UIListLayout = true,
		UIGridLayout = true,
		UIAspectRatioConstraint = true,
		UISizeConstraint = true,
		UITextSizeConstraint = true,
		Animation = true,
		Folder = true,
		Configuration = true,
		NumberValue = true,
		IntValue = true,
		StringValue = true,
		BoolValue = true,
		Vector3Value = true,
		CFrameValue = true,
		ObjectValue = true,
		BindableEvent = true,
		BindableFunction = true,
		RemoteEvent = true,
		RemoteFunction = true,
		UnreliableRemoteEvent = true,
		BodyVelocity = true,
		BodyAngularVelocity = true,
		BodyPosition = true,
		BodyGyro = true,
		BodyForce = true,
		BodyThrust = true,
		RocketPropulsion = true,
		AlignPosition = true,
		AlignOrientation = true,
		LinearVelocity = true,
		AngularVelocity = true,
		Torque = true,
		VectorForce = true,
		DoubleConstrainedValue = true,
		IntConstrainedValue = true,
		Tool = true,
		Accessory = true,
		Shirt = true,
		Pants = true,
		Hat = true
	}

	local function f1626(p1452)
		if t4853[p1452.ClassName] then
			return
		end
		local Name16 = p1452.Name
		if t4851[Name16] then
			v4957 = v4957 + 1
			t4852[v4957] = p1452
			return
		end
		if string.byte(Name16, 1) == 67 and string.find(Name16, "Chasm", 1, true) then
			v4957 = v4957 + 1
			t4852[v4957] = p1452
		end
	end

	local t4854 = {
		Live = true,
		Thrown = true,
		NPCs = true,
		Players = true,
		Ingredients = true,
		Shops = true,
		CharacterCreator = true,
		Effects = true,
		Camera = true,
		Terrain = true,
		GuildBuildings = true,
		Voidheart = true,
		ModOffice = true,
		BountyBoard = true,
		CastleLightAwesome = true,
		Destructibles = true
	}
	local _ = setmetatable
	local t4855 = { __mode = "k" }
	local v4958 = setmetatable({}, t4855)

	local function f1627(p1453)
		if v4958[p1453] then
			return
		end
		local Connect15 = p1453.DescendantAdded:Connect(f1626)
		v4958[p1453] = Connect15
		t4828:mark(Connect15)
		local _ = next
		local v4959, v4960
		v4960, v4959 = p1453:GetDescendants()
		while true do
			local v4961
			v4959, v4961 = next(v4960, v4959)
			if v4959 == nil then
				break
			end
			f1626(v4961)
		end
	end

	local function f1628(p1454)
		if t4854[p1454.Name] then
			return false
		end
		if p1454:IsA("Model") and players61:GetPlayerFromCharacter(p1454) then
			return false
		end
		local IsA7 = p1454:IsA("Folder")
		if not IsA7 then
			IsA7 = p1454:IsA("Model")
		end
		return IsA7
	end

	local function f1629(p1455)
		f1626(p1455)
		if f1628(p1455) then
			f1627(p1455)
		end
	end

	local v4962 = 200

	local function f1630()
		local v4963 = 0
		while v4956 <= v4957 and v4963 < v4962 do
			local v4964 = t4852[v4956]
			t4852[v4956] = nil
			v4956 = v4956 + 1
			v4963 = v4963 + 1
			if v4964 then
				pcall(f1625, v4964)
			end
		end
		if 1024 < v4956 then
			local v4965 = 1
			local t4856 = {}
			local v4966 = v4957
			local v4967 = v4956 - 1
			while true do
				v4967 = v4967 + 1
				if not (v4967 <= v4966) then
					break
				end
				t4856[v4965] = t4852[v4967]
				v4965 = v4965 + 1
			end
			t4852 = t4856
			v4957 = v4965 - 1
			v4956 = 1
		end
	end

	function t4823.init()
		local t4857 = p1429((replicatedStorage24:WaitForChild("EffectReplicator")))
		local v4968 = Signal.new(t4857.EffectAdded)
		local mark30 = t4828.mark
		mark30(t4828, workspace.ChildAdded:Connect(v4880.wrap("Removal.WorkspaceChildAdded", f1629))) -- FIX: self+arg dropped
		local mark31 = t4828.mark
		mark31(t4828, runService21.Heartbeat:Connect(v4880.wrap("Removal.drainPendingAdds(HB)", f1630))) -- FIX: self+arg dropped
		t4828:add(v4884:connect("Removal_RenderStepped", f1620))
		t4828:add(v4968:connect("Removal_EffectAdded", f1623))
		local t4858 = {
			["rbxassetid://6602124772"] = true,
			["rbxassetid://6602571617"] = true,
			["rbxassetid://6602633061"] = true
		}
		shared.LarpantirX_InsanityStuckAnimIDs = t4858

		local function f1631(p1456)
			if not p1456 then
				return
			end

			local function f1632()
				local humanoid9 = p1456:WaitForChild("Humanoid", 10)
				if not humanoid9 then
					return
				end
				local animator5 = humanoid9:WaitForChild("Animator", 10)
				if not animator5 then
					return
				end

				local function f1633(p1457)
					if not Configuration.expectToggleValue("NoInsanityStuck") then
						return
					end
					local Animation7 = p1457.Animation
					if not Animation7 then
						return
					end
					if t4858[tostring(Animation7.AnimationId)] then
						local function f1634()
							p1457:AdjustWeight(0, 0)
						end

						pcall(f1634)

						local function f1635()
							p1457:AdjustSpeed(0)
						end

						pcall(f1635)

						local function f1636()
							p1457:Stop(0)
						end

						pcall(f1636)
					end
				end

				animator5.AnimationPlayed:Connect(f1633)
			end

			task.spawn(f1632)
		end

		local LocalPlayer50 = players61.LocalPlayer
		if LocalPlayer50 then
			if LocalPlayer50.Character then
				f1631(LocalPlayer50.Character)
			end
			t4828:mark(LocalPlayer50.CharacterAdded:Connect(f1631))

			local function f1637()
				if f1562("No Blind") then
					task.wait(0.2)
					f1578()
				end
			end

			t4828:mark(LocalPlayer50.CharacterAdded:Connect(f1637))
		end
		local GetChildren = workspace:GetChildren()
		local _ = next
		local v4969 = nil
		while true do
			local v4970
			v4969, v4970 = next(GetChildren, v4969)
			if v4969 == nil then
				break
			end
			f1629(v4970)
			if v4969 % 16 == 0 then
				task.wait()
			end
		end
		Logger.warn("Removal initialized.")
	end

	function t4823.detach()
		t4828:clean()
		f1579()
		f1595()
		f1617()
		f1619()
		f1600()
		f1613()
		Logger.warn("Removal detached.")
	end

	return t4823
