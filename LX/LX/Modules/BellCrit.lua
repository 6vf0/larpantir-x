		local Action5 = getfenv().Action
		local ProjectileTracker4 = getfenv().ProjectileTracker

		local function f910(p695, p696)
			local function f911(p697)
				local v3112 = p697:IsA("MeshPart")
				if v3112 then
					v3112 = p697.Name:match("bigbell")
				end
				return v3112
			end

			local wait4 = ProjectileTracker4.new(f911):wait()
			if not (wait4 and wait4.Parent) then
				return
			end
			local humanoidRootPart25 = p695.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart25 then
				return
			end
			repeat
				task.wait()
			until not (wait4.Parent and
				not (wait4.Position.Y - humanoidRootPart25.Position.Y < 5 and
					(wait4.Position - humanoidRootPart25.Position).Magnitude <= 20))
			if not wait4.Parent then
				return
			end
			local v3113 = Action5.new()
			v3113._when = 400
			v3113._type = "Forced Full Dodge"
			v3113.hitbox = Vector3.new(40, 40, 40)
			v3113.name = "Bell Crit bigbell"
			v3113.ihbc = true
			return (p695:action(p696, v3113))
		end

		return f910
	
