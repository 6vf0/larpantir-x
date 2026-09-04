		local v3582 = getfenv().Action
		local _ = getfenv().Signal
		local _ = getfenv().Maid
		local v3583 = getfenv().TerrainListener.new("ShadowSludge")

		local function f1140(p1016, p1017)
			if 50 <= p1016:distance(p1016.owner) then
				return
			end
			local humanoidRootPart48 = p1016.owner:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart48 then
				return
			end
			if not workspace:FindFirstChild("Terrain") then
				return
			end

			local function f1141(p1018)
				if p1018.Name ~= "REP_EMIT" then
					return
				end
				if not p1018:IsA("Attachment") then
					return
				end
				task.wait(0.02)
				if 5 <= (p1018.Position - humanoidRootPart48.Position).Magnitude then
					return
				end
				if 50 <= p1016:distance(p1016.owner) then
					return
				end
				p1017.fhb = false
				local v3584 = v3582.new()
				v3584._when = 0
				v3584._type = v193
				v3584.ihbc = true
				v3584.name = "Dynamic Shadow Sludge Timing"
				p1016:action(p1017, v3584)
			end

			v3583:connect(f1141)
		end

		return f1140
	
