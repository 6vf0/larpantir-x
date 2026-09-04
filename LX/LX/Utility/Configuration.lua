	local t707 = {}
	function t707.expectToggleValue(p) -- FIX: body absent from decompilation; reconstructed from call sites
		local v = Toggles and Toggles[p]
		return v and v.Value
	end
	function t707.expectOptionValue(p) -- FIX: body absent from decompilation; reconstructed from call sites
		local v = Options and Options[p]
		return v and v.Value
	end
	function t707.expectOptionValues(p) -- FIX: body absent from decompilation; reconstructed from call sites
		local v = Options and Options[p]
		return v and v.Values -- FIX: list options store contents in .Values (cf. L13906), not .Value
	end

	function t707.identify(p191, p192)
		return p191 .. p192
	end

	function t707.idToggleValue(a, b) -- FIX: body absent from decompilation; reconstructed from call sites
		return t707.expectToggleValue(t707.identify(a, b))
	end
	function t707.idOptionValue(a, b) -- FIX: body absent from decompilation; reconstructed from call sites
		return t707.expectOptionValue(t707.identify(a, b))
	end
	function t707.idOptionValues(a, b) -- FIX: body absent from decompilation; reconstructed from call sites
		return t707.expectOptionValues(t707.identify(a, b))
	end
	return t707
