	LPH_ATTRIBUTES(VM(NONE))
	local t5487 = {}
	local v5812 = p1743("Menu/ExploitTab")
	local v5813 = p1743("Features/Combat/AutoAssassinate")
	local v5814 = p1743("Features/Game/DepthsEscape")
	local v5815 = p1743("Features/Game/Freecam")
	local v5816 = p1743("Menu/VisualsTab")
	local v5817 = p1743("Features/Game/ProximityDisable")
	local v5818 = p1743("Features/Game/Spoofing")
	local Configuration = p1743("Utility/Configuration")
	local v5820 = p1743("Features/Game/GankPing")
	local v5821 = p1743("Game/Hooking")
	local v5822 = p1743("Features/Game/Removal")
	local KeyHandling = p1743("Game/KeyHandling")
	local v5824 = p1743("Utility/Logger")
	local v5825 = p1743("Features/Combat/StateListener")
	local players73 = game:GetService("Players")
	local v5826 = p1743("Features/Game/Tweening")

	function t5487.initMovementSection(p1744)
		local AddToggle54 = p1744.AddToggle
		local t5488 = {
			Text = "Speed",
			Tooltip = "Increases your movement speed.",
			Default = false
		}
		local t5489 = AddToggle54(p1744, "Speedhack", t5488)
		local AddKeyPicker4 = t5489.AddKeyPicker
		local t5490 = { Default = v194, SyncToggleState = true, Text = "Speed" }
		AddKeyPicker4(t5489, "SpeedhackKeybind", t5490)
		local AddDependencyBox10 = p1744:AddDependencyBox()
		local AddSlider15 = AddDependencyBox10.AddSlider
		local t5491 = {
			Text = "Speedhack Speed",
			Default = 200,
			Min = 0,
			Max = 300,
			Suffix = "/s",
			Rounding = 0
		}
		AddSlider15(AddDependencyBox10, "SpeedhackSpeed", t5491)
		local AddToggle55 = p1744.AddToggle
		local t5492 = {
			Text = "Timer",
			Tooltip = "Smoother movement style; works best at lower speed.",
			Default = false
		}
		local t5493 = AddToggle55(p1744, "CFrameSpeed", t5492)
		local AddKeyPicker5 = t5493.AddKeyPicker
		local t5494 = { Default = v194, SyncToggleState = true, Text = "Timer" }
		AddKeyPicker5(t5493, "CFrameSpeedKeybind", t5494)
		local AddDependencyBox11 = p1744:AddDependencyBox()
		local AddSlider16 = AddDependencyBox11.AddSlider
		local t5495 = {
			Text = "Timer Multiplier",
			Default = 1,
			Min = 1,
			Max = 20,
			Suffix = "x",
			Rounding = 1
		}
		AddSlider16(AddDependencyBox11, "CFrameSpeedMultiplier", t5495)
		local AddToggle56 = AddDependencyBox11.AddToggle
		local t5496 = {
			Text = "Legit Timer",
			Default = false,
			Tooltip = "Pauses the timer while you're stunned so movement matches what a normal player would look like."
		}
		AddToggle56(AddDependencyBox11, "LegitTimer", t5496)
		local AddToggle57 = p1744.AddToggle
		local t5497 = {
			Text = "Flight",
			Tooltip = "Lets you move freely in the air.",
			Default = false
		}

		function t5497.Callback()
			pcall(v5821.refreshNewindexHook)
			if shared.LarpantirX_BustMovementCache then
				pcall(shared.LarpantirX_BustMovementCache)
			end
		end

		local t5498 = AddToggle57(p1744, "Flight", t5497)
		local AddKeyPicker6 = t5498.AddKeyPicker
		local t5499 = { Default = v194, SyncToggleState = true, Text = "Flight" }
		AddKeyPicker6(t5498, "FlightKeybind", t5499)
		local AddToggleNoFall = p1744.AddToggle
		local tNoFall = {
			Text = "No Fall Damage",
			Tooltip = "Prevents the client from recognizing the NoFall effect.",
			Default = false
		}

		function tNoFall.Callback()
			pcall(v5821._refreshHookCache) -- FIX: refresh the cached flag before enabling the hook
			pcall(v5821.refreshHasEffectHook) -- FIX: expose the existing NoFall hook in Game > Movement
		end

		AddToggleNoFall(p1744, "NoFallDamage", tNoFall)
		local AddDependencyBox12 = p1744:AddDependencyBox()
		local AddSlider17 = AddDependencyBox12.AddSlider
		local t5500 = {
			Text = "Flight Speed",
			Default = 200,
			Min = 0,
			Max = 450,
			Suffix = "/s",
			Rounding = 0
		}
		AddSlider17(AddDependencyBox12, "FlightSpeed", t5500)
		local AddSlider18 = AddDependencyBox12.AddSlider
		local t5501 = {
			Text = "Spacebar Flight Speed",
			Default = 150,
			Min = 0,
			Max = 450,
			Suffix = "/s",
			Rounding = 0
		}
		AddSlider18(AddDependencyBox12, "FlightUpSpeed", t5501)
		local AddToggle58 = p1744.AddToggle
		local t5502 = {
			Text = "No Clip",
			Tooltip = "Lets you pass through solid objects.",
			Default = false
		}

		function t5502.Callback()
			pcall(v5821.refreshNewindexHook)
			pcall(v5821.refreshNamecallHook)
		end

		local t5503 = AddToggle58(p1744, "NoClip", t5502)
		local AddKeyPicker7 = t5503.AddKeyPicker
		local t5504 = { Default = v194, SyncToggleState = true, Text = "No Clip" }
		AddKeyPicker7(t5503, "NoClipKeybind", t5504)
		local AddDependencyBox13 = p1744:AddDependencyBox()
		local AddToggle59 = AddDependencyBox13.AddToggle
		local t5505 = {
			Text = "Collisions While Knocked",
			Tooltip = "Keeps you solid while knocked.",
			Default = false
		}
		AddToggle59(AddDependencyBox13, "NoClipCollisionsKnocked", t5505)
		local AddToggle60 = p1744.AddToggle
		local t5506 = {
			Text = "Auto Sprint",
			Tooltip = "Starts sprinting the moment you begin moving.",
			Default = false
		}

		function t5506.Callback(p1745)
			local _ = pcall
			local setTickHookEnabled2 = v5821.setTickHookEnabled
			local v5827
			v5827 = p1745 == true
			pcall(setTickHookEnabled2, v5827)
		end

		AddToggle60(p1744, "AutoSprint", t5506)
		local AddDependencyBox14 = p1744:AddDependencyBox()
		local AddToggle61 = AddDependencyBox14.AddToggle
		local t5507 = {
			Text = "Auto Sprint On Crouch",
			Tooltip = "Allows Auto Sprint to work while crouched.",
			Default = false
		}
		AddToggle61(AddDependencyBox14, "AutoSprintOnCrouch", t5507)
		local AddToggle62 = AddDependencyBox14.AddToggle
		local t5508 = {
			Text = "Auto Sprint Delay",
			Tooltip = "Adds a small delay before Auto Sprint kicks in.",
			Default = false
		}
		AddToggle62(AddDependencyBox14, "AutoSprintDelay", t5508)
		local AddDependencyBox15 = AddDependencyBox14:AddDependencyBox()
		local AddSlider19 = AddDependencyBox15.AddSlider
		local t5509 = {
			Text = "Auto Sprint Delay Time",
			Default = 0.2,
			Min = 0,
			Max = 5,
			Suffix = "s",
			Rounding = 2
		}
		AddSlider19(AddDependencyBox15, "AutoSprintDelayTime", t5509)

		local function f2073(p1746, p1747, p1748)
			local function f2074()
				p1747:SetupDependencies(p1748)
			end

			local v5828, v5829
			v5829, v5828 = pcall(f2074)
			if not v5829 then
				local warn14 = v5824.warn
				warn14(string.format( -- FIX: argument was dropped
					"Larpantir X: SetupDependencies(%s) failed: %s",
					p1746,
					tostring(v5828)
				))
			end
		end

		local v5830 = table.create(1)
		local t5510 = { Toggles.Speedhack, true }
		v5830[1] = t5510
		f2073("Speedhack", AddDependencyBox10, v5830)
		local v5831 = table.create(1)
		local t5511 = { Toggles.CFrameSpeed, true }
		v5831[1] = t5511
		f2073("CFrameSpeed", AddDependencyBox11, v5831)
		local v5832 = table.create(1)
		local t5512 = { Toggles.Flight, true }
		v5832[1] = t5512
		f2073("Flight", AddDependencyBox12, v5832)
		local v5833 = table.create(1)
		local t5513 = { Toggles.NoClip, true }
		v5833[1] = t5513
		f2073("NoClip", AddDependencyBox13, v5833)
		local v5834 = table.create(1)
		local t5514 = { Toggles.AutoSprintDelay, true }
		v5834[1] = t5514
		f2073("AutoSprintDelay", AddDependencyBox15, v5834)
		local v5835 = table.create(1)
		local t5515 = { Toggles.AutoSprint, true }
		v5835[1] = t5515
		f2073("AutoSprint", AddDependencyBox14, v5835)
	end

	function t5487.initCharacterCombatSection(p1749)
		local AddToggle63 = p1749.AddToggle
		local t5516 = {
			Text = "Auto Parry Breaker",
			Tooltip = "Disrupts opponents' auto-parry attempts.",
			Default = false,
			Unsafe = true
		}
		local t5517 = AddToggle63(p1749, "ApBreaker", t5516)
		local AddKeyPicker8 = t5517.AddKeyPicker
		local t5518 = { Default = v194, SyncToggleState = true, Text = "Auto Parry Breaker" }
		AddKeyPicker8(t5517, "apbreakerKeybind", t5518)
		local AddDependencyBox16 = p1749:AddDependencyBox()
		local AddDropdown8 = AddDependencyBox16.AddDropdown
		local t5519 = { Text = "Method" }
		local t5520 = { "Method 1", "Method 2", "Method 3" }
		t5519.Values = t5520
		t5519.Default = "Method 1"
		t5519.Tooltip = "Pick the option that works best for you."
		AddDropdown8(AddDependencyBox16, "ApBreakerMethod", t5519)
		local AddSlider20 = AddDependencyBox16.AddSlider
		local t5521 = {
			Text = "AP Breaker Intensity",
			Tooltip = "How frequently the feature is applied.",
			Default = 250,
			Min = 1,
			Max = 250,
			Suffix = " anim/s",
			Rounding = 0
		}

		function t5521.Callback(p1750)
			shared.LarpantirX_ApBreakerIntensity = p1750
		end

		local t5522 = AddSlider20(AddDependencyBox16, "ApBreakerIntensity", t5521)
		shared.LarpantirX_ApBreakerIntensity = t5522.Value
		local AddSlider21 = AddDependencyBox16.AddSlider
		local t5523 = {
			Text = "Method 2 Fake Anim Time",
			Tooltip = "How long Method 2 keeps the fake anim active before releasing.",
			Default = 50,
			Min = 5,
			Max = 200,
			Suffix = " ms",
			Rounding = 0
		}

		function t5523.Callback(p1751)
			shared.LarpantirX_ApBreakerCoreHoldMs = p1751
		end

		local t5524 = AddSlider21(AddDependencyBox16, "ApBreakerCoreHoldMs", t5523)
		shared.LarpantirX_ApBreakerCoreHoldMs = t5524.Value
		local AddDropdown9 = AddDependencyBox16.AddDropdown
		local t5525 = {
			Text = "Method 2 Anim Types",
			Tooltip = "Which attack types Method 2 processes. M1s and Criticals are the default; Mantras may lose their visible animation because Method 2's blending doesn't hold up on longer multi-stage moves."
		}
		local t5526 = { "M1", "Critical", "Mantra" }
		t5525.Values = t5526
		local t5527 = { M1 = true, Critical = true }
		t5525.Default = t5527
		t5525.Multi = true
		t5525.AllowNull = false
		AddDropdown9(AddDependencyBox16, "ApBreakerSwapTags", t5525)
		local AddToggle64 = p1749.AddToggle
		local t5528 = {
			Text = "Agility Spoofer",
			Tooltip = "Adjusts how nimble your character feels.",
			Default = false
		}
		AddToggle64(p1749, "AgilitySpoof", t5528)
		local AddDependencyBox17 = p1749:AddDependencyBox()
		local AddToggle65 = AddDependencyBox17.AddToggle
		local t5529 = {
			Text = "Boost Agility Directly",
			Tooltip = "Directly raises Agility without spending points.",
			Default = false
		}
		AddToggle65(AddDependencyBox17, "BoostAgilityDirectly", t5529)
		local AddSlider22 = AddDependencyBox17.AddSlider
		local t5530 = {
			Text = "Agility Value",
			Default = 0,
			Min = 0,
			Max = 400,
			Suffix = "pts",
			Rounding = 0
		}
		AddSlider22(AddDependencyBox17, "AgilitySpoof", t5530)
		local AddDropdown10 = p1749.AddDropdown
		local t5531 = { Text = "Spoofers" }
		local t5532 = { "Freestylers Band", "Konga Clutch Ring", "Emote Spoofer", "Max Momentum" }
		t5531.Values = t5532
		t5531.Default = {}
		t5531.Multi = true
		t5531.AllowNull = true

		function t5531.Callback()
			pcall(v5821.refreshNamecallHook)
		end

		AddDropdown10(p1749, "ActiveSpoofers", t5531)
		local AddToggle66 = p1749.AddToggle
		local t5533 = {
			Text = "Ping Compensation Spoofer",
			Default = false,
			Tooltip = "Makes the server treat your inputs as if you have higher latency."
		}
		local v5836 = AddToggle66(p1749, "PingCompensationSpoofer", t5533)
		local AddDependencyBox18 = p1749:AddDependencyBox()
		local AddSlider23 = AddDependencyBox18.AddSlider
		local t5534 = {
			Text = "Spoofed Ping",
			Default = 150,
			Min = 50,
			Max = 500,
			Suffix = "ms",
			Rounding = 0
		}
		AddSlider23(AddDependencyBox18, "PingCompensationValue", t5534)
		local AddToggle67 = p1749.AddToggle
		local t5535 = {
			Text = "Assassinate",
			Tooltip = "Master toggle. When on, the keybind below auto-crouches + M1s a valid target (behind you, in range, you facing them, Dustlunge owned). Also enables the sprint/slide block sub-toggle.",
			Default = false
		}
		local v5837 = AddToggle67(p1749, "AutoAssassinate", t5535)
		local AddDependencyBox19 = p1749:AddDependencyBox()
		local AddToggle68 = AddDependencyBox19.AddToggle
		local t5536 = {
			Text = "Filter Allies",
			Tooltip = "Skip friends / guildmates / username-list entries.",
			Default = true
		}
		AddToggle68(AddDependencyBox19, "AutoAssassinateFilterAllies", t5536)
		local AddToggle69 = AddDependencyBox19.AddToggle
		local t5537 = {
			Text = "Block Sprint / Slide When Behind",
			Tooltip = "Locally applies NoSprint + NoSlide effects while a target is in your behind-arc so a crouch press never converts into a slide.",
			Default = true
		}
		AddToggle69(AddDependencyBox19, "AutoAssassinateBlockSprint", t5537)
		local AddToggle70 = AddDependencyBox19.AddToggle
		local t5538 = {
			Text = "Require Dustlunge",
			Tooltip = "Only allow assassinate if your character owns the Dustlunge talent. Off = fire the M1 regardless (useful for testing or other crouch-attack builds).",
			Default = true
		}
		AddToggle70(AddDependencyBox19, "AutoAssassinateRequireDustlunge", t5538)
		local AddLabel11 = AddDependencyBox19:AddLabel("Assassinate Keybind")
		local AddKeyPicker9 = AddLabel11.AddKeyPicker
		local t5539 = { Default = v194, SyncToggleState = false, Text = "Assassinate" }

		function t5539.Callback()
			v5813.attempt()
		end

		AddKeyPicker9(AddLabel11, "AssassinateKeybind", t5539)
		local SetupDependencies10 = AddDependencyBox16.SetupDependencies
		local v5838 = table.create(1)
		local t5540 = { Toggles.ApBreaker, true }
		v5838[1] = t5540
		SetupDependencies10(AddDependencyBox16, v5838)
		local SetupDependencies11 = AddDependencyBox17.SetupDependencies
		local v5839 = table.create(1)
		local t5541 = { Toggles.AgilitySpoof, true }
		v5839[1] = t5541
		SetupDependencies11(AddDependencyBox17, v5839)
		local SetupDependencies12 = AddDependencyBox18.SetupDependencies
		local v5840 = table.create(1)
		local t5542 = { v5836, true }
		v5840[1] = t5542
		SetupDependencies12(AddDependencyBox18, v5840)
		local SetupDependencies13 = AddDependencyBox19.SetupDependencies
		local v5841 = table.create(1)
		local t5543 = { v5837, true }
		v5841[1] = t5543
		SetupDependencies13(AddDependencyBox19, v5841)
	end

	function t5487.initCharacterMiscSection(p1752)
		local AddToggle71 = p1752.AddToggle
		local restrictedPlaceId = 6832944305
		local function enforceRestrictedMovement(p1753)
			if p1753 ~= true or game.PlaceId ~= restrictedPlaceId then
				return
			end
			for _, toggleName in ipairs({ "Speedhack", "Flight", "NoClip" }) do
				local toggle = Toggles and Toggles[toggleName]
				if toggle and toggle.Value then
					toggle:SetValue(false)
				end
			end
		end
		local restrictedMovementToggle = AddToggle71(p1752, "DisableMovementExploitsInPlace", {
			Text = "Chime Safe Mode",
			Tooltip = "In place 6832944305, disables Speed, Flight, and No Clip.",
			Default = true,
			Callback = enforceRestrictedMovement
		})
		if restrictedMovementToggle and restrictedMovementToggle.Value then
			enforceRestrictedMovement(true)
		end
		local t5544 = {
			Text = "Tween To Back",
			Tooltip = "Auto-follows the nearest valid target.",
			Default = false
		}

		local function f2075(p1753)
			if p1753 then
				return
			end
			v5826.stop("TweenToBack")
		end

		t5544.Callback = f2075
		local t5545 = AddToggle71(p1752, "TweenToBack", t5544)
		local AddKeyPicker10 = t5545.AddKeyPicker
		f2075 = { Default = v194, SyncToggleState = true, Text = "Tween To Back" }
		AddKeyPicker10(t5545, "TweenToBackKeybind", f2075)
		local AddDependencyBox20 = p1752:AddDependencyBox()
		local AddToggle72 = AddDependencyBox20.AddToggle
		f2075 = "StickyAttach"
		local t5546 = {
			Text = "Sticky Attach",
			Tooltip = "Keeps following the current target until it dies.",
			Default = false
		}
		AddToggle72(AddDependencyBox20, f2075, t5546)
		local AddToggle73 = AddDependencyBox20.AddToggle
		f2075 = "AttachIgnorePlayers"
		local t5547 = {
			Text = "Ignore Players",
			Tooltip = "Skip players when choosing a follow target.",
			Default = true
		}
		AddToggle73(AddDependencyBox20, f2075, t5547)
		local AddSlider24 = AddDependencyBox20.AddSlider
		f2075 = "BackOffset"
		local t5548 = {
			Text = "Distance To Entity",
			Default = 5,
			Min = -100,
			Max = 100,
			Suffix = "studs",
			Rounding = 0
		}
		AddSlider24(AddDependencyBox20, f2075, t5548)
		local AddSlider25 = AddDependencyBox20.AddSlider
		f2075 = "HeightOffset"
		local t5549 = {
			Text = "Height Offset",
			Default = 0,
			Min = -100,
			Max = 30,
			Suffix = "studs",
			Rounding = 0
		}
		AddSlider25(AddDependencyBox20, f2075, t5549)
		local AddToggle74 = p1752.AddToggle
		f2075 = "Freecam"
		local t5550 = {
			Text = "Freecam",
			Tooltip = "Lets you move the camera independently from your character.",
			Default = false
		}

		function t5550.Callback(p1754)
			if p1754 then
				v5815.enable()
			else
				v5815.disable()
			end
		end

		local t5551 = AddToggle74(p1752, f2075, t5550)
		f2075 = t5551
		local AddKeyPicker11 = t5551.AddKeyPicker
		local t5552 = { Default = v194, SyncToggleState = true, Text = "Freecam" }
		AddKeyPicker11(f2075, "FreecamKeybind", t5552)
		f2075 = p1752
		local t5553 = p1752.AddDependencyBox(f2075)
		f2075 = t5553.AddSlider
		local t5554 = {
			Text = "Freecam Speed",
			Tooltip = "How fast the freecam moves.",
			Default = 50,
			Min = 5,
			Max = 500,
			Suffix = "/s",
			Rounding = 0
		}
		f2075(t5553, "FreecamSpeed", t5554)
		f2075 = t5553.AddSlider
		local t5555 = {
			Text = "Mouse Sensitivity",
			Tooltip = "Adjusts how sensitive look input is.",
			Default = 0.3,
			Min = 0.05,
			Max = 5,
			Suffix = "x",
			Rounding = 2
		}
		f2075(t5553, "FreecamSensitivity", t5555)
		f2075 = t5553.AddButton
		local t5556 = {
			Text = "Teleport Camera To Character",
			Tooltip = "Returns the freecam to your character."
		}

		function t5556.Func()
			local Character59 = players73.LocalPlayer.Character
			if not Character59 then
				return
			end
			local humanoidRootPart79 = Character59:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart79 then
				return
			end
			workspace.CurrentCamera.CFrame = humanoidRootPart79.CFrame * CFrame.new(0, 2, 8)
		end

		f2075(t5553, t5556)
		f2075 = p1752.AddButton
		local t5557 = { Text = "Respawn Character", DoubleClick = true }

		function t5557.Func()
			local Character60 = players73.LocalPlayer.Character
			if not Character60 then
				return
			end
			local humanoidRootPart80 = Character60:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart80 then
				return
			end
			Character60:PivotTo(humanoidRootPart80.CFrame * CFrame.new(0, 10000000, 0))
		end

		f2075(p1752, t5557)
		f2075 = p1752.AddButton
		local t5558 = { Text = "Deal Fall Damage To Self", DoubleClick = true }

		function t5558.Func()
			local t5559 = KeyHandling.getRemote("FallDamage")
			if not t5559 then
				return (v5824.errorNotify("fall damage remote not found"))
			end
			local FireServer5 = t5559.FireServer
			local v5842 = Configuration.expectOptionValue("FallDamageAmount")
			if not v5842 then
				v5842 = 0
			end
			FireServer5(t5559, v5842, false)
		end

		f2075(p1752, t5558)
		f2075 = p1752.AddSlider
		local t5560 = {
			Text = "Fall Damage Amount",
			Default = 50,
			Min = 0,
			Max = 1000,
			Suffix = "hp",
			Rounding = 0
		}
		f2075(p1752, "FallDamageAmount", t5560)
		f2075 = p1752.AddDivider
		f2075(p1752)
		f2075 = p1752.AddToggle
		local t5561 = {
			Text = "Auto Charisma Farm",
			Tooltip = "Auto-uses 'How to Make Friends' to farm Charisma up to the cap.",
			Default = false
		}
		f2075(p1752, "AutoCharisma", t5561)
		f2075 = p1752.AddSlider
		local t5562 = { Text = "Charisma Cap", Default = 75, Min = 1, Max = 100, Rounding = 0 }
		f2075(p1752, "CharismaCap", t5562)
		f2075 = p1752.AddToggle
		local t5563 = {
			Text = "Auto Intelligence Farm",
			Tooltip = "Auto-answers Math Textbook prompts to farm Intelligence up to the cap.",
			Default = false
		}
		f2075(p1752, "AutoIntelligence", t5563)
		f2075 = p1752.AddSlider
		local t5564 = { Text = "Intelligence Cap", Default = 75, Min = 1, Max = 100, Rounding = 0 }
		f2075(p1752, "IntelligenceCap", t5564)
		f2075 = false

		local function f2076()
			local v5843 = isfile and isfile("devmode.txt") or false
			f2075 = v5843
		end

		pcall(f2076)
		if v201 == "ultra" or f2075 then
			p1752:AddDivider()
			local AddInput4 = p1752.AddInput
			local t5565 = {
				Text = "Add Chime Webhook URL",
				Placeholder = "https://discord.com/api/webhooks/...",
				Finished = false
			}
			local v5844 = AddInput4(p1752, "ChimeWebhookURL", t5565)
			local AddButton = p1752.AddButton
			local t5566 = {
				Text = "Add Webhook",
				Tooltip = "Saves the URL above to the chime webhooks list. Every match result is posted to ALL saved webhooks."
			}

			function t5566.Func()
				local t5567 = p1743("Features/Automation/ChimeFarm")
				local Value20 = v5844.Value
				if not Value20 then
					Value20 = ""
				end
				local gsub13 = Value20:gsub("^%s+", ""):gsub("%s+$", "")
				if #gsub13 == 0 then
					return (v5824.errorNotify("paste a webhook URL first"))
				end
				local v5845, v5846
				v5846, v5845 = t5567.addWebhook(gsub13)
				if v5846 then
					v5824.successNotify(string.format("added — %d total", #t5567.listWebhooks()))
				else
					local errorNotify2 = v5824.errorNotify
					errorNotify2(string.format("add failed: %s", tostring(v5845))) -- FIX: argument was dropped
				end
			end

			local t5568 = AddButton(p1752, t5566)
			local AddButton2 = t5568.AddButton
			local t5569 = {
				Text = "Clear All Webhooks",
				Tooltip = "Deletes every saved chime webhook URL."
			}

			function t5569.Func()
				p1743("Features/Automation/ChimeFarm").clearWebhooks()
				v5824.successNotify("all chime webhooks cleared")
			end

			AddButton2(t5568, t5569)
			local AddButton3 = p1752.AddButton
			local t5570 = {
				Text = "Test Webhook",
				Tooltip = "Fires a synthetic embed to every saved webhook so you can verify Discord delivery without playing a match. Check F9 for status logs."
			}

			function t5570.Func()
				local t5571 = p1743("Features/Automation/ChimeFarm")
				local v5847 = t5571.listWebhooks()
				if #v5847 == 0 then
					return (v5824.errorNotify("no webhooks saved"))
				end
				t5571.testWebhook()
				v5824.successNotify(string.format(
					"test fired to %d webhook(s) — check F9",
					#v5847
				))
			end

			AddButton3(p1752, t5570)
			local AddButton4 = p1752.AddButton
			local t5572 = {
				Text = "Start Chime Farm",
				Tooltip = "Equip Chime of Conflict in Eastern/Etrean Luminant, queue 'Chime Solos (1v1)', auto-ready in the lobby, and auto-resume across teleports."
			}

			function t5572.Func()
				p1743("Features/Automation/ChimeFarm").start()
			end

			local t5573 = AddButton4(p1752, t5572)
			local AddButton5 = t5573.AddButton
			local t5574 = {
				Text = "Stop Chime Farm",
				Tooltip = "Stops the chime farm loop, clears the persistence flag, and tears down the hide screen."
			}

			function t5574.Func()
				p1743("Features/Automation/ChimeFarm").stop()
			end

			AddButton5(t5573, t5574)
			local AddToggle75 = p1752.AddToggle
			local t5575 = {
				Text = "Matchmaking Shuffle",
				Default = false,
				Tooltip = "Each time you enter Eastern/Etrean Luminant, fires UpdateUXSettings to set MatchmakingRegion to whichever region's local time is closest to peak (8 PM). Spreads queues across timezones where opponents are actually online."
			}
			AddToggle75(p1752, "ChimeMatchmakingShuffle", t5575)
		end
		local SetupDependencies14 = AddDependencyBox20.SetupDependencies
		local v5848 = table.create(1)
		local t5576 = { Toggles.TweenToBack, true }
		v5848[1] = t5576
		SetupDependencies14(AddDependencyBox20, v5848)
		local SetupDependencies15 = t5553.SetupDependencies
		local v5849 = table.create(1)
		local t5577 = { t5551, true }
		v5849[1] = t5577
		SetupDependencies15(t5553, v5849)
	end

	function t5487.initPlayerMonitoringSection(p1755)
		local AddToggle76 = p1755.AddToggle
		local t5578 = { Text = "Mod Notifier", Default = true }
		AddToggle76(p1755, "NotifyMod", t5578)
		local AddDependencyBox21 = p1755:AddDependencyBox()
		local AddToggle77 = AddDependencyBox21.AddToggle
		local t5579 = {
			Text = "Mod Notification Sound",
			Tooltip = "Play a sound with each notification.",
			Default = false
		}
		AddToggle77(AddDependencyBox21, "NotifyModSound", t5579)
		local AddDependencyBox22 = AddDependencyBox21:AddDependencyBox()
		local AddSlider26 = AddDependencyBox22.AddSlider
		local t5580 = {
			Text = "Sound Volume",
			Default = 10,
			Min = 0,
			Max = 20,
			Suffix = "v",
			Rounding = 2
		}
		AddSlider26(AddDependencyBox22, "NotifyModSoundVolume", t5580)
		local SetupDependencies16 = AddDependencyBox22.SetupDependencies
		local v5850 = table.create(1)
		local t5581 = { Toggles.NotifyModSound, true }
		v5850[1] = t5581
		SetupDependencies16(AddDependencyBox22, v5850)
		local SetupDependencies17 = AddDependencyBox21.SetupDependencies
		local v5851 = table.create(1)
		local t5582 = { Toggles.NotifyMod, true }
		v5851[1] = t5582
		SetupDependencies17(AddDependencyBox21, v5851)
		local AddToggle78 = p1755.AddToggle
		local t5583 = {
			Text = "Item Notifier",
			Tooltip = "Alerts you when a nearby player is carrying flagged items.",
			Default = false
		}
		local v5852 = AddToggle78(p1755, "NotifyItems", t5583)
		local AddDependencyBox23 = p1755:AddDependencyBox()
		local AddDropdown11 = AddDependencyBox23.AddDropdown
		local t5584 = {
			Text = "Item List",
			Default = {},
			SaveValues = true,
			Multi = true,
			Values = {}
		}
		local v5853 = AddDropdown11(AddDependencyBox23, "NotifyItemsList", t5584)
		local AddInput5 = AddDependencyBox23.AddInput
		local t5585 = { Text = "Item Name", Placeholder = "Partial or exact item name." }
		local v5854 = AddInput5(AddDependencyBox23, "NotifyItemsLabel", t5585)

		local function f2077()
			local Value21 = v5854.Value
			if #Value21 <= 0 then
				return (v5824.errorNotify("enter a valid item name"))
			end
			local Values6 = v5853.Values
			if not table.find(Values6, Value21) then
				table.insert(Values6, Value21)
			end
			v5853:SetValues(Values6)
			v5853:SetValue({})
			v5853:Display()
		end

		AddDependencyBox23:AddButton("Add Name To Filter", f2077)

		local function f2078()
			local Values7 = v5853.Values
			local Value22 = v5853.Value
			local _ = next
			local v5855 = nil
			while true do
				local _
				v5855, _ = next(Value22, v5855)
				if v5855 == nil then
					break
				end
				local v5856 = table.find(Values7, v5855)
				if not v5856 then
					return (v5824.errorNotify("'%s' not found in item list", v5855))
				end
				table.remove(Values7, v5856)
			end
			v5853:SetValues(Values7)
			v5853:SetValue({})
			v5853:Display()
		end

		AddDependencyBox23:AddButton("Remove Selected Names", f2078)
		local SetupDependencies18 = AddDependencyBox23.SetupDependencies
		local v5857 = table.create(1)
		local t5586 = { v5852, true }
		v5857[1] = t5586
		SetupDependencies18(AddDependencyBox23, v5857)
		local AddToggle79 = p1755.AddToggle
		local t5587 = {
			Text = "Player List Spectating",
			Tooltip = "Click a name in the list to spectate that player.",
			Default = false
		}
		AddToggle79(p1755, "PlayerSpectating", t5587)
		local AddToggle80 = p1755.AddToggle
		local t5588 = {
			Text = "Build Stealer",
			Tooltip = "Copies a build via a player-list hotkey.",
			Default = false
		}
		AddToggle80(p1755, "BuildStealer", t5588)
		local AddToggle81 = p1755.AddToggle
		local t5589 = {
			Text = "Hair Stealer",
			Tooltip = "Copies a hair via a player-list hotkey.",
			Default = false
		}
		AddToggle81(p1755, "HairStealer", t5589)
		local AddToggle82 = p1755.AddToggle
		local t5590 = {
			Text = "Show Hidden Players",
			Tooltip = "Includes players normally hidden from the list.",
			Default = false
		}
		AddToggle82(p1755, "ShowHiddenPlayers", t5590)
		local AddToggle83 = p1755.AddToggle
		local t5591 = { Text = "Show Roblox Chat", Default = false }
		AddToggle83(p1755, "ShowRobloxChat", t5591)

		local function f2079()
			local v5858 = Toggles.PlayerProximity
			if v5858 then
				v5858 = Toggles.PlayerProximity.Value
			end
			local v5859 = Toggles.ProxAutoDisable
			if v5859 then
				v5859 = Toggles.ProxAutoDisable.Value
			end
			if v5858 and v5859 then
				v5817.start()
			else
				v5817.stop()
			end
		end

		local AddToggle84 = p1755.AddToggle
		local t5592 = {
			Text = "Player Proximity",
			Tooltip = "Detects nearby players. Drives notifications and auto-disable.",
			Default = false
		}

		function t5592.Callback()
			f2079()
		end

		AddToggle84(p1755, "PlayerProximity", t5592)
		local AddDependencyBox24 = p1755:AddDependencyBox()
		local AddSlider27 = AddDependencyBox24.AddSlider
		local t5593 = {
			Text = "Detection Range",
			Tooltip = "Shared range used by notifications and auto-disable.",
			Default = 1000,
			Min = 50,
			Max = 2500,
			Suffix = "studs",
			Rounding = 0
		}
		AddSlider27(AddDependencyBox24, "PlayerProximityRange", t5593)
		local AddToggle85 = AddDependencyBox24.AddToggle
		local t5594 = {
			Text = "Only Allow Voidwalkers",
			Tooltip = "Limits alerts to players who have a contract on you.",
			Default = false
		}
		AddToggle85(AddDependencyBox24, "PlayerProximityVW", t5594)
		local AddToggle86 = AddDependencyBox24.AddToggle
		local t5595 = {
			Text = "Play Sound",
			Tooltip = "Play a sound with each proximity alert.",
			Default = false
		}
		AddToggle86(AddDependencyBox24, "PlayerProximityBeep", t5595)
		local AddDependencyBox25 = AddDependencyBox24:AddDependencyBox()
		local AddSlider28 = AddDependencyBox25.AddSlider
		local t5596 = {
			Text = "Sound Volume",
			Default = 0.1,
			Min = 0,
			Max = 10,
			Suffix = "v",
			Rounding = 2
		}
		AddSlider28(AddDependencyBox25, "PlayerProximityBeepVolume", t5596)
		local SetupDependencies19 = AddDependencyBox25.SetupDependencies
		local v5860 = table.create(1)
		local t5597 = { Toggles.PlayerProximityBeep, true }
		v5860[1] = t5597
		SetupDependencies19(AddDependencyBox25, v5860)
		local AddToggle87 = AddDependencyBox24.AddToggle
		local t5598 = {
			Text = "Show Proximity Table",
			Tooltip = "Displays nearby players and their distances on screen.",
			Default = true
		}
		AddToggle87(AddDependencyBox24, "ShowProximityTable", t5598)
		local AddDropdown12 = AddDependencyBox24.AddDropdown
		local t5599 = {
			Text = "Name Display Type",
			Tooltip = "Choose what label to show for each player.",
			Default = 1
		}
		local t5600 = { "Slot Name", "Username", "Display Name" }
		t5599.Values = t5600
		AddDropdown12(AddDependencyBox24, "ProximityNameType", t5599)
		local AddToggle88 = AddDependencyBox24.AddToggle
		local t5601 = {
			Text = "Notify Voidwalkers",
			Tooltip = "Notifies you when a player with the Voideye talent enters range.",
			Default = false
		}
		AddToggle88(AddDependencyBox24, "NotifyVoidWalker", t5601)
		local AddToggle89 = AddDependencyBox24.AddToggle
		local t5602 = {
			Text = "Auto-Disable Features",
			Tooltip = "Pauses the selected features while any player is in range.",
			Default = false
		}

		function t5602.Callback()
			f2079()
		end

		local v5861 = AddToggle89(AddDependencyBox24, "ProxAutoDisable", t5602)
		local AddDependencyBox26 = AddDependencyBox24:AddDependencyBox()
		local AddDropdown13 = AddDependencyBox26.AddDropdown
		local t5603 = {
			Text = "Features To Disable",
			Tooltip = "Which features pause while a player is in range."
		}
		local t5604 = { "Flight", "Speedhack", "NoClip", "Sticky Attach", "Tween To Back" }
		t5603.Values = t5604
		t5603.Multi = true
		t5603.AllowNull = true
		local t5605 = {
			Flight = true,
			Speedhack = true,
			NoClip = true,
			["Sticky Attach"] = true,
			["Tween To Back"] = true
		}
		t5603.Default = t5605
		AddDropdown13(AddDependencyBox26, "ProxDisableFeatures", t5603)
		local AddToggle90 = AddDependencyBox26.AddToggle
		local t5606 = {
			Text = "Hitbox Visualizer",
			Tooltip = "Renders a sphere around players within range.",
			Default = false
		}
		local v5862 = AddToggle90(AddDependencyBox26, "ProxHitboxVisualizer", t5606)
		local AddDependencyBox27 = AddDependencyBox26:AddDependencyBox()
		local AddDropdown14 = AddDependencyBox27.AddDropdown
		local t5607 = {
			Text = "Sphere Color",
			Tooltip = "Color of the range sphere.",
			Default = "Red"
		}
		local t5608 = { "Red", "Orange", "Yellow", "White" }
		t5607.Values = t5608
		t5607.Callback = v5817.refreshSpheres
		AddDropdown14(AddDependencyBox27, "ProxHitboxColor", t5607)
		local AddSlider29 = AddDependencyBox27.AddSlider
		local t5609 = {
			Text = "Sphere Transparency",
			Tooltip = "How transparent the sphere appears.",
			Default = 0.5,
			Min = 0,
			Max = 0.95,
			Suffix = "",
			Rounding = 2,
			Callback = v5817.refreshSpheres
		}
		AddSlider29(AddDependencyBox27, "ProxHitboxTransparency", t5609)
		local SetupDependencies20 = AddDependencyBox27.SetupDependencies
		local v5863 = table.create(1)
		local t5610 = { v5862, true }
		v5863[1] = t5610
		SetupDependencies20(AddDependencyBox27, v5863)
		local SetupDependencies21 = AddDependencyBox26.SetupDependencies
		local v5864 = table.create(1)
		local t5611 = { v5861, true }
		v5864[1] = t5611
		SetupDependencies21(AddDependencyBox26, v5864)
		local SetupDependencies22 = AddDependencyBox24.SetupDependencies
		local v5865 = table.create(1)
		local t5612 = { Toggles.PlayerProximity, true }
		v5865[1] = t5612
		SetupDependencies22(AddDependencyBox24, v5865)
	end

	function t5487.initEffectRemovalsSection(p1756)
		local AddToggle91 = p1756.AddToggle
		local t5613 = {
			Text = "No Stun",
			Tooltip = "Skips the selected stun reactions.",
			Default = false,
			Unsafe = true
		}
		local v5866 = AddToggle91(p1756, "NoStun", t5613)
		local AddDependencyBox28 = p1756:AddDependencyBox()
		local AddDropdown15 = AddDependencyBox28.AddDropdown
		local t5614 = { Text = "Stun Effects" }
		local t5615 = { "Stun", "Action", "MobileAction" }
		t5614.Values = t5615
		local t5616 = { Stun = true, Action = true, MobileAction = true }
		t5614.Default = t5616
		t5614.Multi = true
		t5614.Tooltip = "Which categories of stuns to ignore."
		AddDropdown15(AddDependencyBox28, "NoStunEffects", t5614)
		local SetupDependencies23 = AddDependencyBox28.SetupDependencies
		local v5867 = table.create(1)
		local t5617 = { v5866, true }
		v5867[1] = t5617
		SetupDependencies23(AddDependencyBox28, v5867)
		local AddToggle92 = p1756.AddToggle
		local t5618 = {
			Text = "Full Bright",
			Tooltip = "Maxes ambient + outdoor lighting and zeroes exposure. Shadows are controlled by the separate No Shadows entry.",
			Default = false
		}
		local v5868 = AddToggle92(p1756, "FullBright", t5618)
		local AddDependencyBox29 = p1756:AddDependencyBox()
		local AddSlider30 = AddDependencyBox29.AddSlider
		local t5619 = {
			Text = "Brightness",
			Tooltip = "How bright the scene gets while Full Bright is on.",
			Default = 5,
			Min = 0,
			Max = 10,
			Suffix = "",
			Rounding = 1
		}

		function t5619.Callback()
			pcall(v5822.syncFullBrightLevel)
		end

		AddSlider30(AddDependencyBox29, "FullBrightLevel", t5619)
		local SetupDependencies24 = AddDependencyBox29.SetupDependencies
		local v5869 = table.create(1)
		local t5620 = { v5868, true }
		v5869[1] = t5620
		SetupDependencies24(AddDependencyBox29, v5869)
		local AddToggle93 = p1756.AddToggle
		local t5621 = {
			Text = "No Insanity Stuck",
			Tooltip = "Lets you keep playing through insanity.",
			Default = false
		}
		AddToggle93(p1756, "NoInsanityStuck", t5621)
		local AddDropdown16 = p1756.AddDropdown
		local t5622 = { Text = "Removals" }
		local t5623 = {
			"No Fire",
			"No Fall Damage",
			"No Acid Water",
			"No Wind",
			"No Attacking Client Checks",
			"No Speed Debuff"
		}
		t5622.Values = t5623
		t5622.Default = {}
		t5622.Multi = true
		t5622.AllowNull = true
		t5622.Tooltip = "Pick which negative effects to ignore."

		function t5622.Callback()
			pcall(v5821.refreshHasEffectHook)
		end

		AddDropdown16(p1756, "EffectRemovalList", t5622)
		local AddToggle94 = p1756.AddToggle
		local t5624 = {
			Text = "Always Allow Jump",
			Tooltip = "Ignores effects that block jumping.",
			Default = false
		}
		AddToggle94(p1756, "AlwaysAllowJump", t5624)
		local AddToggle95 = p1756.AddToggle
		local t5625 = {
			Text = "Always Allow Roll",
			Tooltip = "Ignores effects that block rolling.",
			Default = false,
			Unsafe = true
		}
		AddToggle95(p1756, "AlwaysAllowRoll", t5625)
	end

	function t5487.initInstanceRemovalsSection(p1757)
		local AddToggle96 = p1757.AddToggle
		local t5626 = {
			Text = "No Echo Modifiers",
			Tooltip = "Removes echo modifiers from the world.",
			Default = false
		}
		AddToggle96(p1757, "NoEchoModifiers", t5626)
		local AddToggle97 = p1757.AddToggle
		local t5627 = {
			Text = "No Kill Bricks",
			Tooltip = "Removes instant-kill hazards from the world.",
			Default = false,
			Unsafe = true
		}
		local t5628 = AddToggle97(p1757, "NoKillBricks", t5627)
		local AddKeyPicker12 = t5628.AddKeyPicker
		local t5629 = { Default = v194, SyncToggleState = true, Text = "No Kill Bricks" }
		AddKeyPicker12(t5628, "NoKillBricksKeybind", t5629)
		local AddToggle98 = p1757.AddToggle
		local t5630 = {
			Text = "No Damage Bricks",
			Tooltip = "Disables damage hazards in the world.",
			Default = false
		}
		AddToggle98(p1757, "NoDamageBricks", t5630)
		local AddDropdown17 = p1757.AddDropdown
		local t5631 = { Text = "Barrier Removals" }
		local t5632 = {
			"Castle Light Barrier",
			"Yun Shul Barrier",
			"Hive Gate",
			"Layer 2 SuperWalls"
		}
		t5631.Values = t5632
		t5631.Default = {}
		t5631.Multi = true
		t5631.AllowNull = true
		AddDropdown17(p1757, "BarrierRemovals", t5631)
		local v5870 = p1743("Features/Game/Optimizations")
		local AddToggle99 = p1757.AddToggle
		local t5633 = {
			Text = "Optimize Game",
			Tooltip = "Fixes engine bugs to boost your fps.",
			Default = false
		}

		function t5633.Callback(p1758)
			if p1758 then
				pcall(v5870.applyOptimizeGameSelection)
			else
				pcall(v5870.restoreOptimizeGameSelection)
			end
		end

		local v5871 = AddToggle99(p1757, "OptimizeGame", t5633)
		local AddDependencyBox30 = p1757:AddDependencyBox()
		local AddDropdown18 = AddDependencyBox30.AddDropdown
		local t5634 = { Text = "Optimizations" }
		local t5635 = {
			"No Map Clouds",
			"No Cloud Adorns",
			"Fast NPC Hide",
			"No Ship Details",
			"Low Client Effects",
			"Reduce Heavy Effects",
			"Block Anti-Cheat Probes",
			"Strip Particles",
			"Throttle Stats HUD",
			"Mute World Audio",
			"Engine Bulldozer",
			"Strip Expensive Materials",
			"True FPS Boost",
			"No Animated Sea"
		}
		t5634.Values = t5635
		t5634.Multi = true
		t5634.AllowNull = true
		t5634.Default = {}
		t5634.Tooltip = "Pick the tweaks you want for more fps."

		function t5634.Callback()
			if not Configuration.expectToggleValue("OptimizeGame") then
				return
			end
			pcall(v5870.restoreOptimizeGameSelection)
			pcall(v5870.applyOptimizeGameSelection)
		end

		AddDropdown18(AddDependencyBox30, "OptimizeGameOptions", t5634)
		local AddSlider31 = AddDependencyBox30.AddSlider
		local t5636 = {
			Text = "NPC Hide Range",
			Default = 200,
			Min = 50,
			Max = 1000,
			Suffix = "studs",
			Rounding = 0
		}
		AddSlider31(AddDependencyBox30, "NPCHideRange", t5636)
		local AddDropdown19 = AddDependencyBox30.AddDropdown
		local t5637 = { Text = "Sea Wave Mode" }
		local t5638 = { "Cache", "Cheap" }
		t5637.Values = t5638
		t5637.Default = "Cache"
		t5637.Tooltip = "How aggressively to simplify the sea."
		AddDropdown19(AddDependencyBox30, "SeaOptimizerMode", t5637)
		local SetupDependencies25 = AddDependencyBox30.SetupDependencies
		local v5872 = table.create(1)
		local t5639 = { v5871, true }
		v5872[1] = t5639
		SetupDependencies25(AddDependencyBox30, v5872)
	end

	function t5487.initDebuggingSection(p1759)
		local f2080 = p1759.AddToggle
		local t5640 = { Text = "Show Debug Information", Default = false }
		f2080(p1759, "ShowDebugInformation", t5640)
		local f2081 = p1759.AddToggle
		local t5641 = { Text = "Effect Logging", Default = false }
		f2081(p1759, "EffectLogging", t5641)
		local f2082 = p1759.AddToggle
		local t5642 = {
			Text = "Verbose Block Logs",
			Default = false,
			Tooltip = "Verbose logs for queued defensive actions. Off by default."
		}
		f2082(p1759, "VerboseBlockLogs", t5642)
		local f2083 = p1759.AddToggle
		local t5643 = {
			Text = "Client Effect Logging",
			Tooltip = "Logs incoming client effects to the console.",
			Default = false
		}
		f2083(p1759, "ClientEffectLogging", t5643)
		local f2084 = p1759.AddToggle
		local t5644 = {
			Text = "Effect Debug Logging",
			Tooltip = "Logs defensive decisions for debugging.",
			Default = false
		}
		f2084(p1759, "EffectDebugLogging", t5644)
		local f2085 = p1759.AddToggle
		local t5645 = {
			Text = "All Effects Snapshot",
			Tooltip = "Periodically dumps active effects to the console for debugging.",
			Default = false
		}
		f2085(p1759, "AllEffectsSnapshot", t5645)
		local f2086 = p1759.AddToggle
		local t5646 = {
			Text = "Effect Change Logger",
			Tooltip = "Logs every effect appearance and removal for debugging.",
			Default = false
		}
		f2086(p1759, "EffectChangeLogger", t5646)
		local f2087 = p1759.AddToggle
		local t5647 = {
			Text = "Parry Trace",
			Tooltip = "Records your parry timings for debugging.",
			Default = false
		}
		f2087(p1759, "ParryTrace", t5647)
		local AddSlider32 = p1759.AddSlider
		local t5648 = {
			Text = "Spike Report Threshold",
			Tooltip = "Frames longer than this fire a spike report. Lower it (e.g. 20-30ms) to surface sustained 30-50 FPS frames during combat instead of only catching peak freezes.",
			Default = 50,
			Min = 10,
			Max = 200,
			Suffix = "ms",
			Rounding = 0
		}
		AddSlider32(p1759, "SpikeReportThreshold", t5648)
		local AddButton6 = p1759.AddButton
		local t5649 = {
			Text = "Copy Parry Trace",
			Tooltip = "Copies the recorded trace to clipboard."
		}

		function t5649.Func()
			v5825.copyParryTrace()
		end

		AddButton6(p1759, t5649)
		local AddButton7 = p1759.AddButton
		local t5650 = {
			Text = "Clear Parry Trace",
			Tooltip = "Discards the buffered parry trace without copying."
		}

		function t5650.Func()
			v5825.clearParryTrace()
		end

		AddButton7(p1759, t5650)
		local f2088 = p1759.AddToggle
		local t5651 = { Text = "Stop Game Logging", Default = false }
		f2088(p1759, "StopGameLogging", t5651)
	end

	function t5487.initInfoSpoofingSection(p1760)
		local v5873 = true
		local f2089 = p1760.AddToggle
		local t5652 = { Text = "Enable Info Spoofing", Default = false }

		function t5652.Callback(p1761)
			local _ = pcall
			local setIndexHookEnabled2 = v5821.setIndexHookEnabled
			local v5874
			v5874 = p1761 == true
			pcall(setIndexHookEnabled2, v5874)
			pcall(v5821.refreshNamecallHook)
			pcall(v5821.refreshNewindexHook)
			if p1761 or v5873 then
				v5818.rics()
			end
			if not p1761 then
				return
			end
			v5818.sss(Configuration.expectOptionValue("SpoofedSlotString"))
			v5818.sds(Configuration.expectOptionValue("SpoofedDateString"))
			v5818.sgv(Configuration.expectOptionValue("SpoofedGameVersion"))
			v5873 = true
		end

		f2089(p1760, "InfoSpoofing", t5652)
		local AddDependencyBox31 = p1760:AddDependencyBox()
		local f2090 = AddDependencyBox31.AddToggle
		local t5653 = { Text = "Spoof Other Players", Default = false, Callback = v5818.rics }
		f2090(AddDependencyBox31, "SpoofOtherPlayers", t5653)
		local f2091 = AddDependencyBox31.AddToggle
		local t5654 = { Text = "Hide Death Information", Default = false }
		f2091(AddDependencyBox31, "HideDeathInformation", t5654)
		local AddInput6 = AddDependencyBox31.AddInput
		local t5655 = {
			Text = "Spoofed Slot String",
			Default = "1234567890:Z|1 [Lv. 1]",
			Finished = true,
			Callback = v5818.sss
		}
		AddInput6(AddDependencyBox31, "SpoofedSlotString", t5655)
		local AddInput7 = AddDependencyBox31.AddInput
		local t5656 = {
			Text = "Spoofed Date String",
			Default = "Larpantir X, 1970 CE",
			Finished = true,
			Callback = v5818.sds
		}
		AddInput7(AddDependencyBox31, "SpoofedDateString", t5656)
		local AddInput8 = AddDependencyBox31.AddInput
		local t5657 = {
			Text = "Spoofed Game Version",
			Default = "pv_JAN_01_00:00z",
			Finished = true,
			Callback = v5818.sgv
		}
		AddInput8(AddDependencyBox31, "SpoofedGameVersion", t5657)

		local function f2092()
			if not Configuration.expectToggleValue("InfoSpoofing") then
				return
			end
			v5818.rics()
		end

		local AddInput9 = AddDependencyBox31.AddInput
		local t5658 = {
			Text = "Spoofed First Name",
			Default = "Larpantir X",
			Finished = true,
			Callback = f2092
		}
		AddInput9(AddDependencyBox31, "SpoofedFirstName", t5658)
		local AddInput10 = AddDependencyBox31.AddInput
		local t5659 = {
			Text = "Spoofed Last Name",
			Default = "On Top",
			Finished = true,
			Callback = f2092
		}
		AddInput10(AddDependencyBox31, "SpoofedLastName", t5659)
		local AddInput11 = AddDependencyBox31.AddInput
		local t5660 = {
			Text = "Spoofed Guild Name",
			Default = "discord.gg/LarpantirX",
			Finished = true,
			Callback = f2092
		}
		AddInput11(AddDependencyBox31, "SpoofedGuildName", t5660)
		local AddInput12 = AddDependencyBox31.AddInput
		local t5661 = {
			Text = "Spoofed Server Name",
			Default = "Larpantir X",
			Finished = true,
			Callback = f2092
		}
		AddInput12(AddDependencyBox31, "SpoofedServerName", t5661)
		local AddInput13 = AddDependencyBox31.AddInput
		local t5662 = {
			Text = "Spoofed Server Region",
			Default = "discord.gg/LarpantirX",
			Finished = true,
			Callback = f2092
		}
		AddInput13(AddDependencyBox31, "SpoofedServerRegion", t5662)
		local AddInput14 = AddDependencyBox31.AddInput
		local t5663 = {
			Text = "Spoofed Server Age",
			Default = "???",
			Finished = true,
			Callback = f2092
		}
		AddInput14(AddDependencyBox31, "SpoofedServerAge", t5663)
		local SetupDependencies26 = AddDependencyBox31.SetupDependencies
		local v5875 = table.create(1)
		local t5664 = { Toggles.InfoSpoofing, true }
		v5875[1] = t5664
		SetupDependencies26(AddDependencyBox31, v5875)
	end

	function t5487.initGankPingSection(p1762)
		local v5876 = "LarpantirX/Webhooks"

		local function f2093()
			if makefolder and not isfolder(v5876) then
				makefolder(v5876)
			end
		end

		local function f2094(p1763)
			return v5876 .. "/" .. p1763 .. ".txt"
		end

		local function f2095()
			f2093()
			v5820.savedWebhooks = {}
			local t5665 = {}
			if not listfiles then
				return t5665
			end
			local _ = next
			local v5877, v5878
			v5878, v5877 = listfiles(v5876)
			while true do
				local v5879
				v5877, v5879 = next(v5878, v5877)
				if v5877 == nil then
					break
				end
				local match13 = v5879:match("([^/\\]+)%.txt$")
				if match13 and isfile and isfile(v5879) then
					v5820.savedWebhooks[match13] = readfile(v5879)
					t5665[#t5665 + 1] = match13
				end
			end
			table.sort(t5665)
			return t5665
		end

		local AddInput15 = p1762.AddInput
		local v5880 = "GankWebhookName"
		local t5666 = { Text = "Webhook Name", Placeholder = "e.g. MyServer", Finished = false }
		local v5881 = AddInput15(p1762, v5880, t5666)
		v5880 = p1762
		local AddInput16 = p1762.AddInput
		local t5667 = {
			Text = "Webhook URL",
			Placeholder = "https://discord.com/api/webhooks/...",
			Finished = false
		}
		local v5882 = AddInput16(v5880, "GankWebhookURL", t5667)
		v5880 = nil
		local AddButton8 = p1762.AddButton
		local t5668 = {
			Text = "Save Webhook",
			Tooltip = "Saves the URL above under the entered name and adds it to the Send To list. Overwrites if the name already exists."
		}

		function t5668.Func()
			local gsub14 = v5881.Value:gsub("%s+", "")
			if #gsub14 == 0 then
				return (v5824.errorNotify("enter a webhook name"))
			end
			local gsub15 = v5882.Value:gsub("%s+", "")
			if #gsub15 == 0 then
				return (v5824.errorNotify("enter a webhook URL"))
			end
			f2093()
			if writefile then
				writefile(f2094(gsub14), gsub15)
				v5820.savedWebhooks[gsub14] = gsub15
				v5880()
				v5824.successNotify(string.format("webhook '%s' saved", gsub14))
			end
		end

		local t5669 = AddButton8(p1762, t5668)
		local AddButton9 = t5669.AddButton
		local t5670 = {
			Text = "Delete Webhook",
			Tooltip = "Deletes the webhook whose name is currently in the Webhook Name input."
		}

		function t5670.Func(...)
			local gsub16 = v5881.Value:gsub("%s+", "")
			if #gsub16 == 0 then
				return (v5824.errorNotify("enter a webhook name to delete"))
			end
			local v5883 = f2094(gsub16)
			if not (isfile and isfile(v5883)) then
				return (v5824.errorNotify(string.format("webhook '%s' not found", gsub16)))
			end
			local delfile2 = delfile
			if delfile2 then
				delfile2(v5883)
			end
			v5820.savedWebhooks[gsub16] = nil
			v5880()
			v5824.successNotify(string.format("deleted '%s'", gsub16))
		end

		AddButton9(t5669, t5670)
		p1762:AddDivider()
		local v5884 = f2095()
		local AddDropdown20 = p1762.AddDropdown
		local t5671 = {
			Text = "Send To",
			Values = v5884,
			Default = {},
			Multi = true,
			AllowNull = true,
			SaveValues = true,
			Tooltip = "Every checked webhook receives the gank ping. Names shown are the labels you chose when saving."
		}
		local v5885 = AddDropdown20(p1762, "GankWebhookSendTo", t5671)

		v5880 = function()
			local t5672 = {}
			for v5886, _ in pairs(v5820.savedWebhooks) do
				t5672[#t5672 + 1] = v5886
			end
			table.sort(t5672)
			v5885:SetValues(t5672)
		end

		p1762:AddDivider()
		local AddDropdown21 = p1762.AddDropdown
		local t5673 = { Text = "Ping Target" }
		local t5674 = { "None", "@everyone", "@here", "Specific Role" }
		t5673.Values = t5674
		t5673.Default = "None"
		t5673.Tooltip = "What the message itself pings. Specific Role uses the Role ID below."
		t5673.AllowNull = false
		AddDropdown21(p1762, "GankPingTarget", t5673)
		local AddInput17 = p1762.AddInput
		local t5675 = {
			Text = "Role ID",
			Placeholder = "discord role id (only used when Ping Target = Specific Role)",
			Finished = false
		}
		AddInput17(p1762, "GankPingRoleId", t5675)
		local t5676 = {}
		local v5887, v5888, f2096
		f2096, v5888, v5887 = ipairs(v5820.FIELD_IDS)
		local v5889 = v5888
		local v5890
		while true do
			local _
			v5887, _ = f2096(v5888, v5887)
			v5890 = v5889
			if v5887 == nil then
				break
			end
			t5676.GankPingFields = true
			v5889 = v5887
		end
		v5890 = p1762
		local AddDropdown22 = p1762.AddDropdown
		local t5677 = {
			Text = "Send Info Fields",
			Values = v5820.FIELD_IDS,
			Default = t5676,
			Multi = true,
			AllowNull = true,
			Tooltip = "Which fields to include in the embed. All on by default."
		}
		AddDropdown22(v5890, "GankPingFields", t5677)
		v5890 = p1762
		p1762.AddDivider(v5890)
		v5890 = p1762
		local f2097 = p1762.AddToggle
		local t5678 = {
			Text = "Hide User ID",
			Tooltip = "Force-hides your User ID even if the field is checked above.",
			Default = false
		}
		f2097(v5890, "GankPingHideUserID", t5678)
		v5890 = p1762
		local f2098 = p1762.AddToggle
		local t5679 = {
			Text = "Ping Global Webhook",
			Tooltip = "Also routes alerts through the public webhook.",
			Default = false
		}
		f2098(v5890, "GankPingTeamWebhook", t5679)
		v5890 = 0
		local v5891 = 300

		local function f2099()
			local v5892 = tick() - v5890
			if v5892 < v5891 then
				local v5893 = math.ceil(v5891 - v5892)
				return (v5824.warnNotify(string.format(
					"gank ping on cooldown (%dm %ds)",
					math.floor(v5893 / 60),
					v5893 % 60
				)))
			end
			v5890 = tick()
			v5820.send()
		end

		local AddButton10 = p1762.AddButton
		local t5680 = {
			Text = "Send Gank Ping",
			Tooltip = "Pings every selected webhook with your current session info."
		}

		function t5680.Func()
			f2099()
		end

		AddButton10(p1762, t5680)
		local AddLabel12 = p1762:AddLabel("Gank Ping Keybind")
		local AddKeyPicker13 = AddLabel12.AddKeyPicker
		local t5681 = { Default = v194, SyncToggleState = false, Text = "Gank Ping" }

		function t5681.Callback()
			f2099()
		end

		AddKeyPicker13(AddLabel12, "GankPingKeybind", t5681)
	end

	function t5487.init(p1764)
		local AddTab6 = p1764:AddTab("Game")
		local AddLeftTabbox5 = AddTab6:AddLeftTabbox()
		t5487.initMovementSection(AddLeftTabbox5:AddTab("Movement"))
		local AddTab7 = AddLeftTabbox5:AddTab("Combat")
		t5487.initCharacterCombatSection(AddTab7)
		v5812.initLocalCharacterExploitsSection(AddTab7)
		t5487.initCharacterMiscSection(AddLeftTabbox5:AddTab("Misc"))
		local AddRightTabbox3 = AddTab6:AddRightTabbox()
		t5487.initPlayerMonitoringSection(AddRightTabbox3:AddTab("Monitoring"))
		t5487.initGankPingSection(AddRightTabbox3:AddTab("Gank Ping"))
		local AddLeftGroupbox = AddTab6:AddLeftGroupbox("Assistance")
		v5812.initNetworkOwnershipSection(AddLeftGroupbox)
		v5816.initVisualAssistanceSection(AddLeftGroupbox)
		local AddLeftTabbox6 = AddTab6:AddLeftTabbox()
		local AddTab8 = AddLeftTabbox6:AddTab("Effect Removals")
		t5487.initEffectRemovalsSection(AddTab8)
		v5816.initVisualRemovalsSection(AddTab8)
		t5487.initInstanceRemovalsSection(AddLeftTabbox6:AddTab("Instance Removals"))
		t5487.initDebuggingSection(AddTab6:AddRightGroupbox("Debugging"))
		if v5812.teleportsAllowed() then
			v5812.initTeleportsSection(AddTab6:AddRightTabbox("Teleports"))
		end
		if v5814.isInDepths() then
			local AddRightGroupbox3 = AddTab6:AddRightGroupbox("Depths Escape")
			local AddDropdown23 = AddRightGroupbox3.AddDropdown
			local t5682 = { Text = "Fake Vanish Mode" }
			local t5683 = { "Tacet Vanish", "Regular Teleport", "Smoke Screen TP", "Portals TP" }
			t5682.Values = t5683
			t5682.Default = "Tacet Vanish"
			t5682.Tooltip = "Tacet Vanish crouches + fires Tacet + only TPs if the circle spawns and no one's inside. Regular Teleport skips Tacet and TPs straight away. Smoke Screen TP fires Resonance:Smokescreen for cover then TPs after 0.8s. Portals TP fires Resonance:Portals then TPs after 1.5s."
			AddDropdown23(AddRightGroupbox3, "FakeVanishMode", t5682)
			local f2100 = AddRightGroupbox3.AddToggle
			local t5684 = {
				Text = "Filter Allies",
				Tooltip = "Skip friends / guildmates when checking who is inside the Tacet field (Tacet Vanish mode only).",
				Default = true
			}
			f2100(AddRightGroupbox3, "TacetVanishFilterAllies", t5684)
			local AddLabel13 = AddRightGroupbox3:AddLabel("Fake Vanish")
			local AddKeyPicker14 = AddLabel13.AddKeyPicker
			local t5685 = { Default = v194, SyncToggleState = false, Text = "Fake Vanish" }

			function t5685.Callback()
				v5814.fakeVanish()
			end

			AddKeyPicker14(AddLabel13, "FakeVanishKeybind", t5685)
			local f2101 = AddRightGroupbox3.AddToggle
			local t5686 = {
				Text = "TP Detector",
				Tooltip = "When a nearby player suddenly teleports >4000 studs in Y in one frame (script-TP ambush), auto-TPs you up. Ignores character respawns. 30s debounce.",
				Default = false
			}
			f2101(AddRightGroupbox3, "DepthsTPDetector", t5686)
			local AddSlider33 = AddRightGroupbox3.AddSlider
			local t5687 = {
				Text = "TP Detector Range",
				Tooltip = "Only watch players within this many studs. Detected teleports outside this range are ignored.",
				Default = 2000,
				Min = 100,
				Max = 10000,
				Suffix = " studs",
				Rounding = 0
			}
			AddSlider33(AddRightGroupbox3, "DepthsTPDetectorRange", t5687)
		end
	end

	return t5487
