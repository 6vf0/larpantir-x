	local function f61()
		local t56 = {}
		local shared3 = shared
		if shared3 then
			shared3 = shared.LarpantirX_EnableProfiler == true
		end
		local v366 = shared3
		if not shared3 then
			v366 = false
		end

		function t56.run(...)
			local f62, v367
			v367, f62 = ...
			if not v366 then
				return (f62(select(3, ...)))
			end
			debug.profilebegin(v367)
			local v368, v369, v370, _, v371
			v371, _, v370, v369, v368 = f62(select(3, ...))
			local v372 = ...
			debug.profileend()
			return v371, v372, v370, v369, v368
		end

		function t56.wrap(p48, p49)
			if not v366 then
				return p49
			end

			local function f140(...)
				debug.profilebegin(p48)
				local v373, v374, v375, _, v376
				v376, _, v375, v374, v373 = p49(...)
				local v377 = ...
				debug.profileend()
				return v376, v377, v375, v374, v373
			end

			return f140
		end

		function t56.setEnabled(p50)
			v366 = p50
		end

		return t56
	end

	return (f61())
