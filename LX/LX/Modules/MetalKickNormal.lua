		local v3370 = 0.2
		local v3371 = getfenv().Action
		local v3372 = 50
		local v3373 = 8

		local function f1050(p910, p911)
			task.wait(v3370)
			local entity5 = p910.entity
			local humanoidRootPart39
			if entity5 then
				humanoidRootPart39 = entity5:FindFirstChild("HumanoidRootPart")
			else
				humanoidRootPart39 = entity5
			end
			local FindFirstChildOfClass25
			if entity5 then
				FindFirstChildOfClass25 = entity5:FindFirstChildOfClass("Humanoid")
			else
				FindFirstChildOfClass25 = entity5
			end
			if FindFirstChildOfClass25 then
				FindFirstChildOfClass25 = not (FindFirstChildOfClass25.FloorMaterial == Enum.Material.Air)
			end
			local v3374 = v3371.new()
			v3374._type = v193
			v3374.hitbox = Vector3.new(20, 30, 20)
			if FindFirstChildOfClass25 then
				v3374._when = 400
				v3374.name = "Metal Kick Grounded Parry"
				p910:action(p911, v3374)
			else
				local v3375 = RaycastParams.new()
				local t4401 = { entity5 }
				v3375.FilterDescendantsInstances = t4401
				v3375.FilterType = Enum.RaycastFilterType.Exclude
				local v3376 = false
				while p910.track.IsPlaying and humanoidRootPart39 and humanoidRootPart39.Parent do
					local v3377 = humanoidRootPart39

					local function f1051()
						return (workspace:Raycast(
							v3377.Position,
							Vector3.new(0, -v3372, 0),
							v3375
						))
					end

					local t4402, v3378
					v3378, t4402 = pcall(f1051)
					if v3378 and t4402 and t4402.Distance <= v3373 then
						v3374._when = 100
						v3374.name = "Metal Kick Falling-Ground Parry"
						p910:action(p911, v3374)
						v3376 = true
						break
					end
					task.wait()
				end
				if not v3376 then
					return
				end
			end
			repeat
				task.wait()
			until not p910.track.IsPlaying
			if 1.5 <= p910.track.Speed then
				return
			end
			local v3379 = v3371.new()
			v3379._when = 150
			v3379._type = "Dodge"
			v3379.hitbox = Vector3.new(20, 30, 20)
			v3379.name = "Metal Kick Slow Dodge"
			p910:action(p911, v3379)
		end

		return f1050
	
