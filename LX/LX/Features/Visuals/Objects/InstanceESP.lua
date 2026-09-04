	LPH_ATTRIBUTES(VM(NONE))
	local v4588 = p1325("Utility/Configuration")
	local v4589 = p1325("GUI/DrawingLib")
	local Maid = p1325("Utility/Maid")
	local t4709 = {}
	t4709.__index = t4709
	t4709.__type = "InstanceESP"
	local v4591 = nil
	local v4592 = 0
	local v4593 = 0.15
	local t4710 = {}

	local function f1411(p1326)
		local v4594 = os.clock()
		local t4711 = t4710[p1326]
		if t4711 and v4594 - t4711.at < v4593 then
			return t4711
		end
		if not t4711 then
			t4711 = {}
		end
		t4711.at = v4594
		t4711.enable = v4588.idToggleValue(p1326, "Enable")
		local huge16 = v4588.idOptionValue(p1326, "MaxDistance")
		if not huge16 then
			huge16 = math.huge
		end
		t4711.maxDistance = huge16
		t4711.showDistance = v4588.idToggleValue(p1326, "ShowDistance")
		local v4595 = v4588.idOptionValue(p1326, "Color")
		if not v4595 then
			v4595 = Color3.new(1, 1, 1)
		end
		t4711.color = v4595
		t4710[p1326] = t4711
		return t4711
	end

	local v4596 = 0.15

	local function f1412()
		local v4597 = os.clock()
		if v4591 and v4597 - v4592 < v4596 then
			return v4591
		end
		local t4712 = v4591
		if not t4712 then
			t4712 = {}
		end
		v4591 = t4712
		v4592 = v4597
		local v4598 = v4588.expectOptionValue("FontSize")
		if not v4598 then
			v4598 = 13
		end
		v4591.fontSize = v4598
		local Plex2 = v4588.expectOptionValue("Font")
		if not Plex2 then
			Plex2 = "Plex"
		end
		v4591.font = v4589.mapFont(Plex2)
		local v4599 = v4588.expectToggleValue("ESPTextOutline")
		local v4600
		v4600 = v4599 == nil
		if not v4600 then
			v4600 = v4599
		end
		v4591.outline = v4600
		local v4601 = v4588.expectOptionValue("ESPTextOutlineColor")
		if not v4601 then
			v4601 = Color3.fromRGB(10, 10, 10)
		end
		v4591.outlineColor = v4601
		return v4591
	end

	local v4602 = nil
	local v4603 = 0
	local v4604 = 0.016666666666666666
	local players55 = game:GetService("Players")

	local function f1413()
		local v4605 = os.clock()
		if v4602 and v4605 - v4603 < v4604 then
			return v4602
		end
		local t4713 = players55.LocalPlayer
		if t4713 then
			t4713 = t4713.Character
		end
		if t4713 then
			t4713 = t4713:FindFirstChild("HumanoidRootPart")
		end
		t4713 = t4713 and t4713.Position or nil
		v4602 = t4713
		v4603 = v4605
		return v4602
	end

	local v4606 = nil
	local v4607 = 0
	local v4608 = 0.016666666666666666

	local function f1414()
		local v4609 = os.clock()
		if v4606 and v4609 - v4607 < v4608 then
			return v4606
		end
		local CurrentCamera5 = workspace.CurrentCamera
		if not CurrentCamera5 then
			v4606 = nil
			v4607 = v4609
			return nil
		end
		local CFrame3 = CurrentCamera5.CFrame
		local t4714 = v4606
		if not t4714 then
			t4714 = {}
		end
		v4606 = t4714
		v4606.position = CFrame3.Position
		v4606.lookVector = CFrame3.LookVector
		v4607 = v4609
		return v4606
	end

	function t4709:visible(p1327)
		if self._visible == p1327 then
			return
		end
		self._visible = p1327
		self.text.Visible = p1327
		if self.textBg then
			if p1327 then
				v4589.updateTextBg(self.textBg, self.text)
			else
				self.textBg.Visible = false
			end
		end
	end

	function t4709:detach()
		local function f1415()
			self.maid:clean()
		end

		pcall(f1415)
		if self.text then
			pcall(v4589.remove, self.text)
			self.text = nil
		end
		if self.textBg then
			pcall(v4589.remove, self.textBg)
			self.textBg = nil
		end
	end

	function t4709:build(p1328, p1329)
		if #p1329 <= 0 then
			return p1328
		end
		local v4610 = true
		local t4715 = {}
		local _ = next
		local v4611 = nil
		while true do
			local v4612
			v4611, v4612 = next(p1329, v4611)
			if v4611 == nil then
				break
			end
			local v4613 = t4715[#t4715]
			if not v4613 then
				v4613 = p1328
			end
			if v4610 or not (v4588.expectOptionValue("ESPSplitLineLength") < #v4613) then
				v4610 = v4610 and 1 or #t4715
				t4715[v4610] = v4613 .. " " .. v4612
				v4610 = false
			else
				t4715[#t4715 + 1] = v4612
			end
		end
		return (table.concat(t4715, "\n"))
	end

	t4709.update = (function(c0,c1,c2,c3,c4,c5)
		return (function(h)
		local O = h[4]
		local S = h[3]
		local Z = h[5]
		local C = h[1]
		local s = h[2]
		local V = h[0]
		return function(h, b, Q)
			local d = h.label
			local M = s(h.identifier)
			if not M.enable then
				return h:visible(false)
			end
			local s = Z()
			if not s then
				return h:visible(false)
			end
			local Z = s.X - b.X
			local B = s.Y - b.Y
			local o = s.Z - b.Z
			local s = Z * Z + B * B + o * o
			local Z = M.maxDistance
			if s > Z * Z then
				return h:visible(false)
			end
			if M.showDistance then
				d = O:format(d, math.sqrt(s))
			end
			local O = V()
			if O then
				local Z = b - O.position
				if Z:Dot(O.lookVector) < 0 then
					return h:visible(false)
				end
			end
			local O, Z = S.worldToScreen(b)
			if not Z then
				return h:visible(false)
			end
			h:visible(true)
			local Z = C()
			local C = h.text
			C.Text = h:build(d, Q)
			C.Color = M.color
			C.Size = Z.fontSize
			C.Font = Z.font
			C.Position = O
			C.Center = true
			C.Outline = Z.outline
			C.OutlineColor = Z.outlineColor
			if h.textBg then
				S.updateTextBg(h.textBg, C)
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5})
	end)(f1414, f1412, f1411, v4589, "%s [%i]", f1413)

	function t4709:setup()
		self.textBg = v4589.textBg()
		local text26 = v4589.text
		local t4716 = { Center = true }
		self.text = text26(t4716)
		self._visible = false
	end

	function t4709.new(p1330, p1331, p1332)
		local v4614 = setmetatable({}, t4709)
		v4614.label = p1332
		v4614.instance = p1330
		v4614.identifier = p1331
		v4614.maid = Maid.new()
		v4614:setup()
		return v4614
	end

	return t4709
