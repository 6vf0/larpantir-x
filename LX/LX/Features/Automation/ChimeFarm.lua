	local t904 = {}
	local v1531 = p450("Utility/Configuration")
	local t905 = p450("Utility/Filesystem")
	local v1532 = p450("Utility/Logger")
	local t906 = p450("Utility/Maid")
	local v1533 = p450("Utility/PersistentData")
	local t907 = p450("Utility/Signal")
	local players15 = game:GetService("Players")
	local httpService6 = game:GetService("HttpService")
	local runService8 = game:GetService("RunService")
	local collectionService2 = game:GetService("CollectionService")
	game:GetService("ReplicatedStorage")
	local contextActionService = game:GetService("ContextActionService")
	local LarpantirX_ChimeBlock = "LarpantirX_ChimeBlock"

	local function f623()
		local KeyCode = Enum.KeyCode
		local v1534 = table.create(67)
		local v1535 = KeyCode.W
		local v1536 = KeyCode.A
		local v1537 = KeyCode.S
		local v1538 = KeyCode.D
		local v1539 = KeyCode.Q
		local v1540 = KeyCode.E
		local v1541 = KeyCode.R
		local v1542 = KeyCode.F
		local v1543 = KeyCode.T
		local v1544 = KeyCode.G
		local v1545 = KeyCode.V
		local v1546 = KeyCode.B
		local v1547 = KeyCode.C
		local v1548 = KeyCode.X
		local v1549 = KeyCode.Z
		local v1550 = KeyCode.Y
		local v1551 = KeyCode.U
		local v1552 = KeyCode.I
		local v1553 = KeyCode.O
		local v1554 = KeyCode.P
		local v1555 = KeyCode.H
		local v1556 = KeyCode.J
		local v1557 = KeyCode.K
		local v1558 = KeyCode.L
		local v1559 = KeyCode.M
		local v1560 = KeyCode.N
		local Zero = KeyCode.Zero
		local One = KeyCode.One
		local Two = KeyCode.Two
		local Three = KeyCode.Three
		local Four = KeyCode.Four
		local Five = KeyCode.Five
		local Six = KeyCode.Six
		local Seven = KeyCode.Seven
		local Eight = KeyCode.Eight
		local Nine = KeyCode.Nine
		local Space = KeyCode.Space
		local LeftShift = KeyCode.LeftShift
		local RightShift = KeyCode.RightShift
		local LeftControl = KeyCode.LeftControl
		local RightControl = KeyCode.RightControl
		local LeftAlt = KeyCode.LeftAlt
		local RightAlt = KeyCode.RightAlt
		local Tab = KeyCode.Tab
		local Return = KeyCode.Return
		local Escape = KeyCode.Escape
		local Backspace = KeyCode.Backspace
		local Up = KeyCode.Up
		local Down = KeyCode.Down
		local Left = KeyCode.Left
		local Right = KeyCode.Right
		local F1 = KeyCode.F1
		local F2 = KeyCode.F2
		local F3 = KeyCode.F3
		local F4 = KeyCode.F4
		local F5 = KeyCode.F5
		local F6 = KeyCode.F6
		local F7 = KeyCode.F7
		local F8 = KeyCode.F8
		local F9 = KeyCode.F9
		local F10 = KeyCode.F10
		local F11 = KeyCode.F11
		local F12 = KeyCode.F12
		local MouseButton12 = Enum.UserInputType.MouseButton1
		local MouseButton22 = Enum.UserInputType.MouseButton2
		local MouseButton3 = Enum.UserInputType.MouseButton3
		local MouseWheel = Enum.UserInputType.MouseWheel
		v1534[1] = v1535
		v1534[2] = v1536
		v1534[3] = v1537
		v1534[4] = v1538
		v1534[5] = v1539
		v1534[6] = v1540
		v1534[7] = v1541
		v1534[8] = v1542
		v1534[9] = v1543
		v1534[10] = v1544
		v1534[11] = v1545
		v1534[12] = v1546
		v1534[13] = v1547
		v1534[14] = v1548
		v1534[15] = v1549
		v1534[16] = v1550
		v1534[17] = v1551
		v1534[18] = v1552
		v1534[19] = v1553
		v1534[20] = v1554
		v1534[21] = v1555
		v1534[22] = v1556
		v1534[23] = v1557
		v1534[24] = v1558
		v1534[25] = v1559
		v1534[26] = v1560
		v1534[27] = Zero
		v1534[28] = One
		v1534[29] = Two
		v1534[30] = Three
		v1534[31] = Four
		v1534[32] = Five
		v1534[33] = Six
		v1534[34] = Seven
		v1534[35] = Eight
		v1534[36] = Nine
		v1534[37] = Space
		v1534[38] = LeftShift
		v1534[39] = RightShift
		v1534[40] = LeftControl
		v1534[41] = RightControl
		v1534[42] = LeftAlt
		v1534[43] = RightAlt
		v1534[44] = Tab
		v1534[45] = Return
		v1534[46] = Escape
		v1534[47] = Backspace
		v1534[48] = Up
		v1534[49] = Down
		v1534[50] = Left
		v1534[51] = Right
		v1534[52] = F1
		v1534[53] = F2
		v1534[54] = F3
		v1534[55] = F4
		v1534[56] = F5
		v1534[57] = F6
		v1534[58] = F7
		v1534[59] = F8
		v1534[60] = F9
		v1534[61] = F10
		v1534[62] = F11
		v1534[63] = F12
		v1534[64] = MouseButton12
		v1534[65] = MouseButton22
		v1534[66] = MouseButton3
		v1534[67] = MouseWheel
		return v1534
	end

	local v1561 = nil

	local function f624()
		if not v1561 then
			v1561 = f623()
		end

		local function f625()
			local function f626()
				return Enum.ContextActionResult.Sink
			end

			contextActionService:BindActionAtPriority(
				LarpantirX_ChimeBlock,
				f626,
				false,
				Enum.ContextActionPriority.High.Value + 9999,
				table.unpack(v1561)
			)
		end

		pcall(f625)
	end

	local function f627()
		local function f628()
			contextActionService:UnbindAction(LarpantirX_ChimeBlock)
		end

		pcall(f628)
	end

	local t908 = {
		[12559711136] = true,
		[12522889886] = true,
		[12522881268] = true,
		[12522892314] = true,
		[132160566322181] = true,
		[13789332988] = true,
		[8712356310] = true
	}

	local function f629(key69)
		local v1562
		v1562 = t908[key69] == true
		return v1562
	end

	local v1563 = "https://files.catbox.moe/p86ave.mov"
	local v1564 = "Chime of Conflict"
	local v1565 = t906.new()
	local v1566 = t907.new(runService8.RenderStepped)
	local v1567 = t905.new("LarpantirX\\Chime")
	local v1568 = "cfdata.flag"
	local v1569, v1570
	local v1571 = false
	local v1572 = false
	local v1573 = 0
	local v1574 = 0
	local v1575 = 0
	local v1576 = 0
	local v1577 = nil
	local v1578 = false
	local v1579 = false
	local v1580 = false
	local v1581 = false
	local pcall6 = pcall

	local function v1582()
		local v1583 = isfile and isfile("devmode.txt") or false
		v1581 = v1583
	end

	;pcall(v1582)  -- FIX: decompiler lost the pcall callee

	local function f630()
		if v201 == "ultra" then
			return true
		end
		if v1581 then
			return true
		end
		return false
	end

	v1582 = "hasAccess"

	local function f631()
		return (f630())
	end

	t904.hasAccess = f631
	v1582 = false
	f631 = nil

	local function f632()
		if v1533.get("cfdata") then
			return true
		end
		return (v1567:file(v1568))
	end

	local function f633(p451)
		local set2 = v1533.set
		if not p451 then
			p451 = nil
		end
		set2("cfdata", p451)
		if p451 then
			local function f634()
				v1567:write(v1568, "1")
			end

			pcall(f634)
		elseif v1567:file(v1568) then
			local function f635()
				v1567:delete(v1568)
			end

			pcall(f635)
		end
	end

	local function f636(p452)
		local v1584 = syn and syn.request or request
		if not v1584 then
			v1584 = http_request
		end
		if not v1584 then
			v1584 = http
			if v1584 then
				v1584 = http.request
			end
		end
		if not v1584 then
			return nil
		end
		local v1585, v1586
		v1586, v1585 = pcall(v1584, p452)
		v1586 = v1586 and v1585 or nil
		return v1586
	end

	local function f637(p453)
		local t909 = { Url = p453, Method = "GET" }
		local t910 = f636(t909)
		if t910 and t910.Body and
			(t910.StatusCode == nil or 200 <= t910.StatusCode and t910.StatusCode < 300) then
			return t910.Body
		end

		local function f638()
			return (game:HttpGet(p453))
		end

		local v1587, v1588
		v1588, v1587 = pcall(f638)
		if v1588 and v1587 and 0 < #v1587 then
			return v1587
		end
		return nil
	end

	local function f639(p454)
		if v1567:file(p454) then
			return (v1567:append(p454))
		end
		return nil
	end

	local v1589 = false
	local v1590 = "https://files.catbox.moe/uq2k1o.png"

	local function f640()
		if v1589 then
			return
		end
		v1589 = true

		local function f641()
			local function f642(p455, p456)
				if not (p456 and #p456 ~= 0) then
					return
				end
				if v1567:file(p455) then
					return
				end
				if not writefile then
					return
				end
				local v1591 = f637(p456)
				if not (v1591 and #v1591 ~= 0) then
					return
				end

				local function f643()
					v1567:write(p455, v1591)
				end

				pcall(f643)
			end

			f642("hide.png", v1590)
			local v1592 = v1563 and v1563:match("%.([%w]+)$") or "bin"
			f642("hide." .. v1592:lower(), v1563)
			v1532.warn("ChimeFarm — assets prefetched.")
		end

		task.spawn(f641)
	end

	local function f644(p457)
		if not p457 then
			return nil
		end
		local v1593 = getcustomasset
		if not v1593 then
			v1593 = getsynasset
		end
		if not v1593 then
			return nil
		end
		local v1594, v1595
		v1595, v1594 = pcall(v1593, p457)
		v1595 = v1595 and v1594 or nil
		return v1595
	end

	local v1596 = "webhooks.txt"

	local function f645()
		local t911 = {}
		local file = v1567:file(v1596)
		local v1597 = file
		if file then
			v1597 = nil

			local function f646()
				v1597 = v1567:read(v1596)
			end

			pcall(f646)
			if type(v1597) == "string" then
				for key70, _ in v1597:gmatch("[^\r\n]+") do
					local gsub = key70:gsub("^%s+", ""):gsub("%s+$", "")
					if 10 <= #gsub then
						t911[#t911 + 1] = gsub
					end
				end
			end
		end
		v1597 = Options
		if v1597 then
			v1597 = Options.ChimeWebhookURL
		end
		if v1597 then
			v1597 = Options.ChimeWebhookURL.Value
		end
		if type(v1597) == "string" and 10 <= #v1597 then
			t911[#t911 + 1] = v1597
		end
		return t911
	end

	local function f647(p458, p459)
		local items11 = f645()
		if #items11 == 0 then
			v1532.warn("ChimeFarm.postWebhook: no webhooks saved (LarpantirX/Chime/webhooks.txt empty/missing).")
			return
		end
		local t912 = { username = "LX Chime" }
		if p458 then
			t912.content = p458
		end
		if p459 then
			t912.embeds = p459
		end
		local JSONEncode4 = httpService6:JSONEncode(t912)
		v1532.warn("ChimeFarm.postWebhook: posting to %d webhook(s).", #items11)
		for key71, value39 in ipairs(items11) do
			local v1598 = key71
			local v1599 = value39

			local function f648()
				local v1600 = syn and syn.request or request
				if not v1600 then
					v1600 = http_request
				end
				if not v1600 then
					v1600 = http
					if v1600 then
						v1600 = http.request
					end
				end
				if not v1600 then
					v1532.warn(
						"ChimeFarm.postWebhook[#%d]: no http function (request/syn.request/http_request) exposed by executor.",
						v1598
					)
					return
				end
				local _ = pcall
				local t913 = { Url = v1599, Method = "POST" }
				local t914 = { ["Content-Type"] = "application/json" }
				t913.Headers = t914
				t913.Body = JSONEncode4
				local sub7, v1601
				v1601, sub7 = pcall(v1600, t913)
				if not v1601 then
					v1532.warn(
						"ChimeFarm.postWebhook[#%d]: pcall error — %s",
						v1598,
						tostring(sub7)
					)
					return
				end
				local v1602
				if sub7 then
					v1602 = sub7.StatusCode
					if not v1602 then
						v1602 = sub7.status_code
					end
				else
					v1602 = sub7
				end
				if not v1602 then
					v1602 = "?"
				end
				if type(v1602) == "number" and 200 <= v1602 and v1602 < 300 then
					v1532.warn(
						"ChimeFarm.postWebhook[#%d]: OK (status=%s).",
						v1598,
						tostring(v1602)
					)
				else
					if sub7 then
						local _ = tostring
						local v1603 = sub7.Body
						if not v1603 then
							v1603 = sub7.body
						end
						if not v1603 then
							v1603 = ""
						end
						sub7 = tostring(v1603):sub(1, 200)
					end
					if not sub7 then
						sub7 = ""
					end
					v1532.warn(
						"ChimeFarm.postWebhook[#%d]: FAILED status=%s body=%s",
						v1598,
						tostring(v1602),
						sub7
					)
				end
			end

			task.spawn(f648)
		end
	end

	function t904.testWebhook()
		local f649 = f647
		local v1604 = table.create(1)
		local t915 = {
			title = "Chime — Webhook Test",
			description = "If you see this, the webhook list is wired up correctly.",
			color = 3447003,
			timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
		}
		v1604[1] = t915
		f649(nil, v1604)
	end

	function t904.addWebhook(p460)
		if type(p460) ~= "string" then
			return false, "url must be a string"
		end
		local gsub2 = p460:gsub("^%s+", ""):gsub("%s+$", "")
		if #gsub2 < 10 or not gsub2:match("^https?://") then
			return false, "invalid url"
		end
		local t916 = {}
		local file2 = v1567:file(v1596)
		local v1605 = file2
		if file2 then
			v1605 = nil

			local function f650()
				v1605 = v1567:read(v1596)
			end

			pcall(f650)
			if type(v1605) == "string" then
				t916 = v1605
			end
		end
		v1605 = type(t916)
		if v1605 ~= "string" then
			t916 = ""
		end
		v1605 = t916:find(gsub2, 1, true)
		if v1605 then
			v1605 = false
			return v1605, "already saved"
		end
		v1605 = 0 < #t916
		local f651
		if v1605 then
			v1605 = t916:sub(-1)
			if v1605 == "\n" then
				v1605 = false
				f651 = t916
			else
				v1605 = true
				f651 = t916
			end
		else
			f651 = t916
		end
		v1605 = v1605 and t916 .. "\n" .. gsub2 or t916 .. gsub2
		v1605 = pcall
		local v1606 = v1605

		local function f652()
			v1567:write(v1596, v1606)
		end

		f651(f652)
		return true
	end

	function t904.clearWebhooks()
		if v1567:file(v1596) then
			local function f653()
				v1567:delete(v1596)
			end

			pcall(f653)
		end
	end

	function t904.listWebhooks()
		return (f645())
	end

	local function f654()
		local t917 = players15.LocalPlayer
		if t917 then
			t917 = t917:FindFirstChildOfClass("PlayerGui")
		end
		if t917 then
			t917 = t917:FindFirstChild("LobbyGui")
		end
		if t917 then
			t917 = t917:FindFirstChild("Overlay")
		end
		if t917 then
			t917 = t917:FindFirstChild("Ranking")
		end
		if t917 then
			t917 = t917:FindFirstChild("Rating")
		end
		t917 = t917 and t917.Text or nil
		return t917
	end

	local function f655()
		local LocalPlayer13 = players15.LocalPlayer
		if not LocalPlayer13 then
			return nil
		end
		local GetAttribute16 = LocalPlayer13:GetAttribute("EloRating")
		if type(GetAttribute16) == "number" then
			return GetAttribute16
		end
		return nil
	end

	local function f656()
		v1572 = true
		f627()
		if v1570 then
			local function f657()
				v1570:Stop()
				v1570:Destroy()
			end

			pcall(f657)
		end
		if v1569 then
			local function f658()
				v1569:Destroy()
			end

			pcall(f658)
		end
		v1570 = nil
		v1569 = nil
		v1571 = false
	end

	local function f659()
		if v1572 then
			return
		end
		if shared.LarpantirX_Dying then
			return
		end

		local function f660()
			game:Shutdown()
		end

		pcall(f660)
	end

	local v1607 = nil
	local v1608 = false
	local v1609 = 1000

	local function f661()
		shared.LarpantirX_PingSpikeMs = v1609
	end

	local function f662()
		shared.LarpantirX_PingSpikeMs = nil
	end

	local function f663()
		if v1608 then
			return
		end
		if type(hookfunction) ~= "function" then
			v1532.warn("ChimeFarm — ping spike: no hookfunction, can't install delay hook.")
			return
		end
		local FireServer2 = Instance.new("RemoteEvent").FireServer

		local function f664(p461, ...)
			local LarpantirX_PingSpikeMs = shared.LarpantirX_PingSpikeMs
			if not (LarpantirX_PingSpikeMs and 0 < LarpantirX_PingSpikeMs and v1607) then
				return (v1607(...))
			end
			local v1610 = v1607
			local v1611 = table.pack(...)

			local function f665()
				local function f666()
					v1610(p461, table.unpack(v1611, 1, v1611.n))
				end

				pcall(f666)
			end

			task.delay(LarpantirX_PingSpikeMs / 1000, f665)
		end

		local v1612, v1613
		v1613, v1612 = pcall(hookfunction, FireServer2, f664)
		if not v1613 then
			v1532.warn("ChimeFarm — ping spike hook install failed: %s", tostring(v1612))
			return
		end
		v1607 = v1612
		v1608 = true
		v1532.warn("ChimeFarm — ping spike FireServer hook installed.")
	end

	local function f667()
		f663()
	end

	local function f668()
		local t918 = players15.LocalPlayer
		if t918 then
			t918 = t918.Character
		end
		if t918 then
			t918 = t918:FindFirstChildOfClass("Humanoid")
		end
		local v1614
		v1614 = not (t918 == nil)
		if v1614 then
			v1614 = 0 < t918.Health
		end
		return v1614
	end

	local function f669()
		if os.clock() - v1574 < 0.5 then
			return
		end
		v1574 = os.clock()
		local t919 = players15.LocalPlayer
		local Character28
		if t919 then
			Character28 = t919.Character
		else
			Character28 = t919
		end
		local FindFirstChildOfClass15
		if Character28 then
			FindFirstChildOfClass15 = Character28:FindFirstChildOfClass("Humanoid")
		else
			FindFirstChildOfClass15 = Character28
		end
		if t919 then
			t919 = t919:FindFirstChild("Backpack")
		end
		if not (FindFirstChildOfClass15 and t919) then
			return
		end
		if Character28:FindFirstChild(v1564) then
			return
		end
		local FindFirstChild5 = t919:FindFirstChild(v1564)
		if not FindFirstChild5 then
			return
		end
		FindFirstChildOfClass15:EquipTool(FindFirstChild5)
	end

	local v1615 = "Chime Solos (1v1)"

	local function f670()
		local LocalPlayer14 = players15.LocalPlayer
		local Character29
		if LocalPlayer14 then
			Character29 = LocalPlayer14.Character
		else
			Character29 = LocalPlayer14
		end
		if not Character29 then
			return
		end
		local FindFirstChildOfClass16 = LocalPlayer14:FindFirstChildOfClass("PlayerGui")
		if not FindFirstChildOfClass16 then
			return
		end
		local choicePrompt4 = FindFirstChildOfClass16:FindFirstChild("ChoicePrompt")
		if not choicePrompt4 then
			if os.clock() - v1575 < 0.5 then
				return
			end
			v1575 = os.clock()
			local FindFirstChild6 = Character29:FindFirstChild(v1564)
			if FindFirstChild6 then
				local function f671()
					FindFirstChild6:Activate()
				end

				pcall(f671)
			end
			return
		end
		local v1616 = choicePrompt4:FindFirstChild("ChoiceFrame")
		if v1616 then
			v1616 = v1616:FindFirstChild("Options")
		end
		if v1616 then
			v1616 = v1616:FindFirstChild(v1615)
		end
		if not v1616 then
			return
		end
		local choice3 = choicePrompt4:FindFirstChild("Choice")
		if choice3 then
			local IsA = choice3:IsA("RemoteEvent")
			if IsA then
				local v1617 = v1616

				local function f672()
					choice3:FireServer(v1617.Name)
				end

				pcall(f672)  -- FIX: IsA is not callable
			end
		end
	end

	local v1618 = false
	local v1619, v1620, v1621
	local v1622 = Vector3.new(10000000000, 10000000000, 10000000000)
	local v1623 = "last_result.txt"
	local v1624 = "last_opponent.txt"
	local v1625 = "data_slot.txt"

	local function f673(p462)
		if not (type(p462) == "string" and p462 ~= "") then
			return
		end

		local function f674()
			v1567:write(v1625, p462)
		end

		pcall(f674)
	end

	local v1626 = 20
	local t920 = {
		["West NA"] = -8,
		["East NA"] = -5,
		Europe = 1,
		Asia = 8,
		["South America"] = -3,
		Oceania = 10
	}

	local function f675()
		local t921 = os.date("!*t")
		local hour = t921.hour
		local v1627 = t921.min / 60
		local v1628 = nil
		local huge6 = math.huge
		for key72, value40 in pairs(t920) do
			local v1629 = math.abs((hour + v1627 + value40) % 24 - v1626)
			local v1630 = math.min(v1629, 24 - v1629)
			if v1630 < huge6 then
				v1628 = key72
				huge6 = v1630
			end
		end
		return v1628
	end

	local v1631 = nil

	local function f676()
		local t922 = Toggles
		if t922 then
			t922 = Toggles.ChimeMatchmakingShuffle
		end
		if not (t922 and t922.Value) then
			return
		end
		if v1631 == game.PlaceId then
			return
		end
		local f677 = pcall6:FindFirstChild("Requests")
		if f677 then
			f677 = f677:FindFirstChild("UpdateUXSettings")
		end
		if not (f677 and f677:IsA("RemoteEvent")) then
			return
		end
		local v1632 = f675()
		if not v1632 then
			return
		end
		local pcall7 = pcall

		local function f678()
			pcall7:FireServer("MatchmakingRegion", v1632)
		end

		f677(f678)
		v1631 = game.PlaceId
		v1532.warn("ChimeFarm — matchmaking shuffle: set region to %s.", v1632)
	end

	local function f679()
		local f680 = v1567
		local file3 = f680:file(v1625)
		local pcall8 = file3
		if not file3 then
			return nil
		end
		pcall8 = nil
		pcall8 = pcall

		local function f681()
			pcall8 = v1567:read(v1625)
		end

		f680(f681)
		if type(pcall8) == "string" and pcall8 ~= "" then
			return pcall8
		end
		return nil
	end

	local function f682(p463)
		local function f683()
			v1567:write(v1623, p463)
		end

		pcall(f683)
	end

	local function f684()
		local file4 = v1567:file(v1623)
		local v1633 = file4
		if not file4 then
			return nil
		end
		v1633 = nil

		local function f685()
			v1633 = v1567:read(v1623)
		end

		pcall(f685)
		local v1634
		v1634 = type(v1633) == "string" and v1633 or nil
		return v1634
	end

	local function f686()
		if v1567:file(v1623) then
			local function f687()
				v1567:delete(v1623)
			end

			pcall(f687)
		end
	end

	local function f688(p464, p465)
		local function f689()
			local t923 = v1567
			local write = t923.write
			local v1635 = v1624
			local v1636 = p464
			local v1637 = p465
			if not v1637 then
				v1637 = p464
			end
			write(t923, v1635, v1636 .. "|" .. v1637)
		end

		pcall(f689)
	end

	local function f690()
		local f691 = v1567
		local file5 = f691:file(v1624)
		local pcall9 = file5
		if not file5 then
			return nil, nil
		end
		pcall9 = nil
		pcall9 = pcall

		local function f692()
			pcall9 = v1567:read(v1624)
		end

		f691(f692)
		if type(pcall9) ~= "string" then
			return nil, nil
		end
		local v1638, v1639
		v1639, v1638 = pcall9:match("^([^|]+)|(.+)$")
		if v1639 then
			return v1639, v1638
		end
		return pcall9, pcall9
	end

	local function f693()
		if v1567:file(v1624) then
			local function f694()
				v1567:delete(v1624)
			end

			pcall(f694)
		end
	end

	local function f695(p466)
		if v1620 and v1620.Parent == p466 then
			return v1620
		end
		if v1620 then
			local function f696()
				v1620:Destroy()
			end

			pcall(f696)
		end
		local v1640 = Instance.new("BodyVelocity")

		local function f697()
			v1640:AddTag("AllowedBM")
		end

		pcall(f697)
		v1640.Name = "ChimeFly"
		v1640.P = 20000
		v1640.MaxForce = v1622
		v1640.Velocity = Vector3.zero
		v1640.Parent = p466
		v1620 = v1640
		return v1640
	end

	local function f698()
		local thrown4 = workspace:FindFirstChild("Thrown")
		thrown4 = thrown4 and thrown4:FindFirstChild("DeathCircle") or nil
		return thrown4
	end

	local v1641 = false
	local v1642 = 1000000
	local v1643 = 0.15

	local function f699()
		if not shared.LarpantirX_NFDActive then
			if not v1641 then
				v1641 = true
				v1532.warn("ChimeFarm — TP blocked: NoFallDamage not live yet, waiting…")
			end
			return
		end
		if v1641 then
			v1641 = false
			v1532.warn("ChimeFarm — NoFallDamage confirmed live, proceeding with arena TP.")
		end
		shared.LarpantirX_NFDLie = true
		if v1531 and v1531._hc then
			v1531._hc.NoFallDamage = true
		end
		if Options and Options.EffectRemovalList and Options.EffectRemovalList.Value then
			Options.EffectRemovalList.Value["No Fall Damage"] = true
		end
		local t924 = players15.LocalPlayer
		if t924 then
			t924 = t924.Character
		end
		local humanoidRootPart16
		if t924 then
			humanoidRootPart16 = t924:FindFirstChild("HumanoidRootPart")
		else
			humanoidRootPart16 = t924
		end
		if not humanoidRootPart16 then
			v1618 = false
			v1620 = nil
			v1621 = nil
			return
		end
		if v1621 ~= humanoidRootPart16 then
			v1621 = humanoidRootPart16
			v1618 = false
			v1620 = nil
			v1532.warn("ChimeFarm — new HRP detected (respawn), resetting arena fly state.")
		end
		if v1618 then
			f695(humanoidRootPart16)
			local t925 = f698()
			if t925 then
				local Position4 = t925.Position
				local v1644 = Vector3.new(Position4.X, v1619, Position4.Z)
				humanoidRootPart16.CFrame = humanoidRootPart16.CFrame:Lerp(CFrame.new(v1644), v1643)
			end
			local AssemblyLinearVelocity2 = humanoidRootPart16.AssemblyLinearVelocity
			if AssemblyLinearVelocity2.Y ~= 0 then
				humanoidRootPart16.AssemblyLinearVelocity = Vector3.new(
					AssemblyLinearVelocity2.X,
					0,
					AssemblyLinearVelocity2.Z
				)
			end
			if v1619 and humanoidRootPart16.Position.Y < v1619 - 500 then
				if humanoidRootPart16.Position.Y < v1619 - 10000 then
					v1618 = false
					v1620 = nil
					return
				end
				local Position5 = humanoidRootPart16.Position
				humanoidRootPart16.CFrame = CFrame.new(Position5.X, v1619, Position5.Z)
			end
			return
		end
		local t926 = f698()
		local v1645, v1646
		if t926 then
			v1646 = t926.Position.X
			v1645 = t926.Position.Z
		else
			v1646 = humanoidRootPart16.Position.X
			v1645 = humanoidRootPart16.Position.Z
		end
		v1619 = humanoidRootPart16.Position.Y + v1642
		local FindFirstChildOfClass17 = t924:FindFirstChildOfClass("Humanoid")
		if FindFirstChildOfClass17 then
			local function f700()
				FindFirstChildOfClass17.PlatformStand = true
			end

			pcall(f700)

			local function f701()
				FindFirstChildOfClass17:ChangeState(Enum.HumanoidStateType.Physics)
			end

			pcall(f701)
		end
		local v1647 = humanoidRootPart16

		local function f702()
			v1647.AssemblyLinearVelocity = Vector3.zero
		end

		pcall(f702)
		f695(humanoidRootPart16)
		humanoidRootPart16.CFrame = CFrame.new(v1646, v1619, v1645)
		local v1648 = humanoidRootPart16

		local function f703()
			v1648.AssemblyLinearVelocity = Vector3.zero
		end

		pcall(f703)
		v1618 = true
		v1532.warn(
			"ChimeFarm — arena fly: tp'd to (X=%d, Y=%d, Z=%d), BV-floating, tracking DeathCircle.",
			v1646,
			v1619,
			v1645
		)
	end

	local v1649 = 0
	local v1650 = false

	local function f704(...)
		if os.clock() - v1576 < 0.5 then
			return
		end
		v1576 = os.clock()
		local LocalPlayer15 = players15.LocalPlayer
		if not LocalPlayer15 then
			return
		end
		if not collectionService2:HasTag(LocalPlayer15, "DataLoaded") then
			return
		end
		local f705 = LocalPlayer15:FindFirstChildOfClass("PlayerGui")
		if f705 then
			f705 = f705:FindFirstChild("LobbyGui")
		end
		local overlay
		if f705 then
			overlay = f705:FindFirstChild("Overlay")
		else
			overlay = f705
		end
		local options
		if overlay then
			options = overlay:FindFirstChild("Options")
		else
			options = overlay
		end
		local ready
		if options then
			ready = options:FindFirstChild("Ready")
		else
			ready = options
		end
		local lobby = pcall6:FindFirstChild("Lobby")
		if lobby and options and ready then
			if not options.Visible then
				v1650 = false
				return
			end
			local f706 = v1650
			if f706 then
				return
			end
			local pcall10 = pcall
			local v1651 = ready

			local function f707()
				v1651.Visible = false
			end

			f706(f707)
			local click = f705:FindFirstChild("Click", true)
			if click then
				f705 = click:IsA("Sound")
				if f705 then
					local function f708()
						click:Play()
					end

					f705(f708)
				end
			end

			local function f709()
				pcall10:FireServer("ready")
			end

			f705(f709)
			v1650 = true
			return
		end
		local v1652, v1653, v1654, v1655, v1656
		if 3 < os.clock() - v1649 then
			v1649 = os.clock()
			local warn4 = v1532.warn
			local _ = tostring
			v1656 = not (lobby == nil)
			local text6 = tostring(v1656)
			local _ = tostring
			v1655 = not (f705 == nil)
			local text7 = tostring(v1655)
			local _ = tostring
			v1654 = not (overlay == nil)
			local text8 = tostring(v1654)
			local _ = tostring
			v1653 = not (options == nil)
			local text9 = tostring(v1653)
			local _ = tostring
			v1652 = not (ready == nil)
			warn4(
				"ChimeFarm.tryClickReady: blocked — Lobby remote=%s, LobbyGui=%s, Overlay=%s, Options=%s, Ready=%s",
				text6,
				text7,
				text8,
				text9,
				tostring(v1652)
			)
		end
	end

	local function f710()
		local LocalPlayer16 = players15.LocalPlayer
		if not LocalPlayer16 then
			return
		end
		if not collectionService2:HasTag(LocalPlayer16, "DataLoaded") then
			return
		end
		local v1657 = f655()
		if not v1657 then
			return
		end
		if v1577 == v1657 then
			return
		end
		local GetAttribute17 = LocalPlayer16:GetAttribute("EloRankNo")
		local v1658 = v1533.get("celo")
		local v1659 = f684()
		local v1660, v1661
		v1661, v1660 = f690()
		local v1662 = f654()
		if not v1662 then
			v1662 = "(no Rating text)"
		end
		local v1663
		v1663 = type(GetAttribute17) == "number" and "#" .. tostring(GetAttribute17) or "Unranked"
		local v1664, v1665, v1666, v1667
		if type(v1658) == "number" then
			local v1668 = v1657 - v1658
			v1667 = 0 <= v1668
			v1666 = v1667 and "+" or v1667
			if not v1666 then
				v1666 = ""
			end
			if v1659 == "win" then
				v1665 = "**WIN** (opponent forfeited)"
			elseif v1659 == "loss" then
				v1665 = "**LOSS** (you left first)"
			else
				v1665 = v1667 and "**WIN**" or v1667
				if not v1665 then
					v1665 = "**LOSS**"
				end
			end
			v1667 = v1667 and 3066993 or 15158332
			v1664 = string.format("**Elo:** %d (%s%d from last)", v1657, v1666, v1668)
		else
			v1665 = "**FIRST RECORD**"
			v1667 = 3447003
			v1664 = string.format("**Elo:** %d", v1657)
		end
		local v1669
		if v1661 then
			if v1660 and v1660 ~= v1661 then
				v1669 = string.format("**Opponent:** %s (@%s)", v1660, v1661)
			else
				v1669 = string.format("**Opponent:** @%s", v1661)
			end
		else
			v1669 = "**Opponent:** (unknown)"
		end
		local t927 = {
			title = "Chime — Match Result",
			description = string.format(
				"%s\n\n%s\n%s\n**Rank:** %s\n\n%s",
				v1665,
				v1664,
				v1669,
				v1663,
				v1662
			),
			color = v1667,
			timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
		}
		local f711 = f647
		local t928 = { t927 }
		f711(nil, t928)
		f686()
		f693()
		v1533.set("celo", v1657)
		v1577 = v1657
	end

	local v1670, v1671
	local v1672 = false
	local v1673 = 0
	local v1674 = false
	local v1675, v1676, v1677, v1678
	local v1679 = false
	local v1680 = 0
	local t929 = {}

	local function f712()
		local t930 = {}
		local _ = ipairs
		local items12 = v1675
		if not items12 then
			items12 = {}
		end
		for _, value41 in ipairs(items12) do
			if not t929[value41.id] then
				t930[#t930 + 1] = value41
			end
		end

		local function f713(p467, p468)
			local v1681
			v1681 = p467.players < p468.players
			return v1681
		end

		table.sort(t930, f713)
		return t930
	end

	local function f714(...)
		if v1676 then
			t929[v1676.id] = true
			v1532.warn("ChimeFarm — server %s blacklisted, advancing.", tostring(v1676.id))
		end
		local stack17 = f712()
		if #stack17 == 0 then
			v1532.warn("ChimeFarm — no available servers, flushing blacklist.")
			t929 = {}
			stack17 = f712()
		end
		v1676 = table.remove(stack17, 1)
		v1677 = os.clock()
		v1678 = nil
	end

	local function f715()
		v1672 = false
		v1673 = 0
		v1674 = false
		v1675 = nil
		v1676 = nil
		v1677 = nil
		v1678 = nil
		v1679 = false
		v1680 = 0
		if v1670 then
			local function f716()
				v1670:Disconnect()
			end

			pcall(f716)
			v1670 = nil
		end
		if v1671 then
			local function f717()
				v1671:Disconnect()
			end

			pcall(f717)
			v1671 = nil
		end
	end

	local v1682 = 8

	local function f718(...)
		if not v1679 then
			v1679 = true
			v1532.warn("ChimeFarm.tryLobbyAutoServer: first call (placeId=%d).", game.PlaceId)
		end
		local LocalPlayer17 = players15.LocalPlayer
		if not LocalPlayer17 then
			return
		end
		local t931 = pcall6:FindFirstChild("Requests")
		local v1683
		if t931 then
			v1683 = t931:FindFirstChild("StartMenu")
		else
			v1683 = t931
		end
		if t931 then
			t931 = t931:FindFirstChild("ShowServers")
		end
		local pickSlot2
		if v1683 then
			pickSlot2 = v1683:FindFirstChild("PickSlot")
		else
			pickSlot2 = v1683
		end
		if v1683 then
			v1683 = v1683:FindFirstChild("PickServer")
		end
		local v1684, v1685, v1686
		if not (pickSlot2 and v1683 and t931) then
			if 3 < os.clock() - v1680 then
				v1680 = os.clock()
				local warn5 = v1532.warn
				local _ = tostring
				v1686 = not (pickSlot2 == nil)
				local text10 = tostring(v1686)
				local _ = tostring
				v1685 = not (v1683 == nil)
				local text11 = tostring(v1685)
				local _ = tostring
				v1684 = not (t931 == nil)
				warn5(
					"ChimeFarm.tryLobbyAutoServer: waiting for remotes — PickSlot=%s PickServer=%s ShowServers=%s",
					text10,
					text11,
					tostring(v1684)
				)
			end
			return
		end
		if not v1670 then
			local function f719(p469)
				local v1687 = pcall6:FindFirstChild("Servers")
				if v1687 then
					v1687 = v1687:FindFirstChild(p469)
				end
				if not v1687 then
					return
				end
				local t932 = {}
				for _, value42 in ipairs(v1687:GetChildren()) do
					if value42:IsA("Folder") then
						local numPlayers3 = value42:FindFirstChild("NumPlayers")
						if numPlayers3 and numPlayers3:IsA("IntValue") then
							local t933 = { id = value42.Name, players = numPlayers3.Value }
							t932[#t932 + 1] = t933
						end
					end
				end
				v1675 = t932
				v1532.warn(
					"ChimeFarm — ShowServers got %d servers in %s.",
					#t932,
					tostring(p469)
				)
			end

			v1670 = t931.OnClientEvent:Connect(f719)
		end
		if not v1671 then
			local function f720()
				if v1676 then
					v1532.warn("ChimeFarm — TeleportInitFailed on %s.", tostring(v1676.id))
					f714()
				end
			end

			v1671 = game:GetService("TeleportService").TeleportInitFailed:Connect(f720)
		end
		if not v1674 then
			local GetAttribute18 = LocalPlayer17:GetAttribute("DataSlot")
			if not (type(GetAttribute18) == "string" and GetAttribute18 ~= "") then
				GetAttribute18 = f679()
			end
			local f721 = type(GetAttribute18)
			if f721 == "string" then
				local v1688 = GetAttribute18
				if GetAttribute18 ~= "" then
					local v1689 = pickSlot2

					local function f722()
						v1689:FireServer(v1688)
					end

					f721(f722)
					v1674 = true
					v1532.warn(
						"ChimeFarm — fired PickSlot(%s), waiting for ShowServers.",
						tostring(v1688)
					)
					return
				end
			end
			if 3 < os.clock() - v1680 then
				v1680 = os.clock()
				v1532.warn("ChimeFarm.tryLobbyAutoServer: no DataSlot (attribute nil and no saved slot on disk). Play a slot once outside the lobby so we can capture it.")
			end
			return
		end
		if not v1675 then
			return
		end
		if not v1676 then
			local stack18 = f712()
			if #stack18 == 0 then
				return
			end
			v1676 = table.remove(stack18, 1)
			v1677 = nil
			v1678 = nil
		end
		if v1677 and v1682 < os.clock() - v1677 then
			f714()
			return
		end
		if v1678 and os.clock() - v1678 <= 1 then
			return
		end
		if not v1677 then
			v1677 = os.clock()
		end
		v1678 = os.clock()
		local v1690 = v1683

		local function f723()
			v1690:FireServer(v1676.id)
		end

		pcall(f723)
		v1532.warn(
			"ChimeFarm — fired PickServer(%s) — %d players.",
			tostring(v1676.id),
			v1676.players
		)
	end

	local v1691 = 0

	local function f724()
		if os.clock() - v1691 < 0.16666666666666666 then
			return
		end
		local LocalPlayer18 = players15.LocalPlayer
		local t934
		if LocalPlayer18 then
			t934 = LocalPlayer18.Character
		else
			t934 = LocalPlayer18
		end
		if t934 then
			t934 = LocalPlayer18.Character:FindFirstChild("HumanoidRootPart")
		end
		if not t934 then
			return
		end
		local v1692 = false
		for _, value43 in ipairs(players15:GetPlayers()) do
			if value43 ~= LocalPlayer18 then
				local t935 = value43.Character
				if t935 then
					t935 = value43.Character:FindFirstChild("HumanoidRootPart")
				end
				if t935 and (t935.Position - t934.Position).Magnitude < 25 then
					v1692 = true
					break
				end
			end
		end
		if not v1692 then
			return
		end
		v1691 = os.clock()
		local t936, v1693
		v1693, t936 = pcall(p450, "Features/Combat/AutoAssassinate")
		if v1693 and t936 then
			local attempt = t936.attempt
			if attempt then
				attempt(t936.attempt)
			end
		end
	end

	local v1694 = nil
	local v1695 = 0
	local v1696 = nil

	local function f725()
		local LocalPlayer19 = players15.LocalPlayer
		if not LocalPlayer19 then
			return
		end
		local v1697, v1698, f726
		f726, v1698, v1697 = ipairs(players15:GetPlayers())
		local _leave33 = false
		local t937
		while true do
			v1697, t937 = f726(v1698, v1697)
			if v1697 == nil then
				break
			end
			if t937 ~= LocalPlayer19 then
				_leave33 = true
				break
			end
		end
		if not _leave33 then
			t937 = nil
		end
		if not t937 then
			if 5 < os.clock() - v1695 then
				v1695 = os.clock()
				v1532.warn("ChimeFarm.tryArenaSpectate: no opponent in Players:GetPlayers() yet.")
			end
			return
		end
		if v1694 ~= t937.UserId then
			v1694 = t937.UserId
			f688(t937.Name, t937.DisplayName)
			v1532.warn(
				"ChimeFarm — opponent recorded: %s (%s).",
				t937.Name,
				t937.DisplayName
			)
		end
		local v1699 = t937.Character
		if v1699 then
			v1699 = v1699:FindFirstChild("HumanoidRootPart")
		end
		if not v1699 then
			if 5 < os.clock() - v1695 then
				v1695 = os.clock()
				v1532.warn(
					"ChimeFarm.tryArenaSpectate: opponent %s has no HumanoidRootPart yet.",
					t937.Name
				)
			end
			return
		end
		if not v1696 then
			local v1700, v1701
			v1701, v1700 = pcall(p450, "Features/Game/Monitoring")
			if v1701 and v1700 then
				v1696 = v1700
			end
		end
		if not v1696 then
			return
		end
		if v1696.subject ~= v1699 then
			v1696.subject = v1699
			v1532.warn(
				"ChimeFarm.tryArenaSpectate: Monitoring.subject set to %s's HRP.",
				t937.Name
			)
		end
	end

	local function f727()
		if not Toggles then
			_G.Toggles = {}
		end
		if not Toggles.NotifyMod then
			local Toggles3 = Toggles
			local t938 = { Value = true }
			Toggles3.NotifyMod = t938
		end
		if Toggles.NotifyMod.Value ~= true then
			local function f728()
				if Toggles.NotifyMod.SetValue then
					Toggles.NotifyMod:SetValue(true)
				else
					Toggles.NotifyMod.Value = true
				end
			end

			pcall(f728)
		end
	end

	local v1702 = false
	local v1703 = nil

	local function f729()
		if v1702 then
			return
		end
		if not v1703 then
			local v1704, v1705
			v1705, v1704 = pcall(p450, "Game/PlayerScanning")
			if v1705 and v1704 then
				v1703 = v1704
			end
		end
		if not (v1703 and type(v1703.scanDataCache) == "table") then
			return
		end
		for _, value44 in pairs(v1703.scanDataCache) do
			if type(value44) == "table" and value44.staffRank then
				v1702 = true
				v1532.warn(
					"ChimeFarm — MOD DETECTED (staffRank=%s). Teleporting to main lobby.",
					tostring(value44.staffRank)
				)

				local function f730()
					game:GetService("TeleportService"):Teleport(4111023553, players15.LocalPlayer)
				end

				pcall(f730)
				return
			end
		end
	end

	local v1706 = 6473861193
	local v1707 = 6032399813
	local v1708 = 4111023553
	local v1709 = 6832944305

	local function f731()
		if not v1580 then
			if v1571 then
				f656()
			end
			return
		end
		if f631 ~= game.PlaceId then
			f631 = game.PlaceId
			v1582 = false
			v1694 = nil
			v1631 = nil
			v1702 = false
			if v1696 then
				v1696.subject = nil
			end
			f715()
		end
		local LocalPlayer20 = players15.LocalPlayer
		if LocalPlayer20 then
			local GetAttribute19 = LocalPlayer20:GetAttribute("DataSlot")
			if type(GetAttribute19) == "string" and 0 < #GetAttribute19 then
				f673(GetAttribute19)
			end
		end
		if os.clock() - v1573 < 0.2 then
			return
		end
		v1573 = os.clock()
		f727()
		f729()
		local PlaceId3 = game.PlaceId
		if PlaceId3 == v1706 or PlaceId3 == v1707 then
			if not f668() then
				return
			end
			f676()
			f669()
			f670()
		elseif f629(PlaceId3) then
			f710()
			f704()
		elseif PlaceId3 == v1708 then
			f718()
		elseif PlaceId3 == v1709 then
			f699()
			f725()
			if #players15:GetPlayers() <= 1 then
				if not v1579 then
					v1579 = true
					f682("win")
					v1532.warn("ChimeFarm — opponent left the arena, marked WIN, requeuing.")
				end
				f662()
				if f668() then
					f669()
					f670()
				end
			else
				v1579 = false
				if f684() ~= "loss" then
					f682("loss")
				end
				f661()
				f724()
			end
		elseif not v1578 then
			v1578 = true
			v1532.warn(
				"ChimeFarm: toggle is on but placeId %d isn't Eastern/Etrean Luminant or Chime Lobby — nothing to do.",
				PlaceId3
			)
		end
	end

	local v1710 = 6473861193
	local v1711 = 6032399813

	function t904.start()
		if not f630() then
			return
		end
		local PlaceId4 = game.PlaceId
		if not (PlaceId4 == v1710 or PlaceId4 == v1711) then
			v1532.errorNotify("Chime Farm: must Start from Eastern or Etrean Luminant.")
			return
		end
		local v1712 = players15.LocalPlayer
		if v1712 then
			v1712 = v1712:GetAttribute("DataSlot")
		end
		if not (type(v1712) == "string" and v1712 ~= "") then
			v1532.errorNotify("Chime Farm: DataSlot attribute is empty. Wait for character to load and try again.")
			return
		end
		f673(v1712)
		v1532.warn("ChimeFarm — captured DataSlot=%s for lobby auto-server.", v1712)
		f640()
		f633(true)
		v1580 = true
		v1532.warn("ChimeFarm — started (placeId=%d, slot=%s).", PlaceId4, v1712)
	end

	local t939 = {}

	function t904.stop()
		v1532.warn("ChimeFarm.stop() called (placeId=%d).", game.PlaceId)
		v1580 = false
		f633(false)
		f656()
		local PlaceId5 = game.PlaceId
		for _, value45 in ipairs(t939) do
			if PlaceId5 == value45 then
				local warn6 = v1532.warn
				warn6("ChimeFarm — placeId %d is in kick list, kicking.", PlaceId5)

				local function f732()
					players15.LocalPlayer:Kick("\nChime farm stopped.\n")
				end

				pcall(f732)  -- FIX: warn would print, not call
				return
			end
		end
		v1532.warn("ChimeFarm — stopped (no kick — placeId not in kick list).")
	end

	local v1713 = 6473861193
	local v1714 = 6032399813
	local v1715 = 6832944305
	local v1716 = 4111023553

	local function f733()
		if not f632() then
			v1532.warn(
				"ChimeFarm — not auto-resuming (cfdata not set, placeId=%d).",
				game.PlaceId
			)
			return
		end
		local PlaceId6 = game.PlaceId
		if PlaceId6 == v1713 or PlaceId6 == v1714 or (f629(PlaceId6) or PlaceId6 == v1715) or PlaceId6 == v1716 then
			v1580 = true
			v1532.warn("ChimeFarm — auto-resumed (cfdata set, placeId=%d).", PlaceId6)
		else
			v1532.warn(
				"ChimeFarm — clearing stale cfdata (placeId=%d not chime-relevant).",
				PlaceId6
			)
			f633(false)
		end
	end

	local function f734()
		if not Options then
			_G.Options = {}
		end
		local Options3 = Options
		local v1717 = Options.EffectRemovalList
		if not v1717 then
			v1717 = {}
			local t940 = { ["No Fall Damage"] = true }
			v1717.Value = t940
		end
		Options3.EffectRemovalList = v1717
	end

	local function f735()
		if not Toggles then
			_G.Toggles = {}
		end
		local Toggles4 = Toggles
		local v1718 = Toggles.AutoAssassinate
		if not v1718 then
			v1718 = { Value = true }
		end
		Toggles4.AutoAssassinate = v1718
		local Toggles5 = Toggles
		local v1719 = Toggles.AutoAssassinateFilterAllies
		if not v1719 then
			v1719 = { Value = true }
		end
		Toggles5.AutoAssassinateFilterAllies = v1719
		local Toggles6 = Toggles
		local v1720 = Toggles.AutoAssassinateBlockSprint
		if not v1720 then
			v1720 = { Value = false }
		end
		Toggles6.AutoAssassinateBlockSprint = v1720
		local Toggles7 = Toggles
		local t941 = Toggles.AutoAssassinateRequireDustlunge
		if not t941 then
			t941 = { Value = false }
		end
		Toggles7.AutoAssassinateRequireDustlunge = t941
	end

	local v1721 = 6832944305

	function t904.startFastBoot()
		if not f630() then
			pcall(f633, false)
			return
		end
		f640()
		if game.PlaceId == v1721 then
			f734()
			f735()
			f667()
		end
		v1565:add(v1566:connect("ChimeFarm_FastBoot_OnPreRender", f731))
		f733()
		v1532.warn("Chime fast-boot — ready (placeId=%d).", game.PlaceId)
	end

	function t904.init()
		if not f630() then
			pcall(f633, false)
			return
		end
		f640()
		v1565:add(v1566:connect("ChimeFarm_OnPreRender", f731))
		f733()
		v1532.warn("ChimeFarm — ready (placeId=%d).", game.PlaceId)
	end

	function t904.detach()
		f656()
		v1565:clean()
		v1532.warn("ChimeFarm — detached.")
	end

	return t904
