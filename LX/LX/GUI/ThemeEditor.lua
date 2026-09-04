	LPH_ATTRIBUTES(VM(NONE))
	local httpService10 = game:GetService("HttpService")
	game:GetService("TweenService")
	local userInputService9 = game:GetService("UserInputService")
	local players72 = game:GetService("Players")
	local t5308 = {
		Library = nil,
		ThemeManager = nil,
		Visible = false,
		Panel = nil,
		ImageFolder = "LarpantirX/BackgroundImage",
		ExportFolder = "LarpantirX/Themes",
		AvailableImages = {},
		GalleryCells = {},
		SelectedImage = nil,
		PlacementMode = false,
		HoveredFrame = nil
	}
	local t5309 = { enabled = false, fileName = nil, transparency = 0.6, boxTransparency = 0.25 }
	local t5310 = { 1, 1, 1 }
	t5309.imageColor = t5310
	t5308.GlobalConfig = t5309
	t5308.FrameOverrides = {}
	t5308.AppliedLabels = {}
	t5308.OriginalTransparencies = {}
	t5308.TrueOriginals = {}
	t5308.MonitorActive = false
	local v5657 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local t5311 = {
		"BackgroundColor",
		"MainColor",
		"AccentColor",
		"OutlineColor",
		"FontColor",
		"RiskColor",
		"IndevColor",
		"UnsafeColor"
	}
	local t5312 = {
		BackgroundColor = "BG",
		MainColor = "Main",
		AccentColor = "Accent",
		OutlineColor = "Outline",
		FontColor = "Font",
		RiskColor = "Risk",
		IndevColor = "Indev",
		UnsafeColor = "Unsafe"
	}

	local function f1909(p1679)
		local function f1910()
			if crypt and crypt.base64encode then
				return (crypt.base64encode(p1679))
			end
			if crypt and crypt.base64 and crypt.base64.encode then
				return (crypt.base64.encode(p1679))
			end
		end

		local v5658, v5659
		v5659, v5658 = pcall(f1910)
		if v5659 and v5658 then
			return v5658
		end

		local function f1911(p1680)
			local v5660 = ""
			local byte4 = p1680:byte()
			local v5661 = 9
			local v5662
			while true do
				v5661 = v5661 + -1
				if not (1 <= v5661) then
					break
				end
				v5662 = 0 < byte4 % 2 ^ v5661 - byte4 % 2 ^ (v5661 - 1) and "1" or "0"
				v5660 = v5660 .. v5662
			end
			return v5660
		end

		local function f1912(p1681)
			if #p1681 < 6 then
				return ""
			end
			local v5663 = 0
			local v5664 = 0
			local v5665
			while true do
				v5664 = v5664 + 1
				if not (v5664 <= 6) then
					break
				end
				v5665 = p1681:sub(v5664, v5664) == "1" and 2 ^ (6 - v5664) or 0
				v5663 = v5663 + v5665
			end
			return (v5657:sub(v5663 + 1, v5663 + 1))
		end

		local gsub10 = (p1679:gsub(".", f1911) .. "0000"):gsub("%d%d%d?%d?%d?%d?", f1912)
		local t5313 = { "", "==", "=" }
		return gsub10 .. t5313[#p1679 % 3 + 1]
	end

	local function f1913(gsub11)
		local function f1914()
			if crypt and crypt.base64decode then
				return (crypt.base64decode(gsub11))
			end
			if crypt and crypt.base64 and crypt.base64.decode then
				return (crypt.base64.decode(gsub11))
			end
		end

		local v5666, v5667
		v5667, v5666 = pcall(f1914)
		if v5667 and v5666 then
			return v5666
		end
		gsub11 = gsub11:gsub("[^" .. v5657 .. "=]", "")

		local function f1915(p1682)
			if p1682 == "=" then
				return ""
			end
			local v5668 = ""
			local v5669 = v5657:find(p1682) - 1
			local v5670 = 7
			local v5671
			while true do
				v5670 = v5670 + -1
				if not (1 <= v5670) then
					break
				end
				v5671 = 0 < v5669 % 2 ^ v5670 - v5669 % 2 ^ (v5670 - 1) and "1" or "0"
				v5668 = v5668 .. v5671
			end
			return v5668
		end

		local function f1916(p1683)
			if #p1683 ~= 8 then
				return ""
			end
			local v5672 = 0
			local v5673 = 0
			local v5674
			while true do
				v5673 = v5673 + 1
				if not (v5673 <= 8) then
					break
				end
				v5674 = p1683:sub(v5673, v5673) == "1" and 2 ^ (8 - v5673) or 0
				v5672 = v5672 + v5674
			end
			return (string.char(v5672))
		end

		return (gsub11:gsub(".", f1915):gsub("%d%d%d?%d?%d?%d?%d?%d?", f1916))
	end

	local function f1917(p1684)
		local v5675 = 0
		local v5676 = 0
		local v5677 = math.min(#p1684, 2048)
		for index55 = 1, v5677 do
			v5675 = (v5675 * 31 + string.byte(p1684, index55)) % 2147483647
		end
		local v5678 = math.max(1, #p1684 - 2047) - 1
		while true do
			v5678 = v5678 + 1
			if not (v5678 <= #p1684) then
				break
			end
			v5676 = (v5676 * 37 + string.byte(p1684, v5678)) % 2147483647
		end
		return (string.format("%07x%07x%04x", v5675, v5676, #p1684 % 65536))
	end

	local t5314 = {}

	local function f1918(p1685)
		if t5314[p1685] then
			return t5314[p1685]
		end
		if not isfile(p1685) then
			return nil
		end
		local v5679 = nil
		if getcustomasset then
			local v5680, v5681
			v5681, v5680 = pcall(getcustomasset, p1685)
			if v5681 and v5680 then
				v5679 = v5680
			end
		end
		if not (v5679 or not getsynasset) then
			local v5682, v5683
			v5683, v5682 = pcall(getsynasset, p1685)
			if v5683 and v5682 then
				v5679 = v5682
			end
		end
		if v5679 then
			t5314[p1685] = v5679
		end
		return v5679
	end

	local function f1919(Parent17)
		local stack32 = {}
		local v5684 = t5308.Library
		if v5684 then
			v5684 = t5308.Library.ScreenGui
		end
		while Parent17 and Parent17 ~= v5684 do
			table.insert(stack32, 1, Parent17.Name .. ":" .. Parent17.ClassName)
			Parent17 = Parent17.Parent
		end
		return (table.concat(stack32, "/"))
	end

	local function f1920(p1686)
		local Name17 = p1686.Name
		if Name17 == "Frame" or Name17 == "" then
			local Parent18 = p1686.Parent
			if Parent18 then
				return Parent18.Name .. ">" .. p1686.ClassName
			end
		end
		return Name17
	end

	function t5308:ScanImages()
		self.AvailableImages = {}
		local t5315 = { png = true, jpg = true, jpeg = true, webp = true, bmp = true }
		local f1921 = isfolder(self.ImageFolder)
		if not f1921 then
			return
		end
		local items34, v5685
		v5685, items34 = pcall(listfiles, self.ImageFolder)  -- FIX: f1921 holds isfolder's boolean; slot reused for pcall
		if not v5685 then
			return
		end
		for _, v5686 in ipairs(items34) do
			if not isfolder(v5686) then
				local match10 = v5686:match("[/\\]([^/\\]+)$")
				if not match10 then
					match10 = v5686
				end
				local match11 = match10:match("%.([^%.]+)$")
				if match11 and t5315[match11:lower()] then
					local v5687 = self.ImageFolder .. "/" .. match10
					local v5688 = f1918(v5687)
					if v5688 then
						local _ = table.insert
						local AvailableImages = self.AvailableImages
						local t5316 = { name = match10, path = v5687, url = v5688 }
						table.insert(AvailableImages, t5316)
					end
				end
			end
		end

		local function f1922(p1687, p1688)
			local v5689
			v5689 = p1687.name < p1688.name
			return v5689
		end

		table.sort(self.AvailableImages, f1922)
	end

	function t5308.GetConfigForFrame(p1689, p1690)
		local v5690 = f1919(p1690)
		local t5317 = p1689.FrameOverrides[v5690]
		if t5317 and t5317.fileName then
			return t5317
		end
		if p1689.GlobalConfig.enabled and p1689.GlobalConfig.fileName then
			return p1689.GlobalConfig
		end
		return nil
	end

	local function f1923(p1691, p1692)
		if not p1692 then
			return false
		end
		local IsDescendantOf
		IsDescendantOf = p1691 == p1692
		if not IsDescendantOf then
			IsDescendantOf = p1691:IsDescendantOf(p1692)
		end
		return IsDescendantOf
	end

	function t5308:ApplyAll()
		local ScreenGui = self.Library.ScreenGui
		if not ScreenGui then
			return
		end
		self:RemoveAll(true)
		local Panel = self.Panel

		local function f1924(p1693)
			if f1923(p1693, Panel) then
				return
			end
			if 1 <= p1693.BackgroundTransparency then
				return
			end
			if p1693:FindFirstChild("_TE_BG") then
				return
			end
			local GlobalConfig = self.FrameOverrides[f1919(p1693)]
			if not (GlobalConfig and GlobalConfig.fileName) then
				if 10 <= p1693.ZIndex then
					return
				end
				if p1693.AbsoluteSize.X * p1693.AbsoluteSize.Y < 8000 then
					return
				end
				if self.GlobalConfig.enabled and self.GlobalConfig.fileName then
					GlobalConfig = self.GlobalConfig
				else
					GlobalConfig = nil
				end
			end
			if not GlobalConfig then
				return
			end
			local v5691 = f1918(self.ImageFolder .. "/" .. GlobalConfig.fileName)
			if not v5691 then
				return
			end
			if self.TrueOriginals[p1693] == nil then
				self.TrueOriginals[p1693] = p1693.BackgroundTransparency
			end
			self.OriginalTransparencies[p1693] = self.TrueOriginals[p1693]
			local boxTransparency2 = GlobalConfig.boxTransparency
			if not boxTransparency2 then
				boxTransparency2 = 0.25
			end
			p1693.BackgroundTransparency = boxTransparency2
			local v5692 = Instance.new("ImageLabel")
			v5692.Name = "_TE_BG"
			v5692.BackgroundTransparency = 1
			local transparency2 = GlobalConfig.transparency
			if not transparency2 then
				transparency2 = 0.6
			end
			v5692.ImageTransparency = transparency2
			v5692.Size = UDim2.new(1, 0, 1, 0)
			v5692.ScaleType = Enum.ScaleType.Crop
			v5692.Image = v5691
			local new27 = Color3.new
			local v5693 = GlobalConfig.imageColor and GlobalConfig.imageColor[1] or 1
			local v5694 = GlobalConfig.imageColor and GlobalConfig.imageColor[2] or 1
			local v5695 = GlobalConfig.imageColor and GlobalConfig.imageColor[3] or 1
			v5692.ImageColor3 = new27(v5693, v5694, v5695)
			v5692.BorderSizePixel = 0
			v5692.ZIndex = 0
			v5692.Parent = p1693
			self.AppliedLabels[p1693] = v5692
		end

		local f1925

		f1925 = function(p1694, p1695)
			if 30 < p1695 then
				return
			end
			for _, t5318 in pairs(p1694:GetChildren()) do
				if not (f1923(t5318, Panel) or
					not ((t5318:IsA("Frame") or t5318:IsA("ScrollingFrame")) and t5318.Visible)) then
					f1924(t5318)
					f1925(t5318, p1695 + 1)
				end
			end
		end

		f1925(ScreenGui, 0)
		self:StartMonitor()
		self:SaveConfig()
	end

	function t5308:RemoveAll(p1696)
		self.MonitorActive = false
		for _, t5319 in pairs(self.AppliedLabels) do
			if t5319 and t5319.Parent then
				t5319:Destroy()
			end
		end
		for t5320, v5696 in pairs(self.OriginalTransparencies) do
			if t5320 and t5320.Parent then
				t5320.BackgroundTransparency = v5696
			end
		end
		self.AppliedLabels = {}
		self.OriginalTransparencies = {}
		if not p1696 then
			self:SaveConfig()
			self:SetStatus("Cleared all backgrounds")
		end
	end

	function t5308:AssignToFrame(p1697)
		if not self.SelectedImage then
			return (self:SetStatus("Select an image first"))
		end
		local v5697 = f1919(p1697)
		local FrameOverrides = self.FrameOverrides
		local t5321 = {
			fileName = self.SelectedImage,
			transparency = self.GlobalConfig.transparency,
			boxTransparency = self.GlobalConfig.boxTransparency,
			imageColor = self.GlobalConfig.imageColor
		}
		FrameOverrides[v5697] = t5321
		self:ApplyAll()
		self:SetStatus("Assigned to: " .. f1920(p1697))
	end

	function t5308.RemoveFromFrame(p1698, p1699)
		local v5698 = f1919(p1699)
		p1698.FrameOverrides[v5698] = nil
		p1698:ApplyAll()
		p1698:SetStatus("Removed override from: " .. f1920(p1699))
	end

	function t5308:SetGlobal()
		if not self.SelectedImage then
			return (self:SetStatus("Select an image first"))
		end
		self.GlobalConfig.enabled = true
		self.GlobalConfig.fileName = self.SelectedImage
		self:ApplyAll()
		self:SetStatus("Global: " .. self.SelectedImage)
	end

	function t5308:ClearGlobal()
		self.GlobalConfig.enabled = false
		self.GlobalConfig.fileName = nil
		self:ApplyAll()
		self:SetStatus("Global cleared")
	end

	function t5308:StartMonitor()
		if self.MonitorActive then
			return
		end
		self.MonitorActive = true
		local ScreenGui2 = self.Library.ScreenGui
		local Panel2 = self.Panel

		local function f1926()
			local f1927
			while self.MonitorActive do
				task.wait(0.15)
				if not (self.MonitorActive and ScreenGui2) then
					break
				end

				f1927 = function(p1700, p1701)
					if 30 < p1701 then
						return
					end
					for _, t5322 in pairs(p1700:GetChildren()) do
						if not (f1923(t5322, Panel2) or
							not ((t5322:IsA("Frame") or t5322:IsA("ScrollingFrame")) and t5322.Visible)) then
							if not (t5322:FindFirstChild("_TE_BG") or self.AppliedLabels[t5322] or
								not (t5322.BackgroundTransparency < 1)) then
								local GlobalConfig2 = self.FrameOverrides[f1919(t5322)]
								if not (GlobalConfig2 and GlobalConfig2.fileName) then
									if t5322.ZIndex < 10 and
										8000 <= t5322.AbsoluteSize.X * t5322.AbsoluteSize.Y and
										(self.GlobalConfig.enabled and
											self.GlobalConfig.fileName) then
										GlobalConfig2 = self.GlobalConfig
									else
										GlobalConfig2 = nil
									end
								end
								if GlobalConfig2 then
									local v5699 = f1918(self.ImageFolder ..
										"/" .. GlobalConfig2.fileName)
									if v5699 then
										if self.TrueOriginals[t5322] == nil then
											self.TrueOriginals[t5322] = t5322.BackgroundTransparency
										end
										self.OriginalTransparencies[t5322] = self.TrueOriginals[t5322]
										local boxTransparency3 = GlobalConfig2.boxTransparency
										if not boxTransparency3 then
											boxTransparency3 = 0.25
										end
										t5322.BackgroundTransparency = boxTransparency3
										local v5700 = Instance.new("ImageLabel")
										v5700.Name = "_TE_BG"
										v5700.BackgroundTransparency = 1
										local transparency3 = GlobalConfig2.transparency
										if not transparency3 then
											transparency3 = 0.6
										end
										v5700.ImageTransparency = transparency3
										v5700.Size = UDim2.new(1, 0, 1, 0)
										v5700.ScaleType = Enum.ScaleType.Crop
										v5700.Image = v5699
										local new28 = Color3.new
										local v5701 = GlobalConfig2.imageColor and
											GlobalConfig2.imageColor[1] or 1
										local v5702 = GlobalConfig2.imageColor and
											GlobalConfig2.imageColor[2] or 1
										local v5703 = GlobalConfig2.imageColor and
											GlobalConfig2.imageColor[3] or 1
										v5700.ImageColor3 = new28(v5701, v5702, v5703)
										v5700.BorderSizePixel = 0
										v5700.ZIndex = 0
										v5700.Parent = t5322
										self.AppliedLabels[t5322] = v5700
									end
								end
							end
							f1927(t5322, p1701 + 1)
						end
					end
				end

				f1927(ScreenGui2, 0)
			end
		end

		task.spawn(f1926)
	end

	function t5308.GetCurrentColors(p1702)
		local Library = p1702.Library
		local t5323 = {}
		for _, v5704 in ipairs(t5311) do
			t5323[v5704] = Library[v5704]
		end
		return t5323
	end

	function t5308:ApplyColors(items35)
		local Library2 = self.Library
		for v5705, t5324 in pairs(items35) do
			if typeof(t5324) == "Color3" then
				Library2[v5705] = t5324
				if Options and Options[v5705] then
					Options[v5705]:SetValueRGB(t5324)
				end
			elseif type(t5324) == "string" then
				local v5706 = Color3.fromHex(t5324)
				Library2[v5705] = v5706
				if Options and Options[v5705] then
					Options[v5705]:SetValueRGB(v5706)
				end
			elseif type(t5324) == "table" and t5324.hue then
				local fromHSV = Color3.fromHSV
				Library2[v5705] = fromHSV(fromHSV.hue, t5324.sat, t5324.vib)
				if Options and Options[v5705] then
					Options[v5705].Rainbow = t5324.rainbow
					local t5325 = Options[v5705]
					local SetValue6 = t5325.SetValue
					local v5707 = table.create(3)
					local hue3 = t5324.hue
					local sat2 = t5324.sat
					local vib3 = t5324.vib
					v5707[1] = hue3
					v5707[2] = sat2
					v5707[3] = nil
					SetValue6(t5325, v5707, vib3.transparency)
					Options[v5705]:Display()
				end
			end
		end
		if self.ThemeManager then
			self.ThemeManager:ThemeUpdate()
		end
		self:RefreshColorSwatches()
	end

	function t5308:RefreshColorSwatches()
		if not self.ColorSwatches then
			return
		end
		local Library3 = self.Library
		for v5708, t5326 in pairs(self.ColorSwatches) do
			if t5326.swatch and t5326.swatch.Parent and Library3[v5708] then
				t5326.swatch.BackgroundColor3 = Library3[v5708]
			end
		end
	end

	function t5308:SetupPlacementMode()
		local Library4 = self.Library
		local ScreenGui3 = Library4.ScreenGui
		if not ScreenGui3 then
			return
		end
		local f1928 = Library4.Create
		local t5327 = {
			Name = "_TE_Highlight",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(0, 0, 0, 0),
			ZIndex = 180,
			Visible = false,
			Parent = ScreenGui3
		}
		local v5709 = f1928(Library4, "Frame", t5327)
		local f1929 = Library4.Create
		local t5328 = {
			Color = Library4.AccentColor,
			Thickness = 2,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = v5709
		}
		f1929(Library4, "UIStroke", t5328)
		local f1930 = Library4.Create
		local t5329 = {
			BackgroundColor3 = Library4.AccentColor,
			BackgroundTransparency = 0.1,
			Size = UDim2.new(1, 0, 0, 16),
			Position = UDim2.new(0, 0, 0, -16),
			Text = "",
			TextColor3 = Color3.new(0, 0, 0),
			TextSize = 10,
			FontFace = Library4.Font,
			TextXAlignment = Enum.TextXAlignment.Center,
			ZIndex = 181,
			Parent = v5709
		}
		local v5710 = f1930(Library4, "TextLabel", t5329)
		local f1931 = Library4.Create
		local t5330 = { CornerRadius = UDim.new(0, 2), Parent = v5710 }
		f1931(Library4, "UICorner", t5330)
		self.HighlightBox = v5709
		self.HighlightLabel = v5710

		local function f1932(p1703)
			if not self.PlacementMode then
				return
			end
			if p1703.UserInputType ~= Enum.UserInputType.MouseMovement then
				return
			end
			local GetMouseLocation = userInputService9:GetMouseLocation()
			local FindFirstChildOfClass47 = players72.LocalPlayer:FindFirstChildOfClass("PlayerGui")
			if not FindFirstChildOfClass47 then
				return
			end
			local GetGuiObjectsAtPosition2 = FindFirstChildOfClass47:GetGuiObjectsAtPosition(
				GetMouseLocation.X,
				GetMouseLocation.Y - 36
			)
			local v5711, v5712, f1933
			f1933, v5712, v5711 = ipairs(GetGuiObjectsAtPosition2)
			local _leave112 = false
			local t5331
			while true do
				v5711, t5331 = f1933(v5712, v5711)
				if v5711 == nil then
					break
				end
				if (t5331:IsA("Frame") or t5331:IsA("ScrollingFrame")) and
					t5331:IsDescendantOf(ScreenGui3) and
					not (f1923(t5331, self.Panel) or t5331.Name == "_TE_Highlight") and
					not (t5331.Name == "_TE_Overlay" or 1 <= t5331.BackgroundTransparency) then
					_leave112 = true
					break
				end
			end
			if not _leave112 then
				t5331 = nil
			end
			if t5331 then
				self.HoveredFrame = t5331
				v5709.Position = UDim2.fromOffset(
					t5331.AbsolutePosition.X,
					t5331.AbsolutePosition.Y
				)
				v5709.Size = UDim2.fromOffset(
					t5331.AbsoluteSize.X,
					t5331.AbsoluteSize.Y
				)
				v5710.Text = f1920(t5331) ..
					" (" ..
						math.floor(t5331.AbsoluteSize.X) ..
							"x" .. math.floor(t5331.AbsoluteSize.Y) .. ")"
				v5709.Visible = true
			else
				self.HoveredFrame = nil
				v5709.Visible = false
			end
		end

		userInputService9.InputChanged:Connect(f1932)

		local function f1934(p1704)
			if not self.PlacementMode then
				return
			end
			if p1704.UserInputType == Enum.UserInputType.MouseButton1 then
				if self.HoveredFrame then
					self:AssignToFrame(self.HoveredFrame)
				end
				self:ExitPlacementMode()
			elseif p1704.UserInputType == Enum.UserInputType.MouseButton2 or
				p1704.KeyCode == Enum.KeyCode.Escape then
				self:ExitPlacementMode()
			end
		end

		userInputService9.InputBegan:Connect(f1934)
		local f1935 = Library4.Create
		local t5332 = {
			Name = "_TE_Overlay",
			BackgroundTransparency = 0.95,
			BackgroundColor3 = Color3.new(0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 170,
			Text = "",
			AutoButtonColor = false,
			Visible = false,
			Parent = ScreenGui3
		}
		self.Overlay = f1935(Library4, "TextButton", t5332)
	end

	function t5308:EnterPlacementMode()
		if not self.SelectedImage then
			return (self:SetStatus("Select an image first"))
		end
		self.PlacementMode = true
		if self.Overlay then
			self.Overlay.Visible = true
		end
		self:SetStatus("PLACE MODE: hover & click any frame (right-click/esc to cancel)")
	end

	function t5308:ExitPlacementMode()
		self.PlacementMode = false
		self.HoveredFrame = nil
		if self.Overlay then
			self.Overlay.Visible = false
		end
		if self.HighlightBox then
			self.HighlightBox.Visible = false
		end
		self:SetStatus("Ready")
	end

	local function f1936(token19)
		local v5713 = tonumber(token19)
		if not v5713 then
			v5713 = 0
		end
		if v5713 < 0 then
			return 0
		end
		if 255 < v5713 then
			return 255
		end
		return (math.floor(v5713 + 0.5))
	end

	local function f1937(p1705)
		if not p1705 then
			p1705 = ""
		end
		local gsub12 = p1705:gsub("#", ""):gsub("%s", "")
		if #gsub12 == 3 then
			gsub12 = gsub12:sub(1, 1) ..
				gsub12:sub(1, 1) ..
					gsub12:sub(2, 2) .. gsub12:sub(2, 2) .. gsub12:sub(3, 3) .. gsub12:sub(3, 3)
		end
		if #gsub12 ~= 6 then
			return nil
		end
		local v5714 = tonumber(gsub12:sub(1, 2), 16)
		local v5715 = tonumber(gsub12:sub(3, 4), 16)
		local v5716 = tonumber(gsub12:sub(5, 6), 16)
		if v5714 and v5715 and v5716 then
			return (Color3.fromRGB(v5714, v5715, v5716))
		end
		return nil
	end

	local function f1938(p1706)
		return (string.format(
			"%02x%02x%02x",
			math.floor(p1706.R * 255 + 0.5),
			math.floor(p1706.G * 255 + 0.5),
			math.floor(p1706.B * 255 + 0.5)
		))
	end

	function t5308:BuildInlineColorPicker(p1707)
		local Library5 = self.Library
		local f1939 = Library5.Create
		local t5333 = {
			Name = "InlineColorPicker",
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 70),
			LayoutOrder = 3,
			Visible = false,
			ZIndex = 203,
			Parent = p1707
		}
		local v5717 = f1939(Library5, "Frame", t5333)
		local f1940 = Library5.Create
		local t5334 = { CornerRadius = UDim.new(0, 3), Parent = v5717 }
		f1940(Library5, "UICorner", t5334)
		local f1941 = Library5.Create
		local t5335 = {
			Color = Color3.fromRGB(40, 40, 40),
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = v5717
		}
		f1941(Library5, "UIStroke", t5335)
		local f1942 = Library5.Create
		local t5336 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -28, 0, 14),
			Position = UDim2.new(0, 8, 0, 4),
			Text = "Editing",
			TextColor3 = Color3.fromRGB(170, 170, 170),
			TextSize = 10,
			FontFace = Library5.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 204,
			Parent = v5717
		}
		local v5718 = f1942(Library5, "TextLabel", t5336)
		local f1943 = Library5.Create
		local t5337 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 20, 0, 14),
			Position = UDim2.new(1, -22, 0, 4),
			Text = "X",
			TextColor3 = Color3.fromRGB(140, 140, 140),
			TextSize = 11,
			FontFace = Library5.Font,
			ZIndex = 204,
			Parent = v5717
		}

		local function f1944()
			self:CloseColorPicker()
		end

		f1943(Library5, "TextButton", t5337).MouseButton1Click:Connect(f1944)
		local f1945 = Library5.Create
		local t5338 = {
			BackgroundColor3 = Color3.new(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(0, 42, 0, 42),
			Position = UDim2.new(0, 8, 0, 22),
			ZIndex = 204,
			Parent = v5717
		}
		local v5719 = f1945(Library5, "Frame", t5338)
		local f1946 = Library5.Create
		local t5339 = { CornerRadius = UDim.new(0, 3), Parent = v5719 }
		f1946(Library5, "UICorner", t5339)
		local f1947 = Library5.Create
		local t5340 = { Color = Color3.fromRGB(55, 55, 55), Thickness = 1, Parent = v5719 }
		f1947(Library5, "UIStroke", t5340)

		local function f1948(p1708, p1709, p1710, p1711, p1712)
			local t5341 = Library5
			local f1949 = t5341.Create
			local t5342 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 14, 0, 18),
				Position = UDim2.new(0, p1709 - 12, 0, p1710),
				Text = p1708,
				TextColor3 = Color3.fromRGB(120, 120, 120),
				TextSize = 10,
				FontFace = Library5.Font,
				TextXAlignment = Enum.TextXAlignment.Right,
				ZIndex = 204,
				Parent = p1712
			}
			local v5720 = f1949(t5341, "TextLabel", t5342)
			local t5343 = Library5
			local f1950 = t5343.Create
			local t5344 = {
				BackgroundColor3 = Color3.fromRGB(14, 14, 14),
				BorderSizePixel = 0,
				Size = UDim2.new(0, p1711, 0, 18),
				Position = UDim2.new(0, p1709 + 4, 0, p1710),
				Text = "",
				PlaceholderText = "",
				TextColor3 = Color3.fromRGB(210, 210, 210),
				TextSize = 11,
				FontFace = Library5.Font,
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				ZIndex = 204,
				Parent = p1712
			}
			local v5721 = f1950(t5343, "TextBox", t5344)
			local t5345 = Library5
			local f1951 = t5345.Create
			local t5346 = { CornerRadius = UDim.new(0, 3), Parent = v5721 }
			f1951(t5345, "UICorner", t5346)
			local t5347 = Library5
			local f1952 = t5347.Create
			local t5348 = {
				PaddingLeft = UDim.new(0, 5),
				PaddingRight = UDim.new(0, 5),
				Parent = v5721
			}
			f1952(t5347, "UIPadding", t5348)
			local t5349 = Library5
			local f1953 = t5349.Create
			local t5350 = { Color = Color3.fromRGB(40, 40, 40), Thickness = 1, Parent = v5721 }
			f1953(t5349, "UIStroke", t5350)
			return v5721, v5720
		end

		local t5351 = f1948("#", 70, 24, 100, v5717)
		local t5352 = f1948("R", 70, 46, 28, v5717)
		local t5353 = f1948("G", 116, 46, 28, v5717)
		local t5354 = f1948("B", 162, 46, 28, v5717)

		local function f1954(p1713, p1714, p1715, p1716, p1717)
			local t5355 = Library5
			local f1955 = t5355.Create
			local t5356 = {
				BackgroundColor3 = Color3.fromRGB(28, 28, 28),
				BorderSizePixel = 0,
				Size = UDim2.new(0, p1716, 0, 18),
				Position = UDim2.new(0, p1714, 0, p1715),
				Text = p1713,
				TextColor3 = Color3.fromRGB(200, 200, 200),
				TextSize = 10,
				FontFace = Library5.Font,
				AutoButtonColor = false,
				ZIndex = 204,
				Parent = v5717
			}
			local t5357 = f1955(t5355, "TextButton", t5356)
			local t5358 = Library5
			local f1956 = t5358.Create
			local t5359 = { CornerRadius = UDim.new(0, 3), Parent = t5357 }
			f1956(t5358, "UICorner", t5359)
			local t5360 = Library5
			local f1957 = t5360.Create
			local t5361 = { Color = Color3.fromRGB(45, 45, 45), Thickness = 1, Parent = t5357 }
			f1957(t5360, "UIStroke", t5361)

			local function f1958()
				t5357.BackgroundColor3 = Library5.AccentColor
				t5357.TextColor3 = Color3.new(0, 0, 0)
			end

			t5357.MouseEnter:Connect(f1958)

			local function f1959()
				t5357.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
				t5357.TextColor3 = Color3.fromRGB(200, 200, 200)
			end

			t5357.MouseLeave:Connect(f1959)
			t5357.MouseButton1Click:Connect(p1717)
			return t5357
		end

		local function f1960()
			local SelectedColorField = self.SelectedColorField
			if not (SelectedColorField and Library5[SelectedColorField]) then
				return
			end
			if setclipboard then
				setclipboard("#" .. f1938(Library5[SelectedColorField]))
				self:SetStatus("Copied #" .. f1938(Library5[SelectedColorField]))
			end
		end

		f1954("Copy", 200, 24, 50, f1960)

		local function f1961()
			if not getclipboard then
				return
			end
			local v5722, v5723
			v5723, v5722 = pcall(getclipboard)
			if not (v5723 and v5722) then
				return
			end
			local v5724 = f1937(v5722)
			if v5724 then
				self:WriteColorToSelected(v5724)
			end
		end

		f1954("Paste", 254, 24, 50, f1961)

		local function f1962()
			local v5725 = f1937(t5351.Text)
			if v5725 then
				self:WriteColorToSelected(v5725)
			else
				self:SyncInlinePickerFromField()
			end
		end

		t5351.FocusLost:Connect(f1962)

		local function f1963()
			self:WriteColorToSelected((Color3.fromRGB(
				f1936(t5352.Text),
				f1936(t5353.Text),
				f1936(t5354.Text)
			)))
		end

		t5352.FocusLost:Connect(f1963)
		t5353.FocusLost:Connect(f1963)
		t5354.FocusLost:Connect(f1963)
		local t5362 = {
			panel = v5717,
			title = v5718,
			preview = v5719,
			hexBox = t5351,
			rBox = t5352,
			gBox = t5353,
			bBox = t5354
		}
		self.InlinePicker = t5362
	end

	function t5308:OpenColorPicker(p1718)
		if not self.InlinePicker then
			return
		end
		if self.SelectedColorField == p1718 and self.InlinePicker.panel.Visible then
			return (self:CloseColorPicker())
		end
		self.SelectedColorField = p1718
		self.InlinePicker.panel.Visible = true
		local title6 = self.InlinePicker.title
		local v5726 = t5312[p1718]
		if not v5726 then
			v5726 = p1718
		end
		title6.Text = "Editing: " .. v5726
		self:SyncInlinePickerFromField()
		self:HighlightSelectedSwatch()
	end

	function t5308:CloseColorPicker()
		if self.InlinePicker then
			self.InlinePicker.panel.Visible = false
		end
		self.SelectedColorField = nil
		self:HighlightSelectedSwatch()
	end

	function t5308:HighlightSelectedSwatch()
		local Library6 = self.Library
		local v5727, v5728, f1964
		f1964, v5728, v5727 = pairs(self.ColorSwatches)
		local v5729
		while true do
			local t5363
			v5727, t5363 = f1964(v5728, v5727)
			if v5727 == nil then
				break
			end
			if t5363.stroke then
				local stroke2 = self.stroke
				v5729 = v5727 == self.SelectedColorField and Library6.AccentColor or
					Color3.fromRGB(40, 40, 40)
				stroke2.Color = v5729
			end
		end
	end

	function t5308:SyncInlinePickerFromField()
		local SelectedColorField2 = self.SelectedColorField
		if not (SelectedColorField2 and self.InlinePicker) then
			return
		end
		local Options5 = Options
		if Options5 then
			Options5 = Options[SelectedColorField2]
		end
		Options5 = Options5 and Options[SelectedColorField2].Value or
			self.Library[SelectedColorField2]
		if not Options5 then
			Options5 = Color3.new(0, 0, 0)
		end
		self.InlinePicker.preview.BackgroundColor3 = Options5
		self.InlinePicker.hexBox.Text = "#" .. f1938(Options5)
		self.InlinePicker.rBox.Text = tostring(math.floor(Options5.R * 255 + 0.5))
		self.InlinePicker.gBox.Text = tostring(math.floor(Options5.G * 255 + 0.5))
		self.InlinePicker.bBox.Text = tostring(math.floor(Options5.B * 255 + 0.5))
	end

	function t5308:WriteColorToSelected(p1719)
		local SelectedColorField3 = self.SelectedColorField
		if not SelectedColorField3 then
			return
		end
		if Options and Options[SelectedColorField3] and Options[SelectedColorField3].SetValueRGB then
			Options[SelectedColorField3]:SetValueRGB(p1719)
		else
			self.Library[SelectedColorField3] = p1719
			if self.ColorSwatches[SelectedColorField3] then
				self.ColorSwatches[SelectedColorField3].swatch.BackgroundColor3 = p1719
			end
			if self.ThemeManager then
				self.ThemeManager:ThemeUpdate()
			end
		end
		self:SyncInlinePickerFromField()
		self:SaveConfig()
	end

	function t5308:BuildPresetsRow(p1720)
		local Library7 = self.Library
		local ThemeManager = self.ThemeManager
		local f1965 = Library7.Create
		local t5364 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 22),
			LayoutOrder = 4,
			ZIndex = 203,
			Parent = p1720
		}
		local v5730 = f1965(Library7, "Frame", t5364)
		local f1966 = Library7.Create
		local t5365 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 56, 1, 0),
			Text = "Presets",
			TextColor3 = Color3.fromRGB(110, 110, 110),
			TextSize = 10,
			FontFace = Library7.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 204,
			Parent = v5730
		}
		f1966(Library7, "TextLabel", t5365)
		local f1967 = Library7.Create
		local t5366 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, -56, 1, 0),
			Position = UDim2.new(0, 56, 0, 0),
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = Color3.fromRGB(60, 60, 60),
			ScrollingDirection = Enum.ScrollingDirection.X,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			ZIndex = 204,
			Parent = v5730
		}
		local v5731 = f1967(Library7, "ScrollingFrame", t5366)
		local f1968 = Library7.Create
		local t5367 = {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = v5731
		}
		f1968(Library7, "UIListLayout", t5367)
		if not (ThemeManager and ThemeManager.BuiltInThemes) then
			return
		end
		local items36 = {}
		for v5732, _ in pairs(ThemeManager.BuiltInThemes) do
			items36[#items36 + 1] = v5732
		end

		local function f1969(p1721, p1722)
			local v5733 = ThemeManager.BuiltInThemes[p1721][1]
			if not v5733 then
				v5733 = 99
			end
			local v5734 = ThemeManager.BuiltInThemes[p1722][1]
			if not v5734 then
				v5734 = 99
			end
			local v5735
			v5735 = v5733 < v5734
			return v5735
		end

		table.sort(items36, f1969)
		for v5736, v5737 in ipairs(items36) do
			local t5368 = ThemeManager.BuiltInThemes[v5737][2]
			local AccentColor5 = t5368.AccentColor
			local v5738 = nil
			if type(AccentColor5) == "string" then
				v5738 = f1937(AccentColor5)
			end
			if not (v5738 or type(t5368.MainColor) ~= "string") then
				v5738 = f1937(t5368.MainColor)
			end
			if not v5738 then
				v5738 = Color3.fromRGB(80, 80, 80)
			end
			local f1970 = Library7.Create
			local t5369 = {
				BackgroundColor3 = Color3.fromRGB(22, 22, 22),
				BorderSizePixel = 0,
				Size = UDim2.new(0, 80, 1, 0),
				Text = "",
				AutoButtonColor = false,
				LayoutOrder = v5736,
				ZIndex = 205,
				Parent = v5731
			}
			local t5370 = f1970(Library7, "TextButton", t5369)
			local f1971 = Library7.Create
			local t5371 = { CornerRadius = UDim.new(0, 3), Parent = t5370 }
			f1971(Library7, "UICorner", t5371)
			local f1972 = Library7.Create
			local t5372 = { Color = Color3.fromRGB(42, 42, 42), Thickness = 1, Parent = t5370 }
			f1972(Library7, "UIStroke", t5372)
			local f1973 = Library7.Create
			local t5373 = {
				BackgroundColor3 = v5738,
				BorderSizePixel = 0,
				Size = UDim2.new(0, 10, 0, 10),
				Position = UDim2.new(0, 6, 0.5, -5),
				ZIndex = 206,
				Parent = t5370
			}
			f1973(Library7, "Frame", t5373)
			local f1974 = Library7.Create
			local t5374 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, -22, 1, 0),
				Position = UDim2.new(0, 20, 0, 0),
				Text = v5737,
				TextColor3 = Color3.fromRGB(200, 200, 200),
				TextSize = 10,
				FontFace = Library7.Font,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 206,
				Parent = t5370
			}
			f1974(Library7, "TextLabel", t5374)
			local v5739 = v5737

			local function f1975()
				ThemeManager:ApplyTheme(v5739)
				self:RefreshColorSwatches()
				if self.SelectedColorField then
					self:SyncInlinePickerFromField()
				end
				self:SaveConfig()
				self:SetStatus("Applied preset: " .. v5739)
			end

			t5370.MouseButton1Click:Connect(f1975)
		end
	end

	function t5308:BuildUI()
		local Library8 = self.Library
		local ScreenGui4 = Library8.ScreenGui
		if not (ScreenGui4 and not self.Panel) then
			return
		end
		local f1976 = Library8.Create
		local t5375 = {
			Name = "ThemeEditorPanel",
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BorderSizePixel = 0,
			Size = UDim2.fromOffset(490, 520),
			Position = UDim2.new(0.5, -245, 0.5, -260),
			Visible = false,
			ZIndex = 200,
			ClipsDescendants = true,
			Parent = ScreenGui4
		}
		local v5740 = f1976(Library8, "Frame", t5375)
		local f1977 = Library8.Create
		local t5376 = { CornerRadius = UDim.new(0, 4), Parent = v5740 }
		f1977(Library8, "UICorner", t5376)
		local f1978 = Library8.Create
		local t5377 = {
			Color = Color3.fromRGB(55, 55, 55),
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = v5740
		}
		f1978(Library8, "UIStroke", t5377)
		self.Panel = v5740
		local f1979 = Library8.Create
		local t5378 = {
			BackgroundColor3 = Color3.fromRGB(18, 18, 18),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 26),
			ZIndex = 201,
			Parent = v5740
		}
		local v5741 = f1979(Library8, "Frame", t5378)
		local f1980 = Library8.Create
		local t5379 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -30, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
			Text = "Theme Editor",
			TextColor3 = Color3.fromRGB(210, 210, 210),
			TextSize = 12,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 202,
			Parent = v5741
		}
		f1980(Library8, "TextLabel", t5379)
		local f1981 = Library8.Create
		local t5380 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 26, 0, 26),
			Position = UDim2.new(1, -26, 0, 0),
			Text = "X",
			TextColor3 = Color3.fromRGB(150, 150, 150),
			TextSize = 12,
			FontFace = Library8.Font,
			ZIndex = 202,
			Parent = v5741
		}

		local function f1982()
			self:Toggle()
		end

		f1981(Library8, "TextButton", t5380).MouseButton1Click:Connect(f1982)
		Library8:MakeDraggable(v5741, v5740)
		local f1983 = Library8.Create
		local t5381 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, -26),
			Position = UDim2.new(0, 0, 0, 26),
			ScrollBarThickness = 4,
			ScrollBarImageColor3 = Color3.fromRGB(60, 60, 60),
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = 201,
			Parent = v5740
		}
		local v5742 = f1983(Library8, "ScrollingFrame", t5381)
		local f1984 = Library8.Create
		local t5382 = {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 2),
			Parent = v5742
		}
		f1984(Library8, "UIListLayout", t5382)
		local f1985 = Library8.Create
		local t5383 = {
			PaddingLeft = UDim.new(0, 5),
			PaddingRight = UDim.new(0, 5),
			PaddingTop = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 4),
			Parent = v5742
		}
		f1985(Library8, "UIPadding", t5383)
		local f1986 = Library8.Create
		local t5384 = {
			BackgroundColor3 = Color3.fromRGB(16, 16, 16),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 1,
			ZIndex = 202,
			Parent = v5742
		}
		local v5743 = f1986(Library8, "Frame", t5384)
		local f1987 = Library8.Create
		local t5385 = { CornerRadius = UDim.new(0, 3), Parent = v5743 }
		f1987(Library8, "UICorner", t5385)
		local f1988 = Library8.Create
		local t5386 = {
			PaddingTop = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 6),
			PaddingLeft = UDim.new(0, 6),
			PaddingRight = UDim.new(0, 6),
			Parent = v5743
		}
		f1988(Library8, "UIPadding", t5386)
		local f1989 = Library8.Create
		local t5387 = {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 4),
			Parent = v5743
		}
		f1989(Library8, "UIListLayout", t5387)
		local f1990 = Library8.Create
		local t5388 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 14),
			Text = "THEME COLORS",
			TextColor3 = Color3.fromRGB(100, 100, 100),
			TextSize = 9,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			LayoutOrder = 1,
			ZIndex = 203,
			Parent = v5743
		}
		f1990(Library8, "TextLabel", t5388)
		local f1991 = Library8.Create
		local t5389 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 2,
			ZIndex = 203,
			Parent = v5743
		}
		local v5744 = f1991(Library8, "Frame", t5389)
		local f1992 = Library8.Create
		local t5390 = {
			CellSize = UDim2.new(0, 110, 0, 22),
			CellPadding = UDim2.new(0, 4, 0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			FillDirectionMaxCells = 4,
			Parent = v5744
		}
		f1992(Library8, "UIGridLayout", t5390)
		self.ColorSwatches = {}
		self.SelectedColorField = nil
		for v5745, v5746 in ipairs(t5311) do
			local f1993 = Library8.Create
			local t5391 = {
				BackgroundColor3 = Color3.fromRGB(22, 22, 22),
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
				LayoutOrder = v5745,
				ZIndex = 203,
				Parent = v5744
			}
			local t5392 = f1993(Library8, "TextButton", t5391)
			local f1994 = Library8.Create
			local t5393 = { CornerRadius = UDim.new(0, 3), Parent = t5392 }
			f1994(Library8, "UICorner", t5393)
			local f1995 = Library8.Create
			local t5394 = {
				Color = Color3.fromRGB(40, 40, 40),
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = t5392
			}
			local v5747 = f1995(Library8, "UIStroke", t5394)
			local f1996 = Library8.Create
			local t5395 = {}
			local v5748 = Library8[v5746]
			if not v5748 then
				v5748 = Color3.new(0, 0, 0)
			end
			t5395.BackgroundColor3 = v5748
			t5395.BorderSizePixel = 0
			t5395.Size = UDim2.new(0, 16, 0, 16)
			t5395.Position = UDim2.new(0, 4, 0.5, -8)
			t5395.ZIndex = 204
			t5395.Parent = t5392
			local v5749 = f1996(Library8, "Frame", t5395)
			local f1997 = Library8.Create
			local t5396 = { CornerRadius = UDim.new(0, 2), Parent = v5749 }
			f1997(Library8, "UICorner", t5396)
			local f1998 = Library8.Create
			local t5397 = { Color = Color3.fromRGB(60, 60, 60), Thickness = 1, Parent = v5749 }
			f1998(Library8, "UIStroke", t5397)
			local f1999 = Library8.Create
			local t5398 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, -26, 1, 0),
				Position = UDim2.new(0, 24, 0, 0)
			}
			local v5750 = t5312[v5746]
			if not v5750 then
				v5750 = v5746
			end
			t5398.Text = v5750
			t5398.TextColor3 = Color3.fromRGB(190, 190, 190)
			t5398.TextSize = 11
			t5398.FontFace = Library8.Font
			t5398.TextXAlignment = Enum.TextXAlignment.Left
			t5398.ZIndex = 204
			t5398.Parent = t5392
			f1999(Library8, "TextLabel", t5398)
			local v5751 = v5746

			local function f2000()
				self:OpenColorPicker(v5751)
			end

			t5392.MouseButton1Click:Connect(f2000)
			local ColorSwatches = self.ColorSwatches
			local t5399 = { swatch = v5749, cell = t5392, stroke = v5747 }
			ColorSwatches[v5746] = t5399
		end
		self:BuildInlineColorPicker(v5743)
		self:BuildPresetsRow(v5743)
		for _, v5752 in ipairs(t5311) do
			if Options and Options[v5752] then
				local v5753 = v5752

				local function f2001()
					local t5400 = self.ColorSwatches[v5753]
					if t5400 and t5400.swatch and t5400.swatch.Parent then
						t5400.swatch.BackgroundColor3 = Options[v5753].Value
					end
					Library8[v5753] = Options[v5753].Value
					if v5753 == "AccentColor" then
						Library8.AccentColorDark = Library8:GetDarkerColor(Library8.AccentColor)
					end
					if Library8.UpdateColorsUsingRegistry then
						Library8:UpdateColorsUsingRegistry()
					end
					if self.SelectedColorField == v5753 then
						self:SyncInlinePickerFromField()
					end
				end

				Options[v5752]:OnChanged(f2001)
			end
		end
		local f2002 = Library8.Create
		local t5401 = {
			BackgroundColor3 = Color3.fromRGB(16, 16, 16),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 210),
			LayoutOrder = 2,
			ZIndex = 202,
			Parent = v5742
		}
		local v5754 = f2002(Library8, "Frame", t5401)
		local f2003 = Library8.Create
		local t5402 = { CornerRadius = UDim.new(0, 3), Parent = v5754 }
		f2003(Library8, "UICorner", t5402)
		local f2004 = Library8.Create
		local t5403 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 120, 0, 16),
			Position = UDim2.new(0, 8, 0, 2),
			Text = "BACKGROUND IMAGES",
			TextColor3 = Color3.fromRGB(100, 100, 100),
			TextSize = 9,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 203,
			Parent = v5754
		}
		f2004(Library8, "TextLabel", t5403)
		local f2005 = Library8.Create
		local t5404 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, -8, 1, -20),
			Position = UDim2.new(0, 4, 0, 18),
			ScrollBarThickness = 4,
			ScrollBarImageColor3 = Library8.AccentColor,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = 203,
			Parent = v5754
		}
		local v5755 = f2005(Library8, "ScrollingFrame", t5404)
		local f2006 = Library8.Create
		local t5405 = {
			CellSize = UDim2.new(0, 82, 0, 82),
			CellPadding = UDim2.new(0, 4, 0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			FillDirectionMaxCells = 5,
			Parent = v5755
		}
		f2006(Library8, "UIGridLayout", t5405)
		local f2007 = Library8.Create
		local t5406 = {
			PaddingLeft = UDim.new(0, 4),
			PaddingTop = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 4),
			Parent = v5755
		}
		f2007(Library8, "UIPadding", t5406)
		self.GalleryFrame = v5755
		local f2008 = Library8.Create
		local t5407 = {
			BackgroundColor3 = Color3.fromRGB(16, 16, 16),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 90),
			LayoutOrder = 3,
			ZIndex = 202,
			Parent = v5742
		}
		local v5756 = f2008(Library8, "Frame", t5407)
		local f2009 = Library8.Create
		local t5408 = { CornerRadius = UDim.new(0, 3), Parent = v5756 }
		f2009(Library8, "UICorner", t5408)
		local f2010 = Library8.Create
		local t5409 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 120, 0, 16),
			Position = UDim2.new(0, 8, 0, 2),
			Text = "IMAGE CONTROLS",
			TextColor3 = Color3.fromRGB(100, 100, 100),
			TextSize = 9,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 203,
			Parent = v5756
		}
		f2010(Library8, "TextLabel", t5409)
		local f2011 = Library8.Create
		local t5410 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -16, 0, 12),
			Position = UDim2.new(0, 8, 0, 16),
			Text = "Select an image, then assign globally or to specific frames",
			TextColor3 = Color3.fromRGB(130, 130, 130),
			TextSize = 10,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 203,
			Parent = v5756
		}
		self.StatusLabel = f2011(Library8, "TextLabel", t5410)

		local function f2012(p1723, p1724, p1725, p1726, p1727, p1728)
			local t5411 = Library8
			local f2013 = t5411.Create
			local t5412 = {
				BackgroundColor3 = Color3.fromRGB(26, 26, 26),
				BorderSizePixel = 0,
				Size = UDim2.new(0, p1726, 0, 20),
				Position = UDim2.new(0, p1724, 0, p1725),
				Text = p1723,
				TextColor3 = Color3.fromRGB(200, 200, 200),
				TextSize = 10,
				FontFace = Library8.Font,
				ZIndex = 204,
				AutoButtonColor = false,
				Parent = p1727
			}
			local t5413 = f2013(t5411, "TextButton", t5412)
			local t5414 = Library8
			local f2014 = t5414.Create
			local t5415 = { CornerRadius = UDim.new(0, 3), Parent = t5413 }
			f2014(t5414, "UICorner", t5415)
			local t5416 = Library8
			local f2015 = t5416.Create
			local t5417 = {
				Color = Color3.fromRGB(42, 42, 42),
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = t5413
			}
			f2015(t5416, "UIStroke", t5417)

			local function f2016()
				t5413.BackgroundColor3 = Library8.AccentColor
				t5413.TextColor3 = Color3.new(0, 0, 0)
			end

			t5413.MouseEnter:Connect(f2016)

			local function f2017()
				t5413.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
				t5413.TextColor3 = Color3.fromRGB(200, 200, 200)
			end

			t5413.MouseLeave:Connect(f2017)
			if p1728 then
				t5413.MouseButton1Click:Connect(p1728)
			end
			return t5413
		end

		local function f2018()
			self:SetGlobal()
		end

		f2012("Set Global", 8, 30, 82, v5756, f2018)

		local function f2019()
			self:ClearGlobal()
		end

		f2012("Clear Global", 96, 30, 82, v5756, f2019)

		local function f2020()
			self:EnterPlacementMode()
		end

		f2012("Place on Frame", 184, 30, 95, v5756, f2020)

		local function f2021()
			self.FrameOverrides = {}
			self:ClearGlobal()
		end

		f2012("Remove All", 285, 30, 80, v5756, f2021)

		local function f2022()
			self:ScanImages()
			self:RefreshGallery()
			self:SetStatus(#self.AvailableImages .. " images found")
		end

		f2012("Refresh", 371, 30, 60, v5756, f2022)
		local f2023 = Library8.Create
		local t5418 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 200, 0, 14),
			Position = UDim2.new(0, 8, 0, 56),
			Text = string.format(
				"Image: %.2f  Box: %.2f",
				self.GlobalConfig.transparency,
				self.GlobalConfig.boxTransparency
			),
			TextColor3 = Color3.fromRGB(120, 120, 120),
			TextSize = 10,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 203,
			Parent = v5756
		}
		self.TransLabel = f2023(Library8, "TextLabel", t5418)

		local function f2024(p1729, p1730, p1731, p1732, p1733)
			local t5419 = Library8
			local f2025 = t5419.Create
			local t5420 = {
				BackgroundColor3 = Color3.fromRGB(32, 32, 32),
				BorderSizePixel = 0,
				Size = UDim2.new(0, 18, 0, 14),
				Position = UDim2.new(0, p1730, 0, p1731),
				Text = p1729,
				TextColor3 = Color3.fromRGB(170, 170, 170),
				TextSize = 10,
				FontFace = Library8.Font,
				ZIndex = 204,
				AutoButtonColor = false,
				Parent = p1732
			}
			local t5421 = f2025(t5419, "TextButton", t5420)
			local t5422 = Library8
			local f2026 = t5422.Create
			local t5423 = { CornerRadius = UDim.new(0, 2), Parent = t5421 }
			f2026(t5422, "UICorner", t5423)
			t5421.MouseButton1Click:Connect(p1733)
		end

		local f2027 = Library8.Create
		local t5424 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 50, 0, 14),
			Position = UDim2.new(0, 210, 0, 56),
			Text = "Img:",
			TextColor3 = Color3.fromRGB(90, 90, 90),
			TextSize = 9,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 203,
			Parent = v5756
		}
		f2027(Library8, "TextLabel", t5424)

		local function f2028()
			self.GlobalConfig.transparency = math.max(0, self.GlobalConfig.transparency - 0.05)
			self:UpdateTransLabel()
			self:RefreshLiveTransparency()
		end

		f2024("-", 234, 56, v5756, f2028)

		local function f2029()
			self.GlobalConfig.transparency = math.min(
				0.95,
				self.GlobalConfig.transparency + 0.05
			)
			self:UpdateTransLabel()
			self:RefreshLiveTransparency()
		end

		f2024("+", 256, 56, v5756, f2029)
		local f2030 = Library8.Create
		local t5425 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 50, 0, 14),
			Position = UDim2.new(0, 290, 0, 56),
			Text = "Box:",
			TextColor3 = Color3.fromRGB(90, 90, 90),
			TextSize = 9,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 203,
			Parent = v5756
		}
		f2030(Library8, "TextLabel", t5425)

		local function f2031()
			self.GlobalConfig.boxTransparency = math.max(
				0,
				self.GlobalConfig.boxTransparency - 0.05
			)
			self:UpdateTransLabel()
			self:RefreshLiveTransparency()
		end

		f2024("-", 316, 56, v5756, f2031)

		local function f2032()
			self.GlobalConfig.boxTransparency = math.min(
				0.9,
				self.GlobalConfig.boxTransparency + 0.05
			)
			self:UpdateTransLabel()
			self:RefreshLiveTransparency()
		end

		f2024("+", 338, 56, v5756, f2032)

		local function f2033()
			self:ApplyAll()
		end

		f2012("Re-apply", 371, 56, 60, v5756, f2033)
		local f2034 = Library8.Create
		local t5426 = {
			BackgroundColor3 = Color3.fromRGB(16, 16, 16),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 74),
			LayoutOrder = 4,
			ZIndex = 202,
			Parent = v5742
		}
		local v5757 = f2034(Library8, "Frame", t5426)
		local f2035 = Library8.Create
		local t5427 = { CornerRadius = UDim.new(0, 3), Parent = v5757 }
		f2035(Library8, "UICorner", t5427)
		local f2036 = Library8.Create
		local t5428 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -16, 0, 16),
			Position = UDim2.new(0, 8, 0, 2),
			Text = "EXPORT / IMPORT (colors + images)",
			TextColor3 = Color3.fromRGB(100, 100, 100),
			TextSize = 9,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 203,
			Parent = v5757
		}
		f2036(Library8, "TextLabel", t5428)
		local f2037 = Library8.Create
		local t5429 = {
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BorderSizePixel = 0,
			Size = UDim2.new(0, 120, 0, 20),
			Position = UDim2.new(0, 8, 0, 22),
			Text = "",
			PlaceholderText = "Theme name...",
			PlaceholderColor3 = Color3.fromRGB(60, 60, 60),
			TextColor3 = Color3.fromRGB(200, 200, 200),
			TextSize = 10,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
			ZIndex = 204,
			Parent = v5757
		}
		local v5758 = f2037(Library8, "TextBox", t5429)
		local f2038 = Library8.Create
		local t5430 = { CornerRadius = UDim.new(0, 3), Parent = v5758 }
		f2038(Library8, "UICorner", t5430)
		local f2039 = Library8.Create
		local t5431 = { PaddingLeft = UDim.new(0, 6), Parent = v5758 }
		f2039(Library8, "UIPadding", t5431)
		self.NameBox = v5758

		local function f2040()
			self:Export(v5758.Text)
		end

		f2012("Export", 134, 22, 58, v5757, f2040)

		local function f2041()
			self:CopyToClipboard(v5758.Text)
		end

		f2012("Copy", 198, 22, 48, v5757, f2041)

		local function f2042()
			local function f2043()
				if getclipboard then
					return (getclipboard())
				end
			end

			local v5759, v5760
			v5760, v5759 = pcall(f2043)
			if v5760 and v5759 and v5759 ~= "" then
				self:Import(v5759)
			else
				self:SetStatus("Clipboard empty")
			end
		end

		f2012("Clipboard", 252, 22, 65, v5757, f2042)

		local function f2044(...)
			self.FrameOverrides = {}
			local t5432 = {
				enabled = false,
				fileName = nil,
				transparency = 0.6,
				boxTransparency = 0.25
			}
			local t5433 = { 1, 1, 1 }
			t5432.imageColor = t5433
			self.GlobalConfig = t5432
			self:RemoveAll(true)
			local v5761 = self.ExportFolder .. "/LarpantirX.json"
			if isfile(v5761) then
				self:Import(readfile(v5761))
			end
			self:SetStatus("Reset to defaults")
		end

		f2012("Reset", 323, 22, 48, v5757, f2044)
		local f2045 = Library8.Create
		local t5434 = {
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BorderSizePixel = 0,
			Size = UDim2.new(0, 265, 0, 20),
			Position = UDim2.new(0, 8, 0, 48),
			Text = "Import theme...",
			TextColor3 = Color3.fromRGB(190, 190, 190),
			TextSize = 10,
			FontFace = Library8.Font,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutoButtonColor = false,
			ZIndex = 204,
			Parent = v5757
		}
		local t5435 = f2045(Library8, "TextButton", t5434)
		local f2046 = Library8.Create
		local t5436 = { CornerRadius = UDim.new(0, 3), Parent = t5435 }
		f2046(Library8, "UICorner", t5436)
		local f2047 = Library8.Create
		local t5437 = {
			Color = Color3.fromRGB(42, 42, 42),
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = t5435
		}
		f2047(Library8, "UIStroke", t5437)
		local f2048 = Library8.Create
		local t5438 = { PaddingLeft = UDim.new(0, 6), Parent = t5435 }
		f2048(Library8, "UIPadding", t5438)
		local f2049 = Library8.Create
		local t5439 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 16, 1, 0),
			Position = UDim2.new(1, -18, 0, 0),
			Text = "v",
			TextColor3 = Color3.fromRGB(120, 120, 120),
			TextSize = 10,
			FontFace = Library8.Font,
			ZIndex = 205,
			Parent = t5435
		}
		f2049(Library8, "TextLabel", t5439)
		self.ImportDropdown = t5435

		local function f2050()
			self:ShowImportPicker(t5435)
		end

		t5435.MouseButton1Click:Connect(f2050)

		local function f2051()
			self:SaveConfig()
			self:SetStatus("Auto-load set — these colours will load on startup")
		end

		f2012("Auto Load", 281, 48, 150, v5757, f2051)
		self:SetupPlacementMode()
	end

	function t5308:UpdateTransLabel()
		if self.TransLabel then
			self.TransLabel.Text = string.format(
				"Image: %.2f  Box: %.2f",
				self.GlobalConfig.transparency,
				self.GlobalConfig.boxTransparency
			)
		end
	end

	function t5308:RefreshLiveTransparency()
		for _, t5440 in pairs(self.AppliedLabels) do
			if t5440 and t5440.Parent then
				t5440.ImageTransparency = self.GlobalConfig.transparency
			end
		end
		for t5441, _ in pairs(self.OriginalTransparencies) do
			if t5441 and t5441.Parent then
				t5441.BackgroundTransparency = self.GlobalConfig.boxTransparency
			end
		end
		self:SaveConfig()
	end

	function t5308:SetStatus(p1734)
		if self.StatusLabel then
			self.StatusLabel.Text = p1734
		end
	end

	function t5308:RefreshGallery()
		local Library9 = self.Library
		local GalleryFrame = self.GalleryFrame
		if not GalleryFrame then
			return
		end
		for _, t5442 in ipairs(self.GalleryCells) do
			if t5442.frame and t5442.frame.Parent then
				t5442.frame:Destroy()
			end
		end
		self.GalleryCells = {}
		for _, t5443 in ipairs(self.AvailableImages) do
			local f2052 = Library9.Create
			local t5444 = {
				BackgroundColor3 = Color3.fromRGB(22, 22, 22),
				BorderSizePixel = 0,
				Image = t5443.url,
				ScaleType = Enum.ScaleType.Crop,
				ZIndex = 204,
				AutoButtonColor = false,
				Parent = GalleryFrame
			}
			local t5445 = f2052(Library9, "ImageButton", t5444)
			local f2053 = Library9.Create
			local t5446 = { CornerRadius = UDim.new(0, 4), Parent = t5445 }
			f2053(Library9, "UICorner", t5446)
			local f2054 = Library9.Create
			local t5447 = {
				Color = Color3.fromRGB(35, 35, 35),
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = t5445
			}
			local v5762 = f2054(Library9, "UIStroke", t5447)
			local f2055 = Library9.Create
			local t5448 = {
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 0.3,
				Size = UDim2.new(1, 0, 0, 13),
				Position = UDim2.new(0, 0, 1, -13),
				Text = t5443.name,
				TextColor3 = Color3.new(1, 1, 1),
				TextSize = 8,
				FontFace = Library9.Font,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 206,
				Visible = false,
				Parent = t5445
			}
			local v5763 = f2055(Library9, "TextLabel", t5448)
			local v5764 = v5763
			local v5765 = t5443
			local v5766 = v5762

			local function f2056()
				v5764.Visible = true
				if self.SelectedImage ~= v5765.name then
					v5766.Color = Color3.fromRGB(80, 80, 80)
				end
			end

			t5445.MouseEnter:Connect(f2056)
			local v5767 = v5763
			local v5768 = t5443
			local v5769 = v5762

			local function f2057()
				v5767.Visible = false
				if self.SelectedImage ~= v5768.name then
					v5769.Color = Color3.fromRGB(35, 35, 35)
				end
			end

			t5445.MouseLeave:Connect(f2057)
			local v5770 = t5443

			local function f2058()
				self:SelectImage(v5770.name)
			end

			t5445.MouseButton1Click:Connect(f2058)
			local GalleryCells = self.GalleryCells
			local GalleryCells2 = self.GalleryCells
			local t5449 = { frame = t5445, border = v5762, name = t5443.name }
			GalleryCells[#GalleryCells2 + 1] = t5449
		end
		if #self.AvailableImages == 0 then
			local f2059 = Library9.Create
			local t5450 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 60),
				Text = "No images in " .. self.ImageFolder .. "\nPut .png/.jpg files there",
				TextColor3 = Color3.fromRGB(70, 70, 70),
				TextSize = 11,
				FontFace = Library9.Font,
				ZIndex = 204,
				Parent = GalleryFrame
			}
			f2059(Library9, "TextLabel", t5450)
		end
	end

	function t5308:SelectImage(p1735)
		local Library10 = self.Library
		self.SelectedImage = p1735
		for _, t5451 in ipairs(self.GalleryCells) do
			if t5451.name == p1735 then
				t5451.border.Color = Library10.AccentColor
				t5451.border.Thickness = 2
			else
				t5451.border.Color = Color3.fromRGB(35, 35, 35)
				t5451.border.Thickness = 1
			end
		end
		self:SetStatus("Selected: " .. p1735)
	end

	function t5308:ShowImportPicker(p1736)
		if not isfolder(self.ExportFolder) then
			return (self:SetStatus("No themes folder"))
		end
		local items37, v5771
		v5771, items37 = pcall(listfiles, self.ExportFolder)
		if not v5771 then
			return
		end
		local stack33 = {}
		for _, v5772 in ipairs(items37) do
			local match12 = v5772:match("[/\\]([^/\\]+)$")
			if not match12 then
				match12 = v5772
			end
			if match12:sub(-5) == ".json" and match12 ~= "editor_state.json" then
				table.insert(stack33, match12)
			end
		end
		if #stack33 == 0 then
			return (self:SetStatus("No theme files found"))
		end
		local Library11 = self.Library
		local ScreenGui5 = Library11.ScreenGui
		local _TE_Picker = ScreenGui5:FindFirstChild("_TE_Picker")
		if _TE_Picker then
			_TE_Picker:Destroy()
		end
		local f2060 = Library11.Create
		local t5452 = {
			Name = "_TE_Picker",
			BackgroundColor3 = Color3.fromRGB(14, 14, 14),
			BorderSizePixel = 0,
			Size = UDim2.fromOffset(220, math.min(#stack33 * 22 + 4, 160))
		}
		p1736 = p1736 and
			UDim2.fromOffset(
				p1736.AbsolutePosition.X,
				p1736.AbsolutePosition.Y + p1736.AbsoluteSize.Y + 2
			) or UDim2.new(0.5, -110, 0.5, -60)
		t5452.Position = p1736
		t5452.ZIndex = 300
		t5452.ClipsDescendants = true
		t5452.Parent = ScreenGui5
		local v5773 = f2060(Library11, "Frame", t5452)
		local f2061 = Library11.Create
		local t5453 = { CornerRadius = UDim.new(0, 4), Parent = v5773 }
		f2061(Library11, "UICorner", t5453)
		local f2062 = Library11.Create
		local t5454 = {
			Color = Library11.AccentColor,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = v5773
		}
		f2062(Library11, "UIStroke", t5454)
		local f2063 = Library11.Create
		local t5455 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			CanvasSize = UDim2.new(0, 0, 0, #stack33 * 22),
			ScrollBarThickness = 3,
			ZIndex = 301,
			Parent = v5773
		}
		local v5774 = f2063(Library11, "ScrollingFrame", t5455)
		local f2064 = Library11.Create
		local t5456 = { SortOrder = Enum.SortOrder.LayoutOrder, Parent = v5774 }
		f2064(Library11, "UIListLayout", t5456)
		for _, v5775 in ipairs(stack33) do
			local f2065 = Library11.Create
			local t5457 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 22),
				Text = "  " .. v5775,
				TextColor3 = Color3.fromRGB(190, 190, 190),
				TextSize = 11,
				FontFace = Library11.Font,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 302,
				AutoButtonColor = false,
				Parent = v5774
			}
			local t5458 = f2065(Library11, "TextButton", t5457)
			local v5776 = t5458

			local function f2066()
				v5776.BackgroundTransparency = 0
				v5776.BackgroundColor3 = Library11.AccentColor
				v5776.TextColor3 = Color3.new(0, 0, 0)
			end

			t5458.MouseEnter:Connect(f2066)
			local v5777 = t5458

			local function f2067()
				v5777.BackgroundTransparency = 1
				v5777.TextColor3 = Color3.fromRGB(190, 190, 190)
			end

			t5458.MouseLeave:Connect(f2067)
			local v5778 = v5775

			local function f2068()
				v5773:Destroy()
				if self.ImportDropdown then
					self.ImportDropdown.Text = v5778:gsub("%.json$", "")
				end
				self:ImportFromFile(v5778)
			end

			t5458.MouseButton1Click:Connect(f2068)
		end

		local function f2069()
			if v5773 and v5773.Parent then
				v5773:Destroy()
			end
		end

		task.delay(8, f2069)
	end

	function t5308:BuildExportData(Unnamed)
		local Library12 = self.Library
		local t5459 = {}
		for _, v5779 in ipairs(t5311) do
			if Options and Options[v5779] then
				local t5460 = Options[v5779]
				local t5461 = {
					hue = t5460.Hue,
					sat = t5460.Sat,
					vib = t5460.Vib,
					transparency = t5460.Transparency,
					rainbow = t5460.Rainbow
				}
				t5459[v5779] = t5461
			else
				t5459[v5779] = Library12[v5779]:ToHex()
			end
		end
		local t5462 = {}

		local function f2070(p1737)
			if not p1737 then
				return nil
			end
			local v5780 = self.ImageFolder .. "/" .. p1737
			if not isfile(v5780) then
				return nil
			end
			local v5781 = readfile(v5780)
			local v5782 = f1917(v5781)
			if not t5462[v5782] then
				local t5463 = { name = p1737, data = f1909(v5781) }
				t5462[v5782] = t5463
			end
			return v5782
		end

		local t5464 = nil
		if self.GlobalConfig.enabled and self.GlobalConfig.fileName then
			local v5783 = f2070(self.GlobalConfig.fileName)
			if v5783 then
				t5464 = {
					image = v5783,
					transparency = self.GlobalConfig.transparency,
					boxTransparency = self.GlobalConfig.boxTransparency,
					imageColor = self.GlobalConfig.imageColor
				}
			end
		end
		local t5465 = {}
		for v5784, t5466 in pairs(self.FrameOverrides) do
			if t5466.fileName then
				local v5785 = f2070(t5466.fileName)
				if v5785 then
					local t5467 = {
						image = v5785,
						transparency = t5466.transparency,
						boxTransparency = t5466.boxTransparency,
						imageColor = t5466.imageColor
					}
					t5465[v5784] = t5467
				end
			end
		end
		local t5468 = { version = 3 }
		if not Unnamed then
			Unnamed = "Unnamed"
		end
		t5468.name = Unnamed
		t5468.colors = t5459
		t5468.global = t5464
		t5468.overrides = t5465
		t5468.images = t5462
		return t5468
	end

	function t5308:Export(p1738)
		if not (p1738 and p1738:gsub("%s", "") ~= "") then
			return (self:SetStatus("Enter a name"))
		end
		local BuildExportData = self:BuildExportData(p1738)
		local v5786, v5787
		v5787, v5786 = self(httpService10.JSONEncode, httpService10, BuildExportData)
		if not v5787 then
			return (self:SetStatus("Encode error"))
		end
		if not isfolder(self.ExportFolder) then
			makefolder(self.ExportFolder)
		end
		writefile(self.ExportFolder .. "/" .. p1738 .. ".json", v5786)
		self:SetStatus("Exported: " .. p1738 .. ".json (" .. #v5786 .. " bytes)")
	end

	function t5308:CopyToClipboard(Shared)
		local BuildExportData2 = self.BuildExportData
		if not Shared then
			Shared = "Shared"
		end
		local v5788 = BuildExportData2(self, Shared)
		local v5789, v5790
		v5790, v5789 = self(httpService10.JSONEncode, httpService10, v5788)
		if not v5790 then
			return (self:SetStatus("Encode error"))
		end
		if setclipboard then
			setclipboard(v5789)
			self:SetStatus("Copied (" .. #v5789 .. " bytes)")
		else
			self:SetStatus("No clipboard")
		end
	end

	function t5308:Import(p1739)
		local t5469, v5791
		v5791, t5469 = pcall(httpService10.JSONDecode, httpService10, p1739)  -- FIX: decompiler lost the pcall callee
		if not (v5791 and t5469) then
			return (self:SetStatus("Invalid JSON"))
		end
		if not t5469.images then
			return (self:SetStatus("Not a theme editor file"))
		end
		if not isfolder(self.ImageFolder) then
			makefolder(self.ImageFolder)
		end
		local t5470 = {}
		for v5792, t5471 in pairs(t5469.images) do
			local v5793 = f1913(t5471.data)
			if v5793 and #v5793 ~= 0 then
				local name4 = t5471.name
				if not name4 then
					name4 = v5792 .. ".png"
				end
				writefile(self.ImageFolder .. "/" .. name4, v5793)
				t5314[self.ImageFolder .. "/" .. name4] = nil
				t5470[v5792] = name4
			end
		end
		if t5469.colors then
			self:ApplyColors(t5469.colors)
		end
		self:RemoveAll(true)
		self.FrameOverrides = {}
		local t5472 = {
			enabled = false,
			fileName = nil,
			transparency = 0.6,
			boxTransparency = 0.25
		}
		local t5473 = { 1, 1, 1 }
		t5472.imageColor = t5473
		self.GlobalConfig = t5472
		if t5469.global and t5469.global.image then
			local v5794 = t5470[t5469.global.image]
			if v5794 then
				local t5474 = { enabled = true, fileName = v5794 }
				local transparency4 = t5469.global.transparency
				if not transparency4 then
					transparency4 = 0.6
				end
				t5474.transparency = transparency4
				local boxTransparency4 = t5469.global.boxTransparency
				if not boxTransparency4 then
					boxTransparency4 = 0.25
				end
				t5474.boxTransparency = boxTransparency4
				local v5795 = t5469.global.imageColor
				if not v5795 then
					v5795 = { 1, 1, 1 }
				end
				t5474.imageColor = v5795
				self.GlobalConfig = t5474
			end
		end
		if t5469.overrides then
			for v5796, t5475 in pairs(t5469.overrides) do
				local v5797 = t5470[t5475.image]
				if v5797 then
					local FrameOverrides2 = self.FrameOverrides
					local t5476 = { fileName = v5797 }
					local transparency5 = t5475.transparency
					if not transparency5 then
						transparency5 = 0.6
					end
					t5476.transparency = transparency5
					local boxTransparency5 = t5475.boxTransparency
					if not boxTransparency5 then
						boxTransparency5 = 0.25
					end
					t5476.boxTransparency = boxTransparency5
					local v5798 = t5475.imageColor
					if not v5798 then
						v5798 = { 1, 1, 1 }
					end
					t5476.imageColor = v5798
					FrameOverrides2[v5796] = t5476
				end
			end
		end
		self:ScanImages()
		self:RefreshGallery()
		self:ApplyAll()
		self:UpdateTransLabel()
		self:RefreshColorSwatches()
		local SetStatus = self.SetStatus
		local v5799 = t5469.name
		if not v5799 then
			v5799 = "theme"
		end
		SetStatus(self, "Imported: " .. v5799 .. " (colors + images)")
	end

	function t5308:ImportFromFile(p1740)
		local v5800 = self.ExportFolder .. "/" .. p1740
		if not isfile(v5800) then
			return (self:SetStatus("Not found"))
		end
		self:Import(readfile(v5800))
	end

	function t5308:SaveConfig()
		local Library13 = self.Library
		local t5477 = {}
		for _, v5801 in ipairs(t5311) do
			if Options and Options[v5801] then
				local t5478 = Options[v5801]
				local t5479 = {
					hue = t5478.Hue,
					sat = t5478.Sat,
					vib = t5478.Vib,
					transparency = t5478.Transparency,
					rainbow = t5478.Rainbow
				}
				t5477[v5801] = t5479
			elseif Library13[v5801] then
				t5477[v5801] = Library13[v5801]:ToHex()
			end
		end
		local t5480 = {
			colors = t5477,
			global = self.GlobalConfig,
			overrides = self.FrameOverrides
		}
		local v5802, v5803
		v5803, v5802 = pcall(httpService10.JSONEncode, httpService10, t5480)
		if v5803 then
			if not isfolder(self.ExportFolder) then
				makefolder(self.ExportFolder)
			end
			writefile(self.ExportFolder .. "/editor_state.json", v5802)
		end
	end

	function t5308:LoadConfig()
		local v5804 = self.ExportFolder .. "/editor_state.json"
		if not isfile(v5804) then
			return
		end

		local function f2071()
			return (httpService10:JSONDecode(readfile(v5804)))
		end

		local v5805, v5806
		v5806, v5805 = pcall(f2071)
		if not (v5806 and v5805) then
			return
		end

		local function f2072()
			task.wait(2.5)
			if v5805.colors then
				self:ApplyColors(v5805.colors)
			end
			self:UpdateTransLabel()
			self:RefreshColorSwatches()
		end

		task.spawn(f2072)
	end

	function t5308:Toggle()
		self.Visible = not self.Visible
		if self.Panel then
			self.Panel.Visible = self.Visible
		end
		if not self.Visible then
			self:ExitPlacementMode()
		end
	end

	function t5308:SetLibrary(p1741)
		self.Library = p1741
	end

	function t5308:SetThemeManager(p1742)
		self.ThemeManager = p1742
	end

	function t5308:WriteDefaultThemes()
		local ThemeManager2 = self.ThemeManager
		if not (ThemeManager2 and ThemeManager2.BuiltInThemes) then
			return
		end
		if not isfolder(self.ExportFolder) then
			makefolder(self.ExportFolder)
		end
		for v5807, t5481 in pairs(ThemeManager2.BuiltInThemes) do
			local v5808 = self.ExportFolder .. "/" .. v5807 .. ".json"
			if not isfile(v5808) then
				local t5482 = t5481[2]
				local t5483 = {}
				for _, v5809 in ipairs(t5311) do
					local t5484 = t5482[v5809]
					if type(t5484) == "string" then
						t5483[v5809] = t5484
					elseif type(t5484) == "table" and t5484.hue then
						local t5485 = { hue = t5484.hue, sat = t5484.sat, vib = t5484.vib }
						local transparency6 = t5484.transparency
						if not transparency6 then
							transparency6 = 0
						end
						t5485.transparency = transparency6
						local rainbow = t5484.rainbow
						if not rainbow then
							rainbow = false
						end
						t5485.rainbow = rainbow
						t5483[v5809] = t5485
					end
				end
				local t5486 = {
					version = 3,
					name = v5807,
					colors = t5483,
					global = nil,
					overrides = {},
					images = {}
				}
				local v5810, v5811
				v5811, v5810 = pcall(httpService10.JSONEncode, httpService10, t5486)
				if v5811 then
					writefile(v5808, v5810)
				end
			end
		end
	end

	function t5308:Init()
		assert(self.Library, "Must set ThemeEditor.Library first!")
		if not isfolder("LarpantirX") then
			makefolder("LarpantirX")
		end
		if not isfolder(self.ImageFolder) then
			makefolder(self.ImageFolder)
		end
		if not isfolder(self.ExportFolder) then
			makefolder(self.ExportFolder)
		end
		self:WriteDefaultThemes()
		self:ScanImages()
		self:BuildUI()
		self:RefreshGallery()
		self:LoadConfig()
	end

	return t5308
