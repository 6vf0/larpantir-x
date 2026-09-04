	LPH_ATTRIBUTES(VM(NONE))
	local v4615 = p1333("Utility/Configuration")
	local v4616 = p1333("Features/Visuals/Objects/ModelESP")
	local _ = setmetatable
	local t4717 = { __index = v4616 }
	local v4617 = setmetatable({}, t4717)
	v4617.__index = v4617
	v4617.__type = "ObeliskESP"
	v4617.update = (function(c0,c1)
		return (function(h)
		local O = h[1]
		local S = h[0]
		return function(h)
			local Z = h.model
			local C = Z:FindFirstChild("BuzzPart")
			if not C then
				return h:visible(false)
			end
			local Z = C:FindFirstChildOfClass("ProximityPrompt")
			if S.idToggleValue(h.identifier, "HideIfTurnedOn") and not Z then
				return h:visible(false)
			end
			O.update(h, {})
		end
	end)({[0]=c0,[1]=c1})
	end)(v4615, v4616)

	function v4617.new(p1334, p1335, p1336)
		return (setmetatable(v4616.new(p1334, p1335, p1336), v4617))
	end

	return v4617
