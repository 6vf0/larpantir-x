		local Maid3 = getfenv().Maid
		local Signal8 = getfenv().Signal
		local _ = getfenv().Logger
		local t4487 = {}
		t4487.__index = t4487
		local t4488 = {}

		function t4487.detach()
			local _ = next
			local v3782 = t4488
			local v3783 = nil
			while true do
				local t4489
				v3783, t4489 = next(v3782, v3783)
				if v3783 == nil then
					break
				end
				if t4489.maid then
					t4489.maid:clean()
				end
			end
		end

		function t4487:connect(p1116)
			local terrain = workspace:WaitForChild("Terrain")
			local v3784 = Signal8.new(terrain.ChildAdded)
			self.maid:clean()
			self.maid:mark(v3784:connect(
				string.format("%s_TerrainListener_TerrainChildAdded", self.identifier),
				p1116
			))
		end

		function t4487.new(p1117)
			local v3785 = setmetatable({}, t4487)
			v3785.maid = Maid3.new()
			v3785.identifier = p1117
			t4488[#t4488 + 1] = v3785
			return v3785
		end

		return t4487
	
