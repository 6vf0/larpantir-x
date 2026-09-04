	LPH_ATTRIBUTES(VM(NONE))
	local t5250 = {}
	local v5620 = p1667("GUI/Library")
	local v5621 = p1667("Utility/Logger")
	local v5622 = p1667("GUI/SaveManager")
	local v5623 = p1667("GUI/ThemeEditor")
	local v5624 = p1667("GUI/ThemeManager")

	function t5250.initCheatSettingsSection(p1668)
		local AddToggle45 = p1668.AddToggle
		local t5251 = {
			Text = "Fun Mode",
			Tooltip = "Reveals an extra tab with cosmetic options.",
			Default = false
		}
		AddToggle45(p1668, "FunMode", t5251)

		local function f1874()
			if not (isfile and delfile and writefile) then
				return
			end
			shared.Palantir.silent = not shared.Palantir.silent
			if not shared.Palantir.silent then
				v5621.notify("silent mode off")
			end
			if isfile("smarker.txt") then
				delfile("smarker.txt")
			else
				writefile(
					"smarker.txt",
					"LarpantirX silent mode is on. Delete this file to turn it off."
				)
			end
		end

		p1668:AddButton("Toggle Silent Mode", f1874)

		local function f1875()
			shared.Palantir.detach()
		end

		p1668:AddButton("Unload Cheat", f1875)

		local function f1876()
			if not v5623.Panel then
				v5623:Init()
			end
			v5623:Toggle()
		end

		p1668:AddButton("Theme", f1876)
		p1668:AddDivider()
		local AddSlider12 = p1668.AddSlider
		local t5252 = {
			Text = "Tween Speed",
			Default = 200,
			Min = 50,
			Max = 450,
			Suffix = "/s",
			Rounding = 0
		}
		AddSlider12(p1668, "TweenStudsPerSecond", t5252)
	end

	function t5250.initUISettingsSection(p1669)
		local AddSlider13 = p1669.AddSlider
		local t5253 = {
			Text = "Notification Scale",
			Min = 50,
			Max = 300,
			Default = 70,
			Rounding = 0,
			Suffix = "%"
		}
		AddSlider13(p1669, "NotificationScale", t5253)
		local AddSlider14 = p1669.AddSlider
		local t5254 = {
			Text = "Quick Notification Speed",
			Min = 0.1,
			Max = 2,
			Default = 1,
			Rounding = 2,
			Suffix = "s"
		}
		AddSlider14(p1669, "QuickNotificationSpeed", t5254)
		p1669:AddDivider()
		local AddToggle46 = p1669.AddToggle
		local t5255 = { Text = "Show Info Notifications", Default = true }
		AddToggle46(p1669, "NotifyInfo", t5255)
		local AddToggle47 = p1669.AddToggle
		local t5256 = { Text = "Show Success Notifications", Default = true }
		AddToggle47(p1669, "NotifySuccess", t5256)
		local AddToggle48 = p1669.AddToggle
		local t5257 = { Text = "Show Warning Notifications", Default = true }
		AddToggle48(p1669, "NotifyWarning", t5257)
		local AddToggle49 = p1669.AddToggle
		local t5258 = { Text = "Show Error Notifications", Default = true }
		AddToggle49(p1669, "NotifyError", t5258)
		local AddToggle50 = p1669.AddToggle
		local t5259 = {
			Text = "Notification Sounds",
			Default = true,
			Tooltip = "Plays UI sounds for clicks and notifications."
		}
		AddToggle50(p1669, "NotificationSounds", t5259)
		local AddToggle51 = p1669.AddToggle
		local t5260 = {
			Text = "Show Risk Colors",
			Default = true,
			Tooltip = "Color-codes risky toggle labels: red = Blatant, yellow = Warning, purple = Self-clip only."
		}

		function t5260.Callback(p1670)
			if v5620 and v5620.SetRiskColorsEnabled then
				v5620:SetRiskColorsEnabled(p1670)
			end
		end

		AddToggle51(p1669, "ShowRiskColors", t5260)
		p1669:AddDivider()
		local AddToggle52 = p1669.AddToggle
		local t5261 = {
			Text = "Loading Screen",
			Default = true,
			Tooltip = "Shows a loading screen on launch."
		}
		AddToggle52(p1669, "LoadingScreenEnabled", t5261)
		p1669:AddDivider()
		local AddLabel9 = p1669:AddLabel("Menu Bind")
		local AddKeyPicker3 = AddLabel9.AddKeyPicker
		local t5262 = { Default = "End", NoUI = true, Text = "Menu Keybind" }  -- FIX: menu bind set to End
		AddKeyPicker3(AddLabel9, "MenuKeybind", t5262)
		local AddToggle53 = p1669.AddToggle
		local t5263 = { Text = "Show Keybind List", Default = false }

		function t5263.Callback(p1671)
			if v5620.KeybindFrame then
				v5620.KeybindFrame.Visible = p1671
			end
		end

		AddToggle53(p1669, "ShowKeybindList", t5263)
		local AddLabel10 = p1669:AddLabel("Title Color")
		local AddColorPicker29 = AddLabel10.AddColorPicker
		local t5264 = { Default = Color3.new(1, 1, 1) }
		AddColorPicker29(AddLabel10, "TitleAccentColor", t5264)
	end

	local tweenService5 = game:GetService("TweenService")

	local function f1877()
		local t5265 = {}
		for _, t5266 in pairs(Toggles) do
			if t5266.TextLabel then
				local t5267 = t5266.Groupbox
				if t5267 then
					t5267 = t5266.Groupbox.Tab
					if not t5267 then
						t5267 = t5266.Groupbox
					end
				end
				local v5625 = t5266.Groupbox
				if v5625 then
					v5625 = t5266.Groupbox.TabName
					if not (v5625 or not t5267) then
						v5625 = t5267.Name
					end
				end
				if not v5625 then
					v5625 = nil
				end
				if v5625 then
					local t5268 = {
						name = t5266.TextLabel.Text,
						tab = v5625,
						tabObj = t5267,
						frame = t5266.TextLabel.Parent
					}
					t5265[#t5265 + 1] = t5268
				end
			end
		end
		for _, t5269 in pairs(Options) do
			if t5269.Text and t5269.OuterFrame then
				local t5270 = t5269.Groupbox
				if t5270 then
					t5270 = t5269.Groupbox.Tab
					if not t5270 then
						t5270 = t5269.Groupbox
					end
				end
				local v5626 = t5269.Groupbox
				if v5626 then
					v5626 = t5269.Groupbox.TabName
					if not (v5626 or not t5270) then
						v5626 = t5270.Name
					end
				end
				if not v5626 then
					v5626 = nil
				end
				if v5626 then
					local t5271 = {
						name = t5269.Text,
						tab = v5626,
						tabObj = t5270,
						frame = t5269.OuterFrame
					}
					t5265[#t5265 + 1] = t5271
				end
			end
		end
		return t5265
	end

	local function f1878(p1672, p1673)
		local t5272 = p1672.Tabs[p1673.tab]
		if t5272 and t5272.ShowTab then
			t5272:ShowTab()
		end
		local frame = p1673.frame
		if frame then
			local Parent16 = frame.Parent
			while Parent16 and not Parent16:IsA("ScrollingFrame") do
				Parent16 = Parent16.Parent
			end
			if Parent16 and Parent16:IsA("ScrollingFrame") then
				local v5627 = frame.AbsolutePosition.Y
				local v5628 = Parent16.AbsolutePosition.Y
				local v5629 = Parent16.CanvasPosition.Y
				local v5630 = math.max(0, v5627 - v5628 + v5629 - 40)
				Parent16.CanvasPosition = Vector2.new(0, v5630)
			end

			local function f1879()
				local v5631 = Instance.new("Frame")
				v5631.Name = "SearchHighlight"
				v5631.BackgroundColor3 = v5620.AccentColor
				v5631.BackgroundTransparency = 0.7
				v5631.BorderSizePixel = 0
				v5631.Size = UDim2.new(1, 4, 1, 4)
				v5631.Position = UDim2.new(0, -2, 0, -2)
				v5631.ZIndex = 50
				v5631.Parent = frame
				local t5273 = tweenService5
				local f1880 = t5273.Create
				local v5632 = TweenInfo.new(
					0.8,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t5274 = { BackgroundTransparency = 1 }
				f1880(t5273, v5631, v5632, t5274):Play()
				task.wait(0.85)
				v5631:Destroy()
			end

			task.spawn(f1879)
		end
	end

	local v5633 = 8

	function t5250.init(p1674)
		local AddTab5 = p1674:AddTab("Settings")
		local t5275 = p1674.Holder:FindFirstChildOfClass("Frame")
		local f1881, v5634, t5276
		if t5275 then
			local t5277 = v5620
			local f1882 = t5277.Create
			f1881 = {}
			v5634 = Color3.fromRGB(30, 30, 30)
			f1881.BackgroundColor3 = v5634
			f1881.BorderSizePixel = 0
			v5634 = Vector2.new(1, 0.5)
			f1881.AnchorPoint = v5634
			v5634 = UDim2.new(1, -10, 0.5, 0)
			f1881.Position = v5634
			v5634 = UDim2.new(0, 28, 0, 20)
			f1881.Size = v5634
			f1881.ZIndex = 10
			f1881.ClipsDescendants = true
			f1881.Parent = t5275
			local t5278 = f1882(t5277, "Frame", f1881)
			local t5279 = v5620
			local f1883 = t5279.Create
			f1881 = "UICorner"
			v5634 = {}
			v5634.CornerRadius = UDim.new(0, 3)
			v5634.Parent = t5278
			f1883(t5279, f1881, v5634)
			local t5280 = v5620
			local f1884 = t5280.Create
			f1881 = "UIStroke"
			v5634 = {}
			v5634.Color = Color3.fromRGB(40, 40, 40)
			v5634.Thickness = 1
			v5634.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			v5634.Parent = t5278
			f1884(t5280, f1881, v5634)
			local t5281 = v5620
			local f1885 = t5281.Create
			f1881 = "TextLabel"
			v5634 = { BackgroundTransparency = 1 }
			v5634.Size = UDim2.new(1, 0, 1, 0)
			v5634.Text = "..."
			v5634.TextColor3 = Color3.fromRGB(70, 70, 70)
			v5634.TextSize = 12
			v5634.FontFace = v5620.Font
			v5634.ZIndex = 12
			v5634.Parent = t5278
			local v5635 = f1885(t5281, f1881, v5634)
			local t5282 = v5620
			f1881 = t5282
			local f1886 = t5282.Create
			v5634 = "TextBox"
			local t5283 = {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				PlaceholderText = "Search...",
				PlaceholderColor3 = Color3.fromRGB(80, 80, 80),
				Text = "",
				TextColor3 = v5620.FontColor,
				FontFace = v5620.Font,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				Position = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 11,
				Visible = false,
				Parent = t5278
			}
			local t5284 = f1886(f1881, v5634, t5283)
			f1881 = v5620
			v5634 = f1881
			f1881 = f1881.Create
			local t5285 = { PaddingLeft = UDim.new(0, 8), Parent = t5284 }
			f1881(v5634, "UIPadding", t5285)
			f1881 = v5620
			v5634 = f1881
			f1881 = f1881.AddToRegistry
			local t5286 = { TextColor3 = "FontColor" }
			f1881(v5634, t5284, t5286)
			f1881 = false
			v5634 = nil
			local v5636 = 160
			local v5637 = 20

			local function f1887()
				if f1881 then
					return
				end
				f1881 = true
				v5635.Visible = false
				t5284.Visible = true
				local t5287 = tweenService5
				local f1888 = t5287.Create
				local v5638 = t5278
				local v5639 = TweenInfo.new(
					0.25,
					Enum.EasingStyle.Quart,
					Enum.EasingDirection.Out
				)
				local t5288 = { Size = UDim2.new(0, v5636, 0, v5637) }
				f1888(t5287, v5638, v5639, t5288):Play()

				local function f1889()
					t5284:CaptureFocus()
				end

				task.defer(f1889)
			end

			local v5640 = 28
			local v5641 = 20

			local function f1890()
				if not f1881 then
					return
				end
				if t5284:IsFocused() then
					return
				end
				if t5284.Text ~= "" then
					return
				end
				f1881 = false
				local t5289 = tweenService5
				local f1891 = t5289.Create
				local v5642 = t5278
				local v5643 = TweenInfo.new(
					0.2,
					Enum.EasingStyle.Quart,
					Enum.EasingDirection.In
				)
				local t5290 = { Size = UDim2.new(0, v5640, 0, v5641) }
				f1891(t5289, v5642, v5643, t5290):Play()

				local function f1892()
					if not f1881 then
						t5284.Visible = false
						v5635.Visible = true
					end
				end

				task.delay(0.2, f1892)
			end

			local function f1893()
				local function f1894()
					v5634 = nil
					f1887()
				end

				v5634 = task.delay(0.4, f1894)
			end

			t5278.MouseEnter:Connect(f1893)

			local function f1895()
				if v5634 then
					task.cancel(v5634)
					v5634 = nil
				end
				f1890()
			end

			t5278.MouseLeave:Connect(f1895)

			local function f1896(p1675)
				if p1675.UserInputType == Enum.UserInputType.MouseButton1 then
					if v5634 then
						task.cancel(v5634)
						v5634 = nil
					end
					f1887()
				end
			end

			t5278.InputBegan:Connect(f1896)
			while t5275 and not t5275:IsA("ScreenGui") do
				t5275 = t5275.Parent
			end
			local t5291 = v5620
			local f1897 = t5291.Create
			local t5292 = {
				BackgroundColor3 = v5620.MainColor,
				BorderSizePixel = 0,
				Size = UDim2.new(0, 200, 0, 0),
				Visible = false,
				ZIndex = 500,
				ClipsDescendants = true,
				Parent = t5275
			}
			local v5644 = f1897(t5291, "Frame", t5292)
			local t5293 = v5620
			local f1898 = t5293.Create
			local t5294 = {
				Color = v5620.OutlineColor,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = v5644
			}
			f1898(t5293, "UIStroke", t5294)
			local t5295 = v5620
			local AddToRegistry94 = t5295.AddToRegistry
			local t5296 = { BackgroundColor3 = "MainColor" }
			AddToRegistry94(t5295, v5644, t5296)
			v5620:AddGradient(v5644)
			local t5297 = v5620
			local f1899 = t5297.Create
			local t5298 = {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = v5644
			}
			f1899(t5297, "UIListLayout", t5298)
			local t5299 = {}
			local v5645 = v5633
			local v5646 = 0
			while true do
				v5646 = v5646 + 1
				t5276 = v5646
				if not (v5646 <= v5645) then
					break
				end
				local t5300 = v5620
				local f1900 = t5300.Create
				local t5301 = {
					BackgroundColor3 = v5620.MainColor,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 0, 22),
					FontFace = v5620.Font,
					TextColor3 = v5620.FontColor,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = "",
					ZIndex = 502,
					Visible = false,
					Parent = v5644
				}
				local t5302 = f1900(t5300, "TextButton", t5301)
				local t5303 = v5620
				local f1901 = t5303.Create
				local t5304 = { PaddingLeft = UDim.new(0, 6), Parent = t5302 }
				f1901(t5303, "UIPadding", t5304)
				local v5647 = t5302

				local function f1902()
					v5647.BackgroundTransparency = 0
					v5647.BackgroundColor3 = v5620.AccentColor
					v5647.TextColor3 = Color3.new(0, 0, 0)
				end

				t5302.MouseEnter:Connect(f1902)
				local v5648 = t5302

				local function f1903()
					v5648.BackgroundTransparency = 1
					v5648.TextColor3 = v5620.FontColor
				end

				t5302.MouseLeave:Connect(f1903)
				t5299[v5646] = t5302
			end
			t5276 = {}

			local function f1904(p1676)
				local gsub9 = p1676:lower():gsub("^%s+", ""):gsub("%s+$", "")
				local v5649 = v5633
				for index53 = 1, v5649 do
					t5299[index53].Visible = false
					t5299[index53].Text = ""
				end
				t5276 = {}
				if gsub9 == "" then
					v5644.Visible = false
					return
				end
				local items32 = f1877(p1674)
				local items33 = {}
				local t5305 = {}
				for _, t5306 in ipairs(items32) do
					if t5306.name:lower():find(gsub9, 1, true) then
						local v5650 = t5306.name .. "|" .. t5306.tab
						if not t5305[v5650] then
							t5305[v5650] = true
							items33[#items33 + 1] = t5306
						end
					end
					if v5633 <= #items33 then
						break
					end
				end
				if #items33 == 0 then
					v5644.Visible = false
					return
				end
				for v5651, t5307 in ipairs(items33) do
					local v5652 = t5299[v5651]
					v5652.Text = t5307.name .. "  \183  " .. t5307.tab
					v5652.Visible = true
					t5276[v5651] = t5307
				end
				local AbsolutePosition7 = t5278.AbsolutePosition
				local AbsoluteSize8 = t5278.AbsoluteSize
				v5644.Position = UDim2.fromOffset(
					AbsolutePosition7.X,
					AbsolutePosition7.Y + AbsoluteSize8.Y + 2
				)
				v5644.Size = UDim2.fromOffset(
					math.max(AbsoluteSize8.X, 200),
					#items33 * 22
				)
				v5644.Visible = true
			end

			local v5653 = v5633
			for index54 = 1, v5653 do
				local v5654 = index54

				local function f1905()
					local v5655 = t5276[v5654]
					if v5655 then
						f1878(p1674, v5655)
						t5284.Text = ""
						v5644.Visible = false
						t5284:ReleaseFocus()
					end
				end

				t5299[index54].MouseButton1Click:Connect(f1905)
			end

			local function f1906()
				if t5284:IsFocused() then
					v5620:PlayTypeSound()
				end
				f1904(t5284.Text)
			end

			t5284:GetPropertyChangedSignal("Text"):Connect(f1906)

			local function f1907()
				task.wait(0.15)
				v5644.Visible = false
				f1890()
			end

			t5284.FocusLost:Connect(f1907)
		end
		local AddLeftTabbox4 = AddTab5:AddLeftTabbox()
		t5250.initCheatSettingsSection(AddLeftTabbox4:AddTab("Cheat Settings"))
		t5250.initUISettingsSection(AddLeftTabbox4:AddTab("UI Settings"))
		local ApplyToTab = v5624:ApplyToTab(AddTab5)
		if ApplyToTab and ApplyToTab.BoxFrame then
			ApplyToTab.BoxFrame.Visible = false
		end
		v5623:SetLibrary(v5620)
		v5623:SetThemeManager(v5624)
		v5622:BuildConfigSection(AddTab5)
	end

	function t5250.wireFunMode(p1677)
		if p1677 and p1677.reflow then
			pcall(p1677.reflow)
		end
		local FunMode = getgenv and getgenv().Toggles or rawget(getfenv(), "Toggles")
		if FunMode then
			FunMode = FunMode.FunMode
		end
		if not (FunMode and p1677) then
			return
		end

		local function f1908(p1678)
			local _ = pcall
			local setVisible = p1677.setVisible
			local v5656
			v5656 = p1678 == true
			pcall(setVisible, v5656)
			pcall(p1677.spawnRainbowParticles)
		end

		FunMode:OnChanged(f1908)
	end

	return t5250
