	LPH_ATTRIBUTES(VM(NONE))
	local t5030 = {}
	local v5363 = p1563("Menu/CombatTab")
	local Configuration = p1563("Utility/Configuration")
	local v5365 = p1563("Menu/FunTab")
	local v5366 = p1563("Menu/GameTab")
	local v5367 = p1563("GUI/Library")
	local v5368 = p1563("Utility/Logger")
	local Maid = p1563("Utility/Maid")
	local v5369 = p1563("Menu/LarpantirXTab")
	local v5370 = p1563("GUI/SaveManager")
	local Signal = p1563("Utility/Signal")
	local v5371 = p1563("GUI/ThemeManager")
	local v5372 = p1563("Menu/VisualsTab")
	local runService32 = game:GetService("RunService")
	local stats3 = game:GetService("Stats")
	local players71 = game:GetService("Players")
	local userInputService8 = game:GetService("UserInputService")
	local v5373 = Signal.new(runService32.RenderStepped)
	local v5374 = Maid.new()

	local function f1827(p1564)
		if p1564 and type(p1564) == "string" and #p1564 == 4 then
			return tonumber(p1564:sub(1, 3)) .. "." .. tonumber(p1564:sub(4, 4))
		end
		if not p1564 then
			p1564 = "TEST VERSION"
		end
		return p1564
	end

	t5030.VERSION = f1827(v5362)
	local Unknown = "Unknown"

	local function f1828()
		local v5375 = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
		if not v5375 then
			v5375 = "Unknown"
		end
		Unknown = v5375
	end

	pcall(f1828)
	local DEV = v200
	if not DEV then
		DEV = "DEV"
	end
	local v5376 = "Larpantir X | " .. Unknown .. " | @" .. DEV

	function t5030.init(p1565)
		-- warn("[PXMENU] init start") -- TRACE
		local function f1829()
			if p1565 then
				p1565()
			else
				task.wait()
			end
		end

		local v5377 = nil

		local function f1830()
			local t5033 = v5367
			local CreateWindow = t5033.CreateWindow
			local t5034 = {
				Title = v5376,
				Center = true,
				AutoShow = false,
				Size = UDim2.fromOffset(680, 620),
				TabPadding = 6,
				MenuFadeTime = 0.13
			}
			v5377 = CreateWindow(t5033, t5034)
		end

		local v5378, v5379
		v5379, v5378 = pcall(f1830)  -- FIX: decompiler lost the pcall callee
		-- warn("[PXMENU] CreateWindow ok=" .. tostring(v5379) .. " win=" .. tostring(v5377) .. " err=" .. tostring(v5378)) -- TRACE
		if not (v5379 and v5377) then
			pcall(  -- FIX: decompiler lost the pcall callee
				v5368.warn,
				"Larpantir X: Library:CreateWindow failed (%s) — Menu cannot render this session.",
				tostring(v5378)
			)
			return
		end
		-- warn("[PXMENU] CreateWindow ok") -- TRACE
		v5371:SetLibrary(v5367)
		v5371:SetFolder("LarpantirX/Themes")
		v5370:SetLibrary(v5367)
		v5370:IgnoreThemeSettings()
		v5370:SetFolder("LarpantirX/Configs")
		local t5035 = v5370
		local SetIgnoreIndexes = t5035.SetIgnoreIndexes
		local t5036 = {
			"Flight",
			"NoClip",
			"Speedhack",
			"InfiniteJump",
			"TweenToObjective",
			"ApBreaker"
		}
		SetIgnoreIndexes(t5035, t5036)
		f1829()

		local function f1831(p1566, p1567)
			-- warn("[PXMENU] tab >> " .. tostring(p1566)) -- TRACE
			if type(p1567) ~= "function" then
				return false
			end
			local v5380, v5381
			v5381, v5380 = pcall(p1567, v5377)
			if not v5381 then
				pcall(
					v5368.warn,
					"Larpantir X: %s init failed (%s) — tab will be empty/missing.",
					p1566,
					tostring(v5380)
				)
			end
			-- warn("[PXMENU] tab << " .. tostring(p1566) .. " ok=" .. tostring(v5381)) -- TRACE
			return v5381
		end

		local init2 = v5363
		if init2 then
			init2 = v5363.init
		end
		f1831("CombatTab", init2)
		f1829()
		local v5382 = BuilderTab
		if v5382 then
			v5382 = BuilderTab.init
		end
		f1831("BuilderTab", v5382)
		f1829()
		local init3 = v5366
		if init3 then
			init3 = v5366.init
		end
		f1831("GameTab", init3)
		f1829()
		local init4 = v5372
		if init4 then
			init4 = v5372.init
		end
		f1831("VisualsTab", init4)
		f1829()
		local init5 = v5365
		if init5 then
			init5 = v5365.init
		end
		f1831("FunTab", init5)
		f1829()
		local v5383 = v5369
		local pcall20 = f1831
		local f1832 = v5383
		if v5383 then
			pcall20 = f1831
			f1832 = v5369.init
		end
		pcall20("LarpantirXTab", f1832)
		pcall20 = f1829
		pcall20()
		pcall20 = pcall

		local function f1833()
			if v5369 and v5369.wireFunMode then
				v5369.wireFunMode(v5365)
			end
		end

		pcall20(f1833)
		pcall20 = os.clock()

		local function f1834(p1568)
			if not p1568 then
				return 0
			end
			local v5384, v5385
			v5385, v5384 = pcall(p1568.GetValue, p1568)
			if v5385 then
				v5385 = type(v5384) == "number"
			end
			v5385 = v5385 and v5384 or 0
			return v5385
		end

		f1832 = v5374
		local f1835 = f1832
		f1832 = f1832.add
		local f1836 = v5373

		local wmLast = os.clock() -- FIX: pcall20 is reused as `pcall` later, clobbering this upvalue
		local function f1837()
			if os.clock() - wmLast <= 0.5 then
				return
			end
			wmLast = os.clock()
			local v5386 = stats3:FindFirstChild("Network")
			local v5387 = stats3:FindFirstChild("Workspace")
			local v5388 = stats3:FindFirstChild("PerformanceStats")
			v5386 = v5386 and v5386:FindFirstChild("ServerStatsItem") or nil
			local f1838 = f1834
			if v5386 then
				v5386 = v5386:FindFirstChild("Data Ping")
			end
			local v5389 = f1838(v5386)
			local f1839 = f1834
			if v5387 then
				v5387 = v5387:FindFirstChild("Heartbeat")
			end
			local v5390 = f1839(v5387)
			local f1840 = f1834
			local cpu
			if v5388 then
				cpu = v5388:FindFirstChild("CPU")
			else
				cpu = v5388
			end
			local v5391 = f1840(cpu)
			local f1841 = f1834
			if v5388 then
				v5388 = v5388:FindFirstChild("GPU")
			end
			local v5392 = f1841(v5388)
			local v5393 = string.format(
				"%s | %.2fms | %.1f/s | %.1fms | %.1fms",
				v5376,
				v5389,
				v5390,
				v5391,
				v5392
			)
			local Target
			if Configuration.expectToggleValue("ShowDebugInformation") then
				local t5037 = players71.LocalPlayer
				if t5037 then
					t5037 = players71.LocalPlayer:GetMouse()
				end
				local t5038 = players71.LocalPlayer
				if t5038 then
					t5038 = players71.LocalPlayer.Character
				end
				if t5038 then
					t5038 = t5038:FindFirstChild("HumanoidRootPart")
				end
				if t5038 then
					t5038 = t5038.Position
				end
				t5038 = t5038 and
					string.format("(%.2f, %.2f, %.2f)", t5038.X, t5038.Y, t5038.Z) or v194
				if t5037 then
					Target = t5037.Target
				else
					Target = t5037
				end
				Target = Target and t5037.Target:GetFullName() or v194
				v5393 = (v5393 .. " | " .. t5038) .. " | " .. Target
			end
			v5367:SetWatermark(v5393)
		end

		f1832(f1835, f1836:connect("Menu_WatermarkUpdate", f1837))
		f1832 = nil
		pcall20 = pcall

		local function f1842()
			f1832 = Signal.new(userInputService8.InputBegan)
		end

		local v5394, v5395
		v5395, v5394 = pcall(f1842) -- FIX: f1835 is the maid table, not the callee
		if not (v5395 and f1832) then
			pcall20 = pcall
			f1836(
				v5368.warn,
				"Larpantir X: InputBegan signal creation failed (%s) — F8/Equals keybinds inactive.",
				tostring(v5394)
			)
			f1832 = nil
		end
		if f1832 then
			local function f1843(p1569, p1570)
				if p1570 then
					return
				end
				if not Configuration.expectToggleValue("ShowDebugInformation") then
					return
				end
				if p1569.KeyCode == Enum.KeyCode.F8 then
					local t5039 = players71.LocalPlayer
					if t5039 then
						t5039 = players71.LocalPlayer:GetMouse()
					end
					if t5039 then
						t5039 = t5039.Target
					end
					if not t5039 then
						return
					end
					t5039.Name = tostring(math.random(100000, 1000000))
					return (v5368.mnnotify(
						"The target has been renamed to '%s' as a marker.",
						t5039.Name
					))
				end
				if p1569.KeyCode == Enum.KeyCode.Equals and v5367.Recording then
					local t5040 = players71.LocalPlayer
					if t5040 then
						t5040 = players71.LocalPlayer.Character
					end
					if t5040 then
						t5040 = t5040:FindFirstChild("HumanoidRootPart")
					end
					if t5040 then
						t5040 = t5040.Position
					end
					t5040 = t5040 and
						string.format(
							"CFrame.new(%.2f, %.2f, %.2f)",
							t5040.X,
							t5040.Y,
							t5040.Z
						) or v194
					v5367.PositionList[#v5367.PositionList + 1] = t5040
				end
			end

			f1832:connect("Menu_InputBegan", f1843)
		end
		local _ = pcall

		local function f1844()
			if Options and Options.MenuKeybind then
				v5367.ToggleKeybind = Options.MenuKeybind
			end
		end

		pcall(f1844)
		pcall20 = pcall

		local function f1845()
			v5370:LoadAutoloadConfig()
		end

		pcall(f1845)
		pcall20 = pcall

		local function f1846()
			local v5396, v5397, v5398
			v5398, v5397, v5396 = p1563("Game/AEConfigManager").loadAutoload()
			if v5398 and v5396 then
				v5367:Notify(string.format("AE autoload %q loaded", v5396))
			elseif v5397 then
				v5367:Notify(string.format("AE autoload failed: %s", v5397))
			end
		end

		pcall(f1846)
		-- warn("[PXMENU] init reached end") -- TRACE
		pcall(v5368.warn, "Menu initialized.")
	end

	function t5030.show()
		-- warn("[PXMENU] show() called") -- TRACE
		if shared.Palantir and shared.Palantir.silent then
			return
		end

		local function f1847()
			local function f1848()
				v5367:Toggle()
			end

			local v5399, v5400
			v5400, v5399 = pcall(f1848)
			-- warn("[PXMENU] Toggle ok=" .. tostring(v5400) .. " err=" .. tostring(v5399) .. " ToggleType=" .. tostring(type(v5367.Toggle)) .. " libType=" .. tostring(type(v5367))) -- TRACE
			if not v5400 then
				pcall(
					v5368.warn,
					"Larpantir X: Menu.show Library:Toggle threw (%s) — retrying once.",
					tostring(v5399)
				)

				local function f1849()
					v5367:Toggle()
				end

				pcall(f1849)
			end

			local function f1850()
				local function f1851()
					if v5367.SnapDependencyBoxes then
						v5367:SnapDependencyBoxes()
					end
				end

				pcall(f1851)
			end

			task.defer(f1850)
		end

		task.spawn(f1847)
	end

	function t5030.detach()
		v5374:clean()
		v5367:Unload()
		v5368.warn("Menu detached.")
	end

	return t5030
