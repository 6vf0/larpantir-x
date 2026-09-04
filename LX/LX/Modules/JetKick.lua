		local Action89 = getfenv().Action
		local _ = getfenv().Configuration
		local _ = getfenv().StateListener
		local Latency23 = getfenv().Latency
		game:GetService("Players")

		local function f1036(p883, p884)
			if not p883.entity:FindFirstChild("HumanoidRootPart") then
				return (p883:notify(p884, "JetKick — no HRP on attacker"))
			end
			local track2 = p883.track
			if not track2 then
				return (p883:notify(p884, "JetKick — no track on defender"))
			end
			os.clock()
			task.wait(0.4 + Latency23.rtt())
			local v3329 = Action89.new()
			local distance27 = p883:distance(p883.entity)
			v3329._when = math.min(0 + distance27 * 14)
			v3329._type = v193
			v3329.ihbc = true
			v3329.hitbox = Vector3.new(23, 20, 32)
			v3329.name = string.format(
				"JetKick (t=%.2fs, dist %.1f)",
				track2.TimePosition,
				distance27
			)
			p883:action(p884, v3329)
		end

		return f1036
	
