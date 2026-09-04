	LPH_ATTRIBUTES(VM(NONE))
	local httpService9 = game:GetService("HttpService")

	local function f1864(p1646)
		local t5217 = {
			xScale = p1646.X.Scale,
			xOffset = p1646.X.Offset,
			yScale = p1646.Y.Scale,
			yOffset = p1646.Y.Offset
		}
		return t5217
	end

	local function f1865(p1647)
		return (UDim2.new(p1647.xScale, p1647.xOffset, p1647.yScale, p1647.yOffset))
	end

	local t5218 = {
		Folder = "LarpantirX/Configs",
		Ignore = {}
	}
	local t5219 = {}
	local t5220 = {}

	function t5220:Save(p1648)
		local t5221 = { type = "Toggle", idx = self, value = p1648.Value }
		return t5221
	end

	function t5220:Load(p1649)
		if Toggles[self] then
			Toggles[self]:SetValue(p1649.value)
		end
	end

	t5219.Toggle = t5220
	local t5222 = {}

	function t5222:Save(p1650)
		local t5223 = { type = "Slider", idx = self, value = tostring(p1650.Value) }
		return t5223
	end

	function t5222:Load(p1651)
		if Options[self] then
			Options[self]:SetValue(p1651.value)
		end
	end

	t5219.Slider = t5222
	local t5224 = {}

	function t5224:Save(p1652)
		local t5225 = { type = "Dropdown", idx = self, value = p1652.Value }
		local v5590 = p1652.SaveValues and p1652.Values or nil
		t5225.values = v5590
		t5225.mutli = p1652.Multi
		return t5225
	end

	function t5224:Load(p1653)
		if Options[self] then
			Options[self]:SetValue(p1653.value)
			if not p1653.values then
				return
			end
			Options[self]:SetValues(p1653.values)
		end
	end

	t5219.Dropdown = t5224
	local t5226 = {}

	function t5226:Save(p1654)
		local t5227 = {
			type = "ColorPicker",
			idx = self,
			hue = p1654.Hue,
			sat = p1654.Sat,
			vib = p1654.Vib,
			transparency = p1654.Transparency,
			rainbow = p1654.Rainbow
		}
		return t5227
	end

	function t5226:Load(p1655)
		if Options[self] then
			Options[self].Rainbow = p1655.rainbow
			local t5228 = Options[self]
			local SetValue4 = t5228.SetValue
			local v5591 = table.create(3)
			local hue2 = p1655.hue
			local sat = p1655.sat
			local vib2 = p1655.vib
			v5591[1] = hue2
			v5591[2] = sat
			v5591[3] = vib2 -- FIX: vib was dropped; SetValue needs all 3 HSV components
			SetValue4(t5228, v5591, p1655.transparency) -- FIX: transparency is a sibling field, not on vib
			Options[self]:Display()
		end
	end

	t5219.ColorPicker = t5226
	local t5229 = {}

	function t5229:Save(p1656)
		local t5230 = { type = "KeyPicker", idx = self, mode = p1656.Mode, key = p1656.Value }
		return t5230
	end

	function t5229:Load(p1657)
		if Options[self] then
			local t5231 = Options[self]
			local SetValue5 = t5231.SetValue
			local t5232 = { p1657.key, p1657.mode } -- FIX: mode was dropped (Save stores it)
			SetValue5(t5231, t5232)
		end
	end

	t5219.KeyPicker = t5229
	local t5233 = {}

	function t5233:Save(p1658)
		local t5234 = { type = "Input", idx = self, text = p1658.Value }
		return t5234
	end

	function t5233:Load(p1659)
		if Options[self] and type(p1659.text) == "string" then
			Options[self]:SetValue(p1659.text)
		end
	end

	t5219.Input = t5233
	t5218.Parser = t5219

	function t5218.SetIgnoreIndexes(p1660, p1661)
		local _ = next
		local v5592 = nil
		while true do
			local v5593
			v5592, v5593 = next(p1661, v5592)
			if v5592 == nil then
				break
			end
			p1660.Ignore[v5593] = true
		end
	end

	function t5218:SetFolder(p1662)
		self.Folder = p1662
		self:BuildFolderTree()
	end

	function t5218:Save(p1663)
		if not p1663 then
			return false, "no config file is selected"
		end
		local v5594 = self.Folder .. "/" .. p1663 .. ".json"
		local t5235 = {
			objects = {},
			keybindFramePosition = f1864(self.Library.KeybindFrame.Position),
			watermarkFramePosition = f1864(self.Library.Watermark.Position),
			infoLoggerFramePosition = f1864(self.Library.InfoLoggerFrame.Position),
			infoLoggerBlacklistHistory = self.Library.InfoLoggerData.KeyBlacklistHistory,
			infoLoggerBlacklist = self.Library.InfoLoggerData.KeyBlacklistList,
			infoLoggerCycle = self.Library.InfoLoggerData.InfoLoggerCycle,
			animationVisualizerFramePosition = f1864(self.Library.AnimationVisualizerFrame.Position),
			overrideData = self.Library.OverrideData
		}
		local _ = next
		local Toggles9 = Toggles
		local v5595 = nil
		while true do
			local t5236
			v5595, t5236 = next(Toggles9, v5595)
			if v5595 == nil then
				break
			end
			if not self.Ignore[v5595] then
				table.insert(
					t5235.objects,
					self.Parser[t5236.Type].Save(v5595, t5236)
				)
			end
		end
		local _ = next
		local Options4 = Options
		local v5596 = nil
		while true do
			local t5237
			v5596, t5237 = next(Options4, v5596)
			if v5596 == nil then
				break
			end
			if self.Parser[t5237.Type] and not self.Ignore[v5596] then
				table.insert(
					t5235.objects,
					self.Parser[t5237.Type].Save(v5596, t5237)
				)
			end
		end
		local v5597, v5598
		v5598, v5597 = pcall(httpService9.JSONEncode, httpService9, t5235)
		if v5598 then
			writefile(v5594, v5597)
			return true
		end
		while true do
			local v5599 = {}
			local t5238 = {}
			for _, t5239 in ipairs(t5235.objects) do
				if pcall(httpService9.JSONEncode, httpService9, t5239) then
					t5238[#t5238 + 1] = t5239
				else
					local _ = tostring
					t5239 = t5239 and t5239.idx or "?"
					v5599[#v5599 + 1] = tostring(t5239)
				end
			end
			t5235.objects = t5238
			local v5600, v5601
			v5601, v5600 = pcall(httpService9.JSONEncode, httpService9, t5235)
			if not v5601 then
				t5235.overrideData = {}
				t5235.infoLoggerBlacklist = {}
				local t5240 = {}
				t5235.infoLoggerBlacklistHistory = t5240
				v5599 = pcall
				v5601, v5600 = t5240(httpService9.JSONEncode, httpService9, t5235)
			end
			if not v5601 then
				return false, "failed to encode data: " .. tostring(v5597)
			end
			writefile(v5594, v5600)
			if not (0 < #v5599) then
				return 
					true,
					"saved (overrideData and InfoLogger blobs reset due to invalid bytes)"
				
			end
			string.format(
				"saved with %d entry/entries skipped (bad data): %s",
				#v5599,
				table.concat(v5599, ", ")
			)
		end
	end

	function t5218:Load(p1664)
		if not p1664 then
			return false, "no config file is selected"
		end
		local v5602 = self.Folder .. "/" .. p1664 .. ".json"
		local f1866 = isfile(v5602)
		if not f1866 then
			return false, "invalid file"
		end
		local t5241, v5603
		v5603, t5241 = pcall(httpService9.JSONDecode, httpService9, readfile(v5602))  -- FIX: f1866 holds isfile's boolean; slot reused for pcall
		if not v5603 then
			return false, "decode error"
		end
		if t5241.keybindFramePosition then
			self.Library.KeybindFrame.Position = f1865(t5241.keybindFramePosition)
		end
		if t5241.watermarkFramePosition then
			self.Library.Watermark.Position = f1865(t5241.watermarkFramePosition)
		end
		if t5241.infoLoggerFramePosition then
			self.Library.InfoLoggerFrame.Position = f1865(t5241.infoLoggerFramePosition)
		end
		if t5241.infoLoggerBlacklistHistory then
			self.Library.InfoLoggerData.KeyBlacklistHistory = t5241.infoLoggerBlacklistHistory
		end
		if t5241.animationVisualizerFramePosition then
			self.Library.AnimationVisualizerFrame.Position = f1865(t5241.animationVisualizerFramePosition)
		end
		local TimingOverrideList = Options.TimingOverrideList
		if t5241.overrideData and TimingOverrideList then
			self.Library.OverrideData = t5241.overrideData
			local t5242 = {}
			local _ = next
			local overrideData = t5241.overrideData
			local v5604 = nil
			while true do
				local _
				v5604, _ = next(overrideData, v5604)
				if v5604 == nil then
					break
				end
				t5242[#t5242 + 1] = v5604
			end
			TimingOverrideList:SetValues(t5242)
		end
		local _ = next
		local objects = t5241.objects
		local v5605 = nil
		while true do
			local t5243
			v5605, t5243 = next(objects, v5605)
			if v5605 == nil then
				break
			end
			if self.Parser[t5243.type] then
				local v5606 = t5243

				local function f1867()
					self.Parser[v5606.type].Load(v5606.idx, v5606)
				end

				task.spawn(f1867)
			end
		end
		if t5241.infoLoggerBlacklist then
			self.Library.InfoLoggerData.KeyBlacklistList = t5241.infoLoggerBlacklist
			self.Library:RefreshInfoLogger()
			if Options and Options.BlacklistedKeys then
				Options.BlacklistedKeys:SetValues(self.Library:KeyBlacklists())
			end
		end
		if t5241.infoLoggerCycle then
			self.Library.InfoLoggerData.InfoLoggerCycle = t5241.infoLoggerCycle
			self.Library:RefreshInfoLogger()
			if Options and Options.BlacklistedKeys then
				Options.BlacklistedKeys:SetValues(self.Library:KeyBlacklists())
			end
		end

		local function f1868()
			self.Library:UpdateDependencyBoxes()
		end

		task.defer(f1868)
		return true
	end

	function t5218:IgnoreThemeSettings()
		local SetIgnoreIndexes2 = self.SetIgnoreIndexes
		local t5244 = {
			"BackgroundColor",
			"MainColor",
			"AccentColor",
			"OutlineColor",
			"FontColor",
			"ThemeManager_ThemeList",
			"ThemeManager_CustomThemeList",
			"ThemeManager_CustomThemeName"
		}
		SetIgnoreIndexes2(self, t5244)
	end

	function t5218:BuildFolderTree()
		if not isfolder("LarpantirX") then
			makefolder("LarpantirX")
		end
		if not isfolder(self.Folder) then
			makefolder(self.Folder)
		end
	end

	function t5218:RefreshConfigList()
		local t5245 = listfiles(self.Folder)
		local v5607 = 0
		local stack31 = {}
		while true do
			v5607 = v5607 + 1
			if not (v5607 <= #t5245) then
				break
			end
			local v5608 = t5245[v5607]
			if v5608:sub(-5) == ".json" then
				local find6 = v5608:find(".json", 1, true)
				local sub12 = v5608:sub(find6, find6)
				local v5609 = find6
				while not (sub12 == "/" or sub12 == "\\" or sub12 == "") do
					v5609 = v5609 - 1
					sub12 = v5608:sub(v5609, v5609)
				end
				if sub12 == "/" or sub12 == "\\" then
					table.insert(stack31, v5608:sub(v5609 + 1, find6 - 1))
				end
			end
		end
		return stack31
	end

	function t5218:SetLibrary(p1665)
		self.Library = p1665
	end

	function t5218:LoadAutoloadConfig()
		if isfile(self.Folder .. "/autoload.txt") then
			local v5610 = readfile(self.Folder .. "/autoload.txt")
			local v5611, v5612
			v5612, v5611 = self:Load(v5610)
			if not v5612 then
				return (self.Library:Notify("failed to load autoload config: " .. v5611))
			end
			self.Library:Notify(string.format("autoloaded config %q", v5610))
		end
	end

	function t5218:BuildConfigSection(p1666)
		assert(self.Library, "Must set SaveManager.Library")
		local AddRightGroupbox2 = p1666:AddRightGroupbox("Config Manager")
		local AddInput3 = AddRightGroupbox2.AddInput
		local t5246 = { Text = "Config name" }
		AddInput3(AddRightGroupbox2, "SaveManager_ConfigName", t5246)
		local AddDropdown7 = AddRightGroupbox2.AddDropdown
		local t5247 = { Text = "Config list", Values = self:RefreshConfigList(), AllowNull = true }
		AddDropdown7(AddRightGroupbox2, "SaveManager_ConfigList", t5247)
		AddRightGroupbox2:AddDivider()

		local function f1869()
			local Value16 = Options.SaveManager_ConfigName.Value
			if Value16:gsub(" ", "") == "" then
				return (self.Library:Notify("enter a config name", 2))
			end
			local v5613, v5614
			v5614, v5613 = self:Save(Value16)
			if not v5614 then
				return (self.Library:Notify("failed to save config: " .. v5613))
			end
			if type(v5613) == "string" then
				self.Library:Notify(string.format("config %q created (%s)", Value16, v5613))
			else
				self.Library:Notify(string.format("config %q created", Value16))
			end
			Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList())
			Options.SaveManager_ConfigList:SetValue(nil)
		end

		local function f1870()
			local Value17 = Options.SaveManager_ConfigList.Value
			local v5615, v5616
			v5616, v5615 = self:Load(Value17)
			if not v5616 then
				return (self.Library:Notify("failed to load config: " .. v5615))
			end
			self.Library:Notify(string.format("config %q loaded", Value17))
		end

		AddRightGroupbox2:AddButton("Create config", f1869):AddButton("Load config", f1870)

		local function f1871()
			local Value18 = Options.SaveManager_ConfigList.Value
			local v5617, v5618
			v5618, v5617 = self:Save(Value18)
			if not v5618 then
				return (self.Library:Notify("failed to overwrite config: " .. v5617))
			end
			if type(v5617) == "string" then
				self.Library:Notify(string.format("config %q overwritten (%s)", Value18, v5617))
			else
				self.Library:Notify(string.format("config %q overwritten", Value18))
			end
		end

		AddRightGroupbox2:AddButton("Overwrite config", f1871)

		local function f1872()
			Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList())
			Options.SaveManager_ConfigList:SetValue(nil)
		end

		AddRightGroupbox2:AddButton("Refresh list", f1872)

		local function f1873()
			local Value19 = Options.SaveManager_ConfigList.Value
			writefile(self.Folder .. "/autoload.txt", Value19)
			t5218.AutoloadLabel:SetText("Current autoload config: " .. Value19)
			self.Library:Notify(string.format("%q set to autoload", Value19))
		end

		AddRightGroupbox2:AddButton("Set as autoload", f1873)
		t5218.AutoloadLabel = AddRightGroupbox2:AddLabel("Current autoload config: none", true)
		if isfile(self.Folder .. "/autoload.txt") then
			local v5619 = readfile(self.Folder .. "/autoload.txt")
			t5218.AutoloadLabel:SetText("Current autoload config: " .. v5619)
		end
		local t5248 = t5218
		local SetIgnoreIndexes3 = t5248.SetIgnoreIndexes
		local t5249 = { "SaveManager_ConfigList", "SaveManager_ConfigName" }
		SetIgnoreIndexes3(t5248, t5249)
	end

	t5218:BuildFolderTree()
	return t5218
