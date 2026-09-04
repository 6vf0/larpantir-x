		local Action86 = getfenv().Action
		local TaskSpawner3 = getfenv().TaskSpawner
		local PartTiming17 = getfenv().PartTiming
		local Defense17 = getfenv().Defense

		local function f1031(p876, p877)
			local humanoidRootPart35 = p876.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart35 then
				return
			end
			if humanoidRootPart35:WaitForChild("REP_SOUND_15237686618", 0.1) then
				local function f1032()
					if p876:distance(p876.entity) <= 35 then
						local v3323 = Action86.new()
						v3323._when = 300
						v3323._type = v193
						v3323.ihbc = true
						v3323.name = "Inferno Running Crit Close"
						return (p876:action(p877, v3323))
					end

					local function f1033(p878)
						local Name9
						if p878 then
							Name9 = p878.Name
						else
							Name9 = p878
						end
						if Name9 then
							Name9 = p878.Name == "Fireball"
						end
						return Name9
					end

					local v3324 = ProjectileTracker.new(f1033)
					local wait7 = v3324:wait()
					if not (wait7 and wait7:IsA("BasePart")) then
						return
					end
					local v3325 = Action86.new()
					v3325._when = 0
					v3325._type = v193
					v3325.name = "Contact"
					local t4387 = PartTiming17.new()
					t4387.uhc = true
					t4387.duih = true
					t4387.fhb = false
					t4387.imxd = 45
					t4387.imdd = 0
					t4387.name = "FireballInfernoRunningCrit"
					t4387.hitbox = Vector3.new(10, 10, 60)
					t4387.actions:push(v3325)
					t4387.cbm = true
					Defense17.cdpo(v3324:wait(), t4387)
				end

				TaskSpawner3.spawn("InfernoRunningCrit", f1032)
			end
		end

		return f1031
	
