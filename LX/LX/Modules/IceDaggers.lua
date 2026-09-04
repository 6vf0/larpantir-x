		local players28 = game:GetService("Players")
		local _ = getfenv().PartTiming
		local Action76 = getfenv().Action
		local Signal2 = getfenv().Signal
		local TaskSpawner = getfenv().TaskSpawner
		local _ = getfenv().Defense
		local Latency19 = getfenv().Latency

		local function f1007(p852, p853)
			if not workspace:FindFirstChild("Thrown") then
				return
			end
			p853.forced = true

			local function f1008(p854)
				local Name7
				if p854 then
					Name7 = p854.Name
				else
					Name7 = p854
				end
				if Name7 then
					Name7 = p854.Name == "IceDagger"
					if not Name7 then
						Name7 = p854.Name == "LightningMote"
					end
				end
				return Name7
			end

			local v3283 = ProjectileTracker.new(f1008)
			task.wait(0.5 - Latency19.rtt())
			local humanoidRootPart32 = p852.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart32 then
				return
			end

			local function f1009()
				local wait6 = v3283:wait()
				if not (wait6 and wait6:IsA("BasePart")) then
					return
				end
				local Name8 = wait6.Name
				if Name8 == "LightningMote" then
					local function f1010()
						local v3284 = Signal2.new(players28.LocalPlayer.Character.DescendantAdded)
						task.wait(0.4 - Latency19.rtt())
						local distance23 = p852:distance(p852.entity)
						local v3285 = distance23
						if distance23 <= 5 then
							local v3286 = Action76.new()
							v3286._when = 0
							v3286.ihbc = true
							v3286._type = v193
							v3286.name = "Fleeting Sparks Close"
							return (p852:action(p853, v3286))
						end
						v3285 = true

						local function f1011(p855)
							if p855.Name ~= "Targeted" then
								return
							end
							if not (p855.Parent and p855.Parent:IsA("Attachment")) then
								return
							end
							if v3285 then
								v3285 = false
								return
							end
							local v3287 = Action76.new()
							v3287._when = 100
							v3287.ihbc = true
							v3287._type = v193
							v3287.name = "Fleeting Sparks Effect"
							return (p852:action(p853, v3287))
						end

						local connect = v3284:connect("FleetingSparks_EffectListener", f1011)
						task.wait(1.2)
						connect:Disconnect()
					end

					TaskSpawner.spawn("FleetingSparks_MoveStack", f1010)
				elseif Name8 == "IceDagger" then
					local function f1012()
						local function f1013(p856)
							if p856.Name ~= "Targeted" then
								return
							end
							if not (p856.Parent and p856.Parent:IsA("Attachment")) then
								return
							end
							local v3288 = Action76.new()
							v3288._when = 200
							v3288.ihbc = true
							v3288._type = v193
							v3288.name = "Ice Daggers Effect"
							return (p852:action(p853, v3288))
						end

						local connect2 = Signal2.new(players28.LocalPlayer.Character.DescendantAdded):connect("IceDaggers_EffectListener", f1013)
						task.wait(1.2)
						connect2:Disconnect()
					end

					TaskSpawner.spawn("IceDagger_MoveStack", f1012)
				end
			end

			local v3289 = TaskSpawner.spawn("ProjectileWaiter", f1009)
			local v3290 = Signal2.new(p852.entity.DescendantAdded)
			p852.tmaid:add(v3290:connect(
				"IceDaggersClose",
				((function(c0,c1,c2,c3,c4)
					return (function(h)
					local O = h[1]
					local S = h[4]
					local Z = h[2]
					local C = h[3]
					local s = h[0]
					return function(h)
						if h.Name ~= "REP_SOUND_5033484755" then
							return
						end
						local h = C:distance(C.entity)
						if h > 10 then
							return
						end
						task.cancel(S)
						local S = Z.new()
						S.ihbc = true
						S._when = 100
						S._type = "Start Block"
						S.name = string.format("(%.2f) (%.2f) Ice Daggers Close Timing", h, s.AssemblyLinearVelocity.Magnitude)
						C:action(O, S)
						local h = Z.new()
						h._when = 1000
						h.ihbc = true
						h._type = "End Block"
						h.name = "Ice Daggers Close End"
						return C:action(O, h)
					end
				end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
				end)(humanoidRootPart32, p853, Action76, p852, v3289))
			))
			p852.tmaid:add(v3289)
		end

		return f1007
	
