		local Signal7 = getfenv().Signal
		local Maid2 = getfenv().Maid
		local t4483 = {}
		t4483.__index = t4483
		local t4484 = {}
		local v3780 = Maid2.new()
		local thrown11 = workspace:WaitForChild("Thrown")
		local t4485 = {}

		local function f1217(key94)
			if t4485[key94] then
				return
			end
			local key95 = #t4484
			local key96 = 1
			while key96 <= key95 do
				local t4486 = t4484[key96]
				if t4486.projectile then
					t4484[key96] = t4484[key95]
					t4484[key95] = nil
					key95 = key95 - 1
				else
					if t4486.callback(key94) then
						t4486.projectile = key94
						t4485[key94] = true
						t4484[key96] = t4484[key95]
						t4484[key95] = nil
						return
					end
					key96 = key96 + 1
				end
			end
		end

		v3780:mark(Signal7.new(thrown11.ChildAdded):connect("ProjectileTracker_ThrownChildAdded", f1217))

		function t4483:wait()
			repeat
				task.wait()
			until self.projectile
			return self.projectile
		end

		function t4483.detach()
			v3780:clean()
		end

		function t4483.new(p1115)
			local v3781 = setmetatable({}, t4483)
			v3781.projectile = nil
			v3781.callback = p1115
			t4484[#t4484 + 1] = v3781
			return v3781
		end

		return t4483
	
