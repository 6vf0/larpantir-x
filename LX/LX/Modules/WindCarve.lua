		local QueuedBlocking4 = getfenv().QueuedBlocking
		local Configuration5 = getfenv().Configuration
		local Mantra24 = getfenv().Mantra
		local v3740 = "rbxassetid://15714151635"

		local function f1198(p1101)
			if not p1101 then
				return false
			end
			local _ = next
			local v3741, v3742
			v3742, v3741 = p1101:GetDescendants()
			while true do
				local v3743
				v3741, v3743 = next(v3742, v3741)
				if v3741 == nil then
					break
				end
				if v3743:IsA("Animator") then
					local _ = next
					local v3744, v3745
					v3745, v3744 = v3743:GetPlayingAnimationTracks()
					while true do
						local t4473
						v3744, t4473 = next(v3745, v3744)
						if v3744 == nil then
							break
						end
						local Animation3 = t4473.Animation
						if Animation3 and tostring(Animation3.AnimationId) == v3740 then
							return true
						end
					end
				end
			end
			return false
		end

		local players42 = game:GetService("Players")

		local function f1199(p1102, p1103)
			local instance = p1102.instance
			local v3746
			if instance then
				local IsA4 = instance:IsA("BasePart")
				local v3747 = IsA4
				local v3748 = instance
				if IsA4 then
					v3747 = false
					v3748 = false

					local function f1200(p1104)
						if v3748 or v3747 then
							return
						end
						v3748 = true
						QueuedBlocking4.invoke(
							QueuedBlocking4.BLOCK_TYPE_NORMAL,
							"Defender_StartBlock",
							20
						)

						local function f1201()
							p1102:notify(p1103, "[WindCarve] Block — %s", p1104)
						end

						pcall(f1201)
					end

					local function f1202(p1105)
						if v3747 then
							return
						end
						v3747 = true
						if v3748 then
							QueuedBlocking4.empty()
						end

						local function f1203()
							p1102:notify(p1103, "[WindCarve] end — %s", p1105)
						end

						pcall(f1203)
					end

					local function f1204()
						local function f1205()
							return instance.Position
						end

						local v3749, v3750
						v3750, v3749 = pcall(f1205)
						if not v3750 then
							return nil
						end
						local v3751 = nil
						local huge10 = math.huge
						local _ = next
						local v3752, v3753
						v3753, v3752 = players42:GetPlayers()
						local humanoidRootPart52
						while true do
							local t4474
							v3752, t4474 = next(v3753, v3752)
							if v3752 == nil then
								break
							end
							if t4474 ~= players42.LocalPlayer then
								local Character42 = t4474.Character
								if Character42 then
									humanoidRootPart52 = Character42:FindFirstChild("HumanoidRootPart")
								else
									humanoidRootPart52 = Character42
								end
								if humanoidRootPart52 then
									local Magnitude17 = (humanoidRootPart52.Position - v3749).Magnitude
									if Magnitude17 < huge10 then
										v3751 = Character42
										huge10 = Magnitude17
									end
								end
							end
						end
						return v3751
					end

					if not f1198((f1204())) then
						p1102:notify(
							p1103,
							"[WindCarve] skipped — Wind Carve cast anim not playing on attacker"
						)
						return
					end
					local t4475 = f1204()
					t4475 = t4475 and Mantra24.data(t4475, "Mantra:CarveWind{{Wind Carve}}") or nil
					if t4475 then
						local v3754 = t4475.stratus * 1.4 + t4475.cloud * 0.9
						p1103.hitbox = Vector3.new(16 + v3754, 16 + v3754, 16 + v3754)
						p1102:notify(
							p1103,
							"[WindCarve] hitbox sized from attacker — stratus=%d cloud=%d → %d studs",
							t4475.stratus,
							t4475.cloud,
							20 + v3754
						)
					elseif not (p1103.hitbox and
						not (p1103.hitbox.X == 0 and p1103.hitbox.Y == 0 and p1103.hitbox.Z == 0)) then
						p1103.hitbox = Vector3.new(50, 50, 50)
						p1102:notify(
							p1103,
							"[WindCarve] couldn't resolve attacker — using default 50x50x50 hitbox"
						)
					end

					local function f1206()
						return p1103.hitbox
					end

					local function f1207()
						local function f1208()
							return instance.Position
						end

						local v3755, v3756
						v3756, v3755 = pcall(f1208)
						if not v3756 then
							return false
						end
						local v3757 = players42.LocalPlayer
						if v3757 then
							v3757 = players42.LocalPlayer.Character
						end
						if v3757 then
							local t4476 = { v3757 }
							v3757 = t4476
						end
						if not v3757 then
							v3757 = {}
						end
						local v3758 = p1103.htype
						if not v3758 then
							v3758 = Enum.PartType.Block
						end
						return (p1102:hitbox(
							CFrame.new(v3755),
							false,
							0,
							f1206(),
							v3757,
							v3758
						))
					end

					v3746 = Configuration5.expectToggleValue("EnableVisualizations") == true
					if v3746 then
						local function f1209()
							local v3759 = Instance.new("Part")
							v3759.Name = "WindCarve_Hitbox"
							v3759.Anchored = true
							v3759.CanCollide = false
							v3759.CanQuery = false
							v3759.CanTouch = false
							v3759.CastShadow = false
							v3759.Material = Enum.Material.ForceField
							v3759.Shape = Enum.PartType.Block
							v3759.Size = f1206()
							v3759.Transparency = 0.4
							v3759.Parent = workspace
							while not v3747 do
								local function f1210()
									return instance.Position
								end

								local v3760, v3761
								v3761, v3760 = pcall(f1210)
								if not v3761 then
									break
								end
								v3759.CFrame = CFrame.new(v3760)
								v3759.Size = f1206()
								local v3762 = f1207() and Color3.fromRGB(0, 255, 0) or
									Color3.fromRGB(255, 0, 0)
								v3759.Color = v3762
								task.wait()
							end

							local function f1211()
								v3759:Destroy()
							end

							pcall(f1211)
						end

						task.spawn(f1209)
					else
						p1102:notify(
							p1103,
							"[WindCarve] no hitbox drawn — EnableVisualizations is OFF"
						)
					end

					local function f1212()
						local v3763 = os.clock()
						local v3764 = false
						while not (v3747 or not (os.clock() - v3763 < 10)) do
							if f1207() then
								f1200("in hitbox")
							end
							if 0.05 <= os.clock() - v3763 then
								local function f1213()
									return instance.Transparency
								end

								local v3765, v3766
								v3766, v3765 = pcall(f1213)
								if not v3766 then
									return (f1202("AirSwirl destroyed"))
								end
								if not (v3764 or not (v3765 < 1)) then
									v3764 = true
								end
								if v3764 and 1 <= v3765 then
									return (f1202("Transparency back to 1"))
								end
							end
							task.wait()
						end
						if not v3764 then
							return (f1202("active phase never started"))
						end
						if not v3747 then
							f1202("timeout (10s)")
						end
					end

					task.spawn(f1212)
					return
				end
			end
		end

		return f1199
	
