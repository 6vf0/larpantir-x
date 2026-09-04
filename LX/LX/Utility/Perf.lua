	local function f901()
		local t4328 = {}
		local shared6 = shared
		local v3075 = shared.LarpantirX_Perf
		if not v3075 then
			v3075 = {}
		end
		shared6.LarpantirX_Perf = v3075
		local shared7 = shared
		local v3076 = shared.LarpantirX_PerfCount
		if not v3076 then
			v3076 = {}
		end
		shared7.LarpantirX_PerfCount = v3076
		local clock2 = os.clock
		local LarpantirX_Perf2 = shared.LarpantirX_Perf
		local LarpantirX_PerfCount2 = shared.LarpantirX_PerfCount

		function t4328.wrap(p682, p683)
			local function f902(...)
				local v3077 = clock2()
				local v3078, v3079, v3080, _, v3081
				v3081, _, v3080, v3079, v3078 = p683(...)
				local v3082 = ...
				local v3083 = p682
				local v3084 = LarpantirX_Perf2[p682]
				if not v3084 then
					v3084 = 0
				end
				LarpantirX_Perf2[v3083] = v3084 + (clock2() - v3077) * 1000
				local v3085 = p682
				local v3086 = LarpantirX_PerfCount2[p682]
				if not v3086 then
					v3086 = 0
				end
				LarpantirX_PerfCount2[v3085] = v3086 + 1
				return v3081, v3082, v3080, v3079, v3078
			end

			return f902
		end

		function t4328.measure(...)
			local f903, key91
			key91, f903 = ...
			local v3087 = clock2()
			local v3088, v3089, v3090, _, v3091
			v3091, _, v3090, v3089, v3088 = f903(select(3, ...))
			local v3092 = ...
			local v3093 = LarpantirX_Perf2[key91]
			if not v3093 then
				v3093 = 0
			end
			LarpantirX_Perf2[key91] = v3093 + (clock2() - v3087) * 1000
			local v3094 = LarpantirX_PerfCount2[key91]
			if not v3094 then
				v3094 = 0
			end
			LarpantirX_PerfCount2[key91] = v3094 + 1
			return v3091, v3092, v3090, v3089, v3088
		end

		function t4328.reset()
			local _ = next
			local v3095 = LarpantirX_Perf2
			local v3096 = nil
			while true do
				local _
				v3096, _ = next(v3095, v3096)
				if v3096 == nil then
					break
				end
				LarpantirX_Perf2[v3096] = nil
			end
			local _ = next
			local v3097 = LarpantirX_PerfCount2
			local v3098 = nil
			while true do
				local _
				v3098, _ = next(v3097, v3098)
				if v3098 == nil then
					break
				end
				LarpantirX_PerfCount2[v3098] = nil
			end
		end

		function t4328.snapshot()
			local t4329 = {}
			local _ = next
			local v3099 = LarpantirX_Perf2
			local key92 = nil
			while true do
				local v3100
				key92, v3100 = next(v3099, key92)
				if key92 == nil then
					break
				end
				local t4330 = { ms = v3100 }
				local v3101 = LarpantirX_PerfCount2[key92]
				if not v3101 then
					v3101 = 0
				end
				t4330.calls = v3101
				t4329[key92] = t4330
			end
			return t4329
		end

		return t4328
	end

	return (f901())
