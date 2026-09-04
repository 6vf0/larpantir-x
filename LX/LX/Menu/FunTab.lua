	LPH_ATTRIBUTES(VM(NONE))
	local t5779 = {}
	local v5999 = p1793("Menu/ExploitTab")
	p1793("GUI/Library")
	local tweenService6 = game:GetService("TweenService")
	local players76 = game:GetService("Players")
	local coreGui3 = game:GetService("CoreGui")
	local userInputService11 = game:GetService("UserInputService")
	game:GetService("RunService")
	local LocalPlayer69 = players76.LocalPlayer
	t5779._tab = nil
	t5779._window = nil

	local function f2156(p1794)
		local t5780 = {}
		for _, t5781 in pairs(p1794.Tabs) do
			if t5781.TabButton and t5781.TabButton.Visible then
				t5780[#t5780 + 1] = t5781.TabButton
			end
		end
		return t5780
	end

	local function f2157(p1795)
		for _, t5782 in pairs(p1795.Tabs) do
			if t5782.TabFrame and t5782.TabFrame.Visible then
				return t5782
			end
		end
		return nil
	end

	local function f2158(p1796, p1797)
		local items41 = f2156(p1796)
		local v6000 = math.max(1, #items41)
		local v6001 = UDim2.new(1 / v6000, 0, 1, 0)
		for _, v6002 in ipairs(items41) do
			if p1797 then
				local t5783 = tweenService6
				local f2159 = t5783.Create
				local v6003 = TweenInfo.new(
					0.25,
					Enum.EasingStyle.Quart,
					Enum.EasingDirection.Out
				)
				local t5784 = { Size = v6001 }
				f2159(t5783, v6002, v6003, t5784):Play()
			else
				v6002.Size = v6001
			end
		end

		local function f2160()
			local t5785 = f2157(p1796)
			if t5785 and t5785.UpdateIndicator then
				pcall(t5785.UpdateIndicator, t5785, p1797)
			end
		end

		task.defer(f2160)
		if p1797 then
			task.delay(0.25, f2160)
		end
	end

	function t5779.reflow()
		if not t5779._window then
			return
		end
		f2158(t5779._window, false)
	end

	function t5779.setVisible(p1798)
		local _tab = t5779._tab
		local _window = t5779._window
		if not (_tab and _tab.TabButton and _window) then
			return
		end
		if p1798 then
			if _tab.TabButton.Visible then
				return
			end
			_tab.TabButton.Size = UDim2.new(0, 0, 1, 0)
			_tab.TabButton.Visible = true
			f2158(_window, true)
		else
			if not _tab.TabButton.Visible then
				return
			end
			if _tab.TabFrame and _tab.TabFrame.Visible then
				for _, t5786 in pairs(_window.Tabs) do
					if not (t5786 == _tab or not t5786.TabButton or
						not (t5786.TabButton.Visible and t5786.ShowTab)) then
						t5786:ShowTab()
						break
					end
				end
			end
			local t5787 = tweenService6
			local f2161 = t5787.Create
			local TabButton = _tab.TabButton
			local v6004 = TweenInfo.new(
				0.2,
				Enum.EasingStyle.Quart,
				Enum.EasingDirection.In
			)
			local t5788 = { Size = UDim2.new(0, 0, 1, 0) }
			f2161(t5787, TabButton, v6004, t5788):Play()

			local function f2162()
				if _tab.TabButton then
					_tab.TabButton.Visible = false
				end
				f2158(_window, true)
			end

			task.delay(0.2, f2162)
		end
	end

	local v6005 = nil

	local function f2163()
		if v6005 and v6005.Parent then
			return v6005
		end
		local v6006 = Instance.new("ScreenGui")
		v6006.Name = "LarpantirX_FunParticles"
		v6006.IgnoreGuiInset = true
		v6006.ResetOnSpawn = false
		v6006.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		v6006.DisplayOrder = 2147483647
		local v6007 = false
		if gethui then
			local v6008, v6009
			v6009, v6008 = pcall(gethui)
			if v6009 and v6008 then
				v6006.Parent = v6008
				v6007 = true
			end
		end
		if not v6007 then
			local function f2164()
				v6006.Parent = coreGui3
			end

			if not pcall(f2164) then
				v6006.Parent = LocalPlayer69:WaitForChild("PlayerGui")
			end
		end
		v6005 = v6006
		return v6006
	end

	local v6010 = 6
	local v6011 = 0.9

	local function f2165(p1799, p1800, p1801)
		local v6012 = Instance.new("Frame")
		v6012.Size = UDim2.fromOffset(v6010, v6010)
		v6012.AnchorPoint = Vector2.new(0.5, 0.5)
		v6012.Position = UDim2.fromOffset(p1800, p1801)
		v6012.BackgroundColor3 = Color3.fromHSV(math.random(), 1, 1)
		v6012.BorderSizePixel = 0
		v6012.BackgroundTransparency = 0
		v6012.ZIndex = 100
		v6012.Parent = p1799
		local v6013 = Instance.new("UICorner")
		v6013.CornerRadius = UDim.new(1, 0)
		v6013.Parent = v6012
		local v6014 = math.random(-200, 200)
		local v6015 = math.random(120, 320)
		local v6016 = math.random(-90, -10)
		local v6017 = v6011
		local v6018 = UDim2.fromOffset(p1800 + v6014, p1801 + v6015)
		local t5789 = tweenService6
		local f2166 = t5789.Create
		local v6019 = TweenInfo.new(
			v6017,
			Enum.EasingStyle.Quad,
			Enum.EasingDirection.In
		)
		local t5790 = { Position = v6018, BackgroundTransparency = 1 }
		f2166(t5789, v6012, v6019, t5790):Play()
		local t5791 = tweenService6
		local f2167 = t5791.Create
		local v6020 = TweenInfo.new(
			v6017 * 0.4,
			Enum.EasingStyle.Sine,
			Enum.EasingDirection.Out
		)
		local t5792 = { Position = UDim2.fromOffset(p1800 + v6014 * 0.35, p1801 + v6016) }
		f2167(t5791, v6012, v6020, t5792):Play()

		local function f2168()
			if v6012 then
				local function f2169()
					v6012:Destroy()
				end

				pcall(f2169)
			end
		end

		task.delay(v6017, f2168)
	end

	local v6021 = 90
	local v6022 = 0.5

	function t5779.spawnRainbowParticles()
		local v6023 = f2163()

		local function f2170()
			local v6024 = os.clock()
			local v6025 = v6021
			while os.clock() - v6024 < v6022 do
				local GetMouseLocation2 = userInputService11:GetMouseLocation()
				f2165(v6023, GetMouseLocation2.X, GetMouseLocation2.Y)
				task.wait(1 / v6025)
			end
		end

		task.spawn(f2170)
	end

	function t5779.init(p1802)
		t5779._window = p1802
		local AddTab12 = p1802:AddTab("Fun")
		t5779._tab = AddTab12
		local AddLeftGroupbox2 = AddTab12:AddLeftGroupbox("Sounds")
		v5999.initParrySoundSection(AddLeftGroupbox2)
		v5999.initBlockBreakSoundSection(AddLeftGroupbox2)
		if AddTab12.TabButton then
			AddTab12.TabButton.Visible = false
		end
		f2158(p1802, false)
	end

	return t5779
