		local _ = getfenv().Waiter
		return ((function(c0,c1)
			return (function(h)
			local O = h[0]
			local S = h[1]
			return function(h, Z)
				local C = h.entity
				if not C then
					return
				end
				if h.entity.Name:match(".evengarde") then
					local C = S.new()
					C._when = 290
					C._type = v193
					C.hitbox = Vector3.new(100, 100, 100)
					C.name = "Gap Closer Maestro Timing"
					return h:action(Z, C)
				end
				local C = S.new()
				C._when = 375
				C._type = v193
				C.hitbox = Vector3.new(40, 20, 40)
				C.name = string.format("(reported %.2f, fixed) Ground Slide Silentheart", h.track.Speed)
				h:action(Z, C)
			end
		end)({[0]=c0,[1]=c1})
		end)(v193, getfenv().Action))
	
