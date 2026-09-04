		local v3473 = getfenv().Action
		local Finder3 = getfenv().Finder
		local players33 = game:GetService("Players")
		if not _G.RegentStringState then
			local _G2 = _G
			local t4419 = { firstTime = nil, count = 0 }
			_G2.RegentStringState = t4419
		end
		local RegentStringState = _G.RegentStringState

		local function f1089(self, timing)
			if not RegentStringState.firstTime then
				RegentStringState.firstTime = os.clock()
				RegentStringState.count = 0
				return
			end
			RegentStringState.count = RegentStringState.count + 1
			if RegentStringState.count == 10 then
				local speed = players33.LocalPlayer.Character
				if speed then
					speed = speed:FindFirstChild("HumanoidRootPart")
				end
				if speed then
					local v3474 = os.clock()
					while task.wait() and not (3 < os.clock() - v3474) do
						local v3475 = Finder3.entity("lordregent")
						if v3475 then
							local humanoidRootPart43 = v3475:FindFirstChild("HumanoidRootPart")
							if humanoidRootPart43 then
								local Magnitude16 = (speed.Position - humanoidRootPart43.Position).Magnitude
								if Magnitude16 <= 10 then
									local v3476 = v3473.new()
									v3476._type = v193
									v3476._when = 50
									v3476.ihbc = true
									v3476.name = string.format(
										"Regent String Grapple (dist: %.1f)",
										Magnitude16
									)
									RegentStringState.firstTime = nil
									RegentStringState.count = 0
									return (self:action(timing, v3476))
								end
							end
						end
					end
				end
				RegentStringState.firstTime = nil
				RegentStringState.count = 0
			end
		end

		return f1089
	
