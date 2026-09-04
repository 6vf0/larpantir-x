		local v3527 = nil
		local v3528 = 0
		local _ = setmetatable
		local t4429 = { __mode = "k" }
		local v3529 = setmetatable({}, t4429)
		local v3530 = getfenv().Action
		local v3531 = "102826072183074"
		local Players2 = "Players"
		local GetService6 = game:GetService(Players2)
		local game9 = game
		Players2 = game9
		local v3532 = Players2
		Players2 = nil
		local v3533 = game9.GetService(v3532, "ReplicatedStorage")

		local function f1113()
			if Players2 then
				return Players2
			end
			local f1114 = v3533
			if not f1114:FindFirstChild("EffectReplicator") then
				return nil
			end
			local v3534, v3535
			v3535, v3534 = f1114(p684, pcall)
			if v3535 and v3534 then
				Players2 = v3534
			end
			return Players2
		end

		local function f1115()
			local t4430 = f1113()
			if not (t4430 and t4430.FindEffect) then
				return false
			end

			local function f1116()
				return (t4430:FindEffect("ParryCool"))
			end

			local v3536, v3537
			v3537, v3536 = pcall(f1116)
			if v3537 then
				v3537 = not (v3536 == nil)
			end
			return v3537
		end

		local function f1117(p995, p996)
			local v3538
			v3538 = type(p995) == "string"
			if v3538 then
				v3538 = not (p995:find(p996, 1, true) == nil)
			end
			return v3538
		end

		local function f1118(p997)
			if not p997 then
				return false
			end
			local items17, v3539
			v3539, items17 = pcall(p997.GetPlayingAnimationTracks, p997)
			if not (v3539 and type(items17) == "table") then
				return false
			end
			for _, value56 in ipairs(items17) do
				local Animation = value56.Animation
				if Animation and f1117(Animation.AnimationId, v3531) then
					return true
				end
			end
			return false
		end

		local v3540 = "15449849389"

		local function f1119(p998)
			if not p998 then
				return false
			end
			local humanoidRootPart46 = p998:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart46 then
				for _, value57 in ipairs(humanoidRootPart46:GetDescendants()) do
					if f1117(value57.Name, v3540) then
						return true
					end
				end
			end
			local FindFirstChildOfClass27 = p998:FindFirstChildOfClass("Humanoid")
			if FindFirstChildOfClass27 then
				FindFirstChildOfClass27 = FindFirstChildOfClass27:FindFirstChildOfClass("Animator")
			end
			if f1118(FindFirstChildOfClass27) then
				return true
			end
			return false
		end

		local function f1120()
			for _, value58 in ipairs(GetService6:GetPlayers()) do
				if f1119(value58.Character) then
					return true
				end
			end
			return false
		end

		local v3541 = 5

		local function f1121(p999, p1000, p1001)
			v3528 = os.clock() + v3541

			local function f1122()
				p999:notify(
					p1000,
					"[ShadowEncircle] air-counter detected (%s) — cancel ALL + suppress %.1fs",
					p1001,
					v3541
				)
			end

			pcall(f1122)
			local _ = next
			local v3542 = v3529
			local v3543 = nil
			while true do
				local _
				v3543, _ = next(v3542, v3543)
				if v3543 == nil then
					break
				end
				local v3544 = v3543

				local function f1123()
					v3544:clean()
				end

				pcall(f1123)
			end
		end

		local function f1124(p1002, p1003)
			if 12 < p1002:distance(p1002.entity) then
				return
			end
			if os.clock() < v3528 then
				return
			end
			if v3527 and os.clock() - v3527 <= 1 then
				return
			end
			if f1120(p1002.entity) then
				f1121(p1002, p1003, "t=0")
				return
			end

			local function f1125()
				return true
			end

			p1002:hook("target", f1125)
			v3527 = os.clock()
			p1003.fhb = false
			local v3545 = v3530.new()
			v3545._when = 750
			v3545._type = v193
			v3545.ihbc = true
			v3545.name = "Shadow Encircle Timing"
			p1002:action(p1003, v3545)
			v3529[p1002] = true

			local function f1126(...)
				local v3546 = false
				local t4431 = {}

				local function f1127(p1004)
					if not p1004 then
						return
					end

					local function f1128()
						local function f1129(Animation2)
							if Animation2 then
								Animation2 = Animation2.Animation
							end
							if Animation2 and f1117(Animation2.AnimationId, v3531) then
								v3546 = true
							end
						end

						return (p1004.AnimationPlayed:Connect(f1129))
					end

					local v3547, v3548
					v3548, v3547 = pcall(f1128)
					if v3548 and v3547 then
						t4431[#t4431 + 1] = v3547
					end
				end

				if p1002.entity then
					local FindFirstChildOfClass28 = p1002.entity:FindFirstChildOfClass("Humanoid")
					if FindFirstChildOfClass28 then
						FindFirstChildOfClass28 = FindFirstChildOfClass28:FindFirstChildOfClass("Animator")
					end
					f1127(FindFirstChildOfClass28)
				end
				local t4432 = GetService6.LocalPlayer
				if t4432 then
					t4432 = t4432.Character
				end
				if t4432 then
					local FindFirstChildOfClass29 = t4432:FindFirstChildOfClass("Humanoid")
					if FindFirstChildOfClass29 then
						FindFirstChildOfClass29 = FindFirstChildOfClass29:FindFirstChildOfClass("Animator")
					end
					f1127(FindFirstChildOfClass29)
				end
				local v3549 = f1115()
				local v3550 = os.clock()
				while not (v3546 or not (os.clock() - v3550 < 0.72)) do
					task.wait()
					if f1120(p1002.entity) then
						v3546 = true
						break
					end
					if not (v3549 or not f1115()) then
						v3546 = true
						break
					end
				end
				local _ = next
				local v3551 = nil
				while true do
					local v3552
					v3551, v3552 = next(t4431, v3551)
					if v3551 == nil then
						break
					end
					local v3553 = v3552

					local function f1130()
						v3553:Disconnect()
					end

					pcall(f1130)
				end
				if v3546 then
					f1121(p1002, p1003, "mid-windup")
				else
					local t4433 = {}
					local v3554, v3555, f1131
					f1131, v3555, v3554 = ipairs(GetService6:GetPlayers())
					while true do
						local t4434
						v3554, t4434 = f1131(v3555, v3554)
						if v3554 == nil then
							break
						end
						local Character40 = t4434.Character
						if Character40 then
							local FindFirstChildOfClass30 = Character40:FindFirstChildOfClass("Humanoid")
							if FindFirstChildOfClass30 then
								FindFirstChildOfClass30 = FindFirstChildOfClass30:FindFirstChildOfClass("Animator")
							end
							if FindFirstChildOfClass30 then
								local items18, v3556
								v3556, items18 = pcall(
									FindFirstChildOfClass30.GetPlayingAnimationTracks,
									FindFirstChildOfClass30
								)
								if v3556 and items18 then
									for _, value59 in ipairs(items18) do
										local v3557 = value59.Animation
										if v3557 then
											v3557 = value59.Animation.AnimationId
										end
										if v3557 then
											t4433[#t4433 + 1] = string.format(
												"%s:%s",
												t4434.Name,
												tostring(v3557):sub(-15)
											)
										end
									end
								end
							end
						end
					end

					local function f1132()
						p1002:notify(
							p1003,
							"[ShadowEncircle] no air-counter in 720ms — playing: [%s]",
							table.concat(t4433, ", ")
						)
					end

					f1131(f1132)
				end
				v3529[p1002] = nil
			end

			task.spawn(f1126)
		end

		return f1124
	
