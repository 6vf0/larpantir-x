		local v3597 = getfenv().Action
		local players35 = game:GetService("Players")

		local function f1147()
			local Character41 = players35.LocalPlayer.Character
			if not Character41 then
				return
			end
			local humanoidRootPart49 = Character41:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart49 then
				return
			end
			local _ = next
			local v3598, v3599
			v3599, v3598 = humanoidRootPart49:GetChildren()
			while true do
				local v3600
				v3598, v3600 = next(v3599, v3598)
				if v3598 == nil then
					break
				end
				if v3600:IsA("Attachment") then
					local recolor = v3600:FindFirstChild("Recolor")
					if recolor then
						return recolor
					end
				end
			end
		end

		return ((function(c0,c1,c2,c3)
			return (function(h)
			local O = h[0]
			local S = h[3]
			local Z = h[2]
			local C = h[1]
			return function(h, s)
				local V = O.LocalPlayer.Character and O.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not V then
					return
				end
				local O = nil
				repeat
					task.wait()
					O = C()
				until O
				local C = S.new()
				C._when = 250
				C._type = v193
				C.ihbc = true
				C.name = string.format("(%.6f - %.6f) Dynamic Relentless Hunt Timing", O.Speed.Min, O.Speed.Max)
				return h:action(s, C)
			end
		end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
		end)(players35, f1147, v193, v3597))
	
