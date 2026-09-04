	local t727 = {}
	local players5 = game:GetService("Players")
	local replicatedStorage2 = game:GetService("ReplicatedStorage")

	function t727.near(p249, p250)
		local Character5 = players5.LocalPlayer.Character
		if not Character5 then
			return false
		end
		local humanoidRootPart2 = Character5:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart2 then
			return false
		end
		local v980
		v980 = (p249 - humanoidRootPart2.Position).Magnitude <= p250
		return v980
	end

	function t727.wshrine()
		local thrown = workspace:FindFirstChild("Thrown")
		local hallowtideWaves = workspace:FindFirstChild("HallowtideWaves")
		local hallowtideShrine = nil
		while not hallowtideShrine do
			hallowtideShrine = hallowtideWaves:FindFirstChild("HallowtideShrine")
			if not hallowtideShrine then
				hallowtideShrine = thrown:FindFirstChild("HallowtideShrine")
			end
			task.wait()
		end
		return hallowtideShrine
	end

	function t727.enear(p251, p252)
		local live2 = workspace:FindFirstChild("Live")
		if not live2 then
			return nil
		end
		local _ = next
		local v981, v982
		v982, v981 = live2:GetChildren()
		while true do
			local v983
			v981, v983 = next(v982, v981)
			if v981 == nil then
				break
			end
			if not (v983 == players5.LocalPlayer.Character or players5:GetPlayerFromCharacter(v983)) then
				local humanoidRootPart3 = v983:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart3 and
					not (p252 < (p251 - humanoidRootPart3.Position).Magnitude) then
					return v983
				end
			end
		end
		return nil
	end

	function t727.pnear(p253, p254)
		local _ = next
		local v984, v985
		v985, v984 = players5:GetPlayers()
		while true do
			local t728
			v984, t728 = next(v985, v984)
			if v984 == nil then
				break
			end
			if t728 ~= players5.LocalPlayer then
				local Character6 = t728.Character
				if Character6 then
					local humanoidRootPart4 = Character6:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart4 and
						not (p254 < (p253 - humanoidRootPart4.Position).Magnitude) then
						return t728
					end
				end
			end
		end
		return nil
	end

	function t727.entity(p255)
		local live3 = workspace:FindFirstChild("Live")
		if not live3 then
			return nil
		end
		local _ = next
		local v986, v987
		v987, v986 = live3:GetChildren()
		while true do
			local t729
			v986, t729 = next(v987, v986)
			if v986 == nil then
				break
			end
			if t729.Name:match(p255) then
				return t729
			end
		end
	end

	function t727.cdlocked(p256)
		local effectReplicator2 = replicatedStorage2:FindFirstChild("EffectReplicator")
		if not effectReplicator2 then
			return nil
		end
		local t730 = p248(effectReplicator2)
		if not t730 then
			return nil
		end
		local _ = next
		local Effects = t730.Effects
		local v988 = nil
		while true do
			local t731
			v988, t731 = next(Effects, v988)
			if v988 == nil then
				break
			end
			if t731.Value == p256 then
				return true
			end
		end
		return false
	end

	function t727.ncdm(p257)
		local effectReplicator3 = replicatedStorage2:FindFirstChild("EffectReplicator")
		if not effectReplicator3 then
			return nil
		end
		if not p248(effectReplicator3) then
			return nil
		end
		local backpack3 = players5.LocalPlayer:FindFirstChild("Backpack")
		if not backpack3 then
			return nil
		end
		local _ = next
		local v989, v990
		v990, v989 = backpack3:GetChildren()
		while true do
			local t732
			v989, t732 = next(v990, v989)
			if v989 == nil then
				break
			end
			if t732:IsA("Tool") and
				(t732.Name:match("Mantra:") and not t732.Name:match("Recalled")) and
				not (p257 and not t732.Name:match(p257) or t727.cdlocked(t732)) then
				return t732
			end
		end
	end

	function t727.sprompts()
		local playerGui = players5.LocalPlayer:FindFirstChild("PlayerGui")
		if not playerGui then
			return {}
		end
		local simplePrompt = playerGui:FindFirstChild("SimplePrompt")
		if not simplePrompt then
			return {}
		end
		local prompts = simplePrompt:FindFirstChild("Prompts")
		if not prompts then
			return {}
		end
		local t733 = {}
		local _ = next
		local v991, v992
		v992, v991 = prompts:GetChildren()
		while true do
			local t734
			v991, t734 = next(v992, v991)
			if v991 == nil then
				break
			end
			if t734:IsA("TextLabel") then
				t733[#t733 + 1] = t734.Text
			end
		end
		return t733
	end

	function t727.marker(p258)
		local markerWorkspace = replicatedStorage2:FindFirstChild("MarkerWorkspace")
		if not markerWorkspace then
			return nil
		end
		local areaMarkers = markerWorkspace:WaitForChild("AreaMarkers")
		if not areaMarkers then
			return nil
		end
		local v993, v994
		local _ = next
		local v995, v996
		v996, v995 = areaMarkers:GetDescendants()
		while true do
			local t735
			v995, t735 = next(v996, v995)
			if v995 == nil then
				break
			end
			if t735:IsA("Part") then
				local Magnitude2 = (p258 - t735.Position).Magnitude
				if not (v994 and v994 <= Magnitude2) then
					v993 = t735
					v994 = Magnitude2
				end
			end
		end
		return v993
	end

	function t727.etool(p259)
		local Character7 = players5.LocalPlayer.Character
		if not Character7 then
			return nil
		end
		local _ = next
		local v997, v998
		v998, v997 = Character7:GetChildren()
		while true do
			local t736
			v997, t736 = next(v998, v997)
			if v997 == nil then
				break
			end
			if t736:IsA("Tool") and t736.Name:match(p259) then
				return t736
			end
		end
		return nil
	end

	function t727.weweapon(p260)
		local v999 = t727.tools(p260, false)
		local _ = next
		local v1000 = nil
		while true do
			local v1001
			v1000, v1001 = next(v999, v1000)
			if v1000 == nil then
				break
			end
			local GetAttribute7 = v1001:GetAttribute("RichStats")
			if GetAttribute7 and not GetAttribute7:match("Enchant") then
				return v1001
			end
		end
	end

	function t727.tool(p261, p262)
		return t727.tools(p261, p262)[1]
	end

	function t727.tools(p263, p264)
		local backpack4 = players5.LocalPlayer:FindFirstChild("Backpack")
		if not backpack4 then
			return {}
		end
		local t737 = {}
		local _ = next
		local v1002, v1003
		v1003, v1002 = backpack4:GetChildren()
		while true do
			local t738
			v1002, t738 = next(v1003, v1002)
			if v1002 == nil then
				break
			end
			if t738:IsA("Tool") and not (p264 and t738.Name ~= p263) and t738.Name:match(p263) then
				t737[#t737 + 1] = t738
			end
		end
		return t737
	end

	function t727.chest(p265, p266)
		local thrown2 = workspace:FindFirstChild("Thrown")
		if not thrown2 then
			return nil
		end
		local v1004, v1005
		local _ = next
		local v1006, v1007
		v1007, v1006 = thrown2:GetChildren()
		while true do
			local v1008
			v1006, v1008 = next(v1007, v1006)
			if v1006 == nil then
				break
			end
			if v1008:IsA("Model") then
				local Magnitude3 = (p265 - v1008:GetPivot().Position).Magnitude
				if not (p266 and p266 < Magnitude3 or v1005 and v1005 <= Magnitude3) then
					v1004 = v1008
					v1005 = Magnitude3
				end
			end
		end
		return v1004
	end

	function t727.sdparts(p267, p268, p269)
		local condition79 = players5.LocalPlayer.Character
		if condition79 then
			condition79 = condition79:FindFirstChild("HumanoidRootPart")
		end
		if not condition79 then
			return
		end
		local t739 = {}
		local t740 = {}
		local _ = next
		local v1009, v1010
		v1010, v1009 = p267:GetChildren()
		while true do
			local t741
			v1009, t741 = next(v1010, v1009)
			if v1009 == nil then
				break
			end
			if t741:IsA("BasePart") and p268(t741) then
				local Magnitude4 = (t741.Position - p267.Position).Magnitude
				if not (p269 < Magnitude4) then
					t739[#t739 + 1] = t741
					t740[t741] = Magnitude4
				end
			end
		end

		local function f403(key49, key50)
			local v1011
			v1011 = t740[key49] < t740[key50]
			return v1011
		end

		table.sort(t739, f403)
		return t739
	end

	function t727.gpir(p270)
		if not workspace:FindFirstChild("Live") then
			return
		end
		local condition80 = players5.LocalPlayer.Character
		if condition80 then
			condition80 = condition80:FindFirstChild("HumanoidRootPart")
		end
		if not condition80 then
			return
		end
		local stack8 = {}
		local t742 = {}
		local _ = next
		local v1012, v1013
		v1013, v1012 = players5:GetPlayers()
		while true do
			local t743
			v1012, t743 = next(v1013, v1012)
			if v1012 == nil then
				break
			end
			if t743 ~= players5.LocalPlayer then
				local Character8 = t743.Character
				if Character8 then
					local humanoidRootPart5 = Character8:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart5 then
						local Magnitude5 = (humanoidRootPart5.Position - condition80.Position).Magnitude
						if not (p270 < Magnitude5) then
							table.insert(stack8, t743)
							t742[t743] = Magnitude5
						end
					end
				end
			end
		end

		local function f404(key51, key52)
			local v1014
			v1014 = t742[key51] < t742[key52]
			return v1014
		end

		table.sort(stack8, f404)
		return stack8
	end

	function t727.geir(p271, p272)
		local live4 = workspace:FindFirstChild("Live")
		if not live4 then
			return
		end
		local Character9 = players5.LocalPlayer.Character
		local humanoidRootPart6
		if Character9 then
			humanoidRootPart6 = Character9:FindFirstChild("HumanoidRootPart")
		else
			humanoidRootPart6 = Character9
		end
		if not humanoidRootPart6 then
			return
		end
		local stack9 = {}
		local t744 = {}
		local _ = next
		local v1015, v1016
		v1016, v1015 = live4:GetChildren()
		while true do
			local v1017
			v1015, v1017 = next(v1016, v1015)
			if v1015 == nil then
				break
			end
			if v1017 ~= Character9 then
				local humanoidRootPart7 = v1017:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart7 then
					local Magnitude6 = (humanoidRootPart7.Position - humanoidRootPart6.Position).Magnitude
					if not (p271 < Magnitude6) then
						table.insert(stack9, v1017)
						t744[v1017] = Magnitude6
					end
				end
			end
		end

		local function f405(key53, key54)
			local v1018
			v1018 = t744[key53] < t744[key54]
			return v1018
		end

		table.sort(stack9, f405)
		if not p272 then
			return stack9
		end
		local stack10 = {}
		local _ = next
		local v1019 = nil
		while true do
			local v1020
			v1019, v1020 = next(stack9, v1019)
			if v1019 == nil then
				break
			end
			if not players5:GetPlayerFromCharacter(v1020) then
				table.insert(stack10, v1020)
			end
		end
		return stack10
	end

	return t727
