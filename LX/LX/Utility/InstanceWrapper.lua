	local t4720 = {}
	local collectionService4 = game:GetService("CollectionService")
	local Signal = p1345("Utility/Signal")

	function t4720:mark(p1346, p1347)
		local v4625 = self[p1346]
		if v4625 then
			return v4625
		end
		local v4626 = Signal.new(p1347.AncestryChanged)
		if p1347:IsA("BodyVelocity") then
			collectionService4:AddTag(p1347, "AllowedBM")
		end
		self[p1346] = p1347

		local function f1416()
			if p1347:IsDescendantOf(game) then
				return
			end
			self:removeTask(p1346)
		end

		self:add(v4626:connect("Instance_OnAncestorChange", f1416))
		return p1347
	end

	function t4720.create(p1348, p1349, p1350, p1351)
		local v4627 = p1348[p1349]
		if v4627 then
			return v4627
		end
		local t4721 = Instance.new(p1350, p1351)
		local v4628 = Signal.new(t4721.AncestryChanged)
		if t4721:IsA("BodyVelocity") then
			collectionService4:AddTag(t4721, "AllowedBM")
		end
		p1348[p1349] = t4721

		local function f1417()
			if t4721:IsDescendantOf(game) then
				return
			end
			p1348:removeTask(p1349)
		end

		p1348:add(v4628:connect("Instance_OnAncestorChange", f1417))
		return t4721
	end

	return t4720
