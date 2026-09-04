	LPH_ATTRIBUTES(VM(NONE))
	local v4423 = p1246("Utility/Configuration")
	local v4424 = p1246("GUI/DrawingLib")
	local Maid = p1246("Utility/Maid")
	local v4426 = p1246("Utility/Signal")
	local v4427 = p1246("Utility/TaskSpawner")
	local t4657 = {}
	t4657.__index = t4657
	t4657.__type = "EntityESP"
	local players54 = game:GetService("Players")
	local replicatedStorage20 = game:GetService("ReplicatedStorage")
	local tweenService3 = game:GetService("TweenService")
	local t4658 = {
		time = 0,
		cacheVersion = 0,
		boxThickness = 1,
		customBoxColor = false,
		boxColor = Color3.new(1, 1, 1),
		boxOpacity = 0.65,
		boxFill = true,
		boxFillColor = Color3.fromRGB(12, 12, 12),
		boxFillOpacity = 0.45,
		barWidth = 6,
		barHeight = 3,
		barOutline = true,
		barOutlineColor = Color3.fromRGB(10, 10, 10),
		barBackground = true,
		barBackgroundColor = Color3.fromRGB(25, 25, 25),
		barSeparators = true,
		barSeparatorColor = Color3.fromRGB(15, 15, 15),
		fontSize = 13,
		font = 2,
		textOutline = true,
		textOutlineColor = Color3.new(0, 0, 0),
		textBackground = true,
		textBackgroundColor = Color3.fromRGB(12, 12, 12),
		textBackgroundOpacity = 0.6,
		ids = {}
	}

	local function f1370()
		local v4428 = os.clock()
		if v4428 - t4658.time < 0.2 then
			return
		end
		t4658.time = v4428
		t4658.cacheVersion = t4658.cacheVersion + 1
		local v4429 = v4423.expectOptionValue("ESPBoxThickness")
		if not v4429 then
			v4429 = 1
		end
		t4658.boxThickness = v4429
		local v4430
		v4430 = v4423.expectToggleValue("ESPCustomBoxColor") == true
		t4658.customBoxColor = v4430
		local v4431 = v4423.expectOptionValue("ESPBoxColor")
		if not v4431 then
			v4431 = Color3.new(1, 1, 1)
		end
		t4658.boxColor = v4431
		local v4432 = v4423.expectOptionValue("ESPBoxOpacity")
		if not v4432 then
			v4432 = 65
		end
		t4658.boxOpacity = v4432 / 100
		local v4433
		v4433 = not (v4423.expectToggleValue("ESPBoxFill") == false)
		t4658.boxFill = v4433
		local v4434 = v4423.expectOptionValue("ESPBoxFillColor")
		if not v4434 then
			v4434 = Color3.fromRGB(12, 12, 12)
		end
		t4658.boxFillColor = v4434
		local v4435 = v4423.expectOptionValue("ESPBoxFillOpacity")
		if not v4435 then
			v4435 = 45
		end
		t4658.boxFillOpacity = v4435 / 100
		local v4436 = v4423.expectOptionValue("ESPBarWidth")
		if not v4436 then
			v4436 = 6
		end
		t4658.barWidth = v4436
		local v4437 = v4423.expectOptionValue("ESPBarHeight")
		if not v4437 then
			v4437 = 3
		end
		t4658.barHeight = v4437
		local v4438
		v4438 = not (v4423.expectToggleValue("ESPBarOutline") == false)
		t4658.barOutline = v4438
		local v4439 = v4423.expectOptionValue("ESPBarOutlineColor")
		if not v4439 then
			v4439 = Color3.fromRGB(10, 10, 10)
		end
		t4658.barOutlineColor = v4439
		local v4440
		v4440 = not (v4423.expectToggleValue("ESPBarBackground") == false)
		t4658.barBackground = v4440
		local v4441 = v4423.expectOptionValue("ESPBarBackgroundColor")
		if not v4441 then
			v4441 = Color3.fromRGB(25, 25, 25)
		end
		t4658.barBackgroundColor = v4441
		local v4442
		v4442 = not (v4423.expectToggleValue("ESPBarSeparators") == false)
		t4658.barSeparators = v4442
		local v4443 = v4423.expectOptionValue("ESPBarSeparatorColor")
		if not v4443 then
			v4443 = Color3.fromRGB(15, 15, 15)
		end
		t4658.barSeparatorColor = v4443
		local v4444 = v4423.expectOptionValue("FontSize")
		if not v4444 then
			v4444 = 13
		end
		t4658.fontSize = v4444
		local mapFont = v4424.mapFont
		local Plex = v4423.expectOptionValue("Font")
		if not Plex then
			Plex = "Plex"
		end
		t4658.font = mapFont(Plex)
		local v4445 = v4423.expectToggleValue("ESPTextOutline")
		local v4446
		v4446 = v4445 == nil
		if not v4446 then
			v4446 = v4445
		end
		t4658.textOutline = v4446
		local v4447 = v4423.expectOptionValue("ESPTextOutlineColor")
		if not v4447 then
			v4447 = Color3.new(0, 0, 0)
		end
		t4658.textOutlineColor = v4447
		local v4448
		v4448 = not (v4423.expectToggleValue("ESPTextBackground") == false)
		t4658.textBackground = v4448
		local v4449 = v4423.expectOptionValue("ESPTextBackgroundColor")
		if not v4449 then
			v4449 = Color3.fromRGB(12, 12, 12)
		end
		t4658.textBackgroundColor = v4449
		local v4450 = v4423.expectOptionValue("ESPTextBackgroundOpacity")
		if not v4450 then
			v4450 = 60
		end
		t4658.textBackgroundOpacity = v4450 / 100
	end

	local function f1371(p1247)
		if p1247._styleVersion == t4658.cacheVersion then
			return
		end
		p1247._styleVersion = t4658.cacheVersion
		if p1247.box then
			p1247.box.inner.Thickness = math.max(t4658.boxThickness, 1)
			local inner3 = p1247.box.inner
			local v4451 = t4658.customBoxColor and t4658.boxColor or
				Color3.fromRGB(180, 180, 180)
			inner3.Color = v4451
			p1247.box.inner.Transparency = t4658.boxOpacity
			p1247.box.outer.Transparency = t4658.boxOpacity
			if p1247.box.bg then
				p1247.box.bg.Color = t4658.boxFillColor
				p1247.box.bg.Transparency = t4658.boxFillOpacity
			end
		end
		local _ = next
		local elements = p1247.elements
		local v4452, v4453, v4454
		while true do
			local v4455
			v4452, v4455 = next(elements, v4452)
			if v4452 == nil then
				break
			end
			v4454 = v4452 == "left"
			if not v4454 then
				v4454 = v4452 == "right"
			end
			local _ = next
			local v4456 = nil
			while true do
				local t4659
				v4456, t4659 = next(v4455, v4456)
				if v4456 == nil then
					break
				end
				if t4659.bar then
					t4659.bar.outline.Color = t4658.barOutlineColor
					t4659.bar.bg.Color = t4658.barBackgroundColor
					if v4454 then
						v4453 = t4658.barWidth
					else
						v4453 = v4454
					end
					if not v4453 then
						v4453 = t4658.barHeight
					end
					t4659.space = v4453
				end
				if t4659.seps then
					local _ = next
					local seps = t4659.seps
					local v4457 = nil
					while true do
						local v4458
						v4457, v4458 = next(seps, v4457)
						if v4457 == nil then
							break
						end
						v4458.Color = t4658.barSeparatorColor
					end
				end
				if t4659.textBg then
					t4659.textBg.Color = t4658.textBackgroundColor
					t4659.textBg.Transparency = t4658.textBackgroundOpacity
				end
			end
		end
	end

	local v4459 = 8
	local v4460 = 14

	local function f1372(p1248)
		local humanoidRootPart53 = p1248:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart53 then
			return (p1248:GetExtentsSize())
		end
		local CFrame2 = humanoidRootPart53.CFrame
		local Position8 = CFrame2.Position
		local huge11 = math.huge
		local huge12 = math.huge
		local huge13 = math.huge
		local v4461 = -math.huge
		local v4462 = -math.huge
		local v4463 = -math.huge
		local v4464 = false
		local _ = next
		local v4465, v4466
		v4466, v4465 = p1248:GetChildren()
		while true do
			local t4660
			v4465, t4660 = next(v4466, v4465)
			if v4465 == nil then
				break
			end
			if t4660:IsA("BasePart") and (t4660.Position - Position8).Magnitude <= v4459 then
				v4464 = true
				local PointToObjectSpace2 = CFrame2:PointToObjectSpace(t4660.Position)
				local Size4 = t4660.Size
				local v4467 = Size4.X * 0.5
				local v4468 = Size4.Y * 0.5
				local v4469 = Size4.Z * 0.5
				if PointToObjectSpace2.X - v4467 < huge11 then
					huge11 = PointToObjectSpace2.X - v4467
				end
				if PointToObjectSpace2.Y - v4468 < huge12 then
					huge12 = PointToObjectSpace2.Y - v4468
				end
				if PointToObjectSpace2.Z - v4469 < huge13 then
					huge13 = PointToObjectSpace2.Z - v4469
				end
				if v4461 < PointToObjectSpace2.X + v4467 then
					v4461 = PointToObjectSpace2.X + v4467
				end
				if v4462 < PointToObjectSpace2.Y + v4468 then
					v4462 = PointToObjectSpace2.Y + v4468
				end
				if v4463 < PointToObjectSpace2.Z + v4469 then
					v4463 = PointToObjectSpace2.Z + v4469
				end
			end
		end
		if v4464 then
			return (Vector3.new(
				math.min(v4461 - huge11, v4460),
				math.min(v4462 - huge12, v4460),
				math.min(v4463 - huge13, v4460)
			))
		end
		return (p1248:GetExtentsSize())
	end

	local function f1373(p1249)
		local v4470 = os.clock()
		local t4661 = t4658.ids[p1249]
		if t4661 and v4470 - t4661._time < 0.5 then
			return t4661
		end
		local t4662 = {
			_time = v4470,
			enable = v4423.idToggleValue(p1249, "Enable"),
			maxDistance = v4423.idOptionValue(p1249, "MaxDistance"),
			boundingBox = v4423.idToggleValue(p1249, "BoundingBox"),
			showDistance = v4423.idToggleValue(p1249, "ShowDistance"),
			healthBar = v4423.idToggleValue(p1249, "HealthBar"),
			fullColor = v4423.idOptionValue(p1249, "FullColor"),
			emptyColor = v4423.idOptionValue(p1249, "EmptyColor"),
			color = v4423.idOptionValue(p1249, "Color"),
			showHealthChanges = v4423.idToggleValue(p1249, "ShowHealthChanges")
		}
		t4658.ids[p1249] = t4662
		return t4662
	end

	function t4657:cgb(p1250, p1251, p1252, p1253)
		p1250.bar = v4424.bar(p1253)
		p1250.vertical = p1252
		p1250.pct = 0
		if p1251 then
			p1250.seps = v4424.separators(4)
		end
	end

	function t4657.utext(p1254, p1255, p1256)
		if not (p1255 and p1255.text) then
			return
		end
		p1255.text.Text = p1256
		p1255.text.Size = t4658.fontSize
		p1255.text.Font = t4658.font
		local t4663 = t4658.ids[p1254.identifier]
		local text23 = p1255.text
		t4663 = t4663 and t4663.color or Color3.new(1, 1, 1)
		text23.Color = t4663
		p1255.text.Outline = t4658.textOutline
		p1255.text.OutlineColor = t4658.textOutlineColor
	end

	function t4657.gb(p1257)
		if p1257 and p1257.bar then
			return p1257.bar.fill
		end
		return nil
	end

	function t4657.mbs(p1258, p1259, p1260)
		if not p1258 then
			return
		end
		p1258.pct = math.clamp(p1260, 0, 1)
		p1258.vertical = p1259
	end

	function t4657:visible(p1261)
		self._visible = p1261
		if p1261 then
			self._allHidden = false
		else
			self:hideAll()
		end
	end

	function t4657:hideAll()
		if self._allHidden then
			return
		end
		self._allHidden = true
		if self.box then
			v4424.setBoxVisible(self.box, false)
		end
		local _ = next
		local elements2 = self.elements
		local v4471 = nil
		while true do
			local v4472
			v4471, v4472 = next(elements2, v4471)
			if v4471 == nil then
				break
			end
			local _ = next
			local v4473 = nil
			while true do
				local t4664
				v4473, t4664 = next(v4472, v4473)
				if v4473 == nil then
					break
				end
				if t4664.text then
					t4664.text.Visible = false
				end
				if t4664.textBg then
					t4664.textBg.Visible = false
				end
				if t4664.bar then
					v4424.setBarVisible(t4664.bar, false, t4664.seps)
				end
			end
		end
	end

	function t4657:detach()
		local function f1374()
			self.maid:clean()
		end

		;pcall(f1374)  -- FIX: decompiler lost the pcall callee
		local box = self.box
		if box then
			pcall(v4424.remove, self.box) -- FIX: `box` is a table, not the callee
			self.box = nil
		end
		local _ = next
		local elements3 = self.elements
		local v4474 = nil
		while true do
			local v4475
			v4474, v4475 = next(elements3, v4474)
			if v4474 == nil then
				break
			end
			local _ = next
			local v4476 = nil
			while true do
				local t4665
				v4476, t4665 = next(v4475, v4476)
				if v4476 == nil then
					break
				end
				if t4665.text then
					pcall(v4424.remove, t4665.text)
					t4665.text = nil
				end
				if t4665.textBg then
					pcall(v4424.remove, t4665.textBg)
					t4665.textBg = nil
				end
				if t4665.bar then
					pcall(v4424.remove, t4665.bar)
					t4665.bar = nil
				end
				if t4665.seps then
					pcall(v4424.remove, t4665.seps)
					t4665.seps = nil
				end
			end
		end
	end

	function t4657.useperators(p1262, p1263)
		if not (p1262.hbar and p1262.hbar.seps) then
			return
		end
		local barSeparators
		barSeparators = p1263 <= 300
		if barSeparators then
			barSeparators = t4658.barSeparators
		end
		local _ = next
		local seps2 = p1262.hbar.seps
		local v4477 = nil
		while true do
			local v4478
			v4477, v4478 = next(seps2, v4477)
			if v4477 == nil then
				break
			end
			v4478.Visible = barSeparators
		end
	end

	function t4657.btext(_, p1264, p1265)
		if #p1265 <= 0 then
			return p1264, 0
		end
		local v4479 = true
		local t4666 = {}
		local _ = next
		local v4480 = nil
		while true do
			local v4481
			v4480, v4481 = next(p1265, v4480)
			if v4480 == nil then
				break
			end
			local v4482 = t4666[#t4666]
			if not v4482 then
				v4482 = p1264
			end
			if v4479 or not (v4423.expectOptionValue("ESPSplitLineLength") < #v4482) then
				v4479 = v4479 and 1 or #t4666
				t4666[v4479] = v4482 .. " " .. v4481
				v4479 = false
			else
				t4666[#t4666 + 1] = v4481
			end
		end
		return table.concat(t4666, "\n"), #t4666
	end

	function t4657.hchanged(p1266)
		if not p1266.lhealth then
			return
		end
		if not p1266._visible then
			return
		end
		local t4667 = t4658.ids[p1266.identifier]
		if not (t4667 and t4667.showHealthChanges) then
			return
		end
		local entity6 = p1266.entity
		if not (entity6 and entity6:IsA("Model")) then
			return
		end
		local FindFirstChildOfClass41 = entity6:FindFirstChildOfClass("Humanoid")
		if not FindFirstChildOfClass41 then
			return
		end
		local humanoidRootPart54 = entity6:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart54 then
			return
		end
		local debris3 = replicatedStorage20:FindFirstChild("Debris")
		if not debris3 then
			return
		end
		local Health = FindFirstChildOfClass41.Health
		local v4483 = Color3.fromRGB(255, 0, 0)
		local v4484 = Health - p1266.lhealth
		if 0 <= v4484 then
			v4483 = Color3.fromRGB(0, 255, 0)
		end
		p1266.lhealth = Health
		if -0.5 <= v4484 and v4484 <= 0.5 then
			return
		end
		local v4485 = replicatedStorage20:FindFirstChild("ClientEffectModules")
		if v4485 then
			v4485 = v4485:FindFirstChild("Replication")
		end
		if v4485 then
			v4485 = v4485:FindFirstChild("Replication")
		end
		if not v4485 then
			return
		end
		local damageSplash = v4485:FindFirstChild("DamageSplash")
		if not damageSplash then
			return
		end
		local thrown14 = workspace:FindFirstChild("Thrown")
		if not thrown14 then
			return
		end
		local v4486 = Vector3.new(
			math.random() * 2 - 1,
			math.random() * 2 - 1,
			math.random() * 2 - 1
		) * 2
		local Clone4 = damageSplash:Clone()
		Clone4.Adornee = humanoidRootPart54
		Clone4.Size = UDim2.new(2.5, 0, 0.5, 0)
		Clone4.Parent = thrown14
		Clone4.TextLabel.Text = string.format("%.02f", v4484)
		Clone4.StudsOffsetWorldSpace = v4486
		if v4483 then
			Clone4.TextLabel.TextColor3 = v4483
		end
		local textLabel
		if Clone4 then
			textLabel = Clone4:FindFirstChild("TextLabel")
		else
			textLabel = Clone4
		end
		if not textLabel then
			return
		end
		local uiStroke = textLabel:FindFirstChild("UIStroke")
		if not uiStroke then
			return
		end
		uiStroke.Transparency = 1
		local t4668 = tweenService3
		local f1375 = t4668.Create
		local v4487 = TweenInfo.new(0.5, Enum.EasingStyle.Back)
		local t4669 = { Size = UDim2.new(5, 0, 1) }
		f1375(t4668, Clone4, v4487, t4669):Play()
		local t4670 = tweenService3
		local f1376 = t4670.Create
		local v4488 = TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		local t4671 = { StudsOffsetWorldSpace = v4486 + Vector3.new(0, 10, 0) }
		f1376(t4670, Clone4, v4488, t4671):Play()

		local function f1377()
			return 3
		end

		local v4489 = textLabel

		local function f1378()
			local t4672 = tweenService3
			local f1379 = t4672.Create
			local v4490 = v4489
			local v4491 = TweenInfo.new(2)
			local t4673 = { TextTransparency = 1 }
			f1379(t4672, v4490, v4491, t4673):Play()
		end

		p1266.maid:mark(v4427.delay("PlayerESP_RemoveDamageSplash", f1377, f1378))
		debris3:Fire(Clone4, 5)
	end

	t4657.update = (function(c0,c1,c2,c3,c4)
		return (function(h)
		local O = h[3]
		local S = h[4]
		local Z = h[2]
		local C = h[1]
		local s = h[0]
		return function(h, V)
			local b = h.identifier
			local Q = S(b)
			local S = shared.LarpantirX_LP or C.LocalPlayer
			local C = S and S.Character
			local S = C and C:FindFirstChild("HumanoidRootPart")
			local C = h.entity and h.entity:FindFirstChildOfClass("Humanoid")
			local b = h.entity and h.entity:FindFirstChild("HumanoidRootPart")
			local d = b and b.Position
			if not Q.enable then
				return h:visible(false)
			end
			if not C then
				return h:visible(false)
			end
			if not S then
				return h:visible(false)
			end
			if not d then
				return h:visible(false)
			end
			local b = (S.Position - d).Magnitude
			if b > Q.maxDistance then
				return h:visible(false)
			end
			if not h.maid["PlayerESP_OnHealthChanged"] and not h.lhealth then
				local S = O.new(C.HealthChanged)
				h.lhealth = C.Health
				h.maid["PlayerESP_OnHealthChanged"] = S:connect("PlayerESP_OnHealthChanged", function()
					h:hchanged()
				end)
			end
			h._showBox = Q.boundingBox
			h.dcontainer.visible = Q.showDistance
			h.hbar.visible = Q.healthBar
			local O, S = h:btext(h.label, V)
			h:utext(h.ncontainer, O)
			if not h._nameElement then
				h._nameElement = h:find("Name")
				h._distElement = h:find("Distance")
			end
			if h._nameElement then
				h._nameElement.space = (S * Z.fontSize) + (s * 2)
			end
			if h._distElement then
				h._distElement.space = Z.fontSize + (s * 2)
			end
			if h.dcontainer then
				h:utext(h.dcontainer, string.format("%im", math.floor(b)))
			end
			if h.hbar and h.hbar.bar then
				-- FIX: unguarded divide. MaxHealth == 0 yields nan/inf, which survives math.clamp and
				-- reaches Color3:Lerp and the Drawing's Size/Color. PlayerESP guards the identical
				-- division with "MaxHealth > 0" (see the ShowHealthPercent branch); this one did not.
				local v4471 = C.MaxHealth
				local O = (v4471 and v4471 > 0) and (C.Health / v4471) or 0
				h.mbs(h.hbar, true, O)
				local S = h.gb(h.hbar)
				if S then
					S.Color = Q.emptyColor:Lerp(Q.fullColor, math.clamp(O, 0, 1))
				end
				h:useperators(b)
			end
			h._visible = true
			h:build()
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
	end)(1, players54, t4658, v4426, f1373)
	t4657.build = (function(c0,c1,c2,c3,c4,c5)
		return (function(h)
		local O = h[1]
		local S = h[3]
		local Z = h[2]
		local C = h[5]
		local s = h[0]
		local V = h[4]
		return function(h)
			S()
			Z(h)
			if not h._visible then
				return h:hideAll()
			end
			local S = h.entity
			if not S or not S.Parent then
				return h:hideAll()
			end
			local Z = S:FindFirstChild("HumanoidRootPart")
			if not Z then
				return h:hideAll()
			end
			local b = os.clock()
			if not h.sextents or b - (h._extentsTime or 0) > 1 then
				h._extentsTime = b
				h.sextents = C(S)
			end
			local S = Z.CFrame
			local Z = h.sextents / 2
			local C, b = O.getBoundingBox(S, Z)
			if not C then
				return h:hideAll()
			end
			h._allHidden = false
			local S, Z = C.X, C.Y
			local Q, d = S + b.X, Z + b.Y
			if h._showBox then
				O.updateBox(h.box, C, b)
				O.setBoxVisible(h.box, true, s.boxFill)
			else
				O.setBoxVisible(h.box, false)
			end
			local C = Z
			for M, M in next, h.elements.top do
				if not M.visible then
					if M.text then
						M.text.Visible = false
						if M.textBg then
							M.textBg.Visible = false
						end
					end
					if M.bar then
						O.setBarVisible(M.bar, false, M.seps)
					end
					continue
				end
				C = C - M.space - V
				if M.text then
					M.text.Position = Vector2.new(S + b.X / 2, C)
					M.text.Center = true
					M.text.Visible = true
					if M.textBg then
						O.updateTextBg(M.textBg, M.text, nil, nil, s.textBackground)
					end
				end
			end
			local C = d
			for d, d in next, h.elements.bottom do
				if not d.visible then
					if d.text then
						d.text.Visible = false
						if d.textBg then
							d.textBg.Visible = false
						end
					end
					if d.bar then
						O.setBarVisible(d.bar, false, d.seps)
					end
					continue
				end
				if d.text then
					d.text.Position = Vector2.new(S + b.X / 2, C)
					d.text.Center = true
					d.text.Visible = true
					if d.textBg then
						O.updateTextBg(d.textBg, d.text, nil, nil, s.textBackground)
					end
				end
				if d.bar then
					O.updateBar(d.bar, S, C, b.X, d.space, d.pct or 0, d.vertical, nil, d.seps)
					O.setBarVisible(d.bar, true, d.seps, s.barOutline, s.barBackground)
				end
				C = C + d.space + V
			end
			local C = S
			for S, S in next, h.elements.left do
				if not S.visible then
					if S.bar then
						O.setBarVisible(S.bar, false, S.seps)
					end
					if S.text then
						S.text.Visible = false
					end
					continue
				end
				C = C - S.space - V
				if S.bar then
					O.updateBar(S.bar, C, Z, S.space, b.Y, S.pct or 0, S.vertical, nil, S.seps)
					O.setBarVisible(S.bar, true, S.seps, s.barOutline, s.barBackground)
				end
			end
			local S = Q
			for C, C in next, h.elements.right do
				if not C.visible then
					if C.text then
						C.text.Visible = false
						if C.textBg then
							C.textBg.Visible = false
						end
					end
					if C.bar then
						O.setBarVisible(C.bar, false, C.seps)
					end
					continue
				end
				if C.text then
					C.text.Position = Vector2.new(S + 2, Z + b.Y / 2)
					C.text.Visible = true
					if C.textBg then
						O.updateTextBg(C.textBg, C.text, nil, nil, s.textBackground)
					end
				end
				S = S + C.space + V
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5})
	end)(t4658, v4424, f1371, f1370, 1, f1372)

	function t4657:find(p1267)
		local _ = next
		local elements4 = self.elements
		local v4492 = nil
		while true do
			local v4493
			v4492, v4493 = next(elements4, v4492)
			if v4492 == nil then
				break
			end
			local _ = next
			local v4494 = nil
			while true do
				local t4674
				v4494, t4674 = next(v4493, v4494)
				if v4494 == nil then
					break
				end
				if t4674.name == p1267 then
					return t4674
				end
			end
		end
		return nil
	end

	function t4657:add(p1268, p1269, p1270)
		local t4675 = {
			name = p1268,
			space = p1270,
			visible = true,
			text = nil,
			bar = nil,
			seps = nil,
			vertical = false,
			pct = 0
		}
		local v4495 = self.elements[p1269]
		v4495[#v4495 + 1] = t4675
		return t4675
	end

	function t4657.extra()
	end

	function t4657:setup()
		self.box = v4424.box()
		self.hbar = self:add("HealthBar", "left", 6)
		self:cgb(self.hbar, true, true, Color3.new(1, 1, 1))
		self:extra()
		self.dcontainer = self:add("Distance", "bottom", 16)
		local dcontainer = self.dcontainer
		local text24 = v4424.text
		local t4676 = { Center = true }
		dcontainer.text = text24(t4676)
		self.dcontainer.textBg = v4424.textBg()
		self.ncontainer = self:add("Name", "top", 16)
		local ncontainer = self.ncontainer
		local text25 = v4424.text
		local t4677 = { Center = true, Color = Color3.fromRGB(220, 220, 220) }
		ncontainer.text = text25(t4677)
		self.ncontainer.textBg = v4424.textBg()
	end

	function t4657.new(p1271, p1272, p1273)
		local v4496 = setmetatable({}, t4657)
		v4496.label = p1273
		v4496.entity = p1271
		v4496.identifier = p1272
		v4496.maid = Maid.new()
		v4496._visible = false
		v4496._showBox = false
		local t4678 = {
			top = {},
			bottom = {},
			left = {},
			right = {}
		}
		v4496.elements = t4678
		return v4496
	end

	return t4657
