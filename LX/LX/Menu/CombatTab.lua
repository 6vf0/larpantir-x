	LPH_ATTRIBUTES(VM(NONE))
	local t5793 = {}
	local v6026 = p1803("Game/AEConfigManager")
	local Configuration = p1803("Utility/Configuration")
	local v6028 = p1803("Features/Combat/Defense")
	local v6029 = p1803("GUI/Library")
	local v6030 = p1803("Utility/Logger")
	local v6031 = p1803("Game/Timings/SaveManager")
	function t5793.initCombatTargetingDefaults()
	end

	function t5793.initCombatWhitelistSection(p1804)
		local f2171 = p1804.AddToggle
		local t5794 = {
			Text = "Player List Whitelist",
			Tooltip = "Lets you whitelist players from the player list.",
			Default = false
		}
		f2171(p1804, "PlayerListWhitelisting", t5794)
		local AddDropdown27 = p1804.AddDropdown
		local t5795 = {
			Text = "Whitelist",
			Values = {},
			SaveValues = true,
			Multi = true,
			AllowNull = true
		}
		local v6032 = AddDropdown27(p1804, "UsernameList", t5795)
		local AddInput20 = p1804.AddInput
		local t5796 = { Text = "Add User", Placeholder = "Name or display name" }
		local v6033 = AddInput20(p1804, "UsernameInput", t5796)

		local function f2172()
			local Value23 = v6033.Value
			if #Value23 <= 0 then
				return (v6030.errorNotify("Please enter a valid username."))
			end
			local Values8 = v6032.Values
			if not table.find(Values8, Value23) then
				table.insert(Values8, Value23)
			end
			v6032:SetValues(Values8)
			v6032:SetValue({})
			v6032:Display()
		end

		p1804:AddButton("Add", f2172)

		local function f2173()
			local Values9 = v6032.Values
			local Value24 = v6032.Value
			local _ = next
			local v6034 = nil
			while true do
				local _
				v6034, _ = next(Value24, v6034)
				if v6034 == nil then
					break
				end
				local v6035 = table.find(Values9, v6034)
				if v6035 then
					table.remove(Values9, v6035)
				end
			end
			v6032:SetValues(Values9)
			v6032:SetValue({})
			v6032:Display()
		end

		p1804:AddButton("Remove Selected", f2173)
	end

	function t5793.initAutoParryMain(p1805)
		local f2174 = p1805.AddToggle
		local t5797 = { Text = "Auto Parry", Default = false }
		local t5798 = f2174(p1805, "EnableAutoDefense", t5797)
		local AddKeyPicker19 = t5798.AddKeyPicker
		local t5799 = { Default = v194, SyncToggleState = true, Text = "Auto Parry" }
		AddKeyPicker19(t5798, "EnableAutoDefenseKeybind", t5799)
		local f2175 = p1805.AddToggle
		local t5800 = { Text = "Notifications", Default = false }
		f2175(p1805, "EnableNotifications", t5800)
		local f2176 = p1805.AddToggle
		local t5801 = {
			Text = "Hitbox Visualizer",
			Default = false,
			Callback = v6028.visualizations
		}
		f2176(p1805, "EnableVisualizations", t5801)
		local f2177 = p1805.AddToggle
		local t5802 = {
			Text = "Roll Fallback",
			Default = false,
			Tooltip = "Use roll as a backup when parry is unavailable."
		}
		f2177(p1805, "RollOnParryCooldown", t5802)
		local f2178 = p1805.AddToggle
		local t5803 = {
			Text = "Vent Fallback",
			Default = false,
			Tooltip = "Last-resort fallback when no other defense is available."
		}
		f2178(p1805, "VentFallback", t5803)
		local f2179 = p1805.AddToggle
		local t5804 = {
			Text = "Block Fallback",
			Default = false,
			Tooltip = "Holds block instead when parry isn't ready."
		}
		f2179(p1805, "DeflectBlockFallback", t5804)
		local AddDropdown28 = p1805.AddDropdown
		local t5805 = { Text = "Mantra Substitution" }
		local t5806 = { "Prediction", "Punishment", "Bell" }
		t5805.Values = t5806
		t5805.Multi = true
		t5805.AllowNull = true
		t5805.Default = {}
		t5805.Tooltip = "Substitutes these mantras for parry or dodge when ready. Bell = Resonance:Payback (CastResonance + immediate release)."
		AddDropdown28(p1805, "MantraSubstitution", t5805)
		local f2180 = p1805.AddToggle
		local t5807 = { Text = "Roll Cancel", Default = false }
		local v6036 = f2180(p1805, "RollCancel", t5807)
		local AddDependencyBox37 = p1805:AddDependencyBox()
		local AddSlider34 = AddDependencyBox37.AddSlider
		local t5808 = {
			Text = "Roll Cancel Delay",
			Default = 0.05,
			Min = 0,
			Max = 2,
			Suffix = "s",
			Rounding = 2
		}
		AddSlider34(AddDependencyBox37, "RollCancelDelay", t5808)
		local SetupDependencies32 = AddDependencyBox37.SetupDependencies
		local v6037 = table.create(1)
		local t5809 = { v6036, true }
		v6037[1] = t5809
		SetupDependencies32(AddDependencyBox37, v6037)
		local AddDropdown29 = p1805.AddDropdown
		local t5810 = { Text = "Filters" }
		local t5811 = {
			"Disable When Textbox Focused",
			"Disable When Window Not Active",
			"Disable While Holding Block",
			"Disable While Using Sightless Beam",
			"Disable During Chime Countdown",
			"Disable While Bell Active",
			"Disable While Periapt Active",
			"Disable While In Tacet"
		}
		t5810.Values = t5811
		t5810.Multi = true
		t5810.AllowNull = true
		t5810.Default = {}
		AddDropdown29(p1805, "AutoDefenseFilters", t5810)
	end

	function t5793.initAntiExploitSection(p1806)
		local f2181 = p1806.AddToggle
		local t5812 = {
			Text = "Anti-Exploit Animations",
			Default = false,
			Tooltip = "Filters out suspicious incoming animations."
		}
		local t5813 = f2181(p1806, "AntiExploitAnimations", t5812)
		local AddKeyPicker20 = t5813.AddKeyPicker
		local t5814 = { Default = v194, SyncToggleState = true, Text = "Anti-Exploit Animations" }
		AddKeyPicker20(t5813, "AntiExploitAnimationsKeybind", t5814)
		local AddDependencyBox38 = p1806:AddDependencyBox()
		local f2182 = AddDependencyBox38.AddToggle
		local t5815 = {
			Text = "Filter Core Priority",
			Default = false,
			Tooltip = "Ignores high-priority incoming animations."
		}
		f2182(AddDependencyBox38, "FilterCorePriority", t5815)
		local f2183 = AddDependencyBox38.AddToggle
		local t5816 = {
			Text = "Filter Idle Priority",
			Default = false,
			Tooltip = "Ignores idle-priority incoming animations."
		}
		f2183(AddDependencyBox38, "FilterIdlePriority", t5816)
		local f2184 = AddDependencyBox38.AddToggle
		local t5817 = {
			Text = "Filter Movement Priority",
			Default = false,
			Tooltip = "Ignores movement-priority incoming animations (AP nuker spam)."
		}
		f2184(AddDependencyBox38, "FilterMovementPriority", t5817)
		local f2185 = AddDependencyBox38.AddToggle
		local t5818 = {
			Text = "Filter Action Priority",
			Default = false,
			Tooltip = "Ignores action-priority incoming animations."
		}
		f2185(AddDependencyBox38, "FilterActionPriority", t5818)
		local f2186 = AddDependencyBox38.AddToggle
		local t5819 = { Text = "Filter Weight Target (WT)", Default = false }
		local v6038 = f2186(AddDependencyBox38, "FilterWeightTarget", t5819)
		local AddDependencyBox39 = AddDependencyBox38:AddDependencyBox()
		local AddSlider35 = AddDependencyBox39.AddSlider
		local t5820 = { Text = "Min Weight Target", Min = 0, Max = 1, Default = 0.4, Rounding = 2 }
		AddSlider35(AddDependencyBox39, "FilterMinWeight", t5820)
		local SetupDependencies33 = AddDependencyBox39.SetupDependencies
		local v6039 = table.create(1)
		local t5821 = { v6038, true }
		v6039[1] = t5821
		SetupDependencies33(AddDependencyBox39, v6039)
		local f2187 = AddDependencyBox38.AddToggle
		local t5822 = { Text = "Filter Speed", Default = false }
		local v6040 = f2187(AddDependencyBox38, "FilterSpeed", t5822)
		local AddDependencyBox40 = AddDependencyBox38:AddDependencyBox()
		local AddSlider36 = AddDependencyBox40.AddSlider
		local t5823 = { Text = "Max Speed (x)", Min = 1, Max = 100, Default = 10, Rounding = 1 }
		AddSlider36(AddDependencyBox40, "FilterMaxSpeed", t5823)
		local SetupDependencies34 = AddDependencyBox40.SetupDependencies
		local v6041 = table.create(1)
		local t5824 = { v6040, true }
		v6041[1] = t5824
		SetupDependencies34(AddDependencyBox40, v6041)
		local f2188 = AddDependencyBox38.AddToggle
		local t5825 = { Text = "Filter Animation Length", Default = false }
		local v6042 = f2188(AddDependencyBox38, "FilterAnimLength", t5825)
		local AddDependencyBox41 = AddDependencyBox38:AddDependencyBox()
		local AddSlider37 = AddDependencyBox41.AddSlider
		local t5826 = { Text = "Min Length (ms)", Min = 0, Max = 5000, Default = 0, Rounding = 0 }
		AddSlider37(AddDependencyBox41, "FilterMinLengthMs", t5826)
		local SetupDependencies35 = AddDependencyBox41.SetupDependencies
		local v6043 = table.create(1)
		local t5827 = { v6042, true }
		v6043[1] = t5827
		SetupDependencies35(AddDependencyBox41, v6043)
		local f2189 = AddDependencyBox38.AddToggle
		local t5828 = {
			Text = "Filter Min Speed",
			Default = false,
			Tooltip = "Rejects animations whose Speed is at or below the threshold."
		}
		local v6044 = f2189(AddDependencyBox38, "FilterMinSpeed", t5828)
		local AddDependencyBox42 = AddDependencyBox38:AddDependencyBox()
		local AddSlider38 = AddDependencyBox42.AddSlider
		local t5829 = { Text = "Min Speed (x)", Min = 0.1, Max = 5, Default = 0.5, Rounding = 2 }
		AddSlider38(AddDependencyBox42, "FilterMinSpeedValue", t5829)
		local SetupDependencies36 = AddDependencyBox42.SetupDependencies
		local v6045 = table.create(1)
		local t5830 = { v6044, true }
		v6045[1] = t5830
		SetupDependencies36(AddDependencyBox42, v6045)
		local f2190 = AddDependencyBox38.AddToggle
		local t5831 = {
			Text = "Filter Max Weight Target",
			Default = false,
			Tooltip = "Rejects animations whose WeightTarget is at or above the threshold."
		}
		local v6046 = f2190(AddDependencyBox38, "FilterMaxWeight", t5831)
		local AddDependencyBox43 = AddDependencyBox38:AddDependencyBox()
		local AddSlider39 = AddDependencyBox43.AddSlider
		local t5832 = { Text = "Max Weight Target", Min = 0, Max = 1, Default = 0.95, Rounding = 2 }
		AddSlider39(AddDependencyBox43, "FilterMaxWeightValue", t5832)
		local SetupDependencies37 = AddDependencyBox43.SetupDependencies
		local v6047 = table.create(1)
		local t5833 = { v6046, true }
		v6047[1] = t5833
		SetupDependencies37(AddDependencyBox43, v6047)
		local f2191 = AddDependencyBox38.AddToggle
		local t5834 = {
			Text = "Filter High Fade Time",
			Default = false,
			Tooltip = "Ignores animations whose fade time looks abnormal."
		}
		local v6048 = f2191(AddDependencyBox38, "FilterHighFade", t5834)
		local AddDependencyBox44 = AddDependencyBox38:AddDependencyBox()
		local AddSlider40 = AddDependencyBox44.AddSlider
		local t5835 = {
			Text = "Max Fade Ratio (%)",
			Min = 1,
			Max = 50,
			Default = 10,
			Rounding = 0,
			Tooltip = "Stricter values reject more animations; looser values accept more."
		}
		AddSlider40(AddDependencyBox44, "HighFadeThreshold", t5835)
		local AddSlider41 = AddDependencyBox44.AddSlider
		local t5836 = {
			Text = "Fade Sample Time (ms)",
			Min = 10,
			Max = 80,
			Default = 16,
			Rounding = 0,
			Tooltip = "How long to sample the animation before checking it."
		}
		AddSlider41(AddDependencyBox44, "HighFadeSampleTime", t5836)
		local SetupDependencies38 = AddDependencyBox44.SetupDependencies
		local v6049 = table.create(1)
		local t5837 = { v6048, true }
		v6049[1] = t5837
		SetupDependencies38(AddDependencyBox44, v6049)
		local f2192 = AddDependencyBox38.AddToggle
		local t5838 = {
			Text = "Filter Per-ID Spam",
			Default = false,
			Tooltip = "Ignores animations that repeat unusually fast."
		}
		local v6050 = f2192(AddDependencyBox38, "FilterSpam", t5838)
		local AddDependencyBox45 = AddDependencyBox38:AddDependencyBox()
		local AddSlider42 = AddDependencyBox45.AddSlider
		local t5839 = { Text = "Spam Window (s)", Min = 0.1, Max = 10, Default = 1, Rounding = 1 }
		AddSlider42(AddDependencyBox45, "SpamWindow", t5839)
		local AddSlider43 = AddDependencyBox45.AddSlider
		local t5840 = { Text = "Spam Threshold", Min = 1, Max = 20, Default = 2, Rounding = 0 }
		AddSlider43(AddDependencyBox45, "SpamThreshold", t5840)
		local f2193 = AddDependencyBox45.AddToggle
		local t5841 = {
			Text = "Permanently Block On Detect",
			Default = false,
			Tooltip = "When an ID trips the spam threshold, block it for the rest of the session (per-opponent)."
		}
		f2193(AddDependencyBox45, "FilterSpamPermaBlock", t5841)
		local SetupDependencies39 = AddDependencyBox45.SetupDependencies
		local v6051 = table.create(1)
		local t5842 = { v6050, true }
		v6051[1] = t5842
		SetupDependencies39(AddDependencyBox45, v6051)
		local f2194 = AddDependencyBox38.AddToggle
		local t5843 = {
			Text = "Filter Global Spam",
			Default = false,
			Tooltip = "Ignores incoming animations when overall activity spikes."
		}
		local v6052 = f2194(AddDependencyBox38, "FilterGlobalSpam", t5843)
		local AddDependencyBox46 = AddDependencyBox38:AddDependencyBox()
		local AddSlider44 = AddDependencyBox46.AddSlider
		local t5844 = {
			Text = "Global Spam Window (s)",
			Min = 0.1,
			Max = 10,
			Default = 2,
			Rounding = 1
		}
		AddSlider44(AddDependencyBox46, "GlobalSpamWindow", t5844)
		local AddSlider45 = AddDependencyBox46.AddSlider
		local t5845 = {
			Text = "Global Spam Threshold",
			Min = 1,
			Max = 20,
			Default = 4,
			Rounding = 0
		}
		AddSlider45(AddDependencyBox46, "GlobalSpamThreshold", t5845)
		local SetupDependencies40 = AddDependencyBox46.SetupDependencies
		local v6053 = table.create(1)
		local t5846 = { v6052, true }
		v6053[1] = t5846
		SetupDependencies40(AddDependencyBox46, v6053)
		local f2195 = AddDependencyBox38.AddToggle
		local t5847 = {
			Text = "Filter Max Active Timings",
			Default = false,
			Tooltip = "Caps how many auto-parry animations can run at once."
		}
		local v6054 = f2195(AddDependencyBox38, "FilterMaxActiveTimings", t5847)
		local AddDependencyBox47 = AddDependencyBox38:AddDependencyBox()
		local AddSlider46 = AddDependencyBox47.AddSlider
		local t5848 = { Text = "Max Active Timings", Min = 1, Max = 20, Default = 4, Rounding = 0 }
		AddSlider46(AddDependencyBox47, "MaxActiveTimings", t5848)
		local SetupDependencies41 = AddDependencyBox47.SetupDependencies
		local v6055 = table.create(1)
		local t5849 = { v6054, true }
		v6055[1] = t5849
		SetupDependencies41(AddDependencyBox47, v6055)
		local f2196 = AddDependencyBox38.AddToggle
		local t5850 = {
			Text = "Filter Early Stop",
			Default = false,
			Tooltip = "Ignores animations that end suspiciously soon after starting."
		}
		local v6056 = f2196(AddDependencyBox38, "FilterEarlyStop", t5850)
		local AddDependencyBox48 = AddDependencyBox38:AddDependencyBox()
		local AddSlider47 = AddDependencyBox48.AddSlider
		local t5851 = {
			Text = "Min Play Time (ms)",
			Min = 10,
			Max = 1000,
			Default = 100,
			Rounding = 0,
			Tooltip = "How long before checking if the move stopped early."
		}
		AddSlider47(AddDependencyBox48, "EarlyStopTime", t5851)
		local SetupDependencies42 = AddDependencyBox48.SetupDependencies
		local v6057 = table.create(1)
		local t5852 = { v6056, true }
		v6057[1] = t5852
		SetupDependencies42(AddDependencyBox48, v6057)
		local f2197 = AddDependencyBox38.AddToggle
		local t5853 = {
			Text = "Filter Animation Gap",
			Default = false,
			Tooltip = "Sets a minimum gap between auto-parry animations."
		}
		local v6058 = f2197(AddDependencyBox38, "FilterAnimGap", t5853)
		local AddDependencyBox49 = AddDependencyBox38:AddDependencyBox()
		local AddSlider48 = AddDependencyBox49.AddSlider
		local t5854 = {
			Text = "Min Animation Gap (s)",
			Min = 0.01,
			Max = 1,
			Default = 0.05,
			Rounding = 2
		}
		AddSlider48(AddDependencyBox49, "MinAnimGap", t5854)
		local SetupDependencies43 = AddDependencyBox49.SetupDependencies
		local v6059 = table.create(1)
		local t5855 = { v6058, true }
		v6059[1] = t5855
		SetupDependencies43(AddDependencyBox49, v6059)
		local SetupDependencies44 = AddDependencyBox38.SetupDependencies
		local v6060 = table.create(1)
		local t5856 = { t5813, true }
		v6060[1] = t5856
		SetupDependencies44(AddDependencyBox38, v6060)
		p1806:AddDivider()
		local AddInput21 = p1806.AddInput
		local t5857 = { Text = "AE config name" }
		AddInput21(p1806, "AEConfigName", t5857)
		local AddDropdown30 = p1806.AddDropdown
		local t5858 = {
			Text = "Saved AE configs",
			Values = v6026.list(),
			AllowNull = true,
			Default = nil
		}
		AddDropdown30(p1806, "AEConfigList", t5858)

		local function f2198()
			local Value25 = Options.AEConfigName.Value
			local v6061, v6062
			v6062, v6061 = v6026.save(Value25)
			if not v6062 then
				return (v6029:Notify("save failed: " .. v6061))
			end
			v6029:Notify(string.format("AE config %q saved", Value25))
			Options.AEConfigList:SetValues(v6026.list())
		end

		p1806:AddButton("Save AE config", f2198)

		local function f2199()
			local Value26 = Options.AEConfigList.Value
			local v6063, v6064
			v6064, v6063 = v6026.load(Value26)
			if not v6064 then
				return (v6029:Notify("load failed: " .. v6063))
			end
			local t5859 = v6029
			local Notify = t5859.Notify
			local _ = string.format
			if not Value26 then
				Value26 = "?"
			end
			Notify(t5859, string.format("AE config %q loaded", Value26))
		end

		p1806:AddButton("Load AE config", f2199)

		local function f2200()
			local Value27 = Options.AEConfigList.Value
			local v6065, v6066
			v6066, v6065 = v6026.delete(Value27)
			if not v6066 then
				return (v6029:Notify("delete failed: " .. v6065))
			end
			local t5860 = v6029
			local Notify2 = t5860.Notify
			local _ = string.format
			if not Value27 then
				Value27 = "?"
			end
			Notify2(t5860, string.format("AE config %q deleted", Value27))
			Options.AEConfigList:SetValues(v6026.list())
			Options.AEConfigList:SetValue(nil)
		end

		p1806:AddButton("Delete AE config", f2200)

		local function f2201()
			local Value28 = Options.AEConfigList.Value
			if not Value28 then
				return (v6029:Notify("select a config first"))
			end
			v6026.setAutoload(Value28)
			v6029:Notify(string.format("AE autoload set to %q", Value28))
		end

		p1806:AddButton("Set as AE autoload", f2201)

		local function f2202()
			v6026.setAutoload(nil)
			v6029:Notify("AE autoload cleared")
		end

		p1806:AddButton("Clear AE autoload", f2202)
	end

	function t5793.initSettingsSection(p1807)
		local f2203 = p1807.AddToggle
		local t5861 = {
			Text = "Check Mob Target Value",
			Default = false,
			Tooltip = "Only react to mobs that are aimed at you."
		}
		f2203(p1807, "CheckTargetingValue", t5861)
		p1807:AddDivider()
		local f2204 = p1807.AddToggle
		local t5862 = {
			Text = "Allow Failure",
			Default = false,
			Tooltip = "Makes the auto parry intentionally miss every so often."
		}
		local v6067 = f2204(p1807, "AllowFailure", t5862)
		local AddDependencyBox50 = p1807:AddDependencyBox()
		local AddSlider49 = AddDependencyBox50.AddSlider
		local t5863 = {
			Text = "Failure Rate",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Rounding = 2
		}
		AddSlider49(AddDependencyBox50, "FailureRate", t5863)
		local AddSlider50 = AddDependencyBox50.AddSlider
		local t5864 = {
			Text = "Roll Instead Of Parry Rate",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Rounding = 2
		}
		AddSlider50(AddDependencyBox50, "DashInsteadOfParryRate", t5864)
		local AddSlider51 = AddDependencyBox50.AddSlider
		local t5865 = {
			Text = "React to Feint Rate",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Rounding = 2
		}
		AddSlider51(AddDependencyBox50, "IgnoreAnimationEndRate", t5865)
		local SetupDependencies45 = AddDependencyBox50.SetupDependencies
		local v6068 = table.create(1)
		local t5866 = { v6067, true }
		v6068[1] = t5866
		SetupDependencies45(AddDependencyBox50, v6068)
		p1807:AddDivider()
		local AddSlider52 = p1807.AddSlider
		local t5867 = { Text = "Max Targets", Min = 1, Max = 10, Default = 4, Rounding = 0 }
		AddSlider52(p1807, "MaxTargets", t5867)
		local AddSlider53 = p1807.AddSlider
		local t5868 = {
			Text = "Ignore Players",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Rounding = 0,
			Tooltip = "Likelihood of skipping incoming player attacks."
		}
		AddSlider53(p1807, "IgnorePlayers", t5868)
		local AddSlider54 = p1807.AddSlider
		local t5869 = {
			Text = "Ignore Mobs",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Rounding = 0,
			Tooltip = "Likelihood of skipping incoming mob attacks."
		}
		AddSlider54(p1807, "IgnoreMobs", t5869)
		local AddSlider55 = p1807.AddSlider
		local t5870 = {
			Text = "Ignore Allies",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Rounding = 0,
			Tooltip = "Likelihood of skipping incoming ally attacks."
		}
		AddSlider55(p1807, "IgnoreAllies", t5870)
	end

	local function f2205(p1808)
		local function f2206()
			local OverrideData2 = v6029.OverrideData
			if not OverrideData2 then
				return false
			end
			local v6069 = Configuration.expectOptionValue("TimingOverrideList")
			if not (v6069 and #v6069 ~= 0) then
				return false
			end
			local v6070 = OverrideData2[v6069]
			if not v6070 then
				return false
			end
			p1808(v6070)
		end

		return f2206
	end

	local function f2207()
		local OverrideData3 = v6029.OverrideData
		if not OverrideData3 then
			return
		end
		local TimingOverrideList2 = Options.TimingOverrideList
		if not TimingOverrideList2 then
			return
		end
		local t5871 = {}
		local _ = next
		local v6071 = nil
		while true do
			local _
			v6071, _ = next(OverrideData3, v6071)
			if v6071 == nil then
				break
			end
			t5871[#t5871 + 1] = v6071
		end
		TimingOverrideList2:SetValues(t5871)
	end

	function t5793:initTimingsSection(p1809)
		local AddDropdown31 = p1809.AddDropdown
		local t5872 = {
			Text = "Timing Override List",
			Values = {},
			SaveValues = false,
			Multi = false,
			AllowNull = true
		}

		function t5872.Callback()
			self.dashInsteadOfParryRate:SetRawValue(0)
			self.failureRate:SetRawValue(0)
			self.ignoreAnimationEndRate:SetRawValue(0)
			local OverrideData4 = v6029.OverrideData
			if not OverrideData4 then
				return false
			end
			local v6072 = Configuration.expectOptionValue("TimingOverrideList")
			if not (v6072 and #v6072 ~= 0) then
				return false
			end
			local t5873 = OverrideData4[v6072]
			if not t5873 then
				return false
			end
			local dashInsteadOfParryRate = self.dashInsteadOfParryRate
			local SetRawValue = dashInsteadOfParryRate.SetRawValue
			local dipr = t5873.dipr
			if not dipr then
				dipr = 0
			end
			SetRawValue(dashInsteadOfParryRate, dipr)
			local failureRate = self.failureRate
			local SetRawValue2 = failureRate.SetRawValue
			local fr = t5873.fr
			if not fr then
				fr = 0
			end
			SetRawValue2(failureRate, fr)
			local ignoreAnimationEndRate = self.ignoreAnimationEndRate
			local SetRawValue3 = ignoreAnimationEndRate.SetRawValue
			local iaer = t5873.iaer
			if not iaer then
				iaer = 0
			end
			SetRawValue3(ignoreAnimationEndRate, iaer)
		end

		self.tol = AddDropdown31(p1809, "TimingOverrideList", t5872)
		p1809:AddDivider()
		local t5874 = {}
		local v6073 = table.create(4)
		local as = v6031.as
		local es = v6031.es
		local ss2 = v6031.ss
		local ps2 = v6031.ps
		v6073[1] = as
		v6073[2] = es
		v6073[3] = ss2
		v6073[4] = ps2
		local _ = next
		local v6074 = nil
		while true do
			local v6075
			v6074, v6075 = next(v6073, v6074)
			if v6074 == nil then
				break
			end
			local _ = next
			local v6076, v6077
			v6077, v6076 = v6075:list()
			while true do
				local t5875
				v6076, t5875 = next(v6077, v6076)
				if v6076 == nil then
					break
				end
				t5874[#t5874 + 1] = t5875.name
			end
		end
		table.sort(t5874)
		local AddDropdown32 = p1809.AddDropdown
		local t5876 = { Text = "Timing List", Values = t5874, Multi = false, AllowNull = true }
		self.ti = AddDropdown32(p1809, "TimingOverrideTimingList", t5876)

		local function f2208()
			if v6029.OverrideData[self.ti.Value] then
				return (v6030.errorNotify("timing override already exists"))
			end
			local t5877 = {
				fr = self.failureRate.Value,
				dipr = self.dashInsteadOfParryRate.Value,
				iaer = self.ignoreAnimationEndRate.Value
			}
			v6029.OverrideData[self.ti.Value] = t5877
			f2207()
			self.tol:SetValue(self.ti.Value)
			self.tol:Display()
		end

		p1809:AddButton("Add Timing Override", f2208)

		local function f2209()
			v6029.OverrideData[self.tol.Value] = nil
			f2207()
			self.tol:SetValue(nil)
			self.tol:Display()
		end

		p1809:AddButton("Remove Selected Override", f2209)
		f2207()
	end

	function t5793:initProbabilitiesSection(p1810)
		local AddSlider56 = p1810.AddSlider
		local t5878 = {
			Text = "Failure Rate",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Rounding = 2
		}

		local function f2210(p1811)
			p1811.fr = self.failureRate.Value
		end

		t5878.Callback = f2205(f2210)
		self.failureRate = AddSlider56(p1810, "TP_FailureRate", t5878)
		local AddSlider57 = p1810.AddSlider
		local t5879 = {
			Text = "Roll Instead Of Parry Rate",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Rounding = 2
		}

		local function f2211(p1812)
			p1812.dipr = self.dashInsteadOfParryRate.Value
		end

		t5879.Callback = f2205(f2211)
		self.dashInsteadOfParryRate = AddSlider57(p1810, "TP_DashInsteadOfParryRate", t5879)
		local AddSlider58 = p1810.AddSlider
		local t5880 = {
			Text = "React to Feint Rate",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Rounding = 2
		}

		local function f2212(p1813)
			p1813.iaer = self.ignoreAnimationEndRate.Value
		end

		t5880.Callback = f2205(f2212)
		self.ignoreAnimationEndRate = AddSlider58(p1810, "TP_IgnoreAnimationEndRate", t5880)
	end

	function t5793.initAttackAssistanceSection(p1814)
		local f2213 = p1814.AddToggle
		local t5881 = {
			Text = "Auto Feint",
			Default = false,
			Tooltip = "Auto-feints your attacks to avoid swing-throughs."
		}
		local v6078 = f2213(p1814, "AutoFeint", t5881)
		local AddDependencyBox51 = p1814:AddDependencyBox()
		local AddDropdown33 = AddDependencyBox51.AddDropdown
		local t5882 = { Text = "Auto Feint Filter" }
		local t5883 = { "M1s", "Mantras" }
		t5882.Values = t5883
		local t5884 = { "M1s", "Mantras" }
		t5882.Default = t5884
		t5882.Multi = true
		t5882.Tooltip = "Which attack types get auto-feinted. Aerials count as M1s."
		local autoFeintFilter = AddDropdown33(AddDependencyBox51, "AutoFeintFilter", t5882)
		if not (autoFeintFilter.Value["M1s"] or autoFeintFilter.Value["Mantras"]) then
			autoFeintFilter:SetValue(t5884)
		end
		local SetupDependencies46 = AddDependencyBox51.SetupDependencies
		local v6079 = table.create(1)
		local t5885 = { v6078, true }
		v6079[1] = t5885
		SetupDependencies46(AddDependencyBox51, v6079)
		local f2214 = p1814.AddToggle
		local t5886 = {
			Text = "Block Input",
			Default = true,
			Tooltip = "Blocks your own inputs that would clash with auto parry."
		}
		local v6080 = f2214(p1814, "BlockInput", t5886)
		local AddDependencyBox52 = p1814:AddDependencyBox()
		local AddDropdown34 = AddDependencyBox52.AddDropdown
		local t5887 = { Text = "Block Input Target" }
		local t5888 = { "M1", "Mantra" }
		t5887.Values = t5888
		local t5889 = { "M1", "Mantra" }
		t5887.Default = t5889
		t5887.Multi = true
		local blockInputTarget = AddDropdown34(AddDependencyBox52, "BlockInputTarget", t5887)
		if not (blockInputTarget.Value.M1 or blockInputTarget.Value.Mantra) then
			blockInputTarget:SetValue(t5889)
		end
		local AddDropdown35 = AddDependencyBox52.AddDropdown
		local t5890 = {
			Text = "Block Input Mode",
			Tooltip = "Spam-Safe only blocks M1 for a live, predicted hit within 0.35s. Use it if animation spam ever locks your attacks."
		}
		local t5891 = { "Custom", "Normal", "Dynamic", "Spam-Safe" }
		t5890.Values = t5891
		t5890.Default = "Dynamic"
		local v6081 = AddDropdown35(AddDependencyBox52, "BlockInputMode", t5890)
		local AddDependencyBox53 = AddDependencyBox52:AddDependencyBox()
		local AddSlider59 = AddDependencyBox53.AddSlider
		local t5892 = {
			Text = "Block Input Range",
			Min = 0.05,
			Max = 2,
			Default = 0.4,
			Suffix = "s",
			Rounding = 2
		}
		AddSlider59(AddDependencyBox53, "BlockInputRange", t5892)
		local SetupDependencies47 = AddDependencyBox53.SetupDependencies
		local v6082 = table.create(1)
		local t5893 = { v6081, "Custom" }
		v6082[1] = t5893
		SetupDependencies47(AddDependencyBox53, v6082)
		local SetupDependencies48 = AddDependencyBox52.SetupDependencies
		local v6083 = table.create(1)
		local t5894 = { v6080, true }
		v6083[1] = t5894
		SetupDependencies48(AddDependencyBox52, v6083)
	end

	function t5793.initCombatAssistance(p1815)
		local f2215 = p1815.AddToggle
		local t5895 = {
			Text = "Auto Wisp",
			Default = false,
			Tooltip = "Casts your Wisp automatically.",
			Unsafe = true
		}
		local v6084 = f2215(p1815, "AutoWisp", t5895)
		local AddDependencyBox54 = p1815:AddDependencyBox()
		local AddSlider60 = AddDependencyBox54.AddSlider
		local t5896 = {
			Text = "Auto Wisp Delay",
			Default = 0.4,
			Min = 0,
			Max = 1,
			Suffix = "s",
			Rounding = 2
		}
		AddSlider60(AddDependencyBox54, "AutoWispDelay", t5896)
		local SetupDependencies49 = AddDependencyBox54.SetupDependencies
		local v6085 = table.create(1)
		local t5897 = { v6084, true }
		v6085[1] = t5897
		SetupDependencies49(AddDependencyBox54, v6085)
		local f2216 = p1815.AddToggle
		local t5898 = {
			Text = "Auto Golden Tongue",
			Default = false,
			Tooltip = "Triggers Golden Tongue automatically when ready."
		}
		local v6086 = f2216(p1815, "AutoGoldenTongue", t5898)
		local AddDependencyBox55 = p1815:AddDependencyBox()
		local AddDropdown36 = AddDependencyBox55.AddDropdown
		local t5899 = {
			Text = "Auto Golden Tongue Mode",
			Tooltip = "Hidden = sends '/e w' silently (default). Legit = presses a movement key (A/W/D/E/Q) when you're not mid-move or mid-M1."
		}
		local t5900 = { "Hidden", "Legit" }
		t5899.Values = t5900
		t5899.Default = 1
		AddDropdown36(AddDependencyBox55, "AutoGoldenTongueMode", t5899)
		local f2217 = AddDependencyBox55.AddToggle
		local t5901 = {
			Text = "Check If In Combat",
			Default = false,
			Tooltip = "Only fires when the DangerPvP effect is active (a player is targeting you)."
		}
		f2217(AddDependencyBox55, "CheckIfInCombat", t5901)
		local SetupDependencies50 = AddDependencyBox55.SetupDependencies
		local v6087 = table.create(1)
		local t5902 = { v6086, true }
		v6087[1] = t5902
		SetupDependencies50(AddDependencyBox55, v6087)
		local f2218 = p1815.AddToggle
		local t5903 = {
			Text = "Auto Mantra Followup",
			Default = false,
			Tooltip = "Auto-triggers the follow-up during a mantra cast."
		}
		local v6088 = f2218(p1815, "AutoMantraFollowup", t5903)
		local AddDependencyBox56 = p1815:AddDependencyBox()
		local f2219 = AddDependencyBox56.AddToggle
		local t5904 = {
			Text = "Check If Move Hit",
			Default = false,
			Tooltip = "Only fires the follow-up when the cast actually connected."
		}
		f2219(AddDependencyBox56, "CheckIfMoveHit", t5904)
		local SetupDependencies51 = AddDependencyBox56.SetupDependencies
		local v6089 = table.create(1)
		local t5905 = { v6088, true }
		v6089[1] = t5905
		SetupDependencies51(AddDependencyBox56, v6089)
		local f2220 = p1815.AddToggle
		local t5906 = {
			Text = "Auto Flow State",
			Default = false,
			Tooltip = "Pre-activates flow-state when a relevant move is detected."
		}
		f2220(p1815, "AutoFlowState", t5906)
		local f2221 = p1815.AddToggle
		local t5907 = {
			Text = "Delayed Feints",
			Default = false,
			Tooltip = "Delays your feint to the latest viable moment."
		}
		f2221(p1815, "DelayedFeints", t5907)
		local f2222 = p1815.AddToggle
		local t5908 = {
			Text = "Animation Speed Changer",
			Default = false,
			Tooltip = "Varies the playback speed of your animations."
		}
		local v6090 = f2222(p1815, "AnimationSpeedChanger", t5908)
		local AddDependencyBox57 = p1815:AddDependencyBox()
		local f2223 = AddDependencyBox57.AddToggle
		local t5909 = {
			Text = "Limit To Combat Animations",
			Default = false,
			Tooltip = "Limits speed variation to combat animations."
		}
		local v6091 = f2223(AddDependencyBox57, "LimitToCombatAnimations", t5909)
		local AddDependencyBox58 = AddDependencyBox57:AddDependencyBox()
		local AddDropdown37 = AddDependencyBox58.AddDropdown
		local Critical = "Critical"
		local t5910 = {
			Text = "Combat Animation Types",
			Tooltip = "Which combat animations the speed variation applies to."
		}
		local t5911 = { "M1", "Mantra", Critical }
		t5910.Values = t5911
		t5910.Default = "M1"
		t5910.Multi = true
		t5910.AllowNull = false
		AddDropdown37(AddDependencyBox58, "LimitToCombatAnimationCategories", t5910)
		local SetupDependencies52 = AddDependencyBox58.SetupDependencies
		local v6092 = table.create(1)
		local t5912 = { v6091, true }
		v6092[1] = t5912
		SetupDependencies52(AddDependencyBox58, v6092)
		local f2224 = AddDependencyBox57.AddToggle
		local t5913 = {
			Text = "Switch Between Speeds",
			Default = false,
			Tooltip = "Snaps between the min and max values instead of varying smoothly."
		}
		f2224(AddDependencyBox57, "SwitchBetweenSpeeds", t5913)
		local AddSlider61 = AddDependencyBox57.AddSlider
		local t5914 = {
			Text = "Animation Speed Minimum",
			Default = 1,
			Min = 0.1,
			Max = 5,
			Suffix = "x",
			Rounding = 2
		}
		AddSlider61(AddDependencyBox57, "AnimationSpeedMinimum", t5914)
		local AddSlider62 = AddDependencyBox57.AddSlider
		local t5915 = {
			Text = "Animation Speed Maximum",
			Default = 1.25,
			Min = 0.1,
			Max = 5,
			Suffix = "x",
			Rounding = 2
		}
		AddSlider62(AddDependencyBox57, "AnimationSpeedMaximum", t5915)
		local SetupDependencies53 = AddDependencyBox57.SetupDependencies
		local v6093 = table.create(1)
		local t5916 = { v6090, true }
		v6093[1] = t5916
		SetupDependencies53(AddDependencyBox57, v6093)
		local f2225 = p1815.AddToggle
		local t5917 = {
			Text = "Action Rolling",
			Default = false,
			Tooltip = "Auto-rolls during certain actions.",
			Unsafe = true
		}
		local v6094 = f2225(p1815, "ActionRolling", t5917)
		local AddDependencyBox59 = p1815:AddDependencyBox()
		local AddDropdown38 = AddDependencyBox59.AddDropdown
		local t5918 = { Text = "Action Rolling Actions" }
		local v6095 = { "Roll On M1", "Roll On Critical", "Roll On Cast", "Roll On Parry" }
		t5918.Values = v6095
		t5918.Multi = true
		t5918.AllowNull = true
		t5918.Default = {}
		AddDropdown38(AddDependencyBox59, "ActionRollingActions", t5918)
		local AddSlider63 = AddDependencyBox59.AddSlider
		local t5919 = {
			Text = "Action Roll Cancel Delay",
			Default = 0.1,
			Min = 0,
			Max = 2,
			Suffix = "s",
			Rounding = 2
		}
		AddSlider63(AddDependencyBox59, "ActionRollCancelDelay", t5919)
		local AddSlider64 = AddDependencyBox59.AddSlider
		local t5920 = {
			Text = "Action Roll Cooldown",
			Default = 2,
			Min = 0,
			Max = 5,
			Suffix = "s",
			Rounding = 2
		}
		AddSlider64(AddDependencyBox59, "ActionRollCooldown", t5920)
		local SetupDependencies54 = AddDependencyBox59.SetupDependencies
		local v6096 = table.create(1)
		local t5921 = { v6094, true }
		v6096[1] = t5921
		SetupDependencies54(AddDependencyBox59, v6096)
		local f2226 = p1815.AddToggle
		local t5922 = { Text = "Hold M1", Default = false }
		f2226(p1815, "M1Hold", t5922)
		local f2227 = p1815.AddToggle
		local t5923 = {
			Text = "Auto Ragdoll Recover",
			Default = false,
			Tooltip = "Recovers from ragdoll automatically.",
			Unsafe = true
		}
		f2227(p1815, "AutoRagdollRecover", t5923)
		local f2228 = p1815.AddToggle
		local t5924 = {
			Text = "Rhythm Spoofer",
			Default = false,
			Tooltip = "Fakes Murmur: Rhythm while crouched (press G) — plays anim, sonar, and detection pulses without owning the talent.",
			Unsafe = true
		}
		f2228(p1815, "RhythmSpoofer", t5924)
		local players77 = game:GetService("Players")

		local function f2229(p1816)
			local stack34 = {}
			if not p1816 then
				return stack34
			end
			for _, t5925 in pairs(p1816:GetChildren()) do
				if t5925:IsA("Tool") and t5925.Name:find("Mantra:") and
					not t5925.Name:find("RecalledMantra:") then
					local GetAttribute46 = t5925:GetAttribute("DefaultName")
					if GetAttribute46 and not table.find(stack34, GetAttribute46) then
						table.insert(stack34, GetAttribute46)
					end
				end
			end
			table.sort(stack34)
			return stack34
		end

		local t5926 = {}

		local function f2230(...)
			local f2231 = nil
			local v6097 = players77.LocalPlayer
			if v6097 then
				v6097 = v6097:FindFirstChild("Backpack")
			end
			local v6098 = f2229(v6097)
			for _, v6099 in ipairs(t5926) do
				local v6100 = v6099

				local function f2232()
					v6100:SetValues(v6098)
					v6100:Display()
				end

				f2231 = pcall(f2232) -- FIX: callee was lost (f2231 is nil here)
			end
		end

		local function f2233(p1817)
			table.insert(t5926, p1817)
			f2230()
		end

		Critical = nil

		local function f2234(p1818)
			if Critical then
				Critical:Disconnect()
			end
			if not p1818 then
				return
			end
			Critical = p1818.ChildAdded:Connect(f2230)
			p1818.ChildRemoved:Connect(f2230)
		end

		local function f2235()
			local LocalPlayer70 = players77.LocalPlayer
			if not LocalPlayer70 then
				return
			end
			local backpack19 = LocalPlayer70:FindFirstChild("Backpack")
			if backpack19 then
				f2234(backpack19)
			end

			local function f2236(p1819)
				if p1819.Name == "Backpack" and p1819:IsA("Backpack") then
					f2234(p1819)
				end
			end

			LocalPlayer70.ChildAdded:Connect(f2236)

			local function f2237()
				task.wait(0.5)
				local backpack20 = LocalPlayer70:FindFirstChild("Backpack")
				if backpack20 then
					f2234(backpack20)
				end
				f2230()
			end

			LocalPlayer70.CharacterAdded:Connect(f2237)
		end

		f2235()
		local f2238 = p1815.AddToggle
		local t5927 = {
			Text = "Backstab Movestacker",
			Default = false,
			Tooltip = "Auto-casts the selected mantra when you land a backstab.",
			Unsafe = true
		}
		local v6101 = f2238(p1815, "BackstabMovestack", t5927)
		local AddDependencyBox60 = p1815:AddDependencyBox()
		local AddDropdown39 = AddDependencyBox60.AddDropdown
		local t5928 = {
			Text = "Trigger Mantras",
			Values = {},
			Default = {},
			Multi = true,
			AllowNull = true,
			SaveValues = true,
			Tooltip = "Auto-populated from your Backpack. Refreshes when you equip / unequip mantras."
		}
		f2233((AddDropdown39(AddDependencyBox60, "BackstabMovestackMantras", t5928)))
		AddDependencyBox60:AddButton("Manual refresh", f2230)
		local AddSlider65 = AddDependencyBox60.AddSlider
		local t5929 = {
			Text = "Trigger Delay",
			Default = 0.05,
			Min = 0,
			Max = 0.3,
			Suffix = "s",
			Rounding = 3,
			Tooltip = "Delay before casting the mantra after Action removal."
		}
		AddSlider65(AddDependencyBox60, "BackstabMovestackDelay", t5929)
		local SetupDependencies55 = AddDependencyBox60.SetupDependencies
		local v6102 = table.create(1)
		local t5930 = { v6101, true }
		v6102[1] = t5930
		SetupDependencies55(AddDependencyBox60, v6102)
		local f2239 = p1815.AddToggle
		local t5931 = {
			Text = "Auto Air Counter",
			Default = false,
			Tooltip = "Automatically air-counters when an enemy is in range.",
			Unsafe = true
		}
		local v6103 = f2239(p1815, "AutoAirCounter", t5931)
		local AddDependencyBox61 = p1815:AddDependencyBox()
		local f2240 = AddDependencyBox61.AddToggle
		local t5932 = {
			Text = "Ally Check",
			Default = false,
			Tooltip = "Skip targets with PVP disabled."
		}
		f2240(AddDependencyBox61, "AutoAirCounterAllyCheck", t5932)
		local f2241 = AddDependencyBox61.AddToggle
		local t5933 = {
			Text = "Air Counter On Ground",
			Default = false,
			Tooltip = "Also fires when grounded (unintended game behavior)."
		}
		f2241(AddDependencyBox61, "AutoAirCounterOnGround", t5933)
		local AddSlider66 = AddDependencyBox61.AddSlider
		local t5934 = {
			Text = "Air Counter Range",
			Default = 60,
			Min = 10,
			Max = 200,
			Suffix = "st",
			Rounding = 0
		}
		AddSlider66(AddDependencyBox61, "AutoAirCounterRange", t5934)
		local SetupDependencies56 = AddDependencyBox61.SetupDependencies
		local v6104 = table.create(1)
		local t5935 = { v6103, true }
		v6104[1] = t5935
		SetupDependencies56(AddDependencyBox61, v6104)
	end

	function t5793.initBlockStateSection(p1820) -- FIX: name collided with L107447, leaving it unreachable
		local f2242 = p1820.AddToggle
		local t5936 = { Text = "Block Parry State", Default = false }
		f2242(p1820, "BlockParryState", t5936)
		local f2243 = p1820.AddToggle
		local t5937 = { Text = "Block Dodge State", Default = false }
		f2243(p1820, "BlockDodgeState", t5937)
		local f2244 = p1820.AddToggle
		local t5938 = { Text = "Block Vent State", Default = false }
		f2244(p1820, "BlockVentState", t5938)
		local f2245 = p1820.AddToggle
		local t5939 = { Text = "No Blocking State", Default = false }
		f2245(p1820, "NoBlockingState", t5939)
	end

	function t5793.initSilentAimSection(p1821)
		local f2246 = p1821.AddToggle
		local t5940 = {
			Text = "Mantra Silent Aim",
			Default = false,
			Tooltip = "Steers projectiles toward the nearest target within range."
		}
		f2246(p1821, "MantraSilentAim", t5940)
		local AddDependencyBox62 = p1821:AddDependencyBox()
		local AddSlider67 = AddDependencyBox62.AddSlider
		local t5941 = {
			Text = "FOV",
			Min = 0,
			Max = 180,
			Default = 90,
			Suffix = "\176",
			Rounding = 0
		}
		AddSlider67(AddDependencyBox62, "SilentAimFOV", t5941)
		local AddSlider68 = AddDependencyBox62.AddSlider
		local t5942 = {
			Text = "Prediction",
			Min = 0,
			Max = 1,
			Default = 0,
			Suffix = "s",
			Rounding = 2,
			Compact = true,
			Tooltip = "How much to lead a moving target."
		}
		AddSlider68(AddDependencyBox62, "MantraSilentAimPrediction", t5942)
		AddDependencyBox62:AddDivider()
		local f2247 = AddDependencyBox62.AddToggle
		local t5943 = { Text = "Show FOV Circle", Default = false }
		local v6105 = f2247(AddDependencyBox62, "MantraSilentAimFOVCircle", t5943)
		local AddDependencyBox63 = AddDependencyBox62:AddDependencyBox()
		local AddLabel14 = AddDependencyBox63:AddLabel("Circle Color")
		local AddColorPicker33 = AddLabel14.AddColorPicker
		local t5944 = { Default = Color3.fromRGB(255, 255, 255) }
		AddColorPicker33(AddLabel14, "SilentAimFOVColor", t5944)
		local SetupDependencies57 = AddDependencyBox63.SetupDependencies
		local v6106 = table.create(1)
		local t5945 = { v6105, true }
		v6106[1] = t5945
		SetupDependencies57(AddDependencyBox63, v6106)
		local f2248 = AddDependencyBox62.AddToggle
		local t5946 = {
			Text = "Auto Rotate",
			Default = false,
			Tooltip = "Snaps your facing toward the target during a cast."
		}
		local v6107 = f2248(AddDependencyBox62, "MantraSilentAimRotation", t5946)
		local AddDependencyBox64 = AddDependencyBox62:AddDependencyBox()
		local AddSlider69 = AddDependencyBox64.AddSlider
		local t5947 = {
			Text = "Smoothness",
			Min = 0,
			Max = 1,
			Default = 0.5,
			Rounding = 2,
			Compact = true,
			Tooltip = "Higher values snap faster, lower values feel smoother."
		}
		AddSlider69(AddDependencyBox64, "MantraSilentAimSmoothness", t5947)
		local SetupDependencies58 = AddDependencyBox64.SetupDependencies
		local v6108 = table.create(1)
		local t5948 = { v6107, true }
		v6108[1] = t5948
		SetupDependencies58(AddDependencyBox64, v6108)
	end

	function t5793.init(p1822)
		local AddTab13 = p1822:AddTab("Combat")
		local AddLeftTabbox7 = AddTab13:AddLeftTabbox()
		t5793.initAutoParryMain(AddLeftTabbox7:AddTab("Main"))
		t5793.initAntiExploitSection(AddLeftTabbox7:AddTab("Anti Exploit"))
		t5793.initSettingsSection(AddLeftTabbox7:AddTab("Settings"))
		local AddRightTabbox4 = AddTab13:AddRightTabbox()
		t5793.initAttackAssistanceSection(AddRightTabbox4:AddTab("Ap Assistance"))
		t5793.initBlockStateSection(AddRightTabbox4:AddTab("Block States")) -- FIX: recovered section had no caller
		t5793.initCombatAssistance(AddRightTabbox4:AddTab("Generic Buff"))
		local AddLeftTabbox8 = AddTab13:AddLeftTabbox()
		t5793:initTimingsSection(AddLeftTabbox8:AddTab("Timings"))
		t5793:initProbabilitiesSection(AddLeftTabbox8:AddTab("Probabilities"))
		local AddRightTabbox5 = AddTab13:AddRightTabbox()
		t5793.initCombatWhitelistSection(AddRightTabbox5:AddTab("Whitelisting"))
		t5793.initSilentAimSection(AddRightTabbox5:AddTab("Silent Aim"))
		if not v201 then
			if t5793.initDebuggingSection then t5793.initDebuggingSection(AddTab13:AddRightGroupbox("Debugging")) end -- FIX: never defined (body lost)
		end
	end

	return t5793
