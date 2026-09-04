	local t4499 = {}
	local _ = setmetatable
	local t4500 = { __mode = "k" }
	local v3836 = setmetatable({}, t4500)
	local v3837 = 3

	function t4499:add(p1133, p1134, p1135)
		local t4501 = v3836[self]
		if not t4501 then
			t4501 = {
				items = {},
				head = 1,
				tail = 0
			}
			v3836[self] = t4501
		end
		local items19 = t4501.items
		t4501.tail = t4501.tail + 1
		local tail = t4501.tail
		local t4502 = { position = p1133, timestamp = p1135, velocity = p1134 }
		items19[tail] = t4502
		local v3838 = tick()
		local v3839 = v3837
		local head = t4501.head
		while head <= t4501.tail do
			local t4503 = items19[head]
			if not (t4503 and not (v3838 - v3839 <= t4503.timestamp)) then
				break
			end
			items19[head] = nil
			head = head + 1
		end
		t4501.head = head
		if 1024 < t4501.head then
			local v3840 = 0
			local t4504 = {}
			local head2 = t4501.head
			local tail2 = t4501.tail
			local v3841 = head2 - 1
			while true do
				v3841 = v3841 + 1
				if not (v3841 <= tail2) then
					break
				end
				v3840 = v3840 + 1
				t4504[v3840] = items19[v3841]
			end
			t4501.items = t4504
			t4501.head = 1
			t4501.tail = v3840
		end
	end

	function t4499.vall(key97, p1136)
		local t4505 = v3836[key97]
		if not t4505 then
			return nil
		end
		local items20 = t4505.items
		local v3842 = 0
		local t4506 = {}
		local v3843 = tick()
		local head3 = t4505.head
		local tail3 = t4505.tail
		local v3844 = head3 - 1
		while true do
			v3844 = v3844 + 1
			if not (v3844 <= tail3) then
				break
			end
			local t4507 = items20[v3844]
			if t4507 and v3843 - p1136 <= t4507.timestamp then
				v3842 = v3842 + 1
				t4506[v3842] = t4507.velocity
			end
		end
		return t4506
	end

	function t4499.yrate(key98)
		local t4508 = v3836[key98]
		if not (t4508 and not (t4508.tail - t4508.head + 1 < 2)) then
			return nil
		end
		local items21 = t4508.items
		local t4509 = items21[t4508.tail]
		local t4510 = items21[t4508.tail - 1]
		if not (t4509 and t4510) then
			return nil
		end
		local v3845 = t4509.timestamp - t4510.timestamp
		if v3845 <= 0.0001 then
			return nil
		end
		local Unit5 = Vector3.new(
			t4510.position.LookVector.X,
			0,
			t4510.position.LookVector.Z
		).Unit
		local Unit6 = Vector3.new(
			t4509.position.LookVector.X,
			0,
			t4509.position.LookVector.Z
		).Unit
		return math.atan2(Unit5:Cross(Unit6).Y, (Unit5:Dot(Unit6))) / v3845
	end

	function t4499.pstepped(key99, p1137, p1138)
		local t4511 = v3836[key99]
		if not (t4511 and not (t4511.tail < t4511.head)) then
			return nil
		end
		if not (p1137 and not (p1137 <= 0)) then
			return nil
		end
		local items22 = t4511.items
		local t4512 = items22[t4511.tail]
		if not t4512 then
			return nil
		end
		local timestamp = t4512.timestamp
		local v3846 = 0
		local t4513 = {}
		local head4 = t4511.head
		local tail4 = t4511.tail
		local v3847 = head4 - 1
		while true do
			v3847 = v3847 + 1
			if not (v3847 <= tail4) then
				break
			end
			local t4514 = items22[v3847]
			if t4514 and timestamp - t4514.timestamp <= p1138 then
				v3846 = v3846 + 1
				t4513[v3846] = t4514.position
			end
		end
		if v3846 == 0 then
			return {}
		end
		local v3848 = math.min(p1137, v3846)
		local v3849 = table.create(v3848)
		for index35 = 1, v3848 do
			v3849[index35] = t4513[math.max(math.floor(index35 * v3846 / v3848), 1)]
		end
		return v3849
	end

	function t4499.pclosest(p1139, p1140)
		local t4515 = v3836[p1139]
		if not t4515 then
			return nil
		end
		local items23 = t4515.items
		local v3850, position
		local head5 = t4515.head
		local tail5 = t4515.tail
		local v3851 = head5 - 1
		while true do
			v3851 = v3851 + 1
			if not (v3851 <= tail5) then
				break
			end
			local t4516 = items23[v3851]
			if t4516 then
				local v3852 = math.abs(p1140 - t4516.timestamp)
				if not (v3850 and not (v3852 < v3850)) then
					position = t4516.position
					v3850 = v3852
				end
			end
		end
		return position
	end

	return t4499
