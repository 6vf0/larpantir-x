	local t5041 = {}
	local httpService7 = game:GetService("HttpService")
	t5041.Folder = "LarpantirX/AEConfigs"
	local t5042 = {
		"FilterCorePriority",
		"FilterIdlePriority",
		"FilterMovementPriority",
		"FilterActionPriority",
		"FilterWeightTarget",
		"FilterSpeed",
		"FilterAnimLength",
		"FilterHighFade",
		"FilterSpam",
		"FilterSpamPermaBlock",
		"FilterGlobalSpam",
		"FilterMaxActiveTimings",
		"FilterEarlyStop",
		"FilterAnimGap"
	}
	t5041.Toggles = t5042
	local t5043 = {
		"FilterMinWeight",
		"FilterMaxSpeed",
		"FilterMinLengthMs",
		"HighFadeThreshold",
		"HighFadeSampleTime",
		"SpamWindow",
		"SpamThreshold",
		"GlobalSpamWindow",
		"GlobalSpamThreshold",
		"MaxActiveTimings",
		"EarlyStopTime",
		"MinAnimGap"
	}
	t5041.Sliders = t5043

	local function f1852()
		if not isfolder("LarpantirX") then
			makefolder("LarpantirX")
		end
		if not isfolder(t5041.Folder) then
			makefolder(t5041.Folder)
		end
	end

	function t5041.list()
		f1852()
		local stack28 = {}
		for _, v5401 in ipairs(listfiles(t5041.Folder)) do
			if v5401:sub(-5) == ".json" then
				local find4 = v5401:find(".json", 1, true)
				local v5402 = find4
				while 0 < v5402 do
					local sub10 = v5401:sub(v5402, v5402)
					if sub10 == "/" or sub10 == "\\" then
						table.insert(stack28, v5401:sub(v5402 + 1, find4 - 1))
						break
					end
					v5402 = v5402 - 1
				end
			end
		end
		return stack28
	end

	function t5041.save(p1571)
		if not (p1571 and p1571:gsub(" ", "") ~= "") then
			return false, "no config name"
		end
		f1852()
		local t5044 = {
			toggles = {},
			sliders = {}
		}
		for _, v5403 in ipairs(t5041.Toggles) do
			local t5045 = Toggles[v5403]
			if t5045 then
				t5044.toggles[v5403] = t5045.Value
			end
		end
		for _, v5404 in ipairs(t5041.Sliders) do
			local t5046 = Options[v5404]
			if t5046 then
				t5044.sliders[v5404] = t5046.Value
			end
		end
		local v5405, v5406
		v5406, v5405 = pcall(httpService7.JSONEncode, httpService7, t5044)
		if not v5406 then
			return false, "encode failed"
		end
		writefile(t5041.Folder .. "/" .. p1571 .. ".json", v5405)
		return true
	end

	function t5041:load()
		if not self then
			return false, "no config name"
		end
		local v5407 = t5041.Folder .. "/" .. self .. ".json"
		local f1853 = isfile(v5407)
		if not f1853 then
			return false, "config does not exist"
		end
		local t5047, v5408
		v5408, t5047 = pcall(httpService7.JSONDecode, httpService7, readfile(v5407))  -- FIX: f1853 holds isfile's boolean; slot reused for pcall
		if not v5408 then
			return false, "decode failed"
		end
		if t5047.toggles then
			local _ = next
			local toggles = t5047.toggles
			local v5409 = nil
			while true do
				local v5410
				v5409, v5410 = next(toggles, v5409)
				if v5409 == nil then
					break
				end
				local v5411 = Toggles[v5409]
				if v5411 then
					v5411:SetValue(v5410)
				end
			end
		end
		if t5047.sliders then
			local _ = next
			local sliders = t5047.sliders
			local v5412 = nil
			while true do
				local v5413
				v5412, v5413 = next(sliders, v5412)
				if v5412 == nil then
					break
				end
				local v5414 = Options[v5412]
				if v5414 then
					v5414:SetValue(v5413)
				end
			end
		end
		return true
	end

	function t5041:delete()
		if not self then
			return false, "no config name"
		end
		local v5415 = t5041.Folder .. "/" .. self .. ".json"
		if not isfile(v5415) then
			return false, "config does not exist"
		end
		delfile(v5415)
		return true
	end

	function t5041.setAutoload(p1572)
		f1852()
		if p1572 and p1572 ~= "" then
			writefile(t5041.Folder .. "/autoload.txt", p1572)
		elseif isfile(t5041.Folder .. "/autoload.txt") then
			delfile(t5041.Folder .. "/autoload.txt")
		end
	end

	function t5041.getAutoload()
		if isfile(t5041.Folder .. "/autoload.txt") then
			return (readfile(t5041.Folder .. "/autoload.txt"))
		end
		return nil
	end

	function t5041.loadAutoload()
		local v5416 = t5041.getAutoload()
		if not (v5416 and v5416 ~= "") then
			return
		end
		local v5417, v5418
		v5418, v5417 = t5041.load(v5416)
		return v5418, v5417, v5416
	end

	return t5041
