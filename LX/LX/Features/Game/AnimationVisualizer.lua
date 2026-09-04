	local t4965 = {}
	local t4966 = p1537("Utility/CoreGuiManager")
	local v5280 = p1537("Features/Combat/Defense")
	local t4967 = p1537("GUI/Library")
	local Maid = p1537("Utility/Maid")
	local Signal = p1537("Utility/Signal")
	local v5282 = Maid.new()
	local runService31 = game:GetService("RunService")
	local userInputService7 = game:GetService("UserInputService")
	local players69 = game:GetService("Players")
	local v5283 = t4966.imark(Instance.new("ScreenGui"))
	v5283.Name = "ScreenGui"
	v5283.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	v5283.Enabled = false
	local v5284 = Instance.new("Frame")
	v5284.Name = "Outer"
	v5284.BackgroundColor3 = Color3.new(1, 1, 1)
	v5284.Position = UDim2.new(0.27, 0, 0.216, 0)
	v5284.BorderColor3 = Color3.new()
	v5284.Size = UDim2.new(0, 260, 0, 301.75)
	v5284.ZIndex = 100
	v5284.Parent = v5283
	local v5285 = Instance.new("Frame")
	v5285.Name = "Inner"
	v5285.BackgroundColor3 = t4967.MainColor
	v5285.BorderMode = Enum.BorderMode.Inset
	v5285.BorderColor3 = t4967.OutlineColor
	v5285.Size = UDim2.new(1, 0, 1, 0)
	v5285.Parent = v5284
	local v5286 = Instance.new("TextLabel")
	v5286.Name = "AnimationVisualizer"
	v5286.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json")
	v5286.TextColor3 = t4967.AccentColor
	v5286.Text = "Animation Visualizer"
	v5286.BackgroundColor3 = Color3.new()
	v5286.BorderSizePixel = 0
	v5286.BackgroundTransparency = 1
	v5286.Position = UDim2.new(0, 5, 0, 5)
	v5286.TextXAlignment = Enum.TextXAlignment.Left
	v5286.BorderColor3 = Color3.new()
	v5286.TextSize = 17
	v5286.Size = UDim2.new(1, 0, 0, 20)
	v5286.Parent = v5285
	local v5287 = Instance.new("Frame")
	v5287.Name = "SliderOuter"
	v5287.BackgroundColor3 = Color3.new(1, 1, 1)
	v5287.Position = UDim2.new(0.323, -78, 0.835, 24)
	v5287.BorderColor3 = Color3.new()
	v5287.BorderSizePixel = 0
	v5287.Size = UDim2.new(0, 247, 0, 15)
	v5287.Parent = v5285
	local v5288 = Instance.new("TextLabel")
	v5288.Name = "SliderText"
	v5288.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json")
	v5288.TextColor3 = t4967.FontColor
	v5288.Text = "0.000 / ? (?ms)"
	v5288.BackgroundTransparency = 1
	v5288.BackgroundColor3 = Color3.new(1, 1, 1)
	v5288.BorderSizePixel = 0
	v5288.BorderColor3 = Color3.new()
	v5288.TextSize = 12
	v5288.ZIndex = 12
	v5288.Size = UDim2.new(1, 0, 1, 0)
	v5288.Parent = v5287
	local v5289 = Instance.new("Frame")
	v5289.Name = "SliderFill"
	v5289.BorderMode = Enum.BorderMode.Inset
	v5289.BorderColor3 = t4967.AccentColorDark
	v5289.BackgroundColor3 = t4967.AccentColor
	v5289.Size = UDim2.new(0, 1, 1, 0)
	v5289.ZIndex = 10
	v5289.Parent = v5287
	local v5290 = Instance.new("Frame")
	v5290.Name = "HideBorderRight"
	v5290.BackgroundColor3 = t4967.AccentColor
	v5290.Position = UDim2.new(1, 0, 0, 0)
	v5290.BorderColor3 = Color3.new()
	v5290.BorderSizePixel = 0
	v5290.Size = UDim2.new(0, 1, 1, 0)
	v5290.Parent = v5289
	v5290.Visible = false
	local v5291 = Instance.new("Frame")
	v5291.Name = "SliderInner"
	v5291.BorderColor3 = Color3.new()
	v5291.BackgroundColor3 = t4967.MainColor
	v5291.Size = UDim2.new(1, 0, 1, 0)
	v5291.Parent = v5287
	local v5292 = Instance.new("TextButton")
	v5292.Name = "FrameBackwards"
	v5292.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
	v5292.TextColor3 = Color3.new()
	v5292.Text = ""
	v5292.Position = UDim2.new(0.323, -78, 0.835, -2)
	v5292.BackgroundColor3 = t4967.MainColor
	v5292.BorderColor3 = Color3.new()
	v5292.TextSize = 14
	v5292.Size = UDim2.new(0, 70, 0, 20)
	v5292.Parent = v5285
	local v5293 = Instance.new("ImageLabel")
	v5293.Name = "Icon"
	v5293.ScaleType = Enum.ScaleType.Crop
	v5293.BorderColor3 = Color3.new()
	v5293.BackgroundColor3 = t4967.FontColor
	v5293.Image = "rbxassetid://10734961526"
	v5293.BackgroundTransparency = 1
	v5293.Position = UDim2.new(0.5, -8, 0.5, -8)
	v5293.SizeConstraint = Enum.SizeConstraint.RelativeXX
	v5293.BorderSizePixel = 0
	v5293.Size = UDim2.new(0, 16, 0, 16)
	v5293.Parent = v5292
	local v5294 = Instance.new("TextButton")
	v5294.Name = "PlayStop"
	v5294.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
	v5294.TextColor3 = Color3.new()
	v5294.BorderColor3 = Color3.new()
	v5294.Text = ""
	v5294.Position = UDim2.new(0.323, 0, 0.835, -2)
	v5294.BackgroundColor3 = t4967.MainColor
	v5294.TextSize = 14
	v5294.Size = UDim2.new(0, 91, 0, 20)
	v5294.Parent = v5285
	local v5295 = Instance.new("ImageLabel")
	v5295.Name = "Icon"
	v5295.BorderColor3 = Color3.new()
	v5295.BackgroundColor3 = t4967.FontColor
	v5295.Image = "rbxassetid://10734919336"
	v5295.BackgroundTransparency = 1
	v5295.Position = UDim2.new(0.5, -8, 0.5, -8)
	v5295.SizeConstraint = Enum.SizeConstraint.RelativeXX
	v5295.BorderSizePixel = 0
	v5295.Size = UDim2.new(0, 16, 0, 16)
	v5295.Parent = v5294
	local v5296 = Instance.new("ViewportFrame")
	v5296.Name = "ViewportFrame"
	v5296.Visible = false
	v5296.BorderMode = Enum.BorderMode.Inset
	v5296.LightColor = Color3.new(0.549, 0.525, 0.435)
	v5296.Ambient = Color3.new(0.318, 0.318, 0.318)
	v5296.Position = UDim2.new(0, 4, 0, 26)
	v5296.BackgroundColor3 = t4967.MainColor
	v5296.BorderColor3 = Color3.new()
	v5296.Size = UDim2.new(1, -8, 0, 195)
	v5296.Parent = v5285
	local v5297 = Instance.new("WorldModel", v5296)
	local v5298 = Instance.new("Camera", v5296)
	v5298.CameraType = Enum.CameraType.Scriptable
	v5298.FieldOfView = 70
	local v5299 = Instance.new("TextLabel")
	v5299.Name = "SpeedText"
	v5299.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json")
	v5299.TextColor3 = t4967.FontColor
	v5299.Text = "Speed (???)"
	v5299.BackgroundTransparency = 1
	v5299.BackgroundColor3 = Color3.new(1, 1, 1)
	v5299.BorderSizePixel = 0
	v5299.BorderColor3 = Color3.new()
	v5299.TextSize = 12
	v5299.Size = UDim2.new(0, 82, 0, 20)
	v5299.ZIndex = 19
	v5299.Parent = v5296
	local v5300 = Instance.new("Frame")
	v5300.Name = "NoViewportFrame"
	v5300.BackgroundColor3 = t4967.MainColor
	v5300.Position = UDim2.new(0, 4, 0, 26)
	v5300.BorderColor3 = Color3.new()
	v5300.BorderMode = Enum.BorderMode.Inset
	v5300.Size = UDim2.new(1, -8, 0, 195)
	v5300.Parent = v5285
	local v5301 = Instance.new("TextLabel")
	v5301.Name = "TextLabel"
	v5301.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json")
	v5301.TextColor3 = t4967.FontColor
	v5301.BorderColor3 = Color3.new()
	v5301.Text = "Unknown Error"
	v5301.BackgroundColor3 = Color3.new(1, 1, 1)
	v5301.BorderSizePixel = 0
	v5301.BackgroundTransparency = 1
	local v5302 = 0
	v5301.Position = UDim2.new(0.0968, 0, 0.369, v5302)
	v5301.TextWrapped = true
	v5301.TextSize = 14
	v5301.Size = UDim2.new(0, 200, 0, 50)
	v5301.Parent = v5300
	local v5303 = Instance.new("Frame")
	v5303.Name = "Color"
	v5303.BackgroundColor3 = t4967.AccentColor
	v5303.BorderColor3 = Color3.new()
	v5303.BorderSizePixel = 0
	v5302 = 0
	local v5304 = 2
	v5303.Size = UDim2.new(1, 0, v5302, v5304)
	v5303.Parent = v5285
	local v5305 = Instance.new("TextButton")
	v5305.Name = "FrameForwards"
	v5305.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
	v5305.TextColor3 = Color3.new()
	v5305.Text = ""
	v5302 = 99
	v5304 = 0.835
	local v5306 = -2
	v5305.Position = UDim2.new(0.323, v5302, v5304, v5306)
	v5305.BackgroundColor3 = t4967.MainColor
	v5305.BorderColor3 = Color3.new()
	v5305.TextSize = 14
	v5305.Size = UDim2.new(0, 69, 0, 20)
	v5305.Parent = v5285
	local v5307 = Instance.new("ImageLabel")
	v5307.Name = "Icon"
	v5307.ScaleType = Enum.ScaleType.Crop
	v5307.BorderColor3 = Color3.new()
	v5307.BackgroundColor3 = t4967.FontColor
	v5307.Image = "rbxassetid://10734961809"
	v5307.BackgroundTransparency = 1
	v5302 = 0.5
	v5304 = -8
	v5306 = 0.5
	local v5308 = -8
	v5307.Position = UDim2.new(v5302, v5304, v5306, v5308)
	v5307.SizeConstraint = Enum.SizeConstraint.RelativeXX
	v5307.BorderSizePixel = 0
	v5307.Size = UDim2.new(0, 16, 0, 16)
	v5307.Parent = v5305
	local v5309 = Instance.new("TextBox")
	v5309.Name = "AnimationTextbox"
	v5309.CursorPosition = -1
	v5302 = t4967.FontColor
	v5309.TextColor3 = v5302
	v5309.Text = "rbxassetid://0"
	v5302 = t4967.MainColor
	v5309.BackgroundColor3 = v5302
	v5302 = UDim2.new(0.323, -78, 0.835, -24)
	v5309.Position = v5302
	v5302 = Color3.new()
	v5309.BorderColor3 = v5302
	v5302 = Font.new("rbxasset://fonts/families/RobotoMono.json")
	v5309.FontFace = v5302
	v5309.TextSize = 14
	v5302 = UDim2.new(0, 246, 0, 15)
	v5309.Size = v5302
	v5309.Parent = v5285
	v5302 = nil
	v5304 = nil
	v5306 = false
	v5308 = 0

	local function f1811(p1538, p1539, p1540, p1541, p1542)
		return (1 - (p1538 - p1539) / (p1540 - p1539)) * p1541 + (p1538 - p1539) / (p1540 - p1539) * p1542
	end

	local function f1812(p1543, _)
		if not p1543 then
			return
		end
		v5304 = nil
		v5302 = nil
		local t4969 = v5280.agpd(v5309.Text)
		if not t4969 then
			return (t4965.message("No Playback Data Found"))
		end
		local _ = next
		local v5310, v5311
		v5311, v5310 = v5296:GetDescendants()
		while true do
			local t4970
			v5310, t4970 = next(v5311, v5310)
			if v5310 == nil then
				break
			end
			if t4970.ClassName == "Model" then
				t4970:Destroy()
			end
		end
		local Clone6 = t4969.entity:Clone()
		Clone6.Parent = v5297
		Clone6:PivotTo(CFrame.new(0, 0, 0))
		if not Clone6.PrimaryPart then
			return (t4965.message("No Primary Part Found"))
		end
		local t4971, _
		_, t4971 = Clone6:GetBoundingBox()
		v5298.CFrame = CFrame.lookAt(
			Clone6.PrimaryPart.Position - Vector3.new(0, 0, t4971.Magnitude),
			Clone6.PrimaryPart.Position
		)
		local FindFirstChildWhichIsA13 = Clone6:FindFirstChildWhichIsA("Animator", true)
		if not FindFirstChildWhichIsA13 then
			return (t4965.message("No Animator Found"))
		end
		local _ = next
		local v5312, v5313
		v5313, v5312 = FindFirstChildWhichIsA13:GetPlayingAnimationTracks()
		while true do
			local v5314
			v5312, v5314 = next(v5313, v5312)
			if v5312 == nil then
				break
			end
			v5314:Stop()
		end
		local v5315 = Instance.new("Animation")
		v5315.AnimationId = v5309.Text
		v5302 = t4969
		v5304 = FindFirstChildWhichIsA13:LoadAnimation(v5315)
		v5304:Play(0, 100, 0)
		v5304.Priority = Enum.AnimationPriority.Action
		v5304.Looped = true

		local function f1813()
			v5308 = 0
		end

		v5282:mark(v5304.DidLoop:Connect(f1813))
		v5308 = 0
		v5296.Visible = true
		v5300.Visible = false
	end

	local function f1814(p1544, p1545)
		if not v5302 then
			return nil
		end
		if p1544 <= 0 then
			return 0
		end
		local v5316 = 0
		local v5317 = 0
		local v5318 = 0
		while v5316 < p1544 do
			local last = v5302:last(v5317)
			if not last then
				last = 1
			end
			local v5319 = last * 0.01
			v5318 = v5318 + 1
			if math.max(p1545 * 100 * 10, 1000) <= v5318 then
				break
			end
			if p1544 < v5316 + v5319 then
				v5317 = v5317 + (p1544 - v5316) / last
				break
			end
			v5316 = v5316 + v5319
			v5317 = v5317 + 0.01
		end
		return v5317
	end

	local function f1815(p1546)
		if not v5283.Enabled then
			return
		end
		local v5320 = v5306 and "rbxassetid://10734923549" or "rbxassetid://10734919336"
		v5295.Image = v5320
		local v5321 = v5287.AbsoluteSize.X
		local v5322 = v5304 and f1811(v5304.TimePosition, 0, v5304.Length, 0, v5321) or 0
		local v5323 = v5304
		if v5323 then
			v5323 = v5302
		end
		if v5323 then
			local _ = string.format
			local TimePosition = v5304.TimePosition
			local Length = v5304.Length
			local _ = math.round
			local v5324 = f1814(v5304.TimePosition, v5304.Length)
			if not v5324 then
				v5324 = 0
			end
			v5323 = string.format(
				"%.3f/%.3f (%ims)",
				TimePosition,
				Length,
				math.round(v5324 * 1000)
			)
		end
		if not v5323 then
			v5323 = "0.000 / ??? (???ms)"
		end
		v5288.Text = v5323
		local v5325
		v5325 = not (v5322 == 0)
		v5289.Visible = v5325
		v5289.Size = UDim2.new(0, math.max(math.ceil(v5322), 1), 1, 0)
		local v5326
		v5326 = v5322 == v5321
		if not v5326 then
			v5326 = v5322 == 0
		end
		v5290.Visible = not v5326
		local v5327 = v5304 and string.format("Speed (%.2f)", v5304.Speed) or "Speed (???)"
		v5299.Text = v5327
		if v5304 and v5306 then
			local _ = string.format
			local t4972 = v5302
			local last2 = t4972.last
			local v5328 = f1814(v5304.TimePosition, v5304.Length)
			if not v5328 then
				v5328 = 0
			end
			local v5329 = last2(t4972, v5328)
			if not v5329 then
				v5329 = 0
			end
			v5299.Text = string.format("Speed (%.2f)", v5329)
		end
		if not (v5304 and v5302) then
			return
		end
		if v5306 then
			return (v5304:AdjustSpeed(0))
		end
		v5308 = v5308 + p1546
		local t4973 = v5304
		local AdjustSpeed = t4973.AdjustSpeed
		local last3 = v5302:last(v5308)
		if not last3 then
			last3 = 0
		end
		AdjustSpeed(t4973, last3)
	end

	local function f1816()
		if not v5304 then
			return
		end
		if not v5304.IsPlaying then
			return
		end
		v5306 = not v5306
	end

	local function f1817()
		if not v5304 then
			return
		end
		v5304.TimePosition = math.max(v5304.TimePosition - 0.01, 0)
	end

	local function f1818()
		if not v5304 then
			return
		end
		v5304.TimePosition = math.min(v5304.TimePosition + 0.01, v5304.Length)
	end

	local function f1819(p1547, p1548)
		if p1548 then
			return
		end
		if p1547.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end
		while v5283.Enabled and
			userInputService7:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
			if not v5304 then
				return
			end
			v5306 = true
			local GetMouse2 = players69.LocalPlayer:GetMouse()
			local v5330 = v5287.AbsoluteSize.X
			v5304.TimePosition = f1811(
				math.clamp(GetMouse2.X - v5287.AbsolutePosition.X, 0, v5330),
				0,
				v5330,
				0,
				v5304.Length
			)
			runService31.PreRender:Wait()
		end
		local v5331 = f1814(v5304.TimePosition, v5304.Length)
		if not v5331 then
			v5331 = 0
		end
		v5308 = v5331
	end

	local function f1820(p1549, p1550)
		if p1550 then
			return
		end
		if p1549.KeyCode == Enum.KeyCode.Space then
			return (f1816())
		end
		if p1549.KeyCode == Enum.KeyCode.Right then
			return (f1818())
		end
		if p1549.KeyCode == Enum.KeyCode.Left then
			return (f1817())
		end
	end

	function t4965:visible()
		v5283.Enabled = self
	end

	function t4965.message(p1551)
		v5296.Visible = false
		v5300.Visible = true
		v5301.Text = p1551
	end

	function t4965.init()
		v5283.Name = "AnimationVisualizer"
		v5283.Enabled = false
		v5283.DisplayOrder = 1
		t4967:MakeDraggable(v5284)
		local t4974 = t4967
		local AddToRegistry73 = t4974.AddToRegistry
		local t4975 = { BackgroundColor3 = "AccentColor" }
		AddToRegistry73(t4974, v5303, t4975, true)
		local t4976 = t4967
		local AddToRegistry74 = t4976.AddToRegistry
		local t4977 = { TextColor3 = "AccentColor" }
		AddToRegistry74(t4976, v5286, t4977, true)
		local t4978 = t4967
		local AddToRegistry75 = t4978.AddToRegistry
		local t4979 = { BackgroundColor3 = "AccentColor" }
		AddToRegistry75(t4978, v5290, t4979, true)
		local t4980 = t4967
		local AddToRegistry76 = t4980.AddToRegistry
		local t4981 = { BackgroundColor3 = "AccentColor" }
		AddToRegistry76(t4980, v5289, t4981, true)
		local t4982 = t4967
		local AddToRegistry77 = t4982.AddToRegistry
		local t4983 = { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" }
		AddToRegistry77(t4982, v5285, t4983, true)
		local t4984 = t4967
		local AddToRegistry78 = t4984.AddToRegistry
		local t4985 = { BackgroundColor3 = "MainColor", BorderColor3 = "Black" }
		AddToRegistry78(t4984, v5294, t4985, true)
		local t4986 = t4967
		local AddToRegistry79 = t4986.AddToRegistry
		local t4987 = {
			BackgroundColor3 = "MainColor",
			BorderColor3 = "Black",
			TextColor3 = "FontColor"
		}
		AddToRegistry79(t4986, v5309, t4987, true)
		local t4988 = t4967
		local AddToRegistry80 = t4988.AddToRegistry
		local t4989 = { ImageColor3 = "FontColor" }
		AddToRegistry80(t4988, v5293, t4989, true)
		local t4990 = t4967
		local AddToRegistry81 = t4990.AddToRegistry
		local t4991 = { ImageColor3 = "FontColor" }
		AddToRegistry81(t4990, v5295, t4991, true)
		local t4992 = t4967
		local AddToRegistry82 = t4992.AddToRegistry
		local t4993 = { ImageColor3 = "FontColor" }
		AddToRegistry82(t4992, v5307, t4993, true)
		local t4994 = t4967
		local AddToRegistry83 = t4994.AddToRegistry
		local t4995 = { TextColor3 = "FontColor" }
		AddToRegistry83(t4994, v5301, t4995, true)
		local t4996 = t4967
		local AddToRegistry84 = t4996.AddToRegistry
		local t4997 = { TextColor3 = "FontColor" }
		AddToRegistry84(t4996, v5299, t4997, true)
		local t4998 = t4967
		local AddToRegistry85 = t4998.AddToRegistry
		local t4999 = { BackgroundColor3 = "MainColor", BorderColor3 = "Black" }
		AddToRegistry85(t4998, v5300, t4999, true)
		local t5000 = t4967
		local AddToRegistry86 = t5000.AddToRegistry
		local t5001 = { BackgroundColor3 = "MainColor", BorderColor3 = "Black" }
		AddToRegistry86(t5000, v5292, t5001, true)
		local t5002 = t4967
		local AddToRegistry87 = t5002.AddToRegistry
		local t5003 = { BackgroundColor3 = "MainColor", BorderColor3 = "Black" }
		AddToRegistry87(t5002, v5305, t5003, true)
		local t5004 = t4967
		local AddToRegistry88 = t5004.AddToRegistry
		local t5005 = { BackgroundColor3 = "MainColor", BorderColor3 = "Black" }
		AddToRegistry88(t5004, v5296, t5005, true)
		local t5006 = t4967
		local AddToRegistry89 = t5006.AddToRegistry
		local t5007 = { BorderColor3 = "Black" }
		AddToRegistry89(t5006, v5287, t5007, true)
		local t5008 = t4967
		local AddToRegistry90 = t5008.AddToRegistry
		local t5009 = { BackgroundColor3 = "MainColor", BorderColor3 = "Black" }
		AddToRegistry90(t5008, v5291, t5009, true)
		local t5010 = t4967
		local AddToRegistry91 = t5010.AddToRegistry
		local t5011 = { BackgroundColor3 = "AccentColor", BorderColor3 = "AccentColorDark" }
		AddToRegistry91(t5010, v5289, t5011, true)
		local t5012 = t4967
		local AddToRegistry92 = t5012.AddToRegistry
		local t5013 = { BackgroundColor3 = "AccentColor" }
		AddToRegistry92(t5012, v5290, t5013, true)
		local t5014 = t4967
		local AddToRegistry93 = t5014.AddToRegistry
		local t5015 = { TextColor3 = "FontColor" }
		AddToRegistry93(t5014, v5288, t5015, true)
		v5296.CurrentCamera = v5298
		t4965.message("Waiting For Animation ID")
		local v5332 = Signal.new(v5309.FocusLost)
		local v5333 = Signal.new(runService31.PreRender)
		local v5334 = Signal.new(v5294.MouseButton1Click)
		local v5335 = Signal.new(v5284.InputBegan)
		local v5336 = Signal.new(v5292.MouseButton1Click)
		local v5337 = Signal.new(v5305.MouseButton1Click)
		v5282:add(Signal.new(v5287.InputBegan):connect("AnimationVisualizer_SliderInputBegan", f1819))
		v5282:add(v5337:connect("AnimationVisualizer_FrameForwardsClick", f1818))
		v5282:add(v5336:connect("AnimationVisualizer_FrameBackwardsClick", f1817))
		v5282:add(v5335:connect("AnimationVisualizer_OuterInputBegan", f1820))
		v5282:add(v5334:connect("AnimationVisualizer_PlayStopClicked", f1816))
		v5282:add(v5333:connect("AnimationVisualizer_PlaybackLoop", f1815))
		v5282:add(v5332:connect("AnimationVisualizer_IdFocusLost", f1812))
		t4967.AnimationVisualizerFrame = v5284
	end

	function t4965.detach()
		v5282:clean()
	end

	return t4965
