		local v3439 = getfenv().Action
		local Timing4 = getfenv().Timing
		local Waiter2 = getfenv().Waiter
		local Configuration2 = getfenv().Configuration
		local QueuedBlocking2 = getfenv().QueuedBlocking
		local StateListener = getfenv().StateListener
		local players32 = game:GetService("Players")
		local replicatedStorage14 = game:GetService("ReplicatedStorage")

		local function f1078(...)
			if StateListener then
				local cparry = StateListener.cparry
				if cparry then
					local v3440, v3441
					v3441, v3440 = cparry(StateListener.cparry)
					if v3441 then
						return v3440
					end
				end
			end
			local effectReplicator26 = replicatedStorage14:FindFirstChild("EffectReplicator")
			if not effectReplicator26 then
				return true
			end
			local t4414, v3442
			v3442, t4414 = pcall(p684, effectReplicator26)
			if v3442 and t4414 then
				local FindEffect10 = t4414.FindEffect
				local v3443 = FindEffect10
				if FindEffect10 then
					v3443 = nil

					local function f1079()
						v3443 = t4414:FindEffect("ParryCool")
					end

					;pcall(f1079)  -- FIX: decompiler lost the pcall callee
					return not v3443
				end
			end
			return true
		end

		local v3444 = Vector3.new(16, 10, 18)

		local function f1080(p954, p955)
			local humanoid5 = p954.entity:FindFirstChild("Humanoid")
			if not humanoid5 then
				return
			end
			local humanoidRootPart42 = p954.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart42 then
				return
			end
			local animator2 = humanoid5:FindFirstChild("Animator")
			if not animator2 then
				return
			end
			if humanoidRootPart42:WaitForChild("REP_SOUND_6323221579", 0.1) then
				local v3445 = Timing4.new()
				v3445.fhb = false
				v3445.duih = false
				v3445.rpue = false
				v3445.imxd = 175
				v3445.name = "RadiantKick"
				v3445.iae = true
				v3445.cbm = true
				local v3446 = v3439.new()
				v3446._when = 500
				v3446._type = v193
				v3446.hitbox = Vector3.new(100, 100, 100)
				v3446.name = "Radiant Kick Shared"
				return (p954:action(v3445, v3446))
			end
			p955.fhb = true
			p955._rsd = 0
			p955._rpd = 600
			p955.duih = true
			p955.rpue = true
			p955.iae = true
			p955.ieae = true
			p955.mat = 500
			if not (p955.hitbox and
				not (p955.hitbox.X == 0 and p955.hitbox.Y == 0 and p955.hitbox.Z == 0)) then
				p955.hitbox = v3444
			end
			local v3447 = Waiter2.fet("rbxassetid://8150846354", animator2)
			if not v3447 then
				return
			end
			local _rpd = p955._rpd
			if not _rpd then
				_rpd = 400
			end
			local _rsd = p955._rsd
			if not _rsd then
				_rsd = 0
			end
			local v3448 = _rsd / 1000
			local v3449 = _rpd / 1000

			local function f1081()
				if 0 < v3448 then
					task.wait(v3448)
				end
				local v3450 = nil
				if Configuration2.expectToggleValue("EnableVisualizations") == true then
					v3450 = Instance.new("Part")
					v3450.Name = "RapidPunches_Hitbox"
					v3450.Anchored = true
					v3450.CanCollide = false
					v3450.CanQuery = false
					v3450.CanTouch = false
					v3450.CastShadow = false
					v3450.Material = Enum.Material.ForceField
					v3450.Shape = Enum.PartType.Block
					v3450.Transparency = 0.4
					v3450.Parent = workspace
				end
				local v3451 = 0
				local v3452 = 0
				local v3453, v3454, v3455
				while v3447.IsPlaying do
					local t4415 = p954.entity
					if t4415 then
						t4415 = p954.entity:FindFirstChild("HumanoidRootPart")
					end
					if not t4415 then
						break
					end
					local v3456 = players32.LocalPlayer
					if v3456 then
						v3456 = players32.LocalPlayer.Character
					end
					if v3456 then
						local t4416 = { v3456 }
						v3456 = t4416
					end
					if not v3456 then
						v3456 = {}
					end
					local hitbox4 = p955.hitbox
					local hitbox5 = p954:hitbox(
						t4415.CFrame,
						p955.fhb,
						p955.hso,
						hitbox4,
						v3456,
						Enum.PartType.Block
					)
					if v3450 then
						v3450.CFrame = t4415.CFrame
						v3450.Size = hitbox4
						if hitbox5 then
							v3455 = Color3.fromRGB(0, 255, 0)
						else
							v3455 = hitbox5
						end
						if not v3455 then
							v3455 = Color3.fromRGB(255, 0, 0)
						end
						v3450.Color = v3455
					end
					if hitbox5 then
						v3454 = v3449 <= os.clock() - v3451
						local v3457 = f1078()
						if v3457 and v3454 then
							v3451 = os.clock()
							local action = v3439.new()
							action._when = 0
							action._type = v193
							action.ihbc = true
							action.hitbox = hitbox4
							action.name = "Rapid Punches (polled)"
							p954:action(p955, action)
						else
							QueuedBlocking2.invoke(
								QueuedBlocking2.BLOCK_TYPE_NORMAL,
								"Defender_BlockFallback",
								0.5
							)
							local v3459 = os.clock()
							if v3452 then
								v3453 = v3452
							else
								v3453 = 0
							end
							if 0.5 <= v3459 - v3453 then
								v3452 = os.clock()
								local v3460 = not v3457 and "ParryCool" or "rate-limit"
								local v3461 = v3460

								local function f1082()
									p954:notify(p955, "Rapid Punches → block fallback (%s)", v3461)
								end

								pcall(f1082)
							end
						end
					end
					task.wait()
				end
				QueuedBlocking2.stop("Defender_BlockFallback")
				if p954.hmaid and p954.hmaid.clean then
					local function f1083()
						p954.hmaid:clean()
					end

					pcall(f1083)
				end
				local v3462 = v3450
				if v3450 then
					local function f1084()
						v3462:Destroy()
					end

					pcall(f1084)
				end
			end

			task.spawn(f1081)
		end

		return f1080
	
