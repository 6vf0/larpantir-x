	local v4085 = p1182("Utility/Configuration")
	local v4086 = p1182("Utility/Logger")
	local v4087 = p1182("Utility/PalantirTracks")
	local v4088 = p1182("Game/Timings/SaveManager")
	local t4561 = {}
	local runService14 = game:GetService("RunService")
	local players50 = game:GetService("Players")
	local replicatedStorage18 = game:GetService("ReplicatedStorage")
	local Action410 = Enum.AnimationPriority.Action4
	local t4562 = {
		"rbxassetid://9149348937",
		"rbxassetid://10880473795",
		"rbxassetid://5778357994",
		"rbxassetid://16873988732",
		"rbxassetid://7620630583",
		"rbxassetid://8378263543"
	}
	local v4089 = Random.new(os.clock() * 1000)
	local AP_BREAKER_MAX_ANIMATIONS_PER_SECOND = 250 -- FIX: hard ceiling across every AP Breaker method
	local t4560 = {}
	local v4084 = 1
	local v4083 = 0

	local function f1255(p1182)
		-- One rolling limiter shared by Method 1 and Method 3.  Method 3 runs both
		-- emitters, so clamping Method 1's intensity alone does not make a real cap.
		while v4084 <= v4083 and p1182 - t4560[v4084] >= 1 do
			t4560[v4084] = nil
			v4084 = v4084 + 1
		end
		if v4083 - v4084 + 1 >= AP_BREAKER_MAX_ANIMATIONS_PER_SECOND then
			return false
		end
		v4083 = v4083 + 1
		t4560[v4083] = p1182
		if v4084 > 1024 then
			local t4560c = {}
			local v4084c = 0
			for v4083c = v4084, v4083 do
				v4084c = v4084c + 1
				t4560c[v4084c] = t4560[v4083c]
			end
			t4560 = t4560c
			v4084 = 1
			v4083 = v4084c
		end
		return true
	end

	local function f1256(p1183)
		local v4090 = Instance.new("Animation")
		v4090.AnimationId = p1183
		v4090.Name = "LarpantirX"
		return v4090
	end

	local function f1257(p1184)
		if not p1184 then
			local function f1258()
			end
			return f1258
		end
		local FindFirstChildOfClass33 = p1184:FindFirstChildOfClass("Humanoid")
		if not FindFirstChildOfClass33 then
			local function f1259()
			end
			return f1259
		end
		local Animator = "Animator"
		local FindFirstChildOfClass34 = FindFirstChildOfClass33:FindFirstChildOfClass(Animator)
		local v4091 = FindFirstChildOfClass33
		local Connect10 = Animator
		local v4092 = nil
		if not FindFirstChildOfClass34 then
			local function f1260()
			end
			return f1260
		end
		v4091 = true
		Connect10 = nil
		v4092 = false
		local activeRestores = {}

		local function f1261(p1185)
			if not v4091 then
				return
			end
			if v4087[p1185] then
				return
			end
			if p1185.Priority == Enum.AnimationPriority.Core then
				return
			end
			if p1185.Priority == Enum.AnimationPriority.Idle then
				return
			end
			if v4092 then
				return
			end
			local Animation5 = p1185.Animation
			if not Animation5 then
				return
			end
			local index43 = v4088.as:index(tostring(Animation5.AnimationId))
			if not index43 then
				return
			end
			local t4563 = v4085.expectOptionValue("ApBreakerSwapTags")
			if not (type(t4563) == "table" and t4563[index43.tag]) then
				return
			end
			if p1185.Looped or p1185.Length <= 0 then
				return
			end
			local effectReplicator31 = replicatedStorage18:FindFirstChild("EffectReplicator")
			if effectReplicator31 and not p1182(effectReplicator31):FindEffect("Equipped") then
				return
			end
			local t4564 = {}
			for _, value62 in ipairs(FindFirstChildOfClass34:GetPlayingAnimationTracks()) do
				if not (value62 == p1185 or v4087[value62] or
					not (value62.Priority == Enum.AnimationPriority.Movement or
						value62.Priority == Enum.AnimationPriority.Idle)) then
					t4564[value62] = value62.Priority
					local v4093 = value62

					local function f1262()
						v4093.Priority = Enum.AnimationPriority.Core
					end

					pcall(f1262)
				end
			end
			local Priority = p1185.Priority
			p1185.Priority = Enum.AnimationPriority.Core
			v4092 = true
			local v4094 = shared.LarpantirX_ApBreakerCoreHoldMs
			if not v4094 then
				v4094 = 40
			end

			local function f1263()
				v4092 = false
				activeRestores[f1263] = nil
				for t4565, value63 in pairs(t4564) do
					local v4095 = t4565
					local v4096 = value63

					local function f1264()
						v4095.Priority = v4096
					end

					pcall(f1264)
				end
				local function f1265()
					p1185.Priority = Priority
				end

				pcall(f1265)
			end

			activeRestores[f1263] = true
			task.delay(v4094 / 1000, f1263)
		end

		Connect10 = FindFirstChildOfClass34.AnimationPlayed:Connect(f1261)

		local function f1265()
			v4091 = false
			v4092 = false
			if Connect10 then
				Connect10:Disconnect()
				Connect10 = nil
			end
			local t4565 = {}
			for f1266 in pairs(activeRestores) do
				t4565[#t4565 + 1] = f1266
			end
			for _, f1267 in ipairs(t4565) do
				pcall(f1267)
			end
		end

		return f1265
	end

	local v4097 = 500
	local v4098 = 5

	local function f1266(p1186)
		local f1267, v4099, v4100
		if not p1186 then
			local function f1268()
			end
			return f1268
		end
		local FindFirstChildOfClass35 = p1186:FindFirstChildOfClass("Humanoid")
		if not FindFirstChildOfClass35 then
			local function f1269()
			end
			return f1269
		end
		local FindFirstChildOfClass36 = FindFirstChildOfClass35:FindFirstChildOfClass("Animator")
		if not FindFirstChildOfClass36 then
			Instance.new("Animator").Parent = FindFirstChildOfClass35
		end
		local t4566 = {}
		local t4567 = {}
		local t4568 = {}
		local v4101, v4102, f1270
		f1270, v4102, v4101 = ipairs(t4562)
		local t4569 = FindFirstChildOfClass36
		local v4103 = v4101
		local Connect11, v4104, v4105, t4570, v4106, f1271, v4107, Connect12
		local v4108
		while true do
			local v4109
			v4103, v4109 = f1270(v4102, v4103)
			v4108 = v4101
			Connect12 = f1267
			v4107 = v4099
			f1271 = v4100
			v4106 = nil
			t4570 = nil
			v4105 = nil
			v4104 = nil
			Connect11 = nil
			if v4103 == nil then
				break
			end
			local v4110 = v4109

			local function f1272()
				return (t4569:LoadAnimation(f1256(v4110)))
			end

			f1267, v4099 = pcall(f1272) -- FIX: callee lost (f1267 is nil here)
			if f1267 and v4099 then
				v4087[v4099] = true
				v4099.Priority = Action410
				v4100 = #t4566 + 1
				t4566[v4100] = v4099
				t4567[v4099] = v4109
				t4568[v4109] = true
			end
			v4101 = v4109
		end
		local t4571 = {}
		v4108 = 0
		local v4111 = 2.5

		f1271 = function(p1187)
			if v4087[p1187] then
				return
			end
			local Animation6 = p1187.Animation
			if not Animation6 then
				return
			end
			local text21 = tostring(Animation6.AnimationId)
			if t4568[text21] then
				t4571[text21] = os.clock()
				for _, value64 in ipairs(t4566) do
					if t4567[value64] == text21 and value64.IsPlaying then
						local v4112 = value64

						local function f1273()
							v4112:Stop(0)
						end

						pcall(f1273)
					end
				end
			end
			local Priority2 = p1187.Priority
			local v4113
			v4113 = Priority2 == Enum.AnimationPriority.Action
			if not v4113 then
				v4113 = Priority2 == Enum.AnimationPriority.Action2
			end
			if not v4113 then
				v4113 = Priority2 == Enum.AnimationPriority.Action3
			end
			if not v4113 then
				v4113 = Priority2 == Enum.AnimationPriority.Action4
			end
			if v4113 then
				local index44 = v4088.as:index(text21)
				if index44 then
					index44 = index44.tag == "M1"
				end
				index44 = index44 and 0.5 or v4111
				v4108 = os.clock() + index44
			end
		end

		Connect12 = t4569.AnimationPlayed:Connect(f1271)
		v4107 = true
		f1271 = 0
		v4106 = 0
		t4570 = {}
		v4105 = 1
		v4104 = 0

		local function f1274(p1188)
			while v4105 <= v4104 and t4570[v4105][1] <= p1188 do
				local t4572 = t4570[v4105][2]
				t4570[v4105] = nil
				v4105 = v4105 + 1
				if t4572 and t4572.Parent then
					local v4114 = t4572

					local function f1275()
						v4114:Stop(0)
					end

					pcall(f1275)
				end
			end
			if 1024 < v4105 then
				local v4115 = 1
				local t4573 = {}
				local v4116 = v4104
				local v4117 = v4105 - 1
				while true do
					v4117 = v4117 + 1
					if not (v4117 <= v4116) then
						break
					end
					t4573[v4115] = t4570[v4117]
					v4115 = v4115 + 1
				end
				t4570 = t4573
				v4104 = v4115 - 1
				v4105 = 1
			end
		end

		Connect11 = nil
		local v4118 = #t4566
		local v4119 = 2.5

		local function f1276(p1189)
			if not v4107 then
				return
			end
			if not p1186.Parent then
				v4107 = false
				return
			end
			if v4118 == 0 then
				return
			end
			local LarpantirX_ApBreakerIntensity = shared.LarpantirX_ApBreakerIntensity
			if not LarpantirX_ApBreakerIntensity then
				LarpantirX_ApBreakerIntensity = v4085.expectOptionValue("ApBreakerIntensity")
			end
			if not LarpantirX_ApBreakerIntensity then
				LarpantirX_ApBreakerIntensity = v4097
			end
			LarpantirX_ApBreakerIntensity = math.clamp(LarpantirX_ApBreakerIntensity, 1, AP_BREAKER_MAX_ANIMATIONS_PER_SECOND) -- FIX: prevent excess scheduling work as well as excess playback
			local v4120 = 1 / math.max(1, LarpantirX_ApBreakerIntensity)
			local v4121 = math.max(v4098, math.ceil(LarpantirX_ApBreakerIntensity / 30))
			f1271 = math.min(f1271 + p1189, v4120 * 2)
			local v4122 = 0
			local v4123 = os.clock()
			f1274(v4123)
			if v4123 < v4108 then
				f1271 = 0
				return
			end
			local v4124
			while v4120 <= f1271 and v4122 < v4121 do
				f1271 = f1271 - v4120
				v4122 = v4122 + 1
				local NextInteger = v4089:NextInteger(1, v4118)
				if 1 < v4118 then
					repeat
						NextInteger = v4089:NextInteger(1, v4118)
					until NextInteger ~= v4106
				end
				v4106 = NextInteger
				local v4125 = t4566[NextInteger]
				if v4125 then
					v4124 = t4567[v4125]
				else
					v4124 = v4125
				end
				if not (v4124 and t4571[v4124] and v4123 - t4571[v4124] < v4119 or not v4125) then
					if not f1255(v4123) then
						break
					end
					v4125:Play(9999999, (v4089:NextNumber() + 0.5) * 2.86, (v4089:NextNumber(1, 9)))
					v4104 = v4104 + 1
					local v4126 = v4104
					local t4574 = { v4123 + 0.05, v4125 }
					t4570[v4126] = t4574
				end
			end
		end

		Connect11 = runService14.Heartbeat:Connect(f1276)

		local function f1277()
			v4107 = false
			if Connect12 then
				Connect12:Disconnect()
				Connect12 = nil
			end
			if Connect11 then
				Connect11:Disconnect()
				Connect11 = nil
			end
			for _, value65 in ipairs(t4566) do
				local v4127 = value65

				local function f1278()
					v4127:Stop(0)
					v4127:Destroy()
				end

				pcall(f1278)
			end
			task.wait(0.1)
		end

		return f1277
	end

	local v4128 = 10

	local function f1279(p1190)
		local f1280, f1281, pcall12, f1282
		if not p1190 then
			local function f1283()
			end
			return f1283
		end
		local FindFirstChildOfClass37 = p1190:FindFirstChildOfClass("Humanoid")
		if not FindFirstChildOfClass37 then
			local function f1284()
			end
			return f1284
		end
		local FindFirstChildOfClass38 = FindFirstChildOfClass37:FindFirstChildOfClass("Animator")
		if not FindFirstChildOfClass38 then
			Instance.new("Animator").Parent = FindFirstChildOfClass37
		end
		local t4575 = {}
		local v4129, v4130, f1285
		f1285, v4130, v4129 = ipairs(t4562)
		local pcall13 = FindFirstChildOfClass38
		local v4131 = v4130
		local f1286, v4132, v4133, v4134, v4135
		while true do
			local v4136
			v4129, v4136 = f1285(v4130, v4129)
			v4135 = f1285
			v4134 = v4131
			v4133 = f1280
			v4132 = f1281
			f1286 = pcall12
			if v4129 == nil then
				break
			end
			-- FIX: removed `pcall13 = pcall`; pcall13 holds the Animator from L82189
			local v4137 = v4136

			local function f1287()
				return (pcall13:LoadAnimation(f1256(v4137)))
			end

			local v4138
			f1282, v4138 = pcall(f1287) -- FIX: callee lost (f1282 is nil here)
			if f1282 and v4138 then
				v4087[v4138] = true
				pcall12 = pcall
				local v4139 = v4138

				f1281 = function()
					v4139.Priority = Enum.AnimationPriority.Core
				end

				pcall12(f1281)
				f1280 = #t4575 + 1
				t4575[f1280] = v4138
			end
			v4131 = v4129
		end
		v4135 = true
		v4134 = 0
		v4133 = 1
		v4132 = 0
		f1286 = runService14.Heartbeat
		local v4140 = f1286
		f1286 = f1286.Connect
		local v4141 = #t4575
		local v4142 = 1 / v4128
		local t4576 = {}

		local function f1288(p1191)
			if not (v4135 and v4141 ~= 0) then
				return
			end
			v4134 = math.min(v4134 + p1191, v4142 * 2)
			local pcall14 = os.clock()
			while v4133 <= v4132 and t4576[v4133][1] <= pcall14 do
				local t4577 = t4576[v4133][2]
				t4576[v4133] = nil
				v4133 = v4133 + 1
				if t4577 then
					local Parent9 = t4577.Parent
					if Parent9 then
						pcall14 = pcall
						local v4143 = t4577

						local function f1289()
							v4143:Stop(0)
						end

						pcall(f1289)  -- FIX: Parent9 is not callable
					end
				end
			end
			if v4142 <= v4134 then
				v4134 = v4134 - v4142
				local v4144 = t4575[v4089:NextInteger(1, v4141)]
				if v4144 then
					local function f1290()
						v4144:Play(9999999, 0, 1)
					end

					if f1255(pcall14) then
						pcall(f1290)
					end
					v4132 = v4132 + 1
					local v4145 = v4132
					local t4578 = { pcall14 + 0.05, v4144 }
					t4576[v4145] = t4578
				end
			end
		end

		f1286 = f1286(v4140, f1288)

		local function f1291()
			v4135 = false
			if f1286 then
				f1286:Disconnect()
				f1286 = nil
			end
			for _, value66 in ipairs(t4575) do
				local v4146 = value66

				local function f1292()
					v4146:Stop(0)
					v4146:Destroy()
				end

				pcall(f1292)
			end
		end

		return f1291
	end

	local function f1293(p1192)
		if not p1192 then
			local function f1294()
			end
			return f1294
		end
		local v4147 = f1266(p1192)
		local v4148 = f1257(p1192)
		local v4149 = f1279(p1192)

		local function f1295()
			if v4147 then
				pcall(v4147)
			end
			if v4148 then
				pcall(v4148)
			end
			if v4149 then
				pcall(v4149)
			end
		end

		return f1295
	end

	local t4579 = { ["Method 1"] = f1266, ["Method 2"] = f1257, ["Method 3"] = f1293 }

	local function f1296()
		local items24 = v4085.expectOptionValue("ApBreakerMethod")
		local t4580 = {}
		if type(items24) == "table" then
			for v4150, value67 in pairs(items24) do
				if value67 and t4579[v4150] then
					t4580[v4150] = true
					break
				end
			end
		elseif type(items24) == "string" and t4579[items24] then
			t4580[items24] = true
		end
		if not next(t4580) then
			t4580["Method 1"] = true
		end
		return t4580
	end

	local v4151 = false
	local v4152, v4153

	local function f1297(p1193)
		local t4581 = v4153
		if not t4581 then
			t4581 = {}
		end
		v4153 = t4581
		if not (v4151 and p1193) then
			for v4154, value68 in pairs(v4153) do
				if value68 then
					pcall(value68)
				end
				v4153[v4154] = nil
			end
			return
		end
		local items25 = f1296()
		for v4155, value69 in pairs(v4153) do
			if not items25[v4155] then
				if value69 then
					pcall(value69)
				end
				v4153[v4155] = nil
			end
		end
		for v4156, _ in pairs(items25) do
			if not v4153[v4156] then
				local f1298 = t4579[v4156]
				if f1298 then
					v4153[v4156] = f1298(p1193)
				end
			end
		end
	end

	t4561.attach = f1297

	function t4561.start()
		if v4151 then
			return
		end
		v4151 = true
		local LocalPlayer39 = players50.LocalPlayer
		if not v4152 then
			v4152 = LocalPlayer39.CharacterAdded:Connect(f1297)
		end
		local v4157 = LocalPlayer39.Character
		if not v4157 then
			v4157 = LocalPlayer39.CharacterAdded:Wait()
		end
		f1297(v4157)
		v4086.warn("AP Breaker started - animations will error immediately.")
	end

	function t4561.stop()
		if not v4151 then
			return
		end
		v4151 = false
		if v4153 then
			for v4158, value70 in pairs(v4153) do
				if value70 then
					pcall(value70)
				end
				v4153[v4158] = nil
			end
		end
		v4153 = nil
		if v4152 then
			v4152:Disconnect()
			v4152 = nil
		end
		v4086.warn("AP Breaker stopped.")
	end

	function t4561.enabled()
		return v4151
	end

	return t4561
