		return ((function(c0,c1)
			return (function(h)
			local O = h[0]
			local S = h[1]
			return function(h, Z)
				local C = S.new()
				C._when = h.track.Speed <= 1 and 350 or 300
				C._type = v193
				C.hitbox = Vector3.new(15, 20, 27)
				C.name = string.format("(%.2f) Rising Star Silentheart Timing", h.track.Speed)
				h:action(Z, C)
			end
		end)({[0]=c0,[1]=c1})
		end)(v193, getfenv().Action))
	
