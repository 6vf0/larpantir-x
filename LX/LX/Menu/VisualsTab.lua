	LPH_ATTRIBUTES(VM(NONE))
	local v5419 = p1573("Features/Visuals/Objects/BuilderData")
	local v5420 = p1573("Utility/Configuration")
	local v5421 = p1573("Utility/JSON")
	local v5422 = p1573("Utility/Logger")
	local v5423 = p1573("Features/Visuals/Visuals")
	local v5424 = p1573("Game/Hooking")
	local t5048 = {}

	function t5048.initESPCustomization(p1574)
		local AddDropdown = p1574.AddDropdown
		local t5049 = { Text = "ESP Font", Default = 1 }
		local t5050 = { "Plex", "Monospace", "System", "UI" }
		t5049.Values = t5050
		AddDropdown(p1574, "Font", t5049)
		local AddSlider = p1574.AddSlider
		local t5051 = { Text = "Font Size", Default = 13, Min = 4, Max = 24, Rounding = 0 }
		AddSlider(p1574, "FontSize", t5051)
		local AddToggle = p1574.AddToggle
		local t5052 = { Text = "Text Outline", Default = true }
		local t5053 = AddToggle(p1574, "ESPTextOutline", t5052)
		local AddColorPicker = t5053.AddColorPicker
		local t5054 = { Default = Color3.fromRGB(10, 10, 10) }
		AddColorPicker(t5053, "ESPTextOutlineColor", t5054)
		local AddToggle2 = p1574.AddToggle
		local t5055 = {
			Text = "Text Background",
			Tooltip = "Adds a backdrop behind the ESP labels.",
			Default = true
		}
		local t5056 = AddToggle2(p1574, "ESPTextBackground", t5055)
		local AddColorPicker2 = t5056.AddColorPicker
		local t5057 = { Default = Color3.fromRGB(12, 12, 12) }
		AddColorPicker2(t5056, "ESPTextBackgroundColor", t5057)
		local AddSlider2 = p1574.AddSlider
		local t5058 = {
			Text = "Text Background Opacity",
			Default = 60,
			Min = 0,
			Max = 100,
			Suffix = "%",
			Rounding = 0
		}
		AddSlider2(p1574, "ESPTextBackgroundOpacity", t5058)
		local AddSlider3 = p1574.AddSlider
		local t5059 = {
			Text = "Split Line Length",
			Tooltip = "Wraps long ESP labels to a new line at this width.",
			Default = 30,
			Min = 10,
			Max = 100,
			Rounding = 0
		}
		AddSlider3(p1574, "ESPSplitLineLength", t5059)
		local AddSlider4 = p1574.AddSlider
		local t5060 = {
			Text = "Box Thickness",
			Tooltip = "Thickness of the box outline.",
			Default = 1,
			Min = 1,
			Max = 5,
			Rounding = 0
		}
		AddSlider4(p1574, "ESPBoxThickness", t5060)
		local AddToggle3 = p1574.AddToggle
		local t5061 = {
			Text = "Custom Box Color",
			Tooltip = "Use a custom color for the box outline.",
			Default = false
		}
		local t5062 = AddToggle3(p1574, "ESPCustomBoxColor", t5061)
		local AddColorPicker3 = t5062.AddColorPicker
		local t5063 = { Default = Color3.new(1, 1, 1) }
		AddColorPicker3(t5062, "ESPBoxColor", t5063)
		local AddSlider5 = p1574.AddSlider
		local t5064 = {
			Text = "Box Border Opacity",
			Tooltip = "How opaque the box outline is.",
			Default = 65,
			Min = 0,
			Max = 100,
			Suffix = "%",
			Rounding = 0
		}
		AddSlider5(p1574, "ESPBoxOpacity", t5064)
		local AddToggle4 = p1574.AddToggle
		local t5065 = {
			Text = "Box Fill",
			Tooltip = "Fills the inside of the box with a translucent color.",
			Default = true
		}
		local t5066 = AddToggle4(p1574, "ESPBoxFill", t5065)
		local AddColorPicker4 = t5066.AddColorPicker
		local t5067 = { Default = Color3.fromRGB(12, 12, 12) }
		AddColorPicker4(t5066, "ESPBoxFillColor", t5067)
		local AddSlider6 = p1574.AddSlider
		local t5068 = {
			Text = "Box Fill Opacity",
			Tooltip = "How opaque the box fill is.",
			Default = 45,
			Min = 0,
			Max = 100,
			Suffix = "%",
			Rounding = 0
		}
		AddSlider6(p1574, "ESPBoxFillOpacity", t5068)
		local AddSlider7 = p1574.AddSlider
		local t5069 = {
			Text = "Bar Width",
			Tooltip = "Width of the vertical bars.",
			Default = 6,
			Min = 2,
			Max = 12,
			Rounding = 0
		}
		AddSlider7(p1574, "ESPBarWidth", t5069)
		local AddSlider8 = p1574.AddSlider
		local t5070 = {
			Text = "Horizontal Bar Height",
			Tooltip = "Height of the horizontal bars.",
			Default = 3,
			Min = 1,
			Max = 8,
			Rounding = 0
		}
		AddSlider8(p1574, "ESPBarHeight", t5070)
		local AddToggle5 = p1574.AddToggle
		local t5071 = {
			Text = "Bar Outline",
			Tooltip = "Draws a dark outline around each bar.",
			Default = true
		}
		local t5072 = AddToggle5(p1574, "ESPBarOutline", t5071)
		local AddColorPicker5 = t5072.AddColorPicker
		local t5073 = { Default = Color3.fromRGB(10, 10, 10) }
		AddColorPicker5(t5072, "ESPBarOutlineColor", t5073)
		local AddToggle6 = p1574.AddToggle
		local t5074 = {
			Text = "Bar Background",
			Tooltip = "Draws the empty portion of each bar.",
			Default = true
		}
		local t5075 = AddToggle6(p1574, "ESPBarBackground", t5074)
		local AddColorPicker6 = t5075.AddColorPicker
		local t5076 = { Default = Color3.fromRGB(25, 25, 25) }
		AddColorPicker6(t5075, "ESPBarBackgroundColor", t5076)
		local AddToggle7 = p1574.AddToggle
		local t5077 = {
			Text = "Bar Separators",
			Tooltip = "Adds tick marks along the health bar.",
			Default = true
		}
		local t5078 = AddToggle7(p1574, "ESPBarSeparators", t5077)
		local AddColorPicker7 = t5078.AddColorPicker
		local t5079 = { Default = Color3.fromRGB(15, 15, 15) }
		AddColorPicker7(t5078, "ESPBarSeparatorColor", t5079)
	end

	function t5048.initESPOptimizations(p1575)
		local AddToggle8 = p1575.AddToggle
		local t5080 = {
			Text = "ESP Limit Updates",
			Tooltip = "Limits how often the ESP refreshes.",
			Default = true
		}
		AddToggle8(p1575, "ESPLimitUpdates", t5080)
		local AddDependencyBox = p1575:AddDependencyBox()
		local AddSlider9 = AddDependencyBox.AddSlider
		local t5081 = {
			Text = "ESP Refresh Rate",
			Tooltip = "How often the ESP attempts an update.",
			Suffix = "f",
			Default = 30,
			Min = 1,
			Max = 144,
			Rounding = 0
		}
		AddSlider9(AddDependencyBox, "ESPRefreshRate", t5081)
		local SetupDependencies = AddDependencyBox.SetupDependencies
		local v5425 = table.create(1)
		local t5082 = { Toggles.ESPLimitUpdates, true }
		v5425[1] = t5082
		SetupDependencies(AddDependencyBox, v5425)
		local AddToggle9 = p1575.AddToggle
		local t5083 = {
			Text = "ESP Split Updates",
			Tooltip = "Spreads ESP updates across multiple frames for better performance.",
			Default = false
		}
		AddToggle9(p1575, "ESPSplitUpdates", t5083)
		local AddDependencyBox2 = p1575:AddDependencyBox()
		local AddSlider10 = AddDependencyBox2.AddSlider
		local t5084 = {
			Text = "ESP Split Frames",
			Tooltip = "How many slices to split the ESP work into.",
			Suffix = "f",
			Default = 32,
			Min = 1,
			Max = 64,
			Rounding = 0
		}
		AddSlider10(AddDependencyBox2, "ESPSplitFrames", t5084)
		local SetupDependencies2 = AddDependencyBox2.SetupDependencies
		local v5426 = table.create(1)
		local t5085 = { Toggles.ESPSplitUpdates, true }
		v5426[1] = t5085
		SetupDependencies2(AddDependencyBox2, v5426)
		local AddToggle10 = p1575.AddToggle
		local t5086 = {
			Text = "Force Persistent ESP",
			Tooltip = "Forces ESP-tracked models to ignore Roblox streaming (stay loaded at any distance). Off by default — turning this on will keep the entire map loaded and tank performance on low graphics. Only enable if you specifically need ESP for streamed-out targets.",
			Default = false
		}
		AddToggle10(p1575, "ForcePersistentESP", t5086)
	end

	function t5048.initWorldVisualsSection()
	end

	function t5048.initVisualAssistanceSection(p1576)
		local AddToggle11 = p1576.AddToggle
		local t5087 = {
			Text = "Chain Of Perfection Tracker",
			Tooltip = "Shows a tracker for your current stack count.",
			Default = false
		}
		AddToggle11(p1576, "ChainOfPerfectionTracker", t5087)
		local AddToggle12 = p1576.AddToggle
		local t5088 = {
			Text = "Sanity Tracker",
			Tooltip = "Shows your remaining sanity on screen.",
			Default = false
		}
		AddToggle12(p1576, "SanityTracker", t5088)
		local AddToggle13 = p1576.AddToggle
		local t5089 = {
			Text = "Build Assistance",
			Tooltip = "Highlights choices to follow a build.",
			Default = false
		}
		local v5427 = AddToggle13(p1576, "BuildAssistance", t5089)
		local AddDependencyBox3 = p1576:AddDependencyBox()
		local AddToggle14 = AddDependencyBox3.AddToggle
		local t5090 = {
			Text = "Shrine Detection Override",
			Tooltip = "Manually overrides the detected shrine state.",
			Default = true
		}
		local v5428 = AddToggle14(AddDependencyBox3, "ShrineDetectionOverride", t5090)
		local AddDependencyBox4 = AddDependencyBox3:AddDependencyBox()
		local AddDropdown2 = AddDependencyBox4.AddDropdown
		local t5091 = {
			Text = "Shrine Override State",
			Tooltip = "Which state to force the shrine into.",
			Default = 1
		}
		local t5092 = { "Pre-Shrine", "Post-Shrine", "Must Shrine" }
		t5091.Values = t5092
		AddDropdown2(AddDependencyBox4, "ShrineOverrideState", t5091)
		local SetupDependencies3 = AddDependencyBox4.SetupDependencies
		local v5429 = table.create(1)
		local t5093 = { v5428, true }
		v5429[1] = t5093
		SetupDependencies3(AddDependencyBox4, v5429)
		local AddToggle15 = AddDependencyBox3.AddToggle
		local t5094 = {
			Text = "Auto Favour Cards",
			Tooltip = "Adjusts card favorites to match your loaded build.",
			Default = false
		}
		AddToggle15(AddDependencyBox3, "AutoFavourCards", t5094)
		local AddToggle16 = AddDependencyBox3.AddToggle
		local t5095 = {
			Text = "Mystery Mantra Revealer",
			Tooltip = "Reveals the real name / class / description of Mystery mantra choice cards.",
			Default = false
		}
		AddToggle16(AddDependencyBox3, "MysteryMantraRevealer", t5095)
		local AddToggle17 = AddDependencyBox3.AddToggle
		local t5096 = {
			Text = "Roll 2 Revealer",
			Tooltip = "Notifies you of the available talents behind Roll 2 choices.",
			Default = false
		}
		AddToggle17(AddDependencyBox3, "Roll2Revealer", t5096)
		local AddInput = AddDependencyBox3.AddInput
		local t5097 = {
			Text = "Build Assistance Link",
			Tooltip = "Source link for the build to follow.",
			Placeholder = "Enter your builder link here.",
			Finished = true
		}

		function t5097.Callback(p1577)
			local request3 = request
			local t5098 = { Url = "https://deepwoken.co/api/proxy/get?type=all", Method = "GET" }
			local t5099 = {
				["Content-Type"] = "application/json",
				Accept = "application/json",
				Origin = "https://deepwoken.co",
				Referer = "https://deepwoken.co/builder",
				["Sec-Fetch-Site"] = "same-origin",
				["Sec-Fetch-Mode"] = "cors",
				["Sec-Fetch-Dest"] = "empty"
			}
			t5098.Headers = t5099
			local t5100 = request3(t5098)
			if not (t5100 and t5100.Success and t5100.Body) then
				return (v5422.errorNotify("failed to fetch game data"))
			end
			local v5430, v5431
			v5431, v5430 = pcall(v5421.decode, t5100.Body)
			if not (v5431 and v5430) then
				return (v5422.errorNotify("failed to parse game data: %s", v5430))
			end
			v5422.successNotify("game data loaded")
			local gsub6 = p1577:gsub("https://deepwoken.co/builder%?id=", ""):gsub(" ", ""):gsub("\n", "")
			local request4 = request
			local t5101 = {
				Url = ("https://deepwoken.co/api/proxy/builds/%s"):format(gsub6),
				Method = "GET"
			}
			local t5102 = {
				["Content-Type"] = "application/json",
				Accept = "application/json",
				Origin = "https://deepwoken.co",
				Referer = "https://deepwoken.co/builder",
				["Sec-Fetch-Site"] = "same-origin",
				["Sec-Fetch-Mode"] = "cors",
				["Sec-Fetch-Dest"] = "empty"
			}
			t5101.Headers = t5102
			local t5103 = request4(t5101)
			if t5103 and t5103.Success then
				local Body = t5103.Body
				if Body then
					local v5432, v5433
					v5433, v5432 = pcall(v5421.decode, t5103.Body) -- FIX: Body is a string; slot reused for pcall
					if not (v5433 and v5432) then
						return (v5422.errorNotify("failed to parse builder data: %s", v5432))
					end
					v5422.successNotify("builder data loaded")
					v5423.bdata = v5419.new(v5432, v5430)
					return
				end
			end
			return (v5422.errorNotify("failed to fetch builder data"))
		end

		AddInput(AddDependencyBox3, "BuildAssistanceLink", t5097)
		local SetupDependencies4 = AddDependencyBox3.SetupDependencies
		local v5434 = table.create(1)
		local t5104 = { v5427, true }
		v5434[1] = t5104
		SetupDependencies4(AddDependencyBox3, v5434)
	end

	function t5048.initVisualRemovalsSection(p1578)
		local AddDropdown3 = p1578.AddDropdown
		local t5105 = { Text = "Visual Removals" }
		local t5106 = {
			"No Fog",
			"No Shadows",
			"No Blind",
			"No Blur",
			"No Insanity Overlay",
			"No Harrow GUI"
		}
		t5105.Values = t5106
		t5105.Default = {}
		t5105.Multi = true
		t5105.AllowNull = true
		t5105.Tooltip = "Pick which visual effects to suppress. No Blur also hides hunger blur."

		function t5105.Callback()
			pcall(v5424.refreshNamecallHook)
		end

		AddDropdown3(p1578, "VisualRemovalList", t5105)
	end

	function t5048.initBaseESPSection(p1579, p1580)
		local AddToggle18 = p1580.AddToggle
		local v5435 = v5420.identify(p1579, "Enable")
		local t5107 = { Text = "Enable ESP", Default = false }
		local t5108 = AddToggle18(p1580, v5435, t5107)
		local AddKeyPicker = t5108.AddKeyPicker
		local v5436 = v5420.identify(p1579, "Keybind")
		local t5109 = { Default = v194, SyncToggleState = true, NoUI = true, Text = p1580.Name }
		local t5110 = AddKeyPicker(t5108, v5436, t5109)
		local AddColorPicker8 = t5110.AddColorPicker
		local v5437 = v5420.identify(p1579, "Color")
		local t5111 = { Default = Color3.new(1, 1, 1) }
		AddColorPicker8(t5110, v5437, t5111)
		local AddDependencyBox5 = p1580:AddDependencyBox()
		local AddToggle19 = AddDependencyBox5.AddToggle
		local v5438 = v5420.identify(p1579, "ShowDistance")
		local t5112 = { Text = "Show Distance", Default = false }
		AddToggle19(AddDependencyBox5, v5438, t5112)
		local AddSlider11 = AddDependencyBox5.AddSlider
		local v5439 = v5420.identify(p1579, "MaxDistance")
		local t5113 = {
			Text = "Distance Threshold",
			Tooltip = "How far ESP can see before hiding targets.",
			Default = 2000,
			Min = 100,
			Max = 20000,
			Suffix = "studs",
			Rounding = 0
		}
		AddSlider11(AddDependencyBox5, v5439, t5113)
		local SetupDependencies5 = AddDependencyBox5.SetupDependencies
		local v5440 = table.create(1)
		local t5114 = { t5110, true }
		v5440[1] = t5114
		SetupDependencies5(AddDependencyBox5, v5440)
		return p1579, AddDependencyBox5
	end

	function t5048.addChestESP(p1581, p1582)
		local AddToggle20 = p1582.AddToggle
		local v5441 = v5420.identify(p1581, "HideIfOpened")
		local t5115 = { Text = "Hide If Opened", Default = false }
		AddToggle20(p1582, v5441, t5115)
		return p1581, p1582
	end

	function t5048.addObeliskESP(p1583, p1584)
		local AddToggle21 = p1584.AddToggle
		local v5442 = v5420.identify(p1583, "HideIfTurnedOn")
		local t5116 = { Text = "Hide If Turned On", Default = false }
		AddToggle21(p1584, v5442, t5116)
		return p1583, p1584
	end

	function t5048.addBoneAltarESP(p1585, p1586)
		local AddToggle22 = p1586.AddToggle
		local v5443 = v5420.identify(p1585, "HideIfBoneInside")
		local t5117 = { Text = "Hide If Bone Inside", Default = false }
		AddToggle22(p1586, v5443, t5117)
		return p1585, p1586
	end

	function t5048.addEntityESP(p1587, p1588)
		local AddToggle23 = p1588.AddToggle
		local v5444 = v5420.identify(p1587, "HealthBar")
		local t5118 = { Text = "Health Bar", Default = false }
		local t5119 = AddToggle23(p1588, v5444, t5118)
		local AddColorPicker9 = t5119.AddColorPicker
		local v5445 = v5420.identify(p1587, "FullColor")
		local t5120 = { Default = Color3.fromRGB(80, 220, 120) }
		AddColorPicker9(t5119, v5445, t5120)
		local AddColorPicker10 = t5119.AddColorPicker
		local v5446 = v5420.identify(p1587, "EmptyColor")
		local t5121 = { Default = Color3.fromRGB(220, 60, 60) }
		AddColorPicker10(t5119, v5446, t5121)
		local AddToggle24 = p1588.AddToggle
		local v5447 = v5420.identify(p1587, "BoundingBox")
		local t5122 = { Text = "Bounding Box", Default = false }
		AddToggle24(p1588, v5447, t5122)
		local AddToggle25 = p1588.AddToggle
		local v5448 = v5420.identify(p1587, "ShowHealthChanges")
		local t5123 = { Text = "Health Changes", Default = false }
		AddToggle25(p1588, v5448, t5123)
		return p1587, p1588
	end

	function t5048.addPlayerESPMarkers(p1589, p1590)
		local AddToggle26 = p1590.AddToggle
		local v5449 = v5420.identify(p1589, "MarkAllies")
		local t5124 = { Text = "Mark Allies", Default = false }
		local t5125 = AddToggle26(p1590, v5449, t5124)
		local AddColorPicker11 = t5125.AddColorPicker
		local v5450 = v5420.identify(p1589, "AlPalantirolor")
		local t5126 = { Default = Color3.new(1, 1, 1) }
		AddColorPicker11(t5125, v5450, t5126)
		local AddDependencyBox6 = p1590:AddDependencyBox()
		local AddToggle27 = AddDependencyBox6.AddToggle
		local v5451 = v5420.identify(p1589, "HideIfAlly")
		local t5127 = { Text = "Hide Allies On ESP", Default = false }
		local t5128 = AddToggle27(AddDependencyBox6, v5451, t5127)
		local AddKeyPicker2 = t5128.AddKeyPicker
		local v5452 = v5420.identify(p1589, "HideIfAllyKeybind")
		local t5129 = {
			Default = v194,
			SyncToggleState = true,
			NoUI = true,
			Text = "Hide Allies On ESP"
		}
		AddKeyPicker2(t5128, v5452, t5129)
		local SetupDependencies6 = AddDependencyBox6.SetupDependencies
		local v5453 = table.create(1)
		local t5130 = { t5125, true }
		v5453[1] = t5130
		SetupDependencies6(AddDependencyBox6, v5453)
		local AddToggle28 = p1590.AddToggle
		local v5454 = v5420.identify(p1589, "MarkSackUsers")
		local t5131 = { Text = "Mark Users Holding Sack", Default = false }
		local t5132 = AddToggle28(p1590, v5454, t5131)
		local AddColorPicker12 = t5132.AddColorPicker
		local v5455 = v5420.identify(p1589, "SackColor")
		local t5133 = { Default = Color3.new(1, 1, 1) }
		AddColorPicker12(t5132, v5455, t5133)
		local AddToggle29 = p1590.AddToggle
		local v5456 = v5420.identify(p1589, "MarkOathUsers")
		local t5134 = { Text = "Mark Oath Users", Default = false }
		local t5135 = AddToggle29(p1590, v5456, t5134)
		local AddColorPicker13 = t5135.AddColorPicker
		local v5457 = v5420.identify(p1589, "OathColor")
		local t5136 = { Default = Color3.new(1, 1, 1) }
		AddColorPicker13(t5135, v5457, t5136)
		local AddToggle30 = p1590.AddToggle
		local v5458 = v5420.identify(p1589, "ShowHealthComparison")
		local t5137 = { Text = "Health Comparison", Default = false }
		AddToggle30(p1590, v5458, t5137)
		local AddToggle31 = p1590.AddToggle
		local v5459 = v5420.identify(p1589, "ShowDangerTime")
		local t5138 = { Text = "Danger Time", Default = false }
		AddToggle31(p1590, v5459, t5138)
		local AddToggle32 = p1590.AddToggle
		local v5460 = v5420.identify(p1589, "ShowHealthPercent")
		local t5139 = { Text = "HP %", Default = false }
		AddToggle32(p1590, v5460, t5139)
		local AddToggle33 = p1590.AddToggle
		local v5461 = v5420.identify(p1589, "ShowSanityPercent")
		local t5140 = { Text = "Sanity %", Default = false }
		AddToggle33(p1590, v5461, t5140)
		local AddToggle34 = p1590.AddToggle
		local v5462 = v5420.identify(p1589, "ShowEtherPercent")
		local t5141 = { Text = "Ether %", Default = false }
		AddToggle34(p1590, v5462, t5141)
		local AddToggle35 = p1590.AddToggle
		local v5463 = v5420.identify(p1589, "ShowPosturePercent")
		local t5142 = { Text = "Posture %", Default = false }
		AddToggle35(p1590, v5463, t5142)
		local AddToggle36 = p1590.AddToggle
		local v5464 = v5420.identify(p1589, "ShowTempoPercent")
		local t5143 = { Text = "Tempo %", Default = false }
		AddToggle36(p1590, v5464, t5143)
		return p1589, p1590
	end

	function t5048.addPlayerESPBars(p1591, p1592)
		local AddToggle37 = p1592.AddToggle
		local v5465 = v5420.identify(p1591, "ArmorBar")
		local t5144 = { Text = "Armor Bar", Default = false }
		local t5145 = AddToggle37(p1592, v5465, t5144)
		local AddColorPicker14 = t5145.AddColorPicker
		local v5466 = v5420.identify(p1591, "ArmorBarColor")
		local t5146 = { Default = Color3.fromRGB(90, 165, 235) }
		AddColorPicker14(t5145, v5466, t5146)
		local AddToggle38 = p1592.AddToggle
		local v5467 = v5420.identify(p1591, "BloodBar")
		local t5147 = { Text = "Blood Bar", Default = false }
		local t5148 = AddToggle38(p1592, v5467, t5147)
		local AddColorPicker15 = t5148.AddColorPicker
		local v5468 = v5420.identify(p1591, "BloodBarColor")
		local t5149 = { Default = Color3.fromRGB(190, 50, 50) }
		AddColorPicker15(t5148, v5468, t5149)
		local AddToggle39 = p1592.AddToggle
		local v5469 = v5420.identify(p1591, "SanityBar")
		local t5150 = { Text = "Sanity Bar", Default = false }
		local t5151 = AddToggle39(p1592, v5469, t5150)
		local AddColorPicker16 = t5151.AddColorPicker
		local v5470 = v5420.identify(p1591, "SanityBarColor")
		local t5152 = { Default = Color3.fromRGB(140, 70, 190) }
		AddColorPicker16(t5151, v5470, t5152)
		local AddToggle40 = p1592.AddToggle
		local v5471 = v5420.identify(p1591, "TempoBar")
		local t5153 = { Text = "Tempo Bar", Default = false }
		local t5154 = AddToggle40(p1592, v5471, t5153)
		local AddColorPicker17 = t5154.AddColorPicker
		local v5472 = v5420.identify(p1591, "TempoBarColor")
		local t5155 = { Default = Color3.fromRGB(70, 200, 200) }
		AddColorPicker17(t5154, v5472, t5155)
		local AddToggle41 = p1592.AddToggle
		local v5473 = v5420.identify(p1591, "PostureBar")
		local t5156 = { Text = "Posture Bar", Default = false }
		local t5157 = AddToggle41(p1592, v5473, t5156)
		local AddColorPicker18 = t5157.AddColorPicker
		local v5474 = v5420.identify(p1591, "PostureBarColor")
		local t5158 = { Default = Color3.fromRGB(230, 185, 50) }
		AddColorPicker18(t5157, v5474, t5158)
		local AddToggle42 = p1592.AddToggle
		local v5475 = v5420.identify(p1591, "RodBar")
		local t5159 = {
			Text = "Rod Counter",
			Default = false,
			Tooltip = "Displays a player's combo stack count above them."
		}
		local t5160 = AddToggle42(p1592, v5475, t5159)
		local AddColorPicker19 = t5160.AddColorPicker
		local v5476 = v5420.identify(p1591, "RodBarColor")
		local t5161 = { Default = Color3.fromRGB(150, 150, 150) }
		AddColorPicker19(t5160, v5476, t5161)
		return p1591, p1592
	end

	function t5048.addPlayerESPNameType(p1593, p1594)
		local AddDropdown4 = p1594.AddDropdown
		local v5477 = v5420.identify(p1593, "PlayerNameType")
		local t5162 = { Text = "Player Name Type", Default = 1 }
		local t5163 = { "Character Name", "Roblox Display Name", "Roblox Username" }
		t5162.Values = t5163
		AddDropdown4(p1594, v5477, t5162)
		return p1593, p1594
	end

	function t5048.addPlayerESP(p1595, p1596)
		t5048.addPlayerESPMarkers(p1595, p1596)
		t5048.addPlayerESPBars(p1595, p1596)
		t5048.addPlayerESPNameType(p1595, p1596)
		return p1595, p1596
	end

	function t5048.addFilterESP(p1597, p1598)
		local AddToggle43 = p1598.AddToggle
		local v5478 = v5420.identify(p1597, "FilterObjects")
		local t5164 = { Text = "Filter Objects", Default = false }
		local v5479 = AddToggle43(p1598, v5478, t5164)
		local AddDependencyBox7 = p1598:AddDependencyBox()
		local AddDropdown5 = AddDependencyBox7.AddDropdown
		local v5480 = v5420.identify(p1597, "FilterLabelList")
		local t5165 = {
			Text = "Filter Label List",
			Default = {},
			SaveValues = true,
			Multi = true,
			Values = {}
		}
		local v5481 = AddDropdown5(AddDependencyBox7, v5480, t5165)
		local AddInput2 = AddDependencyBox7.AddInput
		local v5482 = v5420.identify(p1597, "FilterLabel")
		local t5166 = { Text = "Filter Label", Placeholder = "Partial or exact object label." }
		local v5483 = AddInput2(AddDependencyBox7, v5482, t5166)
		local AddDropdown6 = AddDependencyBox7.AddDropdown
		local v5484 = v5420.identify(p1597, "FilterLabelListType")
		local t5167 = { Text = "Filter List Type", Default = 1 }
		local t5168 = { "Hide Labels Out Of List", "Hide Labels In List" }
		t5167.Values = t5168
		AddDropdown6(AddDependencyBox7, v5484, t5167)

		local function f1854()
			local Value14 = v5483.Value
			if #Value14 <= 0 then
				return (v5422.errorNotify("enter a valid filter name"))
			end
			local Values4 = v5481.Values
			if not table.find(Values4, Value14) then
				table.insert(Values4, Value14)
			end
			v5481:SetValues(Values4)
			v5481:SetValue({})
			v5481:Display()
		end

		AddDependencyBox7:AddButton("Add Name To Filter", f1854)

		local function f1855()
			local Values5 = v5481.Values
			local Value15 = v5481.Value
			local _ = next
			local v5485 = nil
			while true do
				local _
				v5485, _ = next(Value15, v5485)
				if v5485 == nil then
					break
				end
				local v5486 = table.find(Values5, v5485)
				if not v5486 then
					return (v5422.errorNotify("'%s' not found in filter list", v5485))
				end
				table.remove(Values5, v5486)
			end
			v5481:SetValues(Values5)
			v5481:SetValue({})
			v5481:Display()
		end

		AddDependencyBox7:AddButton("Remove Selected Names", f1855)
		local SetupDependencies7 = AddDependencyBox7.SetupDependencies
		local v5487 = table.create(1)
		local t5169 = { v5479, true }
		v5487[1] = t5169
		SetupDependencies7(AddDependencyBox7, v5487)
		return p1597, p1598
	end

	function t5048.addCompactESP(p1599, p1600, p1601)
		local AddToggle44 = p1601.AddToggle
		local v5488 = v5420.identify(p1599, "Enable")
		local t5170 = { Text = p1600, Default = false }
		local t5171 = AddToggle44(p1601, v5488, t5170)
		local AddColorPicker20 = t5171.AddColorPicker
		local v5489 = v5420.identify(p1599, "Color")
		local t5172 = { Default = Color3.new(1, 1, 1) }
		AddColorPicker20(t5171, v5489, t5172)
	end

	function t5048.init(p1602)
		local AddTab = p1602:AddTab("Visuals")
		local AddLeftTabbox = AddTab:AddLeftTabbox()
		local AddTab2 = AddLeftTabbox:AddTab("Player ESP")
		local v5490, v5491
		v5491, v5490 = t5048.initBaseESPSection("Player", AddTab2)
		t5048.addEntityESP(v5491, v5490)
		t5048.addPlayerESPNameType(v5491, v5490)
		local v5492 = Toggles[v5420.identify(v5491, "Enable")]
		local AddDependencyBox8 = AddLeftTabbox:AddTab("Bars"):AddDependencyBox()
		t5048.addPlayerESPBars(v5491, AddDependencyBox8)
		if v5492 then
			local SetupDependencies8 = AddDependencyBox8.SetupDependencies
			local v5493 = table.create(1)
			local t5173 = { v5492, true }
			v5493[1] = t5173
			SetupDependencies8(AddDependencyBox8, v5493)
		end
		local AddDependencyBox9 = AddLeftTabbox:AddTab("Markers"):AddDependencyBox()
		t5048.addPlayerESPMarkers(v5491, AddDependencyBox9)
		if v5492 then
			local SetupDependencies9 = AddDependencyBox9.SetupDependencies
			local v5494 = table.create(1)
			local t5174 = { v5492, true }
			v5494[1] = t5174
			SetupDependencies9(AddDependencyBox9, v5494)
		end
		local AddRightTabbox = AddTab:AddRightTabbox()
		t5048.initESPCustomization(AddRightTabbox:AddTab("Customization"))
		t5048.initESPOptimizations(AddRightTabbox:AddTab("Optimizations"))
		local AddRightTabbox2 = AddTab:AddRightTabbox()
		local addFilterESP = t5048.addFilterESP
		local addEntityESP = t5048.addEntityESP
		local espMobN, espMobT = t5048.initBaseESPSection("Mob", AddRightTabbox2:AddTab("Mob")) -- FIX: returns/args dropped
		addEntityESP(espMobN, espMobT)
		addFilterESP(espMobN, espMobT)
		t5048.initBaseESPSection("NPC", AddRightTabbox2:AddTab("NPC"))
		local AddLeftTabbox2 = AddTab:AddLeftTabbox()
		local addChestESP = t5048.addChestESP
		local espChN, espChT = t5048.initBaseESPSection("Chest", AddLeftTabbox2:AddTab("Chest")) -- FIX: returns/args dropped
		addChestESP(espChN, espChT)
		local addFilterESP2 = t5048.addFilterESP
		local espInN, espInT = t5048.initBaseESPSection("Ingredient", AddLeftTabbox2:AddTab("Ingredient")) -- FIX: returns/args dropped
		addFilterESP2(espInN, espInT)
		t5048.initBaseESPSection("BagDrop", AddLeftTabbox2:AddTab("Drops"))
		local AddLeftTabbox3 = AddTab:AddLeftTabbox()
		local AddTab3 = AddLeftTabbox3:AddTab("Structures")
		t5048.addCompactESP("Obelisk", "Obelisk", AddTab3)
		t5048.addCompactESP("RareObelisk", "Rare Obelisk", AddTab3)
		t5048.addCompactESP("MantraObelisk", "Mantra Obelisk", AddTab3)
		t5048.addCompactESP("ShopESP", "Shop", AddTab3)
		t5048.addCompactESP("JobBoard", "Job Board", AddTab3)
		t5048.addCompactESP("GuildDoor", "Guild Door", AddTab3)
		t5048.addCompactESP("GuildBanner", "Guild Banner", AddTab3)
		t5048.addCompactESP("MinistryCacheIndicator", "Ministry Cache", AddTab3)
		local AddTab4 = AddLeftTabbox3:AddTab("Markers")
		t5048.addCompactESP("AreaMarker", "Area Marker", AddTab4)
		t5048.addCompactESP("BoneAltar", "Bone Altar", AddTab4)
		t5048.addCompactESP("Artifact", "Artifact", AddTab4)
		t5048.addCompactESP("OwlFeathers", "Owl Feathers", AddTab4)
		t5048.addCompactESP("BoneSpear", "Bone Spear", AddTab4)
		t5048.addCompactESP("ArmorBrick", "Armor Brick", AddTab4)
		t5048.addCompactESP("HealBrick", "Heal Brick", AddTab4)
		t5048.addCompactESP("BRWeapon", "BR Weapon", AddTab4)
		t5048.addCompactESP("BellKey", "Bell Key", AddTab4)
		local AddRightGroupbox = AddTab:AddRightGroupbox("World")
		t5048.addCompactESP("VOIBoundaryESP", "VOI Boundary", AddRightGroupbox)
		t5048.addCompactESP("VOIWeaponESP", "VOI Weapon", AddRightGroupbox)
		t5048.addCompactESP("Whirlpool", "Whirlpool", AddRightGroupbox)
		t5048.addCompactESP("WindrunnerOrb", "Windrunner Orb", AddRightGroupbox)
		t5048.addCompactESP("BellMeteor", "Bell Meteor", AddRightGroupbox)
		local addCompactESP = t5048.addCompactESP
		addCompactESP("ExplosiveBarrel", "Barrel", AddRightGroupbox)
		local t5175, v5495
		v5495, t5175 = pcall(p1573, "Menu/GameTab") -- FIX: addCompactESP slot reused; this is a module require
		if v5495 and t5175 and t5175.initInfoSpoofingSection then
			t5175.initInfoSpoofingSection(AddTab:AddRightGroupbox("Info Spoofing"))
		end
	end

	return t5048
