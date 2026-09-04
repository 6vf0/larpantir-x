		local v3573 = getfenv().Action
		local Mantra23 = getfenv().Mantra
		local Waiter3 = getfenv().Waiter
		local RepeatInfo5 = getfenv().RepeatInfo
		local Latency33 = getfenv().Latency

		local function f1137(p1011, p1012)
			local humanoid6 = p1011.entity:FindFirstChild("Humanoid")
			if not humanoid6 then
				return
			end
			local animator3 = humanoid6:FindFirstChild("Animator")
			if not animator3 then
				return
			end
			Mantra23.data(p1011.entity, "Mantra:RoarShadow{{Shadow Roar}}")
			Vector3.new(20, 20, 40)
			p1012.fhb = true
			p1012.duih = false
			p1012.rpue = true
			p1012._rsd = 0
			p1012._rpd = 300
			local v3574 = v3573.new()
			v3574._when = 500
			v3574._type = v193
			v3574.hitbox = Vector3.new(20, 20, 40)
			v3574.name = "Shadow Roar First Part"
			p1011:action(p1012, v3574)
			local v3575 = Waiter3.fet("rbxassetid://7620630583", animator3)
			local info = RepeatInfo5.new(p1012, Latency33.rdelay(), p1011:uid(10))
			info.track = v3575
			p1011:srpue(p1011.entity, p1012, info)
		end

		return f1137
	
