	LPH_ATTRIBUTES(VM(NONE))
	local f1380 = nil
	local t4679 = {}
	local textService2 = game:GetService("TextService")
	local runService16 = game:GetService("RunService")
	local t4680 = getgenv and getgenv().DrawingImmediate or rawget(_G, "DrawingImmediate")
	if not t4680 then
		t4680 = rawget(getfenv(0), "DrawingImmediate")
	end
	local v4497
	v4497 = type(t4680) == "table"
	if v4497 then
		v4497 = type(t4680.Rectangle) == "function"
	end
	if v4497 then
		v4497 = type(t4680.GetPaint) == "function"
	end
	local shared8 = shared
	if shared8 then
		shared8 = shared.LarpantirX_UseImmediateDrawing == true
	end
	if not v4497 then
		shared8 = v4497
	end
	local shared9 = shared
	if shared9 then
		shared9 = shared.LarpantirX_Streamproof == false
	end
	if shared9 then
		shared8 = false
	end
	local t4681 = {
		Plex = 2,
		Monospace = 3,
		System = 1,
		UI = 0,
		Code = 2,
		RobotoMono = 2,
		Inconsolata = 2,
		SourceSans = 1,
		SourceSansPro = 1,
		SourceSansBold = 1,
		SourceSansLight = 1,
		SourceSansSemibold = 1,
		SourceSansItalic = 1,
		Gotham = 1,
		GothamBold = 1,
		GothamBlack = 1,
		GothamMedium = 1,
		Arial = 1,
		ArialBold = 1,
		Ubuntu = 1,
		Legacy = 0,
		Highway = 0,
		Cartoon = 0,
		SciFi = 0,
		Fantasy = 0,
		Bodoni = 0,
		Garamond = 0,
		Roboto = 1,
		TitilliumWeb = 1,
		Nunito = 1,
		FredokaOne = 0,
		Bangers = 0,
		BuilderSans = 1,
		BuilderSansBold = 1,
		BuilderSansExtraBold = 1,
		BuilderSansMedium = 1
	}

	function t4679.mapFont(p1274)
		local v4498 = t4681[p1274]
		if not v4498 then
			v4498 = 2
		end
		return v4498
	end

	function t4679.worldToScreen(p1275)
		local CurrentCamera3 = workspace.CurrentCamera
		if not CurrentCamera3 then
			return Vector2.new(0, 0), false, 0
		end
		local v4499, t4682
		t4682, v4499 = CurrentCamera3:WorldToViewportPoint(p1275)
		return Vector2.new(t4682.X, t4682.Y), v4499, t4682.Z
	end

	function t4679.getBoundingBox(p1276, p1277)
		local CurrentCamera4 = workspace.CurrentCamera
		if not CurrentCamera4 then
			return nil
		end
		local huge14 = math.huge
		local huge15 = math.huge
		local v4500 = -math.huge
		local v4501 = -math.huge
		local v4502 = p1276.X
		local v4503 = p1276.Y
		local v4504 = p1276.Z
		local v4505 = p1276.RightVector.X
		local v4506 = p1276.UpVector.X
		local v4507 = p1276.LookVector.X
		local v4508 = p1276.RightVector.Y
		local v4509 = p1276.UpVector.Y
		local v4510 = p1276.LookVector.Y
		local v4511 = p1276.RightVector.Z
		local v4512 = p1276.UpVector.Z
		local v4513 = p1276.LookVector.Z
		local v4514, v4515, v4516
		local v4517 = p1277.X
		local v4518 = p1277.Y
		local v4519 = p1277.Z
		local WorldToViewportPoint3 = CurrentCamera4.WorldToViewportPoint
		for index45 = 0, 7 do
			v4516 = index45 % 2 == 0 and 1 or -1
			v4515 = math.floor(index45 / 2) % 2 == 0 and 1 or -1
			v4514 = math.floor(index45 / 4) % 2 == 0 and 1 or -1
			local v4520 = v4516 * v4517
			local v4521 = v4515 * v4518
			local v4522 = v4514 * v4519
			local v4523, t4683
			t4683, v4523 = WorldToViewportPoint3(
				CurrentCamera4,
				Vector3.new(
					v4502 + v4520 * v4505 + v4521 * v4506 + v4522 * v4507,
					v4503 + v4520 * v4508 + v4521 * v4509 + v4522 * v4510,
					v4504 + v4520 * v4511 + v4521 * v4512 + v4522 * v4513
				)
			)
			if not v4523 then
				return nil
			end
			local v4524 = t4683.X
			local v4525 = t4683.Y
			if v4524 < huge14 then
				huge14 = v4524
			end
			if v4525 < huge15 then
				huge15 = v4525
			end
			if v4500 < v4524 then
				v4500 = v4524
			end
			if v4501 < v4525 then
				v4501 = v4525
			end
		end
		return Vector2.new(huge14, huge15), Vector2.new(v4500 - huge14, v4501 - huge15) -- FIX: decompiler discarded the bounding-box return values inside an infinite loop
	end

	local function f1381()
		return (game:GetService("CoreGui"))
	end

	local v4526, v4527
	v4527, v4526 = pcall(f1381)
	local v4528, v4529, t4684 = nil, nil, {} -- FIX: ScreenGui renderer needs an object registry even before streamproof mode is selected
	local v4530 = f1380
	if v4527 then
		v4528 = nil
		v4529 = nil
		t4684 = nil
		v4530 = f1380
		if v4526 then
			local v4531, v4532, f1382
			f1382, v4532, v4531 = ipairs(v4526:GetChildren())
			while true do
				local t4685
				v4531, t4685 = f1382(v4532, v4531)
				v4528 = nil
				v4529 = nil
				t4684 = nil
				v4530 = f1380
				if v4531 == nil then
					break
				end
				f1380 = t4685.Name
				if f1380 == "LarpantirX_ESP" then
					f1380 = pcall
					local v4533 = t4685

					local function f1383()
						v4533:Destroy()
					end

					f1380(f1383)
				end
			end
		end
	end

	local function f1384()
		if v4528 then
			return v4528
		end
		local f1385 = Instance.new("ScreenGui")
		v4528 = f1385
		v4528.Name = "LarpantirX_ESP"
		v4528.IgnoreGuiInset = true
		v4528.ResetOnSpawn = false
		v4528.DisplayOrder = 1000

		local function f1386()
			v4528.Parent = game:GetService("CoreGui")
		end

		if not pcall(f1386) then -- FIX: the lost pcall callee was decompiled as the ScreenGui instance
			v4528.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
		end
		return v4528
	end

	local function f1387(p1278)
		if p1278 == "filled_square" or p1278 == "outline_square" then
			local v4534 = Instance.new("Frame")
			v4534.BorderSizePixel = 0
			v4534.Visible = false
			if p1278 == "outline_square" then
				v4534.BackgroundTransparency = 1
				local v4535 = Instance.new("UIStroke")
				v4535.Name = "Stroke"
				v4535.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				v4535.Parent = v4534
			end
			return v4534
		end
		if p1278 == "line" then
			local v4536 = Instance.new("Frame")
			v4536.BorderSizePixel = 0
			v4536.AnchorPoint = Vector2.new(0, 0.5)
			v4536.Visible = false
			return v4536
		end
		if p1278 ~= "text" then
			return
		end
		local v4537 = Instance.new("TextLabel")
		v4537.BackgroundTransparency = 1
		v4537.BorderSizePixel = 0
		v4537.RichText = false
		v4537.TextWrapped = false
		v4537.Visible = false
		return v4537
	end

	local t4686 = {
		[0] = Enum.Font.SourceSans,
		[1] = Enum.Font.SourceSans,
		[2] = Enum.Font.Code,
		[3] = Enum.Font.Code
	}

	local function f1388(p1279, p1280)
		if not p1279.Visible then
			if p1280.Visible then
				p1280.Visible = false
			end
			return
		end
		local Transparency2 = p1279.Transparency
		if not Transparency2 then
			Transparency2 = 1
		end
		local v4538 = 1 - Transparency2
		local _type = p1279._type
		if _type == "filled_square" then
			p1280.Position = UDim2.fromOffset(p1279.Position.X, p1279.Position.Y)
			p1280.Size = UDim2.fromOffset(p1279.Size.X, p1279.Size.Y)
			p1280.BackgroundColor3 = p1279.Color
			p1280.BackgroundTransparency = v4538
			p1280.Visible = true
		elseif _type == "outline_square" then
			p1280.Position = UDim2.fromOffset(p1279.Position.X, p1279.Position.Y)
			p1280.Size = UDim2.fromOffset(p1279.Size.X, p1279.Size.Y)
			local stroke = p1280:FindFirstChild("Stroke")
			if stroke then
				stroke.Color = p1279.Color
				local Thickness = p1279.Thickness
				if not Thickness then
					Thickness = 1
				end
				stroke.Thickness = Thickness
				stroke.Transparency = v4538
			end
			p1280.Visible = true
		elseif _type == "line" then
			local v4539 = p1279.To.X - p1279.From.X
			local v4540 = p1279.To.Y - p1279.From.Y
			local v4541 = math.sqrt(v4539 * v4539 + v4540 * v4540)
			p1280.Position = UDim2.fromOffset(p1279.From.X, p1279.From.Y)
			local fromOffset4 = UDim2.fromOffset
			local Thickness2 = p1279.Thickness
			if not Thickness2 then
				Thickness2 = 1
			end
			p1280.Size = fromOffset4(v4541, Thickness2)
			p1280.Rotation = math.deg(math.atan2(v4540, v4539))
			p1280.BackgroundColor3 = p1279.Color
			p1280.BackgroundTransparency = v4538
			p1280.Visible = true
		elseif _type == "text" then
			local Text = p1279.Text
			if not Text then
				Text = ""
			end
			p1280.Text = Text
			local Size5 = p1279.Size
			if not Size5 then
				Size5 = 13
			end
			p1280.TextSize = Size5
			local SourceSans = t4686[p1279.Font]
			if not SourceSans then
				SourceSans = Enum.Font.SourceSans
			end
			p1280.Font = SourceSans
			p1280.TextColor3 = p1279.Color
			p1280.TextTransparency = v4538
			local v4542 = p1279.Outline and 0 or 1
			p1280.TextStrokeTransparency = v4542
			local OutlineColor = p1279.OutlineColor
			if not OutlineColor then
				OutlineColor = Color3.new(0, 0, 0)
			end
			p1280.TextStrokeColor3 = OutlineColor
			local TextBounds2 = p1280.TextBounds
			p1279.TextBounds = TextBounds2
			p1280.Size = UDim2.fromOffset(
				math.max(TextBounds2.X, 1),
				math.max(TextBounds2.Y, 1)
			)
			if p1279.Center then
				p1280.AnchorPoint = Vector2.new(0.5, 0)
			else
				p1280.AnchorPoint = Vector2.new(0, 0)
			end
			p1280.Position = UDim2.fromOffset(p1279.Position.X, p1279.Position.Y)
			p1280.Visible = true
		end
	end

	local function f1389()
		if v4529 then
			return
		end
		f1384()

		local function f1390()
			local v4543 = t4684
			for index46 = 1, #v4543 do
				local t4687 = t4684[index46]
				if t4687 then
					f1388(t4687[1], t4687[2])
				end
			end
		end

		v4529 = runService16.RenderStepped:Connect(f1390)
	end

	v4530 = nil

	local function f1391(p1281)
		f1384()
		local v4544 = f1387(p1281._type)
		if v4544 then
			v4544.Parent = v4528
		end
		local value76
		if v4530 and 0 < #v4530 then
			value76 = table.remove(v4530)
			local t4688 = { p1281, v4544 }
			t4684[value76] = t4688
		else
			value76 = #t4684 + 1
			local t4689 = { p1281, v4544 }
			t4684[value76] = t4689
		end
		p1281._sgIdx = value76
		f1389()
		return p1281
	end

	local function f1392(p1282)
		if not p1282._sgIdx then
			return
		end
		local t4690 = t4684[p1282._sgIdx]
		if t4690 and t4690[2] then
			t4690[2]:Destroy()
		end
		t4684[p1282._sgIdx] = false
		local t4691 = v4530
		if not t4691 then
			t4691 = {}
		end
		v4530 = t4691
		table.insert(v4530, p1282._sgIdx)
		p1282._sgIdx = nil
	end

	if shared9 then
		t4684 = {}
	end
	local v4545 = shared8
	local t4692, v4546, v4547, t4693
	if shared8 then
		local t4694 = {}
		v4545 = shared8
		t4692 = {}
		v4546 = t4694
		v4547 = nil
		t4693 = t4694
	end
	t4693 = {}
	local t4695 = {
		[0] = Enum.Font.SourceSans,
		[1] = Enum.Font.SourceSans,
		[2] = Enum.Font.Code,
		[3] = Enum.Font.Code
	}

	local function f1393(p1283, p1284, p1285)
		if p1283 == nil or p1283 == "" then
			return Vector2.zero
		end
		local v4548 = p1283 .. "|" .. tostring(p1284) .. "|" .. tostring(p1285)
		local v4549 = t4693[v4548]
		if v4549 then
			return v4549
		end
		local SourceSans2 = t4695[p1285]
		if not SourceSans2 then
			SourceSans2 = Enum.Font.SourceSans
		end
		local v4550 = SourceSans2

		local function f1394()
			return (textService2:GetTextSize(p1283, p1284, v4550, Vector2.new(9999, 9999)))
		end

		local v4551, v4552
		v4552, v4551 = pcall(f1394)
		if not (v4552 and v4551) then
			return (Vector2.new(#p1283 * p1284 * 0.5, p1284))
		end
		local _ = next
		local v4553 = t4693
		local _lastKey = t4693._lastKey
		if not _lastKey then
			_lastKey = nil
		end
		if not (next(v4553, _lastKey) == nil or not (4096 < #t4693)) then
			t4693 = {}
		end
		t4693[v4548] = v4551
		return v4551
	end

	local function f1395(p1286)
		local value77 = table.remove(v4546)
		if not value77 then
			value77 = #t4692 + 1
		end
		p1286._idx = value77
		t4692[value77] = p1286
		return p1286
	end

	local function f1396(p1287)
		if not (type(p1287) == "table" and p1287._idx) then
			return
		end
		t4692[p1287._idx] = false
		table.insert(v4546, p1287._idx)
		p1287._idx = nil
	end

	local v4554 = t4680

	local function f1397()
		if v4547 then
			return
		end

		local function f1398()
			local v4555 = t4692
			for index47 = 1, #v4555 do
				local t4696 = t4692[index47]
				if t4696 and t4696.Visible then
					local _type2 = t4696._type
					local Transparency3 = t4696.Transparency
					if not Transparency3 then
						Transparency3 = 1
					end
					if _type2 == "filled_square" then
						local FilledRectangle = v4554.FilledRectangle
						local Position9 = t4696.Position
						local Size6 = t4696.Size
						local Color = t4696.Color
						local Rounding = t4696.Rounding
						if not Rounding then
							Rounding = 0
						end
						FilledRectangle(Position9, Size6, Color, Transparency3, Rounding)
					elseif _type2 == "outline_square" then
						local Rectangle = v4554.Rectangle
						local Position10 = t4696.Position
						local Size7 = t4696.Size
						local Color2 = t4696.Color
						local Rounding2 = t4696.Rounding
						if not Rounding2 then
							Rounding2 = 0
						end
						local Thickness3 = t4696.Thickness
						if not Thickness3 then
							Thickness3 = 1
						end
						Rectangle(Position10, Size7, Color2, Transparency3, Rounding2, Thickness3)
					elseif _type2 == "line" then
						local Line = v4554.Line
						local From = t4696.From
						local To = t4696.To
						local Color4 = t4696.Color
						local Thickness4 = t4696.Thickness
						if not Thickness4 then
							Thickness4 = 1
						end
						Line(From, To, Color4, Transparency3, Thickness4)
					elseif _type2 == "text" then
						if not (t4696.Text == t4696._lastText and
							t4696.Size == t4696._lastSize and t4696.Font == t4696._lastFont) then
							t4696.TextBounds = f1393(t4696.Text, t4696.Size, t4696.Font)
							t4696._lastText = t4696.Text
							t4696._lastSize = t4696.Size
							t4696._lastFont = t4696.Font
						end
						if t4696.Outline then
							local OutlinedText = v4554.OutlinedText
							local Position11 = t4696.Position
							local Font3 = t4696.Font
							local Size8 = t4696.Size
							local Color5 = t4696.Color
							local OutlineColor2 = t4696.OutlineColor
							if not OutlineColor2 then
								OutlineColor2 = Color3.new(0, 0, 0)
							end
							local Text2 = t4696.Text
							local Center = t4696.Center
							if not Center then
								Center = false
							end
							OutlinedText(
								Position11,
								Font3,
								Size8,
								Color5,
								Transparency3,
								OutlineColor2,
								Transparency3,
								Text2,
								Center
							)
						else
							local Text3 = v4554.Text
							local Position12 = t4696.Position
							local Font4 = t4696.Font
							local Size9 = t4696.Size
							local Color6 = t4696.Color
							local Text4 = t4696.Text
							local Center2 = t4696.Center
							if not Center2 then
								Center2 = false
							end
							Text3(Position12, Font4, Size9, Color6, Transparency3, Text4, Center2)
						end
					end
				end
			end
		end

		v4547 = v4554.GetPaint(0):Connect(f1398)
	end

	local v4556 = shared9

	function t4679.text(p1288)
		local Font5, Size10, Center3
		if v4556 then
			local f1399 = f1391
			local t4697 = { _type = "text", Visible = false }
			if p1288 then
				Center3 = p1288.Center
			else
				Center3 = p1288
			end
			if not Center3 then
				Center3 = false
			end
			t4697.Center = Center3
			t4697.Outline = true
			t4697.OutlineColor = Color3.fromRGB(10, 10, 10)
			if p1288 then
				Size10 = p1288.Size
			else
				Size10 = p1288
			end
			if not Size10 then
				Size10 = 13
			end
			t4697.Size = Size10
			if p1288 then
				Font5 = p1288.Font
			else
				Font5 = p1288
			end
			if not Font5 then
				Font5 = 2
			end
			t4697.Font = Font5
			p1288 = p1288 and p1288.Color or Color3.fromRGB(220, 220, 220)
			t4697.Color = p1288
			t4697.Text = ""
			t4697.Position = Vector2.zero
			t4697.TextBounds = Vector2.zero
			return (f1399(t4697))
		end
		local Font6, Size11, Center4
		if not v4545 then
			local v4557 = Drawing.new("Text")
			v4557.Visible = false
			if p1288 then
				Center4 = p1288.Center
			else
				Center4 = p1288
			end
			if not Center4 then
				Center4 = false
			end
			v4557.Center = Center4
			v4557.Outline = true
			v4557.OutlineColor = Color3.fromRGB(10, 10, 10)
			if p1288 then
				Size11 = p1288.Size
			else
				Size11 = p1288
			end
			if not Size11 then
				Size11 = 13
			end
			v4557.Size = Size11
			if p1288 then
				Font6 = p1288.Font
			else
				Font6 = p1288
			end
			if not Font6 then
				Font6 = 2
			end
			v4557.Font = Font6
			p1288 = p1288 and p1288.Color or Color3.fromRGB(220, 220, 220)
			v4557.Color = p1288
			v4557.Text = ""
			return v4557
		end
		f1397()
		local f1400 = f1395
		local t4698 = { _type = "text", Visible = false }
		local Center5
		if p1288 then
			Center5 = p1288.Center
		else
			Center5 = p1288
		end
		if not Center5 then
			Center5 = false
		end
		t4698.Center = Center5
		t4698.Outline = true
		t4698.OutlineColor = Color3.fromRGB(10, 10, 10)
		local Size12
		if p1288 then
			Size12 = p1288.Size
		else
			Size12 = p1288
		end
		if not Size12 then
			Size12 = 13
		end
		t4698.Size = Size12
		local Font7
		if p1288 then
			Font7 = p1288.Font
		else
			Font7 = p1288
		end
		if not Font7 then
			Font7 = 2
		end
		t4698.Font = Font7
		p1288 = p1288 and p1288.Color or Color3.fromRGB(220, 220, 220)
		t4698.Color = p1288
		t4698.Text = ""
		t4698.Position = Vector2.zero
		t4698.TextBounds = Vector2.zero
		return (f1400(t4698))
	end

	local v4558 = shared9

	local function f1401(p1289, p1290)
		if v4558 then
			local f1402 = f1391
			local t4699 = { _type = "filled_square", Visible = false }
			if not p1289 then
				p1289 = Color3.new(1, 1, 1)
			end
			t4699.Color = p1289
			if not p1290 then
				p1290 = 0
			end
			t4699.Transparency = p1290
			t4699.Position = Vector2.zero
			t4699.Size = Vector2.zero
			t4699.Filled = true
			return (f1402(t4699))
		end
		if not v4545 then
			local v4559 = Drawing.new("Square")
			v4559.Visible = false
			v4559.Filled = true
			if not p1289 then
				p1289 = Color3.new(1, 1, 1)
			end
			v4559.Color = p1289
			if not p1290 then
				p1290 = 0
			end
			v4559.Transparency = p1290
			return v4559
		end
		f1397()
		local f1403 = f1395
		local t4700 = { _type = "filled_square", Visible = false }
		if not p1289 then
			p1289 = Color3.new(1, 1, 1)
		end
		t4700.Color = p1289
		if not p1290 then
			p1290 = 0
		end
		t4700.Transparency = p1290
		t4700.Position = Vector2.zero
		t4700.Size = Vector2.zero
		t4700.Filled = true
		return (f1403(t4700))
	end

	local v4560 = shared9

	local function f1404(p1291, p1292, p1293)
		if v4560 then
			local f1405 = f1391
			local t4701 = { _type = "outline_square", Visible = false }
			if not p1291 then
				p1291 = Color3.new(1, 1, 1)
			end
			t4701.Color = p1291
			if not p1292 then
				p1292 = 0
			end
			t4701.Transparency = p1292
			if not p1293 then
				p1293 = 1
			end
			t4701.Thickness = p1293
			t4701.Position = Vector2.zero
			t4701.Size = Vector2.zero
			t4701.Filled = false
			return (f1405(t4701))
		end
		if not v4545 then
			local v4561 = Drawing.new("Square")
			v4561.Visible = false
			v4561.Filled = false
			if not p1293 then
				p1293 = 1
			end
			v4561.Thickness = p1293
			if not p1291 then
				p1291 = Color3.new(1, 1, 1)
			end
			v4561.Color = p1291
			if not p1292 then
				p1292 = 0
			end
			v4561.Transparency = p1292
			return v4561
		end
		f1397()
		local f1406 = f1395
		local t4702 = { _type = "outline_square", Visible = false }
		if not p1291 then
			p1291 = Color3.new(1, 1, 1)
		end
		t4702.Color = p1291
		if not p1292 then
			p1292 = 0
		end
		t4702.Transparency = p1292
		if not p1293 then
			p1293 = 1
		end
		t4702.Thickness = p1293
		t4702.Position = Vector2.zero
		t4702.Size = Vector2.zero
		t4702.Filled = false
		return (f1406(t4702))
	end

	function t4679.box()
		local t4703 = {
			bg = f1401(Color3.fromRGB(12, 12, 12), 0.45),
			outer = f1404(Color3.fromRGB(10, 10, 10), 0.6, 1),
			inner = f1404(Color3.fromRGB(180, 180, 180), 0.35, 1)
		}
		return t4703
	end

	function t4679.bar(p1294)
		local t4704 = {
			outline = f1401(Color3.fromRGB(10, 10, 10), 0.3),
			bg = f1401(Color3.fromRGB(25, 25, 25), 1)
		}
		local f1407 = f1401
		if not p1294 then
			p1294 = Color3.new(1, 1, 1)
		end
		t4704.fill = f1407(p1294, 1)
		return t4704
	end

	function t4679.textBg()
		return (f1401(Color3.fromRGB(12, 12, 12), 0.4))
	end

	function t4679.updateTextBg(p1295, p1296, p1297, p1298, p1299)
		if not p1297 then
			p1297 = 4
		end
		if not p1298 then
			p1298 = 2
		end
		local TextBounds3
		if type(p1296) == "table" and p1296._type == "text" then
			if not (p1296.Text == p1296._lastText and p1296.Size == p1296._lastSize and
				p1296.Font == p1296._lastFont) then
				p1296.TextBounds = f1393(p1296.Text, p1296.Size, p1296.Font)
				p1296._lastText = p1296.Text
				p1296._lastSize = p1296.Size
				p1296._lastFont = p1296.Font
			end
			TextBounds3 = p1296.TextBounds
		else
			TextBounds3 = p1296.TextBounds
		end
		if p1299 == false or not TextBounds3 or TextBounds3.X <= 0 then
			p1295.Visible = false
			return
		end
		local v4562 = TextBounds3.X + p1297 * 2
		local v4563 = TextBounds3.Y
		if p1296.Center then
			p1295.Position = Vector2.new(
				p1296.Position.X - v4562 / 2,
				p1296.Position.Y - p1298
			)
		else
			p1295.Position = Vector2.new(
				p1296.Position.X - p1297,
				p1296.Position.Y - p1298
			)
		end
		p1295.Size = Vector2.new(v4562, v4563 + p1298 * 2)
		p1295.Visible = p1296.Visible
	end

	local v4564 = shared9

	function t4679.separators(p1300)
		local v4565 = 0
		local t4705 = {}
		while true do
			v4565 = v4565 + 1
			if not (v4565 <= p1300) then
				break
			end
			if v4564 then
				local f1408 = f1391
				local t4706 = {
					_type = "line",
					Visible = false,
					Color = Color3.fromRGB(15, 15, 15),
					Transparency = 0,
					Thickness = 1,
					From = Vector2.zero,
					To = Vector2.zero
				}
				t4705[v4565] = f1408(t4706)
			elseif v4545 then
				f1397()
				local f1409 = f1395
				local t4707 = {
					_type = "line",
					Visible = false,
					Color = Color3.fromRGB(15, 15, 15),
					Transparency = 0,
					Thickness = 1,
					From = Vector2.zero,
					To = Vector2.zero
				}
				t4705[v4565] = f1409(t4707)
			else
				local v4566 = Drawing.new("Line")
				v4566.Visible = false
				v4566.Color = Color3.fromRGB(15, 15, 15)
				v4566.Thickness = 1
				t4705[v4565] = v4566
			end
		end
		return t4705
	end

	function t4679.updateBar(p1301, p1302, p1303, p1304, p1305, p1306, p1307, p1308, p1309)
		local v4567 = math.clamp(p1306, 0, 1)
		local v4568 = Vector2.new(p1302 - 1, p1303 - 1)
		local v4569 = Vector2.new(p1304 + 2, p1305 + 2)
		local v4570 = Vector2.new(p1302, p1303)
		local v4571 = Vector2.new(p1304, p1305)
		p1301.outline.Position = v4568
		p1301.outline.Size = v4569
		p1301.bg.Position = v4570
		p1301.bg.Size = v4571
		if p1307 then
			local v4572 = math.max(math.floor(p1305 * v4567), 0)
			p1301.fill.Position = Vector2.new(p1302, p1303 + p1305 - v4572)
			p1301.fill.Size = Vector2.new(p1304, v4572)
		else
			local v4573 = math.max(math.floor(p1304 * v4567), 0)
			p1301.fill.Position = v4570
			p1301.fill.Size = Vector2.new(v4573, p1305)
		end
		if p1308 then
			p1301.fill.Color = p1308
		end
		if p1309 then
			local v4574 = #p1309 + 1
			local _ = next
			local v4575 = nil
			while true do
				local v4576
				v4575, v4576 = next(p1309, v4575)
				if v4575 == nil then
					break
				end
				if p1307 then
					local v4577 = p1303 + math.floor(p1305 * (v4575 / v4574))
					v4576.From = Vector2.new(p1302, v4577)
					v4576.To = Vector2.new(p1302 + p1304, v4577) -- FIX: separator endpoint was discarded, leaving vertical-bar separators malformed
				else
					local v4578 = p1302 + math.floor(p1304 * (v4575 / v4574))
					v4576.From = Vector2.new(v4578, p1303)
					v4576.To = Vector2.new(v4578, p1303 + p1305)
				end
			end
		end
	end

	function t4679.setBarVisible(p1310, p1311, p1312, p1313, p1314)
		local outline = p1310.outline
		local v4579
		if p1311 then
			v4579 = not (p1313 == false)
		else
			v4579 = p1311
		end
		outline.Visible = v4579
		local bg = p1310.bg
		local v4580
		if p1311 then
			v4580 = not (p1314 == false)
		else
			v4580 = p1311
		end
		bg.Visible = v4580
		p1310.fill.Visible = p1311
		if p1312 then
			local _ = next
			local v4581 = nil
			while true do
				local v4582
				v4581, v4582 = next(p1312, v4581)
				if v4581 == nil then
					break
				end
				v4582.Visible = p1311
			end
		end
	end

	function t4679.setBoxVisible(p1315, p1316, p1317)
		p1315.outer.Visible = p1316
		p1315.inner.Visible = p1316
		if p1315.bg then
			local bg2 = p1315.bg
			if p1316 then
				p1316 = not (p1317 == false)
			end
			bg2.Visible = p1316
		end
	end

	function t4679.updateBox(p1318, p1319, p1320)
		p1318.outer.Position = p1319
		p1318.outer.Size = p1320
		p1318.inner.Position = p1319
		p1318.inner.Size = p1320
		if p1318.bg then
			p1318.bg.Position = p1319
			p1318.bg.Size = p1320
		end
	end

	function t4679:remove()
		if type(self) ~= "table" then
			if self and type(self) ~= "string" and
				not (type(self) == "number" or type(self) == "boolean") then
				local function f1410()
					self:Remove()
				end

				pcall(f1410)
			end
			return
		end
		if self._type then
			if self._sgIdx then
				f1392(self)
				return
			end
			if v4545 and self._idx then
				f1396(self)
				return
			end
		end
		local _ = next
		local v4583 = nil
		while true do
			local v4584
			v4583, v4584 = next(self, v4583)
			if v4583 == nil then
				break
			end
			t4679.remove(v4584)
		end
	end

	t4679.usingImmediate = v4545
	t4679.immediateAvailable = v4497
	t4679.usingScreenGui = shared9
	return t4679
