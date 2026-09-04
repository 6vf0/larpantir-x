		return ((function(c0,c1,c2)
			return (function(h)
			local O = h[0]
			local S = h[2]
			local Z = h[1]
			return function(h, C)
				local s = h:distance(h.entity)
				C.pfh = true
				local V = 0
				do
					local b = Z.LocalPlayer
					local Z = b and b.Character
					local b = Z and Z:FindFirstChild("HumanoidRootPart")
					local Z = h.entity and h.entity:FindFirstChild("HumanoidRootPart")
					if b and Z then
						local Q = Z.Position - b.Position
						if Q.Magnitude > 0.01 then
							local d = Q.Unit
							local Q = Z.AssemblyLinearVelocity - b.AssemblyLinearVelocity
							V = -Q:Dot(d)
						end
					end
				end
				local Z = math.min(400 + s * 14.5, 700)
				if h.track.Speed >= 0.7 then
					Z = math.min(350 + s * 20, 700)
				end
				local b = math.clamp(s - V * (Z / 1000), 0, 200)
				local Z = O.new()
				Z._when = math.min(400 + b * 14.5, 700)
				if h.track.Speed >= 0.7 then
					Z._when = math.min(350 + b * 20, 700)
				end
				Z._type = v193
				Z.hitbox = Vector3.new(40, 40, 40)
				Z.name = string.format("(%.2f) Mayhem Silentheart Timing [d=%.1f\226\134\146%.1f, close=%.1f]", h.track.Speed, s, b, V)
				C.bp = true
				C.bpd = 0.2
				C.iae = true
				C.ieae = true
				C.hso = 10
				h:action(C, Z)
			end
		end)({[0]=c0,[1]=c1,[2]=c2})
		end)(getfenv().Action, game:GetService("Players"), v193))
	
