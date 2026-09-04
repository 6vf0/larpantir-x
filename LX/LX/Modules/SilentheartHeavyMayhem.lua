		return ((function(c0,c1)
			return (function(h)
			local O = h[1]
			local S = h[0]
			return function(h, Z)
				local C = 0.615
				repeat
					task.wait()
				until h.track.TimePosition >= C
				local C = S.new()
				C._when = 0
				C._type = v193
				C.hitbox = Vector3.new(30, 50, 30)
				C.name = string.format("(%.2f) Mayhem Silentheart Timing", h.track.Speed)
				h:action(Z, C)
			end
		end)({[0]=c0,[1]=c1})
		end)(getfenv().Action, v193))
	
