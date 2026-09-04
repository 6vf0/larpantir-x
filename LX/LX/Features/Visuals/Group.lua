	LPH_ATTRIBUTES(VM(NONE))
	local v4629 = p1352("Utility/Configuration")
	local v4630 = p1352("Utility/Logger")
	local v4631 = p1352("Utility/ReferencedMap")
	local players56 = game:GetService("Players")
	local v4632 = setmetatable({}, v4631)
	v4632.__index = v4632

	function v4632.object(p1353, p1354)
		p1353.count = p1353.count + 1
		if not (p1353.warned or not (500 <= p1353.count)) then
			v4630.warnNotify(
				"(%s) Too many objects will cause your elements to stop updating.",
				p1354.identifier
			)
			p1353.warned = true
		end
		if 500 <= p1353.count then
			return
		end
		p1354:update()
	end

	v4632._cacheTime = 0
	v4632._splitUpdates = false
	v4632._splitFrames = 4
	v4632._autoSplitActive = false
	local v4633 = 640000
	local v4634 = 3

	local function f1418()
		local t4722 = shared.LarpantirX_LP
		if not t4722 then
			t4722 = players56.LocalPlayer
		end
		local t4723
		if t4722 then
			t4723 = t4722.Character
		else
			t4723 = t4722
		end
		if t4723 then
			t4723 = t4723:FindFirstChild("HumanoidRootPart")
		end
		if not t4723 then
			return 0
		end
		local Position13 = t4723.Position
		local v4635 = 0
		local _ = next
		local v4636, v4637
		v4637, v4636 = players56:GetPlayers()
		while true do
			local t4724
			v4636, t4724 = next(v4637, v4636)
			if v4636 == nil then
				break
			end
			if t4724 ~= t4722 then
				local t4725 = t4724.Character
				if t4725 then
					t4725 = t4725:FindFirstChild("HumanoidRootPart")
				end
				if t4725 then
					local t4726 = t4725.Position - Position13
					if t4726.X * t4726.X + t4726.Y * t4726.Y + t4726.Z * t4726.Z <= v4633 then
						v4635 = v4635 + 1
						if v4634 < v4635 then
							break
						end
					end
				end
			end
		end
		return v4635
	end

	local function f1419(p1355)
		if p1355.__type == "FilteredESP" and p1355.object then
			return p1355.object
		end
		return p1355
	end

	local v4638 = 300
	local v4639 = 300

	local function f1420(p1356, p1357, p1358, p1359)
		local entity7 = p1356.entity
		if not (entity7 and entity7.Parent) then
			return false
		end
		local Position14 = nil
		if entity7:IsA("BasePart") then
			Position14 = entity7.Position
		elseif entity7:IsA("Model") then
			local PrimaryPart = entity7.PrimaryPart
			if PrimaryPart then
				Position14 = PrimaryPart.Position
			else
				local humanoidRootPart55 = entity7:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart55 then
					Position14 = humanoidRootPart55.Position
				end
			end
		end
		if not Position14 then
			return false
		end
		local WorldToViewportPoint4 = p1357:WorldToViewportPoint(Position14)
		local v4640
		v4640 = WorldToViewportPoint4.Z < 0
		if not v4640 then
			v4640 = WorldToViewportPoint4.X < -v4638
		end
		if not v4640 then
			v4640 = WorldToViewportPoint4.Y < -v4639
		end
		if not v4640 then
			v4640 = p1358 + v4638 < WorldToViewportPoint4.X
		end
		if not v4640 then
			v4640 = p1359 + v4639 < WorldToViewportPoint4.Y
		end
		return v4640
	end

	v4632.update = (function(c0,c1,c2,c3,c4,c5,c6)
		return (function(h)
		local O = h[5]
		local S = h[4]
		local Z = h[2]
		local C = h[0]
		local s = h[1]
		local V = h[3]
		local b = h[6]
		return function(h)
			local Q = h:data()
			if not s.idToggleValue(h.identifier, "Enable") then
				return h:hide()
			end
			local d = os.clock()
			if d - C._cacheTime > 0.5 then
				C._cacheTime = d
				C._splitUpdates = s.expectToggleValue("ESPSplitUpdates") == true
				C._splitFrames = s.expectOptionValue("ESPSplitFrames") or 4
				if not C._splitUpdates then
					local s = S()
					C._autoSplitActive = s > b
				else
					C._autoSplitActive = false
				end
			end
			local S = C._splitUpdates or C._autoSplitActive
			local s = C._splitUpdates and C._splitFrames or O
			local O = workspace.CurrentCamera
			local C, b = 0, 0
			if O then
				local d = O.ViewportSize
				C, b = d.X, d.Y
			end
			if S then
				local S = #Q
				local d = math.ceil(S / s)
				local M = h.part
				local B = (M - 1) * d + 1
				local o = math.min(M * d, S)
				for S = B, o do
					local d = Q[S]
					if d then
						local S = V(d)
						if O and S.entity and Z(S, O, C, b) then
							if S.hideAll then
								S:hideAll()
							end
							continue
						end
						h:object(d)
					end
				end
				h.part = h.part + 1
				if h.part > s then
					h.count = 0
					h.part = 1
				end
			else
				for S, S in next, Q do
					local s = V(S)
					if O and s.entity and Z(s, O, C, b) then
						if s.hideAll then
							s:hideAll()
						end
						continue
					end
					h:object(S)
				end
				h.part = 1
				h.count = 0
			end
			h.updated = true
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6})
	end)(v4632, v4629, f1420, f1419, f1418, 4, 3)
	v4632.build = (function(c0,c1,c2)
		return (function(h)
		local O = h[1]
		local S = h[0]
		local Z = h[2]
		return function(h)
			if not S.idToggleValue(h.identifier, "Enable") then
				return
			end
			local S = workspace.CurrentCamera
			local C = S and S.ViewportSize
			local s = C and C.X or 0
			local V = C and C.Y or 0
			for C, C in next, h:data() do
				local h = Z(C)
				if h.elements then
					if S and O(h, S, s, V) then
						if h.hideAll then
							h:hideAll()
						end
						continue
					end
					h:build()
				end
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2})
	end)(v4629, f1420, f1419)

	function v4632.hide(p1360)
		if not p1360.updated then
			return
		end
		local _ = next
		local v4641, v4642
		v4642, v4641 = p1360:data()
		while true do
			local v4643
			v4641, v4643 = next(v4642, v4641)
			if v4641 == nil then
				break
			end
			v4643:visible(false)
		end
		p1360.updated = false
	end

	function v4632:detach()
		local _ = next
		local v4644, v4645
		v4645, v4644 = self:data()
		while true do
			local v4646
			v4644, v4646 = next(v4645, v4644)
			if v4644 == nil then
				break
			end
			v4646:detach()
		end
	end

	function v4632.new(p1361)
		local v4647 = setmetatable(v4631.new(), v4632)
		v4647.part = 1
		v4647.count = 0
		v4647.warned = false
		v4647.updated = true
		v4647.identifier = p1361
		return v4647
	end

	return v4632
