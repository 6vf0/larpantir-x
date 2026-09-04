		local t4490 = {}
		local Latency41 = getfenv().Latency

		function t4490.ftrack(p1118, p1119)
			local _ = next
			local v3786, v3787
			v3787, v3786 = p1119:GetPlayingAnimationTracks()
			while true do
				local t4491
				v3786, t4491 = next(v3787, v3786)
				if v3786 == nil then
					break
				end
				local Animation4 = t4491.Animation
				if Animation4 and Animation4.AnimationId == p1118 then
					return t4491
				end
			end
		end

		function t4490.stw(_, p1120, p1121)
			local v3788 = os.clock()
			local v3789 = Latency41.rtt()
			while os.clock() - v3788 <= p1120 - v3789 do
				task.wait()
				p1121()
			end
		end

		function t4490.fet(p1122, p1123)
			while task.wait() do
				local v3790 = t4490.ftrack(p1122, p1123)
				if v3790 then
					return v3790
				end
			end
		end

		return t4490
	
