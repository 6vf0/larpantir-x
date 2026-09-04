	LPH_ATTRIBUTES(VM(NONE))
	local httpService8 = game:GetService("HttpService")
	local t5181 = {
		Folder = "LarpantirX/Themes",
		BackgroundImageFolder = "LarpantirX/BackgroundImage",
		Library = nil,
		BackgroundImage = nil,
		DefaultTheme = "LarpantirX",
		DefaultBackgroundAssetId = "rbxassetid://138284449282217"
	}
	local t5182 = { window = true, panels = true }
	t5181.BackgroundTargets = t5182
	local t5183 = {}
	t5183.LarpantirX = { 1, httpService8:JSONDecode("{\"FontColor\":\"dcdcdc\",\"MainColor\":\"121212\",\"AccentColor\":\"ffffff\",\"BackgroundColor\":\"0a0a0a\",\"OutlineColor\":\"2d2d2d\"}") }
	t5183.Obsidian = { 2, httpService8:JSONDecode("{\"FontColor\":\"e0e0e0\",\"MainColor\":\"0f0f14\",\"AccentColor\":\"8b5cf6\",\"BackgroundColor\":\"0a0a0e\",\"OutlineColor\":\"1e1e2e\"}") }
	t5183.Midnight = { 3, httpService8:JSONDecode("{\"FontColor\":\"c8ccd0\",\"MainColor\":\"101018\",\"AccentColor\":\"6366f1\",\"BackgroundColor\":\"0b0b12\",\"OutlineColor\":\"252540\"}") }
	t5183.Rose = { 4, httpService8:JSONDecode("{\"FontColor\":\"e8e0e8\",\"MainColor\":\"1a1018\",\"AccentColor\":\"e44080\",\"BackgroundColor\":\"120c10\",\"OutlineColor\":\"382030\"}") }
	t5183.Emerald = { 5, httpService8:JSONDecode("{\"FontColor\":\"d0e8d8\",\"MainColor\":\"0e1610\",\"AccentColor\":\"34d399\",\"BackgroundColor\":\"0a100c\",\"OutlineColor\":\"1e3028\"}") }
	t5183.Amber = { 6, httpService8:JSONDecode("{\"FontColor\":\"e8e0d0\",\"MainColor\":\"181410\",\"AccentColor\":\"f59e0b\",\"BackgroundColor\":\"100e0a\",\"OutlineColor\":\"302818\"}") }
	t5183.Default = { 7, httpService8:JSONDecode("{\"FontColor\":\"ffffff\",\"MainColor\":\"1c1c1c\",\"AccentColor\":\"0055ff\",\"BackgroundColor\":\"141414\",\"OutlineColor\":\"323232\"}") }
	t5183.Custom = { 8, httpService8:JSONDecode("{\"FontColor\":\"ffffff\",\"MainColor\":\"1e1e1e\",\"AccentColor\":\"7e48a3\",\"BackgroundColor\":\"232323\",\"OutlineColor\":\"141414\"}") }
	t5183.BBot = { 9, httpService8:JSONDecode("{\"FontColor\":\"ffffff\",\"MainColor\":\"1e1842\",\"AccentColor\":\"c50754\",\"BackgroundColor\":\"191335\",\"OutlineColor\":\"3c355d\"}") }
	t5183.Fatality = { 10, httpService8:JSONDecode("{\"FontColor\":\"ffffff\",\"MainColor\":\"242424\",\"AccentColor\":\"db4467\",\"BackgroundColor\":\"1c1c1c\",\"OutlineColor\":\"373737\"}") }
	t5183.Jester = { 11, httpService8:JSONDecode("{\"FontColor\":\"ffffff\",\"MainColor\":\"242424\",\"AccentColor\":\"3db488\",\"BackgroundColor\":\"1c1c1c\",\"OutlineColor\":\"373737\"}") }
	t5183.Mint = { 12, httpService8:JSONDecode("{\"FontColor\":\"ffffff\",\"MainColor\":\"191925\",\"AccentColor\":\"6759b3\",\"BackgroundColor\":\"16161f\",\"OutlineColor\":\"323232\"}") }
	t5183.Ubuntu = { 13, httpService8:JSONDecode("{\"FontColor\":\"ffffff\",\"MainColor\":\"3e3e3e\",\"AccentColor\":\"e2581e\",\"BackgroundColor\":\"323232\",\"OutlineColor\":\"191919\"}") }
	t5183.Quartz = { 14, httpService8:JSONDecode("{\"FontColor\":\"ffffff\",\"MainColor\":\"232330\",\"AccentColor\":\"426e87\",\"BackgroundColor\":\"1d1b26\",\"OutlineColor\":\"27232f\"}") }
	-- FIX: themes were empty tables; each JSONDecode was emitted one block late and discarded.
	t5181.BuiltInThemes = t5183

	function t5181.ReloadBackgroundFiles(p1617)
		local t5190 = { png = true, jpg = true, jpeg = true, webp = true, bmp = true }
		local stack29 = {}
		if not isfolder(p1617.BackgroundImageFolder) then
			return stack29
		end
		local items31, v5547
		v5547, items31 = pcall(listfiles, p1617.BackgroundImageFolder)
		if not v5547 then
			return stack29
		end
		for _, v5548 in ipairs(items31) do
			local match8 = v5548:match("[/\\]([^/\\]+)$")
			if not match8 then
				match8 = v5548
			end
			local match9 = match8:match("%.([^%.]+)$")
			if match9 and t5190[match9:lower()] then
				table.insert(stack29, match8)
			end
		end
		table.sort(stack29)
		return stack29
	end

	function t5181.SetBackgroundImage(p1618, p1619, p1620, p1621, BackgroundTargets)
		if not p1620 then
			p1620 = 0.7
		end
		if not p1621 then
			p1621 = 0.3
		end
		if not BackgroundTargets then
			BackgroundTargets = p1618.BackgroundTargets
		end
		local t5191 = p1618.Library
		if t5191 then
			t5191 = p1618.Library.ScreenGui
		end
		if not t5191 then
			return
		end
		if p1618.BackgroundImages then
			for _, t5192 in pairs(p1618.BackgroundImages) do
				if t5192 and t5192.Parent then
					t5192:Destroy()
				end
			end
		end
		if p1618.OriginalTransparencies then
			for t5193, v5549 in pairs(p1618.OriginalTransparencies) do
				if t5193 and t5193.Parent then
					t5193.BackgroundTransparency = v5549
				end
			end
		end
		if p1618.FrameMonitor then
			p1618.FrameMonitor:Disconnect()
			p1618.FrameMonitor = nil
		end
		p1618.BackgroundImages = {}
		p1618.OriginalTransparencies = {}
		p1618.ProcessedFrames = {}
		local BackgroundColor = p1618.Library.BackgroundColor
		local MainColor = p1618.Library.MainColor
		local v5550, DefaultBackgroundAssetId, v5551, v5552, v5553
		if p1619 == "__LarpantirX_default__" then
			v5553 = p1620
			v5552 = p1621
			v5551 = BackgroundTargets
			DefaultBackgroundAssetId = p1618.DefaultBackgroundAssetId
		else
			local v5554 = p1618.BackgroundImageFolder .. "/" .. p1619
			if not isfile(v5554) then
				if p1618.Library then
					p1618.Library:Notify("file not found")
				end
				return
			end
			if getcustomasset then
				local v5555, v5556
				v5556, v5555 = pcall(getcustomasset, v5554)
				if v5556 and v5555 then
					v5550 = v5555
				end
			end
			if not (v5550 or not getsynasset) then
				local v5557, v5558
				v5558, v5557 = pcall(getsynasset, v5554)
				if v5558 and v5557 then
					v5550 = v5557
				end
			end
			v5553 = p1620
			v5552 = p1621
			v5551 = BackgroundTargets
			DefaultBackgroundAssetId = v5550
			if not v5550 then
				if p1618.Library then
					p1618.Library:Notify("executor not supported")
				end
				return
			end
		end
		p1618.CurrentFileName = p1619
		p1618.CurrentImageUrl = DefaultBackgroundAssetId
		p1618.CurrentImageTransparency = v5553
		p1618.CurrentBoxTransparency = v5552
		p1618.BackgroundTargets = v5551

		local function f1856(p1622)
			local BackgroundColor3 = p1622.BackgroundColor3

			local function f1857(p1623, p1624)
				local v5559
				v5559 = math.abs(p1623.R - p1624.R) < 0.02
				if v5559 then
					v5559 = math.abs(p1623.G - p1624.G) < 0.02
				end
				if v5559 then
					v5559 = math.abs(p1623.B - p1624.B) < 0.02
				end
				return v5559
			end

			if f1857(BackgroundColor3, BackgroundColor) then
				return "window"
			end
			if f1857(BackgroundColor3, MainColor) then
				return "panels"
			end
			return nil
		end

		local function f1858(p1625)
			if p1618.ProcessedFrames[p1625] then
				return
			end
			if 1 <= p1625.BackgroundTransparency then
				return
			end
			local v5560 = f1856(p1625)
			if not (v5560 and v5551[v5560]) then
				return
			end
			if p1625.AbsoluteSize.X * p1625.AbsoluteSize.Y < 5000 then
				return
			end
			if p1625:FindFirstChild("BackgroundImage") then
				return
			end
			p1618.ProcessedFrames[p1625] = true
			if not p1618.OriginalTransparencies[p1625] then
				p1618.OriginalTransparencies[p1625] = p1625.BackgroundTransparency
			end
			p1625.BackgroundTransparency = v5552
			local v5561 = Instance.new("ImageLabel")
			v5561.Name = "BackgroundImage"
			v5561.BackgroundTransparency = 1
			v5561.ImageTransparency = v5553
			v5561.Size = UDim2.new(1, 0, 1, 0)
			v5561.Position = UDim2.new(0, 0, 0, 0)
			v5561.ScaleType = Enum.ScaleType.Crop
			v5561.Image = DefaultBackgroundAssetId
			local v5562 = Options
			if v5562 then
				v5562 = Options.BackgroundImageColor
			end
			v5562 = v5562 and Options.BackgroundImageColor.Value or
				Color3.fromRGB(255, 255, 255)
			v5561.ImageColor3 = v5562
			v5561.BorderSizePixel = 0
			v5561.ZIndex = 0
			v5561.Parent = p1625
			table.insert(p1618.BackgroundImages, v5561)
		end

		local f1859

		f1859 = function(p1626, p1627)
			if 25 < p1627 then
				return
			end
			for _, t5194 in pairs(p1626:GetChildren()) do
				if (t5194:IsA("Frame") or t5194:IsA("ScrollingFrame")) and t5194.Visible then
					f1858(t5194)
					f1859(t5194, p1627 + 1)
				end
			end
		end

		f1859(t5191, 0)

		local function f1860(p1628)
			if not p1618.CurrentImageUrl then
				return
			end
			if (p1628:IsA("Frame") or p1628:IsA("ScrollingFrame")) and p1628.Visible then
				task.wait(0.1)
				if p1618.CurrentImageUrl then
					f1858(p1628)
				end
			end
		end

		p1618.FrameMonitor = t5191.DescendantAdded:Connect(f1860)
		local v5563 = t5191

		local function f1861()
			while p1618.CurrentImageUrl do
				task.wait(0.5)
				if not p1618.CurrentImageUrl then
					break
				end
				f1859(v5563, 0)
			end
		end

		task.spawn(f1861)
	end

	function t5181:RemoveBackgroundImage()
		self.CurrentImageUrl = nil
		if self.FrameMonitor then
			self.FrameMonitor:Disconnect()
			self.FrameMonitor = nil
		end
		if self.BackgroundImages then
			for _, t5195 in pairs(self.BackgroundImages) do
				if t5195 and t5195.Parent then
					t5195:Destroy()
				end
			end
			self.BackgroundImages = {}
		end
		if self.OriginalTransparencies then
			for t5196, v5564 in pairs(self.OriginalTransparencies) do
				if t5196 and t5196.Parent then
					t5196.BackgroundTransparency = v5564
				end
			end
			self.OriginalTransparencies = {}
		end
		self.BackgroundFrames = nil
		self.CurrentFileName = nil
		self.CurrentBoxTransparency = nil
		self.CurrentImageTransparency = nil
		self.ProcessedFrames = {}
	end

	function t5181.RefreshBackground(p1629)
		local v5565 = p1629.CurrentFileName
		if not v5565 then
			v5565 = p1629._lastFileName
		end
		if not v5565 then
			v5565 = "__LarpantirX_default__"
		end
		local t5197 = {}
		local v5566 = Toggles
		if v5566 then
			v5566 = Toggles.ThemeManager_BGWindow
		end
		v5566 = v5566 and Toggles.ThemeManager_BGWindow.Value or false
		t5197.window = v5566
		local v5567 = Toggles
		if v5567 then
			v5567 = Toggles.ThemeManager_BGPanels
		end
		v5567 = v5567 and Toggles.ThemeManager_BGPanels.Value or false
		t5197.panels = v5567
		if not (t5197.window or t5197.panels) then
			p1629._lastFileName = v5565
			p1629._lastImageTransparency = p1629.CurrentImageTransparency
			p1629._lastBoxTransparency = p1629.CurrentBoxTransparency
			p1629:RemoveBackgroundImage()
			return
		end
		local SetBackgroundImage = p1629.SetBackgroundImage
		local v5568 = p1629.CurrentImageTransparency
		if not v5568 then
			v5568 = p1629._lastImageTransparency
		end
		if not v5568 then
			v5568 = 0.6
		end
		local v5569 = p1629.CurrentBoxTransparency
		if not v5569 then
			v5569 = p1629._lastBoxTransparency
		end
		if not v5569 then
			v5569 = 0.25
		end
		SetBackgroundImage(p1629, v5565, v5568, v5569, t5197)
	end

	function t5181:GetBackgroundConfig()
		local t5198 = {}
		local v5570 = self.CurrentFileName
		if not v5570 then
			v5570 = "__LarpantirX_default__"
		end
		t5198.fileName = v5570
		local CurrentImageTransparency = self.CurrentImageTransparency
		if not CurrentImageTransparency then
			CurrentImageTransparency = 0.6
		end
		t5198.transparency = CurrentImageTransparency
		local CurrentBoxTransparency = self.CurrentBoxTransparency
		if not CurrentBoxTransparency then
			CurrentBoxTransparency = 0.25
		end
		t5198.boxTransparency = CurrentBoxTransparency
		local v5571 = self.BackgroundTargets
		if not v5571 then
			v5571 = { window = true, panels = true }
		end
		t5198.targets = v5571
		local v5572 = Options
		if v5572 then
			v5572 = Options.BackgroundImageColor
		end
		v5572 = v5572 and
			{
				R = Options.BackgroundImageColor.Value.R,
				G = Options.BackgroundImageColor.Value.G,
				B = Options.BackgroundImageColor.Value.B
			} or { R = 1, G = 1, B = 1 }
		t5198.imageColor = v5572
		return t5198
	end

	function t5181:ApplyBackgroundConfig(p1630)
		if not p1630 then
			return
		end
		local v5573, v5574
		if p1630.targets then
			self.BackgroundTargets = p1630.targets
			if Toggles and Toggles.ThemeManager_BGWindow then
				local ThemeManager_BGWindow = Toggles.ThemeManager_BGWindow
				local SetValue = ThemeManager_BGWindow.SetValue
				v5574 = not (p1630.targets.window == false)
				SetValue(ThemeManager_BGWindow, v5574)
			end
			if Toggles and Toggles.ThemeManager_BGPanels then
				local ThemeManager_BGPanels = Toggles.ThemeManager_BGPanels
				local SetValue2 = ThemeManager_BGPanels.SetValue
				v5573 = not (p1630.targets.panels == false)
				SetValue2(ThemeManager_BGPanels, v5573)
			end
		end
		if p1630.transparency and Options and Options.ThemeManager_BackgroundTransparency then
			Options.ThemeManager_BackgroundTransparency:SetValue(p1630.transparency)
		end
		if p1630.boxTransparency and Options and Options.ThemeManager_BoxTransparency then
			Options.ThemeManager_BoxTransparency:SetValue(p1630.boxTransparency)
		end
		if p1630.imageColor and Options and Options.BackgroundImageColor then
			Options.BackgroundImageColor:SetValueRGB(Color3.new(
				p1630.imageColor.R,
				p1630.imageColor.G,
				p1630.imageColor.B
			))
		end
		local t5199 = p1630.targets
		if not t5199 then
			t5199 = { window = true, panels = true }
		end
		if t5199.window or t5199.panels then
			local SetBackgroundImage2 = self.SetBackgroundImage
			local v5575 = p1630.fileName
			if not v5575 then
				v5575 = "__LarpantirX_default__"
			end
			local transparency = p1630.transparency
			if not transparency then
				transparency = 0.6
			end
			local boxTransparency = p1630.boxTransparency
			if not boxTransparency then
				boxTransparency = 0.25
			end
			SetBackgroundImage2(self, v5575, transparency, boxTransparency, t5199)
		end
	end

	function t5181:ApplyTheme(p1631)
		local GetCustomTheme = self:GetCustomTheme(p1631)
		local t5200
		if GetCustomTheme then
			t5200 = GetCustomTheme
		else
			t5200 = self.BuiltInThemes[p1631]
		end
		if not t5200 then
			return
		end
		local v5576
		if GetCustomTheme then
			v5576 = GetCustomTheme
		else
			v5576 = t5200[2]
		end
		local _ = next
		local v5577 = nil
		while true do
			local t5201
			v5577, t5201 = next(v5576, v5577)
			if v5577 == nil then
				break
			end
			if v5577 ~= "background" then
				if type(t5201) == "string" then
					self.Library[v5577] = Color3.fromHex(t5201)
					if Options[v5577] then
						Options[v5577]:SetValueRGB(Color3.fromHex(t5201))
					end
				elseif type(t5201) == "table" and t5201.hue then
					self.Library[v5577] = Color3.fromHSV(t5201.hue, t5201.sat, t5201.vib)
					if Options[v5577] then
						Options[v5577].Rainbow = t5201.rainbow
						local t5202 = Options[v5577]
						local SetValue3 = t5202.SetValue
						local v5578 = table.create(3)
						local hue = t5201.hue
						local vib = t5201.vib
						v5578[1] = hue
						v5578[2] = vib
						v5578[3] = nil
						SetValue3(t5202, v5578, t5201.transparency)
						Options[v5577]:Display()
					end
				end
			end
		end
		self:ThemeUpdate()
		local background3 = nil
		if GetCustomTheme and GetCustomTheme.background then
			background3 = GetCustomTheme.background
		end
		local v5579 = background3
		if background3 then
			local function f1862()
				task.wait(0.5)
				self:ApplyBackgroundConfig(v5579)
			end

			task.spawn(f1862)
		end
	end

	function t5181:ThemeUpdate()
		local t5203 = {
			"FontColor",
			"MainColor",
			"AccentColor",
			"BackgroundColor",
			"OutlineColor",
			"RiskColor",
			"IndevColor",
			"UnsafeColor"
		}
		local _ = next
		local v5580 = nil
		while true do
			local v5581
			v5580, v5581 = next(t5203, v5580)
			if v5580 == nil then
				break
			end
			if Options and Options[v5581] then
				self.Library[v5581] = Options[v5581].Value
			end
		end
		self.Library.AccentColorDark = self.Library:GetDarkerColor(self.Library.AccentColor)
		self.Library:UpdateColorsUsingRegistry()
	end

	function t5181:LoadDefault()
		local Custom = "Custom"
		local DefaultTheme = isfile(self.Folder .. "/default.txt")
		if DefaultTheme then
			DefaultTheme = readfile(self.Folder .. "/default.txt")
		end
		if DefaultTheme then
			if not (self.BuiltInThemes[DefaultTheme] or self:GetCustomTheme(DefaultTheme)) then
				DefaultTheme = Custom
			end
		elseif self.BuiltInThemes[self.DefaultTheme] then
			DefaultTheme = self.DefaultTheme
		else
			DefaultTheme = Custom
		end
		self:ApplyTheme(DefaultTheme)
	end

	function t5181.SaveDefault(p1632, p1633)
		writefile(p1632.Folder .. "/default.txt", p1633)
	end

	function t5181.SaveBackgroundSettings(p1634)
		local GetBackgroundConfig = p1634:GetBackgroundConfig()
		writefile(
			p1634.Folder .. "/background.txt",
			httpService8:JSONEncode(GetBackgroundConfig)
		)
	end

	function t5181:CreateThemeManager(p1635)
		local AddLabel = p1635:AddLabel("Background color")
		local AddColorPicker21 = AddLabel.AddColorPicker
		local t5204 = { Default = self.Library.BackgroundColor }
		AddColorPicker21(AddLabel, "BackgroundColor", t5204)
		local AddLabel2 = p1635:AddLabel("Main color")
		local AddColorPicker22 = AddLabel2.AddColorPicker
		local t5205 = { Default = self.Library.MainColor }
		AddColorPicker22(AddLabel2, "MainColor", t5205)
		local AddLabel3 = p1635:AddLabel("Accent color")
		local AddColorPicker23 = AddLabel3.AddColorPicker
		local t5206 = { Default = self.Library.AccentColor }
		AddColorPicker23(AddLabel3, "AccentColor", t5206)
		local AddLabel4 = p1635:AddLabel("Outline color")
		local AddColorPicker24 = AddLabel4.AddColorPicker
		local t5207 = { Default = self.Library.OutlineColor }
		AddColorPicker24(AddLabel4, "OutlineColor", t5207)
		local AddLabel5 = p1635:AddLabel("Font color")
		local AddColorPicker25 = AddLabel5.AddColorPicker
		local t5208 = { Default = self.Library.FontColor }
		AddColorPicker25(AddLabel5, "FontColor", t5208)
		local AddLabel6 = p1635:AddLabel("Risk color")
		local AddColorPicker26 = AddLabel6.AddColorPicker
		local t5209 = { Default = self.Library.RiskColor }
		AddColorPicker26(AddLabel6, "RiskColor", t5209)
		local AddLabel7 = p1635:AddLabel("Indev color")
		local AddColorPicker27 = AddLabel7.AddColorPicker
		local t5210 = { Default = self.Library.IndevColor }
		AddColorPicker27(AddLabel7, "IndevColor", t5210)
		local AddLabel8 = p1635:AddLabel("Unsafe color")
		local AddColorPicker28 = AddLabel8.AddColorPicker
		local t5211 = { Default = self.Library.UnsafeColor }
		AddColorPicker28(AddLabel8, "UnsafeColor", t5211)
		t5181:LoadDefault()

		local function f1863()
			self:ThemeUpdate()
		end

		Options.BackgroundColor:OnChanged(f1863)
		Options.MainColor:OnChanged(f1863)
		Options.AccentColor:OnChanged(f1863)
		Options.OutlineColor:OnChanged(f1863)
		Options.FontColor:OnChanged(f1863)
		if Options.RiskColor then
			Options.RiskColor:OnChanged(f1863)
		end
		if Options.IndevColor then
			Options.IndevColor:OnChanged(f1863)
		end
		if Options.UnsafeColor then
			Options.UnsafeColor:OnChanged(f1863)
		end
	end

	function t5181:GetCustomTheme(p1636)
		local v5582 = self.Folder .. "/" .. p1636
		if not isfile(v5582) then
			return nil
		end
		local v5583 = readfile(v5582)
		local v5584, v5585
		v5585, v5584 = pcall(httpService8.JSONDecode, httpService8, v5583)
		if v5585 then
			return v5584
		end
		return nil
	end

	function t5181.SaveCustomTheme(p1637, p1638)
		if p1638:gsub(" ", "") == "" then
			return (p1637.Library:Notify("enter a theme name", 3))
		end
		local t5212 = {}
		local t5213 = {
			"FontColor",
			"MainColor",
			"AccentColor",
			"BackgroundColor",
			"OutlineColor",
			"RiskColor",
			"IndevColor",
			"UnsafeColor"
		}
		local _ = next
		local v5586 = nil
		while true do
			local v5587
			v5586, v5587 = next(t5213, v5586)
			if v5586 == nil then
				break
			end
			local t5214 = Options[v5587]
			local t5215 = {
				type = "ColorPicker",
				hue = t5214.Hue,
				sat = t5214.Sat,
				vib = t5214.Vib,
				transparency = t5214.Transparency,
				rainbow = t5214.Rainbow
			}
			t5212.AccentColor = t5215
		end
		t5212.background = p1637:GetBackgroundConfig()
		writefile(p1637.Folder .. "/" .. p1638 .. ".json", httpService8:JSONEncode(t5212))
	end

	function t5181.ReloadCustomThemes(p1639)
		local t5216 = listfiles(p1639.Folder)
		local v5588 = 0
		local stack30 = {}
		while true do
			v5588 = v5588 + 1
			if not (v5588 <= #t5216) then
				break
			end
			local v5589 = t5216[v5588]
			if v5589:sub(-5) == ".json" then
				local find5 = v5589:find(".json", 1, true)
				local sub11 = v5589:sub(find5, find5)
				while not (sub11 == "/" or sub11 == "\\" or sub11 == "") do
					find5 = find5 - 1
					sub11 = v5589:sub(find5, find5)
				end
				if sub11 == "/" or sub11 == "\\" then
					table.insert(stack30, v5589:sub(find5 + 1))
				end
			end
		end
		return stack30
	end

	function t5181:SetLibrary(p1640)
		self.Library = p1640
	end

	function t5181:BuildFolderTree()
		if not isfolder("LarpantirX") then
			makefolder("LarpantirX")
		end
		if not isfolder(self.Folder) then
			makefolder(self.Folder)
		end
		if not isfolder(self.BackgroundImageFolder) then
			makefolder(self.BackgroundImageFolder)
		end
	end

	function t5181:SetFolder(p1641)
		self.Folder = p1641
		self:BuildFolderTree()
	end

	function t5181:CreateGroupBox(p1642)
		assert(self.Library, "Must set ThemeManager.Library first!")
		return (p1642:AddLeftGroupbox("Theme Manager"))
	end

	function t5181:ApplyToTab(p1643)
		assert(self.Library, "Must set ThemeManager.Library first!")
		local CreateGroupBox = self:CreateGroupBox(p1643)
		self:CreateThemeManager(CreateGroupBox)
		return CreateGroupBox
	end

	function t5181.ApplyToGroupbox(p1644, p1645)
		assert(p1644.Library, "Must set ThemeManager.Library first!")
		p1644:CreateThemeManager(p1645)
	end

	t5181:BuildFolderTree()
	return t5181
