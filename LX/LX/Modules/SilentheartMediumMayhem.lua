		local function f1146(p1025, p1026)
			local v3596 = 400
			if 0.7 <= p1026 then
				v3596 = 350
			end
			if 10 <= p1025 then
				v3596 = v3596 + 25
			end
			if 20 <= p1025 then
				v3596 = v3596 + 25
			end
			return v3596
		end

		return ((function(c0,c1,c2,c3)
			return (function(h)
			local O = h[1]
			local S = h[2]
			local Z = h[0]
			local C = h[3]
			return function(h, s)
				s.pfh = true
				local V = h:distance(h.entity)
				local b = 0
				do
					local Q = O.LocalPlayer
					local O = Q and Q.Character
					local Q = O and O:FindFirstChild("HumanoidRootPart")
					local O = h.entity and h.entity:FindFirstChild("HumanoidRootPart")
					if Q and O then
						local d = O.Position - Q.Position
						if d.Magnitude > 0.01 then
							local M = d.Unit
							local d = O.AssemblyLinearVelocity - Q.AssemblyLinearVelocity
							b = -d:Dot(M)
						end
					end
				end
				local O = S(V, h.track.Speed)
				local Q = math.clamp(V - b * (O / 1000), 0, 200)
				local O = C.new()
				O._when = S(Q, h.track.Speed)
				O._type = v193
				O.hitbox = Vector3.new(20, 15, 45)
				O.name = string.format("(%.2f) Mayhem Silentheart Med Timing [d=%.1f\226\134\146%.1f, close=%.1f]", h.track.Speed, V, Q, b)
				s.bp = true
				s.bpd = 0.2
				s.iae = true
				s.ieae = true
				s.hso = 10
				h:action(s, O)
			end
		end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
		end)(v193, game:GetService("Players"), f1146, getfenv().Action))
	
