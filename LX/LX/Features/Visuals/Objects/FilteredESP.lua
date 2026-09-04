	LPH_ATTRIBUTES(VM(NONE))
	local v4651 = p1366("Utility/Configuration")
	local t4728 = {}
	t4728.__index = t4728
	t4728.__type = "FilteredESP"

	local function f1422(p1367, p1368)
		local _ = next
		local v4652 = nil
		while true do
			local v4653
			v4652, v4653 = next(p1367, v4652)
			if v4652 == nil then
				break
			end
			if type(v4653) == "string" and p1368:lower():find(v4653:lower(), 1, true) then -- FIX: user-entered partial labels are literals, not Lua patterns
				return true
			end
		end
		return false
	end

	function t4728:visible(p1369)
		self.object:visible(p1369)
	end

	function t4728:detach()
		self.object:detach()
	end

	t4728.update = (function(c0,c1)
		return (function(h)
		local O = h[1]
		local S = h[0]
		return function(h)
			local Z = h.object
			local C = h.identifier
			local s = Z.label
			if O.idToggleValue(C, "FilterObjects") then
				local V = O.idOptionValues(C, "FilterLabelList")
				local b = O.idOptionValue(C, "FilterLabelListType")
				local O = S(V, s)
				if b == "Hide Labels Out Of List" and not O then
					return h:visible(false)
				end
				if b == "Hide Labels In List" and O then
					return h:visible(false)
				end
			end
			Z:update()
			h.delayTimestamp = Z.delayTimestamp
		end
	end)({[0]=c0,[1]=c1})
	end)(f1422, v4651)

	function t4728.new(p1370)
		local v4654 = setmetatable({}, t4728)
		v4654.object = p1370
		v4654.identifier = p1370.identifier
		v4654.delayTimestamp = p1370.delayTimestamp
		return v4654
	end

	return t4728
