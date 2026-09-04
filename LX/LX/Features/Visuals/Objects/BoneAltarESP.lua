	LPH_ATTRIBUTES(VM(NONE))
	local v4660 = p1375("Utility/Configuration")
	local v4661 = p1375("Features/Visuals/Objects/ModelESP")
	local _ = setmetatable
	local t4730 = { __index = v4661 }
	local v4662 = setmetatable({}, t4730)
	v4662.__index = v4662
	v4662.__type = "BoneAltarESP"
	v4662.update = (function(c0,c1)
		return (function(h)
		local O = h[0]
		local S = h[1]
		return function(h)
			local Z = h.model
			local C = Z:FindFirstChild("BoneSpear")
			if S.idToggleValue(h.identifier, "HideIfBoneInside") and C then
				return h:visible(false)
			end
			O.update(h, {})
		end
	end)({[0]=c0,[1]=c1})
	end)(v4661, v4660)

	function v4662.new(p1376, p1377, p1378)
		return (setmetatable(v4661.new(p1376, p1377, p1378), v4662))
	end

	return v4662
