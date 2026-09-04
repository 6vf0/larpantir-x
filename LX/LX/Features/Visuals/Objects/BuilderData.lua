	LPH_ATTRIBUTES(VM(NONE))
	local v5496 = p1603("Features/Visuals/Objects/AttributeData")
	local Configuration = p1603("Utility/Configuration")
	local v5498 = p1603("Features/Visuals/Objects/DeepwokenData")
	local t5176 = {}
	t5176.__index = t5176

	function t5176:attributes(p1604)
		local v5499
		v5499 = self:ipre(p1604) == 0 and self.pre or self.post
		return v5499
	end

	function t5176:ipre(p1605)
		local v5500 = 0
		local _ = next
		local v5501 = nil
		while true do
			local v5502
			v5501, v5502 = next(p1605, v5501)
			if v5501 == nil then
				break
			end
			if typeof(v5501) == "string" and v5501:match("Stat") and typeof(v5502) == "number" then
				v5500 = v5500 + v5502
			end
		end
		local points = self.pre:points()
		local v5503 = Configuration.expectOptionValue("ShrineOverrideState")
		if not Configuration.expectToggleValue("ShrineDetectionOverride") then
			v5503 = nil
		end
		if v5503 == "Pre-Shrine" then
			return 0
		end
		if v5503 == "Post-Shrine" then
			return 1
		end
		if v5503 == "Must Shrine" then
			return 2
		end
		if not self:dshrine() then
			return 1
		end
		if v5500 < points then
			return 0
		end
		if v5500 == points then
			return 2
		end
		return 1
	end

	function t5176:dshrine()
		return not self.pre:compare(self.post)
	end

	function t5176:load(p1606)
		if typeof(p1606.talents) == "table" then
			self.talents = p1606.talents
		end
		if typeof(p1606.mantras) == "table" then
			self.mantras = p1606.mantras
		end
		local _ = next
		local talents2 = self.talents
		local v5504 = nil
		while true do
			local v5505
			v5504, v5505 = next(talents2, v5504)
			if v5504 == nil then
				break
			end
			local gsub7 = v5505:gsub("%s*%[.-%]$", "")
			if gsub7 ~= v5505 then
				self.talents[v5504] = gsub7
			end
		end
		local _ = next
		local mantras2 = self.mantras
		local v5506 = nil
		while true do
			local v5507
			v5506, v5507 = next(mantras2, v5506)
			if v5506 == nil then
				break
			end
			local gsub8 = v5507:gsub("%s*%[.-%]$", "")
			if gsub8 ~= v5507 then
				self.mantras[v5506] = gsub8
			end
		end
		if typeof(p1606.preShrine) == "table" then
			self.pre:load(p1606.preShrine)
		end
		if typeof(p1606.attributes) == "table" then
			self.post:load(p1606.attributes)
		end
		local stats4 = p1606.stats
		if typeof(stats4) ~= "table" then
			return
		end
		local traits3 = stats4.traits
		if typeof(traits3) ~= "table" then
			return
		end
		local traits4 = self.traits
		local Vitality = traits3.Vitality
		if not Vitality then
			Vitality = 0
		end
		traits4.Vitality = Vitality
		local traits5 = self.traits
		local Erudition = traits3.Erudition
		if not Erudition then
			Erudition = 0
		end
		traits5.Erudition = Erudition
		local traits6 = self.traits
		local Proficiency = traits3.Proficiency
		if not Proficiency then
			Proficiency = 0
		end
		traits6.Proficiency = Proficiency
		local traits7 = self.traits
		local Songchant = traits3.Songchant
		if not Songchant then
			Songchant = 0
		end
		traits7.Songchant = Songchant
	end

	function t5176.new(p1607, p1608)
		local v5508 = setmetatable({}, t5176)
		v5508.ddata = v5498.new(p1608)
		v5508.talents = {}
		v5508.mantras = {}
		v5508.pre = v5496.new()
		v5508.post = v5496.new()
		local t5177 = { Vitality = 0, Erudition = 0, Proficiency = 0, Songchant = 0 }
		v5508.traits = t5177
		if p1607 then
			v5508:load(p1607)
		end
		return v5508
	end

	return t5176
