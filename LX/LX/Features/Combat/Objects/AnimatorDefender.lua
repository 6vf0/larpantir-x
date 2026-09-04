	local Configuration = p1154("Utility/Configuration")
	local v3917 = p1154("Features/Combat/Objects/Defender")
	p1154("Features/Combat/EntityHistory")
	local v3918 = p1154("Features/Combat/Objects/HitboxOptions")
	p1154("Game/InputClient")
	local v3919 = p1154("Game/Latency")
	local v3920 = p1154("GUI/Library")
	local Logger = p1154("Utility/Logger")
	p1154("Utility/OriginalStore")
	local v3922 = p1154("Utility/PalantirTracks")
	local v3923 = p1154("Game/Timings/PlaybackData")
	p1154("Game/QueuedBlocking")
	local v3924 = p1154("Features/Combat/Objects/RepeatInfo")
	local v3925 = p1154("Game/Timings/SaveManager")
	local Signal = p1154("Utility/Signal")
	local v3927 = p1154("Features/Combat/StateListener")
	local _ = setmetatable
	local t4535 = { __index = v3917 }
	local v3928 = setmetatable({}, t4535)
	v3928.__index = v3928
	v3928.__type = "Animation"
	local players47 = game:GetService("Players")
	local replicatedStorage16 = game:GetService("ReplicatedStorage")
	local v3929 = 0
	local v3930 = false
	local v3931 = false
	local v3932 = false
	local v3933 = false
	local v3934 = 1
	local v3935 = 2
	local v3936 = 2
	local v3937 = 4
	local v3938 = 4
	local v3939 = 0.05
	local v3940 = false
	local v3941 = false
	local v3942 = false
	local v3943 = false
	local v3944 = false
	local v3945 = false
	local v3946 = 0.1
	local v3947 = 0.016
	local v3948 = false
	local v3949 = 100
	local v3950 = 1
	local v3951 = 1.3
	local v3952 = false
	local v3953 = false
	local v3954 = false
	local v3955 = false
	local v3956 = false
	local v3957 = false
	local v3958 = false
	local v3959 = false
	local v3960 = 0.4
	local v3961 = false
	local v3962 = nil
	local v3963 = false
	local v3964 = 0
	local v3965 = false
	local v3966 = 0.5
	local v3967 = false
	local v3968 = 0.95
	local v3969 = 0.25
	local v3970 = 1
	local v3971 = 2
	local v3972 = 2
	local v3973 = 4
	local v3974 = 4
	local v3975 = 0.05
	local t4536 = {}

	local function f1231()
		local v3976 = os.clock()
		if v3976 - v3929 < v3969 then
			return
		end
		v3929 = v3976
		local v3977
		v3977 = Configuration.expectToggleValue("ShowAnimationVisualizer") == true
		v3930 = v3977
		local v3978
		v3978 = Configuration.expectToggleValue("AntiExploitAnimations") == true
		v3931 = v3978
		local v3979
		v3979 = Configuration.expectToggleValue("EnableAutoDefense") == true
		v3932 = v3979
		local v3980
		v3980 = Configuration.expectToggleValue("AnimationSpeedChanger") == true
		v3933 = v3980
		local v3981
		v3981 = Configuration.expectToggleValue("SwitchBetweenSpeeds") == true
		v3952 = v3981
		local v3982 = Configuration.expectOptionValue("SpamWindow")
		if not v3982 then
			v3982 = v3970
		end
		v3934 = v3982
		local v3983 = Configuration.expectOptionValue("SpamThreshold")
		if not v3983 then
			v3983 = v3971
		end
		v3935 = v3983
		local v3984 = Configuration.expectOptionValue("GlobalSpamWindow")
		if not v3984 then
			v3984 = v3972
		end
		v3936 = v3984
		local v3985 = Configuration.expectOptionValue("GlobalSpamThreshold")
		if not v3985 then
			v3985 = v3973
		end
		v3937 = v3985
		local v3986 = Configuration.expectOptionValue("MaxActiveTimings")
		if not v3986 then
			v3986 = v3974
		end
		v3938 = v3986
		local v3987 = Configuration.expectOptionValue("MinAnimGap")
		if not v3987 then
			v3987 = v3975
		end
		v3939 = v3987
		local v3988
		v3988 = Configuration.expectToggleValue("FilterSpam") == true
		v3940 = v3988
		local v3989
		v3989 = Configuration.expectToggleValue("FilterSpamPermaBlock") == true
		v3941 = v3989
		local v3990
		v3990 = Configuration.expectToggleValue("FilterGlobalSpam") == true
		v3942 = v3990
		local v3991
		v3991 = Configuration.expectToggleValue("FilterMaxActiveTimings") == true
		v3943 = v3991
		local v3992
		v3992 = Configuration.expectToggleValue("FilterAnimGap") == true
		v3944 = v3992
		local v3993
		v3993 = Configuration.expectToggleValue("FilterHighFade") == true
		v3945 = v3993
		local v3994 = Configuration.expectOptionValue("HighFadeThreshold")
		if not v3994 then
			v3994 = 10
		end
		v3946 = v3994 / 100
		local v3995 = Configuration.expectOptionValue("HighFadeSampleTime")
		if not v3995 then
			v3995 = 16
		end
		v3947 = v3995 / 1000
		local v3996
		v3996 = Configuration.expectToggleValue("FilterEarlyStop") == true
		v3948 = v3996
		local v3997 = Configuration.expectOptionValue("EarlyStopTime")
		if not v3997 then
			v3997 = 100
		end
		v3949 = v3997
		local v3998 = Configuration.expectOptionValue("AnimationSpeedMinimum")
		if not v3998 then
			v3998 = 1
		end
		v3950 = v3998
		local v3999 = Configuration.expectOptionValue("AnimationSpeedMaximum")
		if not v3999 then
			v3999 = 1.3
		end
		v3951 = v3999
		local v4000
		v4000 = Configuration.expectToggleValue("ShowLoggerWindow") == true
		v3954 = v4000
		local v4001
		v4001 = Configuration.expectToggleValue("FilterCorePriority") == true
		v3955 = v4001
		local v4002
		v4002 = Configuration.expectToggleValue("FilterIdlePriority") == true
		v3956 = v4002
		local v4003
		v4003 = Configuration.expectToggleValue("FilterMovementPriority") == true
		v3957 = v4003
		local v4004
		v4004 = Configuration.expectToggleValue("FilterActionPriority") == true
		v3958 = v4004
		local v4005
		v4005 = Configuration.expectToggleValue("FilterWeightTarget") == true
		v3959 = v4005
		local v4006 = Configuration.expectOptionValue("FilterMinWeight")
		if not v4006 then
			v4006 = 0.4
		end
		v3960 = v4006
		local v4007
		v4007 = Configuration.expectToggleValue("FilterSpeed") == true
		v3961 = v4007
		v3962 = Configuration.expectOptionValue("FilterMaxSpeed")
		local v4008
		v4008 = Configuration.expectToggleValue("FilterAnimLength") == true
		v3963 = v4008
		local v4009 = Configuration.expectOptionValue("FilterMinLengthMs")
		if not v4009 then
			v4009 = 0
		end
		v3964 = v4009 / 1000
		local v4010
		v4010 = Configuration.expectToggleValue("FilterMinSpeed") == true
		v3965 = v4010
		local v4011 = Configuration.expectOptionValue("FilterMinSpeedValue")
		if not v4011 then
			v4011 = 0.5
		end
		v3966 = v4011
		local v4012
		v4012 = Configuration.expectToggleValue("FilterMaxWeight") == true
		v3967 = v4012
		local v4013 = Configuration.expectOptionValue("FilterMaxWeightValue")
		if not v4013 then
			v4013 = 0.95
		end
		v3968 = v4013
		local t4537 = Configuration.expectOptionValue("LimitToCombatAnimationCategories")
		if not t4537 then
			t4537 = {}
		end
		local t4538 = {}
		local v4014
		v4014 = t4537.M1 == true
		if not v4014 then
			v4014 = nil
		end
		t4538.M1 = v4014
		local v4015
		v4015 = t4537.Mantra == true
		if not v4015 then
			v4015 = nil
		end
		t4538.Mantra = v4015
		local v4016
		v4016 = t4537.Critical == true
		if not v4016 then
			v4016 = nil
		end
		t4538.Critical = v4016
		t4536 = t4538
		local v4017
		v4017 = not (next(t4536) == nil)
		v3953 = v4017
	end

	local v4018 = Random.new()
	local v4019 = nil

	local function f1232()
		if not v4019 then
			local effectReplicator28 = replicatedStorage16:FindFirstChild("EffectReplicator")
			effectReplicator28 = effectReplicator28 and p1154(effectReplicator28) or nil
			v4019 = effectReplicator28
		end
		return v4019
	end

	v3928.stopped = (function(c0,c1,c2,c3)
		return (function(h)
		local O = h[2]
		local S = h[3]
		local Z = h[1]
		local C = h[0]
		return function(h, s, V, b, Q)
			if V._feintResolved == "cancelled" then
				return true
			end
			if V._feintResolved == "continued" then
				if Q == nil then
					return false
				end
				if V.duih then
					return false
				end
				if V._feintResolvedAction == nil then
					V._feintResolvedAction = Q
					return false
				end
				if V._feintResolvedAction == Q then
					return false
				end
				return true
			end
			local d = (Q and Q._scheduledTrack) or s
			local s = C:GetOverrideData((V.name))
			local C = (Z.expectOptionValue("IgnoreAnimationEndRate") or 0)
			if s then
				C = s.iaer
			end
			if V.tag ~= "Critical" and (Z.expectToggleValue("AllowFailure") or s) and not V.rpue and S:NextNumber(1, 100) <= C and O.cdodge() then
				V._feintResolved = "continued"
				V._feintResolvedAction = Q
				if b then
					h:notify(V, "Intentionally ignoring animation end to simulate human error.")
				end
				return false
			end
			local O = false
			if not V.iae and not d.IsPlaying then
				O = true
			elseif V.iae and not V.ieae and not d.IsPlaying and d.TimePosition < d.Length then
				O = true
			end
			if not O then
				return false
			end
			V._feintResolved = "cancelled"
			if b then
				local O = (V.iae and "Animation stopped playing early.") or "Animation stopped playing."
				h:notify(V, "%s Cancelling pending actions.", O)
			end
			h:clean()
			return true
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
	end)(v3920, Configuration, v3927, v4018)
	v3928.valid = (function(c0,c1,c2,c3,c4,c5,c6)
		return (function(h)
		local O = h[4]
		local S = h[5]
		local Z = h[2]
		local C = h[1]
		local s = h[6]
		local V = h[0]
		local b = h[3]
		return function(h, Q)
			if not C.valid(h, Q) then
				return false
			end
			local C = Q.timing
			local d = Q.action
			local M = Q.notify
			local function B(...)
				if not M then
					return
				end
				return h:notify(...)
			end
			if not h.track then
				return B(C, "No current track.")
			end
			if not h.entity then
				return B(C, "No entity found.")
			end
			local o = h:target(h.entity)
			if not o then
				return B(C, "Not a viable target.")
			end
			local o = h.entity:FindFirstChild("HumanoidRootPart")
			if not o then
				return B(C, "No humanoid root part found.")
			end
			local a = b.LocalPlayer.Character
			if not a then
				return B(C, "No character found.")
			end
			local P = h.entity:FindFirstChild("Target")
			if P and P.Value ~= a and S.expectToggleValue("CheckTargetingValue") then
				return B(C, "Not being targeted.")
			end
			if not O() then
				return B(C, "No effect replicator found.")
			end
			if not C.imb and o:FindFirstChild("MegalodauntBroken") and not b:GetPlayerFromCharacter(h.entity) then
				return B(C, "Entity is block broken.")
			end
			if not C.duih and h:stopped(h.track, C, M, d) then
				return false
			end
			if C.bp then
				return true
			end
			local O = s.new(o, C)
			O.spredict = not C.duih and not C.dp
			O.ptime = h:fsecs(C)
			O.action = d
			O.entity = h.entity
			O.visualize = Q.visualize
			O:ucache()
			local S = Z.new(C, V.rdelay(), h:uid(10))
			S.track = h.track
			local Z = h:hc(O, C.duih and S or nil)
			if Z then
				return true
			end
			return h:notify(C, "Not in hitbox.")
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6})
	end)(v3919, v3917, v3924, players47, f1232, Configuration, v3918)
	v3928.rc = (function(c0)
		return (function(h)
		local O = h[0]
		return function(h, S)
			if not O.rc(h, S) then
				return false
			end
			if h.track and not h.track.IsPlaying then
				return false
			end
			return true
		end
	end)({[0]=c0})
	end)(v3917)
	local v4020 = 0.0001

	function v3928:update()
		local _ = next
		local activeTimings = self.activeTimings
		local v4021 = nil
		while true do
			local t4539
			v4021, t4539 = next(activeTimings, v4021)
			if v4021 == nil then
				break
			end
			if not t4539.IsPlaying then
				self.activeTimings[v4021] = nil
				self.animDurationHistory[t4539] = nil
			end
		end
		local _ = next
		local pbdata = self.pbdata
		local t4540 = nil
		while true do
			local v4022
			t4540, v4022 = next(pbdata, t4540)
			if t4540 == nil then
				break
			end
			if v3930 then
				if t4540.IsPlaying then
					v4022:astrack(t4540.Speed)
				else
					self.pbdata[t4540] = nil
					self.rpbdata[tostring(t4540.Animation.AnimationId)] = v4022
				end
			else
				self.pbdata[t4540] = nil
			end
		end
		if not v3933 then
			return
		end
		local v4023 = v3950
		local v4024 = v3951
		local v4025 = v3952
		local _ = next
		local sct = self.sct
		local t4541, NextNumber
		while true do
			local _
			t4541, _ = next(sct, t4541)
			if t4541 == nil then
				break
			end
			if t4541.IsPlaying then
				if not (self.tsc[t4541] and
					math.abs(self.tsc[t4541] - t4541.Speed) < v4020) then
					if not self.multiplier[t4541] then
						if v4025 then
							NextNumber = v4018:NextInteger(1, 2) == 1 and v4023 or v4024
						else
							NextNumber = v4018:NextNumber(v4023, v4024)
						end
						self.multiplier[t4541] = NextNumber
					end
					local v4026 = self.multiplier[t4541]
					if v4026 and v4026 ~= 1 then
						t4541:AdjustSpeed(t4541.Speed * v4026)
						self.tsc[t4541] = t4541.Speed
					end
				end
			else
				self.sct[t4541] = nil
				self.tsc[t4541] = nil
				self.multiplier[t4541] = nil
			end
		end
	end

	function v3928.asc(p1155, p1156)
		if not v3933 then
			return
		end
		local v4027 = v3953
		if Configuration.expectToggleValue("LimitToCombatAnimations") then
			local index36 = v3925.as:index(tostring(p1156.Animation.AnimationId))
			if not index36 then
				return
			end
			if v4027 and not t4536[index36.tag] then
				return
			end
		end
		p1155.sct[p1156] = true
	end

	v3928.process = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31,c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,c44,c45,c46)
		return (function(h)
		local O = h[5]
		local S = h[13]
		local Z = h[21]
		local C = h[16]
		local s = h[22]
		local V = h[37]
		local b = h[10]
		local Q = h[8]
		local d = h[19]
		local M = h[1]
		local B = h[43]
		local o = h[39]
		local a = h[28]
		local P = h[11]
		local K = h[41]
		local D = h[33]
		local E = h[44]
		local x = h[35]
		local X = h[2]
		local J = h[32]
		local Y = h[17]
		local F = h[36]
		local c = h[31]
		local z = h[42]
		local W = h[18]
		local k = h[25]
		local A = h[15]
		local e = h[24]
		local l = h[12]
		local w = h[45]
		local R = h[0]
		local i = h[26]
		local L = h[14]
		local q = h[29]
		local v = h[40]
		local t = h[6]
		local n = h[34]
		local N = h[46]
		local I = h[4]
		local p = h[7]
		local H = h[3]
		local j = h[23]
		local f = h[38]
		local m = h[20]
		local g = h[27]
		local U = h[9]
		local r = h[30]
		return function(h, T)
			k()
			local k = os.clock()
			local _ = a.LocalPlayer
			local a = shared.LarpantirX_LP or _
			local u = a.Character
			local a = h._entityPlayer
			local G = h.entity == u or a == _
			if G then
				return h:asc(T)
			end
			if not v3932 then
				return
			end
			local _ = tostring(T.Animation.AnimationId)
			if h.permaBlockedAids and h.permaBlockedAids[_] then
				return
			end
			local u = a
			local a = v3931
			if u and v3945 then
				if T.WeightTarget <= 0 then
					P.warn("[AE] (%s) blocked %s \226\128\148 WeightTarget=0 (ghost anim, instant)", h.entity.Name, _)
					return
				end
				local D = os.clock()
				while os.clock() - D < v3947 do
					if not T.IsPlaying then
						break
					end
					task.wait()
				end
				if not T.IsPlaying then
					P.warn("[AE] (%s) blocked %s \226\128\148 stopped within %dms (sync)", h.entity.Name, _, math.floor(v3947 * 1000 + 0.5))
					return
				end
				local D = T.WeightTarget
				if D <= 0 then
					P.warn("[AE] (%s) blocked %s \226\128\148 WeightTarget=0 (post-sample)", h.entity.Name, _)
					return
				end
				local G = T.WeightCurrent
				if G <= 0 then
					P.warn("[AE] (%s) blocked %s \226\128\148 WeightCurrent=0 at %dms (\226\136\158 implied fade)", h.entity.Name, _, math.floor(v3947 * 1000 + 0.5))
					return
				end
				local y = v3946 * 100
				local hp = G / D
				local D = v3947 / hp
				if D > y then
					P.warn("[AE] (%s) blocked %s \226\128\148 implied fade %.1fs > %.1fs (ratio %.5f%% at %dms)", h.entity.Name, _, D, y, hp * 100, math.floor(v3947 * 1000 + 0.5))
					return
				end
			end
			if a then
				local D = nil
				if v3955 and T.Priority == Enum.AnimationPriority.Core then
					D = "Core priority"
				elseif v3956 and T.Priority == Enum.AnimationPriority.Idle then
					D = "Idle priority"
				elseif v3957 and T.Priority == Enum.AnimationPriority.Movement then
					D = "Movement priority"
				elseif v3958 and T.Priority == Enum.AnimationPriority.Action then
					D = "Action priority"
				elseif v3961 then
					local E = v3962 or (u and S or r)
					if T.Speed >= E then
						D = string.format("speed %.2fx >= %.2fx", T.Speed, E)
					end
				end
				if not D and u then
					if v3959 and T.WeightTarget < v3960 then
						D = string.format("weight target %.2f < %.2f", T.WeightTarget, v3960)
					elseif v3963 and v3964 > 0 and T.Length < v3964 then
						D = string.format("length %.0fms < %.0fms", T.Length * 1000, v3964 * 1000)
					elseif v3965 and T.Speed <= v3966 then
						D = string.format("speed %.2fx <= %.2fx (min)", T.Speed, v3966)
					elseif v3967 and T.WeightTarget >= v3968 then
						D = string.format("weight target %.2f >= %.2f (max)", T.WeightTarget, v3968)
					end
				end
				if not D and u and v3940 then
					local O = os.clock()
					local S = h.animationHistory[_]
					if not S then
						S = {head = 1, tail = 0}
						h.animationHistory[_] = S
					end
					local b = O - v3934
					while S[S.head] and S[S.head] < b do
						S[S.head] = nil
						S.head = S.head + 1
					end
					S.tail = S.tail + 1
					S[S.tail] = O
					local O = S.tail - S.head + 1
					if O > v3935 then
						D = string.format("per-id spam %d plays in %.2fs", O, v3934)
						if v3941 then
							h.permaBlockedAids = h.permaBlockedAids or {}
							h.permaBlockedAids[_] = true
							P.warn("[AE] (%s) permanently blocked %s (spam detected)", h.entity.Name, _)
						end
					end
				end
				if D then
					P.warn("[AE] (%s) blocked %s \226\128\148 %s", h.entity.Name, _, D)
					return
				end
			end
			if v3954 then
				h._missExtra = string.format("Speed: %.2f | Weight: %.4f/%.2f | FadeTime: deferred | Priority: %s | Length: %.3fs | Looped: %s", T.Speed, T.WeightCurrent, T.WeightTarget, tostring(T.Priority.Name), T.Length, tostring(T.Looped))
			end
			local O = h:initial(h.entity, i.as, h.entity.Name, _)
			if O ~= nil and v3930 then
				h.pbdata[T] = q.new(h.entity)
			end
			if not O then
				return
			end
			if a and u then
				local S = nil
				if v3944 and h.lastAnimTime then
					local C = os.clock() - h.lastAnimTime
					if C < v3939 then
						S = string.format("anim gap %.3fs < %.3fs", C, v3939)
					end
				end
				if not S and v3942 then
					local C = h.globalAnimHistory
					if not C.head then
						C.head, C.tail = 1, 0
					end
					local b = os.clock() - v3936
					while C[C.head] and C[C.head] < b do
						C[C.head] = nil
						C.head = C.head + 1
					end
					C.tail = C.tail + 1
					C[C.tail] = os.clock()
					local b = C.tail - C.head + 1
					if b > v3937 then
						S = string.format("global spam %d in %.2fs", b, v3936)
					end
				end
				if not S and v3943 then
					local C = 0
					for b in next, h.activeTimings do
						C = C + 1
					end
					if C >= v3938 then
						S = string.format("max timings %d/%d", C, v3938)
					end
				end
				if S then
					P.warn("[AE] (%s) blocked %s \226\128\148 %s", h.entity.Name, _, S)
					return
				end
				h.lastAnimTime = os.clock()
			end
			if not v3932 then
				return
			end
			local S = h.entity:FindFirstChild("HumanoidRootPart")
			if not S then
				return
			end
			if not Z() then
				return
			end
			local function S()
				if not u then
					return
				end
				if not v3945 and not v3948 then
					return
				end
				local Z = h.entity and h.entity.Name or "?"
				task.spawn(function()
					if v3945 then
						task.wait(v3947)
						if not T.IsPlaying then
							P.warn("[AE] (%s) blocked %s \226\128\148 stopped within %dms (async)", Z, _, math.floor(v3947 * 1000 + 0.5))
							pcall(function()
								h:cleanForTiming(O)
							end)
							return
						end
						local C = T.WeightTarget
						if C <= 0 then
							P.warn("[AE] (%s) blocked %s \226\128\148 WeightTarget=0 (ghost anim)", Z, _)
							pcall(function()
								h:cleanForTiming(O)
							end)
							return
						end
						local b = v3946 * 100
						local Q = v3947 / b
						local d = T.WeightCurrent
						if d <= 0 then
							P.warn("[AE] (%s) blocked %s \226\128\148 WeightCurrent=0 at %dms (\226\136\158 implied fade)", Z, _, math.floor(v3947 * 1000 + 0.5))
							pcall(function()
								h:cleanForTiming(O)
							end)
							return
						end
						local M = d / C
						if M < Q then
							local B = v3947 / math.max(M, 1E-12)
							P.warn("[AE] (%s) blocked %s \226\128\148 implied fade %.1fs > %.1fs (ratio %.5f%% < %.5f%% at %dms sample, weight %.5f/%.4f)", Z, _, B, b, M * 100, Q * 100, math.floor(v3947 * 1000 + 0.5), d, C)
							pcall(function()
								h:cleanForTiming(O)
							end)
							return
						end
					end
					if v3948 then
						local C = (v3949 / 1000) - (v3945 and v3947 or 0)
						if C > 0 then
							task.wait(C)
						end
						if not T.IsPlaying then
							P.warn("[AE] (%s) early-stop within %dms on %s", Z, v3949, _)
							local Z = W.expectOptionValue("IgnoreAnimationEndRate") or 0
							if W.expectToggleValue("AllowFailure") and not O.rpue and z:NextNumber(1, 100) <= Z and m.cdodge() then
								O._feintResolved = "continued"
								pcall(function()
									h:notify(O, "Early-stop feint \226\128\148 resisted (simulate human error).")
								end)
								return
							end
							O._feintResolved = "cancelled"
							pcall(function()
								h:notify(O, "Early-stop feint \226\128\148 reacting (cancelling pending actions).")
							end)
							pcall(function()
								h:cleanForTiming(O)
							end)
							return
						end
					end
				end)
			end
			if O.tag == "Critical" then
				O.nbfb = true
				O.ha = true
			end
			local Z = true
			if h.timing and h.track and h.track.IsPlaying then
				Z = false
			end
			if Z and h.timing and h.timing.duih then
				for C, C in next, h.tasks do
					if C.timing == h.timing and coroutine.status(C.thread) ~= "dead" then
						Z = false
						break
					end
				end
			end
			if Z then
				h:clean()
			end
			h.activeTimings[_] = T
			h.animDurationHistory[T] = tick()
			h.timing = O
			h.track = T
			h.offset = H.rdelay()
			O._feintResolved = nil
			O._feintResolvedAction = nil
			h._procWait = os.clock() - k
			if O.umoa then
				S()
				return h:module(O)
			end
			if not O.rpue then
				S()
				return h:actions(O)
			end
			local Z = f.new(O, H.rdelay(), h:uid(10))
			Z.track = T
			S()
			h:srpue(h.entity, O, Z)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8,[9]=c9,[10]=c10,[11]=c11,[12]=c12,[13]=c13,[14]=c14,[15]=c15,[16]=c16,[17]=c17,[18]=c18,[19]=c19,[20]=c20,[21]=c21,[22]=c22,[23]=c23,[24]=c24,[25]=c25,[26]=c26,[27]=c27,[28]=c28,[29]=c29,[30]=c30,[31]=c31,[32]=c32,[33]=c33,[34]=c34,[35]=c35,[36]=c36,[37]=c37,[38]=c38,[39]=c39,[40]=c40,[41]=c41,[42]=c42,[43]=c43,[44]=c44,[45]=c45,[46]=c46})
	end)(
		v3930,
		v3941,
		v3961,
		v3919,
		v3957,
		v3940,
		v3965,
		v3968,
		v3946,
		v3932,
		v3960,
		Logger,
		v3938,
		10,
		v3947,
		v3942,
		v3934,
		v3966,
		Configuration,
		v3939,
		v3927,
		f1232,
		v3945,
		v3935,
		v3936,
		f1231,
		v3925,
		v3948,
		players47,
		v3923,
		100,
		v3964,
		v3962,
		v3931,
		v3937,
		v3955,
		v3963,
		v3949,
		v3924,
		v3943,
		v3959,
		v3944,
		v4018,
		v3967,
		v3958,
		v3954,
		v3956
	)

	function v3928:clean()
		self.keyframes = {}
		v3917.clean(self)
	end

	function v3928.new(p1157, p1158)
		local FindFirstAncestorWhichIsA4 = p1157:FindFirstAncestorWhichIsA("Model")
		if not FindFirstAncestorWhichIsA4 then
			Logger.warn("AnimatorDefender.new(%s) - no entity, skipping.", p1157:GetFullName())
			return nil
		end
		local t4542 = setmetatable(v3917.new(), v3928)
		local v4028 = Signal.new(p1157.AnimationPlayed)
		t4542.animator = p1157
		t4542.manimations = p1158
		t4542.entity = FindFirstAncestorWhichIsA4
		t4542._entityPlayer = players47:GetPlayerFromCharacter(FindFirstAncestorWhichIsA4)
		t4542.track = nil
		t4542.timing = nil
		t4542.offset = nil
		t4542.keyframes = {}
		t4542.pbdata = {}
		t4542.rpbdata = {}
		t4542.sct = {}
		t4542.tsc = {}
		t4542.multiplier = {}
		t4542.animationHistory = {}
		t4542.permaBlockedAids = {}
		t4542.globalAnimHistory = {}
		t4542.activeTimings = {}
		t4542.animDurationHistory = {}
		t4542.lastAnimTime = nil
		t4542.maid:mark(v4028:connect(
			"AnimatorDefender_OnAnimationPlayed",
			((function(c0,c1)
				return (function(h)
				local O = h[1]
				local S = h[0]
				return function(h)
					if S[h] then
						return
					end
					task.spawn(function()
						O:process(h)
					end)
				end
			end)({[0]=c0,[1]=c1})
			end)(v3922, t4542))
		))
		return t4542
	end

	return v3928
