	local t756 = {
		scanQueue = {},
		scanDataCache = {},
		friendCache = {},
		waitingForLoad = {},
		readyList = {},
		scanning = false
	}
	local t757 = p281("Utility/CoreGuiManager")
	local Signal = p281("Utility/Signal")
	local Maid = p281("Utility/Maid")
	local v1085 = p281("Utility/Logger")
	local Configuration = p281("Utility/Configuration")
	local players7 = game:GetService("Players")
	local httpService3 = game:GetService("HttpService")
	local collectionService = game:GetService("CollectionService")
	local runService4 = game:GetService("RunService")
	local Sound = "Sound"
	local v1087 = t757.imark(Instance.new(Sound))
	local v1088 = Maid.new()
	Sound = nil
	local v1089 = os.clock()
	local v1090 = os.clock()

	local function f437()
		local condition93 = Configuration.expectToggleValue("InfoSpoofing")
		if condition93 then
			condition93 = Configuration.expectToggleValue("SpoofOtherPlayers")
		end
		if condition93 then
			condition93 = "[REDACTED]"
		end
		return condition93
	end

	local function f438(p282, p283)
		local _ = next
		local v1091 = nil
		while true do
			local v1092
			v1091, v1092 = next(p282, v1091)
			if v1091 == nil then
				break
			end
			if p283:match(v1092) then
				return v1092
			end
		end
		return nil
	end

	local function f439(p284)
		local condition94 = syn and syn.request or http_request
		if not condition94 then
			condition94 = request
		end
		if not condition94 then
			condition94 = http
			if condition94 then
				condition94 = http.request
			end
		end
		while condition94 do
			local v1093, condition95
			condition95, v1093 = pcall(condition94, p284)
			if condition95 then
				return v1093
			end
			tostring(v1093)
			condition94 = http
			if condition94 then
				condition94 = http.request
			end
		end
		return nil, "executor exposes no request() function"
	end

	local function f440(p285)
		if Sound and os.clock() - Sound <= 30 then
			return false, "On rate-limit cooldown."
		end
		local t759 = { Url = p285, Method = "GET" }
		local t760 = { ["Content-Type"] = "application/json" }
		t759.Headers = t760
		local v1094, t761
		t761, v1094 = f439(t759)
		if not t761 then
			if not v1094 then
				v1094 = "request returned nil"
			end
			return false, v1094
		end
		while t761.StatusCode ~= 429 do
			if t761.Success then
				if not (t761.Body and t761.Body ~= "") then
					return false, "empty response body"
				end
				local v1095, condition96
				condition96, v1095 = pcall(httpService3.JSONDecode, httpService3, t761.Body)
				if condition96 then
					return true, v1095
				end
				return false, "json decode failed"
			end
			local _ = string.format
			local StatusCode = t761.StatusCode
			if not StatusCode then
				StatusCode = -1
			end
			string.format("status code %i", StatusCode)
		end
		v1085.longNotify("Player scanning is being rate-limited and results will be delayed.")
		v1085.longNotify("Please stay in the server with caution.")
		Sound = os.clock()
		return false, "Rate-limited."
	end

	local t762 = {}

	local function f441()
		local _ = next
		local v1096, v1097
		v1097, v1096 = players7:GetPlayers()
		while true do
			local v1098
			v1096, v1098 = next(v1097, v1096)
			if v1096 == nil then
				break
			end
			if Configuration.expectToggleValue("NotifyItems") and v1098 ~= players7.LocalPlayer then
				local backpack5 = v1098:FindFirstChild("Backpack")
				if backpack5 then
					local condition97 = Options.NotifyItemsList
					if condition97 then
						condition97 = Options.NotifyItemsList.Values
					end
					if condition97 then
						local _ = next
						local v1099, v1100
						v1100, v1099 = backpack5:GetChildren()
						while true do
							local key55
							v1099, key55 = next(v1100, v1099)
							if v1099 == nil then
								break
							end
							if not t762[key55] then
								local GetAttribute8 = key55:GetAttribute("ItemName")
								if typeof(GetAttribute8) == "string" and GetAttribute8 ~= "" then
									local condition98 = f438(condition97, GetAttribute8)
									if condition98 then
										t762[key55] = condition98
										v1085.longNotify(
											"%s has item '%s' in their inventory.",
											f437(v1098),
											GetAttribute8
										)
									end
								end
							end
						end
						local _ = next
						local v1101 = t762
						local v1102 = nil
						while true do
							local v1103
							v1102, v1103 = next(v1101, v1102)
							if v1102 == nil then
								break
							end
							if not table.find(condition97, v1103) then
								t762[v1102] = nil
							end
						end
					end
				end
			end
		end
		v1089 = os.clock()
	end

	local function f442(...)
		local LocalPlayer11 = players7.LocalPlayer
		if not LocalPlayer11 then
			return
		end
		local _ = next
		local scanQueue = t756.scanQueue
		local key56, condition99, f443, v1104
		while true do
			local _continue21 = false
			local _
			key56, _ = next(scanQueue, key56)
			if key56 == nil then
				break
			end
			condition99 = t756.scanDataCache[key56]
			if not condition99 then
				condition99 = nil
				f443 = nil
				local v1105 = key56

				local function f444()
					local v1106, v1107
					v1107, v1106 = t756.getStaffRank(v1105)
					condition99 = v1107
					f443 = v1106
				end

				local v1108, v1109
				v1109, v1108 = pcall(f444)
				if v1109 then
					if condition99 then
						if Configuration.expectToggleValue("NotifyMod") and f443 then
							v1085.mnnotify(
								"%s is a staff member with the rank '%s' in group.",
								f437(key56),
								f443
							)
							if Configuration.expectToggleValue("NotifyModSound") then
								v1087.SoundId = "rbxassetid://6045346303"
								v1087.PlaybackSpeed = 1
								local v1110 = Configuration.expectToggleValue("NotifyModSoundVolume")
								if not v1110 then
									v1110 = 10
								end
								v1087.Volume = v1110
								v1087:Play()
							end
						end
						local scanDataCache = t756.scanDataCache
						local t763 = { staffRank = f443 }
						scanDataCache[key56] = t763
					else
						_continue21 = true
					end
				else
					v1085.warn(
						"Scan player %s ran into error '%s' while getting staff rank.",
						key56.Name,
						tostring(v1108)
					)
					v1085.mnnotify("Failed to scan player %s for moderator status.", f437(key56))
					t756.scanQueue[key56] = nil
					_continue21 = true
				end
			end
			if _continue21 then
				continue
			end
			f443 = key56
			condition99 = key56.FindFirstChild(f443, "Backpack")
			if not condition99 then
				return
			end
			f443 = collectionService:HasTag(condition99, "Loaded")
			if f443 then
				f443 = #condition99:GetChildren()
				if not (f443 < 1) then
					t756.scanQueue[key56] = nil
					f443 = t756.friendCache
					v1104 = LocalPlayer11:GetFriendStatus(key56) == Enum.FriendStatus.Friend
					f443[key56] = v1104
					f443 = v1085.warn
					f443("Player scanning finished scanning %s in queue.", f437(key56))
					_continue21 = true
				end
			end
			if _continue21 then
				continue
			end
			f443 = t756.waitingForLoad[key56]
			if not f443 then
				f443 = v1085.warn
				f443("Player scanning is waiting for %s to load in the game.", f437(key56))
			end
			t756.waitingForLoad[key56] = true
		end
	end

	function t756.hasModerators()
		local _ = next
		local scanDataCache2 = t756.scanDataCache
		local v1111 = nil
		while true do
			local t764
			v1111, t764 = next(scanDataCache2, v1111)
			if v1111 == nil then
				break
			end
			if t764.staffRank then
				return true
			end
		end
		return false
	end

	function t756.isAlly(key57)
		local GetAttribute9 = players7.LocalPlayer:GetAttribute("Guild")
		local UsernameList2 = Options.UsernameList
		local v1112, v1113
		if UsernameList2 then
			if key57 then
				v1113 = table.find(UsernameList2.Values, key57.DisplayName)
			else
				v1113 = key57
			end
			if key57 then
				v1112 = table.find(UsernameList2.Values, key57.Name)
			else
				v1112 = key57
			end
			if v1113 or v1112 then
				return true
			end
		end
		local v1114 = t756.friendCache[key57]
		if not v1114 then
			if GetAttribute9 then
				v1114 = 1 <= #GetAttribute9
			else
				v1114 = GetAttribute9
			end
			if v1114 then
				v1114 = key57:GetAttribute("Guild") == GetAttribute9
			end
		end
		return v1114
	end

	function t756.getStaffRank(p286)
		local v1115, v1116
		v1116, v1115 = pcall(p286.GetRankInGroup, p286, 5212858)  -- FIX: decompiler lost the pcall callee
		local v1117
		if v1116 and type(v1115) == "number" and 0 < v1115 then
			local v1118, v1119
			v1119, v1118 = pcall(p286.GetRoleInGroup, p286, 5212858)
			local warn2 = v1085.warn
			local Name = p286.Name
			local _ = tostring
			if v1119 then
				v1117 = v1118
			else
				v1117 = v1119
			end
			if not v1117 then
				v1117 = "?"
			end
			warn2("[PS] %s GetRankInGroup→rank=%d role=%s", Name, v1115, tostring(v1117))
			if v1119 then
				v1119 = type(v1118) == "string"
			end
			v1119 = v1119 and v1118 or string.format("Rank %d", v1115)
			return true, v1119
		end
		local t765, v1120
		v1120, t765 = f440(("https://groups.roblox.com/v2/users/%i/groups/roles?includeLocked=true"):format(p286.UserId))
		if not v1120 then
			v1085.warn("[PS] %s HTTP failed: %s", p286.Name, tostring(t765))
			return false, t765
		end
		if not (t765 and t765.data) then
			v1085.warn("[PS] %s HTTP returned no data field", p286.Name)
			return false, "response data missing"
		end
		local _ = next
		local data = t765.data
		local v1121 = nil
		while true do
			local t766
			v1121, t766 = next(data, v1121)
			if v1121 == nil then
				break
			end
			if t766.group and t766.group.id == 5212858 and
				(t766.role and not (t766.role.rank <= 0)) then
				v1085.warn("[PS] %s HTTP found Monad role: %s", p286.Name, t766.role.name)
				return true, t766.role.name
			end
		end
		v1085.warn("[PS] %s scan complete — not in Monad group via either API", p286.Name)
		return true, nil
	end

	function t756.update()
		if 5 <= os.clock() - v1089 then
			f441()
		end
		if os.clock() - v1090 <= 1 then
			return
		end
		v1090 = os.clock()
		if t756.scanning then
			return
		end
		t756.scanning = true
		local v1122, v1123
		v1123, v1122 = pcall(f442)
		t756.scanning = false
		if v1123 then
			return
		end
		v1085.warn("runPlayerScans threw: %s", tostring(v1122))
	end

	function t756.friend(p287, p288)
		local friendCache = t756.friendCache
		local v1124
		v1124 = p288 == Enum.FriendStatus.Friend
		friendCache[p287] = v1124
	end

	function t756.onPlayerAdded(p289)
		if p289 == players7.LocalPlayer then
			return
		end
		t756.scanQueue[p289] = true
	end

	function t756.onPlayerRemoving(p290)
		t756.scanQueue[p290] = nil
		t756.scanDataCache[p290] = nil
		t756.friendCache[p290] = nil
		t756.waitingForLoad[p290] = nil
	end

	function t756.init()
		local v1125 = Signal.new(players7.PlayerAdded)
		local v1126 = Signal.new(players7.PlayerRemoving)
		local v1127 = Signal.new(runService4.RenderStepped)
		v1088:add(Signal.new(players7.LocalPlayer.FriendStatusChanged):connect(
			"PlayerScanning_OnFriendStatusChanged",
			t756.friend
		))
		v1088:add(v1127:connect("PlayerScanning_Update", t756.update))
		v1088:add(v1125:connect("PlayerScanning_OnPlayerAdded", t756.onPlayerAdded))
		v1088:add(v1126:connect("PlayerScanning_OnPlayerRemoving", t756.onPlayerRemoving))
		local _ = next
		local v1128, v1129
		v1129, v1128 = players7:GetPlayers()
		while true do
			local v1130
			v1128, v1130 = next(v1129, v1128)
			if v1128 == nil then
				break
			end
			t756.onPlayerAdded(v1130)
		end
	end

	function t756.detach()
		v1088:clean()
	end

	return t756
