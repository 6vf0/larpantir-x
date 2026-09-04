	local t4790 = {}
	local v4798 = p1418("Utility/Configuration")
	local v4799 = p1418("Utility/Logger")
	local t4791 = p1418("Utility/Maid")
	local v4800 = p1418("Utility/PalantirTracks")
	local v4801 = p1418("Utility/Signal")
	p1418("Features/Combat/StateListener")
	local v4802 = p1418("Utility/TaskSpawner")
	local players59 = game:GetService("Players")
	local replicatedStorage22 = game:GetService("ReplicatedStorage")
	local runService19 = game:GetService("RunService")
	local LocalPlayer47 = players59.LocalPlayer
	local v4803 = t4791.new()
	local v4804 = false
	local v4805 = 0
	local v4806 = os.clock()

	local function f1486()
		local effectReplicator32 = replicatedStorage22:FindFirstChild("EffectReplicator")
		if not effectReplicator32 then
			return nil
		end
		local v4807, v4808
		v4808, v4807 = pcall(p1418, effectReplicator32)
		v4808 = v4808 and v4807 or nil
		return v4808
	end

	local function f1487(...)
		local backpack10 = LocalPlayer47
		if backpack10 then
			backpack10 = LocalPlayer47:FindFirstChild("Backpack")
		end
		if not backpack10 then
			return nil
		end
		local items27 = v4798.expectOptionValue("BackstabMovestackMantras")
		if type(items27) ~= "table" then
			return nil
		end
		local v4809 = false
		local t4792 = {}
		for v4810, value81 in pairs(items27) do
			t4792[v4810] = value81
			if value81 then
				v4809 = true
			end
		end
		if not v4809 then
			return nil
		end
		local t4793 = f1486()
		if t4793 and t4793.GetEffects then
			for _, value82 in pairs(t4793:GetEffects()) do
				if type(value82) == "table" then
					local v4811 = value82.Class
					if not v4811 then
						v4811 = value82.index
						if v4811 then
							v4811 = value82.index.Class
						end
					end
					local v4812 = value82.Value
					if not v4812 then
						v4812 = value82.index
						if v4812 then
							v4812 = value82.index.Value
						end
					end
					if v4811 == "ToolLockCD" and v4812 then
						local FindFirstChild11 = backpack10:FindFirstChild(tostring(v4812))
						if FindFirstChild11 and FindFirstChild11:GetAttribute("DefaultName") then
							t4792[FindFirstChild11:GetAttribute("DefaultName")] = nil
						end
					end
				end
			end
		end
		local v4813 = next(t4792)
		if not v4813 then
			return nil
		end
		for _, value83 in pairs(backpack10:GetChildren()) do
			if value83:IsA("Tool") and value83:GetAttribute("DefaultName") == v4813 then
				return value83
			end
		end
		return nil
	end

	local function f1488()
		if not v4798.expectToggleValue("BackstabMovestack") then
			return false
		end
		local v4814 = f1487()
		if not v4814 then
			return false
		end
		local v4815 = LocalPlayer47
		if v4815 then
			v4815 = LocalPlayer47.Character
		end
		if v4815 then
			v4815 = v4815:FindFirstChild("CharacterHandler")
		end
		if v4815 then
			v4815 = v4815:FindFirstChild("Requests")
		end
		if v4815 then
			v4815 = v4815:FindFirstChild("ActivateMantra")
		end
		if not v4815 then
			return false
		end
		v4815:FireServer(v4814)
		return true
	end

	local function f1489()
		local v4816 = f1486()
		if v4816 then
			return (v4816:HasAny("Action", "MobileAction", "UsingAbility", "LightAttack"))
		end
		return false
	end

	local function f1490()
		local v4817 = v4798.expectOptionValue("BackstabMovestackDelay")
		if not v4817 then
			v4817 = 0.05
		end
		return (math.max(v4817, 0))
	end

	local function f1491(p1419)
		local function f1492()
			return (f1490())
		end

		local function f1493()
			v4804 = false
			f1488()
		end

		v4802.delay(p1419, f1492, f1493)
	end

	local v4818 = "rbxassetid://139745984749680"
	local v4819 = "139745984749680"

	local function f1494(p1420)
		if not (p1420 and p1420.Animation) then
			return false
		end
		local text28 = tostring(p1420.Animation.AnimationId)
		if text28 == v4818 then
			return true
		end
		local v4820
		v4820 = text28:match("%d+") == v4819
		return v4820
	end

	local v4821 = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10)
		return (function(h)
		local O = h[4]
		local S = h[8]
		local Z = h[2]
		local C = h[5]
		local s = h[3]
		local V = h[0]
		local b = h[9]
		local Q = h[1]
		local d = h[7]
		local M = h[10]
		local B = h[6]
		return function(h)
			if b[h] then
				return
			end
			if not O.expectToggleValue("BackstabMovestack") then
				return
			end
			if not C(h) then
				return
			end
			if os.clock() - v4805 <= 0.15 then
				return
			end
			B.warn("[MantraTricks] Backstab trigger anim detected \226\128\148 attempting activation.")
			v4804 = true
			v4805 = os.clock()
			if not d() and Q() then
				v4804 = false
				return
			end
			M.spawn("MantraTricks_BackstabImmediateRetry", function()
				local h = os.clock()
				while os.clock() - h <= 0.35 do
					if not v4804 then
						return
					end
					if not O.expectToggleValue("BackstabMovestack") then
						return
					end
					if not d() and Q() then
						v4804 = false
						return
					end
					S.RenderStepped:Wait()
				end
				s("MantraTricks_BackstabFromAnimation")
			end)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8,[9]=c9,[10]=c10})
	end)(v4804, f1488, v4805, f1491, v4798, f1494, v4799, f1489, runService19, v4800, v4802)

	local function f1495(p1421)
		if not p1421 then
			return
		end
		local FindFirstChildWhichIsA12 = p1421:FindFirstChildWhichIsA("Animator", true)
		if not FindFirstChildWhichIsA12 then
			v4799.warn(
				"[MantraTricks] bindBackstabAnimationListener — no Animator found on character (%s).",
				tostring(p1421)
			)
			return
		end
		v4803.MantraTricks_BackstabAnimationPlayed = v4801.new(FindFirstChildWhichIsA12.AnimationPlayed):connect("MantraTricks_BackstabAnimationPlayed", v4821)
		local warn13 = v4799.warn
		warn13("%s", tostring(FindFirstChildWhichIsA12:GetFullName())) -- FIX: format string was dropped
	end

	local function f1496(p1422)
		if not p1422 then
			return
		end
		f1495(p1422)

		local function f1497(descendant) -- FIX: parameter name was lost
			if not (descendant and descendant:IsA("Animator")) then
				return
			end
			f1495(p1422)
		end

		v4803.MantraTricks_BackstabCharacterDescendantAdded = v4801.new(p1422.DescendantAdded):connect(
			"MantraTricks_BackstabCharacterDescendantAdded",
			f1497
		)
	end

	local function f1498(p1423)
		if not v4798.expectToggleValue("BackstabMovestack") then
			return
		end
		if p1423.Class == "backstabDebounce" then
			v4804 = true

			local function f1499()
				v4804 = false
			end

			task.delay(3, f1499)
		end
	end

	local function f1500(p1424)
		if not v4798.expectToggleValue("BackstabMovestack") then
			return
		end
		if os.clock() - v4805 <= 1 then
			return
		end
		if not (p1424.Class == "Action" and v4804) then
			return
		end
		f1491("MantraTricks_BackstabMovestack")
	end

	local v4822 = (function(c0,c1,c2,c3)
		return (function(h)
		local O = h[3]
		local S = h[2]
		local Z = h[0]
		local C = h[1]
		return function()
			if not Z.expectToggleValue("AutoAirCounter") then
				return
			end
			if os.clock() - v4806 < 0.1 then
				return
			end
			v4806 = os.clock()
			local h = S and S.Character
			if not h then
				return
			end
			local O = h:FindFirstChild("CharacterHandler")
			local S = O and O:FindFirstChild("Requests")
			local O = S and S:FindFirstChild("AntiAir")
			if not O then
				return
			end
			local S = h:FindFirstChild("HumanoidRootPart")
			if not S then
				return
			end
			if not Z.expectToggleValue("AutoAirCounterOnGround") then
				local s = false
				local V = h:FindFirstChild("ControllerManager")
				if V then
					local b = V:FindFirstChild("GroundSensor")
					if b and b.SensedPart then
						s = true
					end
				end
				if not s then
					local V = h:FindFirstChildWhichIsA("Humanoid")
					if V and V.FloorMaterial ~= Enum.Material.Air then
						s = true
					end
				end
				if not s then
					local V = RaycastParams.new()
					V.FilterType = Enum.RaycastFilterType.Exclude
					V.FilterDescendantsInstances = {workspace:FindFirstChild("Live"), workspace:FindFirstChild("NPCs"), workspace:FindFirstChild("Thrown")}
					local b = workspace:Raycast(S.Position, Vector3.new(0, -4, 0), V)
					if b and b.Instance then
						s = true
					end
				end
				if s then
					return
				end
			end
			local s = workspace:FindFirstChild("Live")
			if not s then
				return
			end
			local V = Z.expectOptionValue("AutoAirCounterRange") or 60
			local b = Z.expectToggleValue("AutoAirCounterAllyCheck")
			for Z, Z in next, s:GetChildren() do
				if Z == h then
					continue
				end
				if Z.Name:sub(1, 1) == "." then
					continue
				end
				local h = Z:FindFirstChild("HumanoidRootPart")
				if not h then
					continue
				end
				if (h.Position - S.Position).Magnitude > V then
					continue
				end
				if b then
					local h = C:GetPlayerFromCharacter(Z)
					if h then
						local h = Z:GetAttribute("PVPEnabled")
						if h == false then
							continue
						end
					end
				end
				O:FireServer(Z)
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
	end)(v4798, players59, LocalPlayer47, v4806)

	function t4790.init()
		v4799.warn("[MantraTricks] init starting…")
		v4803:mark(v4801.new(runService19.PostSimulation):connect("MantraTricks_UpdateAutoAirCounter", v4822))
		v4799.warn("[MantraTricks] wired postSimulation → updateAutoAirCounter.")
		if LocalPlayer47 then
			v4803:mark(v4801.new(LocalPlayer47.CharacterAdded):connect("MantraTricks_BackstabCharacterAdded", f1496))
			f1496(LocalPlayer47.Character)
		end
		local effectReplicator33 = replicatedStorage22:FindFirstChild("EffectReplicator")
		if effectReplicator33 then
			local t4794, v4823
			v4823, t4794 = pcall(p1418, effectReplicator33)
			if v4823 and t4794 then
				local v4824 = v4801.new(t4794.EffectAdded)
				local v4825 = v4801.new(t4794.EffectRemoved)
				v4803:mark(v4824:connect("MantraTricks_BackstabEffectAdded", f1498))
				v4803:mark(v4825:connect("MantraTricks_BackstabEffectRemoved", f1500))
				v4799.warn("[MantraTricks] wired EffectAdded + EffectRemoved for backstab.")
			else
				v4799.warn("[MantraTricks] require(EffectReplicator) failed — backstab effect triggers won't fire.")
			end
		else
			v4799.warn("[MantraTricks] EffectReplicator not found in ReplicatedStorage — backstab effect triggers won't fire.")
		end
		v4799.warn("[MantraTricks] init complete.")
	end

	function t4790.detach()
		v4803:clean()
		v4804 = false
		v4799.warn("MantraTricks detached.")
	end

	return t4790
