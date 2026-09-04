	LPH_ATTRIBUTES(VM(NONE))
	local v4585 = p1321("Features/Visuals/Objects/InstanceESP")
	local _ = setmetatable
	local t4708 = { __index = v4585 }
	local v4586 = setmetatable({}, t4708)
	v4586.__index = v4586
	v4586.__type = "PartESP"
	v4586.update = (function(c0)
		return (function(h)
		local O = h[0]
		return function(h, S)
			local Z = h.part
			if not Z.Parent then
				return h:visible(false)
			end
			O.update(h, Z.Position, S or {})
		end
	end)({[0]=c0})
	end)(v4585)

	function v4586.new(p1322, p1323, p1324)
		if not p1323:IsA("BasePart") then
			return (error(string.format("PartESP expected part on %s creation.", p1322)))
		end
		local v4587 = setmetatable(v4585.new(p1323, p1322, p1324), v4586)
		v4587.part = p1323
		return v4587
	end

	return v4586
