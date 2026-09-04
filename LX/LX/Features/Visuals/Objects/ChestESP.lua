	LPH_ATTRIBUTES(VM(NONE))
	local v4655 = p1371("Utility/Configuration")
	local v4656 = p1371("Features/Visuals/Objects/ModelESP")
	local v4657 = p1371("Features/Visuals/Objects/PartESP")
	local _ = setmetatable
	local t4729 = { __index = v4656 }
	local v4658 = setmetatable({}, t4729)
	v4658.__index = v4658
	v4658.__type = "ChestESP"
	v4658.update = (function(c0,c1,c2)
		return (function(h)
		local O = h[2]
		local S = h[1]
		local Z = h[0]
		return function(h)
			local C = h.part or h.model
			if S.idToggleValue(h.identifier, "HideIfOpened") and not C:HasTag("ClosedChest") then
				return h:visible(false)
			end
			if h.part then
				Z.update(h, {})
			else
				O.update(h, {})
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2})
	end)(v4657, v4655, v4656)

	function v4658.new(p1372, p1373, p1374)
		local _ = setmetatable
		local v4659 = p1373:IsA("Model") and v4656.new(p1372, p1373, p1374) or
			v4657.new(p1372, p1373, p1374)
		return (setmetatable(v4659, v4658))
	end

	return v4658
