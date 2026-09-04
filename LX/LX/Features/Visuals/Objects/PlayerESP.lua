	LPH_ATTRIBUTES(VM(NONE))
	local v4412 = p1236("Utility/Configuration")
	local v4413 = p1236("GUI/DrawingLib")
	local v4414 = p1236("Features/Visuals/Objects/EntityESP")
	local v4415 = p1236("Game/PlayerScanning")
	local _ = setmetatable
	local t4654 = { __index = v4414 }
	local v4416 = setmetatable({}, t4654)
	v4416.__index = v4416
	v4416.__type = "PlayerESP"
	local players53 = game:GetService("Players")

	local function f1369(p1237)
		local FindFirstChildOfClass40 = p1237:FindFirstChildOfClass("Backpack")
		if not FindFirstChildOfClass40 then
			return false
		end
		local _ = next
		local v4417, v4418
		v4418, v4417 = FindFirstChildOfClass40:GetChildren()
		while true do
			local t4655
			v4417, t4655 = next(v4418, v4417)
			if v4417 == nil then
				break
			end
			if t4655.Name:match("Oath") then
				return true
			end
		end
		return false
	end

	function v4416._updateBar(p1238, p1239, p1240, p1241, p1242)
		if not p1241 then
			return
		end
		local v4419 = v4412.idToggleValue(p1239, p1240)
		p1241.visible = v4419
		if not v4419 then
			return
		end
		local mbs = p1238.mbs
		local v4420 = p1242 and p1242.MaxValue
		p1242 = p1242 and v4420 and v4420 > 0 and p1242.Value / v4420 or 0 -- FIX: character value objects can momentarily report MaxValue = 0 while replicating
		mbs(p1241, false, p1242)
		local v4420 = p1238.gb(p1241)
		if not v4420 then
			return
		end
		local v4421 = v4412.idOptionValue(p1239, p1240 .. "Color")
		if not v4421 then
			v4421 = Color3.new(0, 0, 0)
		end
		v4420.Color = v4421
	end

	v4416.update = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8)
		return (function(h)
		local O = h[0]
		local S = h[7]
		local Z = h[5]
		local C = h[6]
		local s = h[1]
		local V = h[3]
		local b = h[8]
		local Q = h[2]
		local d = h[4]
		return function(h)
			local M = s.LocalPlayer
			local s = M.Character
			local M = s and s:FindFirstChildOfClass("Humanoid")
			local B = s and s:FindFirstChild("HumanoidRootPart")
			if not B then
				return h:visible(false)
			end
			if not M then
				return h:visible(false)
			end
			local s = h.entity
			local o = h.player
			local a = h.identifier
			local P = s:FindFirstChildOfClass("Humanoid")
			if not P then
				return h:visible(false)
			end
			local K = s:FindFirstChild("HumanoidRootPart")
			if not K then
				return h:visible(false)
			end
			if V.isAlly(o) and O.idToggleValue(a, "HideIfAlly") and O.idToggleValue(a, "MarkAllies") then
				return h:visible(false)
			end
			local D = "NEUTRAL"
			local E = M.Health - P.Health
			local M = Color3.new(1, 1, 1)
			if E < 0 then
				D = "UNDER"
			end
			if E < -50 then
				M = Color3.new(1, 0, 0)
			end
			if E > 0 then
				D = "OVER"
			end
			if E > 50 then
				M = Color3.new(0, 1, 0)
			end
			local x = h.fcontainer
			local X = (B.Position - K.Position).Magnitude
			if x and x.text then
				h:utext(x, string.format("%s\n%iHP", D, math.ceil(E)))
				x.text.Color = M
				x.visible = O.idToggleValue(a, "ShowHealthComparison") and X <= 150
			end
			h._updateBar(h, a, "ArmorBar", h.abar, s:FindFirstChild("Armor"))
			h._updateBar(h, a, "PostureBar", h.pbar, s:FindFirstChild("BreakMeter"))
			h._updateBar(h, a, "BloodBar", h.bbar, s:FindFirstChild("Blood"))
			h._updateBar(h, a, "TempoBar", h.tbar, s:FindFirstChild("Tempo"))
			h._updateBar(h, a, "SanityBar", h.sbar, s:FindFirstChild("Sanity"))
			local M = 9
			local B = h.rbar
			if B then
				local K = O.idToggleValue(a, "RodBar")
				B.visible = K
				if K then
					local K = 0
					for D, D in next, s:GetChildren() do
						if D.Name:find("MetalCombo", 1, true) and D:IsA("BasePart") then
							K = K + 1
						end
					end
					local D = math.clamp(K / M, 0, 1)
					h.mbs(B, false, D)
					local M = h.gb(B)
					if M then
						if K >= 5 then
							M.Color = Color3.fromRGB(220, 40, 40)
						else
							M.Color = O.idOptionValue(a, "RodBarColor") or Color3.fromRGB(150, 150, 150)
						end
					end
				end
			end
			local M = s:GetAttribute("Level") or -1
			local B = O.idOptionValue(a, "PlayerNameType")
			local K = "Unknown Player"
			if B == "Character Name" then
				K = o:GetAttribute("CharacterName")
			elseif B == "Roblox Display Name" then
				K = o.DisplayName
			elseif B == "Roblox Username" then
				K = o.Name
			end
			if O.expectToggleValue("InfoSpoofing") and O.expectToggleValue("SpoofOtherPlayers") then
				K = "LarpantirX"
			end
			h.label = K
			local B = {b:format(P.Health or -1, P.MaxHealth or -1), S:format(M)}
			local function S(b, M, K, D)
				if not O.idToggleValue(a, M) then
					return
				end
				local M = s:FindFirstChild(K)
				if not M then
					return
				end
				local K = D and M[D] or M.MaxValue
				if not K or K <= 0 then
					return
				end
				local D = math.floor((M.Value / K) * 100 + 0.5)
				B[#B + 1] = Q:format(b, D)
			end
			if O.idToggleValue(a, "ShowHealthPercent") and P.MaxHealth > 0 then
				local b = math.floor((P.Health / P.MaxHealth) * 100 + 0.5)
				B[#B + 1] = Q:format("HP", b)
			end
			S("Sanity", "ShowSanityPercent", "Sanity")
			S("Ether", "ShowEtherPercent", "Ether")
			S("Posture", "ShowPosturePercent", "BreakMeter")
			S("Tempo", "ShowTempoPercent", "Tempo")
			local S = P:GetAttribute("DangerExpiration")
			local b = S and math.ceil(S - workspace:GetServerTimeNow())
			if O.idToggleValue(a, "ShowDangerTime") and b and b >= 0 then
				B[#B + 1] = d:format(b >= 60 and os.date("%Mm %Ss", b) or os.date("%Ss", b))
			end
			C.update(h, B)
			local S = h.ncontainer and h.ncontainer.text
			if not S then
				return
			end
			local C = o:FindFirstChildOfClass("Backpack")
			if not C then
				return
			end
			if O.idToggleValue(a, "MarkSackUsers") and s:FindFirstChild("Sack") then
				S.Color = O.idOptionValue(a, "SackColor")
			end
			if O.idToggleValue(a, "MarkOathUsers") and Z(o) then
				S.Color = O.idOptionValue(a, "OathColor")
			end
			if O.idToggleValue(a, "MarkAllies") and V.isAlly(o) then
				S.Color = O.idOptionValue(a, "AlPalantirolor")
			end
			local O = h.dcontainer and h.dcontainer.text
			if O then
				O.Color = S.Color
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8})
	end)(v4412, players53, "[%s %i%%]", v4415, "[%s]", f1369, v4414, "[Power %i]", "[%i/%i]")

	function v4416:extra()
		self.abar = self:add("ArmorBar", "left", 6)
		self:cgb(self.abar, false, true, Color3.new(1, 1, 1))
		self.pbar = self:add("PostureBar", "bottom", 3)
		self:cgb(self.pbar, false, false, Color3.new(1, 1, 1))
		self.bbar = self:add("BloodBar", "bottom", 3)
		self:cgb(self.bbar, false, false, Color3.new(1, 1, 1))
		self.tbar = self:add("TempoBar", "bottom", 3)
		self:cgb(self.tbar, false, false, Color3.new(1, 1, 1))
		self.sbar = self:add("SanityBar", "bottom", 3)
		self:cgb(self.sbar, false, false, Color3.new(1, 1, 1))
		self.rbar = self:add("RodBar", "bottom", 6)
		self:cgb(self.rbar, false, false, Color3.new(0.6, 0.6, 0.6))
		self.fcontainer = self:add("Flags", "right", 16)
		local fcontainer = self.fcontainer
		local text22 = v4413.text
		local t4656 = { Size = 8 }
		fcontainer.text = text22(t4656)
	end

	function v4416.new(p1243, p1244, p1245)
		local v4422 = setmetatable(v4414.new(p1245, p1243, "Unknown Player"), v4416)
		v4422.player = p1244
		v4422.identifier = p1243
		v4422:setup()
		v4422:build()
		v4422:update()
		return v4422
	end

	return v4416
