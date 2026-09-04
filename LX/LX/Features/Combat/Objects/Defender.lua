	local Configuration = p629("Utility/Configuration")
	local v2943 = p629("Features/Combat/EntityHistory")
	local v2944 = p629("Utility/Finder")
	local v2945 = p629("Features/Combat/Objects/HitboxOptions")
	local v2946 = p629("Game/InputClient")
	local v2947 = p629("Game/KeyHandling")
	local v2948 = p629("Game/Latency")
	local v2949 = p629("GUI/Library")
	local Logger = p629("Utility/Logger")
	local Maid = p629("Utility/Maid")
	local v2952 = p629("Game/Timings/ModuleManager")
	local v2953 = p629("Utility/OriginalStore")
	local v2954 = p629("Game/QueuedBlocking")
	local v2955 = p629("Features/Combat/StateListener")
	local v2956 = p629("Features/Combat/Targeting")
	local v2957 = p629("Features/Combat/Objects/Task")
	local TaskSpawner = p629("Utility/TaskSpawner")
	local v2959 = p629("Features/Combat/Objects/ValidationOptions")
	local t4296 = {}
	t4296.__index = t4296
	t4296.__type = "Defender"
	local debris2 = game:GetService("Debris")
	local players21 = game:GetService("Players")
	local replicatedStorage12 = game:GetService("ReplicatedStorage")
	local textChatService2 = game:GetService("TextChatService")
	local userInputService3 = game:GetService("UserInputService")
	local v2960 = Random.new()
	local v2961 = CFrame.new()
	local v2962 = v193
	local v2963 = nil

	local function f872()
		if v2963 then
			return v2963
		end
		local effectReplicator24 = replicatedStorage12:FindFirstChild("EffectReplicator")
		if not effectReplicator24 then
			return nil
		end
		local v2964, v2965
		v2965, v2964 = pcall(p629, effectReplicator24)
		if v2965 then
			v2963 = v2964
		end
		return v2963
	end

	local _ = setmetatable
	local t4297 = { __mode = "k" }
	local v2966 = setmetatable({}, t4297)

	local function f873(p630, p631, p632, p633)
		if not Configuration.expectToggleValue("EffectDebugLogging") then
			return
		end
		if not p631 then
			print(string.format("[EffectDebug] %s — absent (alive=%s)", p630, tostring(p632))) -- FIX: format result was dropped
			return
		end
		local t4298 = p631.index
		local Timestamp
		if t4298 then
			Timestamp = t4298.Timestamp
		else
			Timestamp = t4298
		end
		if t4298 then
			t4298 = t4298.DebrisTime
		end
		local v2967
		if Timestamp then
			v2967 = os.clock() - Timestamp
		else
			v2967 = Timestamp
		end
		if not v2967 then
			v2967 = nil
		end
		local _ = print
		local _ = string.format
		local text14 = tostring(p632)
		Timestamp = Timestamp and string.format("%.2f", Timestamp) or "nil"
		t4298 = t4298 and string.format("%.2f", t4298) or "nil"
		v2967 = v2967 and string.format("%.3f", v2967) or "nil"
		if not p633 then
			p633 = "-"
		end
		print(string.format(
			"[EffectDebug] %s — alive=%s ts=%s dt=%s age=%s reason=%s",
			p630,
			text14,
			Timestamp,
			t4298,
			v2967,
			p633
		))
	end

	local function f874(p634, p635)
		if not p634 then
			return false
		end
		local FindEffect6 = p634:FindEffect(p635)
		if not FindEffect6 then
			f873(p635, nil, false, "FindEffect=nil")
			return false
		end
		local index29 = FindEffect6.index
		if not index29 then
			f873(p635, FindEffect6, true, "no index")
			return true
		end
		local Timestamp2 = index29.Timestamp
		local DebrisTime = index29.DebrisTime
		if not (Timestamp2 and DebrisTime) then
			f873(p635, FindEffect6, true, "no ts/dt (persistent)")
			return true
		end
		local v2968
		v2968 = os.clock() - Timestamp2 < DebrisTime
		local f875 = f873
		local v2969
		v2969 = v2968 and "within DebrisTime" or v2968
		if not v2969 then
			v2969 = "past DebrisTime"
		end
		f875(p635, FindEffect6, v2968, v2969)
		return v2968
	end

	local v2970 = p629("Game/Objects/DodgeOptions")

	function t4296.miss(_, p636, p637, p638, p639, p640, p641)
		if not Configuration.expectToggleValue("ShowLoggerWindow") then
			return false
		end
		local v2971 = Configuration.expectOptionValue("MinimumLoggerDistance")
		if not v2971 then
			v2971 = 0
		end
		if not (p639 < v2971) then
			local v2972 = Configuration.expectOptionValue("MaximumLoggerDistance")
			if not v2972 then
				v2972 = 0
			end
			if not (v2972 < p639) then
				v2949:AddMissEntry(p636, p637, p638, p639, p640, p641)
				return true
			end
		end
		return false
	end

	t4296.distance = (function(c0)
		return (function(h)
		local O = h[0]
		return function(h, h)
			if not h then
				return
			end
			local S = h
			if h:IsA("Model") then
				S = h:FindFirstChild("HumanoidRootPart")
			end
			if not S then
				return
			end
			local h = shared.LarpantirX_LP or O.LocalPlayer
			local O = h and h.Character
			if not O then
				return
			end
			local h = O:FindFirstChild("HumanoidRootPart")
			if not h then
				return
			end
			return (S.Position - h.Position).Magnitude
		end
	end)({[0]=c0})
	end)(players21)
	t4296.target = (function(c0)
		return (function(h)
		local O = h[0]
		return function(h, h)
			return O.find(h)
		end
	end)({[0]=c0})
	end)(v2956)
	t4296.fsecs = (function(c0,c1)
		return (function(h)
		local O = h[0]
		local S = h[1]
		return function(h, Z)
			local C = S:GetPlayerFromCharacter(h.entity)
			local h = (C and C:GetAttribute("AveragePing") or 50) / 2000
			return (Z.pfht or 0.15) + (h + O.rdelay())
		end
	end)({[0]=c0,[1]=c1})
	end)(v2948, players21)
	t4296.srpue = (function(c0,c1,c2,c3)
		return (function(h)
		local O = h[3]
		local S = h[1]
		local Z = h[2]
		local C = h[0]
		return function(h, s, V, b)
			if V.umoa or V.cbm then
				V["_rpd"] = (V["_rpd"])
				V["_rsd"] = (V["_rsd"])
				V["imdd"] = (V["imdd"])
				V["imxd"] = (V["imxd"])
			end
			local Q = (V.umoa or V.cbm) and V.name or (V.name)
			local d = {["name"] = Q, ["imdd"] = (V.imdd), ["imxd"] = (V.imxd), ["rsd"] = V:rsd(), ["rpd"] = V:rpd()}
			local Q = h:target(s)
			local M = Q and Q.root or CFrame.new()
			if s:IsA("Part") then
				M = s
			end
			local B = Z.new(M, V)
			B.spredict = not V.duih
			B.ptime = h:fsecs(V)
			B.entity = s:IsA("Model") and Q or nil
			B.hmid = b.hmid
			B:ucache()
			h:mark(S.new(string.format("RPUE_%s_%i", V.name, 0), function()
				return d["rsd"] - b.irdelay - O.sdelay()
			end, V.punishable, V.after, h.rpue, h, s, V, b, d, B))
			if not v201 or v201 == "tester" then
				h:notify(V, "Added RPUE '%s' (%.2fs, then every %.2fs) with ping '%.2f' (changing) subtracted.", d["name"], d["rsd"], d["rpd"], O.rtt())
			else
				h:notify(V, "Added RPUE '%s' ([redacted], then every [redacted]) with ping '%.2f' (changing) subtracted.", d["name"], O.rtt())
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
	end)(v201, v2957, v2945, v2948)
	t4296.rpue = (function(c0,c1,c2,c3)
		return (function(h)
		local O = h[3]
		local S = h[0]
		local Z = h[2]
		local C = h[1]
		return function(h, s, V, b, Q, d)
			local M = h:distance(s)
			if not M then
				return Z.warn("Stopping RPUE '%s' because the distance is not valid.", Q.name)
			end
			if not h:rc(b) then
				return Z.warn("Stopping RPUE '%s' because the repeat condition is not valid.", Q.name)
			end
			local B = s:IsA("Model") and h:target(s) or true
			local o = false
			local a = {}
			d.part = s:IsA("Part") and s or (B and B.root)
			d.cframe = not d.part and CFrame.new()
			if V.duih and B then
				o = h:hc(d, b)
				a[#a + 1] = string.format("hitbox (%s)", tostring(d:hitbox()))
			end
			local P = (M >= Q.imdd and M <= Q.imxd)
			if V then
				o = P
			end
			if not P then
				a[#a + 1] = string.format("distance range (%.2f < %.2f > %.2f)", Q.imdd, M, Q.imxd)
			end
			b.index = b.index + 1
			h:mark(O.new(string.format("RPUE_%s_%i", V.name, b.index), function()
				return Q.rpd - b.irdelay - S.sdelay()
			end, V.punishable, V.after, h.rpue, h, s, V, b, Q, d))
			if not B then
				return Z.warn("Skipping RPUE '%s' because the target is not valid.", Q.name)
			end
			if not o then
				return Z.warn("Skipping RPUE '%s' (%s)", Q.name, #a > 0 and table.concat(a, ", ") or v194) -- FIX: was > 1, so a single reason printed as empty string
			end
			h:notify(V, "Action type 'RPUE Parry' is being executed.")
			h:parry(V, nil)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
	end)(v2948, v194, Logger, v2957)
	t4296.valid = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13)
		return (function(h)
		local O = h[7]
		local S = h[9]
		local Z = h[2]
		local C = h[1]
		local s = h[8]
		local V = h[12]
		local b = h[0]
		local Q = h[10]
		local d = h[5]
		local M = h[4]
		local B = h[6]
		local o = h[13]
		local a = h[3]
		local P = h[11]
		return function(h, K)
			local D = s:NextNumber(1, 100)
			local s = B.expectOptionValue("FailureRate") or 0
			local E = K.timing
			local function x(...)
				-- warn("[PXP] valid reject: " .. tostring((select(2, ...)))) -- TRACE
				if not K.notify then
					return
				end
				return h:notify(...)
			end
			local X = a:GetOverrideData((E.name))
			if X then
				s = X.fr
			end
			if (B.expectToggleValue("AllowFailure") or X) and D <= s then
				return x(E, "(%i <= %i) Intentionally did not run.", D, s)
			end
			local s = B.expectOptionValue("AutoDefenseFilters") or {}
			if s["Disable While Holding Block"] and C.hblock() then
				return x(E, "User is pressing down on a key binded to Block.")
			end
			local a = Z:FindFirstChildOfClass("ChatInputBarConfiguration")
			if s["Disable When Textbox Focused"] and (b:GetFocusedTextBox() or (a and a.IsFocused)) then -- FIX: a may be nil
				return x(E, "User is typing in a text box.")
			end
			if s["Disable While Using Sightless Beam"] and C.csb() then
				return x(E, "User is using the 'Sightless Beam' move.")
			end
			if s["Disable When Window Not Active"] and iswindowactive and not iswindowactive() then
				return x(E, "Window is not active.")
			end
			if s["Disable During Chime Countdown"] and C.ccd() then
				return x(E, "Chime countdown is active.")
			end
			local Z = V()
			if not Z then
				return x(E, "No effect replicator module found.")
			end
			local function V(b)
				return O(Z, b)
			end
			local O = K.action and K.action._type or v194
			local Z = O == "Start Crouch" or O == "End Crouch" or O == "Start Slide" or O == "End Slide"
			local b = O == o or O == S
			if B.expectToggleValue("BlatantRoll") and b then
			else
				if not b and not h.afeinted and not K.sstun and not Z and C.astun() then
					return x(E, "User is in action stun.")
				end
				if V("Knocked") then
					return x(E, "User is knocked.")
				end
			end
			if O == P then
				local O = h.entity and Q:GetPlayerFromCharacter(h.entity)
				if V("AutoParry") and O and B.expectToggleValue("UseAutoParryFrames") and not E.iapf then
					return x(E, "User has auto parry frames.")
				end
			end
			if E.tag == "M1" and s["Filter Out M1s"] then
				return x(E, "Attacker is using a 'M1' attack.")
			end
			if E.tag == "Mantra" and s["Filter Out Mantras"] then
				return x(E, "Attacker is using a 'Mantra' attack.")
			end
			if E.tag == "Critical" and s["Filter Out Criticals"] then
				return x(E, "Attacker is using a 'Critical' attack.")
			end
			if E.tag == v195 and s["Filter Out Undefined"] then
				return x(E, "Attacker is using an 'Undefined' attack.")
			end
			return true
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8,[9]=c9,[10]=c10,[11]=c11,[12]=c12,[13]=c13})
	end)(
		userInputService3,
		v2955,
		textChatService2,
		v2949,
		v194,
		v195,
		Configuration,
		f874,
		v2960,
		"Forced Full Dodge",
		players21,
		v2962,
		f872,
		"Dodge"
	)

	local function f876(p642, p643)
		local _ = next
		local v2973 = nil
		while true do
			local v2974
			v2973, v2974 = next(p642, v2973)
			if v2973 == nil then
				break
			end
			local _ = next
			local v2975 = nil
			while true do
				local v2976
				v2975, v2976 = next(p643, v2975)
				if v2975 == nil then
					break
				end
				if v2974 == v2976 or v2974:IsDescendantOf(v2976) then
					return true
				end
			end
		end
		return false
	end

	function t4296:uid(p644)
		self.uids = self.uids + p644
		return self.uids
	end

	t4296.visualize = (function(c0,c1,c2)
		return (function(h)
		local O = h[2]
		local S = h[1]
		local Z = h[0]
		return function(h, C, s, V, b, Q)
			local d = O.expectToggleValue("EnableVisualizations")
			local O = C or h:uid(10)
			local C = h.hmaid[O]
			if C then
				C.Size = V
				C.CFrame = s
				C.Color = b
				if not C:GetAttribute("_fading") then
					C.Transparency = d and 0.4 or 1
				end
				return
			end
			if not d then
				return
			end
			local C = Instance.new("Part")
			C.Anchored = true
			C.CanCollide = false
			C.CanQuery = false
			C.CanTouch = false
			C.Material = Enum.Material.ForceField
			C.CastShadow = false
			C.Shape = Q
			C.Size = V
			C.CFrame = s
			C.Color = b
			C.Transparency = 0.4
			C.Parent = workspace
			h.hmaid[O] = C
			task.delay(Z - 0.3, function()
				if not C or not C.Parent then
					return
				end
				C:SetAttribute("_fading", true)
				game:GetService("TweenService"):Create(C, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {Transparency = 1}):Play()
			end)
			S:AddItem(C, Z)
		end
	end)({[0]=c0,[1]=c1,[2]=c2})
	end)(2, debris2, Configuration)
	local v2977 = OverlapParams.new()
	local v2978 = Instance.new("Part")
	v2978.Anchored = true
	v2978.CanCollide = false
	v2978.CanQuery = false
	v2978.CanTouch = false
	v2978.Transparency = 1
	v2978.Material = Enum.Material.ForceField
	t4296.hitbox = (function(c0,c1,c2,c3,c4,c5)
		return (function(h)
		local O = h[5]
		local S = h[2]
		local Z = h[4]
		local C = h[0]
		local s = h[1]
		local V = h[3]
		return function(h, h, b, Q, d, M, B)
			if C == nil then
				local o = (getexecutorname and getexecutorname()) or "" -- FIX: the executor-name call was dropped, leaving "" so Solara/Xeno never matched
				C = (o:match("Solara") or o:match("Xeno")) and true or false
			end
			local o = C
			local C = O
			C.FilterDescendantsInstances = o and Z or M
			C.FilterType = o and Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Include
			local O = shared.LarpantirX_LP or V.LocalPlayer
			local Z = O and O.Character
			if not Z then
				return nil, nil
			end
			local O = Z:FindFirstChild("HumanoidRootPart")
			if not O then
				return nil, nil
			end
			local O = h
			if b then
				O = O * CFrame.new(0, 0, -(d.Z / 2))
			end
			if Q and Q ~= 0 then
				O = O * CFrame.new(0, 0, Q)
			end
			local h = S
			h.Size = d
			h.Shape = B
			if B == Enum.PartType.Cylinder then
				h.CFrame = O * CFrame.Angles(0, 0, math.rad(90))
			else
				h.CFrame = O
			end
			local S = workspace:GetPartsInPart(h, C)
			return o and s(S, M) or #S > 0, O
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5})
	end)(nil, f876, v2978, players21, {}, v2977)
	function t4296.initial(self, from, pair, name, key) -- FIX: earlier reconstruction dropped the distance gate and the miss() logging entirely
		-- :index is the exact lookup (config then internal); :prefix is this build's own addition,
		-- matching the ":index(x) or :prefix(x)" idiom used at the Defense/ThrownDefender call sites.
		local timing = pair:index(key) or pair:prefix(key)
		local distance = self:distance(from)
		if not distance then
			return nil
		end
		if timing then
			local md = timing.imdd or 0 -- nil-guarded to match the fire-time gate in handle
			if md <= 0.01 then
				md = 0
			end
			local mx = timing.imxd
			if distance < md or (mx and distance > mx) then
				return nil
			end
		end
		if not timing then
			self:miss(self.__type, key, name, distance, from and tostring(from.Parent) or nil)
			return false
		end
		return timing
	end
	t4296.notify = (function(c0,c1)
		return (function(h)
		local O = h[0]
		local S = h[1]
		return function(h, Z, C, ...)
			if not S.expectToggleValue("EnableNotifications") then
				return
			end
			local S = (Z.umoa or Z.cbm) and Z.name or (Z.name)
			O.qnotify("[%s] (%s) %s", S, h.__type, string.format(C, ...))
		end
	end)({[0]=c0,[1]=c1})
	end)(Logger, Configuration)
	t4296.rc = (function(c0)
		return (function(h)
		local O = h[0]
		return function(h, h)
			if os.clock() - h.start >= O then
				return false
			end
			return true
		end
	end)({[0]=c0})
	end)(10)
	function t4296.duih(self, options, info) -- FIX: body recovered; was an empty stub, so hc's "if b then return h:duih(V, b) end" always yielded nil
		local clone = options:clone()
		clone.hmid = info.hmid
		clone:ucache()
		while task.wait() do
			if not self:rc(info) then
				return false
			end
			if not self:hc(clone, nil) then
				continue
			end
			return true
		end
	end
	t4296.hc = (function(c0,c1,c2,c3,c4)
		return (function(h)
		local O = h[0]
		local S = h[4]
		local Z = h[2]
		local C = h[3]
		local s = h[1]
		return function(h, V, b)
			local Q = V.action
			local d = V.timing
			local M = shared.LarpantirX_LP or Z.LocalPlayer
			local B = M and M.Character
			if not B then
				return false
			end
			local M = B:FindFirstChild("HumanoidRootPart")
			if not M then
				return false
			end
			local B = Q and Q.svrv == true
			local o = V.visualize
			if Q and Q.ihbc then
				if o then
					local Q = V:hitbox()
					local a = V:pos()
					local P = d.htype or Enum.PartType.Block
					local K, K = h:hitbox(a, d.fhb, d.hso, Q, V.filter, P)
					if K then
						h:visualize(V.hmid, K, Q, V:ghcolor(true), P)
						if not B then
							h:visualize(V.hmid and V.hmid + 1 or nil, M.CFrame, M.Size, V:ghcolor(true), P)
						end
					end
				end
				return true
			end
			if b then
				return h:duih(V, b)
			end
			local b = V:hitbox()
			local Q = V.spredict and V:extrapolate() or nil
			local a = V:pos()
			local P = d.htype or Enum.PartType.Block
			local K, D = h:hitbox(a, d.fhb, d.hso, b, V.filter, P)
			if o and D then
				h:visualize(V.hmid, D, b, V:ghcolor(K), P)
				if not B then
					h:visualize(V.hmid and V.hmid + 1 or nil, M.CFrame, M.Size, V:ghcolor(K), P)
				end
			end
			if not V.spredict or K then
				return K
			end
			local B = s.pclosest(Z.LocalPlayer, tick() - (C.rtt() * O))
			if not B then
				return false
			end
			local O = 6
			if (B.Position - M.Position).Magnitude > O then
				return false
			end
			local O = S.new()
			O:run(M, "CFrame", B, function()
				K, D = h:hitbox(Q, d.fhb, d.hso, b, V.filter, P)
			end)
			if K and D then
				local O = 10
				if (D.Position - M.Position).Magnitude > O then
					K = false
				end
			end
			if o and D then
				h:visualize(V.hmid and V.hmid + 1 or nil, D, b, V:gphcolor(K), P)
				h:visualize(V.hmid and V.hmid + 1 or nil, B, M.Size, V:gphcolor(K), P)
			end
			return K
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
	end)(10, v2943, players21, v2948, v2953)
	t4296.handle = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19)
		return (function(h)
		local O = h[5]
		local S = h[1]
		local Z = h[18]
		local C = h[6]
		local s = h[19]
		local V = h[2]
		local b = h[12]
		local Q = h[14]
		local d = h[10]
		local M = h[0]
		local B = h[15]
		local o = h[3]
		local a = h[8]
		local P = h[16]
		local K = h[4]
		local D = h[13]
		local E = h[11]
		local x = h[17]
		local X = h[9]
		local J = h[7]
		return function(h, Y, F, c)
			-- warn("[PXP] handle enter type=" .. tostring(F._type) .. " kind=" .. tostring(h.__type)) -- TRACE
			local z = (F._type)
			if z == "End Block" then
				o.stop("Defender_StartBlock")
				o.stop("Defender_Deflect")
				o.stop("Defender_BlockFallback")
			end
			if z ~= "End Block" and F._scheduledTrack and not F._scheduledTrack.IsPlaying and not Y.iae and not Y.duih then
				-- warn("[PXP] EARLY RETURN: trackEnded") -- TRACE
				return h:notify(Y, "Action dropped \226\128\148 scheduled track ended before fire (swing window closed).")
			end
			if z ~= "End Block" then
				local W = h.entity and O:GetPlayerFromCharacter(h.entity)
				local k = (W and K.lLastHitByEntity and K.lLastHitByEntity[h.entity]) or K.lLastHitAt
				if k and c and k > c then
					local W = c + (F:when() or 0)
					if os.clock() > W then
						-- warn("[PXP] EARLY RETURN: hitLate") -- TRACE
						return h:notify(Y, "Action dropped \226\128\148 hit landed %.0fms ago, action firing %.0fms late.", (os.clock() - k) * 1000, (os.clock() - W) * 1000)
					end
				end
			end
			if z ~= "End Block" and K.lStunUntil and os.clock() < K.lStunUntil then
				-- warn("[PXP] EARLY RETURN: stun") -- TRACE
				return h:notify(Y, "Action dropped \226\128\148 still in stun (%.0fms left).", (K.lStunUntil - os.clock()) * 1000)
			end
			if z ~= "End Block" and h.entity then
				local W = h.entity:FindFirstChild("HumanoidRootPart")
				local k = shared.LarpantirX_LP or O.LocalPlayer
				local A = k and k.Character
				local k = A and A:FindFirstChild("HumanoidRootPart")
				if W and k then
					local A = (W.Position - k.Position).Magnitude
					local W = (Y.imxd)
					local k = (Y.imdd) or 0 -- FIX: imxd is nil-guarded below but imdd was not; nil <= 0.01 errors
					if k <= 0.01 then
						k = 0
					end
					if W and W > 0 and (A < k or A > W) then
						-- warn(string.format("[PXP] outOfRange dist=%.1f min=%.1f max=%.1f name=%s", A, k, W, tostring(Y.name))) -- TRACE
						return h:notify(Y, "Action skipped \226\128\148 out of range at fire time (%.1f studs, allowed %.1f-%.1f).", A, k, W)
					end
				end
			end
			if z ~= "End Block" then
				-- warn("[PXP] before valid()") -- TRACE
				if not h:valid(D.new(F, Y)) then
					-- warn("[PXP] valid() REJECTED -> return") -- TRACE
					return
				end
			end
			if Y.bp and h.entity and h.__type == "Animation" and F._type == E then
				local D = h.entity:FindFirstChild("HumanoidRootPart")
				if D then
					local E = J.new(D, Y)
					E.spredict = false
					E.action = F
					E.entity = h.entity
					E.visualize = M.expectToggleValue("EnableVisualizations") == true
					E.cframe = D.CFrame
					h._bpGen = (h._bpGen or 0) + 1
					local J = h._bpGen
					if h._bpHmid then
						local W = h.hmaid[h._bpHmid]
						if W and W.Parent then
							W:Destroy()
						end
						h.hmaid[h._bpHmid] = nil
						local W = h.hmaid[h._bpHmid + 1]
						if W and W.Parent then
							W:Destroy()
						end
						h.hmaid[h._bpHmid + 1] = nil
					end
					E.hmid = h:uid(10)
					h._bpHmid = E.hmid
					E:ucache()
					local W = 0
					local k = F:when() - W - (os.clock() - c)
					if k > 0 then
						task.wait(k)
						if h._bpGen ~= J then
							return
						end
					end
					E.cframe = D.CFrame
					if (F._type) == v193 and not K.cparry() then
						if E.visualize then
							pcall(function()
								h:hc(E, nil)
							end)
						end
						h._lastBpParry = os.clock()
						h:notify(Y, "Parry unavailable mid-swing \226\128\148 firing fallback proactively.")
						return h:parry(Y, F)
					end
					local c = os.clock()
					local W = false
					local k = false
					local A = false
					h._bpLastRotAxis = nil
					local e = math.max(X.sdelay() * 1.3, 0.05)
					local l = 4
					local w = math.max(X.sdelay(), 0.04)
					local R = math.rad(45)
					local i = nil
					local L = nil
					local q = Y.bpd or 0.15
					local v = Y.bpw or math.clamp(F:when() * 0.3, 0.03, 0.1)
					local t = O.LocalPlayer
					local n = t and t.Character
					local t = n and n:FindFirstChild("HumanoidRootPart")
					local n = X.sdelay()
					local X = 5
					local N = nil
					local I = Y.bpf or math.clamp(F:when() * 0.5, 0.04, 0.3)
					local p = false
					local H = O.LocalPlayer and O.LocalPlayer.Character
					local j = H and H:FindFirstChild("HumanoidRootPart")
					local H = Y.bpwTrail == true
					local f = false
					local m = H and shared.LarpantirX_RangeTelegraph or nil
					local g = H and math.max(F:when() * 4, 0.3) or v
					while os.clock() - c < g do
						if h._bpGen ~= J then
							return
						end
						if H and m then
							local J = m.isSwinging(h.entity)
							if J then
								f = true
							elseif f then
								h:notify(Y, "bp loop exit \226\128\148 WeaponTrail ended.")
								return
							end
						end
						do
							local J = F._scheduledTrack
							if J and not J.IsPlaying and not Y.iae then
								h:notify(Y, "bp loop exit \226\128\148 scheduled track ended.")
								return
							end
						end
						do
							local J = O:GetPlayerFromCharacter(h.entity)
							local v = J and (K.lLastHitByEntity and K.lLastHitByEntity[h.entity]) or K.lLastHitAt
							if v and v > c then
								h:notify(Y, "bp loop exit \226\128\148 this attacker hit us %.0fms into polling.", (v - c) * 1000)
								return
							end
						end
						if not p and (os.clock() - c) >= I then
							p = true
							local K = F._scheduledTrack
							local J = (not K) or K.IsPlaying or Y.iae
							if J and j then
								local K = E:hitbox()
								local J = math.max(K.X, K.Y, K.Z) * 0.7
								local K = (D.Position - j.Position).Magnitude
								if K <= J then
									h._lastBpParry = os.clock()
									W = true
									break
								end
							end
						end
						local K = h.track
						do
							local J = K and K.IsPlaying
							if J then
								k = true
							end
							if k and not J and not A then
								A = true
								local J = M.expectOptionValue("IgnoreAnimationEndRate") or 0
								local k = s:NextNumber(1, 100)
								if J <= 0 or k > J then
									h:notify(Y, "Feint detected during bp loop (roll %.1f > %.0f%%) \226\128\148 cancelling.", k, J)
									h:cleanForTiming(Y)
									return
								else
									h:notify(Y, "Feint resisted during bp loop (roll %.1f \226\137\164 %.0f%%) \226\128\148 continuing.", k, J)
								end
							end
						end
						local s = ((K and K.IsPlaying) or Y.iae) and not Y.bps
						if s then
							local K = D.AssemblyLinearVelocity * e
							local J = K
							if J.Magnitude > l then
								J = J.Unit * l
							end
							if Y.vfl and K.Y < 0 then
								local k = 20
								local A = math.max(K.Y, -k)
								J = Vector3.new(J.X, A, J.Z)
							end
							local K = D.CFrame.Rotation
							local k = P
							local P = os.clock()
							local A = i and (P - i) or 0
							if L and A > 0.0001 then
								local e = K * L:Inverse()
								local v, I = e:ToAxisAngle()
								if I > 0.0001 then
									local e = false
									if h._bpLastRotAxis and h._bpLastRotAxis:Dot(v) < 0 then
										e = true
									end
									h._bpLastRotAxis = v
									if not e then
										local e = (I / A) * w
										if e > R then
											e = R
										end
										k = CFrame.fromAxisAngle(v, e)
									end
								end
							else
								local A = D.AssemblyAngularVelocity
								local e = A * w
								local A = e.Magnitude
								if A > 0.0001 then
									if A > R then
										e = e.Unit * R
										A = R
									end
									k = CFrame.fromAxisAngle(e.Unit, A)
								end
							end
							i = P
							L = K
							local P = D.CFrame.Rotation
							if t and n > 0 then
								local K = t.AssemblyLinearVelocity * n
								if K.Magnitude > l then
									K = K.Unit * l
								end
								E.cframe = CFrame.new(D.Position + J - K) * k * P
							else
								E.cframe = CFrame.new(D.Position + J) * k * P
							end
						end
						local P = false
						if s and N and not (F and F.resolveCFrame) then
							local s = E.cframe
							local K = E.visualize
							E.visualize = false
							for D = 1, X - 1 do
								local J = D / X
								E.cframe = N:Lerp(s, J)
								if h:hc(E, nil) then
									P = true
									break
								end
							end
							E.cframe = s
							E.visualize = K
						end
						if P or h:hc(E, nil) then
							if h._lastBpParry and (os.clock() - h._lastBpParry) < q then
								return
							end
							h._lastBpParry = os.clock()
							W = true
							break
						end
						N = E.cframe
						task.wait()
					end
					if not W then
						if not h._lastBpTimeoutNotify or (os.clock() - h._lastBpTimeoutNotify) > 0.5 then
							h._lastBpTimeoutNotify = os.clock()
							local s = h.track and h.track.IsPlaying
							h:notify(Y, "Swing window closed \226\128\148 hitbox never reached me (%.0fms polled, %s).", (os.clock() - c) * 1000, s and "anim still playing" or "anim ended")
						end
						return
					end
				end
			end
			local s = {["Start Slide"] = "1", ["End Slide"] = "2", ["Teleport Up"] = "3", ["Forced Full Dodge"] = "4", ["Jump"] = "5", ["Start Block"] = "6", ["End Block"] = "7", [v193] = "8", ["Dodge"] = "9", ["Start Crouch"] = "10", ["End Crouch"] = "11"}
			if v201 then
				h:notify(Y, "Action type '%s' is being executed.", s[z] or z)
			else
				h:notify(Y, "Action type '%s' is being executed.", z)
			end
			local s = B()
			if not s then
				return
			end
			if z == v193 or z == "Dodge" or z == "Forced Full Dodge" then
				if not Y.drl then
					local B = h.entity
					if B then
						local a = d[B]
						local P = math.clamp((F:when() or 0.18) * 0.5, b, Z)
						if a and (os.clock() - a) < P then
							return h:notify(Y, "Reaction deduped \226\128\148 already reacted %.0fms ago (one reaction per swing).", (os.clock() - a) * 1000)
						end
						d[B] = os.clock()
					end
				end
			end
			if z == "Start Block" then
				return o.invoke(o.BLOCK_TYPE_NORMAL, "Defender_StartBlock", 2)
			end
			local Z = C.new()
			Z.rollCancel = M.expectToggleValue("RollCancel") and z ~= "Forced Full Dodge"
			Z.rollCancelDelay = M.expectOptionValue("RollCancelDelay") or 0
			Z.direct = M.expectToggleValue("BlatantRoll")
			local function C(b)
				return x(s, b)
			end
			if C("AutoParry") or C("DodgedFrame") then
				return h:notify(Y, "Skipped \226\128\148 i-frames active (AutoParry/DodgedFrame).")
			end
			if (z == "Dodge" or z == "Forced Full Dodge") and M.expectToggleValue("ParryOnly") then
				z = v193
				h:notify(Y, "Action 'Dodge' changed to 'Parry'")
			end
			if z == "Dodge" then
				return V.dodge(Z)
			end
			if z == "Forced Full Dodge" then
				return V.dodge(Z)
			end
			if z == "End Block" then
				return
			end
			if z == "Start Slide" then
				return V.slide()
			end
			if z == "End Slide" then
				return V.unslide()
			end
			if z == "Start Crouch" then
				return V.crouch()
			end
			if z == "End Crouch" then
				return V.uncrouch()
			end
			if z == "Jump" then
				local Z = V.getHumanController()
				if not Z then
					return
				end
				if s:HasAny("Swimming", "Jumped", "NoJump", "Landed") then
					return
				end
				if not Z:Jump() then
					return
				end
				return V.ejump()
			end
			if z == "Teleport Up" then
				local Z = O.LocalPlayer.Character
				if not Z then
					return
				end
				local O = Z:FindFirstChild("HumanoidRootPart")
				if not O then
					return
				end
				if S.pnear(O.Position, 500) then
					return h:notify(Y, "Action 'Teleport Up' blocked because there are players nearby.")
				end
				O.CFrame = CFrame.new(O.Position + Vector3.new(0, 75, 0))
				return -- FIX: branch fell through into the parry dispatch; every sibling action type returns
			end
			-- warn("[PXP] handle reached dispatch -> parry") -- TRACE
			h._lastParryFired = os.clock()
			h:parry(Y, F)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8,[9]=c9,[10]=c10,[11]=c11,[12]=c12,[13]=c13,[14]=c14,[15]=c15,[16]=c16,[17]=c17,[18]=c18,[19]=c19})
	end)(
		Configuration,
		v2944,
		v2946,
		v2954,
		v2955,
		players21,
		v2970,
		v2945,
		v201,
		v2948,
		v2966,
		v2962,
		0.06,
		v2959,
		v193,
		f872,
		v2961,
		f874,
		0.3,
		v2960
	)
	t4296.parry = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11)
		return (function(h)
		local O = h[7]
		local S = h[4]
		local Z = h[0]
		local C = h[9]
		local s = h[3]
		local V = h[2]
		local b = h[10]
		local Q = h[11]
		local d = h[6]
		local M = h[5]
		local B = h[1]
		local o = h[8]
		return function(h, a, P)
			-- warn("[PXP] parry enter") -- TRACE
			local K = S.new()
			K.rollCancel = Z.expectToggleValue("RollCancel")
			K.rollCancelDelay = Z.expectOptionValue("RollCancelDelay") or 0
			K.direct = Z.expectToggleValue("BlatantRoll")
			local D = (Z.expectOptionValue("DashInsteadOfParryRate") or 0)
			local E = Q:GetOverrideData((a.name))
			if E then
				D = E.dipr
			end
			local Q = o()
			if not Q then
				return
			end
			local function o(x)
				return O(Q, x)
			end
			if o("AutoParry") or o("DodgedFrame") then
				return h:notify(a, "Parry skipped \226\128\148 i-frames active.")
			end
			if P and P._scheduledAt then
				local O = P._scheduledAt
				local x = h.entity and V:GetPlayerFromCharacter(h.entity)
				local X = (x and B.lLastHitByEntity and B.lLastHitByEntity[h.entity]) or B.lLastHitAt
				if X and X > O then
					local x = O + (P:when() or 0)
					if os.clock() > x then
						return h:notify(a, "Parry dropped \226\128\148 hit landed %.0fms ago, firing %.0fms late.", (os.clock() - X) * 1000, (os.clock() - x) * 1000)
					end
				end
			end
			local O = C:NextNumber(1, 100) <= D
			if P and (P._type) ~= v193 then
				O = false
			end
			if not Z.expectToggleValue("AllowFailure") and not E then
				O = false
			end
			if a.umoa or a.actions:count() ~= 1 then
				O = false
			end
			if Z.expectToggleValue("ParryOnly") then
				O = false
			end
			local function C(...)
				if a.rpue and a.srpn then
					return
				end
				return h:notify(...)
			end
			local function d()
				if Z.expectToggleValue("BlockParryState") then
					return "BlockParryState toggle on"
				end
				if not Q:FindEffect("Equipped") then
					return "not equipped"
				end
				if o("ParryCool") then
					return "ParryCool (parry on cooldown)"
				end
				if o("Knocked") then
					return "Knocked"
				end
				if o("Carried") then
					return "Carried"
				end
				if o("Pinned") then
					return "Pinned (grabbed by another player)"
				end
				if o("Action") then
					return "Action frames (mid our own swing)"
				end
				if o("MobileAction") then
					return "MobileAction (mid our own swing)"
				end
				return nil
			end
			local function D(E)
				if not E then
					if not Z.expectToggleValue("RollOnParryCooldown") then
						return "RollOnParryCooldown toggle off"
					end
					if a.ndfb then
						return "timing disables dodge fallback (ndfb)"
					end
				end
				if Z.expectToggleValue("BlockDodgeState") then
					return "BlockDodgeState toggle on"
				end
				if o("Carried") then
					return "Carried (grabbed)"
				end
				if o("Pinned") then
					return "Pinned (grabbed by another player)"
				end
				if o("Knocked") then
					return "Knocked (ragdolled)"
				end
				return nil
			end
			local function E()
				if not Z.expectToggleValue("VentFallback") then
					return "VentFallback toggle off"
				end
				if a.nvfb then
					return "timing disables vent fallback (nvfb)"
				end
				if a.rpue then
					return "RPUE in progress"
				end
				if h.__type == "Part" then
					return "part-defender can't vent"
				end
				if Z.expectToggleValue("BlockVentState") then
					return "BlockVentState toggle on"
				end
				if o("NoBurst") then
					return "NoBurst (vent on cooldown)"
				end
				if not Q:FindEffect("Equipped") then
					return "not equipped"
				end
				if B.lastVent and (os.clock() - B.lastVent) <= 8 then
					return string.format("vented %.1fs ago (8s lockout)", os.clock() - B.lastVent)
				end
				local x = V.LocalPlayer and V.LocalPlayer.Character
				local X = x and x:FindFirstChild("Tempo")
				if not X then
					return "no Tempo value"
				end
				if X.Value < 40 then
					return string.format("Tempo too low (%d/40)", X.Value)
				end
				return nil
			end
			local function x()
				if not Z.expectToggleValue("DeflectBlockFallback") then
					return "DeflectBlockFallback toggle off"
				end
				if a.nbfb then
					return "timing disables block fallback (nbfb)"
				end
				if Z.expectToggleValue("NoBlockingState") then
					return "NoBlockingState toggle on"
				end
				local X = V.LocalPlayer and V.LocalPlayer.Character
				if not X then
					return "no character"
				end
				local J = X:FindFirstChild("BreakMeter")
				if not J then
					return "no BreakMeter"
				end
				if J.Value / J.MaxValue > 0.6 then
					return string.format("posture broken (%d%%/60%%)", math.floor((J.Value / J.MaxValue) * 100))
				end
				if o("ShakyBlock") then
					return "ShakyBlock"
				end
				if o("CancelBlock") then
					return "CancelBlock"
				end
				return nil
			end
			local function X()
				if not h.entity then
					return false
				end
				if a.ibfc then
					return false
				end
				local J = V.LocalPlayer.Character
				if not J then
					return false
				end
				local Y = J:FindFirstChild("HumanoidRootPart")
				local J = h.entity:FindFirstChild("HumanoidRootPart")
				if not Y or not J then
					return false
				end
				local F = J.Position - Y.Position
				if F.Magnitude < 0.001 then
					return false
				end
				local J = F.Unit
				local F = Y.CFrame.LookVector
				local Y = F:Dot(J)
				return Y < 0
			end
			-- warn("[PXP] cparry=" .. tostring(B.cparry()) .. " nfdb=" .. tostring(a.nfdb) .. " cdodge=" .. tostring(B.cdodge()) .. " dashRoll=" .. tostring(O)) -- TRACE
			if B.cparry() then
				if a.nfdb or not B.cdodge() or not O then
					-- warn("[PXP] FIRING DEFLECT") -- TRACE
					s.invoke(s.BLOCK_TYPE_DEFLECT, "Defender_Deflect", nil)
					C(a, "Parry fired.")
					if K.rollCancel and B.cdodge() then
						task.spawn(function()
							local O = os.clock()
							repeat
								task.wait()
							until Q:HasEffect("Parried") or os.clock() - O > 1
							if Q:HasEffect("Parried") then
								task.wait(K.rollCancelDelay)
								M.dodge(S.new())
							end
						end)
					end
					return
				end
				C(a, "Action type 'Parry' replaced to 'Dodge' type.")
				return M.dodge(K)
			end
			local O = d()
			local S = E()
			local d = x()
			if not d and X() then
				d = "attacker is behind us \226\128\148 can't block a back-hit"
			end
			local E = O == "Knocked" or O == "Carried"
			local x = E or d ~= nil
			local E = D(x)
			if O then
				C(a, "Parry unavailable \226\128\148 %s. Trying fallbacks\226\128\166", O)
			end
			local x = Z.expectToggleValue("DeflectBlockFallback") and not a.nbfb and B.cblock() and not X()
			local J = B.cvent() and Z.expectToggleValue("VentFallback") and not a.nvfb and not a.rpue and h.__type ~= "Part"
			local Y = B.cdodge() and Z.expectToggleValue("RollOnParryCooldown") and not a.ndfb
			local function Z()
				M.dodge(K)
				C(a, "Action type 'Parry' fallback to 'Dodge' type.")
				return true
			end
			local function F()
				M.vent()
				C(a, "Action type 'Parry' fallback to 'Vent' type.")
				return true
			end
			local function c()
				if X() then
					if B.cdodge() and not Q:HasEffect("Action") and not Q:HasEffect("MobileAction") and not Q:HasEffect("Carried") and not Q:HasEffect("Pinned") and not Q:HasEffect("Knocked") then
						M.dodge(K)
						C(a, "Action type 'Block' switched to 'Dodge' \226\128\148 attacker behind us.")
						return true
					end
					return false
				end
				s.invoke(s.BLOCK_TYPE_NORMAL, "Defender_BlockFallback", a.bfht)
				C(a, "Action type 'Parry' fallback to 'Block' type.")
				local function z(W, k)
					s.stop("Defender_StartBlock")
					s.stop("Defender_BlockFallback")
					C(a, "Block cancelled \226\128\148 %s.", W)
					if not k and B.cparry() then
						s.invoke(s.BLOCK_TYPE_DEFLECT, "Defender_Deflect", nil)
						C(a, "Switched to parry fallback.")
						return
					end
					if B.cdodge() and not Q:HasEffect("Action") and not Q:HasEffect("MobileAction") and not Q:HasEffect("Carried") and not Q:HasEffect("Pinned") and not Q:HasEffect("Knocked") then
						M.dodge(K)
						C(a, "Switched to dodge fallback.")
						return
					end
					C(a, "Couldn't fall back from cancelled block \226\128\148 parry=%s dodge=%s", tostring(B.cparry()), D() or "ok")
				end
				task.spawn(function()
					local M = os.clock()
					local K = false
					while true do
						local D = Q:HasEffect("Blocking")
						if D then
							K = true
						end
						if K and not D then
							return
						end
						if not K and (os.clock() - M) > 0.5 then
							return
						end
						if B.cparry() then
							s.stop("Defender_BlockFallback")
							s.invoke(s.BLOCK_TYPE_DEFLECT, "Defender_Deflect", nil)
							C(a, "Parry recovered during block \226\128\148 switching to parry.")
							return
						end
						if X() then
							z("attacker moved behind us", true)
							return
						end
						local s = false
						if o("CancelBlock") then
							s = true
						else
							local Q = V.LocalPlayer and V.LocalPlayer.Character
							local V = Q and Q:FindFirstChild("BreakMeter")
							if V and V.MaxValue > 0 and (V.Value / V.MaxValue) > 0.6 then
								s = true
							end
						end
						if s then
							z("block genuinely lost (posture/CancelBlock)")
							return
						end
						task.wait()
					end
				end)
				return true
			end
			if h.__type == "Animation" and h.entity then
				local s = h.entity:FindFirstChild("HumanoidRootPart")
				if s then
					local V = b.new(s, a)
					V.spredict = false
					V.action = P
					V.entity = h.entity
					V.visualize = false
					V:ucache()
					if not h:hc(V, nil) then
						return C(a, "Fallback skipped \226\128\148 not in attacker hitbox.")
					end
				end
			end
			local h = {{x, c}, {Y, Z}, {J, F}}
			for Z, Z in ipairs(h) do
				if Z[1] and Z[2]() then
					return
				end
			end
			return C(a, "No reaction fired. Parry: %s. Block: %s. Dodge: %s. Vent: %s.", O or "available but not used", d or "available but didn't fire", E or "available but didn't fire", S or "available but didn't fire")
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8,[9]=c9,[10]=c10,[11]=c11})
	end)(Configuration, v2955, players21, v2954, v2970, v2946, v193, f874, f872, v2960, v2945, v2949)
	-- NOTE: intentionally left empty. The real body walks self.markers/self.tasks, but its only
	-- caller is the "BlockedSafeInputUserMoves" input-blocking feature, which this build does not ship.
	function t4296.blocking()
	end

	function t4296:mark(p645)
		self.tasks[#self.tasks + 1] = p645
	end

	function t4296:clhook()
		local _ = next
		local rhook = self.rhook
		local v2982 = nil
		while true do
			local v2983
			v2982, v2983 = next(rhook, v2982)
			if v2982 == nil then
				break
			end
			if self[v2982] then
				self[v2982] = v2983
			end
		end
		self.rhook = {}
	end

	t4296.cleanForTiming = (function(c0)
		return (function(h)
		local O = h[0]
		return function(h, S)
			if not S then
				return
			end
			for Z, C in next, h.tasks do
				if C.timing ~= S then
					continue
				end
				if C.forced then
					continue
				end
				if C.identifier == "Start Crouch" or C.identifier == "End Crouch" or C.identifier == "Start Slide" or C.identifier == "End Slide" then
					continue
				end
				C:cancel()
				h.tasks[Z] = nil
				if C.identifier == "End Block" or C.identifier == "Start Block" then
					O.stop("Defender_StartBlock")
					O.stop("Defender_Deflect")
					O.stop("Defender_BlockFallback")
				end
			end
		end
	end)({[0]=c0})
	end)(v2954)
	t4296.clean = (function(c0)
		return (function(h)
		local O = h[0]
		return function(h)
			local S = false
			for Z, Z in next, h.tasks do
				if Z.timing and Z.timing.duih and coroutine.status(Z.thread) ~= "dead" then
					S = true
					break
				end
			end
			for Z, C in next, h.tasks do
				if C.forced then
					continue
				end
				if C.identifier == "Start Crouch" or C.identifier == "End Crouch" or C.identifier == "Start Slide" or C.identifier == "End Slide" then
					continue
				end
				if C.timing and C.timing.duih then
					continue
				end
				C:cancel()
				h.tasks[Z] = nil
				if C.identifier ~= "End Block" and C.identifier ~= "Start Block" then
					continue
				end
				O.stop("Defender_StartBlock")
				O.stop("Defender_Deflect")
				O.stop("Defender_BlockFallback")
			end
			h:clhook()
			if not S then
				h.tmaid:clean()
			end
			h.markers = {}
			h.hmaid:clean()
			h.afeinted = false
			h._lastParryFired = nil
		end
	end)({[0]=c0})
	end)(v2954)
	t4296.module = (function(c0,c1)
		return (function(h)
		local O = h[1]
		local S = h[0]
		return function(h, Z, ...)
			local C = S.modules[(Z.smod)]
			if not C then
				return h:notify(Z, "No module '%s' found.", (Z.smod))
			end
			local S = string.format("Defender_RunModule_%s", (Z.smod))
			if not Z.smn then
				h:notify(Z, "Running module '%s' on timing.", (Z.smod))
			end
			h.tmaid:mark(O.spawn(S, C, h, Z, ...))
		end
	end)({[0]=c0,[1]=c1})
	end)(v2952, TaskSpawner)
	t4296.prediction = (function(c0,c1,c2,c3,c4)
		return (function(h)
		local O = h[4]
		local S = h[2]
		local Z = h[0]
		local C = h[3]
		local s = h[1]
		return function(h, V, b)
			if (V.smod) == "Throw" then
				return
			end
			if not S:GetPlayerFromCharacter(h.entity) then
				return
			end
			task.wait(0.1)
			local Q = Z.new(b, V)
			Q.skipFailureRate = true
			Q.visualize = false
			if not h:valid(Q) then
				return
			end
			if h.__type == "Animation" and h.track and h:stopped(h.track, V) then
				return
			end
			local Z = S.LocalPlayer
			local Q = Z and Z.Character
			local d = Z and Z:FindFirstChild("Backpack")
			local Z = d and d:FindFirstChild("Mantra:PredictionIntelligence{{Prediction}}")
			if not Q then
				return
			end
			local d = O()
			if not d then
				return
			end
			local function O(M)
				return C(d, M)
			end
			local C = h.entity and S:GetPlayerFromCharacter(h.entity)
			if C and (O("AutoParry") or O("DodgedFrame")) then
				return
			end
			if h.entity and h.__type == "Animation" then
				local O = h.entity:FindFirstChild("HumanoidRootPart")
				if not O then
					return
				end
				local S = s.new(O, V)
				S.spredict = not V.duih and not V.dp
				S.ptime = h:fsecs(V)
				S.action = b
				S.entity = h.entity
				S.visualize = false
				S:ucache()
				if not h:hc(S, nil) then
					return
				end
			end
			if not Z then
				return
			end
			local O = false
			for S, S in next, d.Effects do
				if S.Class == "ToolLockCD" and S.index and S.index.Value and tostring(S.index.Value):find("PredictionIntelligence") then
					O = true
					break
				end
			end
			if O then
				return
			end
			local O = Q:FindFirstChild("CharacterHandler") and Q.CharacterHandler:FindFirstChild("Requests") and Q.CharacterHandler.Requests:FindFirstChild("ActivateMantra")
			if not O then
				return
			end
			O:FireServer(Z)
			h:notify(V, ("Action 'Parry' replaced with 'Prediction' mantra."))
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
	end)(v2959, v2945, players21, f874, f872)
	t4296.punishment = (function(c0,c1,c2,c3,c4,c5)
		return (function(h)
		local O = h[2]
		local S = h[5]
		local Z = h[1]
		local C = h[0]
		local s = h[4]
		local V = h[3]
		return function(h, b, Q)
			if (b.smod) == "Throw" then
				return
			end
			if not O:GetPlayerFromCharacter(h.entity) then
				return
			end
			task.wait(0.1)
			local d = S.new(Q, b)
			d.skipFailureRate = true
			d.visualize = false
			if not h:valid(d) then
				return
			end
			if h.__type == "Animation" and h.track and h:stopped(h.track, b) then
				return
			end
			local S = O.LocalPlayer
			local d = S and S.Character
			local M = S and S:FindFirstChild("Backpack")
			local S = M and M:FindFirstChild("Mantra:RevengeWeaponHeavy{{Punishment}}")
			if not d then
				return
			end
			local B = V()
			if not B then
				return
			end
			local V = Z.expectOptionValue("MantraSubstitution") or {}
			if V["Prediction"] then
				local Z = M and M:FindFirstChild("Mantra:PredictionIntelligence{{Prediction}}")
				if Z then
					local Z = false
					for V, V in next, B.Effects do
						if V.Class == "ToolLockCD" and V.index and V.index.Value and tostring(V.index.Value):find("PredictionIntelligence") then
							Z = true
							break
						end
					end
					if not Z then
						return
					end
				end
			end
			local function Z(V)
				return C(B, V)
			end
			if Z("AbsorbCharge") then
				return
			end
			local C = h.entity and O:GetPlayerFromCharacter(h.entity)
			if C and (Z("AutoParry") or Z("DodgedFrame")) then
				return
			end
			if h.entity and h.__type == "Animation" then
				local O = h.entity:FindFirstChild("HumanoidRootPart")
				if not O then
					return
				end
				local Z = s.new(O, b)
				Z.spredict = not b.duih and not b.dp
				Z.ptime = h:fsecs(b)
				Z.action = Q
				Z.entity = h.entity
				Z.visualize = false
				Z:ucache()
				if not h:hc(Z, nil) then
					return
				end
			end
			if not S then
				return
			end
			local O = false
			for Z, Z in next, B.Effects do
				if Z.Class == "ToolLockCD" and Z.index and Z.index.Value and tostring(Z.index.Value):find("RevengeWeaponHeavy") then
					O = true
					break
				end
			end
			if O then
				return
			end
			local O = d:FindFirstChild("CharacterHandler") and d.CharacterHandler:FindFirstChild("Requests") and d.CharacterHandler.Requests:FindFirstChild("ActivateMantra")
			if not O then
				return
			end
			O:FireServer(S)
			h:notify(b, ("Action 'Parry' replaced with 'Punishment' mantra."))
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5})
	end)(f874, Configuration, players21, f872, v2945, v2959)
	t4296.afeint = (function(c0,c1,c2,c3,c4,c5,c6,c7)
		return (function(h)
		local O = h[0]
		local S = h[6]
		local Z = h[4]
		local C = h[3]
		local s = h[2]
		local V = h[1]
		local b = h[7]
		local Q = h[5]
		return function(h, d, M, B, o, a)
			local function P(...)
				if o then
					return
				end
				return h:notify(...)
			end
			local K = b()
			if K and V(K, "ParryCool") then
				return P(d, "Auto feint blocked \226\128\148 ParryCool still alive (trade window).")
			end
			local K = Q.lAnimFaction
			if not K then
				return P(d, "Auto feint blocked because there is no local first action.")
			end
			local D = Q.lAnimTimestamp
			if not D then
				return P(d, "Auto feint blocked because there is no last animation timestamp.")
			end
			if a and math.abs(D - a) > 0.005 then
				return P(d, "Auto feint blocked \226\128\148 local action changed since schedule (was %.3f, now %.3f).", a, D)
			end
			if not Q.cfeint() then
				return P(d, "Auto feint blocked because we are unable to feint.")
			end
			local Q = s.expectOptionValue("AutoFeintFilter")
			if type(Q) ~= "table" or not (Q["M1s"] or Q["Mantras"] or Q["Criticals"]) then
				Q = { M1s = true, Mantras = true }
			end
			if Q then
				local a = b()
				if a then
					local E = a:FindEffect("LightAttack") or a:FindEffect("MidAttack")
					local x = a:FindEffect("UsingSpell") or a:FindEffect("CastingSpell")
					local X = a:FindEffect("UsingCritical")
					local a = false
					if E and Q["M1s"] then
						a = true
					end
					if x and Q["Mantras"] then
						a = true
					end
					if X and Q["Criticals"] then
						a = true
					end
					if not a then
						return P(d, "Auto feint blocked by filter (not attacking with allowed type).")
					end
				end
			end
			local Q = (K:when() - (os.clock() - D)) - O.sdelay()
			local a = M:when() - (os.clock() - B)
			local E = s.expectOptionValue("AutoFeintType")
			if E ~= "Aggressive" then
				if not d.ha and a > Q then
					return P(d, "Auto feint blocked because enemy action (%.2fs, %.2fs) would not hit before local animation ends (%.2fs, %.2fs, %.2fs).", a, (os.clock() - B), Q, K:when(), (os.clock() - D))
				end
			end
			local s = 0.06
			if E ~= "Aggressive" then
				local Q = 2 * O.sdelay() + s
				if a < Q then
					return P(d, "Auto feint blocked \226\128\148 only %.0fms until hit, need %.0fms for feint+parry chain.", a * 1000, Q * 1000)
				end
			end
			if h.__type == "Animation" and h.track and not h.track.IsPlaying then
				return P(d, "Auto feint blocked because attacker animation stopped playing.")
			end
			local O = (os.clock() - B) >= M:when()
			if O then
				return P(d, "Auto feint blocked because action is already done.")
			end
			local O = b()
			if O and V(O, "ParryCool") then
				return P(d, "Auto feint blocked \226\128\148 we just parried (ParryCool active).")
			end
			if h._lastParryFired and (os.clock() - h._lastParryFired) < 1 then
				return P(d, "Auto feint blocked \226\128\148 defender already fired its parry %.2fs ago.", os.clock() - h._lastParryFired)
			end
			local O = S.new(M, d)
			O.sstun = true
			O.notify = false
			O.visualize = false
			if not h:valid(O) then
				return P(d, "Auto feint failed because action is not valid.")
			end
			if h.__type == "Animation" and h.entity then
				local O = h.entity:FindFirstChild("HumanoidRootPart")
				if O then
					local S = Z.new(O, d)
					S.spredict = false
					S.action = M
					S.entity = h.entity
					S.visualize = false
					S:ucache()
					if not h:hc(S, nil) then
						return P(d, "Auto feint skipped \226\128\148 not in attacker hitbox.")
					end
				end
			end
			if not h.ifeinted then
				h:notify(d, "Auto feint executed.")
			end
			if not o then
				h.afeinted = true
			else
				h.ifeinted = true
			end
			C.feint()
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7})
	end)(v2948, f874, Configuration, v2946, v2945, v2955, v2959, f872)
	t4296.action = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8)
		return (function(h)
		local O = h[0]
		local S = h[7]
		local Z = h[2]
		local C = h[3]
		local s = h[8]
		local V = h[6]
		local b = h[5]
		local Q = h[4]
		local d = h[1]
		return function(self, timing, action)
			if timing.umoa and self.__type == "Animation" then
				timing.et = action["_when"]
			end
			if timing.nbfb then
				local o = self.track or "no-track"
				if self._lastAutoUnblockTrack ~= o then
					local a = b()
					if a and a:HasEffect("Blocking") then
						local b = rdelay.getRemote("Unblock")
						if b then
							self._lastAutoUnblockTrack = o
							task.spawn(function()
								b:FireServer()
							end)
							self:notify(timing, "Auto-unblock fired \226\128\148 incoming unblockable move.")
						end
					end
				end
			end
			action._scheduledTrack = self.track
			action._scheduledAt = os.clock()
			if timing.umoa or action.cbm then
				action["_type"] = (action["_type"])
				action["name"] = (action["name"])
				action["_when"] = (action["_when"])
				action["hitbox"] = Vector3.new((action["hitbox"].X), (action["hitbox"].Y), (action["hitbox"].Z))
			end
			local rdelay = d.rdelay()
			local b = 0
			local o = action:when()
			local a = action._type
			local P = (a)
			local K = Q.new(a, function()
				return o - rdelay - d.sdelay() - b
			end, timing.punishable, timing.after, self.handle, self, timing, action, os.clock())
			K.timing = timing
			K.blockInputAction = action -- FIX: reserved for Spam-Safe; keep .action exclusive to Auto Feint task handling.
			if timing.forced or timing.duih then
				K.forced = true
			end
			self:mark(K)
			local D = P == v193 or P == "Dodge"
			local S = O.expectOptionValue("MantraSubstitution") or {}
			if S["Prediction"] and D then
				local P = Q.new("Prediction", function()
					return o - rdelay - d.sdelay() - b - 0.2
				end, timing.punishable, timing.after, self.prediction, self, timing, action, os.clock())
				P.timing = timing
				self:mark(P)
			end
			if S["Punishment"] and D then
				local S = Q.new("Punishment", function()
					return o - rdelay - d.sdelay() - b - 0.2
				end, timing.punishable, timing.after, self.punishment, self, timing, action, os.clock())
				S.timing = timing
				self:mark(S)
			end
			if O.expectToggleValue("AutoFeint") and not timing.duih and action._when > 0 and self.__type == "Animation" and a ~= s then
				local O = Z.lAnimTimestamp
				local S = Q.new(a, function()
					return 0
				end, timing.punishable, timing.after, self.afeint, self, timing, action, os.clock(), true, O)
				S.timing = timing
				self:mark(S)
				local Z = Q.new(a, function()
					return (o - rdelay - d.sdelay() - b) / 2
				end, timing.punishable, timing.after, self.afeint, self, timing, action, os.clock(), false, O)
				Z.timing = timing
				self:mark(Z)
				local O = K.linkedTasks or {}
				O[#O + 1] = S
				O[#O + 1] = Z
				K.linkedTasks = O
			end
			self._lastScheduledAction = K
			if not (timing and timing.silent) then
				if not v201 or v201 == "tester" then
					self:notify(timing, "Added action '%s' (%.2fs) with ping '%.2f' (changing) subtracted.", (action.name), action:when(), d.rtt())
				else
					self:notify(timing, "Added action '%s' ([redacted]) with ping '%.2f' (changing) subtracted.", (action.name), d.rtt())
				end
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8})
	end)(Configuration, v2948, v2955, v201, v2957, f872, v2947, v193, "End Block")
	function t4296.actions(self, timing) -- FIX: reconstruction wrapped each action in pcall; the original does not, and swallowing errors here hid real failures
		if not timing or not timing.actions then
			return
		end
		for _, act in next, timing.actions:get() do
			self:action(timing, act)
		end
	end
	t4296.fastFire = (function(c0)
		return (function(h)
		local O = h[0]
		return function(h, S)
			if not S or not S.actions then
				return
			end
			for Z, Z in next, S.actions:get() do
				if (Z._type) == v193 then
					pcall(function()
						h:parry(S, Z)
					end)
					return
				end
			end
		end
	end)({[0]=c0})
	end)(v193)

	function t4296:hook(key88, p646)
		if self.rhook[key88] then
			Logger.warn("Cannot hook '%s' because it is already hooked.", key88)
			return false, nil
		end
		local v2985 = self[key88]
		if typeof(v2985) ~= "function" then
			Logger.warn("Cannot hook '%s' because it is not a function.", key88)
			return false, nil
		end
		self[key88] = p646
		self.rhook[key88] = v2985
		Logger.warn("Hooked '%s' with new function.", key88)
		return true, v2985
	end

	function t4296:detach()
		self:clean()
		self.maid:clean()
		self.hmaid:clean()
	end

	function t4296.new()
		local v2986 = setmetatable({}, t4296)
		v2986.tasks = {}
		v2986.rhook = {}
		v2986.tmaid = Maid.new()
		v2986.maid = Maid.new()
		v2986.hmaid = Maid.new()
		v2986.uids = 0
		v2986.markers = {}
		v2986.lvisualization = os.clock()
		v2986.afeinted = false
		v2986.ifeinted = false
		return v2986
	end

	return t4296
