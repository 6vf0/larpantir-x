	LPH_ATTRIBUTES(VM(NONE))
	local v4618 = p1337("Features/Visuals/Objects/InstanceESP")
	local _ = setmetatable
	local t4718 = { __index = v4618 }
	local v4619 = setmetatable({}, t4718)
	v4619.__index = v4619
	v4619.__type = "ModelESP"
	v4619.update = (function(c0)
		return (function(h)
		local O = h[0]
		return function(h, S)
			local Z = h.model
			if not Z.Parent then
				return h:visible(false)
			end
			O.update(h, Z:GetPivot().Position, S or {})
		end
	end)({[0]=c0})
	end)(v4618)

	function v4619.new(p1338, p1339, p1340)
		if not p1339:IsA("Model") then
			return (error(string.format("ModelESP expected model on %s creation.", p1338)))
		end
		local v4620 = setmetatable(v4618.new(p1339, p1338, p1340), v4619)
		v4620.model = p1339
		return v4620
	end

	return v4619
