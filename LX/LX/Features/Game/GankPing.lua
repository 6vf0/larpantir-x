	local t5688 = {}
	local Configuration = p1765("Utility/Configuration")
	local v5895 = p1765("Utility/Finder")
	local v5896 = p1765("Utility/Logger")
	local players74 = game:GetService("Players")
	local replicatedStorage29 = game:GetService("ReplicatedStorage")

	local function f2102()
		local function f2103()
			local v5897 = replicatedStorage29:FindFirstChild("Info")
			if v5897 then
				v5897 = v5897:FindFirstChild("RealmInfo")
			end
			if v5897 then
				return p1765(v5897).CurrentWorld
			end
			return nil
		end

		local v5898, v5899
		v5899, v5898 = pcall(f2103)
		if v5899 and type(v5898) == "string" and 0 < #v5898 then
			return v5898
		end
		return "Unknown"
	end

	local function f2104(p1766)
		return (p1766:gsub("<.->", ""):gsub("%s+$", ""):gsub("^%s+", ""))
	end

	local function f2105(p1767)
		local LocalPlayer62 = players74.LocalPlayer
		if not LocalPlayer62 then
			return "Unknown"
		end
		local playerGui17 = LocalPlayer62:FindFirstChild("PlayerGui")
		if not playerGui17 then
			return "Unknown"
		end
		for _, t5689 in ipairs(playerGui17:GetDescendants()) do
			if t5689:IsA("TextLabel") then
				local v5900 = f2104(t5689.Text)
				if p1767(v5900) then
					return v5900
				end
			end
		end
		return "Unknown"
	end

	local function f2106()
		local LocalPlayer63 = players74.LocalPlayer
		if not LocalPlayer63 then
			return "Unknown"
		end
		local playerGui17 = LocalPlayer63:FindFirstChild("PlayerGui")
		if not playerGui17 then
			return "Unknown"
		end

		local function f2107()
			return (playerGui17:WaitForChild("TopbarGui", 3):WaitForChild("Container", 3):WaitForChild("InfoFrame", 3):WaitForChild("ServerInfo", 3):WaitForChild("ServerTitle", 3))
		end

		local t5690, v5901
		v5901, t5690 = pcall(f2107)
		if v5901 and t5690 then
			return (f2104(t5690.Text))
		end
		return "Unknown"
	end

	local function f2108()
		local LocalPlayer64 = players74.LocalPlayer
		if not LocalPlayer64 then
			return "Unknown"
		end
		local Character61 = LocalPlayer64.Character
		if Character61 then
			local GetAttribute44 = Character61:GetAttribute("GuildName")
			if not GetAttribute44 then
				GetAttribute44 = Character61:GetAttribute("Guild")
			end
			if GetAttribute44 and GetAttribute44 ~= "" then
				return (tostring(GetAttribute44))
			end
		end
		local GetAttribute45 = LocalPlayer64:GetAttribute("GuildName")
		if not GetAttribute45 then
			GetAttribute45 = LocalPlayer64:GetAttribute("Guild")
		end
		if GetAttribute45 and GetAttribute45 ~= "" then
			return (tostring(GetAttribute45))
		end

		local function f2109(p1768)
			if #p1768 < 3 or 32 < #p1768 then
				return false
			end
			if p1768:match("^%[.+%]$") then
				return true
			end
			if p1768:match("^Guild:%s*.+") then
				return true
			end
			return false
		end

		return (f2105(f2109))
	end

	local function f2110()
		local LocalPlayer65 = players74.LocalPlayer
		if not LocalPlayer65 then
			return "Unknown"
		end
		local playerGui18 = LocalPlayer65:FindFirstChild("PlayerGui")
		if not playerGui18 then
			return "Unknown"
		end

		local function f2111()
			return (playerGui18:WaitForChild("TopbarGui", 3):WaitForChild("Container", 3):WaitForChild("InfoFrame", 3):WaitForChild("ServerInfo", 3):WaitForChild("ServerRegion", 3))
		end

		local t5691, v5902
		v5902, t5691 = pcall(f2111)
		if v5902 and t5691 then
			return (f2104(t5691.Text))
		end
		return "Unknown"
	end

	local function f2112()
		local LocalPlayer66 = players74.LocalPlayer
		if not LocalPlayer66 then
			return "Unknown"
		end
		local Character62 = LocalPlayer66.Character
		if not Character62 then
			return "Unknown"
		end
		local humanoidRootPart81 = Character62:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart81 then
			return "Unknown"
		end
		local t5692 = v5895.marker(humanoidRootPart81.Position)
		if not t5692 then
			return "Unknown"
		end
		local Parent9 = t5692.Parent
		if not Parent9 then
			return "Unknown"
		end
		local v5903 = Parent9.Name
		if not v5903 then
			v5903 = "Unknown"
		end
		return v5903
	end

	local function f2113()
		local LocalPlayer67 = players74.LocalPlayer
		if not LocalPlayer67 then
			return "Unknown"
		end
		local playerGui18 = LocalPlayer67:FindFirstChild("PlayerGui")
		if not playerGui18 then
			return "Unknown"
		end

		local function f2114()
			return (playerGui18:WaitForChild("TopbarGui", 3):WaitForChild("Container", 3):WaitForChild("InfoFrame", 3):WaitForChild("CharacterInfo", 3):WaitForChild("Character", 3))
		end

		local t5693, v5904
		v5904, t5693 = pcall(f2114)
		if v5904 and t5693 then
			return (f2104(t5693.Text))
		end
		return "Unknown"
	end

	t5688.savedWebhooks = {}
	local items38 = table.create(9)
	local t5694 = { id = "Username", label = "Username", inline = true }

	function t5694:get()
		return self.username
	end

	local t5695 = { id = "User ID", label = "User ID", inline = true }

	function t5695:get()
		return self.userId
	end

	local t5696 = { id = "Slot Name", label = "Slot Name", inline = true }

	function t5696:get()
		return self.slotName
	end

	local t5697 = { id = "Server", label = "Server", inline = false }

	function t5697:get()
		return self.serverName
	end

	local t5698 = { id = "Region", label = "Region", inline = false }

	function t5698:get()
		return self.region
	end

	local t5699 = { id = "Area", label = "Area", inline = false }

	function t5699:get()
		return self.areaName
	end

	local t5700 = { id = "Guild", label = "Guild", inline = true }

	function t5700:get()
		return self.guildName
	end

	local t5701 = { id = "Job ID", label = "Job ID", inline = false }

	function t5701:get()
		return self.jobId
	end

	local t5702 = { id = "World", label = "World", inline = true }

	function t5702:get()
		return self.world
	end

	items38[1] = t5694
	items38[2] = t5695
	items38[3] = t5696
	items38[4] = t5697
	items38[5] = t5698
	items38[6] = t5699
	items38[7] = t5700
	items38[8] = t5701
	items38[9] = t5702
	t5688.FIELD_IDS = {}
	for _, t5703 in ipairs(items38) do
		t5688.FIELD_IDS[#t5688.FIELD_IDS + 1] = t5703.id
	end

	local function f2115()
		local None2 = Configuration.expectOptionValue("GankPingTarget")
		if not None2 then
			None2 = "None"
		end
		if None2 == "@everyone" then
			return "@everyone"
		end
		if None2 == "@here" then
			return "@here"
		end
		if None2 == "Specific Role" then
			local gsub17 = Configuration.expectOptionValue("GankPingRoleId")
			if type(gsub17) == "string" then
				gsub17 = gsub17:gsub("%s+", "")
			end
			if gsub17 and 0 < #gsub17 then
				return "<@&" .. gsub17 .. ">"
			end
		end
		return ""
	end

	local v5905 = ""

	local function f2116()
		local t5704 = {}
		local t5705 = {}
		if Configuration.expectToggleValue("GankPingTeamWebhook") and type(v5905) == "string" and v5905:match("^https?://") then
			t5704[#t5704 + 1] = v5905
			t5705[v5905] = true
		end
		local items39 = Configuration.expectOptionValue("GankWebhookSendTo")
		if type(items39) == "table" then
			for v5906, v5907 in pairs(items39) do
				if v5907 then
					local v5908 = t5688.savedWebhooks[v5906]
					if v5908 and not t5705[v5908] then
						t5704[#t5704 + 1] = v5908
						t5705[v5908] = true
					end
				end
			end
		end
		return t5704
	end

	local function f2117(p1769, p1770)
		local t5706 = Configuration.expectOptionValue("GankPingFields")
		local v5909
		v5909 = not (type(t5706) == "table")
		if not v5909 then
			v5909 = next(t5706) == nil
		end
		local t5707 = {}
		local v5910, v5911, f2118
		f2118, v5911, v5910 = ipairs(items38)
		local v5912
		while true do
			local t5708
			v5910, t5708 = f2118(v5911, v5910)
			if v5910 == nil then
				break
			end
			local id6 = t5708.id
			if v5909 then
				v5912 = v5909
			else
				v5912 = t5706[id6]
			end
			if p1770 and id6 == "User ID" then
				v5912 = false
			end
			if v5912 then
				local t5709 = {
					name = t5708.label,
					value = "`" .. tostring(t5708.get(p1769)) .. "`",
					inline = t5708.inline
				}
				t5707[#t5707 + 1] = t5709
			end
		end
		return t5707
	end

	function t5688.send(...)
		local items40 = f2116()
		if #items40 == 0 then
			return (v5896.errorNotify("no webhooks selected — pick at least one in the dropdown or enable the global webhook"))
		end
		local LocalPlayer68 = players74.LocalPlayer
		if not LocalPlayer68 then
			return (v5896.errorNotify("no local player"))
		end
		local t5710 = {
			username = LocalPlayer68.Name,
			displayName = LocalPlayer68.DisplayName,
			slotName = f2113(),
			userId = tostring(LocalPlayer68.UserId),
			serverName = f2106(),
			region = f2110(),
			guildName = f2108(),
			areaName = f2112(),
			world = f2102(),
			jobId = tostring(game.JobId)
		}
		local v5913 = f2117(t5710, (Configuration.expectToggleValue("GankPingHideUserID")))
		local httpService11 = game:GetService("HttpService")
		local JSONEncode5 = httpService11.JSONEncode
		local t5711 = { username = "LX Gank Alert", content = f2115() }
		local v5914 = table.create(1)
		local t5712 = { title = "Gank Ping", color = 16724787, fields = v5913 }
		local t5713 = { text = "LX" }
		t5712.footer = t5713
		t5712.timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
		v5914[1] = t5712
		t5711.embeds = v5914
		local f2119, JSONEncode6 = pcall(JSONEncode5, httpService11, t5711)
		if not f2119 then
			return (v5896.errorNotify("failed to encode gank alert payload"))
		end
		local v5915 = syn
		if v5915 then
			v5915 = syn.request
		end
		if not v5915 then
			v5915 = http
			if v5915 then
				v5915 = http.request
			end
		end
		if not v5915 then
			v5915 = request
		end
		if not v5915 then
			v5915 = http_request
		end
		if not v5915 then
			return (v5896.errorNotify("no HTTP function available"))
		end
		local v5916 = 0
		local v5917 = 0
		for _, v5918 in ipairs(items40) do
			local v5919 = v5915
			local v5920 = v5918
			local t5714 = { Url = v5920, Method = "POST" }
			local t5715 = { ["Content-Type"] = "application/json" }
			t5714.Headers = t5715
			t5714.Body = JSONEncode6
			local f2120, v5921 = pcall(v5919, t5714)
			local v5922 = nil
			if type(v5921) == "table" then
				v5922 = v5921.StatusCode
				if not v5922 then
					v5922 = v5921.status_code
				end
				if v5921.Success == false or v5921.success == false then
					f2120 = false
				end
			end
			if v5922 ~= nil then
				f2120 = f2120 and type(v5922) == "number" and 200 <= v5922 and v5922 < 300
			end
			if f2120 and v5921 ~= false then
				v5916 = v5916 + 1
			else
				v5917 = v5917 + 1
			end
		end
		if 0 < v5916 and v5917 == 0 then
			v5896.successNotify("gank alert sent to %d webhook(s)", v5916)
		elseif 0 < v5916 then
			v5896.warnNotify(
				"gank alert sent to %d/%d webhooks (%d failed)",
				v5916,
				v5916 + v5917,
				v5917
			)
		else
			v5896.errorNotify("gank alert FAILED — all %d webhooks errored", v5917)
		end
	end

	return t5688
