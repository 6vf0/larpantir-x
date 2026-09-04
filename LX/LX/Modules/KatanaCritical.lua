		local Action92 = getfenv().Action
		local Weapon4 = getfenv().Weapon
		local players30 = game:GetService("Players")
		local Signal3 = getfenv().Signal

		local function f1039(p889, p890)
			local t4394 = Weapon4.data(p889.entity)
			if not t4394 then
				return
			end
			if not p889.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			local Character39 = players30.LocalPlayer.Character
			if not Character39 then
				return
			end
			local humanoidRootPart36 = Character39:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart36 then
				return
			end
			local v3336 = false
			local _ = next
			local v3337, v3338
			v3338, v3337 = humanoidRootPart36:GetChildren()
			while true do
				local t4395
				v3337, t4395 = next(v3338, v3337)
				if v3337 == nil then
					break
				end
				if t4395.Name == "REP_EMIT" then
					local FindFirstChildWhichIsA8 = t4395:FindFirstChildWhichIsA("ParticleEmitter")
					if FindFirstChildWhichIsA8 and
						FindFirstChildWhichIsA8.Texture == "rbxassetid://11889781532" then
						v3336 = true
						break
					end
				end
			end
			local action = Action92.new()
			action._when = 350
			action._type = v193
			action.hitbox = Vector3.new(25, 15, 25)
			action.name = "Dynamic Katana Crit Timing"
			if t4394.nemesis and v3336 then
				action._when = 550
				action.ihbc = true
			end
			p889:action(p890, action)
			local _lastScheduledAction = p889._lastScheduledAction
			local v3340 = Signal3.new(p889.entity.DescendantAdded)
			p889.tmaid:add(v3340:connect(
				"KatanaCritical_DetectManiKatti",
				((function(c0)
					return (function(h)
					local O = h[0]
					return function(h)
						if not O then
							return
						end
						if h.Name ~= "CLIENT_SOUND_5033483075" then
							return
						end
						O:cancel()
					end
				end)({[0]=c0})
				end)(_lastScheduledAction))
			))
		end

		return f1039
	
