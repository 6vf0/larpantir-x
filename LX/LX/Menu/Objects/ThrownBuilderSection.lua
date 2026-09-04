	LPH_ATTRIBUTES(VM(NONE))
	local v6109 = p1823("Utility/Logger")
	local v6110 = p1823("Game/Timings/ThrownTiming")
	local _ = setmetatable
	local t5949 = { __index = BuilderSection }
	local v6111 = setmetatable({}, t5949)
	v6111.__index = v6111

	function v6111.check(p1824)
		if not BuilderSection.check(p1824) then
			return false
		end
		if not (p1824.thrownName.Value and not (#p1824.thrownName.Value <= 0)) then
			return (v6109.errorNotify("Please enter a valid thrown instance name."))
		end
		if p1824.pair:index(p1824.thrownName.Value) then
			return (v6109.errorNotify(
				"The timing ID '%s' is already in the list.",
				p1824.thrownName.Value
			))
		end
		return true
	end

	function v6111.exload(p1825, p1826)
		p1825.useHitboxCFrame:SetRawValue(p1826.uhc)
		p1825.prefixMatch:SetRawValue(p1826.pfx)
		p1825.prefixIgnoreSelf:SetRawValue(p1826.pis)
		p1825.thrownName:SetRawValue(p1826.tname)
	end

	function v6111.reset(p1827)
		BuilderSection.reset(p1827)
		p1827.thrownName:SetRawValue("")
	end

	function v6111:cset(p1828)
		p1828.name = self.timingName.Value
		p1828.tname = self.thrownName.Value
	end

	function v6111.create(p1829)
		local v6112 = v6110.new()
		p1829:cset(v6112)
		return v6112
	end

	function v6111.tide(p1830, p1831)
		local AddInput22 = p1831.AddInput
		local t5950 = { Text = "Thrown Instance Name" }
		p1830.thrownName = AddInput22(p1831, nil, t5950)
	end

	function v6111:extra(p1832)
		local f2249 = p1832.AddToggle
		local t5951 = {
			Text = "Use Hitbox CFrame",
			Tooltip = "Should the hitbox face where it was originally supposed to?",
			Default = true
		}

		local function f2250(p1833, p1834)
			p1833.uhc = p1834
		end

		t5951.Callback = self:tnc(f2250)
		self.useHitboxCFrame = f2249(p1832, nil, t5951)
		local f2251 = p1832.AddToggle
		local t5952 = {
			Text = "Prefix Match",
			Tooltip = "Matches names that start with this prefix.",
			Default = false
		}

		local function f2252(p1835, p1836)
			p1835.pfx = p1836
		end

		t5952.Callback = self:tnc(f2252)
		self.prefixMatch = f2251(p1832, nil, t5952)
		local f2253 = p1832.AddToggle
		local t5953 = {
			Text = "Ignore Own Throws",
			Tooltip = "Skips your own projectiles.",
			Default = false
		}

		local function f2254(p1837, p1838)
			p1837.pis = p1838
		end

		t5953.Callback = self:tnc(f2254)
		self.prefixIgnoreSelf = f2253(p1832, nil, t5953)
	end

	function v6111.init(p1839)
		p1839:timing()
		p1839:builder()
		p1839:action()
	end

	function v6111.new(p1840, p1841, p1842, p1843)
		return (setmetatable(BuilderSection.new(p1840, p1841, p1842, p1843), v6111))
	end

	return v6111
