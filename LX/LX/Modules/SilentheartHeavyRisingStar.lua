		return ((function(c0,c1)
			return (function(h)
			local O = h[1]
			local S = h[0]
			return function(h, Z)
				local C = h.track.Speed
				local s
				if C > 1.24 then
					s = 350
				elseif C < 0.88 then
					s = 700
				elseif C <= 1.24 then
					s = 500
				else
					s = 300
				end
				local V = S.new()
				V._when = s
				V._type = v193
				V.hitbox = Vector3.new(40, 40, 40)
				V.name = string.format("(%.2f) Rising Star Silentheart Timing", C)
				h:action(Z, V)
			end
		end)({[0]=c0,[1]=c1})
		end)(getfenv().Action, v193))
	
