		local v3664 = getfenv().Action
		local Configuration3 = getfenv().Configuration
		local QueuedBlocking3 = getfenv().QueuedBlocking
		local StateListener2 = getfenv().StateListener
		local players40 = game:GetService("Players")
		local replicatedStorage15 = game:GetService("ReplicatedStorage")

		local function f1179()
			if StateListener2 and StateListener2.cparry then
				local v3665, v3666
				v3666, v3665 = pcall(StateListener2.cparry)
				if v3666 then
					return v3665
				end
			end
			local effectReplicator27 = replicatedStorage15:FindFirstChild("EffectReplicator")
			if not effectReplicator27 then
				return true
			end
			local t4453, v3667
			v3667, t4453 = pcall(p684, effectReplicator27)
			if v3667 and t4453 then
				local FindEffect11 = t4453.FindEffect
				local v3668 = FindEffect11
				if FindEffect11 then
					v3668 = nil

					local function f1180()
						v3668 = t4453:FindEffect("ParryCool")
					end

					pcall(f1180)
					return not v3668
				end
			end
			return true
		end

		local t4454 = { White = true, Green = true }

		local function f1181(p1077)
			local _ = next
			local v3669, v3670
			v3670, v3669 = p1077:GetChildren()
			while true do
				local t4455
				v3669, t4455 = next(v3670, v3669)
				if v3669 == nil then
					break
				end
				if t4454[t4455.Name] and t4455:IsA("ParticleEmitter") and t4455.Enabled then
					return true
				end
			end
			return false
		end

		local v3671 = Vector3.new(32, 32, 32)
		local v3672 = 1.5
		local v3673 = 0.2

		local function f1182(p1078, p1079)
			local humanoidRootPart51 = p1078.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart51 then
				return (p1078:notify(p1079, "Twister Kicks — no HRP on attacker"))
			end
			local v3674 = v3671
			local v3675 = os.clock()
			while not f1181(humanoidRootPart51) do
				if v3672 <= os.clock() - v3675 then
					return (p1078:notify(p1079, "Twister Kicks — timeout waiting for particle"))
				end
				if not humanoidRootPart51.Parent then
					return (p1078:notify(p1079, "Twister Kicks — HRP gone before particle spawned"))
				end
				if not p1078.track.IsPlaying then
					return (p1078:notify(
						p1079,
						"Twister Kicks — track ended before particle spawned (feint?)"
					))
				end
				task.wait()
			end
			local v3676 = nil
			if Configuration3.expectToggleValue("EnableVisualizations") == true then
				v3676 = Instance.new("Part")
				v3676.Name = "TwisterKicks_Hitbox"
				v3676.Anchored = true
				v3676.CanCollide = false
				v3676.CanQuery = false
				v3676.CanTouch = false
				v3676.CastShadow = false
				v3676.Material = Enum.Material.ForceField
				v3676.Shape = Enum.PartType.Block
				v3676.Transparency = 0.4
				v3676.Parent = workspace
			end
			local v3677 = 0
			local v3678 = 0
			local v3679, v3680
			while p1078.track.IsPlaying and f1181(humanoidRootPart51) and
				humanoidRootPart51.Parent do
				local v3681 = players40.LocalPlayer
				if v3681 then
					v3681 = players40.LocalPlayer.Character
				end
				if v3681 then
					local t4456 = { v3681 }
					v3681 = t4456
				end
				if not v3681 then
					v3681 = {}
				end
				local hitbox6 = p1078:hitbox(
					humanoidRootPart51.CFrame,
					p1079.fhb,
					p1079.hso,
					v3674,
					v3681,
					Enum.PartType.Block
				)
				if v3676 then
					v3676.CFrame = humanoidRootPart51.CFrame
					v3676.Size = v3674
					if hitbox6 then
						v3680 = Color3.fromRGB(0, 255, 0)
					else
						v3680 = hitbox6
					end
					if not v3680 then
						v3680 = Color3.fromRGB(255, 0, 0)
					end
					v3676.Color = v3680
				end
				if hitbox6 then
					v3679 = v3673 <= os.clock() - v3677
					local v3682 = f1179()
					if v3682 and v3679 then
						v3677 = os.clock()
						local v3683 = v3664.new()
						v3683._when = 0
						v3683._type = v193
						v3683.ihbc = true
						v3683.hitbox = v3674
						v3683.name = "Twister Kicks (polled)"
						p1078:action(p1079, v3683)
					else
						QueuedBlocking3.invoke(
							QueuedBlocking3.BLOCK_TYPE_NORMAL,
							"Defender_BlockFallback",
							0.5
						)
						if 0.5 <= os.clock() - v3678 then
							v3678 = os.clock()
							local v3684 = not v3682 and "ParryCool" or "rate-limit"
							local v3685 = v3684

							local function f1183()
								p1078:notify(p1079, "Twister Kicks → block fallback (%s)", v3685)
							end

							pcall(f1183)
						end
					end
				end
				task.wait()
			end
			QueuedBlocking3.stop("Defender_BlockFallback")
			local v3686 = v3676
			if v3676 then
				local function f1184()
					v3686:Destroy()
				end

				pcall(f1184)
			end
		end

		return f1182
	
