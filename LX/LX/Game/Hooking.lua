	LPH_ATTRIBUTES(VM(NONE)) -- FIX: No Fog and related client hooks must remain readable/non-virtualized.
	local t952 = {}
	local t953 = p489("Utility/Configuration")
	local v1767 = p489("Game/Objects/DodgeOptions")
	local v1768 = p489("Game/InputClient")
	local v1769 = p489("Game/KeyHandling")
	local v1770 = p489("Game/LeaderboardClient")
	local Logger = p489("Utility/Logger")
	local v1772 = p489("Features/Game/MantraSilentAim")
	local v1773 = p489("Utility/Perf")
	local v1774 = p489("Features/Game/Spoofing")
	local v1775 = p489("Features/Combat/StateListener")
	local TaskSpawner = p489("Utility/TaskSpawner")
	local t954 = p489("Utility/Builtins")
	local pcall11 = t954.pcall
	local v1777 = t954.type
	local tostring3 = t954.tostring
	local select2 = t954.select
	local next3 = t954.next
	local players16 = game:GetService("Players")
	local replicatedStorage10 = game:GetService("ReplicatedStorage")
	local logService = game:GetService("LogService")
	local lighting = game:GetService("Lighting")
	local RunService = "RunService"
	game:GetService(RunService)
	local IsA2 = game.IsA
	RunService = nil
	local v1778, v1779
	local t955 = {}

	local function f748()
		if not v1778 then
			v1778 = p489("Features/Combat/Defense")
		end
		return v1778
	end

	local v1780 = t953._hc
	local v1781, v1782, v1783, v1784, v1785, v1786, v1787, v1788
	local v1789, v1790, v1791, v1792, v1793
	local v1794 = 0
	local v1795 = nil
	local v1796 = false
	local v1797 = false
	local v1798 = false
	local v1799 = false
	local v1800 = false
	local v1801, v1802, v1803, v1804
	if not v1780 then
		v1780 = {}
		v1781 = nil
		v1782 = nil
		v1783 = nil
		v1784 = nil
		v1785 = nil
		v1786 = nil
		v1787 = nil
		v1788 = nil
		v1789 = nil
		v1790 = nil
		v1791 = nil
		v1792 = nil
		v1793 = nil
		v1794 = 0
		v1795 = nil
		v1796 = false
		v1797 = false
		v1798 = false
		v1799 = false
		v1800 = false
		v1801 = nil
		v1802 = nil
		v1803 = nil
		v1804 = nil
	end
	t953._hc = v1780
	t953._indexHookActive = false
	t953._tickHookActive = false
	t953._newindexHookActive = false
	t953._namecallHookActive = false

	function t953._refreshHookCache()
		local v1805 = os.clock()
		local _hc2 = t953._hc
		if _hc2._t and v1805 - _hc2._t < 0.01 then
			return
		end
		_hc2._t = v1805
		local v1806
		v1806 = t953.expectToggleValue("InfoSpoofing") == true
		_hc2.InfoSpoofing = v1806
		local t956 = t953.expectOptionValue("VisualRemovalList")
		local v1807
		v1807 = v1777(t956) == "table"
		if v1807 then
			v1807 = t956["No Fog"] == true
		end
		_hc2.NoFog = v1807
		local v1808
		v1808 = t953.expectToggleValue("ModifyAmbience") == true
		_hc2.ModifyAmbience = v1808
		local t957 = t953.expectOptionValue("ActiveSpoofers")
		if not t957 then
			t957 = {}
		end
		local v1809
		v1809 = t957["Emote Spoofer"] == true
		_hc2.EmoteSpoofer = v1809
		local v1810
		v1810 = t953.expectToggleValue("SpoofOtherPlayers") == true
		_hc2.SpoofOtherPlayers = v1810
		local v1811
		v1811 = t953.expectToggleValue("StopGameLogging") == true
		_hc2.StopGameLogging = v1811
		local v1812
		v1812 = t953.expectToggleValue("AutoSprint") == true
		_hc2.AutoSprint = v1812
		local v1813
		v1813 = t953.expectToggleValue("AutoSprintDelay") == true
		_hc2.AutoSprintDelay = v1813
		local v1814
		v1814 = t953.expectToggleValue("AutoSprintOnCrouch") == true
		_hc2.AutoSprintOnCrouch = v1814
		local v1815
		v1815 = t953.expectToggleValue("NoClip") == true
		_hc2.NoClip = v1815
		local v1816
		v1816 = t953.expectToggleValue("Flight") == true
		_hc2.Flight = v1816
		local t958 = t953.expectOptionValue("EffectRemovalList")
		if v1777(t958) ~= "table" then
			t958 = nil
		end
		local v1817
		v1817 = not (t958 == nil)
		if v1817 then
			v1817 = t958["No Attacking Client Checks"] == true
		end
		_hc2.NoAttackingClientChecks = v1817
		local v1818
		v1818 = t953.expectToggleValue("NoFallDamage") == true -- FIX: include the dedicated Movement toggle in the hook cache
		if not v1818 and t958 then
			v1818 = t958["No Fall Damage"] == true
		end
		_hc2.NoFallDamage = v1818
		local v1819
		v1819 = t953.expectToggleValue("NoInsanityStuck") == true
		_hc2.NoInsanityStuck = v1819
		local InfoSpoofing = _hc2.InfoSpoofing
		if InfoSpoofing then
			local force = v1774
			if force then
				force = v1774.force
			end
			InfoSpoofing = not force
		end
		if not InfoSpoofing then
			InfoSpoofing = false
		end
		t953._indexHookActive = InfoSpoofing
		local AutoSprint = _hc2.AutoSprint
		if not AutoSprint then
			AutoSprint = false
		end
		t953._tickHookActive = AutoSprint
		local v1820 = _hc2.InfoSpoofing
		if not v1820 then
			v1820 = _hc2.NoFog
		end
		if not v1820 then
			v1820 = _hc2.ModifyAmbience
		end
		if not v1820 then
			v1820 = _hc2.EmoteSpoofer
		end
		if not v1820 then
			v1820 = _hc2.NoInsanityStuck
		end
		if not v1820 then
			v1820 = _hc2.NoClip
		end
		if not v1820 then
			v1820 = false
		end
		t953._namecallHookActive = v1820
		v1796 = t953._indexHookActive
		v1799 = t953._tickHookActive
		v1798 = t953._namecallHookActive
		v1800 = _hc2.NoInsanityStuck
		local v1821 = _hc2.InfoSpoofing
		if not v1821 then
			v1821 = _hc2.NoClip
			if v1821 then
				v1821 = _hc2.Flight
			end
		end
		if not v1821 then
			v1821 = _hc2.ModifyAmbience
		end
		if not v1821 then
			v1821 = false
		end
		t953._newindexHookActive = v1821
		v1797 = t953._newindexHookActive
	end

	local v1822 = 1
	local v1823 = 2

	local function f749(p490)
		local effectReplicator18 = replicatedStorage10:FindFirstChild("EffectReplicator")
		if not effectReplicator18 then
			return
		end
		local t959 = p489(effectReplicator18)
		if not t959 then
			return
		end
		local LocalPlayer21 = players16.LocalPlayer
		if not LocalPlayer21 then
			return
		end
		local backpack6 = LocalPlayer21:FindFirstChild("Backpack")
		if not backpack6 then
			return
		end
		local FindFirstChild7 = backpack6:FindFirstChild("Talent:Flow State")
		if not FindFirstChild7 then
			return
		end
		local activateRt = FindFirstChild7:FindFirstChild("ActivateRt")
		if not activateRt then
			return
		end
		local v1824 = false
		local v1825 = false
		local v1826 = false
		local v1827 = false
		local f750 = next3
		local Effects2 = t959.Effects
		local v1828 = nil
		while true do
			local v1829
			v1828, v1829 = f750(Effects2, v1828)
			if v1828 == nil then
				break
			end
			local t960 = rawget(v1829, "index")
			if t960 then
				if t960.Class == "ToolCD" and t960.Value == "Talent: Flow State" then
					v1824 = true
				end
				if t960.Class:match("SHUpper") and t960.Class:match("CD") then
					v1825 = true
				end
				if t960.Class:match("SHDash") and t960.Class:match("CD") then
					v1826 = true
				end
				if t960.Class:match("SHGap") and t960.Class:match("CD") then
					v1827 = true
				end
			end
		end
		if v1824 then
			return
		end
		if t959:FindEffect("Sliding") and not t959:FindEffect("SlideAttackCD") and p490 == v1822 then
			Logger.warn("Detected 'Ankle Cutter' move.")
			activateRt:FireServer()
		end
		if t959:FindEffect("SHDash") and not v1826 and p490 == v1822 then
			Logger.warn("Detected 'Mayhem' move.")
			activateRt:FireServer()
		end
		if t959:FindEffect("AerialCD") and t959:FindEffect("LightAttack") and
			not (v1827 or p490 ~= v1822) then
			Logger.warn("Detected 'Relentless Hunt' move.")
			activateRt:FireServer()
		end
		if (t959:FindEffect("Sliding") or t959:FindEffect("ClientCrouch") or
			t959:FindEffect("Crouching")) and not (v1825 or p490 ~= v1823) then
			Logger.warn("Detected 'Rising Star' move.")
			activateRt:FireServer()
		end
	end

	local v1830 = 1
	local v1831 = 3
	local v1832 = 4
	local v1833 = 5

	local function f751(p491)
		local t961 = t953.expectOptionValue("ActionRollingActions")
		if not t961 then
			t961 = {}
		end
		local t962 = {
			[v1830] = t961["Roll On M1"],
			[v1831] = t961["Roll On Critical"],
			[v1832] = t961["Roll On Cast"],
			[v1833] = t961["Roll On Parry"]
		}
		if not t962[p491] then
			return
		end
		if p491 ~= v1832 then
			local effectReplicator19 = replicatedStorage10:FindFirstChild("EffectReplicator")
			if not effectReplicator19 then
				return
			end
			local v1834 = p489(effectReplicator19)
			if not v1834 then
				return
			end
			if not v1834:HasEffect("Equipped") then
				return
			end
			if v1834:HasEffect("Dodge") or v1834:HasEffect("Dodged") or v1834:HasEffect("NoRoll") then
				return
			end
		end
		if p491 == v1832 then
			local lMantraActivated = v1775.lMantraActivated
			if not lMantraActivated then
				return
			end
			if lMantraActivated.Name:match("Wisp") then
				return
			end
		end
		if v1795 then
			local v1835 = os.clock()
			local v1836 = v1795
			local v1837 = t953.expectOptionValue("ActionRollCooldown")
			if not v1837 then
				v1837 = 2
			end
			if v1835 - v1836 < v1837 then
				return
			end
		end
		v1795 = os.clock()
		if p491 ~= v1833 then
			task.wait(0.1)
		end
		local v1838 = v1767.new()
		v1838.rollCancel = true
		local v1839 = t953.expectOptionValue("ActionRollCancelDelay")
		if not v1839 then
			v1839 = 0.1
		end
		v1838.rollCancelDelay = v1839
		v1838.actionRolling = true
		Logger.warn("(%i) Performing action roll dodge.", p491)
		if p491 == v1832 then
			TaskSpawner.spawn("ActionRolling_CastDodge", v1768.dodge, v1838)
		else
			task.spawn(v1768.dodge, v1838)
		end
	end

	local function f752()
		local lAnimationValidTrack = v1775.lAnimationValidTrack
		if not lAnimationValidTrack then
			return (Logger.warn("No valid animation track for delayed feint."))
		end
		local lAnimFaction = v1775.lAnimFaction
		if not lAnimFaction then
			return (Logger.warn("No animation faction for delayed feint."))
		end
		if not lAnimationValidTrack.IsPlaying then
			return (Logger.warn("Non playing animation track for delayed feint."))
		end
		if not v1775.cfeint() then
			return (Logger.warn("Unable to feint for delayed feint."))
		end
		local lAnimTimestamp = v1775.lAnimTimestamp
		if not lAnimTimestamp then
			return (Logger.warn("No animation timestamp for delayed feint."))
		end
		local lAnimLatency = v1775.lAnimLatency
		if not lAnimLatency then
			return (Logger.warn("No animation latency for delayed feint."))
		end
		local v1840 = lAnimFaction:when() - (os.clock() - lAnimTimestamp) - lAnimLatency
		Logger.warn("Delaying for %.2f seconds before sending the feint remote.", v1840)
		task.wait(v1840)
	end

	local v1841 = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8)
		return (function(h)
		local O = h[1]
		local S = h[7]
		local Z = h[6]
		local C = h[3]
		local s = h[2]
		local V = h[8]
		local b = h[0]
		local Q = h[4]
		local d = h[5]
		return function(h, M)
			if d.expectToggleValue("AutoFlowState") and M == s and h ~= V then
				O(h)
			end
			if d.expectToggleValue("ActionRolling") and M == Z then
				C(h)
			end
			if d.expectToggleValue("DelayedFeints") and M == s and h == Q and S.lAnimationValidTrack then
				b()
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8})
	end)(f752, f749, 1, f751, 2, t953, 2, v1775, 4)

	local function f753()
		for index24 = 1, 60 do
			local t963, v1842
			v1842, t963 = pcall11(debug.getinfo, index24)
			if not (v1842 and t963) then
				break
			end
			if t963.source:match("InputClient") then
				return index24, t963
			end
		end
	end

	local function findClientPhysicsLevel()
		for level = 1, math.huge do
			local success, info = pcall11(debug.getinfo, level)
			if not (success and info) then
				break
			end
			if info.source:match("ClientPhysics") then
				return level, info
			end
		end
	end

	local function f754(p492)
		for _, value46 in pairs(p492:GetPlayingAnimationTracks()) do
			if value46.Animation and value46.Animation.Parent.Name == "Gestures" then
				value46:Stop()
			end
		end
	end

	local function f755(p493)
		local v1843 = replicatedStorage10:FindFirstChild("Assets")
		if v1843 then
			v1843 = v1843:FindFirstChild("Anims")
		end
		if v1843 then
			v1843 = v1843:FindFirstChild("Gestures")
		end
		if v1843 then
			v1843 = v1843:FindFirstChild(p493)
		end
		if not v1843 then
			return
		end
		local LocalPlayer22 = players16.LocalPlayer
		if not LocalPlayer22 then
			return
		end
		local Character30 = LocalPlayer22.Character
		if not Character30 then
			return
		end
		local humanoid2 = Character30:FindFirstChild("Humanoid")
		if not humanoid2 then
			return
		end
		local FindFirstChildWhichIsA4 = humanoid2:FindFirstChildWhichIsA("Animator")
		if not FindFirstChildWhichIsA4 then
			return
		end
		local effectReplicator20 = replicatedStorage10:FindFirstChild("EffectReplicator")
		if effectReplicator20 then
			effectReplicator20 = p489(effectReplicator20)
		end
		if not effectReplicator20 then
			return
		end
		if effectReplicator20:FindEffect("Gesturing") then
			return
		end
		local CreateEffect = effectReplicator20:CreateEffect("Action")
		local CreateEffect2 = effectReplicator20:CreateEffect("Gesturing")
		local CreateEffect3 = effectReplicator20:CreateEffect("MobileAction")
		local LoadAnimation = FindFirstChildWhichIsA4:LoadAnimation(v1843)
		f754(FindFirstChildWhichIsA4)
		LoadAnimation:Play()
		local v1844 = os.clock()
		while humanoid2.MoveDirection.Magnitude == 0 and
			not effectReplicator20:FindEffect("HitAnim") and
			not (effectReplicator20:FindEffect("Stun") or
				effectReplicator20:FindEffect("ShakyBlock")) and Character30.Parent and
			not (humanoid2.Health <= 0) and
			(LocalPlayer22.Character == Character30 and not (60 <= os.clock() - v1844)) do
			task.wait()
		end
		task.wait(0.5)
		CreateEffect:Remove()
		CreateEffect2:Remove()
		CreateEffect3:Remove()
		f754(FindFirstChildWhichIsA4)
	end

	local function f756(p494)
		local v1845 = t953.expectOptionValue("AmbienceColor")
		if not (t953.expectToggleValue("OriginalAmbienceColor") or not v1845) then
			return v1845
		end
		local v1846 = t953.expectOptionValue("OriginalAmbienceColorBrightness")
		if not v1846 then
			v1846 = 0
		end
		return (Color3.fromRGB(
			math.min(p494.R + v1846, 255),
			math.min(p494.G + v1846, 255),
			(math.min(p494.B + v1846, 255))
		))
	end

	local function f757(...)
		if checkcaller() then
			return (v1788(...))
		end
		t953._refreshHookCache()
		if t953._hc.StopGameLogging then
			return
		end
		return (v1788(...))
	end

	local function f758(...)
		if checkcaller() then
			return (v1789(...))
		end
		local v1847 = select2(...)
		if v1777(v1847) == "string" and v1847:find("No active profile annotation", 1, true) then
			return
		end
		t953._refreshHookCache()
		if t953._hc.StopGameLogging then
			return
		end
		return (v1789(...))
	end

	local function onGetLogHistory(...)
		local oldGetLogHistory = t952._oldGetLogHistory
		if not oldGetLogHistory then
			return
		end
		local result = oldGetLogHistory(...)
		if v1777(result) ~= "table" then
			return result
		end
		local filtered = {}
		local key = nil
		while true do
			local item
			key, item = next3(result, key)
			if key == nil then
				break
			end
			local message = v1777(item) == "table" and item.message or nil
			if v1777(message) ~= "string" or
				(not message:find("Lycoris Recode", 1, true) and not message:find("debug.profileEnd()", 1, true)) then
				filtered[#filtered + 1] = item
			end
		end
		return filtered
	end

	local function f759()
		local huge7 = math.huge
		for index25 = 1, huge7 do
			local t964, v1848
			v1848, t964 = pcall11(debug.getinfo, index25)
			if not (v1848 and t964) then
				break
			end
			if t964.source:match("InputClient") and not iscclosure(t964.func) then
				local v1849, v1850
				v1850, v1849 = pcall11(debug.getstack, index25)
				v1850 = v1850 and v1849 or debug.getstack(index25 - 1)
				return v1850
			end
		end
	end

	local function f760()
		local huge8 = math.huge
		for index26 = 1, huge8 do
			local t965, v1851
			v1851, t965 = pcall11(debug.getinfo, index26)
			if not (v1851 and t965) then
				break
			end
			if t965.source:match("InputClient") then
				return index26, t965
			end
		end
	end

	local v1852 = (function(c0,c1,c2,c3,c4,c5,c6)
		return (function(h)
		local O = h[1]
		local S = h[0]
		local Z = h[4]
		local C = h[5]
		local s = h[6]
		local V = h[3]
		local b = h[2]
		return function(...)
			if checkcaller() then
				return v1785(...)
			end
			if not S.expectToggleValue("AutoSprint") then
				return v1785(...)
			end
			local h, Q = Z()
			if not h or not Q then
				return v1785(...)
			end
			local h = C()
			if not h then
				return v1785(...)
			end
			local Z, C = O(debug.getconstant, Q.func, 1)
			if not Z then
				return v1785(...)
			end
			if C ~= "UserInputType" then
				return v1785(...)
			end
			if not table.find(h, "W") and not table.find(h, "A") and not table.find(h, "S") and not table.find(h, "D") then
				return v1785(...)
			end
			if S.expectToggleValue("AutoSprintDelay") then
				local h = S.expectOptionValue("AutoSprintDelayTime")
				if h and h > 0 then
					task.wait(h)
				end
			end
			local h = s:FindFirstChild("EffectReplicator")
			if not h then
				return v1785(...)
			end
			local O = V(h)
			if not O then
				return v1785(...)
			end
			if not S.expectToggleValue("AutoSprintOnCrouch") and O:HasEffect("ClientCrouch") then
				return v1785(...)
			end
			return -math.huge
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6})
	end)(t953, pcall11, v1785, p489, f760, f759, replicatedStorage10)
	local v1853 = (function(c0,c1,c2,c3,c4,c5)
		return (function(h)
		local O = h[2]
		local S = h[1]
		local Z = h[0]
		local C = h[3]
		local s = h[5]
		local V = h[4]
		return function(...)
			if checkcaller() then
				return v1787(...)
			end
			local h = O(2, ...)
			if typeof(h) == "table" then
				return error("InputClient - LarpantirXX")
			end
			if V.force or not Z._hc.InfoSpoofing then
				return v1787(...)
			end
			Z._refreshHookCache()
			local V = Z._hc
			local b = O(1, ...)
			if typeof(b) == "Instance" and typeof(h) == "string" then
				if h == "Value" then
					if b.Name == "SERVER_NAME" then
						return Z.expectOptionValue("SpoofedServerName")
					end
					if b.Name == "SERVER_REGION" then
						return Z.expectOptionValue("SpoofedServerRegion")
					end
					if b.Name == "SERVER_AGE" then
						return Z.expectOptionValue("SpoofedServerAge")
					end
				end
				if S(b, "Player") then
					local O = (b == s.LocalPlayer)
					if not O and V.SpoofOtherPlayers then
						if h == "DisplayName" then
							return "LarpantirX"
						end
						if h == "Name" then
							return "LarpantirX"
						end
						if h == "UserId" then
							return 0
						end
					end
				end
			end
			return v1787(...)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5})
	end)(t953, IsA2, select2, v1787, v1774, players16)
	local v1854 = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12)
		return (function(h)
		local O = h[11]
		local S = h[4]
		local Z = h[10]
		local C = h[9]
		local s = h[6]
		local V = h[5]
		local b = h[12]
		local Q = h[3]
		local d = h[1]
		local M = h[7]
		local B = h[8]
		local o = h[2]
		local a = h[0]
		return function(...)
			local h = a(1, ...)
			if C[h] then
				return s.warn("(%s) Anticheat is referencing a ban remote.", h.Name)
			end
			local C = getnamecallmethod()
			if C == "Raycast" and d.expectToggleValue("NoClip") == true then
				local callingScript = getcallingscript()
				local _, info = findClientPhysicsLevel()
				if callingScript and callingScript.Name == "ClientPhysics" and info then
					if info.name == "" then
						return false
					end
				end
			end
			if v1800 and C == "Play" then
				local s = shared.LarpantirX_InsanityStuckAnimIDs
				if s then
					local B, P = S(function()
						return h.Animation
					end)
					if B and P then
						local B, K = S(function()
							return O(P.AnimationId)
						end)
						if B and s[K] then
							return
						end
					end
				end
			end
			if C ~= "Create" and C ~= "GetAttribute" and C ~= "FireServer" then
				return v1783(...)
			end
			if not o.calling and checkcaller() then
				return v1783(...)
			end
			if typeof(h) ~= "Instance" then
				return v1783(...)
			end
			local O = h.Name
			d._refreshHookCache()
			local S = d._hc
			if C == "Create" then
				local s = a(4, ...)
				if typeof(s) == "table" then
					if s["FogStart"] and s["FogEnd"] and S.NoFog then
						s["FogStart"] = 9000000000
						s["FogEnd"] = 9000000000
					end
					if s["Ambient"] and S.ModifyAmbience then
						s["Ambient"] = Q(s["Ambient"])
					end
					if s["Density"] and S.NoFog then
						s["Density"] = 0
					end
					return v1783(...)
				end
			end
			if S.InfoSpoofing then
				local s = a(2, ...)
				if typeof(s) == "string" and C == "GetAttribute" and not b.force then
					local C = M.LocalPlayer.Character
					local b = game.FindFirstChild(C, "Humanoid")
					local Q = true
					if C and b and (h.Parent == C or h.Parent == b) then
						Q = false
					end
					if Q and not S.SpoofOtherPlayers then
						return v1783(...)
					end
					if s == "FirstName" then
						return Q and "LarpantirX" or d.expectOptionValue("SpoofedFirstName")
					end
					if s == "LastName" then
						return Q and "On Top" or d.expectOptionValue("SpoofedLastName")
					end
					if s == "CharacterName" then
						local h = d.expectOptionValue("SpoofedFirstName") .. " " .. d.expectOptionValue("SpoofedLastName")
						return Q and "LarpantirX" or h
					end
					if s == "Guild" then
						return Q and "discord.gg/LarpantirX" or d.expectOptionValue("SpoofedGuild")
					end
					if s == "GuildRich" then
						return Q and "discord.gg/LarpantirX" or d.expectOptionValue("SpoofedGuildName")
					end
				end
			end
			if O == "Gesture" and S.EmoteSpoofer and typeof(a(2, ...)) == "string" then
				return Z(a(2, ...))
			end
			return v1783(...)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8,[9]=c9,[10]=c10,[11]=c11,[12]=c12})
	end)(
		select2,
		t953,
		v1770,
		f756,
		pcall11,
		v1783,
		Logger,
		players16,
		v1800,
		t955,
		f755,
		tostring3,
		v1774
	)
	local v1855 = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13)
		return (function(h)
		local O = h[0]
		local S = h[11]
		local Z = h[9]
		local C = h[8]
		local s = h[10]
		local V = h[6]
		local b = h[13]
		local Q = h[3]
		local d = h[4]
		local M = h[2]
		local B = h[12]
		local o = h[1]
		local a = h[7]
		local P = h[5]
		return function(h, ...)
			if B[h] then
				return C.warn("(%s) Anticheat is calling a unreliable ban remote.", h.Name)
			end
			local B = Q
			local Q = os.clock()
			if not B._rcTime or (Q - B._rcTime > 2) then
				B._rcTime = Q
				B._rcLC = B.getRemote("LeftClick")
				B._rcCC = B.getRemote("CriticalClick")
				B._rcFC = B.getRemote("FeintClick")
				B._rcOA = B.getRemote("OffhandAttack")
			end
			local Q = nil
			if B._rcCC and h == B._rcCC then
				Q = s
			elseif B._rcLC and h == B._rcLC then
				Q = d
			elseif (B._rcFC and h == B._rcFC) or (B._rcOA and h == B._rcOA) then
				Q = V
			end
			if Q and Z.expectToggleValue("EnableAutoDefense") and Z.expectToggleValue("BlockInput") then
				local defense = O()
				local attackInput = (B._rcLC and h == B._rcLC) or
					(B._rcCC and h == B._rcCC) or
					(B._rcOA and h == B._rcOA)
				if attackInput and defense and M(defense.shouldBlockM1) == "function" and defense.shouldBlockM1() then
					C.warn("Attack input suppressed \226\128\148 BlockInput mode active.") -- FIX: suppress only attack remotes; FeintClick must pass so Auto Feint can cancel our swing.
					return
				end
			end
			if Q == d and Z.expectToggleValue("AutoFeint") then
				local Z = O()
				if Z and M(Z.tryFeintAllPending) == "function" then
					S(Z.tryFeintAllPending)
				end
			end
			if Q then
				P(Q, b)
				local O = v1782(h, ...)
				P(Q, o)
				return O
			end
			return v1782(h, ...)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8,[9]=c9,[10]=c10,[11]=c11,[12]=c12,[13]=c13})
	end)(f748, 2, v1777, v1769, 1, v1841, 2, v1782, Logger, t953, 3, pcall11, t955, 1)
	local v1856 = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17)
		return (function(h)
		local O = h[17]
		local S = nil  -- FIX: mutable box; capture arg was spurious
		local Z = h[10]
		local C = h[9]
		local s = h[5]
		local V = h[11]
		local b = h[3]
		local Q = h[1]
		local d = h[0]
		local M = h[14]
		local B = h[7]
		local o = h[12]
		local a = h[16]
		local P = h[13]
		local K = h[2]
		local D = h[4]
		local E = h[6]
		local x = h[8]
		return function(h, X, ...)
			if B == nil and h.Name == "ActivateMantra" then
				B = h
			end
			if h == B then
				K.lMantraActivated = X
				K.lMantraActiveTick = os.clock()
				if E.expectToggleValue("EnableAutoDefense") and E.expectToggleValue("BlockInput") then
					local K = s()
					if K and C(K.shouldBlockMantra) == "function" and K.shouldBlockMantra() then
						o.warn("Mantra cast suppressed \226\128\148 BlockInput mode active.")
						return
					end
				end
				if E.expectToggleValue("AutoFeint") then
					local K = s()
					if K and C(K.tryFeintAllPending) == "function" then
						a(K.tryFeintAllPending)
					end
				end
				Q(d, M)
				local C = V.getOverrideData()
				local s
				if C and C.Hit and C.Target and C.UnitRay then
					o.warn("[MantraSilentAim] Injecting silent aim override into ActivateMantra.")
					s = v1781(h, X, C.Hit, C.Target, C.UnitRay)
				else
					s = v1781(h, X, ...)
				end
				Q(d, x)
				return s
			end
			if O[h] then
				return o.warn("(%s) Anticheat is calling a ban remote.", h.Name)
			end
			local O = Z
			local Z = os.clock()
			if not O._rcBTime or (Z - O._rcBTime > 2) then
				O._rcBTime = Z
				O._rcBL = O.getRemote("Block")
			end
			local Z = nil
			if O._rcBL and h == O._rcBL then
				Z = P
			end
			if Z then
				Q(Z, M)
				local O = v1781(h, X, ...)
				Q(Z, x)
				return O
			end
			if not S then
				local O = b:FindFirstChild("Requests")
				if O then
					S = O:FindFirstChild("UpdateMouse")
				end
			end
			if S and h == S then
				local O = V.getSpoofedMousePosition()
				if O then
					local S = buffer.create(24)
					buffer.writef64(S, 0, O.X)
					buffer.writef64(S, 8, O.Y)
					buffer.writef64(S, 16, O.Z)
					return v1781(h, S)
				end
				return v1781(h, X, ...)
			end
			return v1781(h, X, ...)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8,[9]=c9,[10]=c10,[11]=c11,[12]=c12,[13]=c13,[14]=c14,[15]=c15,[16]=c16,[17]=c17})
	end)(
		4,
		v1841,
		v1775,
		replicatedStorage10,
		v1781,
		f748,
		t953,
		nil,
		2,
		v1777,
		v1769,
		v1772,
		Logger,
		5,
		1,
		RunService,
		pcall11,
		t955
	)
	local v1857 = (function(c0,c1,c2,c3,c4,c5)
		return (function(h)
		local O = h[5]
		local S = h[4]
		local Z = h[3]
		local C = h[1]
		local s = h[0]
		local V = h[2]
		return function(...)
			if checkcaller() then
				return v1784(...)
			end
			local h = Z(1, ...)
			local b = Z(2, ...)
			local Q = Z(3, ...)
			if typeof(h) ~= "Instance" then
				return v1784(...)
			end
			s._refreshHookCache()
			local Z = s._hc
			if Z.InfoSpoofing then
				if game.IsA(h, "TextLabel") and b == "Text" and not S.force then
					if h.Name == "Slot" and h.Parent.Name == "CharacterInfo" then
						return v1784(h, b, s.expectOptionValue("SpoofedSlotString"))
					end
					if h.Name == "GameVersion" then
						return v1784(h, b, s.expectOptionValue("SpoofedGameVersion"))
					end
					if h.Name == "Date" then
						return v1784(h, b, s.expectOptionValue("SpoofedDateString"))
					end
				end
			end
			if Z.NoClip and Z.Flight then
				if b == "ActiveController" then
					if h.Parent then
						local S = h:FindFirstChild("AirController")
						return v1784(h, b, S or Q)
					end
				end
			end
			if b == "Ambient" then
				if h == V and Z.ModifyAmbience then
					return v1784(h, b, O(Q))
				end
			end
			return v1784(...)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5})
	end)(t953, v1784, lighting, select2, v1774, f756)

	local function f761(...)
		if select2(...) == "EEKEWAEJIWAJDOIWAJDIOJAWDIOJAWODJOAIW" then
			Logger.warn("Crash was attempted.")
			return (coroutine.yield())
		end
		if v1768.sprintFunctionCache and v1768.rollFunctionCache then
			return (v1786(...))
		end
		if os.clock() - v1794 <= 0.5 then
			return (v1786(...))
		end
		local t966, v1858
		v1858, t966 = f753()
		if not (v1858 and t966) then
			return (v1786(...))
		end
		if t966.func == v1793 then
			return (v1786(...))
		end
		v1794 = os.clock()
		if v1768.cache() then
			v1793 = t966.func
		end
		return (v1786(...))
	end

	local t967 = {
		LightAttack = true,
		HeavyAttack = true,
		OffhandAttack = true,
		UsingAbility = true,
		CastingSpell = true
	}
	local v1859 = (function(c0,c1,c2,c3)
		return (function(h)
		local O = h[1]
		local S = h[0]
		local Z = h[3]
		local C = h[2]
		return function(...)
			local h = O._hc
			if not h.NoAttackingClientChecks and not h.NoFallDamage then
				return v1790(...)
			end
			if checkcaller() then
				return v1790(...)
			end
			local O = Z(2, ...)
			if h.NoAttackingClientChecks and S[O] then
				return false
			end
			if h.NoFallDamage and O == "NoFall" then
				return true
			end
			return v1790(...)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
	end)(t967, t953, v1790, select2)

	local function f762(p495)
		local v1860
		v1860 = p495 == true and 1 or 0
		return v1860
	end

	local v1861 = (function(c0,c1,c2,c3,c4,c5,c6,c7)
		return (function(h)
		local O = h[3]
		local S = h[1]
		local Z = h[0]
		local C = h[2]
		local s = h[4]
		local V = h[5]
		local b = h[6]
		local Q = h[7]
		return function(...)
			local h = C(1, ...)
			if v1792 and h ~= v1792 then
				return v1791(...)
			end
			local O = C(2, ...)
			local d = C("#", ...)
			local M
			if d >= 3 then
				M = C(3, ...)
			end
			if M == nil then
				if S(O) == "string" and not V[O] then
					V[O] = true
					Z.warn("CreateEffect(%s) \226\128\148 no Value, forcing 0", b(O))
				end
				return v1791(h, O, 0)
			end
			if S(M) == "boolean" then
				if S(O) == "string" and not V[O] then
					V[O] = true
					Z.warn("CreateEffect(%s, %s) \226\128\148 coerced bool Value", b(O), b(M))
				end
				return v1791(h, O, Q(M))
			end
			if S(M) == "table" then
				local C = M.Value
				if C == nil or S(C) == "boolean" then
					if S(O) == "string" and not V[O] then
						V[O] = true
						Z.warn("CreateEffect(%s, {Value=%s}) \226\128\148 coerced Value", b(O), b(C))
					end
					local Z = {}
					for V, b in pairs(M) do
						Z[V] = b
					end
					Z.Value = (S(C) == "boolean") and Q(C) or 0
					return v1791(h, O, Z)
				end
			end
			return v1791(...)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7})
	end)(Logger, v1777, select2, v1792, v1791, {}, tostring3, f762)
	v1802 = false
	v1803 = nil
	v1804 = nil

	function t952.installHasEffectHook()
		if v1803 then
			if not (v1802 or not v1804) then
				local function f763()
					v1804.HasEffect = v1803
				end

				if pcall11(f763) then
					v1802 = true
				end
			end
			return v1802
		end

		local function f764()
			v1804 = p489((replicatedStorage10:WaitForChild("EffectReplicator")))
		end

		local v1862, v1863
		v1863, v1862 = pcall11(f764)
		if not (v1863 and v1804) then
			Logger.warn(
				"Larpantir X: EffectReplicator resolution failed (%s) — HasEffect wrap will be skipped.",
				tostring3(v1862)
			)
			return false
		end
		if shared.LarpantirX_EarlyHasEffectInstalled and shared.LarpantirX_EarlyOldHasEffect then
			v1790 = shared.LarpantirX_EarlyOldHasEffect
		else
			local function f765()
				return v1804.HasEffect
			end

			local v1864, v1865
			v1865, v1864 = pcall11(f765)
			if not v1865 then
				Logger.warn(
					"Larpantir X: HasEffect read failed (%s) — HasEffect wrap will be skipped.",
					tostring3(v1864)
				)
				return false
			end
			v1790 = v1864
		end
		v1803 = function(self, effectName, ...) -- FIX: direct HasEffect wrapper; preserve receiver and all original arguments
			local config = t953._hc
			if config and not checkcaller() then
				if config.NoAttackingClientChecks and t967[effectName] then
					return false
				end
				if config.NoFallDamage and effectName == "NoFall" then
					return true
				end
			end
			return v1790(self, effectName, ...)
		end

		local function f766()
			v1804.HasEffect = v1803
		end

		if pcall11(f766) then
			v1802 = true
			shared.LarpantirX_NFDActive = true
		end
		return v1802
	end

	function t952.setHasEffectHookEnabled(p496)
		if p496 then
			t952.installHasEffectHook()
		elseif v1802 and v1804 and v1790 then
			local function f767()
				v1804.HasEffect = v1790
			end

			pcall11(f767)
			v1802 = false
		end
	end

	function t952.refreshHasEffectHook()
		local t968 = t953.expectOptionValue("EffectRemovalList")
		local v1866 = t953.expectToggleValue("NoFallDamage") == true -- FIX: expose No Fall Damage under Game > Movement
		if v1777(t968) == "table" then
			v1866 = v1866 or t968["No Attacking Client Checks"] == true
			if not v1866 then
				v1866 = t968["No Fall Damage"] == true
			end
		end
		t952.setHasEffectHookEnabled(v1866)
	end

	local function f768(...)
		local profileend = nil
		pcall11(t952.refreshHasEffectHook)
		local LarpantirX_LP = shared.LarpantirX_LP
		local v1867 = LarpantirX_LP
		if not LarpantirX_LP then
			local function f769()
				return players16.LocalPlayer
			end

			local v1868, v1869
			v1869, v1868 = pcall11(f769)
			if not (v1869 and v1868) then
				Logger.warn(
					"Larpantir X: Hooking.init cannot read LocalPlayer (%s) — previous instance's hooks may be unrecoverable. Fully detach or restart Roblox before re-executing for hooks to work.",
					tostring3(v1868)
				)
				return
			end
			v1867 = v1868
		end

		local function f770()
			local function f771()
			end
			return (v1867.CharacterAdded:Connect(f771))
		end

		local v1870, v1871
		v1871, v1870 = pcall11(f770)
		local v1872, v1873, v1874, v1875
		if v1871 then
			t952._activateMantraInvalidationConn = v1870
			v1875 = nil
			v1874 = nil
			v1873 = nil
			v1872 = nil
		else
			local warn7 = Logger.warn
			local v1876 = "Larpantir X: CharacterAdded listener install failed (%s) — ActivateMantra cache won't auto-invalidate on respawn."
			local f772 = tostring3
			warn7(v1876, f772(v1870))
			v1875 = warn7
			v1874 = v1876
			v1873 = f772
			v1872 = v1870
		end
		v1875 = nil
		v1874 = nil
		v1873 = nil
		v1872 = nil

		local function f773()
			v1875 = v1867:WaitForChild("PlayerScripts")
			v1874 = v1875:WaitForChild("ClientActor")
			v1873 = v1874:WaitForChild("ClientManager")
			v1872 = replicatedStorage10:WaitForChild("Requests")
		end

		local v1877, v1878
		v1878, v1877 = pcall11(f773)
		if not v1878 then
			Logger.warn(
				"Larpantir X: actor / requests lookup failed (%s) — skipping ClientActor disable + ban-remote scan.",
				tostring3(v1877)
			)

			local function f774()
				v1872 = replicatedStorage10:FindFirstChild("Requests")
			end

			pcall11(f774)
		end
		if v1873 then
			local function f775()
				v1873.Enabled = false
			end

			pcall11(f775)
		end
		local v1879
		v1879 = v1777(getconnections) == "function"
		local _leave34 = false
		local v1880
		if v1879 then
			v1880 = 0
			if v1872 then
				local function f776()
					local f777 = next3
					local v1881, v1882
					v1882, v1881 = v1872:GetChildren()
					while true do
						local t969
						v1881, t969 = f777(v1882, v1881)
						if v1881 == nil then
							break
						end
						local v1883, v1884
						v1884, v1883 = pcall11(getconnections, t969.Changed)
						if v1884 and v1777(v1883) == "table" and not (#v1883 <= 0) then
							v1880 = v1880 + 1
							t955[t969] = true
						end
					end
				end

				local v1885, v1886
				v1886, v1885 = pcall11(f776)
				if v1886 then
					_leave34 = true
				else
					Logger.warn(
						"Larpantir X: ban-remote scan threw (%s) — guard disabled this session.",
						tostring3(v1885)
					)
					_leave34 = true
				end
			end
		end
		if not _leave34 then
			v1880 = 0
			if not v1879 then
				Logger.warn("Larpantir X: getconnections unavailable — skipping ban-remote auto-detection.")
				v1880 = 0
			end
		end
		local t970 = {}
		local getnilinstances2 = getnilinstances
		if v1777(getnilinstances2) == "function" then
			local v1887, v1888
			v1888, v1887 = pcall11(getnilinstances2)
			if v1888 and v1777(v1887) == "table" then
				local function f778()
					local f779 = next3
					local v1889 = v1887
					local v1890 = nil
					while true do
						local v1891
						v1890, v1891 = f779(v1889, v1890)
						if v1890 == nil then
							break
						end
						local v1892 = v1891

						local function f780()
							return v1892.Name
						end

						local v1893, v1894
						v1894, v1893 = pcall11(f780)
						if v1894 and v1893 == "NulledBanRemote" then
							t970[#t970 + 1] = v1891
						end
					end
				end

				local v1895, v1896
				v1896, v1895 = pcall11(f778)
				if not v1896 then
					Logger.warn(
						"Larpantir X: nulled-ban-remote scan threw (%s) — falling through to getconnections count.",
						tostring3(v1895)
					)
				end
			end
		end
		if not (#t970 == 2 or not v1879 or v1880 == 2) then
			return (error("Anticheat has less or more than two ban remotes."))
		end

		local function f781(p497, p498)
			return (hookfunction(p497, p498))
		end

		local function f782(p499, p500)
			hookfunction(p499, p500)
		end

		local function f783(p501, p502, p503)
			return (hookfunction(
				p501,
				((function(c0,c1,c2)
					return (function(h)
					local O = h[1]
					local S = h[0]
					local Z = h[2]
					return function(...)
						local h, C, s, V, b, Q = S(Z, ...)
						if h then
							return C, s, V, b, Q
						end
						local h = O()
						if h then
							return h(...)
						end
					end
				end)({[0]=c0,[1]=c1,[2]=c2})
				end)(pcall11, p503, p502))
			))
		end

		local function f784(p504, p505, p506)
			return (hookfunction(
				p504,
				((function(c0,c1,c2)
					return (function(h)
					local O = h[0]
					local S = h[1]
					local Z = h[2]
					return function(...)
						local h, C = Z(S, ...)
						if h then
							return C
						end
						local h = O()
						if h then
							return h(...)
						end
					end
				end)({[0]=c0,[1]=c1,[2]=c2})
				end)(p506, p505, pcall11))
			))
		end

		local v1897 = v1773.wrap("Hook.FireServer", v1856)
		local v1898 = v1773.wrap("Hook.UnreliableFireServer", v1855)
		local v1899 = f761

		local function f785()
			local function f786()
				return v1781
			end

			return (f783(Instance.new("RemoteEvent").FireServer, v1897, f786))
		end

		local v1900, v1901
		v1901, v1900 = pcall11(f785)
		if v1901 then
			v1781 = v1900
		else
			Logger.warn(
				"Larpantir X: FireServer hook install failed (%s) — Block/ActivateMantra detection inactive.",
				tostring3(v1900)
			)
		end

		local function f787()
			local function f788()
				return v1782
			end

			return (f783(Instance.new("UnreliableRemoteEvent").FireServer, v1898, f788))
		end

		local v1902, v1903
		v1903, v1902 = pcall11(f787)
		if v1903 then
			v1782 = v1902
		else
			Logger.warn(
				"Larpantir X: UnreliableFireServer hook install failed (%s) — LeftClick/Critical detection inactive.",
				tostring3(v1902)
			)
		end

		local function f789()
			local function f790()
				return v1786
			end

			return (f784(tostring3, v1899, f790))
		end

		local v1904, v1905
		v1905, v1904 = pcall11(f789)
		if v1905 then
			v1786 = v1904
		else
			Logger.warn(
				"Larpantir X: tostring hook install failed (%s) — InputClient cache discovery may lag.",
				tostring3(v1904)
			)
		end
		local getrawmetatable2 = getrawmetatable
		local game8 = game
		local v1906, v1907
		v1907, v1906 = pcall11(getrawmetatable2, game8)
		local f791, v1908, f792, f793, setIndexHookEnabled, v1909, v1910, v1911
		if v1907 and v1906 then
			v1911 = v1906
			v1910 = v1906
			v1909 = game8
			setIndexHookEnabled = nil
			f793 = nil
			f792 = nil
			v1908 = nil
			f791 = nil
		else
			local warn8 = Logger.warn
			local v1912 = "Larpantir X: getrawmetatable(game) failed (%s) — using hookmetamethod fallback for __index/__newindex/__namecall hooks."
			local f794 = tostring3
			warn8(v1912, f794(v1906))
			v1911 = nil
			v1910 = v1906
			v1909 = warn8
			setIndexHookEnabled = v1912
			f793 = f794
			f792 = nil
			v1908 = nil
			f791 = nil
		end

		local function f795(key75, p507)
			if v1911 then
				return (f781(v1911[key75], p507))
			end
			if hookmetamethod then
				return (hookmetamethod(game, key75, p507))
			end
			return nil
		end

		v1910 = nil
		v1909 = false
		setIndexHookEnabled = (function(c0,c1,c2,c3,c4)
			return (function(h)
			local O = h[1]
			local S = h[3]
			local Z = h[0]
			local C = h[2]
			local s = h[4]
			return function(...)
				if not v1796 then
					return v1787(...)
				end
				local h, C = Z(s, ...)
				if h then
					return C
				end
				if S(C) == "string" and C:find("InputClient", 1, true) then
					error(C)
				end
				return v1787(...)
			end
		end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
		end)(pcall11, v1787, v1796, v1777, v1853)
		v1910 = setIndexHookEnabled
		setIndexHookEnabled = "setIndexHookEnabled"

		f793 = function(p508)
			if shared.LarpantirX_IsVolt and t952._voltLocked then
				return
			end
			if p508 and not v1909 then
				if v1787 then
					f795("__index", v1910)
				else
					v1787 = f795("__index", v1910)
				end
				v1909 = true
			elseif not (p508 or not v1909) then
				f795("__index", v1787)
				v1909 = false
			end
		end

		t952.setIndexHookEnabled = f793
		setIndexHookEnabled = nil
		f793 = false
		setIndexHookEnabled = (function(c0,c1,c2,c3)
			return (function(h)
			local O = h[1]
			local S = h[0]
			local Z = h[2]
			local C = h[3]
			return function(...)
				if not v1797 then
					return v1784(...)
				end
				local h, Z = C(O, ...)
				if h then
					return Z
				end
				return v1784(...)
			end
		end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
		end)(v1784, v1857, v1797, pcall11)

		f792 = function(p509)
			if shared.LarpantirX_IsVolt and t952._voltLocked then
				return
			end
			if p509 and not f793 then
				if v1784 then
					f795("__newindex", setIndexHookEnabled)
				else
					v1784 = f795("__newindex", setIndexHookEnabled)
				end
				f793 = true
			elseif not (p509 or not f793) then
				f795("__newindex", v1784)
				f793 = false
			end
		end

		t952.setNewindexHookEnabled = f792

		f792 = function()
			local v1913 = t953.expectToggleValue("InfoSpoofing")
			if not v1913 then
				v1913 = t953.expectToggleValue("NoClip")
				if v1913 then
					v1913 = t953.expectToggleValue("Flight")
				end
			end
			if not v1913 then
				v1913 = t953.expectToggleValue("ModifyAmbience")
			end
			if not v1913 then
				v1913 = false
			end
			local setNewindexHookEnabled = t952.setNewindexHookEnabled
			local v1914
			v1914 = v1913 == true
			setNewindexHookEnabled(v1914)
		end

		t952.refreshNewindexHook = f792
		f792 = false
		v1908 = "setNamecallHookEnabled"
		local v1915 = (function(c0,c1,c2,c3)
			return (function(h)
			local O = h[0]
			local S = h[2]
			local Z = h[1]
			local C = h[3]
			return function(h, ...)
				if not v1798 then
					return v1783(h, ...)
				end
				local S, s, V, b, Q, d = O(C, h, ...)
				if S then
					return s, V, b, Q, d
				end
				return v1783(h, ...)
			end
		end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
		end)(pcall11, v1783, v1798, v1854)

		f791 = function(p510, force)
			if shared.LarpantirX_IsVolt and t952._voltLocked and not force then
				return
			end
			if p510 and not f792 then
				if v1783 then
					f795("__namecall", v1915)
				else
					v1783 = f795("__namecall", v1915)
				end
				f792 = true
			elseif not (p510 or not f792) then
				f795("__namecall", v1783)
				f792 = false
			end
		end

		t952.setNamecallHookEnabled = f791
		v1908 = "refreshNamecallHook"

		f791 = function()
			local t971 = t953.expectOptionValue("VisualRemovalList")
			local v1916
			v1916 = v1777(t971) == "table"
			if v1916 then
				v1916 = t971["No Fog"] == true
			end
			local v1917 = t953.expectToggleValue("InfoSpoofing")
			if not v1917 then
				v1917 = v1916
			end
			if not v1917 then
				v1917 = t953.expectToggleValue("ModifyAmbience")
			end
			if not v1917 then
				v1917 = t953.expectToggleValue("NoInsanityStuck")
			end
			local noClip = t953.expectToggleValue("NoClip") == true
			if not v1917 then
				v1917 = noClip
			end
			if not v1917 then
				v1917 = false
			end
			if not v1917 then
				local t972 = t953.expectOptionValue("ActiveSpoofers")
				if v1777(t972) == "table" and t972["Emote Spoofer"] then
					v1917 = true
				end
			end
			local setNamecallHookEnabled = t952.setNamecallHookEnabled
			local v1918
			v1918 = v1917 == true
			v1798 = v1918
			t953._namecallHookActive = v1798
			t953._hc.NoClip = noClip
			setNamecallHookEnabled(v1918, true)
		end

		t952.refreshNamecallHook = f791
		v1908 = nil
		f791 = false
		v1908 = function(...) -- FIX: decompiler flattened the boxed upvalues but kept the boxed reads
			if not v1799 then
				return v1785(...)
			end
			local ok, res = pcall11(v1852, ...)
			if ok then
				return res
			end
			return v1785(...)
		end

		function t952.setTickHookEnabled(p511)
			if shared.LarpantirX_IsVolt and t952._voltLocked then
				return
			end
			if not f791 then
				if v1785 then
					f781(tick, v1908)
				else
					v1785 = f781(tick, v1908)
				end
				f791 = true
			end
			local v1919
			v1919 = p511 and true or p511
			if not v1919 then
				v1919 = false
			end
			v1799 = v1919
			t953._tickHookActive = v1799
			local _hc3 = t953._hc
			p511 = p511 and true or false
			_hc3.AutoSprint = p511
		end

		if t953.expectToggleValue("InfoSpoofing") then
			pcall11(t952.setIndexHookEnabled, true)
		end
		local f796 = pcall11
		local setTickHookEnabled = t952.setTickHookEnabled
		local v1920
		v1920 = t953.expectToggleValue("AutoSprint") == true
		f796(setTickHookEnabled, v1920)
		pcall11(t952.refreshNamecallHook)
		pcall11(t952.refreshNewindexHook)
		if shared.LarpantirX_IsVolt then
			t952._voltLocked = true
		end

		local function f797()
			return v1789
		end

		local v1921, v1922
		v1922, v1921 = pcall11(f784, warn, f758, f797)
		if v1922 then
			v1789 = v1921
		else
			Logger.warn("Larpantir X: warn hook install failed (%s).", tostring3(v1921))
		end

		local function f798()
			return v1788
		end

		local v1923, v1924
		v1924, v1923 = pcall11(f784, print, f757, f798)
		if v1924 then
			v1788 = v1923
		else
			Logger.warn("Larpantir X: print hook install failed (%s).", tostring3(v1923))
		end
		local getLogHistoryHooked, oldGetLogHistory = pcall11(f781, logService.GetLogHistory, onGetLogHistory)
		if getLogHistoryHooked and v1777(oldGetLogHistory) == "function" then
			t952._oldGetLogHistory = oldGetLogHistory
		else
			Logger.warn("Larpantir X: GetLogHistory hook install failed (%s).", tostring3(oldGetLogHistory))
		end
		if debug then
			local _ = ipairs
			local items13 = { "profileBegin", "profileEnd", "profilebegin" }
			profileend = "profileend"
			items13[4] = profileend
			for _, key76 in ipairs(items13) do
				if v1777(debug[key76]) == "function" then
					profileend = debug[key76]
					local function f799()
					end
					pcall11(f781, profileend, f799)
				end
			end
		end
		local v1925 = v1804
		if not v1925 then
			Logger.warn("Larpantir X: EffectReplicator not resolved earlier — CreateEffect wrap will be skipped.")
			return
		end

		local function f800()
			return v1925.CreateEffect
		end

		local v1926, v1927
		v1927, v1926 = pcall11(f800)
		local f801 = profileend
		if not v1927 then
			Logger.warn(
				"Larpantir X: CreateEffect read failed (%s) — CreateEffect wrap will be skipped.",
				tostring3(v1926)
			)
			return
		end
		v1791 = v1926
		f801 = pcall11
		local v1928 = (function(c0,c1,c2,c3)
			return (function(h)
			local O = h[1]
			local S = h[0]
			local Z = h[2]
			local C = h[3]
			return function(h, s, V, ...)
				if O(V) == "number" then
					return S(h, s, V, ...)
				end
				local O, b = C(Z, h, s, V, ...)
				if O then
					return b
				end
				return S(h, s, V, ...)
			end
		end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
		end)(v1791, v1777, v1861, pcall11)

		local function f802()
			v1925.CreateEffect = v1928
		end

		f801(f802)
		v1792 = v1925
		f801 = nil

		local function f803()
			f801 = p489((replicatedStorage10:WaitForChild("Modules"):WaitForChild("ClientManager"):WaitForChild("KeyHandler")))
		end

		local v1929, v1930
		v1930, v1929 = pcall11(f803)
		if not v1930 then
			Logger.warn(
				"Larpantir X: KeyHandler resolution failed (%s) — input mapping hook will be skipped.",
				tostring3(v1929)
			)
		end

		local function f804()
			local LocalPlayer23 = players16.LocalPlayer
			local v1931 = replicatedStorage10:FindFirstChild("Requests")
			if v1931 then
				v1931 = v1931:FindFirstChild("GetCameraToMouse")
			end
			if v1931 then
				local v1932 = v1931

				local function f805()
					function v1932.OnClientInvoke()
						local v1933, v1934
						v1934, v1933 = v1772.getCameraToMouseCFrame()
						if v1934 then
							return v1934, v1933
						end
						return 
							CFrame.lookAt(
								workspace.CurrentCamera.CFrame.Position,
								LocalPlayer23:GetMouse().Hit.Position
							),
							false
						
					end
				end

				f805()

				local function f806()
					task.wait(1)
					pcall11(f805)
				end

				LocalPlayer23.CharacterAdded:Connect(f806)
			end
		end

		pcall11(f804)
		Logger.warn("Client-side anticheat has been penetrated.")
	end

	function t952.init()
		local function f807(p512)
			return tostring3(p512) .. "\n" .. debug.traceback("", 2)
		end

		local v1935, v1936
		v1936, v1935 = xpcall(f768, f807)
		if not v1936 then
			Logger.warn(
				"Larpantir X: Hooking.init aborted (%s) — features depending on hooks may not work.",
				tostring3(v1935)
			)
		end
	end

	local function f808(p513, p514)
		if not p514 then
			return
		end
		local v1937, v1938
		v1938, v1937 = pcall11(hookfunction, p513, p514)
		if not v1938 then
			Logger.warn("Failed to restore hook: %s", tostring3(v1937))
		end
	end

	local v1939, v1940

	function t952.detach()
		local LocalPlayer24 = players16.LocalPlayer
		v1796 = false
		v1797 = false
		v1798 = false
		v1799 = false
		v1800 = false
		if v1777(t952.setIndexHookEnabled) == "function" then
			pcall11(t952.setIndexHookEnabled, false)
		end
		if v1777(t952.setTickHookEnabled) == "function" then
			pcall11(t952.setTickHookEnabled, false)
		end
		if v1777(t952.setNamecallHookEnabled) == "function" then
			pcall11(t952.setNamecallHookEnabled, false)
		end
		if v1777(t952.setNewindexHookEnabled) == "function" then
			pcall11(t952.setNewindexHookEnabled, false)
		end
		if v1777(t952.setHasEffectHookEnabled) == "function" then
			pcall11(t952.setHasEffectHookEnabled, false)
		end
		if t952._activateMantraInvalidationConn then
			local function f809()
				t952._activateMantraInvalidationConn:Disconnect()
			end

			pcall11(f809)
			t952._activateMantraInvalidationConn = nil
		end
		v1801 = nil
		if v1939 and v1940 then
			f808(v1939, v1940)
		end
		f808(print, v1788)
		f808(warn, v1789)
		f808(tick, v1785)
		f808(tostring3, v1786)
		if t952._oldGetLogHistory then
			f808(logService.GetLogHistory, t952._oldGetLogHistory)
			t952._oldGetLogHistory = nil
		end
		local t973, v1941
		v1941, t973 = pcall11(getrawmetatable, game)
		if v1941 and t973 then
			f808(t973.__index, v1787)
			f808(t973.__namecall, v1783)
			f808(t973.__newindex, v1784)
		elseif hookmetamethod then
			if v1787 then
				pcall11(hookmetamethod, game, "__index", v1787)
			end
			if v1783 then
				pcall11(hookmetamethod, game, "__namecall", v1783)
			end
			if v1784 then
				pcall11(hookmetamethod, game, "__newindex", v1784)
			end
		end
		if v1781 then
			f808(Instance.new("RemoteEvent").FireServer, v1781)
		end
		if v1782 then
			f808(Instance.new("UnreliableRemoteEvent").FireServer, v1782)
		end
		local effectReplicator21 = replicatedStorage10:FindFirstChild("EffectReplicator")
		if effectReplicator21 then
			effectReplicator21 = p489(effectReplicator21)
		end
		if v1790 and effectReplicator21 then
			effectReplicator21.HasEffect = v1790
			v1790 = nil
		end
		if v1791 and effectReplicator21 then
			effectReplicator21.CreateEffect = v1791
			v1791 = nil
		end
		v1792 = nil
		local v1942 = LocalPlayer24:FindFirstChild("PlayerScripts")
		if v1942 then
			v1942 = v1942:FindFirstChild("ClientActor")
		end
		if v1942 then
			v1942 = v1942:FindFirstChild("ClientManager")
		end
		if v1942 then
			v1942.Enabled = true
		end
		Logger.warn("Pulled out of client-side anticheat.")
	end

	return t952
