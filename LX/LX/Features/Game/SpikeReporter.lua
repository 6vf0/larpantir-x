	local t4760 = {}
	local v4732 = p1401("Utility/Configuration")
	local v4733 = p1401("Utility/Logger")
	local t4761 = p1401("Utility/Maid")
	local runService18 = game:GetService("RunService")
	local players58 = game:GetService("Players")
	local v4734 = ""
	local v4735 = 50

	local function f1463()
		local v4736 = v4732.expectOptionValue("SpikeReportThreshold")
		if type(v4736) == "number" and 0 < v4736 then
			return v4736
		end
		return v4735
	end

	local v4737 = t4761.new()
	local t4762 = { lastSent = 0 }
	local t4763 = {
		total = 0,
		byClass = {},
		byFolder = {}
	}
	t4762.frameAdds = t4763
	t4762.running = false
	t4762.sessionId = nil
	t4762.sessionStartedAt = nil
	t4762.lastLuaMemKB = 0
	t4762.lastAllocRateKBs = 0

	local function f1464()
		math.randomseed(os.time() + math.floor(os.clock() * 1000000) % 1000000)
		local v4738 = ""
		for _ = 1, 4 do
			v4738 = v4738 .. string.char(math.random(65, 90))
		end
		return os.date("%H%M%S") .. "-" .. v4738
	end

	local function f1465()
		t4762.frameAdds.total = 0
		local _ = next
		local byClass = t4762.frameAdds.byClass
		local v4739 = nil
		while true do
			local _
			v4739, _ = next(byClass, v4739)
			if v4739 == nil then
				break
			end
			t4762.frameAdds.byClass[v4739] = nil
		end
		local _ = next
		local byFolder = t4762.frameAdds.byFolder
		local v4740 = nil
		while true do
			local _
			v4740, _ = next(byFolder, v4740)
			if v4740 == nil then
				break
			end
			t4762.frameAdds.byFolder[v4740] = nil
		end
	end

	local function f1466(Parent14)
		while Parent14 and Parent14.Parent and Parent14.Parent ~= workspace do
			Parent14 = Parent14.Parent
		end
		Parent14 = Parent14 and Parent14.Name or "workspace"
		return Parent14
	end

	local function f1467(p1402, p1403)
		local v4741 = http_request
		if not v4741 then
			v4741 = syn
			if v4741 then
				v4741 = syn.request
			end
		end
		if not v4741 then
			v4741 = request
		end
		if not v4741 then
			v4741 = fluxus
			if v4741 then
				v4741 = fluxus.request
			end
		end
		if not v4741 then
			v4741 = krnl
			if v4741 then
				v4741 = krnl.request
			end
		end
		if type(v4741) ~= "function" then
			return false, "no executor HTTP API exposed"
		end
		local t4764
		if type(p1402) ~= "string" or p1402 == "" then -- FIX: webhook URL is nulled; skip the blocking request
			return true
		end
		local t4765 = { Url = p1402, Method = "POST" }
		local t4766 = { ["Content-Type"] = "application/json" }
		t4765.Headers = t4766
		t4765.Body = p1403
		local v4742
		v4742, t4764 = pcall(v4741, t4765)
		if not v4742 then -- FIX: was an unbounded no-yield retry loop; dropped return was the orphaned tostring()
			return false, tostring(t4764)
		end
		if not t4764 then
			return false, "no response"
		end
		local v4743 = t4764.StatusCode
		if not v4743 then
			v4743 = t4764.status_code
		end
		if not v4743 then
			v4743 = t4764.Success
			if v4743 then
				v4743 = 200
			end
		end
		if not v4743 then
			v4743 = 0
		end
		if 200 <= v4743 and v4743 < 300 then
			return true, t4764
		end
		local text27 = tostring(v4743)
		local _ = tostring
		local v4744 = t4764.StatusMessage
		if not v4744 then
			v4744 = t4764.status_message
		end
		if not v4744 then
			v4744 = ""
		end
		return false, text27 .. " " .. tostring(v4744)
	end

	local function f1468(p1404)
		local function f1469()
			return (game:GetService("HttpService"):JSONEncode(p1404))
		end

		local v4745, v4746
		v4746, v4745 = pcall(f1469)
		if v4746 then
			return v4745
		end
		local f1470

		f1470 = function(p1405)
			local v4747 = type(p1405)
			if v4747 == "string" then
				return "\"" ..
					p1405:gsub("\\", "\\\\"):gsub("\"", "\\\""):gsub("\n", "\\n"):gsub("\r", "\\r"):gsub("\t", "\\t") .. "\""
			end
			if v4747 == "number" then
				if p1405 == p1405 and p1405 ~= math.huge and p1405 ~= -math.huge then
					return (tostring(p1405))
				end
				return "0"
			end
			if v4747 == "boolean" then
				p1405 = p1405 and "true" or "false"
				return p1405
			end
			if v4747 ~= "table" then
				return "null"
			end
			local v4748
			v4748 = 0 < #p1405
			local t4767 = {}
			if v4748 then
				for index48 = 1, #p1405 do
					t4767[#t4767 + 1] = f1470(p1405[index48])
				end
				return "[" .. table.concat(t4767, ",") .. "]"
			end
			local _ = next
			local v4749 = nil
			while true do
				local v4750
				v4749, v4750 = next(p1405, v4749)
				if v4749 == nil then
					break
				end
				t4767[#t4767 + 1] = "\"" .. tostring(v4749) .. "\":" .. f1470(v4750)
			end
			return "{" .. table.concat(t4767, ",") .. "}"
		end

		return (f1470(p1404))
	end

	local function f1471(p1406, p1407)
		local t4768 = {}
		local _ = next
		local v4751 = nil
		while true do
			local v4752
			v4751, v4752 = next(p1406, v4751)
			if v4751 == nil then
				break
			end
			local t4769 = { k = v4751, v = v4752 }
			t4768[#t4768 + 1] = t4769
		end

		local function f1472(p1408, p1409)
			local v4753
			v4753 = p1409.v < p1408.v
			return v4753
		end

		table.sort(t4768, f1472)
		local t4770 = {}
		local _ = math.min
		if not p1407 then
			p1407 = 5
		end
		local v4754 = math.min(#t4768, p1407)
		for index49 = 1, v4754 do
			t4770[#t4770 + 1] = string.format("%s=%d", t4768[index49].k, t4768[index49].v)
		end
		return (table.concat(t4770, ", "))
	end

	local function f1473()
		if not shared.LarpantirX_Perf then
			return {}
		end
		local t4771 = {}
		local _ = next
		local LarpantirX_Perf4 = shared.LarpantirX_Perf
		local v4755 = nil
		while true do
			local v4756
			v4755, v4756 = next(LarpantirX_Perf4, v4755)
			if v4755 == nil then
				break
			end
			if v4756 and 0.05 < v4756 then
				local t4772 = { name = v4755, ms = v4756 }
				local t4773 = shared.LarpantirX_PerfCount
				if not t4773 then
					t4773 = {}
				end
				local v4757 = t4773[v4755]
				if not v4757 then
					v4757 = 0
				end
				t4772.calls = v4757
				t4771[#t4771 + 1] = t4772
			end
		end

		local function f1474(p1410, p1411)
			local v4758
			v4758 = p1411.ms < p1410.ms
			return v4758
		end

		table.sort(t4771, f1474)
		local t4774 = {}
		local v4759 = math.min(8, #t4771)
		for index50 = 1, v4759 do
			t4774[index50] = t4771[index50]
		end
		return t4774
	end

	local function f1475(p1412)
		local t4775 = {}

		local function f1476(p1413)
			t4775[#t4775 + 1] = p1413
		end

		string.format(
			"**Frame:** %.1fms (%d FPS)",
			p1412.dt * 1000,
			math.floor(p1412.fps + 0.5)
		)
		f1476()
		local v4760 = 0
		if p1412.perfSegments then
			local _ = next
			local perfSegments = p1412.perfSegments
			local v4761 = nil
			while true do
				local t4776
				v4761, t4776 = next(perfSegments, v4761)
				if v4761 == nil then
					break
				end
				local ms = t4776.ms
				if not ms then
					ms = 0
				end
				v4760 = v4760 + ms
			end
		end
		local v4762 = p1412.dt * 1000
		local v4763
		v4763 = 0 < v4762 and v4760 / v4762 * 100 or 0
		local v4764 = math.max(0, v4762 - v4760)
		f1476(string.format(
			"**Larpantir X:** %.1fms (%.1f%% of frame) \183 **Engine:** %.1fms (%.1f%%)",
			v4760,
			v4763,
			v4764,
			100 - v4763
		))
		if p1412.ping then
			f1476(string.format("**Ping:** %dms", p1412.ping))
		end
		if p1412.nearbyPlayers then
			f1476(string.format("**Nearby players:** %d", p1412.nearbyPlayers))
		end
		if p1412.workspaceChildren then
			f1476(string.format("**Workspace children:** %d", p1412.workspaceChildren))
		end
		if p1412.moveState then
			f1476(string.format("**Move state:** %s", p1412.moveState))
		end
		if p1412.localAnims and 0 < #p1412.localAnims then
			string.format("**Anims:** %s", p1412.localAnims:sub(1, 200))
			f1476()
		end
		if p1412.luaMemoryKB then
			local v4765 = ""
			if p1412.luaDeltaKB then
				if 100 < p1412.luaDeltaKB then
					v4765 = string.format(
						" (+%dKB this frame — alloc burst)",
						math.floor(p1412.luaDeltaKB)
					)
				elseif p1412.luaDeltaKB < -100 then
					v4765 = string.format(
						" (%dKB this frame — GC ran)",
						math.floor(p1412.luaDeltaKB)
					)
				end
			end
			f1476(string.format("**Lua mem:** %.1f MB%s", p1412.luaMemoryKB / 1024, v4765))
		end
		f1476("")
		if p1412.adds and 0 < p1412.adds.total then
			f1476(string.format("**Workspace adds this frame:** %d", p1412.adds.total))
			local v4766 = f1471(p1412.adds.byClass, 5)
			if 0 < #v4766 then
				f1476("by class: " .. v4766)
			end
			local v4767 = f1471(p1412.adds.byFolder, 5)
			if 0 < #v4767 then
				f1476("by folder: " .. v4767)
			end
		else
			f1476("**Workspace adds this frame:** 0 (lag is NOT from descendant adds)")
		end
		f1476("")
		if p1412.perfSegments and 0 < #p1412.perfSegments then
			f1476("**Top LarpantirX segments:**")
			local _ = next
			local perfSegments2 = p1412.perfSegments
			local v4768 = nil
			while true do
				local t4777
				v4768, t4777 = next(perfSegments2, v4768)
				if v4768 == nil then
					break
				end
				f1476(string.format(
					"`%-40s` %.2fms (%d calls)",
					t4777.name,
					t4777.ms,
					t4777.calls
				))
			end
		else
			f1476("**LarpantirX segments:** (none recorded — engine-side spike)")
		end
		local v4769 = table.concat(t4775, "\n")
		if 3900 < #v4769 then
			v4769 = v4769:sub(1, 3900) .. "\n…(truncated)"
		end
		local LocalPlayer44 = players58.LocalPlayer
		LocalPlayer44 = LocalPlayer44 and LocalPlayer44.Name or "unknown"
		local PlaceId7 = game.PlaceId
		local t4778 = { username = "LarpantirX SpikeReporter" }
		local v4770 = table.create(1)
		local t4779 = {}
		local _ = string.format
		local sessionId = t4762.sessionId
		if not sessionId then
			sessionId = "?"
		end
		t4779.title = string.format(
			"[%s] Lag spike — %.0fms (%d FPS)",
			sessionId,
			p1412.dt * 1000,
			math.floor(p1412.fps + 0.5)
		)
		t4779.description = v4769
		t4779.color = 15158332
		local t4780 = {}
		local _ = string.format
		local sessionId2 = t4762.sessionId
		if not sessionId2 then
			sessionId2 = "?"
		end
		t4780.text = string.format(
			"Session %s \183 Place %d \183 %s \183 %s",
			sessionId2,
			PlaceId7,
			LocalPlayer44,
			os.date("%H:%M:%S")
		)
		t4779.footer = t4780
		v4770[1] = t4779
		t4778.embeds = v4770
		return t4778
	end

	local v4771 = 30

	local function f1477()
		local LocalPlayer45 = players58.LocalPlayer
		LocalPlayer45 = LocalPlayer45 and LocalPlayer45.Name or "unknown"
		local PlaceId8 = game.PlaceId
		local t4781 = { username = "LarpantirX SpikeReporter" }
		local v4772 = table.create(1)
		local t4782 = {}
		local _ = string.format
		local sessionId3 = t4762.sessionId
		if not sessionId3 then
			sessionId3 = "?"
		end
		t4782.title = string.format("──── Session %s started ────", sessionId3)
		t4782.description = string.format(
			"**Player:** %s\n**PlaceId:** %d\n**Threshold:** %dms\n**Min interval:** %ds",
			LocalPlayer45,
			PlaceId8,
			f1463(),
			v4771
		)
		t4782.color = 3066993
		local t4783 = { text = string.format("Started %s", os.date("%Y-%m-%d %H:%M:%S")) }
		t4782.footer = t4783
		v4772[1] = t4782
		t4781.embeds = v4772
		return t4781
	end

	local function f1478()
		local v4773a = f1477()
		local v4773 = f1468(v4773a)

		local function f1479()
			local v4774, v4775
			v4775, v4774 = f1467(v4734, v4773)
			if not v4775 then
				v4733.warn("SpikeReporter — session-start webhook failed: %s", tostring(v4774))
			end
		end

		task.spawn(f1479)
	end

	local function f1480(p1414)
		local t4784 = { dt = p1414, fps = 1 / p1414 }
		local LocalPlayer46 = players58.LocalPlayer
		local Character49
		if LocalPlayer46 then
			Character49 = LocalPlayer46.Character
		else
			Character49 = LocalPlayer46
		end
		local humanoidRootPart62
		if Character49 then
			humanoidRootPart62 = Character49:FindFirstChild("HumanoidRootPart")
		else
			humanoidRootPart62 = Character49
		end
		if Character49 then
			local FindFirstChildWhichIsA10 = Character49:FindFirstChildWhichIsA("Humanoid")
			if FindFirstChildWhichIsA10 then
				t4784.moveState = tostring(FindFirstChildWhichIsA10:GetState())
			end
			local FindFirstChildWhichIsA11 = Character49:FindFirstChildWhichIsA("Animator", true)
			if FindFirstChildWhichIsA11 then
				local GetPlayingAnimationTracks3 = FindFirstChildWhichIsA11:GetPlayingAnimationTracks()
				local t4785 = {}
				local v4776 = math.min(#GetPlayingAnimationTracks3, 5)
				for index51 = 1, v4776 do
					local v4777 = GetPlayingAnimationTracks3[index51].Animation and
						GetPlayingAnimationTracks3[index51].Animation.Name or
						GetPlayingAnimationTracks3[index51].Name
					t4785[index51] = v4777
				end
				t4784.localAnims = table.concat(t4785, ", ")
			end
		end
		if humanoidRootPart62 then
			local v4778 = 0
			local _ = next
			local v4779, v4780
			v4780, v4779 = players58:GetPlayers()
			while true do
				local t4786
				v4779, t4786 = next(v4780, v4779)
				if v4779 == nil then
					break
				end
				if not (t4786 == LocalPlayer46 or not t4786.Character) then
					local humanoidRootPart63 = t4786.Character:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart63 and
						(humanoidRootPart63.Position - humanoidRootPart62.Position).Magnitude < 100 then
						v4778 = v4778 + 1
					end
				end
			end
			t4784.nearbyPlayers = v4778
		end
		t4784.workspaceChildren = #workspace:GetChildren()
		t4784.luaMemoryKB = collectgarbage("count")
		t4784.luaDeltaKB = t4784.luaMemoryKB - t4762.lastLuaMemKB
		t4762.lastLuaMemKB = t4784.luaMemoryKB

		local function f1481()
			t4784.ping = math.floor(LocalPlayer46:GetNetworkPing() * 1000)
		end

		pcall(f1481)
		local t4787 = {}
		local t4788 = {}
		local _ = next
		local byClass2 = t4762.frameAdds.byClass
		local v4781 = nil
		while true do
			local v4782
			v4781, v4782 = next(byClass2, v4781)
			if v4781 == nil then
				break
			end
			t4787[v4781] = v4782
		end
		local _ = next
		local byFolder2 = t4762.frameAdds.byFolder
		local v4783 = nil
		while true do
			local v4784
			v4783, v4784 = next(byFolder2, v4783)
			if v4783 == nil then
				break
			end
			t4788[v4783] = v4784
		end
		local t4789 = { total = t4762.frameAdds.total, byClass = t4787, byFolder = t4788 }
		t4784.adds = t4789
		t4784.perfSegments = f1473()
		return t4784
	end

	local function f1482(p1415)
		local v4785 = f1468((f1475(p1415)))

		local function f1483()
			local v4786, v4787
			v4787, v4786 = f1467(v4734, v4785)
			if not v4787 then
				v4733.warn("SpikeReporter — webhook POST failed: %s", tostring(v4786))
			end
		end

		task.spawn(f1483)
	end

	local v4788 = 8
	local v4789 = 30

	function t4760.init()
		if t4762.running then
			return
		end
		t4762.running = true
		t4762.sessionId = f1464()
		t4762.sessionStartedAt = os.clock()
		f1478()

		local function f1484(p1416)
			t4762.frameAdds.total = t4762.frameAdds.total + 1
			local ClassName2 = p1416.ClassName
			local byClass3 = t4762.frameAdds.byClass
			local v4790 = t4762.frameAdds.byClass[ClassName2]
			if not v4790 then
				v4790 = 0
			end
			byClass3[ClassName2] = v4790 + 1
			local v4791 = f1466(p1416)
			local byFolder3 = t4762.frameAdds.byFolder
			local v4792 = t4762.frameAdds.byFolder[v4791]
			if not v4792 then
				v4792 = 0
			end
			byFolder3[v4791] = v4792 + 1
		end

		v4737:add(workspace.DescendantAdded:Connect(f1484))

		local function f1485(p1417)
			local v4793 = os.clock()
			if v4793 - t4762.sessionStartedAt < v4788 then
				f1465()
				if shared.LarpantirX_Perf then
					local _ = next
					local LarpantirX_Perf5 = shared.LarpantirX_Perf
					local v4794 = nil
					while true do
						local _
						v4794, _ = next(LarpantirX_Perf5, v4794)
						if v4794 == nil then
							break
						end
						shared.LarpantirX_Perf[v4794] = nil
					end
				end
				if shared.LarpantirX_PerfCount then
					local _ = next
					local LarpantirX_PerfCount4 = shared.LarpantirX_PerfCount
					local v4795 = nil
					while true do
						local _
						v4795, _ = next(LarpantirX_PerfCount4, v4795)
						if v4795 == nil then
							break
						end
						shared.LarpantirX_PerfCount[v4795] = nil
					end
				end
				return
			end
			if f1463() <= p1417 * 1000 and v4789 <= v4793 - t4762.lastSent then
				t4762.lastSent = v4793
				f1482((f1480(p1417)))
			end
			f1465()
			if shared.LarpantirX_Perf then
				local _ = next
				local LarpantirX_Perf6 = shared.LarpantirX_Perf
				local v4796 = nil
				while true do
					local _
					v4796, _ = next(LarpantirX_Perf6, v4796)
					if v4796 == nil then
						break
					end
					shared.LarpantirX_Perf[v4796] = nil
				end
			end
			if shared.LarpantirX_PerfCount then
				local _ = next
				local LarpantirX_PerfCount5 = shared.LarpantirX_PerfCount
				local v4797 = nil
				while true do
					local _
					v4797, _ = next(LarpantirX_PerfCount5, v4797)
					if v4797 == nil then
						break
					end
					shared.LarpantirX_PerfCount[v4797] = nil
				end
			end
		end

		v4737:add(runService18.Heartbeat:Connect(f1485))
		v4733.warn(
			"SpikeReporter — session %s started (threshold %dms, interval %ds).",
			t4762.sessionId,
			f1463(),
			v4789
		)
	end

	function t4760.detach()
		t4762.running = false
		v4737:clean()
	end

	return t4760
