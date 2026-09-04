	local t838 = {
		active = false,
		queue = {}
	}
	local v1358 = p377("Utility/Configuration")
	local players12 = game:GetService("Players")

	function t838:update()
		t838.active = false
		local t839 = t838.current()
		if not t839 then
			return
		end
		local _
		return (t838.stop(t839.identifier))
	end

	function t838:get()
		local _ = next
		local queue = t838.queue
		local v1359 = nil
		while true do
			local t840
			v1359, t840 = next(queue, v1359)
			if v1359 == nil then
				break
			end
			if t840.identifier == self then
				return v1359, t840
			end
		end
		return nil
	end

	function t838:wait()
		local t841, _
		_, t841 = t838.get(self)
		if not t841 then
			return
		end
		repeat
			task.wait()
		until t841.reached
	end

	function t838.current()
		return t838.queue[#t838.queue]
	end

	function t838.goal(p378, p379, p380)
		local v1360, _
		_, v1360 = t838.get(p378)
		if v1360 then
			v1360.goal = p379
			v1360.swc = p380
			v1360.reached = false
		else
			local _ = table.insert
			local queue2 = t838.queue
			local t842 = { identifier = p378, goal = p379, swc = p380, reached = false }
			table.insert(queue2, 1, t842)
		end
	end

	function t838:stop()
		local _, v1361
		v1361, _ = t838.get(self)
		if not v1361 then
			return
		end
		table.remove(t838.queue, v1361)
	end

	return t838
