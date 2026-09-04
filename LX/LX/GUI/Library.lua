	LPH_ATTRIBUTES(VM(NONE))
	local function f64(p59)
		local v386, condition37
		condition37, v386 = pcall(p58, p59)
		if condition37 then
			return v386
		end
		return nil
	end

	if f64("Utility/Profiler") then
	end
	local t61 = f64("Utility/CoreGuiManager")
	if not t61 then
		t61 = {}

		function t61.imark(p60)
			return p60
		end
	end
	local v387 = t61

	local function f65(...)
		local userInputService = game:GetService("UserInputService")
		local textService = game:GetService("TextService")
		local teams = game:GetService("Teams")
		local players4 = game:GetService("Players")
		local runService3 = game:GetService("RunService")
		local tweenService = game:GetService("TweenService")
		local RenderStepped = runService3.RenderStepped
		local LocalPlayer8 = players4.LocalPlayer
		local GetMouse = LocalPlayer8:GetMouse()
		local f66 = protectgui
		if not f66 then
			f66 = syn
			if f66 then
				f66 = syn.protect_gui
			end
		end
		if not f66 then
			f66 = function()
			end
		end
		local userInputService2 = game:GetService("UserInputService")
		local items3 = {}
		if type(gethui) == "function" then
			local v388, v389
			v389, v388 = pcall(gethui)
			if v389 and typeof(v388) == "Instance" then
				items3[#items3 + 1] = v388
			end
		end
		items3[#items3 + 1] = game:GetService("CoreGui")
		items3[#items3 + 1] = LocalPlayer8:FindFirstChildOfClass("PlayerGui")
		for _, value4 in ipairs(items3) do
			if value4 then
				for _, object16 in ipairs(value4:GetChildren()) do
					if object16:IsA("ScreenGui") then
						local GetAttribute6 = object16:GetAttribute("_LarpantirX_LibraryRoot")
						if GetAttribute6 then
							local v390 = object16

							local function f149()
								v390:Destroy()
							end

							pcall(f149)  -- FIX: GetAttribute6 is not callable
						end
					end
				end
			end
		end
		local _LarpantirX_MouseEnforce = shared._LarpantirX_MouseEnforce
		if _LarpantirX_MouseEnforce then
			local function f150()
				shared._LarpantirX_MouseEnforce:Disconnect()
			end

			pcall(f150)  -- FIX: that's the connection object
			shared._LarpantirX_MouseEnforce = nil

			local function f151()
				userInputService2.MouseBehavior = Enum.MouseBehavior.MouseLockSwitch
			end

			pcall(f151)
		end
		local v391 = v387.imark(Instance.new("ScreenGui"))

		local function f152()
			v391:SetAttribute("_LarpantirX_LibraryRoot", true)
		end

		pcall(f152)
		f66(v391)
		v391.ZIndexBehavior = Enum.ZIndexBehavior.Global
		local t62 = {}
		local t63 = {}
		local t64 = {}
		local t65 = {}
		local t66 = {}
		local t67 = {}
		local t68 = {}
		os.clock()

		local function f153()
			getgenv().Toggles = t62
			getgenv().Options = t63
		end

		pcall(f153)
		local table56 = {
			Registry = {},
			RegistryMap = {},
			OverrideData = {},
			HudRegistry = {},
			FontColor = Color3.fromRGB(220, 220, 220),
			MainColor = Color3.fromRGB(18, 18, 18),
			BackgroundColor = Color3.fromRGB(10, 10, 10),
			AccentColor = Color3.fromRGB(255, 255, 255),
			OutlineColor = Color3.fromRGB(45, 45, 45),
			RiskColor = Color3.fromRGB(255, 65, 65),
			IndevColor = Color3.fromRGB(255, 180, 40),
			UnsafeColor = Color3.fromRGB(240, 200, 50),
			SelfClipColor = Color3.fromRGB(180, 60, 220),
			ShowRiskColors = true,
			Black = Color3.new(0, 0, 0),
			Font = Font.fromEnum(Enum.Font.Gotham),
			OpenedFrames = {},
			DependencyBoxes = {},
			Signals = {},
			ScreenGui = v391,
			NotifSoundId = "rbxassetid://4590657391",
			NotifSoundVolume = 0.5
		}

		function table56.PlayNotifSound()
			if t62 and t62.NotificationSounds and t62.NotificationSounds.Value == false then
				return
			end

			local function f154()
				local object17 = Instance.new("Sound")
				object17.SoundId = table56.NotifSoundId
				object17.Volume = table56.NotifSoundVolume
				object17.Parent = game:GetService("SoundService")
				object17:Play()
				object17.Ended:Wait()
				object17:Destroy()
			end

			task.spawn(f154)
		end

		table56.ClickSoundId = "rbxassetid://6895079853"
		table56.ClickSoundVolume = 0.3

		function table56.PlayClickSound()
			if t62 and t62.NotificationSounds and t62.NotificationSounds.Value == false then
				return
			end

			local function f155()
				local object18 = Instance.new("Sound")
				object18.SoundId = table56.ClickSoundId
				object18.Volume = table56.ClickSoundVolume
				object18.Parent = game:GetService("SoundService")
				object18:Play()
				object18.Ended:Wait()
				object18:Destroy()
			end

			task.spawn(f155)
		end

		table56.TypeSoundId = "rbxassetid://9114221726"
		table56.TypeSoundVolume = 0.15

		function table56.PlayTypeSound()
			local function f156()
				local object19 = Instance.new("Sound")
				object19.SoundId = table56.TypeSoundId
				object19.Volume = table56.TypeSoundVolume
				object19.PlaybackSpeed = 0.9 + math.random() * 0.2
				object19.Parent = game:GetService("SoundService")
				object19:Play()
				object19.Ended:Wait()
				object19:Destroy()
			end

			task.spawn(f156)
		end

		function table56:AddGradient(p61, p62)
			local table57 = table56
			local Create = table57.Create
			local t69 = {}
			local new = NumberSequence.new
			local v392 = table.create(2)
			local new2 = NumberSequenceKeypoint.new
			v392[1] = new2(0, 0) -- FIX: keypoints were dropped from the constructor
			v392[2] = new2(1, 0.15)
			t69.Transparency = new(v392)
			if not p62 then
				p62 = 90
			end
			t69.Rotation = p62
			t69.Parent = p61
			return (Create(table57, "UIGradient", t69))
		end

		table56.CurrentRainbowHue = 0
		table56.CurrentRainbowColor = Color3.fromHSV(0, 0.8, 1)
		local t70 = {}
		local t71 = {}
		local t72 = {}
		local f67, f68, f157, v393, v394, v395, v396, v397
		local v398, v399, v400
		if shared.LarpantirX_IsVolt then
			local function f158()
			end
			v400 = t65
			v399 = false
			v398 = 0
			v397 = 0
			v396 = nil
			v395 = false
			v394 = nil
			v393 = f158
			f157 = nil
			f68 = nil
			f67 = nil
		elseif type(setthreadidentity) == "function" then
			local function f159()
				pcall(setthreadidentity, 8)
			end

			v400 = t65
			v399 = false
			v398 = 0
			v397 = 0
			v396 = nil
			v395 = false
			v394 = nil
			v393 = f159
			f157 = nil
			f68 = nil
			f67 = nil
		elseif type(setidentity) == "function" then
			local function f160()
				pcall(setidentity, 8)
			end

			v400 = t65
			v399 = false
			v398 = 0
			v397 = 0
			v396 = nil
			v395 = false
			v394 = nil
			v393 = f160
			f157 = nil
			f68 = nil
			f67 = nil
		elseif type(syn) == "table" and type(syn.set_thread_identity) == "function" then
			local function f161()
				pcall(syn.set_thread_identity, 8)
			end

			v400 = t65
			v399 = false
			v398 = 0
			v397 = 0
			v396 = nil
			v395 = false
			v394 = nil
			v393 = f161
			f157 = nil
			f68 = nil
			f67 = nil
		else
			local function f162()
			end
			v400 = t65
			v399 = false
			v398 = 0
			v397 = 0
			v396 = nil
			v395 = false
			v394 = nil
			v393 = f162
			f157 = nil
			f68 = nil
			f67 = nil
		end
		local _ = table.insert
		local Signals = table56.Signals
		local InputChanged = userInputService.InputChanged
		f157 = InputChanged

		local function f163(table58)
			if table58.UserInputType ~= Enum.UserInputType.MouseMovement then
				return
			end
			v393()
			if v394 then
				v394(table58)
			end
		end

		table.insert(Signals, InputChanged.Connect(f157, f163))
		local _ = table.insert
		local Signals2 = table56.Signals
		local InputBegan = userInputService.InputBegan
		f157 = InputBegan

		local function f164(p63, p64)
			v393()
			local _ = next
			local v401 = t71
			local v402 = nil
			while true do
				local f69
				v402, f69 = next(v401, v402)
				if v402 == nil then
					break
				end
				f69(p63, p64)
			end
		end

		table.insert(Signals2, InputBegan.Connect(f157, f164))
		local _ = table.insert
		local Signals3 = table56.Signals
		local InputEnded = userInputService.InputEnded
		f157 = InputEnded

		local function f165(p65, p66)
			v393()
			local _ = next
			local v403 = t72
			local v404 = nil
			while true do
				local f70
				v404, f70 = next(v403, v404)
				if v404 == nil then
					break
				end
				f70(p65, p66)
			end
		end

		table.insert(Signals3, InputEnded.Connect(f157, f165))
		f157 = RenderStepped

		local function f166(p67)
			v393()
			if t62.ShowLoggerWindow and not t62.ShowLoggerWindow.Value then
				v400 = {}
			end
			local f71, v405
			v405, f71 = next(v400)
			if v405 and f71 then
				v400[v405] = nil
				f71()
			end
			if not v399 then
				return
			end
			v398 = v398 + p67
			if 0.1 <= v398 then
				if next(t70) == nil then
					v396 = nil
					return
				end
				v398 = 0
				v397 = v397 + 0.0025
				if 1 < v397 then
					v397 = 0
				end
				table56.CurrentRainbowHue = v397
				table56.CurrentRainbowColor = Color3.fromHSV(v397, 0.8, 1)
				if not (v396 == nil or t70[v396] ~= nil) then
					v396 = nil
				end
				local v406 = next(t70, v396)
				if v406 == nil then
					v406 = next(t70, nil)
				end
				if not v406 then
					v396 = nil
					return
				end
				v396 = v406
				v396:Display()
			end
		end

		table.insert(table56.Signals, RenderStepped.Connect(f157, f166))

		local function f167()
			local GetPlayers = players4:GetPlayers()
			for index12 = 1, #GetPlayers do
				GetPlayers[index12] = GetPlayers[index12].Name
			end

			local function f168(p68, p69)
				local v407
				v407 = p68 < p69
				return v407
			end

			table.sort(GetPlayers, f168)
			return GetPlayers
		end

		local function f169()
			local GetTeams = teams:GetTeams()
			for index13 = 1, #GetTeams do
				GetTeams[index13] = GetTeams[index13].Name
			end

			local function f170(p70, p71)
				local v408
				v408 = p70 < p71
				return v408
			end

			table.sort(GetTeams, f170)
			return GetTeams
		end

		f157 = function(_, object20)
			local _ = next
			local OverrideData = table56.OverrideData
			local object21 = nil
			while true do
				local v409
				object21, v409 = next(OverrideData, object21)
				if object21 == nil then
					break
				end
				if object20:lower():find(object21:lower(), 1, true) then -- FIX: was :match, which treats the override name as a Lua pattern; names with -()%.+ never matched themselves
					return v409
				end
			end
		end

		table56.GetOverrideData = f157

		f157 = function(_, _, p72, ...)
			if not p72 then
				return
			end
			local v411, v410
			v410, v411 = xpcall(p72, debug.traceback, ...) -- FIX: arguments were dropped
			if not v410 then
				warn(v411) -- FIX: was warning the args, not the error
			end
		end

		table56.SafeCallback = f157

		f157 = function()
			if table56.SaveManager then
				table56.SaveManager:Save()
			end
		end

		table56.AttemptSave = f157

		f157 = function(_, p73, p74)
			if type(p73) == "string" then
				p73 = Instance.new(p73)
			end
			local _ = next
			local v411 = nil
			while true do
				local v412
				v411, v412 = next(p74, v411)
				if v411 == nil then
					break
				end
				p73[v411] = v412
			end
			return p73
		end

		table56.Create = f157

		f157 = function()
			local t73 = {}
			local _ = next
			local KeyBlacklistList = table56.InfoLoggerData.KeyBlacklistList
			local v413 = nil
			while true do
				local condition38
				v413, condition38 = next(KeyBlacklistList, v413)
				if v413 == nil then
					break
				end
				if condition38 then
					t73[#t73 + 1] = v413
				end
			end
			return t73
		end

		table56.KeyBlacklists = f157

		f157 = function()
			local v414 = table56.InfoLoggerCycles[table56.InfoLoggerCycle]
			local KeyBlacklistList2 = table56.InfoLoggerData.KeyBlacklistList
			local MissingDataEntries = table56.InfoLoggerData.MissingDataEntries
			local table59 = {}
			local _ = next
			local v415 = nil
			while true do
				local table60
				v415, table60 = next(MissingDataEntries, v415)
				if v415 == nil then
					break
				end
				if KeyBlacklistList2[table60.Key] then
					table59[#table59 + 1] = v415
				end
			end
			local v416 = #table59 - -1
			while true do
				v416 = v416 + -1
				if not (1 <= v416) then
					break
				end
				local table61 = MissingDataEntries[table59[v416]]
				pcall(table61.Label.Destroy, table61.Label)
				table.remove(MissingDataEntries, table59[v416])
			end
			local v417 = 0
			local v418 = 0
			local _ = next
			local v419, InfoLoggerContainer, condition39
			while true do
				local table62
				v419, table62 = next(MissingDataEntries, v419)
				if v419 == nil then
					break
				end
				condition39 = table62.Type == v414
				local Label = table62.Label
				if condition39 then
					InfoLoggerContainer = table56.InfoLoggerContainer
				else
					InfoLoggerContainer = condition39
				end
				if not InfoLoggerContainer then
					InfoLoggerContainer = nil
				end
				Label.Parent = InfoLoggerContainer
				table62.Label.LayoutOrder = v419
				if condition39 then
					local TextBounds = table62.Label.TextBounds
					v417 = v417 + TextBounds.Y + 2
					if v418 < TextBounds.X then
						v418 = TextBounds.X
					end
				end
			end
			table56.InfoLoggerLabel.Text = string.format("Info Logger (%s)", v414)
			if not table56.InfoLoggerManualResize then
				table56.InfoLoggerFrame.Size = UDim2.new(
					0,
					math.clamp(v418 + 20, 210, 800),
					0,
					math.clamp(v417 + 22, 24, 180)
				)
			end
		end

		table56.RefreshInfoLogger = f157

		f157 = function(_, p75, key17, p76, p77, p78, p79)
			local InfoLoggerData = table56.InfoLoggerData
			local MissingDataEntries2 = InfoLoggerData.MissingDataEntries
			if InfoLoggerData.KeyBlacklistList[key17] then
				return
			end

			local function f171(...)
				local function f72()
					local stack4 = {}
					local _ = next
					local v420 = MissingDataEntries2
					local v421 = nil
					while true do
						local table63
						v421, table63 = next(v420, v421)
						if v421 == nil then
							break
						end
						if table63.Type == p75 then
							local _ = table.insert
							local t74 = { table63, v421 }
							table.insert(stack4, t74)
						end
					end
					return stack4
				end

				local table64 = f72()
				local table65 = table64[#table64]
				if 30 < #table64 and table65 then
					table65[1].Label:Destroy()
					table.remove(MissingDataEntries2, table65[2])
				end
				local condition40
				condition40 = typeof(key17) == "string" and tonumber(key17:sub(14, 40)) or nil
				local v422 = p76 and
					string.format("(%.2fm away) Key '%s' from '%s' is missing.", p77, key17, p76) or
					string.format("(%.2fm away) Key '%s' is missing.", p77, key17)
				if p79 then
					v422 = string.format("%s [%s]", v422, p79)
				end
				local table66 = table56
				local CreateLabel = table66.CreateLabel
				local t75 = {
					Text = v422,
					TextXAlignment = Enum.TextXAlignment.Left,
					Size = UDim2.new(1, 0, 0, 14),
					LayoutOrder = 1,
					TextSize = 12,
					Visible = true,
					ZIndex = 306,
					Parent = nil
				}
				local table67 = CreateLabel(table66, t75, true)
				if p78 then
					table67.Text = string.format("(%s) %s", p78, table67.Text)
				end
				local table68 = table56
				local AddToRegistry = table68.AddToRegistry
				local t76 = { TextColor3 = "FontColor" }
				AddToRegistry(table68, table67, t76, true)
				if condition40 then
					local v423 = condition40

					local function f172()
						local function f173()
							local GetProductInfo = game:GetService("MarketplaceService"):GetProductInfo(v423)
							if not GetProductInfo then
								return
							end
							table67.Text = string.format(
								"(%s) %s",
								GetProductInfo.Name,
								table67.Text
							)
						end

						pcall(f173)
					end

					task.spawn(f172)
				end
				local t77 = { Label = table67, Key = key17, Type = p75 }

				local function f174(table69)
					if table69.UserInputType == Enum.UserInputType.MouseButton1 then
						setclipboard(key17)
						table56:Notify(string.format("key '%s' copied", key17))
					end
					if table69.UserInputType == Enum.UserInputType.MouseButton2 then
						InfoLoggerData.KeyBlacklistList[key17] = true
						InfoLoggerData.KeyBlacklistHistory[#InfoLoggerData.KeyBlacklistHistory + 1] = key17
						table56:RefreshInfoLogger()
						if t63 and t63.BlacklistedKeys then
							t63.BlacklistedKeys:SetValues(table56:KeyBlacklists())
						end
						table56:Notify(string.format("key '%s' blacklisted", key17))
					end
				end

				table67.InputBegan:Connect(f174)
				table.insert(MissingDataEntries2, 1, t77)
				table56:RefreshInfoLogger()
			end

			table.insert(v400, 1, f171)
		end

		table56.AddMissEntry = f157

		f157 = function(_, p80)
			p80.TextStrokeTransparency = 1
		end

		table56.ApplyTextStroke = f157

		f157 = function(_, table70, p81)
			local table71 = table56
			local Create2 = table71.Create
			local t78 = {
				BackgroundTransparency = 1,
				FontFace = table56.Font,
				TextColor3 = table56.FontColor,
				TextSize = 16,
				TextStrokeTransparency = 0
			}
			local v424 = Create2(table71, "TextLabel", t78)
			table56:ApplyTextStroke(v424)
			local table72 = table56
			local AddToRegistry2 = table72.AddToRegistry
			local t79 = { TextColor3 = "FontColor" }
			AddToRegistry2(table72, v424, t79, p81)
			if table70.TextSize then
				table70.TextSize = table70.TextSize + 1
			end
			return (table56:Create(v424, table70))
		end

		table56.CreateLabel = f157

		f157 = function(_, object22, object23, condition41)
			if not object23 then
				object23 = object22
			end
			object22.Active = true
			local v425 = Instance.new("Frame")
			v425.BackgroundColor3 = object23.BackgroundColor3
			v425.BackgroundTransparency = 0.25
			v425.BorderSizePixel = 0
			v425.ZIndex = 9999
			v425.Visible = false
			v425.Active = false
			v425.Parent = v391
			local FindFirstChildOfClass2 = object23:FindFirstChildOfClass("UIStroke")
			if FindFirstChildOfClass2 then
				local v426 = Instance.new("UIStroke")
				v426.Color = FindFirstChildOfClass2.Color
				v426.Thickness = FindFirstChildOfClass2.Thickness
				v426.ApplyStrokeMode = FindFirstChildOfClass2.ApplyStrokeMode
				v426.Transparency = 0.2
				v426.Parent = v425
			end
			local FindFirstChildOfClass3 = object23:FindFirstChildOfClass("UIGradient")
			local v427
			if FindFirstChildOfClass3 then
				v427 = Instance.new("UIGradient")
				v427.Transparency = FindFirstChildOfClass3.Transparency
				v427.Rotation = FindFirstChildOfClass3.Rotation
				v427.Color = FindFirstChildOfClass3.Color
				v427.Parent = v425
			else
				v427 = object23
			end
			local v428 = object23
			local v429 = v427
			if condition41 then
				local v430 = Instance.new("Frame")
				v430.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
				v430.BorderSizePixel = 0
				v430.Size = UDim2.new(1, 0, 0, condition41)
				v430.ZIndex = 10000
				v430.Parent = v425
				local v431 = Instance.new("Frame")
				v431.BackgroundColor3 = table56.AccentColor
				v431.BorderSizePixel = 0
				v431.Size = UDim2.new(0, 3, 1, 0)
				v431.ZIndex = 10001
				v431.Parent = v430
				v428 = object23
				v429 = v430
			end
			v429 = nil

			local function f175(table73)
				if table73.UserInputType ~= Enum.UserInputType.MouseButton1 then
					return
				end
				local v432 = nil
				if condition41 then
					v432 = nil
					if condition41 < table73.Position.Y - object22.AbsolutePosition.Y then
						return
					end
				end
				local AbsolutePosition = v428.AbsolutePosition
				local AbsoluteSize = v428.AbsoluteSize
				local Visible = v428.Visible
				v432 = UDim2.fromOffset(AbsoluteSize.X, AbsoluteSize.Y)
				v425.Size = v432
				v432 = UDim2.fromOffset(AbsolutePosition.X, AbsolutePosition.Y)
				v425.Position = v432
				v425.Visible = true
				v428.Visible = false
				v432 = Vector2.new(table73.Position.X, table73.Position.Y)
				v429 = v432

				v432 = function()
					local v433 = GetMouse.X
					local v434 = v429.X
					local v435 = GetMouse.Y
					local v436 = v429.Y
					v425.Position = UDim2.fromOffset(
						AbsolutePosition.X + (v433 - v434),
						AbsolutePosition.Y + (v435 - v436)
					)
				end

				v394 = v432
				v432 = nil

				local function f176()
					if table73.UserInputState == Enum.UserInputState.End then
						v432:Disconnect()
						v394 = nil
						v425.Visible = false
						local Offset = v425.Position.X.Offset
						local Offset2 = v425.Position.Y.Offset
						local AnchorPoint = v428.AnchorPoint
						local AbsoluteSize2 = v428.AbsoluteSize
						local Parent = v428.Parent
						Parent = Parent and Parent.AbsolutePosition or Vector2.zero
						v428.Position = UDim2.fromOffset(
							Offset - Parent.X + AnchorPoint.X * AbsoluteSize2.X,
							Offset2 - Parent.Y + AnchorPoint.Y * AbsoluteSize2.Y
						)
						v428.Visible = Visible
					end
				end

				v432 = table73.Changed:Connect(f176)
			end

			object22.InputBegan:Connect(f175)
		end

		table56.MakeDraggable = f157
		local t80 = {}
		f157 = nil
		local v437 = "LarpantirX_dialog_acked.json"

		local function f177()
			if f157 then
				return f157
			end
			f157 = {}
			if isfile and readfile and isfile(v437) then
				local function f178()
					return (game:GetService("HttpService"):JSONDecode(readfile(v437)))
				end

				local v438, v439
				v439, v438 = pcall(f178)
				if v439 and type(v438) == "table" then
					f157 = v438
				end
			end
			return f157
		end

		local function f179()
			if not writefile then
				return
			end

			local function f180()
				local writefile2 = writefile
				local v440 = v437
				local httpService2 = game:GetService("HttpService")
				local JSONEncode2 = httpService2.JSONEncode
				local t81 = f157
				if not t81 then
					t81 = {}
				end
				writefile2(v440, JSONEncode2(httpService2, t81))
			end

			pcall(f180)
		end

		local function f181()
			if #t80 == 0 then
				return
			end
			local table74 = t80[1]
			if table74.shown then
				return
			end
			table74.shown = true
			table74.show()
		end

		function table56.Dialog(_, table75)
			if not table75 then
				table75 = {}
			end
			local v441 = table75.title
			if not v441 then
				v441 = "Notice"
			end
			local message = table75.message
			if not message then
				message = ""
			end
			local buttons = table75.buttons
			if not buttons then
				buttons = table.create(1)
				local t82 = { text = "OK", accent = true }
				buttons[1] = t82
			end
			local v442, v443
			if table75.dismissable == false then
				v443 = false
				v442 = table75
			else
				v443 = true
				v442 = table75
			end
			local t83 = { shown = false }
			local v444 = message
			local v445 = v441
			local v446 = buttons
			local v447 = v443

			function t83.show()
				local table76 = table56
				local Create3 = table76.Create
				local t84 = {
					BackgroundColor3 = Color3.new(0, 0, 0),
					BackgroundTransparency = 0.45,
					BorderSizePixel = 0,
					Size = UDim2.fromScale(1, 1),
					Text = "",
					AutoButtonColor = false,
					ZIndex = 200,
					Parent = table56.ScreenGui
				}
				local object24 = Create3(table76, "TextButton", t84)
				local v448, _
				_, v448 = table56:GetTextBounds(
					v444,
					table56.Font,
					14,
					Vector2.new(336, math.huge)
				)
				local v449 = 32 + v448 + 14 + 32 + 14
				local table77 = table56
				local Create4 = table77.Create
				local t85 = {
					BackgroundColor3 = table56.MainColor,
					BorderSizePixel = 0,
					Size = UDim2.fromOffset(360, v449),
					Position = UDim2.new(0.5, -180, 0.5, -v449 * 0.5),
					ZIndex = 201,
					Parent = table56.ScreenGui
				}
				local v450 = Create4(table77, "Frame", t85)
				local table78 = table56
				local Create5 = table78.Create
				local t86 = { CornerRadius = UDim.new(0, 4), Parent = v450 }
				Create5(table78, "UICorner", t86)
				local table79 = table56
				local Create6 = table79.Create
				local t87 = {
					Color = table56.OutlineColor,
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = v450
				}
				local v451 = Create6(table79, "UIStroke", t87)
				local table80 = table56
				local AddToRegistry3 = table80.AddToRegistry
				local t88 = { BackgroundColor3 = "MainColor" }
				AddToRegistry3(table80, v450, t88)
				local table81 = table56
				local AddToRegistry4 = table81.AddToRegistry
				local t89 = { Color = "OutlineColor" }
				AddToRegistry4(table81, v451, t89)
				local table82 = table56
				local CreateLabel2 = table82.CreateLabel
				local t90 = {
					Position = UDim2.fromOffset(12, 8),
					Size = UDim2.new(1, -24, 0, 22),
					TextSize = 15,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = table56.AccentColor,
					Text = v445,
					ZIndex = 202,
					Parent = v450
				}
				local v452 = CreateLabel2(table82, t90)
				local table83 = table56
				local AddToRegistry5 = table83.AddToRegistry
				local t91 = { TextColor3 = "AccentColor" }
				AddToRegistry5(table83, v452, t91, true)
				local table84 = table56
				local Create7 = table84.Create
				local t92 = {
					BackgroundColor3 = table56.OutlineColor,
					BorderSizePixel = 0,
					Size = UDim2.new(1, -16, 0, 1),
					Position = UDim2.fromOffset(8, 30),
					ZIndex = 202,
					Parent = v450
				}
				local v453 = Create7(table84, "Frame", t92)
				local table85 = table56
				local AddToRegistry6 = table85.AddToRegistry
				local t93 = { BackgroundColor3 = "OutlineColor" }
				AddToRegistry6(table85, v453, t93)
				local table86 = table56
				local CreateLabel3 = table86.CreateLabel
				local t94 = {
					Position = UDim2.fromOffset(12, 36),
					Size = UDim2.new(1, -24, 0, v448),
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextWrapped = true,
					TextColor3 = table56.FontColor,
					Text = v444,
					ZIndex = 202,
					Parent = v450
				}
				local v454 = CreateLabel3(table86, t94)
				local table87 = table56
				local AddToRegistry7 = table87.AddToRegistry
				local t95 = { TextColor3 = "FontColor" }
				AddToRegistry7(table87, v454, t95)
				local table88 = table56
				local Create8 = table88.Create
				local t96 = {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, -24, 0, 32),
					Position = UDim2.fromOffset(12, 36 + v448 + 8),
					ZIndex = 202,
					Parent = v450
				}
				local v455 = Create8(table88, "Frame", t96)
				local table89 = table56
				local Create9 = table89.Create
				local t97 = {
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Right,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 8),
					Parent = v455
				}
				Create9(table89, "UIListLayout", t97)

				local function f182()
					if object24 then
						object24:Destroy()
					end
					if v450 then
						v450:Destroy()
					end
					table.remove(t80, 1)
					f181()
				end

				for key18, table90 in ipairs(v446) do
					local table91 = table56
					local Create10 = table91.Create
					local t98 = {}
					local v456 = table90.accent and table56.AccentColor or table56.MainColor
					t98.BackgroundColor3 = v456
					t98.BorderSizePixel = 0
					t98.Size = UDim2.fromOffset(86, 26)
					t98.AutoButtonColor = false
					t98.Text = ""
					t98.ZIndex = 203
					t98.LayoutOrder = key18
					t98.Parent = v455
					local object25 = Create10(table91, "TextButton", t98)
					local table92 = table56
					local Create11 = table92.Create
					local t99 = { CornerRadius = UDim.new(0, 3), Parent = object25 }
					Create11(table92, "UICorner", t99)
					local table93 = table56
					local Create12 = table93.Create
					local t100 = {
						Color = table56.OutlineColor,
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = object25
					}
					local v457 = Create12(table93, "UIStroke", t100)
					if table90.accent then
						local table94 = table56
						local AddToRegistry8 = table94.AddToRegistry
						local t101 = { BackgroundColor3 = "AccentColor" }
						AddToRegistry8(table94, object25, t101)
					else
						local table95 = table56
						local AddToRegistry9 = table95.AddToRegistry
						local t102 = { BackgroundColor3 = "MainColor" }
						AddToRegistry9(table95, object25, t102)
					end
					local table96 = table56
					local AddToRegistry10 = table96.AddToRegistry
					local t103 = { Color = "OutlineColor" }
					AddToRegistry10(table96, v457, t103)
					local table97 = table56
					local CreateLabel4 = table97.CreateLabel
					local t104 = { Size = UDim2.fromScale(1, 1), TextSize = 14 }
					local v458 = table90.text
					if not v458 then
						v458 = "OK"
					end
					t104.Text = v458
					local v459 = table90.accent and table56.MainColor or table56.FontColor
					t104.TextColor3 = v459
					t104.ZIndex = 204
					t104.Parent = object25
					local v460 = CreateLabel4(table97, t104)
					if table90.accent then
						local table98 = table56
						local AddToRegistry11 = table98.AddToRegistry
						local t105 = { TextColor3 = "MainColor" }
						AddToRegistry11(table98, v460, t105)
					else
						local table99 = table56
						local AddToRegistry12 = table99.AddToRegistry
						local t106 = { TextColor3 = "FontColor" }
						AddToRegistry12(table99, v460, t106)
					end
					local v461 = table90

					local function f183()
						table56:PlayClickSound()
						local onClick = v461.onClick
						f182()
						if onClick then
							pcall(onClick)
						end
					end

					object25.MouseButton1Click:Connect(f183)
				end
				if v447 then
					local function f184()
						f182()
						if v442.onDismiss then
							pcall(v442.onDismiss)
						end
					end

					object24.MouseButton1Click:Connect(f184)
				end
				table56:PlayNotifSound()
			end

			table.insert(t80, t83)
			if #t80 == 1 then
				f181()
			end
		end

		function table56.Confirm(_, p82)
			if not p82 then
				p82 = {}
			end
			local t107 = table56
			local Dialog = t107.Dialog
			local t108 = {}
			local v462 = p82.title
			if not v462 then
				v462 = "Confirm"
			end
			t108.title = v462
			local message2 = p82.message
			if not message2 then
				message2 = "Are you sure?"
			end
			t108.message = message2
			t108.dismissable = false
			local v463 = table.create(2)
			local t109 = {}
			local v464 = p82.cancelText
			if not v464 then
				v464 = "Cancel"
			end
			t109.text = v464
			t109.accent = false
			t109.onClick = p82.onCancel
			local t110 = {}
			local v465 = p82.confirmText
			if not v465 then
				v465 = "Yes"
			end
			t110.text = v465
			t110.accent = true
			t110.onClick = p82.onConfirm
			v463[1] = t109
			v463[2] = t110
			t108.buttons = v463
			Dialog(t107, t108)
		end

		function table56.Note(_, p83)
			if not p83 then
				p83 = {}
			end
			local t111 = table56
			local Dialog2 = t111.Dialog
			local t112 = {}
			local v466 = p83.title
			if not v466 then
				v466 = "Note"
			end
			t112.title = v466
			local message3 = p83.message
			if not message3 then
				message3 = ""
			end
			t112.message = message3
			local v467 = table.create(1)
			local t113 = {}
			local v468 = p83.dismissText
			if not v468 then
				v468 = "OK"
			end
			t113.text = v468
			t113.accent = true
			t113.onClick = p83.onDismiss
			v467[1] = t113
			t112.buttons = v467
			Dialog2(t111, t112)
		end

		function table56.ConfirmOnce(_, p84, condition42)
			local t114 = f177()
			if t114[p84] then
				if condition42 then
					local onConfirm = condition42.onConfirm
					if onConfirm then
						onConfirm(condition42.onConfirm)
					end
				end
				return
			end
			if not condition42 then
				condition42 = {}
			end
			local onConfirm2 = condition42.onConfirm
			local t115 = table56
			local Confirm = t115.Confirm
			local t116 = {
				title = condition42.title,
				message = condition42.message,
				confirmText = condition42.confirmText,
				cancelText = condition42.cancelText,
				danger = condition42.danger
			}

			function t116.onConfirm()
				t114[p84] = true
				f179()
				if onConfirm2 then
					pcall(onConfirm2)
				end
			end

			t116.onCancel = condition42.onCancel
			Confirm(t115, t116)
		end

		function table56:AddToolTip(p85, object26)
			local GetTextBounds = table56:GetTextBounds(p85, table56.Font, 15)
			local v469 = math.min(GetTextBounds, 300)
			local t117 = table56
			local GetTextBounds2 = t117.GetTextBounds
			local Font2 = table56.Font
			local f73 = Vector2.new
			local v470 = v469
			local v471, _
			_, v471 = GetTextBounds2(t117, p85, Font2, 15, f73(v470, math.huge))
			local t118 = table56
			local Create13 = t118.Create
			f73 = {}
			v470 = table56.MainColor
			f73.BackgroundColor3 = v470
			f73.BorderSizePixel = 0
			v470 = UDim2.fromOffset(v469 + 14, v471 + 10)
			f73.Size = v470
			f73.ZIndex = 100
			v470 = table56.ScreenGui
			f73.Parent = v470
			f73.Visible = false
			local t119 = Create13(t118, "Frame", f73)
			local t120 = table56
			local Create14 = t120.Create
			f73 = "UICorner"
			v470 = {}
			v470.CornerRadius = UDim.new(0, 2)
			v470.Parent = t119
			Create14(t120, f73, v470)
			local t121 = table56
			local Create15 = t121.Create
			f73 = "UIStroke"
			v470 = {}
			v470.Color = table56.OutlineColor
			v470.Thickness = 1
			v470.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			v470.Parent = t119
			local v472 = Create15(t121, f73, v470)
			local t122 = table56
			f73 = t122
			local CreateLabel5 = t122.CreateLabel
			v470 = {}
			v470.Position = UDim2.fromOffset(6, 4)
			v470.Size = UDim2.fromOffset(v469, v471)
			v470.TextSize = 14
			v470.Text = p85
			v470.TextColor3 = table56.FontColor
			v470.TextXAlignment = Enum.TextXAlignment.Left
			v470.TextWrapped = true
			v470.ZIndex = t119.ZIndex + 1
			v470.Parent = t119
			local v473 = CreateLabel5(f73, v470)
			f73 = table56
			v470 = f73
			f73 = f73.AddToRegistry
			local t123 = { BackgroundColor3 = "MainColor" }
			f73(v470, t119, t123)
			f73 = table56
			v470 = f73
			f73 = f73.AddToRegistry
			local t124 = { Color = "OutlineColor" }
			f73(v470, v472, t124)
			f73 = table56
			v470 = f73
			f73 = f73.AddToRegistry
			local t125 = { TextColor3 = "FontColor" }
			f73(v470, v473, t125)
			f73 = #t67 + 1
			t67[f73] = t119
			f73 = false
			v470 = nil

			local function f185()
				if table56:MouseIsOverOpenedFrame() then
					return
				end
				f73 = true
				t119.Position = UDim2.fromOffset(GetMouse.X + 15, GetMouse.Y + 12)
				t119.Visible = true

				local function f186()
					t119.Position = UDim2.fromOffset(GetMouse.X + 15, GetMouse.Y + 12)
				end

				v394 = f186
			end

			object26.MouseEnter:Connect(f185)

			local function f187()
				f73 = false
				t119.Visible = false
				if v470 then
					v470:Disconnect()
					v470 = nil
				end
				v394 = nil
			end

			object26.MouseLeave:Connect(f187)
		end

		function table56.OnHighlight(_, object27, p86, p87, p88)
			local v474 = TweenInfo.new(
				0.12,
				Enum.EasingStyle.Quad,
				Enum.EasingDirection.Out
			)

			local function f188()
				local t126 = table56.RegistryMap[p86]
				local t127 = {}
				local _ = next
				local v475 = p87
				local key19 = nil
				while true do
					local key20
					key19, key20 = next(v475, key19)
					if key19 == nil then
						break
					end
					local v476 = table56[key20]
					if not v476 then
						v476 = key20
					end
					t127[key19] = v476
					if t126 and t126.Properties[key19] then
						t126.Properties[key19] = key20
					end
				end
				tweenService:Create(p86, v474, t127):Play()
			end

			object27.MouseEnter:Connect(f188)

			local function f189()
				local t128 = table56.RegistryMap[p86]
				local t129 = {}
				local _ = next
				local v477 = p88
				local key21 = nil
				while true do
					local key22
					key21, key22 = next(v477, key21)
					if key21 == nil then
						break
					end
					local v478 = table56[key22]
					if not v478 then
						v478 = key22
					end
					t129[key21] = v478
					if t128 and t128.Properties[key21] then
						t128.Properties[key21] = key22
					end
				end
				tweenService:Create(p86, v474, t129):Play()
			end

			object27.MouseLeave:Connect(f189)
		end

		function table56.MouseIsOverOpenedFrame()
			local v479 = GetMouse.X
			local v480 = GetMouse.Y
			local _ = next
			local OpenedFrames = table56.OpenedFrames
			local t130 = nil
			while true do
				local _
				t130, _ = next(OpenedFrames, t130)
				if t130 == nil then
					break
				end
				local AbsolutePosition2 = t130.AbsolutePosition
				local AbsoluteSize3 = t130.AbsoluteSize
				if AbsolutePosition2.X <= v479 and
					v479 <= AbsolutePosition2.X + AbsoluteSize3.X and
					(AbsolutePosition2.Y <= v480 and
						v480 <= AbsolutePosition2.Y + AbsoluteSize3.Y) then
					return true
				end
			end
		end

		function table56:IsMouseOverFrame(p89)
			local AbsolutePosition3 = p89.AbsolutePosition
			local AbsoluteSize4 = p89.AbsoluteSize
			local v481 = GetMouse.X
			local v482 = GetMouse.Y
			if AbsolutePosition3.X <= v481 and v481 <= AbsolutePosition3.X + AbsoluteSize4.X and
				(AbsolutePosition3.Y <= v482 and
					v482 <= AbsolutePosition3.Y + AbsoluteSize4.Y) then
				return true
			end
		end

		function table56.UpdateDependencyBoxes()
			local _ = next
			local DependencyBoxes = table56.DependencyBoxes
			local v483 = nil
			while true do
				local object28
				v483, object28 = next(DependencyBoxes, v483)
				if v483 == nil then
					break
				end
				object28:Update()
			end

			local function f190()
				local _ = next
				local DependencyBoxes2 = table56.DependencyBoxes
				local v484 = nil
				while true do
					local object29
					v484, object29 = next(DependencyBoxes2, v484)
					if v484 == nil then
						break
					end
					object29:Resize()
				end
			end

			task.defer(f190)
		end

		function table56.SnapDependencyBoxes()
			local _ = next
			local DependencyBoxes3 = table56.DependencyBoxes
			local v485 = nil
			while true do
				local object30
				v485, object30 = next(DependencyBoxes3, v485)
				if v485 == nil then
					break
				end
				if object30.ForceSnap then
					object30:ForceSnap()
				end
			end
		end

		function table56:MapValue(p90, p91, p92, p93, p94)
			return (1 - (p90 - p91) / (p92 - p91)) * p93 + (p90 - p91) / (p92 - p91) * p94
		end

		local t131 = {}

		function table56:GetTextBounds(p95, object31, p96, condition43)
			if typeof(object31) == "Font" then
				local match3 = object31.Family:match("([^/]+)%.json$")

				local function f191()
					return Enum.Font[match3]
				end

				local v486
				object31, v486 = pcall(f191)
				object31 = object31 and v486 or Enum.Font.Gotham
			end
			local text2 = tostring(object31)
			local v487
			if condition43 then
				v487 = condition43.X
			else
				v487 = condition43
			end
			if not v487 then
				v487 = 1920
			end
			local key23 = p95 .. "|" .. text2 .. "|" .. p96 .. "|" .. v487
			if t131[key23] then
				return t131[key23][1], t131[key23][2]
			end
			local t132 = textService
			local GetTextSize = t132.GetTextSize
			if not condition43 then
				condition43 = Vector2.new(1920, 1080)
			end
			local t133 = GetTextSize(t132, p95, p96, object31, condition43)
			local v488 = table.create(2)
			local v489 = t133.X
			local v490 = t133.Y
			v488[1] = v489
			v488[2] = v490
			t131[key23] = v488
			return t133.X, t133.Y
		end

		function table56:GetDarkerColor(p97)
			if not p97 then
				return (Color3.new(0, 0, 0))
			end
			local v491, v492, v493
			v493, v492, v491 = Color3.toHSV(p97)
			return (Color3.fromHSV(v493, v492, v491 / 1.5))
		end

		table56.AccentColorDark = table56:GetDarkerColor(table56.AccentColor)

		function table56:AddToRegistry(p98, p99, condition44)
			local v494 = #table56.Registry + 1
			local t134 = { Instance = p98, Properties = p99, RegistryIdx = v494 }
			table56.Registry[v494] = t134
			table56.RegistryMap[p98] = t134
			if condition44 then
				local v495 = #table56.HudRegistry + 1
				t134.HudRegistryIdx = v495
				table56.HudRegistry[v495] = t134
			end
		end

		function table56:RemoveFromRegistry(key24)
			local t135 = table56.RegistryMap[key24]
			if not t135 then
				return
			end
			if t135.RegistryIdx then
				table56.Registry[t135.RegistryIdx] = nil
			end
			if t135.HudRegistryIdx then
				table56.HudRegistry[t135.HudRegistryIdx] = nil
			end
			table56.RegistryMap[key24] = nil
		end

		function table56.UpdateColorsUsingRegistry()
			local Registry = table56.Registry
			local v496 = 0
			local _ = next
			local v497 = nil
			while true do
				local condition45
				v497, condition45 = next(Registry, v497)
				if v497 == nil then
					break
				end
				if condition45 then
					local _ = next
					local Properties = condition45.Properties
					local v498 = nil
					while true do
						local f74
						v498, f74 = next(Properties, v498)
						if v498 == nil then
							break
						end
						if type(f74) == "string" then
							condition45.Instance[v498] = table56[f74]
						elseif type(f74) == "function" then
							condition45.Instance[v498] = f74()
						end
					end
				else
					v496 = v496 + 1
				end
			end
			local v499 = #Registry
			if 0 < v496 and v499 * 0.1 <= v496 then
				local v500 = 0
				local t136 = {}
				while true do
					v500 = v500 + 1
					if not (v500 <= v499) then
						break
					end
					local condition46 = Registry[v500]
					if condition46 then
						t136[#t136 + 1] = condition46
						condition46.RegistryIdx = #t136
					end
				end
				table56.Registry = t136
			end
		end

		function table56:GiveSignal(p100)
			table.insert(table56.Signals, p100)
		end

		function table56.Unload()
			local v501 = #table56.Signals - -1
			while true do
				v501 = v501 + -1
				if not (1 <= v501) then
					break
				end
				table.remove(table56.Signals, v501):Disconnect()
			end
			if table56.OnUnload then
				table56.OnUnload()
			end
			v391:Destroy()
		end

		function table56.OnUnload(_, p101)
			table56.OnUnload = p101
		end

		function table56:SetRiskColorsEnabled(p102)
			p102 = p102 and true or false
			table56.ShowRiskColors = p102
			local _RiskToggles = table56._RiskToggles
			if not _RiskToggles then
				return
			end
			local _ = next
			local v502 = nil
			while true do
				local t137
				v502, t137 = next(_RiskToggles, v502)
				if v502 == nil then
					break
				end
				if t137 and t137.ApplyRiskColor then
					pcall(t137.ApplyRiskColor)
				end
			end
		end

		local function f192()
			local function f193(key25)
				if table56.RegistryMap[key25] then
					table56:RemoveFromRegistry(key25)
				end
			end

			table56:GiveSignal(v391.DescendantRemoving:Connect(f193))
		end

		task.defer(f192)
		local t138 = {}
		local t139 = {}

		function t139.AddColorPicker(p103, condition47, p104)
			local TextLabel = p103.TextLabel
			assert(p104.Default, "AddColorPicker: Missing default value.")
			local object32 = { Value = p104.Default }
			local Transparency = p104.Transparency
			if not Transparency then
				Transparency = 0
			end
			object32.Transparency = Transparency
			object32.Type = "ColorPicker"
			local v503
			v503 = type(p104.Title) == "string" and p104.Title or "Color picker"
			object32.Title = v503
			local v504 = p104.Callback
			if not v504 then
				v504 = function()
				end
			end
			object32.Callback = v504
			local Rainbow = p104.Rainbow
			if not Rainbow then
				Rainbow = false
			end
			object32.Rainbow = Rainbow

			function object32:SetHSVFromRGB(p105)
				local v505, v506, v507
				v507, v506, v505 = Color3.toHSV(p105)
				object32.Hue = v507
				object32.Sat = v506
				object32.Vib = v505
			end

			object32:SetHSVFromRGB(object32.Value)
			local t140 = table56
			local Create16 = t140.Create
			local t141 = {
				BackgroundColor3 = object32.Value,
				BorderSizePixel = 0,
				Size = UDim2.new(0, 24, 0, 14),
				ZIndex = 6,
				Parent = TextLabel
			}
			local object33 = Create16(t140, "Frame", t141)
			local t142 = table56
			local Create17 = t142.Create
			local t143 = { CornerRadius = UDim.new(0, 2), Parent = object33 }
			Create17(t142, "UICorner", t143)
			local t144 = table56
			local Create18 = t144.Create
			local t145 = {
				BorderSizePixel = 0,
				Size = UDim2.new(0, 27, 0, 13),
				ZIndex = 5,
				Image = "http://www.roblox.com/asset/?id=12977615774",
				Visible = not not p104.Transparency,
				Parent = object33
			}
			Create18(t144, "ImageLabel", t145)
			local t146 = table56
			local Create19 = t146.Create
			local t147 = {
				BackgroundColor3 = table56.MainColor,
				BorderSizePixel = 0,
				Position = UDim2.fromOffset(
					object33.AbsolutePosition.X,
					object33.AbsolutePosition.Y + 18
				)
			}
			local fromOffset = UDim2.fromOffset
			local v508 = p104.Transparency and 289 or 271
			t147.Size = fromOffset(230, v508)
			t147.Visible = false
			t147.ZIndex = 15
			t147.Parent = v391
			local v509 = Create19(t146, "Frame", t147)
			local t148 = table56
			local Create20 = t148.Create
			local t149 = {
				Color = table56.OutlineColor,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = v509
			}
			local v510 = Create20(t148, "UIStroke", t149)
			local t150 = table56
			local AddToRegistry13 = t150.AddToRegistry
			local t151 = { BackgroundColor3 = "MainColor" }
			AddToRegistry13(t150, v509, t151)
			local t152 = table56
			local AddToRegistry14 = t152.AddToRegistry
			local t153 = { Color = "OutlineColor" }
			AddToRegistry14(t152, v510, t153)
			table56:AddGradient(v509)

			local function f194()
				if not v509.Visible then
					return
				end
				v509.Position = UDim2.fromOffset(
					object33.AbsolutePosition.X,
					object33.AbsolutePosition.Y + 18
				)
			end

			table56:GiveSignal(object33:GetPropertyChangedSignal("AbsolutePosition"):Connect(f194))
			local t154 = table56
			local Create21 = t154.Create
			local t155 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 16,
				Parent = v509
			}
			local v511 = Create21(t154, "Frame", t155)
			local t156 = table56
			local Create22 = t156.Create
			local t157 = {
				BackgroundColor3 = table56.BackgroundColor,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 4, 0, 25),
				Size = UDim2.new(0, 200, 0, 200),
				ZIndex = 17,
				Parent = v511
			}
			local v512 = Create22(t156, "Frame", t157)
			local t158 = table56
			local Create23 = t158.Create
			local t159 = {
				Color = table56.OutlineColor,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = v512
			}
			Create23(t158, "UIStroke", t159)
			local t160 = table56
			local Create24 = t160.Create
			local t161 = {
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 18,
				Image = "rbxassetid://4155801252",
				Parent = v512
			}
			local object34 = Create24(t160, "ImageLabel", t161)
			local t162 = table56
			local Create25 = t162.Create
			local t163 = {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Size = UDim2.new(0, 6, 0, 6),
				BackgroundTransparency = 1,
				Image = "http://www.roblox.com/asset/?id=9619665977",
				ImageColor3 = Color3.new(0, 0, 0),
				ZIndex = 19,
				Parent = object34
			}
			local t164 = Create25(t162, "ImageLabel", t163)
			local t165 = table56
			local Create26 = t165.Create
			local t166 = {
				Size = UDim2.new(
					0,
					t164.Size.X.Offset - 2,
					0,
					t164.Size.Y.Offset - 2
				),
				Position = UDim2.new(0, 1, 0, 1),
				BackgroundTransparency = 1,
				Image = "http://www.roblox.com/asset/?id=9619665977",
				ZIndex = 20,
				Parent = t164
			}
			Create26(t165, "ImageLabel", t166)
			local t167 = table56
			local Create27 = t167.Create
			local t168 = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				Position = UDim2.new(0, 208, 0, 25),
				Size = UDim2.new(0, 15, 0, 200),
				ZIndex = 17,
				Parent = v511
			}
			local object35 = Create27(t167, "Frame", t168)
			local t169 = table56
			local Create28 = t169.Create
			local t170 = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				AnchorPoint = Vector2.new(0, 0.5),
				BorderColor3 = Color3.new(0, 0, 0),
				Size = UDim2.new(1, 0, 0, 1),
				ZIndex = 18,
				Parent = object35
			}
			local v513 = Create28(t169, "Frame", t170)
			local t171 = table56
			local Create29 = t171.Create
			local t172 = {
				BackgroundColor3 = table56.MainColor,
				BorderSizePixel = 0,
				Position = UDim2.fromOffset(4, 228),
				Size = UDim2.new(0.5, -6, 0, 20),
				ZIndex = 18,
				Parent = v511
			}
			local object36 = Create29(t171, "Frame", t172)
			local t173 = table56
			local Create30 = t173.Create
			local t174 = {
				Color = table56.OutlineColor,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = object36
			}
			Create30(t173, "UIStroke", t174)
			local t175 = table56
			local Create31 = t175.Create
			local t176 = {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 5, 0, 0),
				Size = UDim2.new(1, -5, 1, 0),
				FontFace = table56.Font,
				PlaceholderColor3 = Color3.fromRGB(190, 190, 190),
				PlaceholderText = "Hex color",
				Text = "#FFFFFF",
				TextColor3 = table56.FontColor,
				TextSize = 14,
				TextStrokeTransparency = 0,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 20,
				Parent = object36
			}
			local object37 = Create31(t175, "TextBox", t176)
			table56:ApplyTextStroke(object37)
			local t177 = table56
			local Create32 = t177.Create
			local Clone = object36:Clone()
			local t178 = {
				Position = UDim2.new(0.5, 2, 0, 228),
				Size = UDim2.new(0.5, -6, 0, 20),
				Parent = v511
			}
			local object38 = Create32(t177, Clone, t178)
			local t179 = table56
			local Create33 = t179.Create
			local textBox = object38:FindFirstChild("TextBox")
			local t180 = {
				Text = "255, 255, 255",
				PlaceholderText = "RGB color",
				TextColor3 = table56.FontColor
			}
			local object39 = Create33(t179, textBox, t180)
			local v514, v515
			if p104.Transparency then
				local t181 = table56
				local Create34 = t181.Create
				local t182 = {
					BackgroundColor3 = object32.Value,
					BorderSizePixel = 0,
					Position = UDim2.fromOffset(4, 251),
					Size = UDim2.new(1, -8, 0, 15),
					ZIndex = 19,
					Parent = v511
				}
				v514 = Create34(t181, "Frame", t182)
				local t183 = table56
				local Create35 = t183.Create
				local t184 = {
					Color = table56.OutlineColor,
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = v514
				}
				Create35(t183, "UIStroke", t184)
				table56:AddToRegistry(v514, {})
				local t185 = table56
				local Create36 = t185.Create
				local t186 = {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 1, 0),
					Image = "http://www.roblox.com/asset/?id=12978095818",
					ZIndex = 20,
					Parent = v514
				}
				Create36(t185, "ImageLabel", t186)
				local t187 = table56
				local Create37 = t187.Create
				local t188 = {
					BackgroundColor3 = Color3.new(1, 1, 1),
					AnchorPoint = Vector2.new(0.5, 0),
					BorderColor3 = Color3.new(0, 0, 0),
					Size = UDim2.new(0, 1, 1, 0),
					ZIndex = 21,
					Parent = v514
				}
				v515 = Create37(t187, "Frame", t188)
			end
			local t189 = table56
			local Create38 = t189.Create
			local t190 = { BackgroundColor3 = table56.MainColor, BorderSizePixel = 0 }
			local fromOffset2 = UDim2.fromOffset
			local v516 = p104.Transparency and 269 or 251
			t190.Position = fromOffset2(4, v516)
			t190.Size = UDim2.new(1, -8, 0, 15)
			t190.ZIndex = 18
			t190.Parent = v511
			local object40 = Create38(t189, "Frame", t190)
			local t191 = table56
			local AddToRegistry15 = t191.AddToRegistry
			local t192 = { BackgroundColor3 = "MainColor" }
			AddToRegistry15(t191, object40, t192)
			local t193 = table56
			local CreateLabel6 = t193.CreateLabel
			local t194 = {
				Size = UDim2.new(1, 0, 1, 0),
				TextSize = 12,
				Text = "Rainbow: OFF",
				ZIndex = 20,
				Parent = object40
			}
			local v517 = CreateLabel6(t193, t194)

			local function f195(p106)
				if p106.UserInputType ~= Enum.UserInputType.MouseButton1 then
					return
				end
				table56:PlayClickSound()
				object32.Rainbow = not object32.Rainbow
				object32:Display()
			end

			object40.InputBegan:Connect(f195)
			local t195 = table56
			local OnHighlight = t195.OnHighlight
			local t196 = { BackgroundColor3 = "AccentColor" }
			local t197 = { BackgroundColor3 = "MainColor" }
			OnHighlight(t195, object40, object40, t196, t197)
			local t198 = table56
			local CreateLabel7 = t198.CreateLabel
			local t199 = {
				Size = UDim2.new(1, 0, 0, 14),
				Position = UDim2.fromOffset(5, 5),
				TextXAlignment = Enum.TextXAlignment.Left,
				TextSize = 14,
				Text = object32.Title,
				TextWrapped = false,
				ZIndex = 16,
				Parent = v511
			}
			CreateLabel7(t198, t199)
			local object41 = {
				Options = {}
			}
			local t200 = table56
			local Create39 = t200.Create
			local t201 = {
				BackgroundColor3 = table56.BackgroundColor,
				BorderSizePixel = 0,
				ZIndex = 14,
				Visible = false,
				Parent = v391
			}
			object41.Container = Create39(t200, "Frame", t201)
			local t202 = table56
			local Create40 = t202.Create
			local t203 = {
				Color = table56.OutlineColor,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = object41.Container
			}
			Create40(t202, "UIStroke", t203)
			object41.Inner = object41.Container
			table56:AddGradient(object41.Container)
			t66[#t66 + 1] = object41
			local t204 = table56
			local Create41 = t204.Create
			local t205 = {
				Name = "Layout",
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = object41.Inner
			}
			Create41(t204, "UIListLayout", t205)
			local t206 = table56
			local Create42 = t206.Create
			local t207 = { Name = "Padding", PaddingLeft = UDim.new(0, 4), Parent = object41.Inner }
			Create42(t206, "UIPadding", t207)

			local function f196()
				if not object41.Container.Visible then
					return
				end
				object41.Container.Position = UDim2.fromOffset(
					object33.AbsolutePosition.X + object33.AbsoluteSize.X + 4,
					object33.AbsolutePosition.Y + 1
				)
			end

			local function f197()
				local v518 = 60
				local _ = next
				local v519, v520
				v520, v519 = object41.Inner:GetChildren()
				while true do
					local object42
					v519, object42 = next(v520, v519)
					if v519 == nil then
						break
					end
					if object42:IsA("TextLabel") then
						v518 = math.max(v518, object42.TextBounds.X)
					end
				end
				object41.Container.Size = UDim2.fromOffset(
					v518 + 8,
					object41.Inner.Layout.AbsoluteContentSize.Y + 4
				)
			end

			object33:GetPropertyChangedSignal("AbsolutePosition"):Connect(f196)
			object41.Inner.Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(f197)
			task.spawn(f196)
			task.spawn(f197)
			local t208 = table56
			local AddToRegistry16 = t208.AddToRegistry
			local Inner = object41.Inner
			local t209 = { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" }
			AddToRegistry16(t208, Inner, t209)

			function object41:Show()
				object41.Container.Position = UDim2.fromOffset(
					object33.AbsolutePosition.X + object33.AbsoluteSize.X + 4,
					object33.AbsolutePosition.Y + 1
				)
				self.Container.Visible = true
			end

			function object41:Hide()
				self.Container.Visible = false
			end

			function object41:AddOption(p107, p108)
				local v521 = p108
				if type(p108) ~= "function" then
					local function f198()
					end
					v521 = f198
				end
				local t210 = table56
				local CreateLabel8 = t210.CreateLabel
				local t211 = {
					Active = false,
					Size = UDim2.new(1, 0, 0, 15),
					TextSize = 13,
					Text = p107,
					ZIndex = 16,
					Parent = self.Inner,
					TextXAlignment = Enum.TextXAlignment.Left
				}
				local object43 = CreateLabel8(t210, t211)
				local t212 = table56
				local OnHighlight2 = t212.OnHighlight
				local t213 = { TextColor3 = "AccentColor" }
				local t214 = { TextColor3 = "FontColor" }
				OnHighlight2(t212, object43, object43, t213, t214)

				local function f199(p109)
					if p109.UserInputType ~= Enum.UserInputType.MouseButton1 then
						return
					end
					table56:PlayClickSound()
					v521()
				end

				object43.InputBegan:Connect(f199)
			end

			local function f200()
				object32.Rainbow = not object32.Rainbow
				object32:Display()
			end

			object41:AddOption("Rainbow toggle", f200)

			local function f201()
				table56.ColorClipboard = object32.Value
				table56:Notify("color copied", 2)
			end

			object41:AddOption("Copy color", f201)

			local function f202()
				if not table56.ColorClipboard then
					return (table56:Notify("no color in buffer", 2))
				end
				object32:SetValueRGB(table56.ColorClipboard)
			end

			object41:AddOption("Paste color", f202)

			local function f203()
				pcall(setclipboard, object32.Value:ToHex())
				table56:Notify("hex copied", 2)
			end

			object41:AddOption("Copy HEX", f203)

			local function f204()
				local _ = pcall
				local setclipboard2 = setclipboard
				local _ = table.concat
				local v522 = table.create(3)
				v522[1] = math.floor(object32.Value.R * 255) -- FIX: elements dropped from constructor
				v522[2] = math.floor(object32.Value.G * 255)
				v522[3] = math.floor(object32.Value.B * 255)
				pcall(setclipboard2, table.concat(v522, ", "))
				table56:Notify("RGB copied", 2)
			end

			object41:AddOption("Copy RGB", f204)
			local t215 = table56
			local AddToRegistry17 = t215.AddToRegistry
			local t216 = { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" }
			AddToRegistry17(t215, v511, t216)
			local t217 = table56
			local AddToRegistry18 = t217.AddToRegistry
			local t218 = { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" }
			AddToRegistry18(t217, v512, t218)
			local t219 = table56
			local AddToRegistry19 = t219.AddToRegistry
			local t220 = { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" }
			AddToRegistry19(t219, object36, t220)
			local t221 = table56
			local AddToRegistry20 = t221.AddToRegistry
			local t222 = { BackgroundColor3 = "MainColor" }
			AddToRegistry20(t221, object38, t222)
			local t223 = table56
			local AddToRegistry21 = t223.AddToRegistry
			local t224 = { TextColor3 = "FontColor" }
			AddToRegistry21(t223, object39, t224)
			local t225 = table56
			local AddToRegistry22 = t225.AddToRegistry
			local t226 = { TextColor3 = "FontColor" }
			AddToRegistry22(t225, object37, t226)
			local v524, object44
			object44 = v514
			v524 = v515
			local hueKeys = table.create(11) -- FIX: keypoint table was dropped; ColorSequence.new({}) throws
			for i = 0, 10 do
				local hueT = i / 10
				hueKeys[i + 1] = ColorSequenceKeypoint.new(hueT, Color3.fromHSV(hueT, 1, 1))
			end
			local t227 = table56
			local Create43 = t227.Create
			local t228 = { Color = ColorSequence.new(hueKeys), Rotation = 90, Parent = object35 }
			Create43(t227, "UIGradient", t228)

			local function f205(condition48)
				if condition48 then
					local v525, v526
					v526, v525 = pcall(Color3.fromHex, object37.Text)
					if v526 and typeof(v525) == "Color3" then
						local v527, v528, v529
						v529, v528, v527 = Color3.toHSV(v525)
						object32.Hue = v529
						object32.Sat = v528
						object32.Vib = v527
					end
				end
				object32:Display()
			end

			object37.FocusLost:Connect(f205)

			local function f206(condition49)
				if condition49 then
					local v530, v531, v532
					v532, v531, v530 = object39.Text:match("(%d+),%s*(%d+),%s*(%d+)")
					if v532 and v531 and v530 then
						local v533, v534, v535
						v535, v534, v533 = Color3.toHSV(Color3.fromRGB(v532, v531, v530))
						object32.Hue = v535
						object32.Sat = v534
						object32.Vib = v533
					end
				end
				object32:Display()
			end

			object39.FocusLost:Connect(f206)

			function object32.Display(...)
				if object32.Rainbow then
					t70[object32] = true
				else
					t70[object32] = nil
				end
				local v536 = object32.Rainbow and "Rainbow: ON" or "Rainbow: OFF"
				v517.Text = v536
				object32.Value = Color3.fromHSV(object32.Hue, object32.Sat, object32.Vib)
				object34.BackgroundColor3 = Color3.fromHSV(object32.Hue, 1, 1)
				if object32.Rainbow then
					object32.Value = table56.CurrentRainbowColor
				end
				local t229 = table56
				local Create44 = t229.Create
				local v537 = object33
				local t230 = {
					BackgroundColor3 = object32.Value,
					BackgroundTransparency = object32.Transparency,
					BorderColor3 = table56:GetDarkerColor(object32.Value)
				}
				Create44(t229, v537, t230)
				if object44 then
					object44.BackgroundColor3 = object32.Value
					v524.Position = UDim2.new(1 - object32.Transparency, 0, 0, 0)
				end
				t164.Position = UDim2.new(object32.Sat, 0, 1 - object32.Vib, 0)
				v513.Position = UDim2.new(0, 0, object32.Hue, 0)
				object37.Text = "#" .. object32.Value:ToHex()
				local _ = table.concat
				local v539 = object32.Value.B
				local v538 = table.create(3)
				v538[1] = math.floor(object32.Value.R * 255) -- FIX: elements dropped from constructor
				v538[2] = math.floor(object32.Value.G * 255)
				v538[3] = math.floor(v539 * 255)
				local _ = math.floor
				object39.Text = table.concat(v538, ", ")
				local t231 = table56
				local SafeCallback = t231.SafeCallback
				local v540 = condition47
				if not v540 then
					v540 = ""
				end
				SafeCallback(
					t231,
					"ColorPicker_Callback" .. "_" .. v540,
					object32.Callback,
					object32.Value
				)
				local t232 = table56
				local SafeCallback2 = t232.SafeCallback
				local v541 = condition47
				if not v541 then
					v541 = ""
				end
				SafeCallback2(
					t232,
					"ColorPicker_Changed" .. "_" .. v541,
					object32.Changed,
					object32.Value
				)
			end

			function object32:OnChanged(f75)
				object32.Changed = f75
				f75(object32.Value)
			end

			function object32.Show()
				local _ = next
				local OpenedFrames2 = table56.OpenedFrames
				local t233 = nil
				while true do
					local _
					t233, _ = next(OpenedFrames2, t233)
					if t233 == nil then
						break
					end
					if t233.Name == "Color" then
						t233.Visible = false
						table56.OpenedFrames[t233] = nil
					end
				end
				v509.Position = UDim2.fromOffset(
					object33.AbsolutePosition.X,
					object33.AbsolutePosition.Y + 18
				)
				v509.Visible = true
				table56.OpenedFrames[v509] = true
			end

			function object32.Hide()
				v509.Visible = false
				table56.OpenedFrames[v509] = nil
			end

			function object32:SetValue(p110, p111)
				local v542 = Color3.fromHSV(p110[1], p110[2], p110[3])
				if not p111 then
					p111 = 0
				end
				object32.Transparency = p111
				object32:SetHSVFromRGB(v542)
				object32:Display()
			end

			function object32:SetValueRGB(p112, p113)
				if not p113 then
					p113 = 0
				end
				object32.Transparency = p113
				object32:SetHSVFromRGB(p112)
				object32:Display()
			end

			local function f207(p114)
				if p114.UserInputType == Enum.UserInputType.MouseButton1 then
					local v543 = object34.AbsolutePosition.X
					local v544 = object34.AbsoluteSize.X
					local v545 = object34.AbsolutePosition.Y
					local v546 = v543 + v544
					local v547 = v545 + object34.AbsoluteSize.Y

					local function f208()
						object32.Sat = (math.clamp(GetMouse.X, v543, v546) - v543) / (v546 - v543)
						object32.Vib = 1 - (math.clamp(GetMouse.Y, v545, v547) - v545) / (v547 - v545)
						object32:Display()
					end

					v394 = f208
				end
			end

			object34.InputBegan:Connect(f207)

			local function f209(p115)
				if p115.UserInputType == Enum.UserInputType.MouseButton1 then
					v394 = nil
					table56:AttemptSave()
				end
			end

			object34.InputEnded:Connect(f209)

			local function f210(p116)
				if p116.UserInputType == Enum.UserInputType.MouseButton1 then
					local v548 = object35.AbsolutePosition.Y
					local v549 = v548 + object35.AbsoluteSize.Y

					local function f211()
						object32.Hue = (math.clamp(GetMouse.Y, v548, v549) - v548) / (v549 - v548)
						object32:Display()
					end

					v394 = f211
				end
			end

			object35.InputBegan:Connect(f210)

			local function f212(p117)
				if p117.UserInputType == Enum.UserInputType.MouseButton1 then
					v394 = nil
					table56:AttemptSave()
				end
			end

			object35.InputEnded:Connect(f212)

			local function f213(p118)
				if p118.UserInputType == Enum.UserInputType.MouseButton1 and
					not table56:MouseIsOverOpenedFrame() then
					table56:PlayClickSound()
					if v509.Visible then
						object32:Hide()
					else
						object41:Hide()
						object32:Show()
					end
				elseif p118.UserInputType == Enum.UserInputType.MouseButton2 and
					not table56:MouseIsOverOpenedFrame() then
					object41:Show()
					object32:Hide()
				end
			end

			object33.InputBegan:Connect(f213)
			if object44 then
				local function f214(p119)
					if p119.UserInputType == Enum.UserInputType.MouseButton1 then
						local v550 = object44.AbsolutePosition.X
						local v551 = v550 + object44.AbsoluteSize.X

						local function f215()
							object32.Transparency = 1 - (math.clamp(GetMouse.X, v550, v551) - v550) / (v551 - v550)
							object32:Display()
						end

						v394 = f215
					end
				end

				object44.InputBegan:Connect(f214)

				local function f216(p120)
					if p120.UserInputType == Enum.UserInputType.MouseButton1 then
						v394 = nil
						table56:AttemptSave()
					end
				end

				object44.InputEnded:Connect(f216)
			end

			local function f217(p121)
				if p121.UserInputType == Enum.UserInputType.MouseButton1 then
					local AbsolutePosition4 = v509.AbsolutePosition
					local AbsoluteSize5 = v509.AbsoluteSize
					if GetMouse.X < AbsolutePosition4.X or
						AbsolutePosition4.X + AbsoluteSize5.X < GetMouse.X or
						(GetMouse.Y < AbsolutePosition4.Y - 20 - 1 or
							AbsolutePosition4.Y + AbsoluteSize5.Y < GetMouse.Y) then
						object32:Hide()
					end
					if not table56:IsMouseOverFrame(object41.Container) then
						object41:Hide()
					end
				end
				if p121.UserInputType == Enum.UserInputType.MouseButton2 and
					object41.Container.Visible and
					not (table56:IsMouseOverFrame(object41.Container) or
						table56:IsMouseOverFrame(object33)) then
					object41:Hide()
				end
			end

			t71[#t71 + 1] = f217

			local function f218()
				if object33.Parent then
					return
				end
				local key26 = #t71 - -1
				while true do
					key26 = key26 + -1
					if not (1 <= key26) then
						break
					end
					if t71[key26] == f217 then
						table.remove(t71, key26)
					end
				end
			end

			object33.AncestryChanged:Connect(f218)
			object32:Display()
			object32.DisplayFrame = object33
			if condition47 then
				t63[condition47] = object32
				t64[condition47] = object32
			end
			return p103
		end

		function t139.AddKeyPicker(p122, condition50, p123)
			local TextLabel2 = p122.TextLabel
			assert(p123.Default, "AddKeyPicker: Missing default value.")
			local object45 = { Value = p123.Default, Toggled = false }
			local v552 = p123.Mode
			if not v552 then
				v552 = "Toggle"
			end
			object45.Mode = v552
			object45.Type = "KeyPicker"
			local v553 = p123.Callback
			if not v553 then
				v553 = function()
				end
			end
			object45.Callback = v553
			local v554 = p123.ChangedCallback
			if not v554 then
				v554 = function()
				end
			end
			object45.ChangedCallback = v554
			local SyncToggleState = p123.SyncToggleState
			if not SyncToggleState then
				SyncToggleState = false
			end
			object45.SyncToggleState = SyncToggleState
			if object45.SyncToggleState then
				local t234 = { "Toggle", "Hold" }
				p123.Modes = t234
				p123.Mode = "Toggle"
			end
			local t235 = table56
			local Create45 = t235.Create
			local t236 = {
				BackgroundColor3 = table56.BackgroundColor,
				BorderSizePixel = 0,
				Size = UDim2.new(0, 28, 0, 15),
				ZIndex = 6,
				Parent = TextLabel2
			}
			local object46 = Create45(t235, "Frame", t236)
			local t237 = table56
			local Create46 = t237.Create
			local t238 = { CornerRadius = UDim.new(0, 2), Parent = object46 }
			Create46(t237, "UICorner", t238)
			local t239 = table56
			local Create47 = t239.Create
			local t240 = {
				Color = table56.OutlineColor,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = object46
			}
			local v555 = Create47(t239, "UIStroke", t240)
			local t241 = table56
			local AddToRegistry23 = t241.AddToRegistry
			local t242 = { BackgroundColor3 = "BackgroundColor" }
			AddToRegistry23(t241, object46, t242)
			local t243 = table56
			local AddToRegistry24 = t243.AddToRegistry
			local t244 = { Color = "OutlineColor" }
			AddToRegistry24(t243, v555, t244)
			table56:AddGradient(object46)
			local t245 = table56
			local CreateLabel9 = t245.CreateLabel
			local t246 = {
				Size = UDim2.new(1, 0, 1, 0),
				TextSize = 13,
				Text = p123.Default,
				TextWrapped = true,
				ZIndex = 8,
				Parent = object46
			}
			local v556 = CreateLabel9(t245, t246)
			local t247 = table56
			local Create48 = t247.Create
			local t248 = {
				BackgroundColor3 = table56.MainColor,
				BorderSizePixel = 0,
				Position = UDim2.fromOffset(
					TextLabel2.AbsolutePosition.X + TextLabel2.AbsoluteSize.X + 4,
					TextLabel2.AbsolutePosition.Y + 1
				),
				Size = UDim2.new(0, 60, 0, 62),
				Visible = false,
				ZIndex = 14,
				Parent = v391
			}
			local v557 = Create48(t247, "Frame", t248)
			local t249 = table56
			local Create49 = t249.Create
			local t250 = { CornerRadius = UDim.new(0, 2), Parent = v557 }
			Create49(t249, "UICorner", t250)
			local t251 = table56
			local Create50 = t251.Create
			local t252 = {
				Color = table56.OutlineColor,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = v557
			}
			local v558 = Create50(t251, "UIStroke", t252)
			local t253 = table56
			local AddToRegistry25 = t253.AddToRegistry
			local t254 = { BackgroundColor3 = "MainColor" }
			AddToRegistry25(t253, v557, t254)
			local t255 = table56
			local AddToRegistry26 = t255.AddToRegistry
			local t256 = { Color = "OutlineColor" }
			AddToRegistry26(t255, v558, t256)
			t68[#t68 + 1] = v557

			local function f219()
				if not v557.Visible then
					return
				end
				v557.Position = UDim2.fromOffset(
					TextLabel2.AbsolutePosition.X + TextLabel2.AbsoluteSize.X + 4,
					TextLabel2.AbsolutePosition.Y + 1
				)
			end

			TextLabel2:GetPropertyChangedSignal("AbsolutePosition"):Connect(f219)
			local t257 = table56
			local Create51 = t257.Create
			local t258 = {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = v557
			}
			Create51(t257, "UIListLayout", t258)
			local t259 = table56
			local Create52 = t259.Create
			local t260 = {
				BackgroundColor3 = table56.MainColor,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 18),
				Visible = false,
				ZIndex = 109,
				Parent = table56.KeybindContainer
			}
			local v559 = Create52(t259, "Frame", t260)
			local t261 = table56
			local AddToRegistry27 = t261.AddToRegistry
			local t262 = { BackgroundColor3 = "MainColor" }
			AddToRegistry27(t261, v559, t262)
			local t263 = table56
			local Create53 = t263.Create
			local t264 = {
				BackgroundColor3 = table56.AccentColor,
				BorderSizePixel = 0,
				Size = UDim2.new(0, 3, 1, -6),
				Position = UDim2.fromOffset(0, 3),
				Visible = false,
				ZIndex = 111,
				Parent = v559
			}
			local v560 = Create53(t263, "Frame", t264)
			local t265 = table56
			local Create54 = t265.Create
			local t266 = { CornerRadius = UDim.new(0, 1), Parent = v560 }
			Create54(t265, "UICorner", t266)
			local t267 = table56
			local AddToRegistry28 = t267.AddToRegistry
			local t268 = { BackgroundColor3 = "AccentColor" }
			AddToRegistry28(t267, v560, t268)
			local t269 = table56
			local CreateLabel10 = t269.CreateLabel
			local t270 = {
				TextXAlignment = Enum.TextXAlignment.Left,
				Size = UDim2.new(1, -10, 1, 0),
				Position = UDim2.fromOffset(10, 0),
				TextSize = 13,
				Visible = true,
				ZIndex = 110,
				Parent = v559
			}
			local v561 = CreateLabel10(t269, t270, true)
			local v562 = p123.Modes
			if not v562 then
				v562 = { "Always", "Toggle", "Hold", "Off" }
			end
			local t271 = {}

			function object45.DoClick()
				if p122.Type == "Toggle" and object45.SyncToggleState then
					p122:SetValue(not p122.Value)
				end
				local t272 = table56
				local SafeCallback3 = t272.SafeCallback
				local v563 = condition50
				if not v563 then
					v563 = ""
				end
				SafeCallback3(
					t272,
					"KeyPicker_Callback" .. "_" .. v563,
					object45.Callback,
					object45.Toggled
				)
				local t273 = table56
				local SafeCallback4 = t273.SafeCallback
				local v564 = condition50
				if not v564 then
					v564 = ""
				end
				SafeCallback4(
					t273,
					"KeyPicker_Clicked" .. "_" .. v564,
					object45.Clicked,
					object45.Toggled
				)
			end

			local _ = next
			local v565 = nil
			while true do
				local v566
				v565, v566 = next(v562, v565)
				if v565 == nil then
					break
				end
				local object47 = {}
				local t274 = table56
				local CreateLabel11 = t274.CreateLabel
				local t275 = {
					Active = false,
					Size = UDim2.new(1, 0, 0, 15),
					TextSize = 13,
					Text = v566,
					ZIndex = 16,
					Parent = v557
				}
				local object48 = CreateLabel11(t274, t275)
				local v567 = v566
				local v568 = object48

				function object47.Select()
					local _ = next
					local v569 = t271
					local v570 = nil
					while true do
						local object49
						v570, object49 = next(v569, v570)
						if v570 == nil then
							break
						end
						object49:Deselect()
					end
					if v567 == "Always" then
						object45.Toggled = true
						object45:DoClick()
					end
					if v567 == "Off" then
						object45.Toggled = false
						object45:DoClick()
					end
					object45.Mode = v567
					v568.TextColor3 = table56.AccentColor
					table56.RegistryMap[v568].Properties.TextColor3 = "AccentColor"
					v557.Visible = false
				end

				local v571 = object48

				function object47.Deselect()
					object45.Mode = nil
					v571.TextColor3 = table56.FontColor
					table56.RegistryMap[v571].Properties.TextColor3 = "FontColor"
				end

				local v572 = object47

				local function f220(p124)
					if p124.UserInputType == Enum.UserInputType.MouseButton1 then
						v572:Select()
						table56:AttemptSave()
					end
				end

				object48.InputBegan:Connect(f220)
				if v566 == object45.Mode then
					object47:Select()
				end
				t271[v566] = object47
			end

			function object45.Update()
				if p123.NoUI then
					return
				end
				local GetState = object45:GetState()
				local Value = object45.Value
				if Value then
					Value = not (object45.Value == v194)
				end
				if Value then
					Value = not (object45.Value == "None")
				end
				if Value then
					Value = not (object45.Mode == "Off")
				end

				local function f76()
					if v395 then
						return
					end
					v395 = true

					local function f221()
						v395 = false
						local v573 = 0
						local v574 = 0
						local _ = next
						local v575, v576
						v576, v575 = table56.KeybindContainer:GetChildren()
						while true do
							local object50
							v575, object50 = next(v576, v575)
							if v575 == nil then
								break
							end
							if object50:IsA("Frame") and object50.Visible then
								v573 = v573 + 19
								local FindFirstChildOfClass4 = object50:FindFirstChildOfClass("TextLabel")
								if FindFirstChildOfClass4 and
									v574 < FindFirstChildOfClass4.TextBounds.X then
									v574 = FindFirstChildOfClass4.TextBounds.X
								end
							end
						end
						table56.KeybindFrame.Size = UDim2.new(0, math.max(v574 + 28, 170), 0, v573 + 36)
					end

					task.defer(f221)
				end

				if not Value then
					if v559.Visible then
						v559.Visible = false
						v560.Visible = false
						f76()
					end
					return
				end
				v561.Text = string.format("%s  \183  %s", object45.Value, p123.Text)
				v559.Visible = true
				local v577
				v577 = GetState and 0.85 or GetState
				if not v577 then
					v577 = 1
				end
				v559.BackgroundTransparency = v577
				local v578
				v578 = GetState == true
				v560.Visible = v578
				local v579
				if GetState then
					v579 = table56.AccentColor
				else
					v579 = GetState
				end
				if not v579 then
					v579 = table56.FontColor
				end
				v561.TextColor3 = v579
				local Properties2 = table56.RegistryMap[v561].Properties
				GetState = GetState and "AccentColor" or "FontColor"
				Properties2.TextColor3 = GetState
				f76()
			end

			function object45.GetState()
				if object45.Mode == "Always" then
					return true
				end
				if object45.Mode == "Off" then
					return false
				end
				if object45.Mode ~= "Hold" then
					return object45.Toggled
				end
				if object45.Value == "None" then
					return false
				end
				local Value2 = object45.Value
				local v580
				if not (Value2 == "MB1" or Value2 == "MB2") then
					local _ = object45.Value
					return (userInputService:IsKeyDown(v580))
				end
				local IsMouseButtonPressed
				IsMouseButtonPressed = Value2 == "MB1"
				if IsMouseButtonPressed then
					IsMouseButtonPressed = userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
				end
				if not IsMouseButtonPressed then
					IsMouseButtonPressed = Value2 == "MB2"
					if IsMouseButtonPressed then
						IsMouseButtonPressed = userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
					end
				end
				return IsMouseButtonPressed
			end

			function object45:SetValue(p125)
				if typeof(p125) ~= "table" then
					return
				end
				local None = p125[1]
				local Toggle = p125[2]
				if not (typeof(None) == "string" and None ~= "") then
					None = "None"
				end
				if not (typeof(Toggle) == "string" and t271[Toggle]) then
					Toggle = "Toggle"
				end
				v556.Text = None
				object45.Value = None
				t271[Toggle]:Select()
				object45:Update()
			end

			function object45.OnClick(_, p126)
				object45.Clicked = p126
			end

			function object45:OnChanged(f77)
				object45.Changed = f77
				f77(object45.Value)
			end

			local Addons = p122.Addons
			local v581 = Addons
			if Addons then
				local insert = table.insert
				table.insert(p122.Addons, object45)
				v581 = insert
			end
			v581 = false

			local function f222(p127)
				local _leave11 = false
				local MouseIsOverOpenedFrame = nil
				local UserInputType = p127.UserInputType
				local MouseButton1 = Enum.UserInputType.MouseButton1
				local f78, v582, PlayClickSound
				if UserInputType == MouseButton1 then
					MouseIsOverOpenedFrame = table56:MouseIsOverOpenedFrame()
					PlayClickSound = UserInputType
					v582 = MouseButton1
					f78 = MouseIsOverOpenedFrame
					if not MouseIsOverOpenedFrame then
						PlayClickSound = table56
						v582 = PlayClickSound
						PlayClickSound = PlayClickSound.PlayClickSound
						PlayClickSound(v582)
						v581 = true
						v556.Text = ""
						PlayClickSound = nil
						v582 = ""
						f78 = task.spawn

						local function f223()
							while not PlayClickSound do
								if v582 == "..." then
									v582 = ""
								end
								v582 = v582 .. "."
								v556.Text = v582
								task.wait(0.4)
							end
						end

						f78(f223)
						f78 = task.wait
						f78(0.2)
						f78 = nil

						local function f224(p128)
							local v583 = nil
							if p128.UserInputType == Enum.UserInputType.Keyboard then
								v583 = p128.KeyCode.Name
							elseif p128.UserInputType == Enum.UserInputType.MouseButton1 then
								v583 = "MB1"
							elseif p128.UserInputType == Enum.UserInputType.MouseButton2 then
								v583 = "MB2"
							end
							if p128.KeyCode == Enum.KeyCode.Escape or
								p128.KeyCode == Enum.KeyCode.Backspace then
								v583 = v194
							end
							if v583 == nil then -- FIX: ignore unhandled input types instead of clearing the bind
								return
							end
							PlayClickSound = true
							v581 = false
							v556.Text = v583
							object45.Value = v583
							local t276 = table56
							local SafeCallback5 = t276.SafeCallback
							local v584 = condition50
							if not v584 then
								v584 = ""
							end
							local ChangedCallback = object45.ChangedCallback
							local v585 = p128.KeyCode
							if not v585 then
								v585 = p128.UserInputType
							end
							SafeCallback5(
								t276,
								"KeyPicker_ChangedCallback" .. "_" .. v584,
								ChangedCallback,
								v585
							)
							local t277 = table56
							local SafeCallback6 = t277.SafeCallback
							local v586 = condition50
							if not v586 then
								v586 = ""
							end
							local Changed = object45.Changed
							local v587 = p128.KeyCode
							if not v587 then
								v587 = p128.UserInputType
							end
							SafeCallback6(t277, "KeyPicker_Changed" .. "_" .. v586, Changed, v587)
							table56:AttemptSave()
							f78:Disconnect()
						end

						f78 = userInputService.InputBegan:Connect(f224)
						_leave11 = true
					end
				end
				if not _leave11 then
					local UserInputType2 = p127.UserInputType
					local MouseButton2 = Enum.UserInputType.MouseButton2
					PlayClickSound = UserInputType2
					v582 = MouseButton2
					f78 = MouseIsOverOpenedFrame
					if UserInputType2 == MouseButton2 then
						local MouseIsOverOpenedFrame2 = table56:MouseIsOverOpenedFrame()
						PlayClickSound = UserInputType2
						v582 = MouseButton2
						f78 = MouseIsOverOpenedFrame2
						if not MouseIsOverOpenedFrame2 then
							local fromOffset3 = UDim2.fromOffset
							local v588 = TextLabel2.AbsolutePosition.X + TextLabel2.AbsoluteSize.X + 4
							local v589 = TextLabel2.AbsolutePosition.Y + 1
							local v590 = fromOffset3(v588, v589)
							v557.Position = v590
							v557.Visible = true
							PlayClickSound = v590
							v582 = v588
							f78 = v589
						end
					end
				end
			end

			object46.InputBegan:Connect(f222)

			local function f225(p129, condition51)
				if condition51 then
					return
				end
				if not v581 then
					if object45.Mode == "Toggle" then
						local Value3 = object45.Value
						if Value3 == "MB1" or Value3 == "MB2" then
							if Value3 == "MB1" and
								p129.UserInputType == Enum.UserInputType.MouseButton1 or
								Value3 == "MB2" and
									p129.UserInputType == Enum.UserInputType.MouseButton2 then
								object45.Toggled = not object45.Toggled
								object45:DoClick()
							end
						elseif p129.UserInputType == Enum.UserInputType.Keyboard and
							p129.KeyCode.Name == Value3 then
							object45.Toggled = not object45.Toggled
							object45:DoClick()
						end
					end
					object45:Update()
				end
				if p129.UserInputType == Enum.UserInputType.MouseButton1 then
					local AbsolutePosition5 = v557.AbsolutePosition
					local AbsoluteSize6 = v557.AbsoluteSize
					if GetMouse.X < AbsolutePosition5.X or
						AbsolutePosition5.X + AbsoluteSize6.X < GetMouse.X or
						(GetMouse.Y < AbsolutePosition5.Y - 20 - 1 or
							AbsolutePosition5.Y + AbsoluteSize6.Y < GetMouse.Y) then
						v557.Visible = false
					end
				end
			end

			local function f226(_, p130)
				if p130 or v581 then
					return
				end
				object45:Update()
			end

			t71[#t71 + 1] = f225
			t72[#t72 + 1] = f226

			local function f227()
				if object46.Parent then
					return
				end
				local key27 = #t71 - -1
				while true do
					key27 = key27 + -1
					if not (1 <= key27) then
						break
					end
					if t71[key27] == f225 then
						table.remove(t71, key27)
					end
				end
				local key28 = #t72 - -1
				while true do
					key28 = key28 + -1
					if not (1 <= key28) then
						break
					end
					if t72[key28] == f226 then
						table.remove(t72, key28)
					end
				end
			end

			object46.AncestryChanged:Connect(f227)
			if p123.Mode == "Always" then
				object45.Toggled = true
				object45:DoClick()
			end
			if p123.Mode == "Off" then
				object45.Toggled = false
				object45:DoClick()
			end
			object45:Update()
			if condition50 then
				t63[condition50] = object45
			end
			return p122
		end

		t138.__index = t139

		function t138.__namecall(_, key29, ...)
			return (t139[key29](...))
		end

		local t278 = {}
		local t279 = {}

		function t279:AddBlank(p131)
			local Container = self.Container
			local t280 = table56
			local Create55 = t280.Create
			local t281 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, p131),
				ZIndex = 1,
				Parent = Container
			}
			Create55(t280, "Frame", t281)
		end

		function t279:AddLabel(p132, condition52)
			local t282 = {}
			local groupbox282 = self -- FIX: SetText's `self` shadows the groupbox
			local Container2 = self.Container
			local t283 = table56
			local CreateLabel12 = t283.CreateLabel
			local t284 = { Size = UDim2.new(1, -4, 0, 15), TextSize = 14, Text = p132 }
			local v591
			if condition52 then
				v591 = condition52
			else
				v591 = false
			end
			t284.TextWrapped = v591
			t284.TextXAlignment = Enum.TextXAlignment.Left
			t284.ZIndex = 5
			t284.Parent = Container2
			local t285 = CreateLabel12(t283, t284)
			if condition52 then
				local v592 = select(2, table56:GetTextBounds( -- FIX: select args dropped; GetTextBounds returns X, Y
					p132,
					table56.Font,
					14,
					Vector2.new(t285.AbsoluteSize.X, math.huge)
				))
				t285.Size = UDim2.new(1, -4, 0, v592)
			else
				local t286 = table56
				local Create56 = t286.Create
				local t287 = {
					Padding = UDim.new(0, 4),
					FillDirection = Enum.FillDirection.Horizontal,
					HorizontalAlignment = Enum.HorizontalAlignment.Right,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Parent = t285
				}
				Create56(t286, "UIListLayout", t287)
			end
			t282.TextLabel = t285
			t282.Container = Container2

			function t282:SetText(p133)
				t285.Text = p133
				if condition52 then
					local v593 = select(2, table56:GetTextBounds( -- FIX: select args dropped; GetTextBounds returns X, Y
						p133,
						table56.Font,
						14,
						Vector2.new(t285.AbsoluteSize.X, math.huge)
					))
					t285.Size = UDim2.new(1, -4, 0, v593)
				end
				groupbox282:Resize() -- FIX: was self:Resize(); self is the label inside SetText
			end

			if not condition52 then
				setmetatable(t282, t138)
			end
			self:AddBlank(5)
			self:Resize()
			return t282
		end

		function t279:AddButton(...)  -- FIX: varargs dropped from signature
			local object51 = {}

			local function f79(_, p134, ...)
				local t288 = select(1, ...)  -- FIX: select index dropped
				if type(t288) == "table" then
					p134.Text = t288.Text
					p134.Func = t288.Func
					p134.DoubleClick = t288.DoubleClick
					p134.DoubleClickText = t288.DoubleClickText
					p134.Tooltip = t288.Tooltip
				else
					p134.Text = select(1, ...)  -- FIX: select indices dropped
					p134.Func = select(2, ...)
				end
				local _ = assert
				local v594
				v594 = type(p134.Func) == "function"
				assert(v594, "AddButton: `Func` callback is missing.")
			end

			f79(nil, object51, ...)  -- FIX: arguments were dropped
			local Container3 = self.Container

			local function f80(p135)
				local t289 = table56
				local Create57 = t289.Create
				local t290 = {
					BackgroundColor3 = table56.BackgroundColor,
					BorderSizePixel = 0,
					Size = UDim2.new(1, -4, 0, 24),
					ZIndex = 5
				}
				local object52 = Create57(t289, "Frame", t290)
				local t291 = table56
				local Create58 = t291.Create
				local t292 = { CornerRadius = UDim.new(0, 2), Parent = object52 }
				Create58(t291, "UICorner", t292)
				local t293 = table56
				local CreateLabel13 = t293.CreateLabel
				local t294 = {
					Size = UDim2.new(1, 0, 1, 0),
					TextSize = 13,
					Text = p135.Text,
					ZIndex = 6,
					Parent = object52
				}
				local v595 = CreateLabel13(t293, t294)
				local t295 = table56
				local AddToRegistry29 = t295.AddToRegistry
				local t296 = { BackgroundColor3 = "BackgroundColor" }
				AddToRegistry29(t295, object52, t296)
				table56:AddGradient(object52)
				local t297 = table56
				local OnHighlight3 = t297.OnHighlight
				local t298 = { BackgroundColor3 = "AccentColor" }
				local t299 = { BackgroundColor3 = "BackgroundColor" }
				OnHighlight3(t297, object52, object52, t298, t299)

				local function f228()
					local t300 = tweenService
					local Create59 = t300.Create
					local v596 = v595
					local v597 = TweenInfo.new(
						0.12,
						Enum.EasingStyle.Quad,
						Enum.EasingDirection.Out
					)
					local t301 = { TextColor3 = Color3.fromRGB(30, 30, 30) }
					Create59(t300, v596, v597, t301):Play()
				end

				object52.MouseEnter:Connect(f228)

				local function f229()
					local t302 = tweenService
					local Create60 = t302.Create
					local v598 = v595
					local v599 = TweenInfo.new(
						0.12,
						Enum.EasingStyle.Quad,
						Enum.EasingDirection.Out
					)
					local t303 = { TextColor3 = table56.FontColor }
					Create60(t302, v598, v599, t303):Play()
				end

				object52.MouseLeave:Connect(f229)
				return object52, object52, v595
			end

			local function f81(p136)
				local function f230(object53, p137, p138)
					local object54 = Instance.new("BindableEvent")

					local function f231(...)
						if type(p138) == "function" and p138(...) then
							object54:Fire(true)
						else
							object54:Fire(false)
						end
					end

					local Once = object53:Once(f231)

					local function f232()
						Once:disconnect()
						object54:Fire(false)
					end

					task.delay(p137, f232)
					return (object54.Event:Wait())
				end

				local function f233(p139)
					if table56:MouseIsOverOpenedFrame() then
						return false
					end
					if p139.UserInputType == Enum.UserInputType.MouseButton1 then
						return true
					end
					return false
				end

				local function f234(p140)
					if not f233(p140) then
						return
					end
					if p136.Locked then
						return
					end
					table56:PlayClickSound()
					if not p136.DoubleClick then
						local v600 = TweenInfo.new(
							0.08,
							Enum.EasingStyle.Quad,
							Enum.EasingDirection.Out
						)
						local v601 = TweenInfo.new(
							0.15,
							Enum.EasingStyle.Quad,
							Enum.EasingDirection.Out
						)
						local Size = p136.Outer.Size
						local v602 = UDim2.new(
							Size.X.Scale,
							Size.X.Offset - 4,
							Size.Y.Scale,
							Size.Y.Offset - 2
						)
						local t304 = tweenService
						local Create61 = t304.Create
						local Outer = p136.Outer
						local t305 = { Size = v602 }
						Create61(t304, Outer, v600, t305):Play()

						local function f235()
							local t306 = tweenService
							local Create62 = t306.Create
							local Outer2 = p136.Outer
							local t307 = { Size = Size }
							Create62(t306, Outer2, v601, t307):Play()
						end

						task.delay(0.08, f235)
						table56:SafeCallback(
							"Button" .. "_" .. p136.Label.Text,
							p136.Func
						)
						return
					end
					table56:RemoveFromRegistry(p136.Label)
					local t308 = table56
					local AddToRegistry30 = t308.AddToRegistry
					local Label2 = p136.Label
					local t309 = { TextColor3 = "AccentColor" }
					AddToRegistry30(t308, Label2, t309)
					p136.Label.TextColor3 = table56.AccentColor
					local Label3 = p136.Label
					local DoubleClickText = p136.DoubleClickText
					if not DoubleClickText then
						DoubleClickText = "Are you sure?"
					end
					Label3.Text = DoubleClickText
					p136.Locked = true
					local condition53 = f230(p136.Outer.InputBegan, 2, f233)
					table56:RemoveFromRegistry(p136.Label)
					local t310 = table56
					local AddToRegistry31 = t310.AddToRegistry
					local Label4 = p136.Label
					local t311 = { TextColor3 = "FontColor" }
					AddToRegistry31(t310, Label4, t311)
					p136.Label.TextColor3 = table56.FontColor
					p136.Label.Text = p136.Text
					task.defer(rawset, p136, "Locked", false)
					if condition53 then
						table56:SafeCallback(
							"Button" .. "_" .. p136.Label.Text,
							p136.Func
						)
					end
				end

				p136.Outer.InputBegan:Connect(f234)
			end

			local v603, v604, v605
			v605, v604, v603 = f80(object51)
			object51.Outer = v605
			object51.Inner = v604
			object51.Label = v603
			object51.Outer.Parent = Container3
			f81(object51)

			function object51:AddTooltip(p141)
				if type(p141) == "string" then
					table56:AddToolTip(p141, self.Outer)
				end
				return self
			end

			function object51:AddButton(...)  -- FIX: varargs dropped from signature
				local object55 = {}
				f79(nil, object55, ...)  -- FIX: arguments were dropped
				self.Outer.Size = UDim2.new(0.5, -2, 0, 20)
				local v606, v607, v608
				v608, v607, v606 = f80(object55)
				object55.Outer = v608
				object55.Inner = v607
				object55.Label = v606
				object55.Outer.Position = UDim2.new(1, 3, 0, 0)
				object55.Outer.Size = UDim2.fromOffset(
					self.Outer.AbsoluteSize.X - 2,
					self.Outer.AbsoluteSize.Y
				)
				object55.Outer.Parent = self.Outer

				function object55:AddTooltip(p142)
					if type(p142) == "string" then
						table56:AddToolTip(p142, self.Outer)
					end
					return object55
				end

				if type(object55.Tooltip) == "string" then
					object55:AddTooltip(object55.Tooltip)
				end
				f81(object55)
				return object55
			end

			if type(object51.Tooltip) == "string" then
				object51:AddTooltip(object51.Tooltip)
			end
			self:AddBlank(5)
			self:Resize()
			return object51
		end

		function t279:AddDivider()
			local Container4 = self.Container
			local hashModule = { Type = "Divider" }
			self:AddBlank(4)
			local t312 = table56
			local Create63 = t312.Create
			local t313 = {
				BackgroundColor3 = table56.OutlineColor,
				BorderSizePixel = 0,
				Size = UDim2.new(1, -8, 0, 1),
				ZIndex = 5,
				Parent = Container4
			}
			local v609 = Create63(t312, "Frame", t313)
			local t314 = table56
			local AddToRegistry32 = t314.AddToRegistry
			local t315 = { BackgroundColor3 = "OutlineColor" }
			AddToRegistry32(t314, v609, t315)
			self:AddBlank(4)
			self:Resize()
		end

		function t279.AddInput(object56, condition54, p143)
			assert(p143.Text, "AddInput: Missing `Text` string.")
			local t316 = {}
			local Default = p143.Default
			if not Default then
				Default = ""
			end
			t316.Value = Default
			local Numeric = p143.Numeric
			if not Numeric then
				Numeric = false
			end
			t316.Numeric = Numeric
			local Finished = p143.Finished
			if not Finished then
				Finished = false
			end
			t316.Finished = Finished
			t316.Type = "Input"
			local v610 = p143.Callback
			if not v610 then
				v610 = function()
				end
			end
			t316.Callback = v610
			local Container5 = object56.Container
			local t317 = table56
			local CreateLabel14 = t317.CreateLabel
			local t318 = {
				Size = UDim2.new(1, 0, 0, 15),
				TextSize = 14,
				Text = p143.Text,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 5,
				Parent = Container5
			}
			CreateLabel14(t317, t318)
			object56:AddBlank(1)
			local t319 = table56
			local Create64 = t319.Create
			local t320 = {
				BackgroundColor3 = table56.BackgroundColor,
				BorderSizePixel = 0,
				Size = UDim2.new(1, -4, 0, 24),
				ZIndex = 5,
				Parent = Container5
			}
			local v611 = Create64(t319, "Frame", t320)
			local t321 = table56
			local Create65 = t321.Create
			local t322 = { CornerRadius = UDim.new(0, 2), Parent = v611 }
			Create65(t321, "UICorner", t322)
			local t323 = table56
			local AddToRegistry33 = t323.AddToRegistry
			local t324 = { BackgroundColor3 = "BackgroundColor" }
			AddToRegistry33(t323, v611, t324)
			table56:AddGradient(v611)
			local t325 = table56
			local OnHighlight4 = t325.OnHighlight
			local t326 = { BackgroundColor3 = "OutlineColor" }
			local t327 = { BackgroundColor3 = "BackgroundColor" }
			OnHighlight4(t325, v611, v611, t326, t327)
			if type(p143.Tooltip) == "string" then
				table56:AddToolTip(p143.Tooltip, v611)
			end
			local t328 = table56
			local Create66 = t328.Create
			local t329 = {
				BackgroundTransparency = 1,
				ClipsDescendants = true,
				Position = UDim2.new(0, 5, 0, 0),
				Size = UDim2.new(1, -5, 1, 0),
				ZIndex = 7,
				Parent = v611
			}
			local v612 = Create66(t328, "Frame", t329)
			local t330 = table56
			local Create67 = t330.Create
			local t331 = {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(0, 0),
				Size = UDim2.fromScale(5, 1),
				FontFace = table56.Font,
				PlaceholderColor3 = Color3.fromRGB(190, 190, 190)
			}
			local Placeholder = p143.Placeholder
			if not Placeholder then
				Placeholder = ""
			end
			t331.PlaceholderText = Placeholder
			local Default2 = p143.Default
			if not Default2 then
				Default2 = ""
			end
			t331.Text = Default2
			t331.TextColor3 = table56.FontColor
			t331.TextSize = 14
			t331.TextStrokeTransparency = 0
			t331.TextXAlignment = Enum.TextXAlignment.Left
			t331.ZIndex = 7
			t331.Parent = v612
			local object57 = Create67(t330, "TextBox", t331)
			table56:ApplyTextStroke(object57)

			local function f236()
				if object57:IsFocused() then
					table56:PlayTypeSound()
				end
			end

			object57:GetPropertyChangedSignal("Text"):Connect(f236)

			function t316:SetRawValue(token3)
				if p143.MaxLength and p143.MaxLength < #token3 then
					token3 = token3:sub(1, p143.MaxLength)
				end
				if t316.Numeric and not tonumber(token3) and 0 < token3:len() then
					token3 = t316.Value
				end
				t316.Value = token3
				object57.Text = token3
			end

			function t316:SetValue(token4)
				if p143.MaxLength and p143.MaxLength < #token4 then
					token4 = token4:sub(1, p143.MaxLength)
				end
				if t316.Numeric and not tonumber(token4) and 0 < token4:len() then
					token4 = t316.Value
				end
				t316.Value = token4
				object57.Text = token4
				local t332 = table56
				local SafeCallback7 = t332.SafeCallback
				local v613 = condition54
				if not v613 then
					v613 = ""
				end
				SafeCallback7(
					t332,
					"Textbox_Callback" .. "_" .. v613,
					t316.Callback,
					t316.Value
				)
				local t333 = table56
				local SafeCallback8 = t333.SafeCallback
				local v614 = condition54
				if not v614 then
					v614 = ""
				end
				SafeCallback8(
					t333,
					"Textbox_Changed" .. "_" .. v614,
					t316.Changed,
					t316.Value
				)
			end

			if t316.Finished then
				local function f237(p144)
					if not p144 then
						return
					end
					t316:SetValue(object57.Text)
					table56:AttemptSave()
				end

				object57.FocusLost:Connect(f237)
			else
				local function f238()
					t316:SetValue(object57.Text)
					table56:AttemptSave()
				end

				object57:GetPropertyChangedSignal("Text"):Connect(f238)
			end

			local function f239()
				local v615 = v612.AbsoluteSize.X
				if object57:IsFocused() and not (object57.TextBounds.X <= v615 - 4) then
					local CursorPosition = object57.CursorPosition
					if CursorPosition ~= -1 then
						local v616 = textService:GetTextSize(
							string.sub(object57.Text, 1, CursorPosition - 1),
							object57.TextSize,
							object57.Font,
							Vector2.new(math.huge, math.huge)
						).X
						local v617 = object57.Position.X.Offset + v616
						if v617 < 2 then
							object57.Position = UDim2.fromOffset(2 - v616, 0)
						elseif v615 - 2 - 1 < v617 then
							object57.Position = UDim2.fromOffset(v615 - v616 - 2 - 1, 0)
						end
					end
				else
					object57.Position = UDim2.new(0, 2, 0, 0)
				end
			end

			task.spawn(f239)
			object57:GetPropertyChangedSignal("Text"):Connect(f239)
			object57:GetPropertyChangedSignal("CursorPosition"):Connect(f239)
			object57.FocusLost:Connect(f239)
			object57.Focused:Connect(f239)

			local function f240(p145)
				if p145.UserInputType == Enum.UserInputType.MouseButton2 then
					table56:Notify("copied to clipboard", 2.5)
					setclipboard(object57.Text)
				end
			end

			object57.InputBegan:Connect(f240)
			local t334 = table56
			local AddToRegistry34 = t334.AddToRegistry
			local t335 = { TextColor3 = "FontColor" }
			AddToRegistry34(t334, object57, t335)

			function t316:OnChanged(f82)
				t316.Changed = f82
				f82(t316.Value)
			end

			object56:AddBlank(5)
			object56:Resize()
			t316.Groupbox = object56
			if condition54 then
				t63[condition54] = t316
			end
			return t316
		end

		function t279.AddToggle(object58, condition55, p146)
			assert(p146.Text, "AddInput: Missing `Text` string.")
			local object59 = {}
			local Default3 = p146.Default
			if not Default3 then
				Default3 = false
			end
			object59.Value = Default3
			object59.Type = "Toggle"
			local v618 = p146.Callback
			if not v618 then
				v618 = function()
				end
			end
			object59.Callback = v618
			object59.Addons = {}
			object59.Risky = p146.Risky
			local Container6 = object58.Container
			local t336 = table56
			local Create68 = t336.Create
			local t337 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 20),
				ZIndex = 5,
				Parent = Container6
			}
			local v619 = Create68(t336, "Frame", t337)
			local t338 = table56
			local Create69 = t338.Create
			local t339 = {
				BackgroundColor3 = table56.OutlineColor,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				Size = UDim2.new(0, 28, 0, 14),
				ZIndex = 5,
				Parent = v619
			}
			local v620 = Create69(t338, "Frame", t339)
			local t340 = table56
			local Create70 = t340.Create
			local t341 = { CornerRadius = UDim.new(1, 0), Parent = v620 }
			Create70(t340, "UICorner", t341)
			local t342 = table56
			local AddToRegistry35 = t342.AddToRegistry
			local t343 = { BackgroundColor3 = "OutlineColor" }
			AddToRegistry35(t342, v620, t343)
			table56:AddGradient(v620)
			local t344 = table56
			local Create71 = t344.Create
			local t345 = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				Position = UDim2.new(0, 2, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				Size = UDim2.new(0, 10, 0, 10),
				ZIndex = 6,
				Parent = v620
			}
			local v621 = Create71(t344, "Frame", t345)
			local t346 = table56
			local Create72 = t346.Create
			local t347 = { CornerRadius = UDim.new(1, 0), Parent = v621 }
			Create72(t346, "UICorner", t347)
			local t348 = table56
			local Create73 = t348.Create
			local t349 = {
				Color = Color3.fromRGB(200, 200, 200),
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = v621
			}
			local v622 = Create73(t348, "UIStroke", t349)
			local t350 = table56
			local CreateLabel15 = t350.CreateLabel
			local t351 = {
				Size = UDim2.new(1, -36, 1, 0),
				Position = UDim2.new(0, 34, 0, 0),
				TextSize = 14,
				Text = p146.Text,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 6,
				Parent = v619
			}
			local v623 = CreateLabel15(t350, t351)
			local t352 = table56
			local Create74 = t352.Create
			local t353 = {
				Padding = UDim.new(0, 4),
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = v623
			}
			Create74(t352, "UIListLayout", t353)
			local t354 = table56
			local Create75 = t354.Create
			local t355 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 8,
				Parent = v619
			}
			local object60 = Create75(t354, "Frame", t355)

			function object59.UpdateColors()
				object59:Display()
			end

			local v624 = "⚠ This feature is unsafe — bans are possible (but rare) if you get clipped and reported. Use at your own risk."
			local v625 = "⚠ Only blatant if YOU clip using it. Safe in normal play, risky on camera."
			if p146.Unsafe then
				p146.Text = p146.Text .. " ⚠"
				v623.Text = p146.Text
				if type(p146.Tooltip) == "string" and 0 < #p146.Tooltip then
					p146.Tooltip = v624 .. "\n\n" .. p146.Tooltip
				else
					p146.Tooltip = v624
				end
			elseif p146.SelfClip then
				p146.Text = p146.Text .. " ⚠"
				v623.Text = p146.Text
				if type(p146.Tooltip) == "string" and 0 < #p146.Tooltip then
					p146.Tooltip = v625 .. "\n\n" .. p146.Tooltip
				else
					p146.Tooltip = v625
				end
			end
			if type(p146.Tooltip) == "string" then
				table56:AddToolTip(p146.Tooltip, object60)
			end

			function object59.Display()
				local v626 = object59.Value and table56.AccentColor or table56.OutlineColor
				local t356 = tweenService
				local Create76 = t356.Create
				local v627 = v620
				local v628 = TweenInfo.new(
					0.15,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t357 = { BackgroundColor3 = v626 }
				Create76(t356, v627, v628, t357):Play()
				local Properties3 = table56.RegistryMap[v620].Properties
				local v629 = object59.Value and "AccentColor" or "OutlineColor"
				Properties3.BackgroundColor3 = v629
				local t358 = tweenService
				local Create77 = t358.Create
				local v630 = v621
				local v631 = TweenInfo.new(
					0.15,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t359 = {}
				local v632 = object59.Value and UDim2.new(0, 16, 0.5, 0) or
					UDim2.new(0, 2, 0.5, 0)
				t359.Position = v632
				Create77(t358, v630, v631, t359):Play()
				local t360 = tweenService
				local Create78 = t360.Create
				local v633 = v622
				local v634 = TweenInfo.new(
					0.15,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t361 = {}
				local v635 = object59.Value and Color3.new(1, 1, 1) or
					Color3.fromRGB(200, 200, 200)
				t361.Color = v635
				Create78(t360, v633, v634, t361):Play()
			end

			function object59:OnChanged(f83)
				object59.Changed = f83
				f83(object59.Value)
			end

			function object59:SetRawValue(p147)
				local v636 = not not p147
				object59.Value = v636
				object59:Display()
				local _ = next
				local Addons2 = object59.Addons
				local v637 = nil
				while true do
					local object61
					v637, object61 = next(Addons2, v637)
					if v637 == nil then
						break
					end
					if object61.Type == "KeyPicker" and object61.SyncToggleState then
						object61.Toggled = v636
						object61:Update()
					end
				end
				table56:UpdateDependencyBoxes()
			end

			function object59:SetValue(p148)
				local v638 = not not p148
				object59.Value = v638
				object59:Display()
				local _ = next
				local Addons3 = object59.Addons
				local v639 = nil
				while true do
					local object62
					v639, object62 = next(Addons3, v639)
					if v639 == nil then
						break
					end
					if object62.Type == "KeyPicker" and object62.SyncToggleState then
						object62.Toggled = v638
						object62:Update()
					end
				end
				local t362 = table56
				local SafeCallback9 = t362.SafeCallback
				local v640 = condition55
				if not v640 then
					v640 = ""
				end
				SafeCallback9(
					t362,
					"Toggle_Callback" .. "_" .. v640,
					object59.Callback,
					object59.Value
				)
				local t363 = table56
				local SafeCallback10 = t363.SafeCallback
				local v641 = condition55
				if not v641 then
					v641 = ""
				end
				SafeCallback10(
					t363,
					"Toggle_Changed" .. "_" .. v641,
					object59.Changed,
					object59.Value
				)
				table56:UpdateDependencyBoxes()
			end

			local function f241(p149)
				if p149.UserInputType == Enum.UserInputType.MouseButton1 and
					not table56:MouseIsOverOpenedFrame() then
					table56:PlayClickSound()
					local v642 = not object59.Value
					if v642 and (p146.Unsafe or p146.SelfClip or object59.Risky) then
						local t364 = table56
						local ConfirmOnce = t364.ConfirmOnce
						local t365 = {
							title = "Risky feature",
							message = "Risky features can flag your account. Reports may lead to a ban. Use them at your own discretion — this warning won't appear again.",
							confirmText = "Yes, enable",
							cancelText = "Cancel"
						}

						function t365.onConfirm()
							object59:SetValue(true)
							table56:AttemptSave()
						end

						ConfirmOnce(t364, "risk_warning_global", t365)
						return
					end
					object59:SetValue(v642)
					table56:AttemptSave()
				end
			end

			object60.InputBegan:Connect(f241)
			local condition56
			if object59.Risky then
				condition56 = "Risky"
			elseif p146.Unsafe then
				condition56 = "Unsafe"
			else
				condition56 = nil
				if p146.SelfClip then
					condition56 = "SelfClip"
				end
			end
			object59.RiskTier = condition56

			function object59.ApplyRiskColor()
				if not condition56 then
					return
				end
				table56:RemoveFromRegistry(v623)
				local condition57
				if table56.ShowRiskColors == false then
					v623.TextColor3 = table56.FontColor
					local t366 = table56
					local AddToRegistry36 = t366.AddToRegistry
					local t367 = { TextColor3 = "FontColor" }
					AddToRegistry36(t366, v623, t367)
				else
					condition57 = condition56 == "Risky"
					if condition57 then
						condition57 = "RiskColor"
					end
					if not condition57 then
						condition57 = condition56 == "Unsafe"
						if condition57 then
							condition57 = "UnsafeColor"
						end
					end
					if not condition57 then
						condition57 = "SelfClipColor"
					end
					v623.TextColor3 = table56[condition57]
					local t368 = table56
					local AddToRegistry37 = t368.AddToRegistry
					local t369 = { TextColor3 = condition57 }
					AddToRegistry37(t368, v623, t369)
				end
			end

			object59.ApplyRiskColor()
			local v643 = table56._RiskToggles
			if not v643 then
				v643 = {}
			end
			table56._RiskToggles = v643
			if condition56 then
				table56._RiskToggles[#table56._RiskToggles + 1] = object59
			end
			object59:Display()
			local AddBlank = object58.AddBlank
			local BlankSize = p146.BlankSize
			if not BlankSize then
				BlankSize = 7
			end
			AddBlank(object58, BlankSize)
			object58:Resize()
			object59.TextLabel = v623
			object59.Container = Container6
			object59.Groupbox = object58
			setmetatable(object59, t138)
			if condition55 then
				t62[condition55] = object59
			end
			table56:UpdateDependencyBoxes()
			return object59
		end

		function t279.AddSlider(object63, condition58, p150)
			assert(p150.Default, "AddSlider: Missing default value.")
			assert(p150.Text, "AddSlider: Missing slider text.")
			assert(p150.Min, "AddSlider: Missing minimum value.")
			assert(p150.Max, "AddSlider: Missing maximum value.")
			assert(p150.Rounding, "AddSlider: Missing rounding value.")
			local object64 = {
				Value = p150.Default,
				Min = p150.Min,
				Max = p150.Max,
				Rounding = p150.Rounding,
				MaxSize = 232,
				Type = "Slider"
			}
			local v644 = p150.Callback
			if not v644 then
				v644 = function()
				end
			end
			object64.Callback = v644
			local Container7 = object63.Container
			local f84 = nil
			if not p150.Compact then
				local t370 = table56
				local CreateLabel16 = t370.CreateLabel
				local t371 = {
					Size = UDim2.new(1, 0, 0, 10),
					TextSize = 14,
					Text = p150.Text,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Bottom,
					ZIndex = 5,
					Parent = Container7
				}
				CreateLabel16(t370, t371)
				object63:AddBlank(3)
				f84 = 10
			end
			local t372 = table56
			local Create79 = t372.Create
			local t373 = {
				BackgroundColor3 = table56.BackgroundColor,
				BorderSizePixel = 0,
				Size = UDim2.new(1, -4, 0, 14),
				ZIndex = 5,
				Parent = Container7
			}
			local object65 = Create79(t372, "Frame", t373)
			local t374 = table56
			local Create80 = t374.Create
			local t375 = { CornerRadius = UDim.new(0, 2), Parent = object65 }
			Create80(t374, "UICorner", t375)
			local t376 = table56
			local AddToRegistry38 = t376.AddToRegistry
			local t377 = { BackgroundColor3 = "BackgroundColor" }
			AddToRegistry38(t376, object65, t377)
			table56:AddGradient(object65)
			local t378 = table56
			local Create81 = t378.Create
			local t379 = {
				BackgroundColor3 = table56.AccentColor,
				BorderSizePixel = 0,
				Size = UDim2.new(0, 0, 1, 0),
				ZIndex = 7,
				Parent = object65
			}
			local v645 = Create81(t378, "Frame", t379)
			local t380 = table56
			local Create82 = t380.Create
			local t381 = {}
			f84 = UDim.new(0, 2)
			t381.CornerRadius = f84
			t381.Parent = v645
			Create82(t380, "UICorner", t381)
			table56:AddGradient(v645)
			local t382 = table56
			local AddToRegistry39 = t382.AddToRegistry
			local t383 = { BackgroundColor3 = "AccentColor" }
			AddToRegistry39(t382, v645, t383)
			local t384 = table56
			local Create83 = t384.Create
			local t385 = { BackgroundTransparency = 1, BorderSizePixel = 0 }
			f84 = Vector2.new(0.5, 0.5)
			t385.AnchorPoint = f84
			f84 = UDim2.new(1, 0, 0.5, 0)
			t385.Position = f84
			f84 = UDim2.new(0, 0, 0, 0)
			t385.Size = f84
			t385.ZIndex = 8
			t385.Parent = v645
			local v646 = Create83(t384, "Frame", t385)
			local t386 = table56
			local CreateLabel17 = t386.CreateLabel
			local t387 = {}
			f84 = UDim2.new(1, 0, 1, 0)
			t387.Size = f84
			t387.TextSize = 13
			t387.Text = "Infinite"
			f84 = Color3.fromRGB(180, 180, 180)
			t387.TextColor3 = f84
			t387.ZIndex = 9
			t387.Parent = object65
			local object66 = CreateLabel17(t386, t387)
			v645.ClipsDescendants = true
			local t388 = table56
			local CreateLabel18 = t388.CreateLabel
			f84 = {}
			f84.Position = UDim2.new(0, 0, 0, 0)
			f84.Size = UDim2.new(0, 0, 1, 0)
			f84.TextSize = 13
			f84.Text = "Infinite"
			f84.TextColor3 = Color3.fromRGB(30, 30, 30)
			f84.ZIndex = 10
			f84.Parent = v645
			local v647 = CreateLabel18(t388, f84)
			local object67 = table56
			f84 = object67
			object67.RemoveFromRegistry(f84, v647)

			local function f242()
				v647.Size = UDim2.new(0, object65.AbsoluteSize.X, 1, 0)
			end

			f84 = f242
			f84()
			f84 = object65:GetPropertyChangedSignal("AbsoluteSize")
			local v648 = f84
			f84 = f84.Connect
			f84(v648, f242)
			f84 = object65:GetPropertyChangedSignal("AbsoluteSize")
			local v649 = f84
			f84 = f84.Connect

			local function f243()
				local v650 = object65.AbsoluteSize.X
				if 0 < v650 then
					object64.MaxSize = v650
					object64:Display()
				end
			end

			f84(v649, f243)
			f84 = table56
			local v651 = f84
			f84 = f84.OnHighlight
			local t389 = { BackgroundColor3 = "OutlineColor" }
			local t390 = { BackgroundColor3 = "BackgroundColor" }
			f84(v651, object65, object65, t389, t390)
			f84 = false

			local function f244(p151)
				if p151.UserInputType ~= Enum.UserInputType.MouseButton2 then
					return
				end
				if f84 then
					return
				end
				f84 = true
				local t391 = table56
				local Create84 = t391.Create
				local t392 = {
					BackgroundColor3 = Color3.fromRGB(30, 30, 30),
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 1, 0),
					FontFace = table56.Font,
					TextSize = 13,
					TextColor3 = Color3.new(1, 1, 1),
					Text = tostring(object64.Value),
					ClearTextOnFocus = true,
					ZIndex = 15,
					Parent = object65
				}
				local object68 = Create84(t391, "TextBox", t392)
				local t393 = table56
				local Create85 = t393.Create
				local t394 = { CornerRadius = UDim.new(0, 2), Parent = object68 }
				Create85(t393, "UICorner", t394)

				local function f245()
					object68:CaptureFocus()
				end

				task.defer(f245)

				local function f246(condition59)
					if condition59 then
						local condition60 = tonumber(object68.Text)
						if condition60 then
							object64:SetValue(condition60)
							table56:AttemptSave()
						end
					end
					object68:Destroy()
					f84 = false
				end

				object68.FocusLost:Connect(f246)
			end

			object66.InputBegan:Connect(f244)
			local _ = type
			local Tooltip = p150.Tooltip
			local v652 = Tooltip
			local f247 = f244
			local v653 = t389
			local v654 = t390
			if type(Tooltip) == "string" then
				local t395 = table56
				local AddToolTip = t395.AddToolTip
				local Tooltip2 = p150.Tooltip
				AddToolTip(t395, Tooltip2, object65)
				v652 = t395
				f247 = Tooltip2
				v653 = object65
				v654 = t390
			end

			v652 = function()
				v645.BackgroundColor3 = table56.AccentColor
				v645.BorderColor3 = table56.AccentColorDark
			end

			object64.UpdateColors = v652

			v652 = function()
				local Suffix = p150.Suffix
				if not Suffix then
					Suffix = ""
				end
				local v655
				if p150.Compact then
					v655 = p150.Text .. ": " .. object64.Value .. Suffix
				elseif p150.HideMax then
					v655 = string.format("%s", object64.Value .. Suffix)
				else
					v655 = string.format(
						"%s/%s",
						object64.Value .. Suffix,
						object64.Max .. Suffix
					)
				end
				object66.Text = v655
				v647.Text = v655
				local v656 = math.ceil(table56:MapValue(
					object64.Value,
					object64.Min,
					object64.Max,
					0,
					object64.MaxSize
				))
				local t396 = tweenService
				local Create86 = t396.Create
				local v657 = v645
				local v658 = TweenInfo.new(
					0.12,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t397 = { Size = UDim2.new(0, v656, 1, 0) }
				Create86(t396, v657, v658, t397):Play()
				local v659
				v659 = v656 == object64.MaxSize
				if not v659 then
					v659 = v656 == 0
				end
				v646.Visible = not v659
			end

			object64.Display = v652

			v652 = function(_, f85)
				object64.Changed = f85
				f85(object64.Value)
			end

			object64.OnChanged = v652

			local function f248(p152)
				if object64.Rounding == 0 then
					return (math.floor(p152))
				end
				return (tonumber(string.format("%." .. object64.Rounding .. "f", p152)))
			end

			v652 = "GetValueFromXOffset"

			f247 = function(_, p153)
				return (f248(table56:MapValue(
					p153,
					0,
					object64.MaxSize,
					object64.Min,
					object64.Max
				)))
			end

			object64.GetValueFromXOffset = f247
			v652 = "SetRawValue"

			f247 = function(_, token5)
				local v660 = tonumber(token5)
				if not v660 then
					return
				end
				object64.Value = math.clamp(v660, object64.Min, object64.Max)
				object64:Display()
			end

			object64.SetRawValue = f247
			v652 = "SetValue"

			f247 = function(_, token6)
				local v661 = tonumber(token6)
				if not v661 then
					return
				end
				object64.Value = math.clamp(v661, object64.Min, object64.Max)
				object64:Display()
				local t398 = table56
				local SafeCallback11 = t398.SafeCallback
				local v662 = condition58
				if not v662 then
					v662 = ""
				end
				SafeCallback11(
					t398,
					"Slider_Callback" .. "_" .. v662,
					object64.Callback,
					object64.Value
				)
				local t399 = table56
				local SafeCallback12 = t399.SafeCallback
				local v663 = condition58
				if not v663 then
					v663 = ""
				end
				SafeCallback12(
					t399,
					"Slider_Changed" .. "_" .. v663,
					object64.Changed,
					object64.Value
				)
			end

			object64.SetValue = f247
			v652 = 0.01
			f247 = false
			v653 = 0
			v654 = 0

			local function f249(p154)
				if p154.UserInputType == Enum.UserInputType.MouseButton1 and
					not table56:MouseIsOverOpenedFrame() then
					table56:PlayClickSound()
					f247 = true
					local v664 = math.clamp(
						GetMouse.X - object65.AbsolutePosition.X,
						0,
						object64.MaxSize
					)
					object64.Value = object64:GetValueFromXOffset(v664)
					object64:Display()
					v653 = GetMouse.X
					v654 = v664
					local v665 = condition58
					if not v665 then
						v665 = ""
					end
					local v666 = "Slider_Callback_" .. v665
					local v667 = condition58
					if not v667 then
						v667 = ""
					end
					local v668 = "Slider_Changed_" .. v667
					table56:SafeCallback(v666, object64.Callback, object64.Value)
					table56:SafeCallback(v668, object64.Changed, object64.Value)

					local function f250()
						local GetValueFromXOffset = object64:GetValueFromXOffset((math.clamp(
							v654 + (GetMouse.X - v653),
							0,
							object64.MaxSize
						)))
						local Value4 = object64.Value
						object64.Value = GetValueFromXOffset
						object64:Display()
						if GetValueFromXOffset ~= Value4 then
							table56:SafeCallback(v666, object64.Callback, object64.Value)
							table56:SafeCallback(v668, object64.Changed, object64.Value)
						end
					end

					v394 = f250
				end
				if p154.KeyCode == Enum.KeyCode.Minus then
					v652 = math.max(v652 / 10, 1e-05)
				end
				if p154.KeyCode == Enum.KeyCode.Equals and v652 * 10 <= object64.Max then
					v652 = v652 * 10
				end
				if p154.KeyCode == Enum.KeyCode.Right then
					object64:SetValue(object64.Value + v652)
				end
				if p154.KeyCode == Enum.KeyCode.Left then
					object64:SetValue(object64.Value - v652)
				end
			end

			object65.InputBegan:Connect(f249)

			local function f251(p155)
				if p155.UserInputType == Enum.UserInputType.MouseButton1 then
					f247 = false
					v394 = nil
					table56:AttemptSave()
				end
			end

			object65.InputEnded:Connect(f251)
			object64:Display()
			local v669 = object65.AbsoluteSize.X
			if 0 < v669 then
				object64.MaxSize = v669
				object64:Display()
			end
			local AddBlank2 = object63.AddBlank
			local BlankSize2 = p150.BlankSize
			if not BlankSize2 then
				BlankSize2 = 6
			end
			AddBlank2(object63, BlankSize2)
			object63:Resize()
			object64.Text = p150.Text
			object64.OuterFrame = object65
			object64.Groupbox = object63
			if condition58 then
				t63[condition58] = object64
			end
			return object64
		end

		function t279.AddDropdown(object69, condition61, p156)
			if p156.SpecialType == "Player" then
				p156.Values = f167()
				p156.AllowNull = true
			elseif p156.SpecialType == "Team" then
				p156.Values = f169()
				p156.AllowNull = true
			end
			assert(p156.Values, "AddDropdown: Missing dropdown value list.")
			local _ = assert
			local v670 = p156.AllowNull
			if not v670 then
				v670 = p156.Default
			end
			assert(
				v670,
				"AddDropdown: Missing default value. Pass `AllowNull` as true if this was intentional."
			)
			if not p156.Text then
				p156.Compact = true
			end
			local object70 = { Values = p156.Values }
			local condition62 = p156.Multi
			if condition62 then
				condition62 = {}
			end
			object70.Value = condition62
			local SaveValues = p156.SaveValues
			if not SaveValues then
				SaveValues = false
			end
			object70.SaveValues = SaveValues
			object70.Multi = p156.Multi
			object70.Type = "Dropdown"
			object70.SpecialType = p156.SpecialType
			local v671 = p156.Callback
			if not v671 then
				v671 = function()
				end
			end
			object70.Callback = v671
			local Container8 = object69.Container
			local v672 = 0
			if not p156.Compact then
				local t400 = table56
				local CreateLabel19 = t400.CreateLabel
				local t401 = {
					Size = UDim2.new(1, 0, 0, 10),
					TextSize = 14,
					Text = p156.Text,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Bottom,
					ZIndex = 5,
					Parent = Container8
				}
				CreateLabel19(t400, t401)
				object69:AddBlank(3)
			end
			local _ = next
			local v673, v674
			v674, v673 = Container8:GetChildren()
			while true do
				local object71
				v673, object71 = next(v674, v673)
				if v673 == nil then
					break
				end
				if not object71:IsA("UIListLayout") then
					v672 = v672 + object71.Size.Y.Offset
				end
			end
			local t402 = table56
			local Create87 = t402.Create
			local t403 = {
				BackgroundColor3 = table56.BackgroundColor,
				BorderSizePixel = 0,
				Size = UDim2.new(1, -4, 0, 24),
				ZIndex = 5,
				Parent = Container8
			}
			local object72 = Create87(t402, "Frame", t403)
			local t404 = table56
			local Create88 = t404.Create
			local t405 = { CornerRadius = UDim.new(0, 2), Parent = object72 }
			Create88(t404, "UICorner", t405)
			local t406 = table56
			local AddToRegistry40 = t406.AddToRegistry
			local t407 = { BackgroundColor3 = "BackgroundColor" }
			AddToRegistry40(t406, object72, t407)
			table56:AddGradient(object72)
			local t408 = table56
			local Create89 = t408.Create
			local t409 = {
				AnchorPoint = Vector2.new(0, 0.5),
				BackgroundTransparency = 1,
				Position = UDim2.new(1, -18, 0.5, 0),
				Size = UDim2.new(0, 12, 0, 12),
				Image = "http://www.roblox.com/asset/?id=6282522798",
				ZIndex = 8,
				Parent = object72
			}
			local v675 = Create89(t408, "ImageLabel", t409)
			local t410 = table56
			local CreateLabel20 = t410.CreateLabel
			local t411 = {
				Position = UDim2.new(0, 8, 0, 0),
				Size = UDim2.new(1, -24, 1, 0),
				TextSize = 13,
				Text = "--",
				TextXAlignment = Enum.TextXAlignment.Left,
				TextWrapped = true,
				ZIndex = 7,
				Parent = object72
			}
			local v676 = CreateLabel20(t410, t411)
			local t412 = table56
			local OnHighlight5 = t412.OnHighlight
			local t413 = { BackgroundColor3 = "OutlineColor" }
			local t414 = { BackgroundColor3 = "BackgroundColor" }
			OnHighlight5(t412, object72, object72, t413, t414)
			local f86 = t413
			if type(p156.Tooltip) == "string" then
				table56:AddToolTip(p156.Tooltip, object72)
				f86 = t413
			end
			local t415 = table56
			local Create90 = t415.Create
			f86 = "Frame"
			local t416 = {
				BackgroundColor3 = table56.BackgroundColor,
				BorderSizePixel = 0,
				ZIndex = 20,
				Visible = false,
				ClipsDescendants = true,
				Name = "ListOuter",
				Parent = v391
			}
			local v677 = Create90(t415, f86, t416)
			local t417 = table56
			f86 = t417
			local Create91 = t417.Create
			local t418 = { CornerRadius = UDim.new(0, 2), Parent = v677 }
			Create91(f86, "UICorner", t418)
			local t419 = table56
			f86 = t419
			local Create92 = t419.Create
			local t420 = {
				Color = table56.OutlineColor,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = v677
			}
			local v678 = Create92(f86, "UIStroke", t420)
			f86 = table56
			local v679 = f86
			f86 = f86.AddToRegistry
			local t421 = { BackgroundColor3 = "BackgroundColor" }
			f86(v679, v677, t421)
			f86 = table56
			local v680 = f86
			f86 = f86.AddToRegistry
			local t422 = { Color = "OutlineColor" }
			f86(v680, v678, t422)
			f86 = table56
			local v681 = f86
			f86 = f86.Create
			local t423 = {}
			local new3 = NumberSequence.new
			local v682 = table.create(2)
			local new4 = NumberSequenceKeypoint.new
			v682[1] = new4(0, 0) -- FIX: keypoints dropped from constructor
			v682[2] = new4(1, 0.15) -- FIX: 2nd keypoint lost; mirrors AddGradient
			t423.Transparency = new3(v682)
			t423.Rotation = 90
			t423.Parent = v677
			f86(v681, "UIGradient", t423)
			f86 = nil

			local function f87()
				if not v677.Visible then
					return
				end
				v677.Position = UDim2.fromOffset(
					object72.AbsolutePosition.X,
					object72.AbsolutePosition.Y + object72.Size.Y.Offset + 2
				)
			end

			local v683 = 8
			local v684 = 20

			local function f88(p157)
				if not p157 then
					p157 = v683 * 22 + 2
				end
				f86 = UDim2.fromOffset(object72.AbsoluteSize.X, p157 + v684)
				if v677.Visible then
					v677.Size = f86
				end
			end

			f87()
			f88()
			object72:GetPropertyChangedSignal("AbsolutePosition"):Connect(f87)
			local t424 = table56
			local Create93 = t424.Create
			local t425 = {
				BackgroundColor3 = table56.BackgroundColor,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 20),
				Position = UDim2.new(0, 0, 0, 0),
				ZIndex = 23,
				PlaceholderText = "Search...",
				Text = "",
				TextSize = 13,
				TextColor3 = table56.FontColor,
				PlaceholderColor3 = Color3.fromRGB(100, 100, 100),
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				Parent = v677
			}
			local object73 = Create93(t424, "TextBox", t425)
			local t426 = table56
			local AddToRegistry41 = t426.AddToRegistry
			local t427 = { BackgroundColor3 = "BackgroundColor", TextColor3 = "FontColor" }
			AddToRegistry41(t426, object73, t427)
			local t428 = table56
			local Create94 = t428.Create
			local t429 = { PaddingLeft = UDim.new(0, 8), Parent = object73 }
			Create94(t428, "UIPadding", t429)
			local t430 = table56
			local Create95 = t430.Create
			local t431 = {
				BackgroundColor3 = table56.OutlineColor,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 1),
				Position = UDim2.new(0, 0, 1, -1),
				ZIndex = 22,
				Parent = object73
			}
			local v685 = Create95(t430, "Frame", t431)
			local t432 = table56
			local AddToRegistry42 = t432.AddToRegistry
			local t433 = { BackgroundColor3 = "OutlineColor" }
			AddToRegistry42(t432, v685, t433)
			local t434 = table56
			local Create96 = t434.Create
			local t435 = {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				CanvasSize = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(1, 0, 1, -20),
				Position = UDim2.new(0, 0, 0, 20),
				ZIndex = 21,
				Parent = v677,
				TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				ScrollBarThickness = 3,
				ScrollBarImageColor3 = table56.AccentColor
			}
			local v686 = Create96(t434, "ScrollingFrame", t435)
			local t436 = table56
			local AddToRegistry43 = t436.AddToRegistry
			local t437 = { ScrollBarImageColor3 = "AccentColor" }
			AddToRegistry43(t436, v686, t437)
			local t438 = table56
			local Create97 = t438.Create
			local t439 = {
				Padding = UDim.new(0, 0),
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = v686
			}
			Create97(t438, "UIListLayout", t439)

			function object70.Display()
				local Values2 = object70.Values
				local object74 = ""
				local v687
				if p156.Multi then
					local _ = next
					local v688 = nil
					while true do
						local key30
						v688, key30 = next(Values2, v688)
						if v688 == nil then
							break
						end
						if object70.Value[key30] then
							object74 = object74 .. key30 .. ", "
						end
					end
					v687 = object74:sub(1, #object74 - 2)
				else
					v687 = object70.Value
					if not v687 then
						v687 = ""
					end
				end
				local v689
				v689 = v687 == "" and "--" or v687
				v676.Text = v689
			end

			function object70.GetActiveValues()
				if not p156.Multi then
					local v690 = object70.Value and 1 or 0
					return v690
				end
				local v691 = 0
				local _ = next
				local Value5 = object70.Value
				local v692 = nil
				while true do
					local _
					v692, _ = next(Value5, v692)
					if v692 == nil then
						break
					end
					v691 = v691 + 1
				end
				return v691
			end

			local v692 = 8

			function object70.BuildDropdownList(...)
				local Values3 = object70.Values
				local t440 = {}
				local _ = next
				local v693, v694
				v694, v693 = v686:GetChildren()
				while true do
					local object75
					v693, object75 = next(v694, v693)
					if v693 == nil then
						break
					end
					if not object75:IsA("UIListLayout") then
						object75:Destroy()
					end
				end
				local v695 = 0
				local v696 = object73 and object73.Text:lower() or ""
				local _ = next
				local v697, f89
				while true do
					local _continue12 = false
					local object76
					v697, object76 = next(Values3, v697)
					if v697 == nil then
						break
					end
					if v696 ~= "" then
						f89 = 1
						if not object76:lower():find(v696, f89, true) then
							_continue12 = true
						end
					end
					if _continue12 then
						continue
					end
					local object77 = {}
					v695 = v695 + 1
					local t441 = table56
					local Create98 = t441.Create
					f89 = "Frame"
					local t442 = {
						BackgroundColor3 = table56.BackgroundColor,
						BorderSizePixel = 0,
						Size = UDim2.new(1, -1, 0, 22),
						ZIndex = 23,
						Active = true,
						Parent = v686
					}
					local v698 = Create98(t441, f89, t442)
					local t443 = table56
					f89 = t443
					local AddToRegistry44 = t443.AddToRegistry
					local t444 = { BackgroundColor3 = "BackgroundColor" }
					AddToRegistry44(f89, v698, t444)
					local t445 = table56
					f89 = t445
					local CreateLabel21 = t445.CreateLabel
					local t446 = {
						Active = false,
						Size = UDim2.new(1, -10, 1, 0),
						Position = UDim2.new(0, 8, 0, 0),
						TextSize = 13,
						Text = object76,
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 25,
						Parent = v698
					}
					local object78 = CreateLabel21(f89, t446)
					f89 = table56
					local v699 = f89
					f89 = f89.OnHighlight
					local t447 = { BackgroundColor3 = "OutlineColor" }
					local t448 = { BackgroundColor3 = "BackgroundColor" }
					f89(v699, v698, v698, t447, t448)
					f89 = nil
					local sel78 -- FIX: was the shared register f89; each option needs its own selected flag
					if p156.Multi then
						sel78 = object70.Value[object76]
					else
						sel78 = object70.Value == object76
					end
					local v700 = object76
					local v701 = object78

					function object77.UpdateButton()
						local v702
						if p156.Multi then
							sel78 = object70.Value[v700]
						else
							v702 = object70.Value == v700
							sel78 = v702
						end
						local t449 = tweenService
						local Create99 = t449.Create
						local v703 = v701
						local v704 = TweenInfo.new(
							0.12,
							Enum.EasingStyle.Quad,
							Enum.EasingDirection.Out
						)
						local t450 = {}
						local v705 = sel78 and Color3.new(1, 1, 1) or
							Color3.fromRGB(140, 140, 140)
						t450.TextColor3 = v705
						Create99(t449, v703, v704, t450):Play()
						local Properties4 = table56.RegistryMap[v701].Properties
						local v706 = sel78 and "AccentColor" or "FontColor"
						Properties4.TextColor3 = v706
					end

					local v707 = object76
					local v708 = object77
					local v709 = v697

					local function f252(p158)
						if p158.UserInputType == Enum.UserInputType.MouseButton1 then
							table56:PlayClickSound()
							local v710 = not sel78
							if not (object70:GetActiveValues() == 1 and not v710 and not p156.AllowNull) then
								if p156.Multi then
									sel78 = v710
									if sel78 then
										object70.Value[v707] = true
									else
										object70.Value[v707] = nil
									end
								else
									sel78 = v710
									if sel78 then
										object70.Value = v707
									else
										object70.Value = nil
									end
									local _ = next
									local v711 = t440
									local v712 = nil
									while true do
										local object79
										v712, object79 = next(v711, v712)
										if v712 == nil then
											break
										end
										object79:UpdateButton()
									end
									table56:UpdateDependencyBoxes()
								end
								v708:UpdateButton()
								object70:Display()
								local t451 = table56
								local SafeCallback13 = t451.SafeCallback
								local v713 = v709
								if not v713 then
									v713 = ""
								end
								SafeCallback13(
									t451,
									"Dropdown_Callback" .. "_" .. v713,
									object70.Callback,
									object70.Value
								)
								local t452 = table56
								local SafeCallback14 = t452.SafeCallback
								local v714 = v709
								if not v714 then
									v714 = ""
								end
								SafeCallback14(
									t452,
									"Dropdown_Changed" .. "_" .. v714,
									object70.Changed,
									object70.Value
								)
								table56:AttemptSave()
							end
						end
					end

					object78.InputBegan:Connect(f252)
					object77:UpdateButton()
					object70:Display()
					t440[v698] = object77
				end
				v686.CanvasSize = UDim2.fromOffset(0, v695 * 22 + 1)
				f88(math.clamp(v695 * 22, 0, v692 * 22) + 1)
			end

			local function f253()
				if object73:IsFocused() then
					table56:PlayTypeSound()
				end
				object70:BuildDropdownList()
			end

			object73:GetPropertyChangedSignal("Text"):Connect(f253)

			function object70:SetValues(condition63)
				if condition63 then
					object70.Values = condition63
				end
				object70:BuildDropdownList()
			end

			local v715 = 8
			local v716 = 20

			function object70.OpenDropdown()
				object73.Text = ""
				v677.Position = UDim2.fromOffset(
					object72.AbsolutePosition.X,
					object72.AbsolutePosition.Y + object72.Size.Y.Offset + 2
				)
				local t453 = f86
				if not t453 then
					t453 = UDim2.fromOffset(object72.AbsoluteSize.X, v715 * 22 + 2 + v716)
				end
				v677.Size = UDim2.fromOffset(t453.X.Offset, 0)
				v677.Visible = true
				table56.OpenedFrames[v677] = true
				local t454 = tweenService
				local f90 = t454.Create
				local v717 = v677
				local v718 = TweenInfo.new(
					0.15,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t455 = { Size = t453 }
				f90(t454, v717, v718, t455):Play()
				local t456 = tweenService
				local f91 = t456.Create
				local v719 = v675
				local v720 = TweenInfo.new(
					0.15,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t457 = { Rotation = 180 }
				f91(t456, v719, v720, t457):Play()
			end

			function object70.CloseDropdown()
				object73:ReleaseFocus()
				table56.OpenedFrames[v677] = nil
				local t458 = tweenService
				local f92 = t458.Create
				local v721 = v677
				local v722 = TweenInfo.new(
					0.1,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t459 = { Size = UDim2.fromOffset(v677.Size.X.Offset, 0) }
				f92(t458, v721, v722, t459):Play()
				local t460 = tweenService
				local f93 = t460.Create
				local v723 = v675
				local v724 = TweenInfo.new(
					0.1,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t461 = { Rotation = 0 }
				f93(t460, v723, v724, t461):Play()

				local function f254()
					v677.Visible = false
				end

				task.delay(0.1, f254)
			end

			function object70:OnChanged(f94)
				object70.Changed = f94
				f94(object70.Value)
			end

			function object70:SetRawValue(condition64)
				if object70.Multi then
					local t462 = {}
					local _ = next
					local v725 = nil
					while true do
						local _
						v725, _ = next(condition64, v725)
						if v725 == nil then
							break
						end
						if table.find(object70.Values, v725) then
							t462[v725] = true
						end
					end
					object70.Value = t462
				elseif condition64 then
					if table.find(object70.Values, condition64) then
						object70.Value = condition64
					end
				else
					object70.Value = nil
				end
				object70:BuildDropdownList()
			end

			function object70:SetValue(condition65)
				if object70.Multi then
					local t463 = {}
					local _ = next
					local v726 = nil
					while true do
						local _
						v726, _ = next(condition65, v726)
						if v726 == nil then
							break
						end
						if table.find(object70.Values, v726) then
							t463[v726] = true
						end
					end
					object70.Value = t463
				elseif condition65 then
					if table.find(object70.Values, condition65) then
						object70.Value = condition65
					end
				else
					object70.Value = nil
				end
				object70:BuildDropdownList()
				local t464 = table56
				local SafeCallback15 = t464.SafeCallback
				local v727 = condition61
				if not v727 then
					v727 = ""
				end
				SafeCallback15(
					t464,
					"Dropdown_Callback" .. "_" .. v727,
					object70.Callback,
					object70.Value
				)
				local t465 = table56
				local SafeCallback16 = t465.SafeCallback
				local v728 = condition61
				if not v728 then
					v728 = ""
				end
				SafeCallback16(
					t465,
					"Dropdown_Changed" .. "_" .. v728,
					object70.Changed,
					object70.Value
				)
			end

			local function f255(p159)
				if p159.UserInputType == Enum.UserInputType.MouseButton1 and
					not table56:MouseIsOverOpenedFrame() then
					table56:PlayClickSound()
					if v677.Visible then
						object70:CloseDropdown()
					else
						object70:OpenDropdown()
					end
				end
			end

			object72.InputBegan:Connect(f255)

			local function f256(p160)
				if p160.UserInputType == Enum.UserInputType.MouseButton1 then
					local AbsolutePosition6 = v677.AbsolutePosition
					local AbsoluteSize7 = v677.AbsoluteSize
					if GetMouse.X < AbsolutePosition6.X or
						AbsolutePosition6.X + AbsoluteSize7.X < GetMouse.X or
						(GetMouse.Y < AbsolutePosition6.Y - 20 - 1 or
							AbsolutePosition6.Y + AbsoluteSize7.Y < GetMouse.Y) then
						object70:CloseDropdown()
					end
				end
			end

			t71[#t71 + 1] = f256

			local function f257()
				if object72.Parent then
					return
				end
				local key31 = #t71 - -1
				while true do
					key31 = key31 + -1
					if not (1 <= key31) then
						break
					end
					if t71[key31] == f256 then
						table.remove(t71, key31)
					end
				end
			end

			object72.AncestryChanged:Connect(f257)
			object70:BuildDropdownList()
			object70:Display()
			local stack6 = {}
			local v729 = type(p156.Default)
			new4(1, 0.35)
			if v729 == "string" then
				local condition66 = table.find(object70.Values, p156.Default)
				if condition66 then
					table.insert(stack6, condition66)
				end
			elseif type(p156.Default) == "table" then
				local _ = next
				local Default4 = p156.Default
				local v730 = nil
				while true do
					local v731
					v730, v731 = next(Default4, v730)
					if v730 == nil then
						break
					end
					local condition67 = table.find(object70.Values, v731)
					if condition67 then
						table.insert(stack6, condition67)
					end
				end
			elseif type(p156.Default) == "number" and object70.Values[p156.Default] ~= nil then
				table.insert(stack6, p156.Default)
			end
			if next(stack6) then
				for index14 = 1, #stack6 do
					local key32 = stack6[index14]
					if p156.Multi then
						object70.Value[object70.Values[key32]] = true
					else
						object70.Value = object70.Values[key32]
					end
					if not p156.Multi then
						break
					end
				end
				object70:BuildDropdownList()
				object70:Display()
			end
			local AddBlank3 = object69.AddBlank
			local BlankSize3 = p156.BlankSize
			if not BlankSize3 then
				BlankSize3 = 5
			end
			AddBlank3(object69, BlankSize3)
			object69:Resize()
			object70.Text = p156.Text
			object70.OuterFrame = object72
			object70.Groupbox = object69
			if condition61 then
				t63[condition61] = object70
			end
			return object70
		end

		function t279:AddDependencyBox()
			local t466 = {
				Dependencies = {}
			}
			local Container9 = self.Container
			local t467 = table56
			local f95 = t467.Create
			local t468 = { BackgroundTransparency = 1 }
			local v732 = UDim2.new(1, 0, 0, 0)
			t468.Size = v732
			t468.Parent = Container9
			local v733 = f95(t467, "Frame", t468)
			local t469 = table56
			local f96 = t469.Create
			v732 = { BackgroundTransparency = 1 }
			v732.Size = UDim2.new(1, 0, 0, 0)
			v732.ClipsDescendants = true
			v732.Visible = false
			v732.Parent = Container9
			local object80 = f96(t469, "Frame", v732)
			local t470 = table56
			local f97 = t470.Create
			v732 = "Frame"
			local t471 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 10000),
				Visible = true,
				Parent = object80
			}
			local v734 = f97(t470, v732, t471)
			local t472 = table56
			v732 = t472
			local f98 = t472.Create
			local t473 = { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 2), Parent = v734 }
			f98(v732, "Frame", t473)
			local t474 = table56
			v732 = t474
			local f99 = t474.Create
			local t475 = {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = v734
			}
			local object81 = f99(v732, "UIListLayout", t475)
			v732 = false

			function t466.Resize()
				if v732 then
					return
				end
				object80.Size = UDim2.new(1, 0, 0, object81.AbsoluteContentSize.Y)
				self:Resize()
			end

			function t466.ForceSnap()
				v732 = false
				local condition68 = true
				local _ = next
				local v735 = t466.Dependencies
				if not v735 then
					v735 = {}
				end
				local v736 = nil
				while true do
					local t476
					v736, t476 = next(v735, v736)
					if v736 == nil then
						break
					end
					local t477 = t476[1]
					local v737 = t476[2]
					if t477.Type == "Toggle" and t477.Value ~= v737 then
						condition68 = false
						break
					end
					if t477.Type == "Dropdown" and t477.Value ~= v737 then
						condition68 = false
						break
					end
				end
				if condition68 then
					v733.Size = UDim2.new(1, 0, 0, 2)
					object80.Visible = true
					object80.Size = UDim2.new(1, 0, 0, object81.AbsoluteContentSize.Y)
				else
					v733.Size = UDim2.new(1, 0, 0, 0)
					object80.Visible = false
					object80.Size = UDim2.new(1, 0, 0, 0)
				end
				self:Resize()
			end

			local function f258()
				t466:Resize()
			end

			object81:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(f258)

			local function f259()
				if not v732 then
					t466:Resize()
				end
			end

			object80:GetPropertyChangedSignal("Visible"):Connect(f259)

			function t466.Update()
				local v738 = true
				local _ = next
				local Dependencies = t466.Dependencies
				local v739 = nil
				while true do
					local t478
					v739, t478 = next(Dependencies, v739)
					if v739 == nil then
						break
					end
					local t479 = t478[1]
					local v740 = t478[2]
					if t479.Type == "Toggle" and t479.Value ~= v740 then
						v738 = false
						break
					end
					if t479.Type == "Dropdown" and t479.Value ~= v740 then
						v738 = false
						break
					end
				end
				if v738 and not object80.Visible then
					v732 = true
					v733.Size = UDim2.new(1, 0, 0, 2)
					object80.Size = UDim2.new(1, 0, 0, 0)
					object80.Visible = true

					local function f260()
						local v741 = object81.AbsoluteContentSize.Y
						local v742 = TweenInfo.new(
							0.2,
							Enum.EasingStyle.Quad,
							Enum.EasingDirection.Out
						)
						object80.Size = UDim2.new(1, 0, 0, v741)
						self:Resize()
						local v743 = self.BoxFrame and self.BoxFrame.Size or nil
						object80.Size = UDim2.new(1, 0, 0, 0)
						local t480 = tweenService
						local f261 = t480.Create
						local v744 = object80
						local t481 = { Size = UDim2.new(1, 0, 0, v741) }
						f261(t480, v744, v742, t481):Play()
						if v743 and self.BoxFrame then
							local t482 = tweenService
							local f262 = t482.Create
							local BoxFrame = self.BoxFrame
							local t483 = { Size = v743 }
							f262(t482, BoxFrame, v742, t483):Play()
						end

						local function f263()
							v732 = false
							t466:Resize()
						end

						task.delay(0.2, f263)
					end

					task.defer(f260)
				elseif not (v738 or not object80.Visible) then
					v732 = true
					local v745 = TweenInfo.new(
						0.15,
						Enum.EasingStyle.Quad,
						Enum.EasingDirection.Out
					)
					local Size2 = object80.Size
					v733.Size = UDim2.new(1, 0, 0, 0)
					object80.Size = UDim2.new(1, 0, 0, 0)
					object80.Visible = false
					self:Resize()
					local v746 = self.BoxFrame and self.BoxFrame.Size or nil
					object80.Visible = true
					object80.Size = Size2
					v733.Size = UDim2.new(1, 0, 0, 2)
					local t484 = tweenService
					local f264 = t484.Create
					local v747 = object80
					local t485 = { Size = UDim2.new(1, 0, 0, 0) }
					f264(t484, v747, v745, t485):Play()
					local t486 = tweenService
					local f265 = t486.Create
					local v748 = v733
					local t487 = { Size = UDim2.new(1, 0, 0, 0) }
					f265(t486, v748, v745, t487):Play()
					if v746 and self.BoxFrame then
						local t488 = tweenService
						local f266 = t488.Create
						local BoxFrame2 = self.BoxFrame
						local t489 = { Size = v746 }
						f266(t488, BoxFrame2, v745, t489):Play()
					end

					local function f267()
						object80.Visible = false
						v732 = false
						t466:Resize()
					end

					task.delay(0.15, f267)
				end
			end

			function t466:SetupDependencies(p161)
				local _ = next
				local v749, v750, v751
				while true do
					local t490
					v749, t490 = next(p161, v749)
					if v749 == nil then
						break
					end
					local _ = assert
					v751 = type(t490) == "table"
					assert(v751, "SetupDependencies: Dependency is not of type `table`.")
					assert(t490[1], "SetupDependencies: Dependency is missing element argument.")
					local _ = assert
					v750 = not (t490[2] == nil)
					assert(v750, "SetupDependencies: Dependency is missing value argument.")
				end
				t466.Dependencies = p161
				t466:Update()
			end

			t466.Container = v734
			setmetatable(t466, t278)
			table.insert(table56.DependencyBoxes, t466)
			return t466
		end

		t278.__index = t279

		function t278.__namecall(_, key33, ...)
			return (t279[key33](...))
		end

		local f268 = table56.Create
		local t491 = {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0, 0),
			Position = UDim2.new(0, 16, 0, 16),
			Size = UDim2.new(0, 260, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			ZIndex = 100,
			Parent = v391
		}
		table56.NotificationArea = f268(table56, "Frame", t491)
		local f269 = table56.Create
		local t492 = {
			Padding = UDim.new(0, 6),
			FillDirection = Enum.FillDirection.Vertical,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = table56.NotificationArea
		}
		f269(table56, "UIListLayout", t492)
		local f270 = table56.Create
		local t493 = {
			BackgroundColor3 = table56.MainColor,
			BorderSizePixel = 0,
			Position = UDim2.new(0, 100, 0, -25),
			Size = UDim2.new(0, 213, 0, 24),
			ZIndex = 200,
			Visible = false,
			Parent = v391
		}
		local object82 = f270(table56, "Frame", t493)
		local f271 = table56.Create
		local t494 = {
			Color = table56.OutlineColor,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = object82
		}
		local v752 = f271(table56, "UIStroke", t494)
		local AddToRegistry45 = table56.AddToRegistry
		local t495 = { BackgroundColor3 = "MainColor" }
		AddToRegistry45(table56, object82, t495)
		local AddToRegistry46 = table56.AddToRegistry
		local t496 = { Color = "OutlineColor" }
		AddToRegistry46(table56, v752, t496)
		table56:AddGradient(object82)
		table56.PositionList = {}
		table56.Recording = false
		table56.Markers = {}

		local function f272(p162)
			local function f273()
				if not t62.ShowDebugInformation.Value then
					return
				end
				if p162.UserInputType == Enum.UserInputType.MouseButton2 then
					local condition69 = LocalPlayer8
					if condition69 then
						condition69 = LocalPlayer8.Character
					end
					if condition69 then
						condition69 = condition69:FindFirstChild("HumanoidRootPart")
					end
					if condition69 then
						condition69 = condition69.Position
					end
					condition69 = condition69 and
						string.format(
							"CFrame.new(%.2f, %.2f, %.2f)",
							condition69.X,
							condition69.Y,
							condition69.Z
						) or v194
					setclipboard(tostring(condition69))
					table56:Notify("position copied", 3)
				end
				if p162.KeyCode == Enum.KeyCode.I then
					if table56.Recording then
						table56.Recording = false
						local v753 = table.concat(table56.PositionList, ", ")
						setclipboard("{" .. v753 .. "}")
						table56:Notify("recording stopped — copied", 3)
					else
						table56.PositionList = {}
						table56.Recording = true
						table56:Notify("recording positions — press '=' for waypoints", 4)
					end
				end
				if p162.KeyCode == Enum.KeyCode.L then
					local condition70 = LocalPlayer8
					if condition70 then
						condition70 = LocalPlayer8.Character
					end
					if condition70 then
						condition70 = condition70:FindFirstChild("HumanoidRootPart")
					end
					if condition70 then
						local v754 = Instance.new("Part")
						v754.Name = "LarpantirXMarker"
						v754.Size = Vector3.new(1, 1, 1)
						v754.Anchored = true
						v754.CanCollide = false
						v754.Transparency = 0.5
						v754.Color = Color3.fromRGB(255, 50, 50)
						v754.Material = Enum.Material.Neon
						v754.CFrame = condition70.CFrame
						v754.Parent = workspace
						table.insert(table56.Markers, v754)
						table56:Notify("marker set", 1)
					end
				end
				if p162.KeyCode == Enum.KeyCode.P then
					local value5 = table.remove(table56.Markers)
					if value5 then
						value5:Destroy()
						table56:Notify("marker removed", 1)
					end
				end
			end

			xpcall(f273, warn)
		end

		object82.InputBegan:Connect(f272)
		local CreateLabel22 = table56.CreateLabel
		local t497 = {
			Position = UDim2.new(0, 8, 0, 0),
			Size = UDim2.new(1, -12, 1, 0),
			TextColor3 = table56.FontColor,
			TextSize = 12,
			RichText = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 203,
			Parent = object82
		}
		local v755 = CreateLabel22(table56, t497)
		local AddToRegistry47 = table56.AddToRegistry
		f68 = { TextColor3 = "FontColor" }
		AddToRegistry47(table56, v755, f68, true)
		table56.Watermark = object82
		table56.WatermarkText = v755
		table56:MakeDraggable(table56.Watermark)
		local f274 = table56.Create
		f68 = {}
		f68.BackgroundColor3 = table56.MainColor
		f68.BorderSizePixel = 0
		f68.Position = UDim2.new(0, 15, 0.5, 0)
		f68.Size = UDim2.new(0, 210, 0, 20)
		f68.Visible = false
		f68.ZIndex = 287
		f68.Parent = v391
		local t498 = f274(table56, "Frame", f68)
		local f275 = table56.Create
		f68 = "UIStroke"
		local t499 = {
			Color = table56.OutlineColor,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = t498
		}
		local v756 = f275(table56, f68, t499)
		f68 = table56
		local AddToRegistry48 = table56.AddToRegistry
		local t500 = { BackgroundColor3 = "MainColor" }
		AddToRegistry48(f68, t498, t500)
		f68 = table56
		local AddToRegistry49 = table56.AddToRegistry
		local t501 = { Color = "OutlineColor" }
		AddToRegistry49(f68, v756, t501)
		f68 = table56
		table56.AddGradient(f68, t498)
		f68 = table56.CreateLabel
		local t502 = {
			Size = UDim2.new(1, 0, 0, 20),
			Position = UDim2.fromOffset(5, 2),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = table56.AccentColor,
			Text = "Info Logger",
			TextSize = 14,
			ZIndex = 300,
			Parent = t498
		}
		f68 = f68(table56, t502)
		local AddToRegistry50 = table56.AddToRegistry
		local t503 = { TextColor3 = "AccentColor" }
		f67 = true
		AddToRegistry50(table56, f68, t503, f67)
		local f276 = table56.Create
		local t504 = { BackgroundTransparency = 1 }
		f67 = UDim2.new(1, 0, 1, -20)
		t504.Size = f67
		f67 = UDim2.new(0, 0, 0, 20)
		t504.Position = f67
		t504.ZIndex = 1
		t504.ScrollBarThickness = 0
		t504.Parent = t498
		local v757 = f276(table56, "ScrollingFrame", t504)
		local f277 = table56.Create
		f67 = {}
		f67.FillDirection = Enum.FillDirection.Vertical
		f67.SortOrder = Enum.SortOrder.LayoutOrder
		f67.Parent = v757
		local object83 = f277(table56, "UIListLayout", f67)
		local GetPropertyChangedSignal = object83:GetPropertyChangedSignal("AbsoluteContentSize")

		f67 = function()
			v757.CanvasSize = UDim2.fromOffset(0, object83.AbsoluteContentSize.Y)
		end

		GetPropertyChangedSignal:Connect(f67)
		local f278 = table56.Create
		f67 = "UIPadding"
		local t505 = { PaddingLeft = UDim.new(0, 5), Parent = v757 }
		f278(table56, f67, t505)
		local GiveSignal = table56.GiveSignal
		f67 = t498.InputBegan
		local v758 = f67
		f67 = f67.Connect

		local function f279(p163)
			if p163.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end
			if p163.KeyCode == Enum.KeyCode.Z and
				game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.LeftControl) then
				local KeyBlacklistHistory = table56.InfoLoggerData.KeyBlacklistHistory
				local KeyBlacklistList3 = table56.InfoLoggerData.KeyBlacklistList
				local v759 = KeyBlacklistHistory[1]
				if not v759 then
					return
				end
				KeyBlacklistList3[v759] = nil
				table.remove(KeyBlacklistHistory, 1)
				table56:RefreshInfoLogger()
				if t63 and t63.BlacklistedKeys then
					t63.BlacklistedKeys:SetValues(table56:KeyBlacklists())
				end
				table56:Notify(string.format("key '%s' restored", v759))
			end
			if p163.KeyCode == Enum.KeyCode.Q then
				table56.InfoLoggerCycle = math.max(table56.InfoLoggerCycle - 1, 1)
				table56:RefreshInfoLogger()
			end
			if p163.KeyCode == Enum.KeyCode.E then
				table56.InfoLoggerCycle = math.min(
					table56.InfoLoggerCycle + 1,
					#table56.InfoLoggerCycles
				)
				table56:RefreshInfoLogger()
			end
		end

		GiveSignal(table56, f67(v758, f279))
		table56.InfoLoggerLabel = f68
		table56.InfoLoggerFrame = t498
		table56.InfoLoggerContainer = v757
		table56.InfoLoggerCycle = 1
		local t506 = { "Animation", "Part", "Sound", "Effect" }
		table56.InfoLoggerCycles = t506
		local t507 = {
			MissingDataEntries = {},
			KeyBlacklistHistory = {},
			KeyBlacklistList = {}
		}
		table56.InfoLoggerData = t507
		f67 = t498
		table56:MakeDraggable(f67)
		local f280 = table56.Create
		f67 = "TextButton"
		local t508 = {
			Text = "",
			BackgroundColor3 = table56.AccentColor,
			BorderSizePixel = 0,
			Size = UDim2.new(0, 8, 0, 8),
			Position = UDim2.new(1, -8, 1, -8),
			ZIndex = 310,
			Parent = t498
		}
		local object84 = f280(table56, f67, t508)
		f67 = table56
		local AddToRegistry51 = table56.AddToRegistry
		local t509 = { BackgroundColor3 = "AccentColor" }
		AddToRegistry51(f67, object84, t509, true)
		table56.InfoLoggerManualResize = false
		f67 = table56

		local function f281(p164)
			local Connect, Connect2
			if p164.UserInputType ~= Enum.UserInputType.MouseButton1 then
				return
			end
			table56.InfoLoggerManualResize = true
			Connect = nil
			Connect2 = nil
			local Position = p164.Position
			local Size3 = t498.Size

			local function f282(p165)
				if p165.UserInputType ~= Enum.UserInputType.MouseMovement then
					return
				end
				local t510 = p165.Position - Position
				local v760 = math.max(Size3.X.Offset + t510.X, 150)
				local v761 = math.max(Size3.Y.Offset + t510.Y, 40)
				t498.Size = UDim2.new(0, v760, 0, v761)
			end

			Connect = game:GetService("UserInputService").InputChanged:Connect(f282)

			local function f283(p166)
				if p166 ~= p164 then
					return
				end
				if Connect then
					Connect:Disconnect()
				end
				if Connect2 then
					Connect2:Disconnect()
				end
			end

			Connect2 = game:GetService("UserInputService").InputEnded:Connect(f283)
		end

		table56.GiveSignal(f67, object84.InputBegan:Connect(f281))
		f67 = table56
		table56.RefreshInfoLogger(f67)
		f67 = table56
		local f284 = table56.Create
		local t511 = {
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundColor3 = table56.MainColor,
			BorderSizePixel = 0,
			Position = UDim2.new(0, 10, 0.5, 0),
			Size = UDim2.new(0, 210, 0, 20),
			Visible = false,
			ZIndex = 100,
			Parent = v391
		}
		local v762 = f284(f67, "Frame", t511)
		f67 = table56.Create
		local t512 = {
			Color = table56.OutlineColor,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = v762
		}
		f67 = f67(table56, "UIStroke", t512)
		local AddToRegistry52 = table56.AddToRegistry
		local t513 = { BackgroundColor3 = "MainColor" }
		AddToRegistry52(table56, v762, t513)
		local AddToRegistry53 = table56.AddToRegistry
		local t514 = { Color = "OutlineColor" }
		AddToRegistry53(table56, f67, t514)
		table56:AddGradient(v762)
		local CreateLabel23 = table56.CreateLabel
		local t515 = {
			Size = UDim2.new(1, -16, 0, 18),
			Position = UDim2.fromOffset(10, 4),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextSize = 13,
			TextColor3 = table56.AccentColor,
			Text = "Keybinds",
			ZIndex = 104,
			Parent = v762
		}
		local v763 = CreateLabel23(table56, t515)
		local AddToRegistry54 = table56.AddToRegistry
		local t516 = { TextColor3 = "AccentColor" }
		AddToRegistry54(table56, v763, t516, true)
		local f285 = table56.Create
		local t517 = {
			BackgroundColor3 = table56.OutlineColor,
			BorderSizePixel = 0,
			Size = UDim2.new(1, -12, 0, 1),
			Position = UDim2.fromOffset(6, 24),
			ZIndex = 105,
			Parent = v762
		}
		local v764 = f285(table56, "Frame", t517)
		local AddToRegistry55 = table56.AddToRegistry
		local t518 = { BackgroundColor3 = "OutlineColor" }
		AddToRegistry55(table56, v764, t518)
		local f286 = table56.Create
		local t519 = {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, -28),
			Position = UDim2.new(0, 0, 0, 28),
			ZIndex = 1,
			Parent = v762
		}
		local v765 = f286(table56, "Frame", t519)
		local f287 = table56.Create
		local t520 = {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 1),
			Parent = v765
		}
		f287(table56, "UIListLayout", t520)
		local f288 = table56.Create
		local t521 = {
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
			PaddingTop = UDim.new(0, 2),
			Parent = v765
		}
		f288(table56, "UIPadding", t521)
		table56.KeybindFrame = v762
		table56.KeybindContainer = v765
		table56:MakeDraggable(v762)

		function table56.SetWatermarkVisibility(_, p167)
			table56.Watermark.Visible = p167
		end

		function table56:SetWatermark(p168)
			local v766, v767
			v767, v766 = table56:GetTextBounds(p168, table56.Font, 14)
			table56.WatermarkText.Text = p168
			table56.Watermark.Size = UDim2.new(0, v767 + 15, 0, v766 * 1.5 + 3)
		end

		local t522 = {
			info = nil,
			warning = Color3.fromRGB(230, 185, 50),
			error = Color3.fromRGB(220, 60, 60),
			success = Color3.fromRGB(80, 220, 120)
		}
		local t523 = {
			info = "NotifyInfo",
			warning = "NotifyWarning",
			error = "NotifyError",
			success = "NotifySuccess"
		}

		local function f289(info)
			if not info then
				info = "info"
			end
			local key34 = t523[info]
			if key34 and t62 and t62[key34] then
				return t62[key34].Value
			end
			return true
		end

		function table56.ManuallyManagedNotify(_, p169, key35)
			if shared.Palantir.silent then
				return
			end
			if not f289(key35) then
				return
			end
			local AccentColor = t522[key35]
			local _ = tonumber
			local token7 = t63.NotificationScale
			if token7 then
				token7 = t63.NotificationScale.Value
			end
			local v768 = tonumber(token7)
			if not v768 then
				v768 = 100
			end
			local v769 = v768 / 100
			local v770 = 13 * v769
			local v771, _
			_, v771 = table56:GetTextBounds(
				p169,
				table56.Font,
				v770,
				Vector2.new(220 * v769, math.huge)
			)
			local v772 = math.max(v771 + 16 * v769, 30 * v769)
			local t524 = table56
			local f290 = t524.Create
			local t525 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, v772),
				ClipsDescendants = true,
				ZIndex = 100,
				Parent = table56.NotificationArea
			}
			local v773 = f290(t524, "Frame", t525)
			local t526 = table56
			local f291 = t526.Create
			local t527 = {
				BackgroundColor3 = Color3.fromRGB(20, 20, 20),
				BorderSizePixel = 0,
				Position = UDim2.new(-1, 0, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ClipsDescendants = true,
				ZIndex = 100,
				Parent = v773
			}
			local object85 = f291(t526, "Frame", t527)
			local t528 = table56
			local f292 = t528.Create
			local t529 = { CornerRadius = UDim.new(0, 5), Parent = object85 }
			f292(t528, "UICorner", t529)
			local t530 = table56
			local f293 = t530.Create
			local t531 = {
				Color = Color3.fromRGB(40, 40, 40),
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = object85
			}
			f293(t530, "UIStroke", t531)
			local t532 = table56
			local f294 = t532.Create
			local t533 = {}
			local AccentColor2
			if AccentColor then
				AccentColor2 = AccentColor
			else
				AccentColor2 = table56.AccentColor
			end
			t533.BackgroundColor3 = AccentColor2
			t533.BorderSizePixel = 0
			t533.Size = UDim2.new(0, 3, 1, 0)
			t533.ZIndex = 105
			t533.Parent = object85
			local v774 = f294(t532, "Frame", t533)
			local t534 = table56
			local f295 = t534.Create
			local t535 = { CornerRadius = UDim.new(0, 2), Parent = v774 }
			f295(t534, "UICorner", t535)
			if not AccentColor then
				local t536 = table56
				local AddToRegistry56 = t536.AddToRegistry
				local t537 = { BackgroundColor3 = "AccentColor" }
				AddToRegistry56(t536, v774, t537, true)
			end
			local t538 = table56
			local CreateLabel24 = t538.CreateLabel
			local t539 = {
				Position = UDim2.new(0, 12, 0, 0),
				Size = UDim2.new(1, -18, 1, -3),
				Text = p169,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextSize = v770,
				TextWrapped = true,
				ZIndex = 103,
				Parent = object85
			}
			CreateLabel24(t538, t539)
			local t540 = table56
			local f296 = t540.Create
			local Frame = "Frame"
			local t541 = {}
			if not AccentColor then
				AccentColor = table56.AccentColor
			end
			t541.BackgroundColor3 = AccentColor
			t541.BackgroundTransparency = 0.6
			t541.BorderSizePixel = 0
			t541.AnchorPoint = Vector2.new(0, 1)
			t541.Position = UDim2.new(0, 0, 1, 0)
			t541.Size = UDim2.new(1, 0, 0, 2)
			t541.ZIndex = 104
			t541.Parent = object85
			local v775 = f296(t540, Frame, t541)
			local f297 = Frame
			if not AccentColor then
				local t542 = table56
				local AddToRegistry57 = t542.AddToRegistry
				local t543 = { BackgroundColor3 = "AccentColor" }
				AddToRegistry57(t542, v775, t543, true)
				f297 = t542
			end
			local v776 = TweenInfo.new(
				0.35,
				Enum.EasingStyle.Quart,
				Enum.EasingDirection.Out
			)
			local t544 = { Position = UDim2.new(0, 0, 0, 0) }
			f297 = tweenService:Create(object85, v776, t544)
			local v777 = f297
			f297 = f297.Play
			f297(v777)
			f297 = table56
			local v778 = f297
			f297 = f297.PlayNotifSound
			f297(v778)
			f297 = false

			local function f298()
				if f297 then
					return
				end
				f297 = true
				local v779 = TweenInfo.new(
					0.3,
					Enum.EasingStyle.Quart,
					Enum.EasingDirection.In
				)
				local t545 = tweenService
				local f299 = t545.Create
				local v780 = object85
				local t546 = { Position = UDim2.new(-1, 0, 0, 0) }
				f299(t545, v780, v779, t546):Play()
				task.wait(0.15)
				local t547 = tweenService
				local f300 = t547.Create
				local v781 = v773
				local v782 = TweenInfo.new(
					0.2,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t548 = { Size = UDim2.new(1, 0, 0, 0) }
				f300(t547, v781, v782, t548):Play()
				task.wait(0.2)
				v773:Destroy()
			end

			local function f301(p170)
				if p170.UserInputType == Enum.UserInputType.MouseButton1 then
					f298()
				end
			end

			object85.InputBegan:Connect(f301)
			return f298
		end

		local t549 = {}
		local t550 = {}
		f68 = 1

		local function f302()
			local t551 = table56
			local f303 = t551.Create
			local t552 = {
				BackgroundTransparency = 1,
				Visible = false,
				ClipsDescendants = true,
				ZIndex = 100,
				Parent = table56.NotificationArea
			}
			local v783 = f303(t551, "Frame", t552)
			local t553 = table56
			local f304 = t553.Create
			local t554 = {
				BackgroundColor3 = Color3.fromRGB(20, 20, 20),
				BorderSizePixel = 0,
				Position = UDim2.new(-1, 0, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ClipsDescendants = true,
				ZIndex = 100,
				Parent = v783
			}
			local v784 = f304(t553, "Frame", t554)
			local t555 = table56
			local f305 = t555.Create
			local t556 = { CornerRadius = UDim.new(0, 5), Parent = v784 }
			f305(t555, "UICorner", t556)
			local t557 = table56
			local f306 = t557.Create
			local t558 = {
				Color = Color3.fromRGB(40, 40, 40),
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = v784
			}
			f306(t557, "UIStroke", t558)
			local t559 = table56
			local f307 = t559.Create
			local t560 = {
				BackgroundColor3 = table56.AccentColor,
				BorderSizePixel = 0,
				Size = UDim2.new(0, 3, 1, 0),
				ZIndex = 105,
				Parent = v784
			}
			local v785 = f307(t559, "Frame", t560)
			local t561 = table56
			local f308 = t561.Create
			local t562 = { CornerRadius = UDim.new(0, 2), Parent = v785 }
			f308(t561, "UICorner", t562)
			local t563 = table56
			local CreateLabel25 = t563.CreateLabel
			local t564 = {
				Position = UDim2.new(0, 12, 0, 0),
				Size = UDim2.new(1, -18, 1, -3),
				Text = "",
				TextXAlignment = Enum.TextXAlignment.Left,
				TextWrapped = true,
				ZIndex = 103,
				Parent = v784
			}
			local v786 = CreateLabel25(t563, t564)
			local t565 = table56
			local f309 = t565.Create
			local t566 = {
				BackgroundColor3 = table56.AccentColor,
				BackgroundTransparency = 0.6,
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 0, 1, 0),
				Size = UDim2.new(1, 0, 0, 2),
				ZIndex = 104,
				Parent = v784
			}
			local v787 = f309(t565, "Frame", t566)
			local t567 = {
				Wrapper = v783,
				NotifyOuter = v784,
				LeftBar = v785,
				Label = v786,
				ProgressBar = v787,
				inUse = false,
				dismissed = false
			}
			return t567
		end

		local v788 = 60

		local function f310()
			for _, value6 in ipairs(t549) do
				if not value6.inUse then
					value6.inUse = true
					value6.dismissed = false
					local generation = value6.generation
					if not generation then
						generation = 0
					end
					value6.generation = generation + 1
					return value6
				end
			end
			if #t549 < v788 then
				local v789 = f302()
				v789.inUse = true
				v789.generation = 1
				t549[#t549 + 1] = v789
				return v789
			end
			local key36 = t549[f68]
			f68 = f68 + 1
			if #t549 < f68 then
				f68 = 1
			end
			if t550[key36] then
				t550[key36]:Disconnect()
				t550[key36] = nil
			end
			key36.dismissed = false
			key36.inUse = true
			local generation2 = key36.generation
			if not generation2 then
				generation2 = 0
			end
			key36.generation = generation2 + 1
			return key36
		end

		local function f311(key37)
			key37.inUse = false
			key37.dismissed = true
			key37.Wrapper.Visible = false
			if t550[key37] then
				t550[key37]:Disconnect()
				t550[key37] = nil
			end
		end

		f67 = function(_, p171, p172, key38)
			if shared.Palantir.silent then
				return
			end
			if not f289(key38) then
				return
			end
			if not p172 then
				p172 = 5
			end
			local AccentColor3 = t522[key38]
			local _ = tonumber
			local token8 = t63.NotificationScale
			if token8 then
				token8 = t63.NotificationScale.Value
			end
			local v790 = tonumber(token8)
			if not v790 then
				v790 = 100
			end
			local v791 = v790 / 100
			local v792 = 13 * v791
			local v793, _
			_, v793 = table56:GetTextBounds(
				p171,
				table56.Font,
				v792,
				Vector2.new(220 * v791, math.huge)
			)
			local v794 = math.max(v793 + 16 * v791, 30 * v791)
			local t568 = f310()
			local generation3 = t568.generation
			t568.Wrapper.Size = UDim2.new(1, 0, 0, v794)
			t568.Wrapper.Visible = true
			t568.NotifyOuter.Position = UDim2.new(-1, 0, 0, 0)
			local LeftBar = t568.LeftBar
			local AccentColor4
			if AccentColor3 then
				AccentColor4 = AccentColor3
			else
				AccentColor4 = table56.AccentColor
			end
			LeftBar.BackgroundColor3 = AccentColor4
			t568.Label.Text = p171
			t568.Label.TextSize = v792
			local ProgressBar = t568.ProgressBar
			local v795 = p172
			if not AccentColor3 then
				AccentColor3 = table56.AccentColor
				v795 = p172
			end
			ProgressBar.BackgroundColor3 = AccentColor3
			t568.ProgressBar.Size = UDim2.new(1, 0, 0, 2)
			local v796 = TweenInfo.new(
				0.35,
				Enum.EasingStyle.Quart,
				Enum.EasingDirection.Out
			)
			local t569 = tweenService
			local f312 = t569.Create
			local NotifyOuter = t568.NotifyOuter
			local t570 = { Position = UDim2.new(0, 0, 0, 0) }
			f312(t569, NotifyOuter, v796, t570):Play()
			table56:PlayNotifSound()

			local function f313()
				if shared.LarpantirX_IsVolt then
					return
				end
				if type(setthreadidentity) == "function" then
					pcall(setthreadidentity, 8)
				elseif type(setidentity) == "function" then
					pcall(setidentity, 8)
				elseif type(syn) == "table" and type(syn.set_thread_identity) == "function" then
					pcall(syn.set_thread_identity, 8)
				end
			end

			local v797 = math.max(v795 - 0.55, 0.2)

			local function f314()
				f313()

				local function f315()
					if t568.dismissed or t568.generation ~= generation3 then
						return
					end
					local t571 = tweenService
					local f316 = t571.Create
					local ProgressBar2 = t568.ProgressBar
					local v798 = TweenInfo.new(v797, Enum.EasingStyle.Linear)
					local t572 = { Size = UDim2.new(0, 0, 0, 2) }
					f316(t571, ProgressBar2, v798, t572):Play()
				end

				pcall(f315)
			end

			task.delay(0.35, f314)

			local function f317()
				if t568.dismissed or t568.generation ~= generation3 then
					return
				end
				t568.dismissed = true
				local v799 = TweenInfo.new(
					0.3,
					Enum.EasingStyle.Quart,
					Enum.EasingDirection.In
				)
				local t573 = tweenService
				local f318 = t573.Create
				local NotifyOuter2 = t568.NotifyOuter
				local t574 = { Position = UDim2.new(-1, 0, 0, 0) }
				f318(t573, NotifyOuter2, v799, t574):Play()
				task.wait(0.15)
				if t568.generation ~= generation3 then
					return
				end
				local t575 = tweenService
				local f319 = t575.Create
				local Wrapper = t568.Wrapper
				local v800 = TweenInfo.new(
					0.2,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				local t576 = { Size = UDim2.new(1, 0, 0, 0) }
				f319(t575, Wrapper, v800, t576):Play()
				task.wait(0.2)
				if t568.generation ~= generation3 then
					return
				end
				f311(t568)
			end

			local function f320(p173)
				if p173.UserInputType == Enum.UserInputType.MouseButton1 then
					pcall(f317)
				end
			end

			t550[t568] = t568.NotifyOuter.InputBegan:Connect(f320)

			local function f321()
				f313()
				task.wait(v795)
				pcall(f317)
			end

			task.spawn(f321)
		end

		table56.Notify = f67

		f67 = function()
			for _, value7 in ipairs(t549) do
				local generation4 = value7.generation
				if not generation4 then
					generation4 = 0
				end
				value7.generation = generation4 + 1
				value7.dismissed = true
				value7.inUse = false
				if t550[value7] then
					local v801 = value7

					local function f322()
						t550[v801]:Disconnect()
					end

					pcall(f322)
					t550[value7] = nil
				end
				local v802 = value7

				local function f323()
					v802.Wrapper.Visible = false
				end

				pcall(f323)
			end
		end

		table56.DismissAllNotifications = f67

		f67 = function(...)
			local t577 = {...} -- FIX: vararg pack was dropped
			local t578 = { AnchorPoint = Vector2.zero }
			local t579 = select(2, ...) -- FIX: type() was applied to the value instead of the comparison
			if type(t579) ~= "table" then
				t578.Title = t577[2] -- FIX: varargs include self, so config args start at [2]
				local v803 = t577[3]
				if not v803 then
					v803 = false
				end
				t578.AutoShow = v803
				t579 = t578
			end
			if type(t579.Title) ~= "string" then
				t579.Title = "No title"
			end
			if type(t579.TabPadding) ~= "number" then
				t579.TabPadding = 0
			end
			if type(t579.MenuFadeTime) ~= "number" then
				t579.MenuFadeTime = 0.2
			end
			if typeof(t579.Position) ~= "UDim2" then
				t579.Position = UDim2.fromOffset(175, 50)
			end
			if typeof(t579.Size) ~= "UDim2" then
				t579.Size = UDim2.fromOffset(680, 620)
			end
			if t579.Center then
				t579.AnchorPoint = Vector2.new(0.5, 0.5)
				t579.Position = UDim2.fromScale(0.5, 0.5)
			end
			local t580 = {
				Tabs = {}
			}
			local t581 = table56
			local f324 = t581.Create
			local t582 = {
				AnchorPoint = t579.AnchorPoint,
				BackgroundColor3 = table56.MainColor,
				BorderSizePixel = 0,
				Position = t579.Position,
				Size = t579.Size,
				Visible = false,
				ZIndex = 1,
				Parent = v391
			}
			local v804 = f324(t581, "Frame", t582)
			local t583 = table56
			local f325 = t583.Create
			local t584 = {
				Color = table56.OutlineColor,
				Thickness = 2,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = v804
			}
			local v805 = f325(t583, "UIStroke", t584)
			local t585 = table56
			local AddToRegistry58 = t585.AddToRegistry
			local t586 = { BackgroundColor3 = "MainColor" }
			AddToRegistry58(t585, v804, t586)
			local t587 = table56
			local AddToRegistry59 = t587.AddToRegistry
			local t588 = { Color = "OutlineColor" }
			AddToRegistry59(t587, v805, t588)
			table56:AddGradient(v804)
			table56:MakeDraggable(v804, nil, 36)
			local t589 = table56
			local f326 = t589.Create
			local t590 = {
				BackgroundColor3 = Color3.fromRGB(20, 20, 20),
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 36),
				ZIndex = 3,
				Parent = v804
			}
			local v806 = f326(t589, "Frame", t590)
			local t591 = table56
			local f327 = t591.Create
			local t592 = {
				BackgroundColor3 = table56.AccentColor,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(0, 3, 1, 0),
				ZIndex = 5,
				Parent = v806
			}
			local v807 = f327(t591, "Frame", t592)
			local t593 = table56
			local AddToRegistry60 = t593.AddToRegistry
			local t594 = { BackgroundColor3 = "AccentColor" }
			AddToRegistry60(t593, v807, t594)
			local t595 = table56
			local f328 = t595.Create
			local t596 = {
				BackgroundColor3 = Color3.fromRGB(40, 40, 40),
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 0, 1, 0),
				Size = UDim2.new(1, 0, 0, 1),
				ZIndex = 4,
				Parent = v806
			}
			f328(t595, "Frame", t596)
			local _ = string.split
			local Title = t579.Title
			if not Title then
				Title = ""
			end
			local t597 = string.split(Title, "|")
			local v808 = t597[1] and string.match(t597[1], "^%s*(.-)%s*$") or t579.Title
			if not v808 then
				v808 = ""
			end
			local v809 = ""
			local t598 = t579
			local v810, v811, v812
			if 1 < #t597 then
				local v813 = 1
				local t599 = {}
				while true do
					v813 = v813 + 1
					if not (v813 <= #t597) then
						break
					end
					t599[#t599 + 1] = t597[v813]
				end
				v809 = "  <font transparency=\"0.55\" weight=\"400\" size=\"12\">" ..
					table.concat(t599, "  \183  ") .. "</font>"
				t598 = t579
				v810 = nil
				v811 = nil
				v812 = nil
			end
			local t600 = table56
			local CreateLabel26 = t600.CreateLabel
			local t601 = {
				Position = UDim2.new(0, 14, 0, 0),
				Size = UDim2.new(1, -28, 1, 0),
				Text = "<font weight=\"800\" size=\"15\">" .. v808 .. "</font>" .. v809,
				TextSize = 15,
				FontFace = table56.Font,
				RichText = true,
				TextColor3 = Color3.new(1, 1, 1),
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 4,
				Parent = v806
			}
			local v814 = CreateLabel26(t600, t601)
			local t602 = table56
			local AddToRegistry61 = t602.AddToRegistry
			local t603 = { TextColor3 = "AccentColor" }
			AddToRegistry61(t602, v814, t603)
			local t604 = table56
			local f329 = t604.Create
			local t605 = {
				BackgroundColor3 = table56.MainColor,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 0, 0, 36),
				Size = UDim2.new(1, 0, 1, -36),
				ZIndex = 1,
				Parent = v804
			}
			local v815 = f329(t604, "Frame", t605)
			local t606 = table56
			local AddToRegistry62 = t606.AddToRegistry
			local t607 = { BackgroundColor3 = "MainColor" }
			AddToRegistry62(t606, v815, t607)
			table56:AddGradient(v815)
			local t608 = table56
			local f330 = t608.Create
			local t609 = {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 8, 0, 2),
				Size = UDim2.new(1, -16, 0, 28),
				ZIndex = 1,
				Parent = v815
			}
			local v816 = f330(t608, "Frame", t609)
			local t610 = table56
			local f331 = t610.Create
			local t611 = {
				Padding = UDim.new(0, 0),
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = v816
			}
			local v817 = f331(t610, "UIListLayout", t611)
			local t612 = table56
			local f332 = t612.Create
			local t613 = {
				BackgroundColor3 = table56.AccentColor,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 8, 0, 28),
				Size = UDim2.new(0, 0, 0, 2),
				ZIndex = 5,
				Parent = v815
			}
			local v818 = f332(t612, "Frame", t613)
			local t614 = table56
			local AddToRegistry63 = t614.AddToRegistry
			local t615 = { BackgroundColor3 = "AccentColor" }
			AddToRegistry63(t614, v818, t615)
			local t616 = table56
			local f333 = t616.Create
			v810 = {}
			v811 = table56.BackgroundColor
			v810.BackgroundColor3 = v811
			v810.BorderSizePixel = 0
			v811 = UDim2.new(0, 8, 0, 32)
			v810.Position = v811
			v811 = UDim2.new(1, -16, 1, -38)
			v810.Size = v811
			v810.ZIndex = 2
			v810.Parent = v815
			local v819 = f333(t616, "Frame", v810)
			local t617 = table56
			local AddToRegistry64 = t617.AddToRegistry
			v810 = v819
			v811 = { BackgroundColor3 = "BackgroundColor" }
			AddToRegistry64(t617, v810, v811)
			v810 = v819
			table56:AddGradient(v810)

			function t580.SetWindowTitle(_, p174)
				local t618 = string.split(p174, "|")
				local v820 = t618[1] and string.match(t618[1], "^%s*(.-)%s*$") or p174
				local v821 = ""
				if 1 < #t618 then
					local v822 = 1
					local t619 = {}
					while true do
						v822 = v822 + 1
						if not (v822 <= #t618) then
							break
						end
						t619[#t619 + 1] = t618[v822]
					end
					v821 = "  <font transparency=\"0.55\" weight=\"400\" size=\"12\">" ..
						table.concat(t619, "  \183  ") .. "</font>"
				end
				v814.Text = "<font weight=\"800\" size=\"15\">" .. v820 .. "</font>" .. v821
			end

			local t620 = {}

			function t580:AddTab(p175)
				local object86 = {
					Name = p175,
					GroupboxCount = 0,
					TabboxCount = 0,
					Groupboxes = {},
					Tabboxes = {}
				}
				local t621 = table56
				local f334 = t621.Create
				local t622 = {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 1,
					Parent = v816
				}
				local object87 = f334(t621, "Frame", t622)
				t620[#t620 + 1] = object87
				local _ = next
				local v823 = t620
				local v824 = nil
				while true do
					local v825
					v824, v825 = next(v823, v824)
					if v824 == nil then
						break
					end
					v825.Size = UDim2.new(1 / #t620, 0, 1, 0)
				end
				local t623 = table56
				local CreateLabel27 = t623.CreateLabel
				local t624 = {
					Position = UDim2.new(0, 0, 0, 0),
					Size = UDim2.new(1, 0, 1, 0),
					Text = p175,
					TextSize = 14,
					ZIndex = 1,
					Parent = object87
				}
				local v826 = CreateLabel27(t623, t624)
				local t625 = table56
				local f335 = t625.Create
				local t626 = {
					Name = "TabFrame",
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 0, 0, 0),
					Size = UDim2.new(1, 0, 1, 0),
					Visible = false,
					ZIndex = 2,
					Parent = v819
				}
				local v827 = f335(t625, "Frame", t626)
				local t627 = table56
				local f336 = t627.Create
				local t628 = {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Position = UDim2.new(0, 7, 0, 7),
					Size = UDim2.new(0.5, -10, 1, -14),
					CanvasSize = UDim2.new(0, 0, 0, 0),
					BottomImage = "",
					TopImage = "",
					ScrollBarThickness = 0,
					ZIndex = 2,
					Parent = v827
				}
				local v828 = f336(t627, "ScrollingFrame", t628)
				local t629 = table56
				local f337 = t629.Create
				local t630 = {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Position = UDim2.new(0.5, 5, 0, 7),
					Size = UDim2.new(0.5, -10, 1, -14),
					CanvasSize = UDim2.new(0, 0, 0, 0),
					BottomImage = "",
					TopImage = "",
					ScrollBarThickness = 0,
					ZIndex = 2,
					Parent = v827
				}
				local v829 = f337(t629, "ScrollingFrame", t630)
				local t631 = table56
				local f338 = t631.Create
				local t632 = {
					Padding = UDim.new(0, 8),
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					Parent = v828
				}
				f338(t631, "UIListLayout", t632)
				local t633 = table56
				local f339 = t633.Create
				local t634 = {
					Padding = UDim.new(0, 8),
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					Parent = v829
				}
				f339(t633, "UIListLayout", t634)
				local _ = next
				local v830 = nil
				local t635 = { v828, v829 }
				while true do
					local object88
					v830, object88 = next(t635, v830)
					if v830 == nil then
						break
					end
					local FindFirstChildOfClass5 = object88:FindFirstChildOfClass("UIListLayout")
					local v831 = object88
					local v832 = FindFirstChildOfClass5

					local function f340()
						v831.CanvasSize = UDim2.fromOffset(0, v832.AbsoluteContentSize.Y)
					end

					FindFirstChildOfClass5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(f340)
				end
				local t636 = table56
				local f341 = t636.Create
				local t637 = {
					BackgroundColor3 = table56.MainColor,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 50,
					Parent = v827
				}
				local v833 = f341(t636, "Frame", t637)
				local t638 = table56
				local AddToRegistry65 = t638.AddToRegistry
				local t639 = { BackgroundColor3 = "MainColor" }
				AddToRegistry65(t638, v833, t639)

				function object86:UpdateIndicator(p176)
					local v834 = object87.AbsolutePosition.X
					local v835 = v816.AbsolutePosition.X
					local v836 = object87.AbsoluteSize.X
					local v837 = UDim2.new(0, 8 + (v834 - v835), 0, 28)
					local v838 = UDim2.new(0, v836, 0, 2)
					if p176 == false or v818.Size.X.Offset == 0 then
						v818.Position = v837
						v818.Size = v838
					else
						local t640 = tweenService
						local f342 = t640.Create
						local v839 = v818
						local v840 = TweenInfo.new(
							0.2,
							Enum.EasingStyle.Quad,
							Enum.EasingDirection.Out
						)
						local t641 = { Position = v837, Size = v838 }
						f342(t640, v839, v840, t641):Play()
					end
				end

				function object86.ShowTab()
					local _ = next
					local Tabs = t580.Tabs
					local v841 = nil
					while true do
						local object89
						v841, object89 = next(Tabs, v841)
						if v841 == nil then
							break
						end
						object89:HideTab()
					end
					v826.TextColor3 = table56.AccentColor
					table56.RegistryMap[v826].Properties.TextColor3 = "AccentColor"
					v833.BackgroundTransparency = 0
					v827.Visible = true
					local t642 = tweenService
					local f343 = t642.Create
					local v842 = v833
					local v843 = TweenInfo.new(
						0.15,
						Enum.EasingStyle.Quad,
						Enum.EasingDirection.Out
					)
					local t643 = { BackgroundTransparency = 1 }
					f343(t642, v842, v843, t643):Play()

					local function f344()
						object86:UpdateIndicator(true)
						local _ = next
						local Groupboxes = object86.Groupboxes
						local v844 = nil
						while true do
							local object90
							v844, object90 = next(Groupboxes, v844)
							if v844 == nil then
								break
							end
							if object90.Resize then
								object90:Resize()
							end
						end
						local _ = next
						local Tabboxes = object86.Tabboxes
						local v845 = nil
						while true do
							local t644
							v845, t644 = next(Tabboxes, v845)
							if v845 == nil then
								break
							end
							if t644.Tabs then
								local _ = next
								local Tabs2 = t644.Tabs
								local v846 = nil
								while true do
									local object91
									v846, object91 = next(Tabs2, v846)
									if v846 == nil then
										break
									end
									if object91.Resize then
										object91:Resize()
									end
								end
							end
						end
					end

					task.defer(f344)
				end

				function object86.HideTab()
					v826.TextColor3 = table56.FontColor
					table56.RegistryMap[v826].Properties.TextColor3 = "FontColor"
					v827.Visible = false
				end

				object86.TabButton = object87
				object86.TabButtonLabel = v826
				object86.TabFrame = v827

				function object86.SetLayoutOrder(_, p177)
					object87.LayoutOrder = p177
					v817:ApplyLayout()
				end

				function object86.AddGroupbox(_, p178)
					local object92 = { Name = p178.Name }
					local t645 = table56
					local f345 = t645.Create
					local t646 = {
						BackgroundColor3 = table56.MainColor,
						BorderSizePixel = 0,
						Size = UDim2.new(1, 0, 0, 28),
						ZIndex = 2
					}
					local v847
					v847 = p178.Side == 1 and v828 or v829
					t646.Parent = v847
					local v848 = f345(t645, "Frame", t646)
					local t647 = table56
					local f346 = t647.Create
					local t648 = {
						Color = table56.OutlineColor,
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = v848
					}
					local v849 = f346(t647, "UIStroke", t648)
					local t649 = table56
					local AddToRegistry66 = t649.AddToRegistry
					local t650 = { BackgroundColor3 = "MainColor" }
					AddToRegistry66(t649, v848, t650)
					local t651 = table56
					local AddToRegistry67 = t651.AddToRegistry
					local t652 = { Color = "OutlineColor" }
					AddToRegistry67(t651, v849, t652)
					table56:AddGradient(v848)
					local t653 = table56
					local CreateLabel28 = t653.CreateLabel
					local t654 = {
						Size = UDim2.new(1, 0, 0, 24),
						Position = UDim2.new(0, 8, 0, 0),
						TextSize = 13,
						Text = p178.Name,
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 5,
						Parent = v848
					}
					local v850 = CreateLabel28(t653, t654)
					table56:RemoveFromRegistry(v850)
					v850.TextColor3 = table56.AccentColor
					local t655 = table56
					local AddToRegistry68 = t655.AddToRegistry
					local t656 = { TextColor3 = "AccentColor" }
					AddToRegistry68(t655, v850, t656)
					local t657 = table56
					local f347 = t657.Create
					local t658 = {
						BackgroundColor3 = Color3.fromRGB(45, 45, 45),
						BorderSizePixel = 0,
						Position = UDim2.new(0, 4, 0, 23),
						Size = UDim2.new(1, -8, 0, 1),
						ZIndex = 5,
						Parent = v848
					}
					f347(t657, "Frame", t658)
					local t659 = table56
					local f348 = t659.Create
					local t660 = {
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 6, 0, 24),
						Size = UDim2.new(1, -8, 1, -24),
						ZIndex = 1,
						Parent = v848
					}
					local v851 = f348(t659, "Frame", t660)
					local t661 = table56
					local f349 = t661.Create
					local t662 = {
						FillDirection = Enum.FillDirection.Vertical,
						SortOrder = Enum.SortOrder.LayoutOrder,
						Parent = v851
					}
					f349(t661, "UIListLayout", t662)

					function object92.Resize()
						local v852 = 0
						local _ = next
						local v853, v854
						v854, v853 = object92.Container:GetChildren()
						while true do
							local object93
							v853, object93 = next(v854, v853)
							if v853 == nil then
								break
							end
							if not (object93:IsA("UIListLayout") or not object93.Visible) then
								v852 = v852 + object93.Size.Y.Offset
							end
						end
						v848.Size = UDim2.new(1, 0, 0, 24 + v852 + 8)
					end

					object92.Container = v851
					object92.BoxFrame = v848
					setmetatable(object92, t278)
					object92:AddBlank(3)
					object92:Resize()
					object92.Tab = object86
					object92.TabName = p175
					object86.GroupboxCount = object86.GroupboxCount + 1
					object86.Groupboxes[p178.Name] = object92
					return object92
				end

				function object86.AddDynamicGroupbox(_, p179)
					if (object86.GroupboxCount + object86.TabboxCount) % 2 == 0 then
						return (object86:AddLeftGroupbox(p179))
					end
					return (object86:AddRightGroupbox(p179))
				end

				function object86:AddLeftGroupbox(p180)
					local t663 = object86
					local AddGroupbox = t663.AddGroupbox
					local t664 = { Side = 1, Name = p180 }
					return (AddGroupbox(t663, t664))
				end

				function object86:AddRightGroupbox(p181)
					local t665 = object86
					local AddGroupbox2 = t665.AddGroupbox
					local t666 = { Side = 2, Name = p181 }
					return (AddGroupbox2(t665, t666))
				end

				function object86.AddTabbox(_, p182)
					local t667 = {
						Tabs = {},
						ParentTab = object86
					}
					local t668 = table56
					local f350 = t668.Create
					local t669 = {
						BackgroundColor3 = table56.MainColor,
						BorderSizePixel = 0,
						Size = UDim2.new(1, 0, 0, 0),
						ZIndex = 2
					}
					local v855
					v855 = p182.Side == 1 and v828 or v829
					t669.Parent = v855
					local v856 = f350(t668, "Frame", t669)
					local t670 = table56
					local f351 = t670.Create
					local t671 = {
						Color = table56.OutlineColor,
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = v856
					}
					local v857 = f351(t670, "UIStroke", t671)
					local t672 = table56
					local AddToRegistry69 = t672.AddToRegistry
					local t673 = { BackgroundColor3 = "MainColor" }
					AddToRegistry69(t672, v856, t673)
					local t674 = table56
					local AddToRegistry70 = t674.AddToRegistry
					local t675 = { Color = "OutlineColor" }
					AddToRegistry70(t674, v857, t675)
					table56:AddGradient(v856)
					local t676 = table56
					local f352 = t676.Create
					local t677 = {
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 4, 0, 2),
						Size = UDim2.new(1, -8, 0, 22),
						ZIndex = 5,
						Parent = v856
					}
					local v858 = f352(t676, "Frame", t677)
					local t678 = table56
					local f353 = t678.Create
					local t679 = {
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Left,
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, 0),
						Parent = v858
					}
					f353(t678, "UIListLayout", t679)
					local t680 = table56
					local f354 = t680.Create
					local t681 = {
						BackgroundColor3 = table56.AccentColor,
						BorderSizePixel = 0,
						Position = UDim2.new(0, 0, 0, 22),
						Size = UDim2.new(0, 0, 0, 2),
						ZIndex = 10,
						Parent = v856
					}
					local v859 = f354(t680, "Frame", t681)
					local t682 = table56
					local AddToRegistry71 = t682.AddToRegistry
					local t683 = { BackgroundColor3 = "AccentColor" }
					AddToRegistry71(t682, v859, t683)
					local t684 = {}

					function t667:AddTab(p183)
						local object94 = {}
						local t685 = table56
						local f355 = t685.Create
						local t686 = {
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Size = UDim2.new(0.5, 0, 1, 0),
							ZIndex = 6,
							Parent = v858
						}
						local object95 = f355(t685, "Frame", t686)
						t684[#t684 + 1] = object95
						local _ = next
						local v860 = t684
						local v861 = nil
						while true do
							local v862
							v861, v862 = next(v860, v861)
							if v861 == nil then
								break
							end
							v862.Size = UDim2.new(1 / #t684, 0, 1, 0)
						end
						local t687 = table56
						local CreateLabel29 = t687.CreateLabel
						local t688 = {
							Size = UDim2.new(1, 0, 1, 0),
							TextSize = 13,
							Text = p183,
							TextXAlignment = Enum.TextXAlignment.Center,
							ZIndex = 7,
							Parent = object95
						}
						local v863 = CreateLabel29(t687, t688)
						local t689 = table56
						local f356 = t689.Create
						local t690 = {
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 6, 0, 26),
							Size = UDim2.new(1, -8, 1, -26),
							ZIndex = 1,
							Visible = false,
							Parent = v856
						}
						local v864 = f356(t689, "Frame", t690)
						local t691 = table56
						local f357 = t691.Create
						local t692 = {
							BackgroundColor3 = table56.MainColor,
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 0, 0, 26),
							Size = UDim2.new(1, 0, 1, -26),
							ZIndex = 50,
							Parent = v856
						}
						local v865 = f357(t691, "Frame", t692)
						local t693 = table56
						local AddToRegistry72 = t693.AddToRegistry
						local t694 = { BackgroundColor3 = "MainColor" }
						AddToRegistry72(t693, v865, t694)
						local t695 = table56
						local f358 = t695.Create
						local t696 = {
							FillDirection = Enum.FillDirection.Vertical,
							SortOrder = Enum.SortOrder.LayoutOrder,
							Parent = v864
						}
						f358(t695, "UIListLayout", t696)

						function object94.Show()
							local _ = next
							local Tabs3 = t667.Tabs
							local v866 = nil
							while true do
								local object96
								v866, object96 = next(Tabs3, v866)
								if v866 == nil then
									break
								end
								object96:Hide()
							end
							v865.BackgroundTransparency = 0
							v864.Visible = true
							local t697 = tweenService
							local f359 = t697.Create
							local v867 = v865
							local v868 = TweenInfo.new(
								0.15,
								Enum.EasingStyle.Quad,
								Enum.EasingDirection.Out
							)
							local t698 = { BackgroundTransparency = 1 }
							f359(t697, v867, v868, t698):Play()
							v863.TextColor3 = table56.AccentColor
							table56.RegistryMap[v863].Properties.TextColor3 = "AccentColor"
							object94:Resize()

							local function f360()
								local v869 = object95.AbsolutePosition.X
								local v870 = v858.AbsolutePosition.X
								local v871 = object95.AbsoluteSize.X
								local v872 = UDim2.new(0, 4 + (v869 - v870), 0, 22)
								local v873 = UDim2.new(0, v871, 0, 2)
								if v859.Size.X.Offset == 0 then
									v859.Position = v872
									v859.Size = v873
								else
									local t699 = tweenService
									local f361 = t699.Create
									local v874 = v859
									local v875 = TweenInfo.new(
										0.2,
										Enum.EasingStyle.Quad,
										Enum.EasingDirection.Out
									)
									local t700 = { Position = v872, Size = v873 }
									f361(t699, v874, v875, t700):Play()
								end
							end

							task.defer(f360)
						end

						function object94.Hide()
							v864.Visible = false
							v863.TextColor3 = table56.FontColor
							table56.RegistryMap[v863].Properties.TextColor3 = "FontColor"
						end

						function object94.Resize()
							local v876 = 0
							local _ = next
							local Tabs4 = t667.Tabs
							local v877 = nil
							while true do
								local _
								v877, _ = next(Tabs4, v877)
								if v877 == nil then
									break
								end
								v876 = v876 + 1
							end
							local _ = next
							local v878 = t684
							local v879 = nil
							while true do
								local v880
								v879, v880 = next(v878, v879)
								if v879 == nil then
									break
								end
								v880.Size = UDim2.new(1 / v876, 0, 1, 0)
							end
							if not v864.Visible then
								return
							end
							local v881 = 0
							local _ = next
							local v882, v883
							v883, v882 = v864:GetChildren()
							while true do
								local object97
								v882, object97 = next(v883, v882)
								if v882 == nil then
									break
								end
								if not (object97:IsA("UIListLayout") or not object97.Visible) then
									v881 = v881 + object97.Size.Y.Offset
								end
							end
							v856.Size = UDim2.new(1, 0, 0, 26 + v881 + 8)
						end

						local function f362(p184)
							if p184.UserInputType == Enum.UserInputType.MouseButton1 and
								not table56:MouseIsOverOpenedFrame() then
								table56:PlayClickSound()
								object94:Show()
								object94:Resize()
							end
						end

						object95.InputBegan:Connect(f362)
						object94.Container = v864
						object94.BoxFrame = v856
						object94.Tab = t667.ParentTab
						local condition71 = t667.ParentTab
						if condition71 then
							condition71 = t667.ParentTab.Name
						end
						object94.TabName = condition71
						t667.Tabs[p183] = object94
						setmetatable(object94, t278)
						object94:AddBlank(3)
						object94:Resize()
						if #v858:GetChildren() == 2 then
							object94:Show()
						end
						return object94
					end

					local Tabboxes2 = object86.Tabboxes
					if p182.Name then
					end
					Tabboxes2[""] = t667
					object86.TabboxCount = object86.TabboxCount + 1
					return t667
				end

				function object86:AddLeftTabbox(p185)
					local t701 = object86
					local AddTabbox = t701.AddTabbox
					local t702 = { Name = p185, Side = 1 }
					return (AddTabbox(t701, t702))
				end

				function object86:AddRightTabbox(p186)
					local t703 = object86
					local AddTabbox2 = t703.AddTabbox
					local t704 = { Name = p186, Side = 2 }
					return (AddTabbox2(t703, t704))
				end

				function object86.AddDynamicTabbox(_, p187)
					if (object86.GroupboxCount + object86.TabboxCount) % 2 == 0 then
						return (object86:AddLeftTabbox(p187))
					end
					return (object86:AddRightTabbox(p187))
				end

				local function f363(p188)
					if p188.UserInputType == Enum.UserInputType.MouseButton1 then
						table56:PlayClickSound()
						object86:ShowTab()
					end
				end

				object87.InputBegan:Connect(f363)
				if #v819:GetChildren() == 1 then
					object86:ShowTab()
				end
				t580.Tabs[p175] = object86
				return object86
			end

			local t705 = table56
			local f364 = t705.Create
			v810 = "TextButton"
			v811 = { BackgroundTransparency = 1 }
			v811.Size = UDim2.new(0, 0, 0, 0)
			v811.Visible = true
			v811.Text = ""
			v811.Modal = false
			v811.Parent = v391
			local v884 = f364(t705, v810, v811)
			v810 = false
			v811 = false
			local game5 = game
			v812 = game5
			local object98 = game5.GetService(v812, "UserInputService")
			v812 = nil

			function table56.Toggle()
				-- warn("[PXMENU] Library.Toggle entered") -- TRACE
				if v810 then
					return
				end
				local condition72
				condition72 = 0.01 < t598.MenuFadeTime
				if condition72 then
					v810 = true
				end
				v399 = not v399
				v884.Modal = v399
				if v399 then
					object98.MouseBehavior = Enum.MouseBehavior.Default
					object98.MouseIconEnabled = true
					if not v812 then
						local function f365()
							if not v399 then
								return
							end
							if object98.MouseBehavior ~= Enum.MouseBehavior.Default then
								object98.MouseBehavior = Enum.MouseBehavior.Default
							end
							if not object98.MouseIconEnabled then
								object98.MouseIconEnabled = true
							end
						end

						v812 = game:GetService("RunService").RenderStepped:Connect(f365)
						shared._LarpantirX_MouseEnforce = v812
					end
				elseif v812 then
					v812:Disconnect()
					v812 = nil
					shared._LarpantirX_MouseEnforce = nil
				end
				if v399 then
					v804.Visible = true
				end
				if not v399 then
					local _ = next
					local v885 = t64
					local v886 = nil
					while true do
						local object99
						v886, object99 = next(v885, v886)
						if v886 == nil then
							break
						end
						object99:Hide()
					end
					local _ = next
					local v887 = t66
					local v888 = nil
					while true do
						local v889
						v888, v889 = next(v887, v888)
						if v888 == nil then
							break
						end
						v889:Hide()
					end
					local _ = next
					local v890 = t67
					local v891 = nil
					while true do
						local v892
						v891, v892 = next(v890, v891)
						if v891 == nil then
							break
						end
						v892.Visible = false
					end
					local _ = next
					local v893 = t68
					local v894 = nil
					while true do
						local v895
						v894, v895 = next(v893, v894)
						if v894 == nil then
							break
						end
						v895.Visible = false
					end
				end
				v811 = true
				v804.Visible = v399
				v810 = false
			end

			local function f366(p189, p190)
				-- warn("[PXMENU] key " .. tostring(p189.KeyCode) .. " bind=" .. tostring(type(table56.ToggleKeybind))) -- TRACE
				if type(table56.ToggleKeybind) == "table" and
					table56.ToggleKeybind.Type == "KeyPicker" then
					if p189.UserInputType == Enum.UserInputType.Keyboard and
						p189.KeyCode.Name == table56.ToggleKeybind.Value then
						task.spawn(table56.Toggle)
					end
				elseif p189.KeyCode == Enum.KeyCode.End or -- FIX: End as fallback bind
					p189.KeyCode == Enum.KeyCode.RightControl or
					p189.KeyCode == Enum.KeyCode.RightShift and not p190 then
					task.spawn(table56.Toggle)
				end
			end

			table56:GiveSignal(object98.InputBegan:Connect(f366))
			if t598.AutoShow then
				task.spawn(table56.Toggle)
			end
			t580.Holder = v804
			return t580
		end

		table56.CreateWindow = f67
		f67 = false

		local function f367()
			if f67 then
				return
			end
			f67 = true

			local function f368()
				local v896 = f167()
				local _ = next
				local v897 = t63
				local v898 = nil
				while true do
					local t706
					v898, t706 = next(v897, v898)
					if v898 == nil then
						break
					end
					if t706.Type == "Dropdown" and t706.SpecialType == "Player" then
						t706:SetValues(v896)
					end
				end
				f67 = false
			end

			task.delay(0.1, f368)
		end

		players4.PlayerAdded:Connect(f367)
		players4.PlayerRemoving:Connect(f367)
		return table56
	end

	return (f65())
