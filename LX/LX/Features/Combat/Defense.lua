	local v1943 = p515("Features/Combat/Objects/AnimatorDefender")
	local Configuration = p515("Utility/Configuration")
	local v1945 = p515("Features/Combat/Objects/EffectDefender")
	local v1946 = p515("Features/Combat/EntityHistory")
	p515("Utility/Finder")
	local v1947 = p515("Game/InputClient")
	local v1948 = p515("Game/Latency")
	local v1949 = p515("Utility/Logger")
	local Maid = p515("Utility/Maid")
	local v1950 = p515("Features/Combat/ParryEffects")
	local v1951 = p515("Features/Combat/Objects/PartDefender")
	local v1952 = p515("Game/QueuedBlocking")
	local v1953 = p515("Game/Timings/SaveManager")
	local Signal = p515("Utility/Signal")
	local v1955 = p515("Features/Combat/Objects/SoundDefender")
	p515("Features/Combat/StateListener")
	local TaskSpawner = p515("Utility/TaskSpawner")
	local v1957 = p515("Features/Combat/Objects/ThrownDefender")
	local t975 = { lastMantraActivate = nil }
	local players17 = game:GetService("Players")
	local replicatedStorage11 = game:GetService("ReplicatedStorage")
	local runService10 = game:GetService("RunService")
	local textChatService = game:GetService("TextChatService")
	local UserInputService = "UserInputService"
	local GetService4 = game:GetService(UserInputService)
	local v1958 = Maid.new()
	UserInputService = 0
	local t976 = {}
	local t977 = {}
	local t978 = {}
	local t979 = {}
	local _ = setmetatable
	local v1959 = { __mode = "k" }
	local v1960 = setmetatable({}, v1959)
	local t980 = {}
	v1959 = nil

	function shared.LarpantirX_CalcLocalSwingDuration()
		local v1961 = v1959 and v1959() or nil
		return v1961
	end

	v1959 = function()
		local Character31 = players17.LocalPlayer.Character
		if not Character31 then
			return nil
		end
		local v1962 = Character31:FindFirstChild("LeftHand")
		if not v1962 then
			v1962 = Character31:FindFirstChild("RightHand")
		end
		if not v1962 then
			return nil
		end
		local handWeapon = v1962:FindFirstChild("HandWeapon")
		if not handWeapon then
			return nil
		end
		local t981 = handWeapon:FindFirstChild("Stats")
		if t981 then
			t981 = t981:FindFirstChild("SwingSpeed")
		end
		local type2 = handWeapon:FindFirstChild("Type")
		if not (t981 and type2) then
			return nil
		end
		local Value7 = t981.Value
		local Value8 = type2.Value
		if not Value8 then
			Value8 = v194
		end
		local Speed = 1
		local FindFirstChildWhichIsA5 = Character31:FindFirstChildWhichIsA("Animator", true)
		local t982
		if FindFirstChildWhichIsA5 then
			local GetPlayingAnimationTracks = FindFirstChildWhichIsA5:GetPlayingAnimationTracks()
			local _ = next
			local v1963 = nil
			local _leave36 = false
			while true do
				v1963, t982 = next(GetPlayingAnimationTracks, v1963)
				if v1963 == nil then
					break
				end
				if t982.Priority == Enum.AnimationPriority.Action then
					_leave36 = true
					break
				end
			end
			if not _leave36 then
				t982 = nil
			end
			if t982 then
				Speed = t982.Speed
			end
		end
		local v1964
		v1964 = 0 < Speed and Speed or 1
		if Value8 == "Greataxe" then
			if v1964 == 1 then
				return 0.171 / v1964 + 0.25 / Value7
			end
			return 0.171 / v1964 + 0.12
		end
		if Value8 == "Greathammer" then
			if v1964 == 1 then
				return 0.15 / v1964 + 0.25 / Value7
			end
			return 0.15 / v1964 + 0.2
		end
		if Value8 == "Greatcannon" then
			if v1964 == 1 then
				return 0.155 / v1964 + 0.3
			end
			return 0.155 / v1964 + 0.16
		end
		if Value8 == "Rapier" then
			return 0.155 / v1964 + 0.12
		end
		if Value8 == "Bow" then
			return 0.147 / v1964 + 0.16
		end
		if Value8 == "Rifle" then
			return 0.174 / v1964 + 0.125
		end
		if Value8 == "Club" then
			return 0.18 / v1964 + 0.1
		end
		if Value8 == "Twinblade" then
			return 0.15 / v1964 + 0.05
		end
		if Value8 == "Spear" then
			return 0.15 / v1964 + 0.1
		end
		if Value8 == "Greatsword" then
			return 0.158 / v1964 + 0.15
		end
		if Value8 == "Fist" then
			return 0.14 / v1964 + 0.13
		end
		if Value8 == "Dagger" then
			return 0.15 / v1964 + 0.075
		end
		if Value8 == "Sword" then
			return 0.15 / v1964 + 0.1
		end
		return nil
	end

	local v1965 = 0
	local v1966, v1967, v1968
	local v1969 = 0.02
	local v1970 = 2

	local function f810()
		local v1971 = os.clock()
		if v1971 - v1965 < v1969 then
			return v1966, v1967, v1968
		end
		v1965 = v1971
		local huge9 = math.huge
		local v1972, v1973
		local _ = next
		local v1974 = t979
		local v1975 = nil
		while true do
			local t983
			v1975, t983 = next(v1974, v1975)
			if v1975 == nil then
				break
			end
			local tasks = t983.tasks
			if tasks then
				local _ = next
				local v1976 = nil
				while true do
					local t984
					v1976, t984 = next(tasks, v1976)
					if v1976 == nil then
						break
					end
					if t984.thread then
						if not (coroutine.status(t984.thread) == "dead" or not t984.createdAt) then
							local v1977, v1978
							v1978, v1977 = pcall(t984.delay)
							if v1978 and type(v1977) == "number" then
								local v1979 = v1977 - (v1971 - t984.createdAt)
								local v1980 = nil
								if 0 < v1979 then
									v1980 = v1971 + v1979
								elseif -v1970 < v1979 then
									v1980 = v1971
								end
								if v1980 and v1980 < huge9 then
									v1973 = t984
									v1972 = t983
									huge9 = v1980
								end
							end
						end
					end
				end
			end
		end
		local v1981
		if huge9 == math.huge then
			v1981 = nil -- FIX: Lua's "condition and nil or value" idiom falls through to value; no pending task must stay nil.
		else
			v1981 = huge9
		end
		v1966 = v1981
		v1967 = v1972
		v1968 = v1973
		return v1966, v1967, v1968
	end

	local v1982 = 6

	local function f811(p516, p517, p518)
		if not (p516 and p517 and p517.hitbox) then
			return false
		end
		local entity = p516.entity
		if not entity then
			return false
		end
		local humanoidRootPart17 = entity:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart17 then
			return false
		end
		local t985 = shared.LarpantirX_LP
		if not t985 then
			t985 = players17.LocalPlayer
		end
		if t985 then
			t985 = t985.Character
		end
		if t985 then
			t985 = t985:FindFirstChild("HumanoidRootPart")
		end
		if not t985 then
			return false
		end
		local v1983 = os.clock()
		local v1984 = math.max(0, p518 - v1983)
		local t986 = humanoidRootPart17.AssemblyLinearVelocity * v1984
		if v1982 < t986.Magnitude then
			t986 = t986.Unit * v1982
		end
		local v1985 = CFrame.new(humanoidRootPart17.Position + t986) * humanoidRootPart17.CFrame.Rotation
		local t987 = t985.AssemblyLinearVelocity * v1984
		if v1982 < t987.Magnitude then
			t987 = t987.Unit * v1982
		end
		local Position6 = t985.Position
		local t988 = Vector3.new(p517.hitbox.X, p517.hitbox.Y, p517.hitbox.Z)
		if t988.X <= 0 or t988.Y <= 0 or t988.Z <= 0 then
			return false
		end
		local PointToObjectSpace = v1985:PointToObjectSpace(Position6 + t987)
		local t989 = t988 * 0.5
		local v1986
		v1986 = math.abs(PointToObjectSpace.X) <= t989.X
		if v1986 then
			v1986 = math.abs(PointToObjectSpace.Y) <= t989.Y
		end
		if v1986 then
			v1986 = math.abs(PointToObjectSpace.Z) <= t989.Z
		end
		return v1986
	end

	local function f812SpamSafeTask()
		local v1987 = os.clock()
		local huge9 = math.huge
		local v1988, v1989
		for _, t990 in next, t979 do
			local entity = t990 and t990.entity
			local trackLive = true
			if t990 and t990.__type == "Animation" then
				trackLive = t990.track and t990.track.IsPlaying
			end
			if entity and entity.Parent and trackLive and t990.tasks then
				for _, t991 in next, t990.tasks do
					local action = t991 and t991.blockInputAction
					if action and action.hitbox and t991.thread and t991.createdAt and type(t991.delay) == "function" and coroutine.status(t991.thread) ~= "dead" then
						local v1990, v1991 = pcall(t991.when, t991)
						if v1990 and type(v1991) == "number" and v1987 - 0.03 <= v1991 and v1991 <= v1987 + 0.35 and v1991 < huge9 and f811(t990, action, v1991) then
							huge9 = v1991
							v1988 = t990
							v1989 = t991
						end
					end
				end
			end
		end
		if huge9 == math.huge then
			return nil
		end
		return huge9, v1988, v1989
	end

	local v1987 = nil
	local v1988 = 0.06
	local v1994SpamSafeMaxBlock = 0.25 -- FIX: fail open after a short continuous hold; animation spam cannot trap M1.
	local v1994SpamSafeRelease = 0.12
	local v1994SpamSafeStartedAt = 0
	local v1994SpamSafeBypassUntil = 0
	local v2020 = false
	local Dynamic = "Dynamic"
	local v2021 = 8
	local t1001 = {}

	local function f812(key77)
		if not v2020 then
			v1994SpamSafeStartedAt = 0
			return false
		end
		if not t1001[key77] then
			v1994SpamSafeStartedAt = 0
			return false
		end
		local blockInputMode = Dynamic
		local action, t990, v1989
		if blockInputMode == "Spam-Safe" then
			v1989, t990, action = f812SpamSafeTask()
		else
			v1989, t990, action = f810()
		end
		if not v1989 then
			v1994SpamSafeStartedAt = 0
			return false
		end
		local v1990 = os.clock()
		local t990Task = action
		local timing
		if action then
			timing = action.timing
		else
			timing = action
		end
		if action then
			action = action.action
		end
		if blockInputMode == "Spam-Safe" then
			local spamSafeAction = t990Task and t990Task.blockInputAction
			if not (spamSafeAction and f811(t990, spamSafeAction, v1989)) then
				v1994SpamSafeStartedAt = 0
				return false
			end
			if v1990 < v1994SpamSafeBypassUntil then
				return false
			end
			if v1994SpamSafeStartedAt == 0 then
				v1994SpamSafeStartedAt = v1990
			end
			if v1994SpamSafeMaxBlock <= v1990 - v1994SpamSafeStartedAt then
				v1994SpamSafeStartedAt = 0
				v1994SpamSafeBypassUntil = v1990 + v1994SpamSafeRelease
				return false
			end
			return true
		end
		local v1991
		if blockInputMode == "Custom" then
			local blockInputRange = v2021
			if not blockInputRange then
				blockInputRange = 0.4
			end
			v1991 = v1989 - v1990 <= blockInputRange
			return v1991
		end
		local v1992
		if blockInputMode == "Normal" then
			v1992 = v1990 - 0.03 <= v1989
			return v1992
		end
		if blockInputMode ~= "Dynamic" then
			return false
		end
		local v1993
		if timing and timing.ha then
			v1993 = v1990 - 0.03 <= v1989
			return v1993
		end
		local t991
		if t990 then
			t991 = t990.entity
		else
			t991 = t990
		end
		if t991 then
			t991 = t990.entity:FindFirstChild("HumanoidRootPart")
		end
		local t992 = shared.LarpantirX_LP
		if not t992 then
			t992 = players17.LocalPlayer
		end
		if t992 then
			t992 = t992.Character
		end
		if t992 then
			t992 = t992:FindFirstChild("HumanoidRootPart")
		end
		if t991 and t992 then
			local t993 = t991.Position - t992.Position
			if 0.001 < t993.Magnitude and t992.CFrame.LookVector:Dot(t993.Unit) < 0 then
				return true
			end
		end
		local v1994 = v1959()
		if not v1994 then
			v1994 = 0.4
		end
		local v1995 = v1990 + v1994 + v1948.sdelay()
		if v1995 + (v1948.rtt() + v1988) < v1989 then
			if action and t990 and f811(t990, action, v1995) then
				return true
			end
			return false
		end
		if action and t990 then
			return (f811(t990, action, v1989))
		end
		return true
	end

	local function f813()
		return (f812("M1"))
	end

	t975.shouldBlockM1 = f813

	f813 = function()
		return (f812("Mantra"))
	end

	t975.shouldBlockMantra = f813

	f813 = function()
		local _ = next
		local v1996 = t979
		local v1997 = nil
		while true do
			local v1998
			v1997, v1998 = next(v1996, v1997)
			if v1997 == nil then
				break
			end
			if v1998 then
				local v1999 = v1998

				local function f814()
					v1999:clean()
				end

				pcall(f814)
			end
		end
	end

	t975.cancelAllReactions = f813

	f813 = function(p519, p520)
		if type(p519) ~= "number" then
			return
		end
		local _ = next
		local v2000 = t979
		local v2001 = nil
		while true do
			local tasks2
			v2001, tasks2 = next(v2000, v2001)
			if v2001 == nil then
				break
			end
			if not (tasks2 and tasks2.__type == "Part" and tasks2.instance or
				p520 and tasks2 and (tasks2.entity and tasks2.entity.Name ~= p520)) then
				if tasks2 then
					tasks2 = tasks2.tasks
				end
				if tasks2 then
					local _ = next
					local v2002 = nil
					while true do
						local t994
						v2002, t994 = next(tasks2, v2002)
						if v2002 == nil then
							break
						end
						if not (t994.forced or not t994.thread) then
							if not (coroutine.status(t994.thread) == "dead" or not t994.createdAt) then
								local v2003, v2004
								v2004, v2003 = pcall(t994.delay)
								if v2004 and type(v2003) == "number" and
									t994.createdAt + v2003 <= p519 then
									local v2005 = t994

									local function f815()
										v2005:cancel()
									end

									pcall(f815)
									tasks2[v2002] = nil
								end
							end
						end
					end
				end
			end
		end
	end

	t975.cancelTasksFiringBefore = f813
	f813 = 0
	local v2006 = 0.2

	local function f816()
		local v2007 = os.clock()
		if v2007 - f813 < v2006 then
			return
		end
		f813 = v2007
		local _ = next
		local v2008 = t979
		local v2009 = nil
		while true do
			local t995
			v2009, t995 = next(v2008, v2009)
			if v2009 == nil then
				break
			end
			if t995.__type == "Animation" and (t995.tasks and t995.afeint) then
				local _ = next
				local tasks3 = t995.tasks
				local v2010 = nil
				while true do
					local _continue40 = false
					local t996
					v2010, t996 = next(tasks3, v2010)
					if v2010 == nil then
						break
					end
					if t996 and t996.timing and t996.action then
						if t996.thread then
							if coroutine.status(t996.thread) == "dead" then
								_continue40 = true
							end
						end
						if _continue40 then
							continue
						end
						local v2011 = t996.action
						if v2011 then
							v2011 = t996.action._type
						end
						if v2011 == v193 then
							local startedAt = t996.startedAt
							local _when = t996.action._when
							if not _when then
								_when = 0
							end
							if not (startedAt and 0 < _when and
								_when / 1000 - (v2007 - startedAt) <= 0) then
								local _ = pcall
								local afeint = t995.afeint
								local timing2 = t996.timing
								local action2 = t996.action
								if not startedAt then
									startedAt = v2007
								end
								pcall(afeint, t995, timing2, action2, startedAt, true, nil)
							end
						end
					end
				end
			end
		end
	end

	t975.tryFeintAllPending = f816

	f816 = function()
		local v2012 = 0
		local t997 = {}
		local _ = next
		local v2013 = t979
		local v2014 = nil
		while true do
			local t998
			v2014, t998 = next(v2013, v2014)
			if v2014 == nil then
				break
			end
			if t998 and t998.tasks then
				local v2015 = t998.entity
				if not v2015 then
					v2015 = t998.part
				end
				if not v2015 then
					v2015 = t998.sound
				end
				if v2015 then
					local t999 = t997[v2015]
					local _ = next
					local tasks4 = t998.tasks
					local v2016 = nil
					while true do
						local t1000
						v2016, t1000 = next(tasks4, v2016)
						if v2016 == nil then
							break
						end
						local timing3 = t1000.timing
						if timing3 then
							if not t999 then
								t999 = {}
								t997[v2015] = t999
							end
							if not t999[timing3] then
								t999[timing3] = true
								v2012 = v2012 + 1
							end
						end
					end
				end
			end
		end
		return v2012
	end

	t975.totalPendingActions = f816
	f816 = nil
	local v2017 = nil
	local v2018 = false
	local v2019 = false
	local v2022 = false
	local v2023 = false
	local v2024 = false
	local v2025 = false
	local v2026 = 0

	local function f817()
		v2026 = os.clock()
		local v2027
		v2027 = Configuration.expectToggleValue("BlockInput") == true
		v2020 = v2027
		local Dynamic2 = Configuration.expectOptionValue("BlockInputMode")
		if not Dynamic2 then
			Dynamic2 = "Dynamic"
		end
		Dynamic = Dynamic2
		if Dynamic ~= "Spam-Safe" then
			v1994SpamSafeStartedAt = 0
			v1994SpamSafeBypassUntil = 0
		end
		local v2028 = Configuration.expectOptionValue("BlockInputRange")
		if type(v2028) ~= "number" then
			v2028 = 0.4
		else
			v2028 = math.clamp(v2028, 0.05, 2) -- FIX: saved-config corruption must not throw from the FireServer hook or exceed the UI contract
		end
		v2021 = v2028
		local t1002 = Configuration.expectOptionValue("BlockInputTarget")
		if type(t1002) ~= "table" or not (t1002.M1 or t1002.Mantra) then
			t1002 = { M1 = true, Mantra = true }
		end
		t1001 = t1002
		local v2029
		v2029 = Configuration.expectToggleValue("M1Hold") == true
		v2022 = v2029
		local v2030
		v2030 = Configuration.expectToggleValue("AutoWisp") == true
		v2023 = v2030
		local v2031 = v2024
		local v2032
		v2032 = Configuration.expectToggleValue("EnableAutoDefense") == true
		v2024 = v2032
		local v2033
		v2033 = Configuration.expectToggleValue("ClientEffectLogging") == true
		v2025 = v2033
		if not (v2031 or not v2024) then
			local _ = next
			local v2034 = t978
			local v2035 = nil
			while true do
				local v2036
				v2035, v2036 = next(v2034, v2035)
				if v2035 == nil then
					break
				end
				local v2037 = v2036

				local function f818()
					v2037:clean()
				end

				pcall(f818)
			end
		end
		if v2031 and not v2024 then
			local _ = next
			local v2038 = t979
			local v2039 = nil
			while true do
				local v2040
				v2039, v2040 = next(v2038, v2039)
				if v2039 == nil then
					break
				end
				local v2041 = v2040

				local function f819()
					local _bpGen = v2041._bpGen
					if not _bpGen then
						_bpGen = 0
					end
					v2041._bpGen = _bpGen + 1
					if v2041.tasks then
						local _ = next
						local tasks5 = v2041.tasks
						local v2042 = nil
						while true do
							local v2043
							v2042, v2043 = next(tasks5, v2042)
							if v2042 == nil then
								break
							end
							local v2044 = v2043

							local function f820()
								v2044:cancel()
							end

							pcall(f820)
						end
						table.clear(v2041.tasks)
					end
					if v2041.hmaid then
						local function f821()
							v2041.hmaid:clean()
						end

						pcall(f821)
					end
					if v2041.tmaid then
						local function f822()
							v2041.tmaid:clean()
						end

						pcall(f822)
					end
					if v2041.clhook then
						local function f823()
							v2041:clhook()
						end

						pcall(f823)
					end
					v2041.markers = {}
					v2041.afeinted = false
					v2041._lastParryFired = nil
				end

				pcall(f819)
			end

			local function f824()
				v1952.stop("Defender_StartBlock")
			end

			pcall(f824)

			local function f825()
				v1952.stop("Defender_Deflect")
			end

			pcall(f825)

			local function f826()
				v1952.stop("Defender_BlockFallback")
			end

			pcall(f826)

			local function f827()
				v1952.stop("AutoMantraFollowup")
			end

			pcall(f827)
			v1949.dismissAll()
		end
	end

	local v2045 = os.clock()
	local v2046 = os.clock()
	local v2047 = os.clock()
	local v2048 = os.clock()
	local v2049, v2050
	local v2051 = 0

	local function f828(p521)
		local v2052 = v1943.new(p521, t980)
		if not v2052 then
			return
		end
		t979[p521] = v2052
		t978[p521] = v2052
	end

	local function f829(p522)
		local FindFirstAncestorWhichIsA = p522:FindFirstAncestorWhichIsA("BasePart")
		if not FindFirstAncestorWhichIsA then
			return
		end
		t979[p522] = v1955.new(p522, FindFirstAncestorWhichIsA)
	end

	local v2053 = 1000

	local function f830(p523)
		local t1003 = players17.LocalPlayer
		if t1003 then
			t1003 = players17.LocalPlayer.Character
		end
		if t1003 then
			t1003 = t1003:FindFirstChild("HumanoidRootPart")
		end
		if not t1003 then
			return true
		end
		local v2054
		v2054 = (t1003.Position - p523).Magnitude <= v2053
		return v2054
	end

	local function f831(p524)
		if not p524 then
			return false
		end
		if players17:GetPlayerFromCharacter(p524) then
			return true
		end
		local v2055
		v2055 = not (players17:FindFirstChild(p524.Name) == nil)
		return v2055
	end

	local t1004 = {
		Part = true,
		MeshPart = true,
		UnionOperation = true,
		WedgePart = true,
		CornerWedgePart = true,
		TrussPart = true,
		SpawnLocation = true,
		Seat = true,
		VehicleSeat = true
	}
	local _ = setmetatable
	local t1005 = { __mode = "k" }
	local v2056 = setmetatable({}, t1005)

	local function f832(key78)
		if v2056[key78] then
			return
		end
		local FindFirstChildOfClass18 = key78:FindFirstChildOfClass("Animator")
		if FindFirstChildOfClass18 then
			f828(FindFirstChildOfClass18)
		end

		local function f833(p525)
			if shared.LarpantirX_Dying then
				return
			end
			if p525:IsA("Animator") then
				f828(p525)
			end
		end

		v2056[key78] = key78.ChildAdded:Connect(f833)
	end

	local function f834(p526)
		local ClassName = p526.ClassName
		if ClassName == "AnimationController" and
			Configuration.expectToggleValue("DetectAnimationControllers") then
			f832(p526)
			return
		end
		if not (ClassName == "Animator" or ClassName == "Sound" or
			(ClassName == "AudioPlayer" or t1004[ClassName])) then
			return
		end
		if ClassName == "Animator" then
			return (f828(p526))
		end
		if ClassName ~= "Sound" then
			if ClassName == "AudioPlayer" then
				v1950.onAudioPlayerAdded(p526)
				return
			end
			local Name4 = p526.Name
			if not (v1953.ps:index(Name4) or v1953.ps:prefix(Name4)) then
				return
			end
			if f831((p526:FindFirstAncestorWhichIsA("Model"))) and not f830(p526.Position) then
				return
			end
			return (t975.cdpo(p526))
		end
		v1950.onSoundAdded(p526)
		local Name5 = p526.Name
		local v2057
		v2057 = Name5 == "REP_SOUND_1241766316"
		if not (v2057 or v1953.ss:index(Name5) or v1953.ss:prefix(Name5)) then
			return
		end
		local FindFirstAncestorWhichIsA2 = p526:FindFirstAncestorWhichIsA("BasePart")
		local FindFirstAncestorWhichIsA3
		if FindFirstAncestorWhichIsA2 then
			FindFirstAncestorWhichIsA3 = FindFirstAncestorWhichIsA2:FindFirstAncestorWhichIsA("Model")
		else
			FindFirstAncestorWhichIsA3 = FindFirstAncestorWhichIsA2
		end
		if FindFirstAncestorWhichIsA2 and f831(FindFirstAncestorWhichIsA3) and
			not f830(FindFirstAncestorWhichIsA2.Position) then
			return
		end
		if v2057 and FindFirstAncestorWhichIsA2 and
			(FindFirstAncestorWhichIsA2.Name == "Head" and FindFirstAncestorWhichIsA3) then
			local FindFirstChildWhichIsA6 = FindFirstAncestorWhichIsA3:FindFirstChildWhichIsA("Animator", true)
			if FindFirstChildWhichIsA6 then
				FindFirstChildWhichIsA6 = t978[FindFirstChildWhichIsA6]
			end
			if FindFirstChildWhichIsA6 then
				FindFirstChildWhichIsA6:clean()
			end
		end
		return (f829(p526))
	end

	local function f835(key79)
		local t1006 = t979[key79]
		if not t1006 then
			return
		end
		if t1006.rpbdata then
			v1960[key79] = t1006.rpbdata
		end
		if t976[key79] then
			t976[key79] = nil
		end
		if t977[key79] then
			t977[key79] = nil
		end
		if t978[key79] then
			t978[key79] = nil
		end
		t1006:detach()
		t979[key79] = nil
	end

	local function f836(p527, p528)
		if not p527 then
			return
		end
		if not (v1953.es:index(p527) or v1953.es:prefix(p527)) then
			return
		end
		if not (p528 and typeof(p528) == "table") then
			p528 = {}
		end
		local v2058
		if v2025 then
			local t1007 = players17.LocalPlayer.Character
			if t1007 then
				t1007 = t1007:FindFirstChild("HumanoidRootPart")
			end
			if t1007 then
				local live6 = workspace:FindFirstChild("Live")
				local humanoidRootPart18 = nil
				if live6 then
					local _ = next
					local v2059 = nil
					while true do
						local t1008
						v2059, t1008 = next(p528, v2059)
						if v2059 == nil then
							break
						end
						if typeof(t1008) == "Instance" and t1008.Parent == live6 then
							humanoidRootPart18 = t1008
							break
						end
					end
				end
				if humanoidRootPart18 then
					humanoidRootPart18 = humanoidRootPart18:FindFirstChild("HumanoidRootPart")
				end
				if not (humanoidRootPart18 and
					not (humanoidRootPart18 and
						(t1007.Position - humanoidRootPart18.Position).Magnitude <= 50)) then
					local t1009 = {}
					local _ = next
					local v2060 = nil
					while true do
						local v2061
						v2060, v2061 = next(p528, v2060)
						if v2060 == nil then
							break
						end
						local _ = string.format
						local text12 = tostring(v2060)
						v2058 = typeof(v2061) == "Instance" and v2061:GetFullName() or tostring(v2061)
						t1009[#t1009 + 1] = string.format("  %s = %s (%s)", text12, v2058, typeof(v2061))
					end
					local _ = print
					print(string.format( -- FIX: format result was dropped
						"[ClientEffect] '%s'\n%s",
						tostring(p527),
						table.concat(t1009, "\n")
					))
				end
			end
		end
		local live7 = workspace:FindFirstChild("Live")
		if live7 then
			local _ = next
			local v2062 = nil
			while true do
				local t1010
				v2062, t1010 = next(p528, v2062)
				if v2062 == nil then
					break
				end
				if typeof(t1010) == "Instance" and t1010.Parent == live7 then
					local humanoidRootPart19 = t1010:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart19 and not f830(humanoidRootPart19.Position) then
						return
					end
					break
				end
			end
		end
		t979[p528] = v1945.new(p527, p528)
	end

	local function f837()
		if not v2024 then
			return
		end
		if os.clock() - v2047 <= 0.1 then
			return
		end
		v2047 = os.clock()
		local Character32 = players17.LocalPlayer.Character
		if not Character32 then
			return
		end
		local humanoidRootPart20 = Character32:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart20 then
			return
		end
		v1946.add(
			players17.LocalPlayer,
			humanoidRootPart20.CFrame,
			humanoidRootPart20.AssemblyLinearVelocity,
			tick()
		)
		local LocalPlayer25 = players17.LocalPlayer
		local _ = next
		local v2063, v2064
		v2064, v2063 = players17:GetPlayers()
		while true do
			local t1011
			v2063, t1011 = next(v2064, v2063)
			if v2063 == nil then
				break
			end
			if t1011 ~= LocalPlayer25 then
				local Character33 = t1011.Character
				if Character33 then
					local humanoidRootPart21 = Character33:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart21 then
						v1946.add(
							Character33,
							humanoidRootPart21.CFrame,
							humanoidRootPart20.AssemblyLinearVelocity,
							tick()
						)
					end
				end
			end
		end
	end

	local function f838(p529)
		local LocalPlayer26 = players17.LocalPlayer
		if not LocalPlayer26 then
			return nil
		end
		local v2065 = LocalPlayer26:FindFirstChild("PlayerGui")
		local _ = ipairs
		local items14 = {
			"BackpackGui",
			"RightFrame",
			"TalentSheet",
			"Container",
			"TalentScroll",
			"Owned",
			p529
		}
		for _, value47 in ipairs(items14) do
			if not v2065 then
				return nil
			end
			v2065 = v2065:FindFirstChild(value47)
		end
		return v2065
	end

	local v2066 = nil
	local v2067 = table.create(5)
	local v2068 = Enum.KeyCode.A
	local v2069 = Enum.KeyCode.W
	local v2070 = Enum.KeyCode.D
	local v2071 = Enum.KeyCode.E
	local v2072 = Enum.KeyCode.Q
	v2067[1] = v2068
	v2067[2] = v2069
	v2067[3] = v2070
	v2067[4] = v2071
	v2067[5] = v2072

	local function f839()
		if not Configuration.expectToggleValue("AutoGoldenTongue") then
			return
		end
		if os.clock() - v2046 <= 1 then
			return
		end
		v2046 = os.clock()
		if not f838("Golden Tongue") then
			return
		end
		local effectReplicator22 = replicatedStorage11:FindFirstChild("EffectReplicator")
		if not effectReplicator22 then
			return
		end
		local v2073 = p515(effectReplicator22)
		if not v2073 then
			return
		end
		if v2073:FindEffect("GoldCool") then
			return
		end
		if Configuration.expectToggleValue("CheckIfInCombat") and not v2073:FindEffect("DangerPvP") then
			return
		end
		local Hidden = Configuration.expectOptionValue("AutoGoldenTongueMode")
		if not Hidden then
			Hidden = "Hidden"
		end
		if Hidden == "Legit" then
			if v2073:FindEffect("LightAttack") or v2073:FindEffect("MidAttack") or
				(v2073:FindEffect("CastingSpell") or v2073:FindEffect("UsingSpell")) or
				(v2073:FindEffect("UsingCritical") or v2073:FindEffect("Action") or
					(v2073:FindEffect("MobileAction") or v2073:FindEffect("Stun"))) or
				v2073:FindEffect("Knocked") then
				return
			end
			if not v2066 then
				v2066 = Instance.new("VirtualInputManager")
			end
			local v2074 = v1958
			local v2075 = v2067[math.random(1, #v2067)]

			local function f840()
				local function f841()
					v2066:SendKeyEvent(true, v2075, false, game)
				end

				pcall(f841)
				task.wait(0.04)

				local function f842()
					v2066:SendKeyEvent(false, v2075, false, game)
				end

				pcall(f842)
			end

			v2074:mark(TaskSpawner.spawn("Defender_GoldenTongueLegitKey", f840))
			return
		end
		local t1012 = textChatService:FindFirstChild("TextChannels")
		if t1012 then
			local rbxGeneral = t1012:FindFirstChild("RBXGeneral")
			if rbxGeneral then
				t1012 = rbxGeneral
			else
				t1012 = t1012:FindFirstChild("RBXSystem")
			end
		end
		if not t1012 then
			return
		end
		v1958:mark(TaskSpawner.spawn("Defender_GoldenTongueSendAsync", t1012.SendAsync, t1012, "/e w"))
	end

	function t975.visualizations()
		local _ = next
		local v2076 = t979
		local v2077 = nil
		while true do
			local t1013
			v2077, t1013 = next(v2076, v2077)
			if v2077 == nil then
				break
			end
			local _ = next
			local _tasks4 = t1013.hmaid._tasks
			local v2078 = nil
			while true do
				local v2079
				v2078, v2079 = next(_tasks4, v2078)
				if v2078 == nil then
					break
				end
				if typeof(v2079) == "Instance" then
					local v2080 = Configuration.expectToggleValue("EnableVisualizations") and 0.2 or 1
					v2079.Transparency = v2080
				end
			end
		end
	end

	local function f843()
		if not Configuration.expectToggleValue("EnableVisualizations") then
			return
		end
		if os.clock() - v2045 <= 2 then
			return
		end
		v2045 = os.clock()
		local _ = next
		local v2081 = t979
		local v2082 = nil
		while true do
			local t1014
			v2082, t1014 = next(v2081, v2082)
			if v2082 == nil then
				break
			end
			local _ = next
			local _tasks5 = t1014.hmaid._tasks
			local v2083 = nil
			while true do
				local t1015
				v2083, t1015 = next(_tasks5, v2083)
				if v2083 == nil then
					break
				end
				if typeof(t1015) == "Instance" and not t1015.Parent then
					t1014.hmaid._tasks[v2083] = nil
				end
			end
		end
	end

	local function f844(p530, p531)
		if v2050 then
			local v2084 = os.clock()
			local v2085 = v2050
			local v2086 = Configuration.expectOptionValue("AutoWispDelay")
			if not v2086 then
				v2086 = 0
			end
			if v2084 - v2085 <= v2086 then
				local warn9 = v1949.warn
				local v2087 = os.clock()
				local v2088 = v2050
				local v2089 = os.clock()
				local v2090 = v2050
				local v2091 = Configuration.expectOptionValue("AutoWispDelay")
				if not v2091 then
					v2091 = 0
				end
				return (warn9(
					"(%.2f - %.2f = %.2f vs. %.2f) Auto Wisp is on cooldown.",
					v2087,
					v2088,
					v2089 - v2090,
					v2091
				))
			end
		end
		if v2049 and os.clock() - v2049 <= 0.05 then
			return (v1949.warn(
				"(%.2f - %.2f = %.2f vs. %.2f) Auto Wisp shift is on forced cooldown.",
				os.clock(),
				v2049,
				os.clock() - v2049,
				0.05
			))
		end
		if v2019 then
			return (v1949.warn("Auto Wisp is locked."))
		end
		if p530 <= 0 or #p531 < p530 then
			return (v1949.warn("Invalid position (%i vs. %i) for Auto Wisp.", p530, #p531))
		end
		local sub8 = p531:sub(p530, p530)
		local t1016 = { Z = 1, X = 2, C = 3, V = 4 }
		local v2092 = t1016[sub8]
		if not v2092 then
			return (v1949.warn("Invalid character (%s) for Auto Wisp.", tostring(sub8)))
		end
		if not players17.LocalPlayer.Character then
			return
		end
		local effectReplicator23 = replicatedStorage11:FindFirstChild("EffectReplicator")
		if not effectReplicator23 then
			return
		end
		local v2093 = p515(effectReplicator23)
		if not v2093 then
			return
		end
		if not v2093:HasEffect("RitualCastingSpell") then
			return (v1949.warn("RitualCastingSpell effect not found."))
		end
		if v2093:HasEffect("Knocked") then
			return (v1949.warn("Knocked effect found."))
		end
		local v2094 = replicatedStorage11:FindFirstChild("Requests")
		if v2094 then
			v2094 = v2094:FindFirstChild("Mantras")
		end
		if v2094 then
			v2094 = v2094:FindFirstChild("RitualSpellInput")
		end
		if not v2094 then
			return (v1949.warn("RitualSpellInput remote not found."))
		end
		v1949.warn(
			"Sending event for character (%s=%i) with position (%i) and string (%s).",
			sub8,
			v2092,
			p530,
			p531
		)
		v2019 = true
		v2050 = os.clock()
		v2094:FireServer(v2092)
	end

	local function f845()
		local _ = next
		local v2095, v2096
		v2096, v2095 = players17:GetPlayers()
		while true do
			local t1017
			v2095, t1017 = next(v2096, v2095)
			if v2095 == nil then
				break
			end
			if t1017 ~= players17.LocalPlayer then
				local Character34 = t1017.Character
				if Character34 then
					local FindFirstChildOfClass19 = Character34:FindFirstChildOfClass("Humanoid")
					if FindFirstChildOfClass19 then
						local FindFirstChildOfClass20 = FindFirstChildOfClass19:FindFirstChildOfClass("Animator")
						if FindFirstChildOfClass20 and not t978[FindFirstChildOfClass20] then
							f828(FindFirstChildOfClass20)
						end
					end
				end
			end
		end
	end

	local v2097 = 1000

	local function f846()
		f817()
		if not (v2024 or v2022 or v2023) then
			return
		end
		if v2023 and v2017 and f816 then
			f844(v2017, f816)
		end
		if v2024 and 1 < os.clock() - v2051 then
			v2051 = os.clock()
			f845()
		end
		local v2098 = os.clock()
		if 2 < v2098 - v2048 then
			v2048 = v2098
			local _ = next
			local v2099 = t979
			local v2100 = nil
			while true do
				local t1018
				v2100, t1018 = next(v2099, v2100)
				if v2100 == nil then
					break
				end
				if t1018.__type == "Effect" then
					if t1018.thread and coroutine.status(t1018.thread) == "dead" then -- FIX: .thread can be nil; guarded as at L24621/L24917
						t1018:detach()
						t979[v2100] = nil
					end
				end
			end
			local _ = next
			local v2101 = t978
			local t1019 = nil
			while true do
				local t1020
				t1019, t1020 = next(v2101, t1019)
				if t1019 == nil then
					break
				end
				local v2102 = false
				if t1019 and t1019.Parent ~= nil then
					local entity2 = t1020.entity
					if not (entity2 and entity2.Parent ~= nil) then
						v2102 = true
					end
				else
					v2102 = true
				end
				if v2102 then
					local v2103 = t1020

					local function f847()
						v2103:detach()
					end

					pcall(f847)
					t978[t1019] = nil
					t979[t1019] = nil
				end
			end
		end
		if v2024 then
			local v2104 = os.clock()
			local t1021 = shared.LarpantirX_LP
			if not t1021 then
				t1021 = players17.LocalPlayer
			end
			if t1021 then
				t1021 = t1021.Character
			end
			if t1021 then
				t1021 = t1021:FindFirstChild("HumanoidRootPart")
			end
			if t1021 then
				t1021 = t1021.Position
			end
			local v2105 = v2097 * v2097
			UserInputService = UserInputService + 1
			if 2 <= UserInputService then
				UserInputService = 0
				local _ = next
				local v2110 = t978
				local key48 = nil
				while true do
					local _continue48 = false
					local defender48
					key48, defender48 = next(v2110, key48) -- FIX: next() iteration header was dropped
					if key48 == nil then
						break
					end
					local t1022 = defender48._cachedHrp
					if not (t1022 and t1022.Parent) then
						t1022 = defender48.entity
						if t1022 then
							t1022 = t1022:FindFirstChild("HumanoidRootPart")
						end
						defender48._cachedHrp = t1022
					end
					if not t1022 then
						local entity3 = defender48.entity
						if not (entity3 and entity3.Parent) then
							local v2106 = defender48

							local function f848()
								v2106:detach()
							end

							pcall(f848)
							t978[key48] = nil
							t979[key48] = nil
							_continue48 = true
						end
					end
					if _continue48 then
						continue
					end
					if t1021 and t1022 then
						local t1023 = t1022.Position - t1021
						if v2105 < t1023.X * t1023.X + t1023.Y * t1023.Y + t1023.Z * t1023.Z then
							_continue48 = true
						end
					end
					if _continue48 then
						continue
					end
					defender48:update()
				end
			end
			local _ = next
			local v2107 = t976
			local v2108 = nil
			while true do
				local _continue49 = false
				local t1024
				v2108, t1024 = next(v2107, v2108)
				if v2108 == nil then
					break
				end
				local part = t1024.part
				if part and part.Parent then
					if t1021 then
						local t1025 = part.Position - t1021
						if v2105 < t1025.X * t1025.X + t1025.Y * t1025.Y + t1025.Z * t1025.Z then
							_continue49 = true
						end
					end
					if _continue49 then
						continue
					end
					t1024:update()
				else
					local v2109 = t1024

					local function f849()
						v2109:detach()
					end

					pcall(f849)
					t976[v2108] = nil
					t979[v2108] = nil
				end
			end
			local _ = next
			local v2110 = t977
			local v2111 = nil
			while true do
				local t1026
				v2111, t1026 = next(v2110, v2111)
				if v2111 == nil then
					break
				end
				if t1026.instance and t1026.instance.Parent then
					t1026:update()
				else
					t1026:detach()
					t977[v2111] = nil
					t979[v2111] = nil
				end
			end
			local v2112 = os.clock() - v2104
			local v2113 = shared.LarpantirX_Perf
			if not v2113 then
				v2113 = {}
				shared.LarpantirX_Perf = v2113
			end
			v2113.updateDefenders = v2112 * 1000
		end
		if v2022 and v2018 and not f812("M1") then
			v1947.left(players17.LocalPlayer:GetMouse().Hit, true)
		end
	end

	function t975.cdpo(p532, p533)
		if p533 and (p533.cbm or p533.umoa) then
			p533.name = p533.name
			p533.imxd = p533.imxd
			p533.imdd = p533.imdd
			p533.hitbox = Vector3.new(
				p533.hitbox.X,
				p533.hitbox.Y,
				p533.hitbox.Z
			)
		end
		local v2114 = v1951.new(p532, p533)
		if not v2114 then
			return nil
		end
		t979[p532] = v2114
		t976[p532] = v2114
		return v2114
	end

	function t975.dao(p534)
		local _ = next
		local v2115 = t978
		local v2116 = nil
		while true do
			local t1027
			v2116, t1027 = next(v2115, v2116)
			if v2116 == nil then
				break
			end
			if t1027.entity == p534 then
				return t1027
			end
		end
	end

	function t975.agpd(key80)
		local _ = next
		local v2117 = t978
		local v2118 = nil
		while true do
			local t1028
			v2118, t1028 = next(v2117, v2118)
			if v2118 == nil then
				break
			end
			local v2119 = t1028.rpbdata[key80]
			if v2119 then
				return v2119
			end
		end
		local _ = next
		local v2120 = v1960
		local v2121 = nil
		while true do
			local t1029
			v2121, t1029 = next(v2120, v2121)
			if v2121 == nil then
				break
			end
			local v2122 = t1029[key80]
			if v2122 then
				return v2122
			end
		end
	end

	local function f850(p535, p536)
		if p535 == "close" then
			local v2123 = replicatedStorage11:FindFirstChild("Requests")
			if v2123 then
				v2123 = v2123:FindFirstChild("Mantras")
			end
			if v2123 then
				v2123 = v2123:FindFirstChild("RitualSpellInput")
			end
			if v2123 then
				v2123:FireServer("exit")
			end
			f816 = nil
			v2017 = nil
			v2050 = nil
			v2049 = nil
			v2019 = false
		end
		if p535 == "start" then
			f816 = p536
			v2017 = 1
			v2049 = nil
			v2019 = false
		end
		if f816 and v2017 and p535 == "shift" then
			v2017 = v2017 + 1
			v2049 = os.clock()
			v2019 = false
		end
	end

	function t975.init()
		local mobs = replicatedStorage11:WaitForChild("Assets"):WaitForChild("Anims"):WaitForChild("Mobs")
		local _ = next
		local v2124, v2125
		v2125, v2124 = mobs:QueryDescendants("Animation")
		while true do
			local t1030
			v2124, t1030 = next(v2125, v2124)
			if v2124 == nil then
				break
			end
			if t1030.Name ~= "RunningAttack" then
				t980[t1030.AnimationId] = t1030
			end
		end
		local requests11 = replicatedStorage11:WaitForChild("Requests")
		local clientEffect = requests11:WaitForChild("ClientEffect")
		local clientEffectLarge = requests11:WaitForChild("ClientEffectLarge")
		local clientEffectDirect = requests11:WaitForChild("ClientEffectDirect")
		local ritualSpellInput = requests11:WaitForChild("Mantras"):WaitForChild("RitualSpellInput")
		local v2126 = Signal.new(GetService4.InputBegan)
		local v2127 = Signal.new(GetService4.InputEnded)
		local v2128 = Signal.new(runService10.RenderStepped)
		local v2129 = Signal.new(runService10.PostSimulation)
		Signal.new(clientEffect.OnClientEvent)
		Signal.new(clientEffectLarge.OnClientEvent)
		Signal.new(clientEffectDirect.Event)
		local v2130 = Signal.new(ritualSpellInput.OnClientEvent)

		local function f851(p537, p538)
			if p538 then
				return
			end
			if p537.UserInputType ~= Enum.UserInputType.MouseButton1 then
				return
			end
			v2018 = true
		end

		v1958:mark(v2126:connect("Defense_OnInputBegan", f851))

		local function f852(p539, _)
			if p539.UserInputType ~= Enum.UserInputType.MouseButton1 then
				return
			end
			v2018 = false
		end

		v1958:mark(v2127:connect("Defense_OnInputEnded", f852))
		local t1031 = {}

		local function f853(key81, p540, p541, p542)
			local v2131 = nil

			local function f854()
				local v2132
				v2132 = Configuration.expectToggleValue(key81) == true
				if v2132 and not v2131 then
					v2131 = p540:connect(p541, p542)
					v1958:mark(v2131)
				elseif not (v2132 or not v2131) then
					v2131:Disconnect()
					v2131 = nil
				end
			end

			f854()
			local v2133 = t1031[key81]
			local v2134 = v2133
			if not v2133 then
				local t1032 = {}
				t1031[key81] = t1032
				local Toggles8 = Toggles
				if Toggles8 then
					Toggles8 = Toggles[key81]
				end
				v2134 = t1032
				if Toggles8 then
					v2134 = t1032
					if Toggles8.OnChanged then
						local function f855()
							for _, value48 in ipairs(v2134) do
								value48()
							end
						end

						Toggles8:OnChanged(f855)
					end
				end
			end
			v2134[#v2134 + 1] = f854
		end

		f853("EnableVisualizations", v2128, "Defense_UpdateVisualizations", f843)
		f853("EnableAutoDefense", v2128, "Defense_UpdateHistory", f837)
		f853("AutoGoldenTongue", v2128, "Defense_UpdateGoldenTongue", f839)
		v1958:mark(v2129:connect("Defense_UpdateDefenders", f846))
		v1958:mark(clientEffect.OnClientEvent:Connect(f836))
		v1958:mark(clientEffectLarge.OnClientEvent:Connect(f836))
		v1958:mark(clientEffectDirect.Event:Connect(f836))
		v1958:mark(v2130:connect("Defense_SpellEvent", f850))
		local t1033 = { "Live", "NPCs", "Thrown" }

		local function f856(p543)
			if not p543 then
				return
			end
			v1958:mark(p543.DescendantAdded:Connect(f834))
			v1958:mark(p543.DescendantRemoving:Connect(f835))
			local GetDescendants = p543:GetDescendants()
			local v2135 = -499
			while true do
				v2135 = v2135 + 500
				if not (0 <= (#GetDescendants - v2135) * 500) then
					break
				end
				local v2136 = math.min(v2135 + 500 - 1, #GetDescendants)
				local v2137 = v2135 - 1
				while true do
					v2137 = v2137 + 1
					if not (v2137 <= v2136) then
						break
					end
					f834(GetDescendants[v2137])
				end
				if v2136 < #GetDescendants then
					task.wait()
				end
			end
		end

		local _ = next
		local v2138 = nil
		while true do
			local v2139
			v2138, v2139 = next(t1033, v2138)
			if v2138 == nil then
				break
			end
			local FindFirstChild8 = workspace:FindFirstChild(v2139)
			if FindFirstChild8 then
				f856(FindFirstChild8)
			else
				local v2140 = v2139

				local function f857()
					local WaitForChild2 = workspace:WaitForChild(v2140, 30)
					if WaitForChild2 then
						f856(WaitForChild2)
					end
				end

				task.spawn(f857)
			end
		end

		local function f858(p544)
			local _ = next
			local v2141 = t1033
			local v2142 = nil
			while true do
				local v2143
				v2142, v2143 = next(v2141, v2142)
				if v2142 == nil then
					break
				end
				if p544.Name == v2143 then
					f856(p544)
					return
				end
			end
		end

		v1958:mark(Signal.new(workspace.ChildAdded):connect("Defense_OnWorkspaceChildAdded", f858))
		local thrown5 = workspace:FindFirstChild("Thrown")
		if not thrown5 then
			thrown5 = workspace:WaitForChild("Thrown", 10)
		end
		if thrown5 then
			local function f859(p545)
				if not v2024 then
					return
				end
				local t1034 = p545:IsA("BasePart") and p545 or
					p545:FindFirstChildWhichIsA("BasePart", true)
				if t1034 and not f830(t1034.Position) then
					return
				end
				local v2144 = v1957.new(p545)
				if not v2144 then
					return
				end
				t979[p545] = v2144
				t977[p545] = v2144
			end

			v1958:mark(Signal.new(thrown5.ChildAdded):connect("Defense_ThrownChildAdded", f859))

			local function f860(key82)
				local v2145 = t977[key82]
				if not v2145 then
					return
				end
				v2145:detach()
				t977[key82] = nil
				t979[key82] = nil
			end

			v1958:mark(Signal.new(thrown5.ChildRemoved):connect("Defense_ThrownChildRemoved", f860))
		end
		v1949.warn("Defense — ready.")
	end

	function t975.detach()
		local _ = next
		local v2146 = t979
		local v2147 = nil
		while true do
			local v2148
			v2147, v2148 = next(v2146, v2147)
			if v2147 == nil then
				break
			end
			v2148:detach()
		end
		v1958:clean()
		v1949.warn("Defense — detached.")
	end

	return t975
