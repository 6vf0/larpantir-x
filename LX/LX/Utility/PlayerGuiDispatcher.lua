	LPH_ATTRIBUTES(VM(NONE))
	local t4558 = {}
	local players49 = game:GetService("Players")
	local t4559 = {}
	local v4071, v4072
	local v4073 = false
	local t4560 = {}

	local function f1251(p1177)
		local v4074 = t4559
		for index41 = 1, #v4074 do
			local v4075, v4076
			v4076, v4075 = pcall(t4559[index41], p1177)
			if not v4076 then
				warn("[PlayerGuiDispatcher] subscriber error: " .. tostring(v4075))
			end
		end
	end

	local function f1252(p1178)
		local v4077 = t4560
		for index42 = 1, #v4077 do
			local v4078, v4079
			v4079, v4078 = pcall(t4560[index42], p1178)
			if not v4079 then
				warn("[PlayerGuiDispatcher] subscriber error: " .. tostring(v4078))
			end
		end
	end

	local function f1253()
		if v4073 then
			return
		end
		local LocalPlayer37 = players49.LocalPlayer
		if not LocalPlayer37 then
			return
		end
		local playerGui13 = LocalPlayer37:WaitForChild("PlayerGui", 10)
		if not playerGui13 then
			return
		end
		v4071 = playerGui13.DescendantAdded:Connect(f1251)
		v4072 = playerGui13.DescendantRemoving:Connect(f1252)
		v4073 = true
	end

	function t4558.subscribeAdded(p1179)
		f1253()
		t4559[#t4559 + 1] = p1179

		local function f1254()
			for v4080, value60 in ipairs(t4559) do
				if value60 == p1179 then
					table.remove(t4559, v4080)
					return
				end
			end
		end

		return f1254
	end

	function t4558.subscribeRemoved(p1180)
		f1253()
		t4560[#t4560 + 1] = p1180

		local function f1255()
			for v4081, value61 in ipairs(t4560) do
				if value61 == p1180 then
					table.remove(t4560, v4081)
					return
				end
			end
		end

		return f1255
	end

	function t4558.replayAdded(p1181)
		local LocalPlayer38 = players49.LocalPlayer
		if not LocalPlayer38 then
			return
		end
		local playerGui14 = LocalPlayer38:FindFirstChild("PlayerGui")
		if not playerGui14 then
			return
		end
		local _ = next
		local v4082, v4083
		v4083, v4082 = playerGui14:GetDescendants()
		while true do
			local v4084
			v4082, v4084 = next(v4083, v4082)
			if v4082 == nil then
				break
			end
			;pcall(p1181, v4084)  -- FIX: decompiler lost the pcall callee
		end
	end

	return t4558
