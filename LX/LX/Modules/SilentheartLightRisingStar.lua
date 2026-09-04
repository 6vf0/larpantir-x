		return ((function(c0,c1)
			return (function(h)
			local O = h[1]
			local S = h[0]
			return function(h, Z)
				local C = h:distance(h.entity)
				local s = S.new()
				s._when = math.min(250 + C * 4)
				s._type = v193
				s.hitbox = Vector3.new(16, 20, 20)
				s.name = string.format("(%.2f) Rising Star Silentheart Timing", h.track.Speed)
				h:action(Z, s)
			end
		end)({[0]=c0,[1]=c1})
		end)(getfenv().Action, v193))
	
