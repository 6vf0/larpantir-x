		local Maid = getfenv().Maid
		local Signal6 = getfenv().Signal
		local _ = getfenv().Logger
		local t4480 = {}
		t4480.__index = t4480
		local t4481 = {}

		function t4480.detach()
			local _ = next
			local v3776 = t4481
			local v3777 = nil
			while true do
				local t4482
				v3777, t4482 = next(v3776, v3777)
				if v3777 == nil then
					break
				end
				if t4482.maid then
					t4482.maid:clean()
				end
			end
		end

		function t4480:connect(p1113)
			local thrown10 = workspace:WaitForChild("Thrown")
			local v3778 = Signal6.new(thrown10.ChildAdded)
			self.maid:clean()
			self.maid:mark(v3778:connect(
				string.format("%s_ProjectileListener_ThrownChildAdded", self.identifier),
				p1113
			))
		end

		function t4480.new(p1114)
			local v3779 = setmetatable({}, t4480)
			v3779.maid = Maid.new()
			v3779.identifier = p1114
			t4481[#t4481 + 1] = v3779
			return v3779
		end

		return t4480
	
