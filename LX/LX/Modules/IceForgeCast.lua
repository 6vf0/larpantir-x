		local Action78 = getfenv().Action
		local _ = getfenv().ProjectileTracker
		local Latency20 = getfenv().Latency

		local function f1015(p859)
			local _ = next
			local v3294 = nil
			while true do
				local t4382
				v3294, t4382 = next(p859, v3294)
				if v3294 == nil then
					break
				end
				if t4382.Parent and not (0.5 <= t4382.Transparency) then
					return true
				end
			end
			return false
		end

		local TaskSpawner2 = getfenv().TaskSpawner

		local function f1016(p860, p861)
			local entity4 = p860.entity
			if not entity4 then
				return
			end
			local humanoidRootPart34 = entity4:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart34 then
				return
			end
			p861.iae = false
			if not humanoidRootPart34:WaitForChild("REP_SOUND_15214335898", 0.1) then
				local function f1017()
					task.wait(1.9 - Latency20.rtt())
					if not humanoidRootPart34:FindFirstChild("REP_SOUND_13692212248") then
						return
					end
					local thrown7 = workspace:FindFirstChild("Thrown")
					if not thrown7 then
						return
					end
					local t4383 = {}
					for _, value54 in pairs(thrown7:GetChildren()) do
						if value54:IsA("BasePart") and value54.Name:match("Cube") then
							t4383[#t4383 + 1] = value54
						end
					end
					if #t4383 <= 0 then
						return
					end
					local v3295 = t4383[1]
					repeat
						task.wait()
					until v3295:FindFirstChild("BodyVelocity")
					local v3296 = false
					p861.mat = 5000
					p861.iae = true
					while task.wait() do
						local _ = next
						local v3297 = nil
						while true do
							local t4384
							v3297, t4384 = next(t4383, v3297)
							if v3297 == nil then
								break
							end
							if not f1015(t4383) then
								local v3298 = Action78.new()
								v3298._when = 0
								v3298._type = "End Block"
								v3298.name = "Ice Cubes End"
								v3298.ihbc = true
								return (p860:action(p861, v3298))
							end
							if t4384 and t4384.Parent and not (12 <= p860:distance(t4384)) and not v3296 then
								local v3299 = Action78.new()
								v3299._when = 0
								v3299._type = "Start Block"
								v3299.name = "Ice Cubes Start"
								v3299.ihbc = true
								p860:action(p861, v3299)
								v3296 = true
							end
						end
					end
				end

				TaskSpawner2.spawn("IceCubes_Spawn", f1017)
				return
			end
			local v3300 = Action78.new()
			v3300._when = 0
			v3300._type = v193
			v3300.hitbox = Vector3.new(50, 50, 50)
			v3300.name = "Storm Blades Timing"
			return (p860:action(p861, v3300))
		end

		return f1016
	
