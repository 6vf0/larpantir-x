	LPH_ATTRIBUTES(VM(NONE))
	local v4621 = p1341("Features/Visuals/Objects/EntityESP")
	local _ = setmetatable
	local t4719 = { __index = v4621 }
	local v4622 = setmetatable({}, t4719)
	v4622.__index = v4622
	v4622.__type = "MobESP"
	v4622.update = (function(c0,c1)
		return (function(h)
		local O = h[0]
		local S = h[1]
		return function(h)
			local Z = h.entity:FindFirstChildOfClass("Humanoid")
			if not Z then
				return h:visible(false)
			end
			O.update(h, {S:format(Z.Health, Z.MaxHealth)})
		end
	end)({[0]=c0,[1]=c1})
	end)(v4621, "[%i/%i]")

	function v4622.new(p1342, p1343, p1344)
		local v4623 = setmetatable(v4621.new(p1343, p1342, p1344), v4622)
		v4623:setup()
		v4623:build()
		v4623:update()
		return v4623
	end

	return v4622
