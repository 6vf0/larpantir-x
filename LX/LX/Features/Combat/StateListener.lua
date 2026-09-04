	local t4308 = {
		lMantraActivated = nil,
		lMantraActiveTick = 0,
		lAnimTiming = nil,
		lAnimFaction = nil,
		lAnimTimestamp = nil,
		chainStacks = nil,
		lastVent = nil,
		lAnimLatency = nil,
		lLastHitAt = nil,
		lStunUntil = nil,
		lADAction = nil,
		lADAnimation = nil
	}
	local Configuration = p665("Utility/Configuration")
	local v3019 = p665("Game/InputClient")
	local v3020 = p665("Game/Latency")
	local Logger = p665("Utility/Logger")
	local Maid = p665("Utility/Maid")
	local v3022 = p665("Game/Timings/ModuleManager")
	local v3023 = p665("Utility/PalantirTracks")
	local v3024 = p665("Utility/Perf")
	local v3025 = p665("Game/Timings/SaveManager")
	local Signal = p665("Utility/Signal")
	p665("Utility/Table")
	local TaskSpawner = p665("Utility/TaskSpawner")
	local v3028 = Maid.new()
	local players23 = game:GetService("Players")
	local replicatedStorage13 = game:GetService("ReplicatedStorage")
	local runService12 = game:GetService("RunService")
	local UserInputService2 = "UserInputService"
	local GetService5 = game:GetService(UserInputService2)
	UserInputService2 = nil

	local function f884()
		if UserInputService2 then
			return UserInputService2
		end
		local effectReplicator25 = replicatedStorage13:FindFirstChild("EffectReplicator")
		if effectReplicator25 then
			UserInputService2 = p665(effectReplicator25)
		end
		return UserInputService2
	end

	local function f885(p666, p667)
		if not (v3022 and v3022.modules ~= nil) then
			return
		end
		local v3029 = v3022.modules[p667.smod]
		if not v3029 then
			return
		end
		local t4310 = {
			tmaid = Maid.new(),
			track = p666,
			entity = players23.LocalPlayer.Character
		}
		local t4311 = {}

		function t4310:action(_, p668)
			table.insert(t4311, p668)
			t4308.lAnimFaction = p668
		end

		local function f886()
			pcall(v3029, t4310, p667)

			local function f887()
				t4310.tmaid:clean()
			end

			pcall(f887)
		end

		task.spawn(f886)
	end

	local v3030 = (function(c0,c1,c2,c3,c4)
		return (function(h)
		local O = h[3]
		local S = h[0]
		local Z = h[4]
		local C = h[2]
		local s = h[1]
		return function(h)
			if Z[h] then
				return
			end
			local Z = tostring(h.Animation.AnimationId)
			local V = C.as:index(Z)
			if not V then
				return
			end
			s.lAnimTimestamp = os.clock()
			s.lAnimationValidTrack = h
			s.lAnimTiming = V
			s.lAnimLatency = S.rtt()
			if V.umoa then
				O(h, V)
			else
				s.lAnimFaction = V.actions:stack()[1]
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
	end)(v3020, t4308, v3025, f885, v3023)

	local function f888(p669)
		if shared.LarpantirX_Dying then
			return
		end
		if not p669:IsA("Animator") then
			return
		end
		local Character37 = players23.LocalPlayer.Character
		if not Character37 then
			return
		end
		if not p669:IsDescendantOf(Character37) then
			return
		end
		v3028.LocalPlayerAnimListener = Signal.new(p669.AnimationPlayed):connect(
			"StateListener_AnimationPlayed",
			v3024.wrap("StateListener.AnimationPlayed", v3030)
		)
	end

	function t4308.hblock()
		local keyBinds = replicatedStorage13:FindFirstChild("KeyBinds")
		if not keyBinds then
			return false
		end
		local t4312 = p665(keyBinds)
		if not (t4312 and t4312.Current) then
			return false
		end
		local t4313 = t4312:GetBindings()
		if not t4313 then
			t4313 = {}
		end
		local _ = next
		local Block = t4313.Block
		local v3031 = nil
		while true do
			local v3032
			v3031, v3032 = next(Block, v3031)
			if v3031 == nil then
				break
			end
			local v3033 = v3032

			local function f889()
				return Enum.KeyCode[tostring(v3033)]
			end

			local v3034, v3035
			v3035, v3034 = pcall(f889)
			if v3035 and v3034 and GetService5:IsKeyDown(v3034) then
				return true
			end
		end
		return false
	end

	function t4308.csb()
		if not t4308.lMantraActivated then
			return false
		end
		local text15 = tostring(t4308.lMantraActivated)
		if not (text15 and text15:match("Sightless Beam")) then
			return false
		end
		local v3036 = players23.LocalPlayer
		if v3036 then
			v3036 = players23.LocalPlayer.Character
		end
		if not v3036 then
			return false
		end
		local humanoidRootPart24 = v3036:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart24 then
			return false
		end
		if humanoidRootPart24:FindFirstChild("REP_SOUND_376107250") then
			return true
		end
		local _ = next
		local v3037, v3038
		v3038, v3037 = humanoidRootPart24:GetChildren()
		while true do
			local t4314
			v3037, t4314 = next(v3038, v3037)
			if v3037 == nil then
				break
			end
			if t4314:IsA("Sound") and t4314.Name == "Telekin" and t4314.IsPlaying then
				return true
			end
		end
		return false
	end

	local function f890(p670, p671, p672)
		if not p670.index then
			return false
		end
		local Timestamp3 = p670.index.Timestamp
		if not Timestamp3 then
			return false
		end
		local DebrisTime2 = p670.index.DebrisTime
		if not DebrisTime2 then
			return false
		end
		local v3039
		if p672 and p671 then
			v3039 = os.clock() - Timestamp3 <= DebrisTime2 + p671
			return v3039
		end
		local v3040 = os.clock()
		if not p671 then
			p671 = DebrisTime2
		end
		local v3041
		v3041 = v3040 - Timestamp3 <= p671
		return v3041
	end

	function t4308.astun()
		local v3042 = f884()
		if not v3042 then
			return false
		end
		local FindEffect7 = v3042:FindEffect("LightAttack")
		local FindEffect8 = v3042:FindEffect("UsingCritical")
		local FindEffect9 = v3042:FindEffect("UsingSpell")
		if FindEffect7 and f890(FindEffect7, 0.5, false) then
			return true
		end
		if FindEffect8 and f890(FindEffect8, -0.1, true) then
			return true
		end
		if FindEffect9 then
			return true
		end
		return false
	end

	t4308.cvent = (function(c0,c1,c2,c3)
		return (function(h)
		local O = h[2]
		local S = h[1]
		local Z = h[0]
		local C = h[3]
		return function()
			local h = C()
			if not h then
				return false
			end
			local C = h:FindEffect("NoBurst")
			if O.expectToggleValue("BlockVentState") then
				return false
			end
			local O = S.LocalPlayer and S.LocalPlayer.Character
			if not O then
				return false
			end
			if Z.lastVent and (os.clock() - Z.lastVent) <= 8 then
				return false
			end
			local S = O:FindFirstChild("Tempo")
			if not S then
				return false
			end
			if S.Value < 40 then
				return false
			end
			if not h:FindEffect("Equipped") then
				return false
			end
			if C then
				return false
			end
			return true
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
	end)(t4308, players23, Configuration, f884)
	t4308.cparry = (function(c0,c1)
		return (function(h)
		local O = h[0]
		local S = h[1]
		return function()
			local h = O()
			if not h then
				return false
			end
			if S.expectToggleValue("BlockParryState") then
				return false
			end
			if not h:FindEffect("Equipped") then
				return false
			end
			if h:FindEffect("ParryCool") then
				return false
			end
			return true
		end
	end)({[0]=c0,[1]=c1})
	end)(f884, Configuration)
	t4308.cfeint = (function(c0)
		return (function(h)
		local O = h[0]
		return function()
			local h = O()
			if not h then
				return false
			end
			if h:FindEffect("FeintCool") then
				return false
			end
			return true
		end
	end)({[0]=c0})
	end)(f884)
	t4308.cblock = (function(c0,c1,c2)
		return (function(h)
		local O = h[0]
		local S = h[2]
		local Z = h[1]
		return function()
			local h = O.LocalPlayer and O.LocalPlayer.Character
			if not h then
				return false
			end
			if Z.expectToggleValue("NoBlockingState") then
				return false
			end
			local O = h:FindFirstChild("BreakMeter")
			if not O then
				return false
			end
			if O.Value / O.MaxValue > 0.6 then
				return false
			end
			local h = S()
			if not h then
				return false
			end
			if h:FindEffect("ShakyBlock") then
				return false
			end
			if h:FindEffect("CancelBlock") then
				return false
			end
			return true
		end
	end)({[0]=c0,[1]=c1,[2]=c2})
	end)(players23, Configuration, f884)
	t4308.cdodge = (function(c0,c1,c2)
		return (function(h)
		local O = h[0]
		local S = h[2]
		local Z = h[1]
		return function()
			local h = S()
			if not h then
				return false
			end
			local S = h:FindEffect("NoRoll")
			local C = h:FindEffect("Stun")
			if O.expectToggleValue("BlockDodgeState") then
				return false
			end
			if S then
				return false
			end
			if C and Z(C, nil, false) then
				return false
			end
			return true
		end
	end)({[0]=c0,[1]=c1,[2]=c2})
	end)(Configuration, f890, f884)
	local v3043 = 6832944305

	function t4308.ccd()
		local v3044
		v3044 = game.PlaceId == v3043
		if v3044 then
			v3044 = workspace.DistributedGameTime < 15
		end
		return v3044
	end

	local function f891(p673)
		if not p673 then
			return "<nil>"
		end
		local index30 = p673.index
		local _ = string.format
		local text16 = tostring(p673.Class)
		local text17 = tostring(p673.ID)
		local text18 = tostring(p673.Value)
		local text19
		if index30 then
			text19 = tostring(index30.DebrisTime)
		else
			text19 = index30
		end
		if not text19 then
			text19 = "nil"
		end
		index30 = index30 and tostring(index30.Timestamp) or "nil"
		return (string.format(
			"Class=%s ID=%s Value=%s DebrisTime=%s Timestamp=%s",
			text16,
			text17,
			text18,
			text19,
			index30
		))
	end

	local setmetatable3 = setmetatable
	local t4315 = {}
	local t4316 = { __mode = "k" }
	setmetatable3 = setmetatable3(t4315, t4316)
	t4308.lLastHitByEntity = setmetatable3
	setmetatable3 = nil
	t4315 = 0
	function t4308.markIncomingSwing()
	end

	function t4308.getEffectSum(p674)
		local v3045 = f884()
		if v3045 then
			return (v3045:GetEffectSum(p674))
		end
		return nil
	end

	function t4308.recentlyHit(p675, key89)
		local v3046 = os.clock()
		local v3047
		if key89 then
			local v3048 = t4308.lLastHitByEntity[key89]
			v3047 = not (v3048 == nil)
			if v3047 then
				v3047 = v3046 - v3048 < p675
			end
			return v3047
		end
		for _, value49 in pairs(t4308.lLastHitByEntity) do
			if v3046 - value49 < p675 then
				return true
			end
		end
		return false
	end

	local v3049 = 200
	local t4317 = {
		Parry = true,
		Parried = true,
		ParryCool = true,
		ParrySuccess = true,
		AutoParry = true,
		GenerousParry = true,
		ExtraBlocking = true,
		MantraParryAbsorbCD = true,
		NoAttack = true,
		PreventRoll = true,
		CanRoll = true,
		DodgedFrame = true,
		ClientDodge = true,
		ClientAirDodge = true,
		Dodge = true,
		Dodged = true,
		HitAnim = true,
		Stun = true,
		Knocked = true,
		Knockdown = true,
		ShakyBlock = true,
		Hyperarmor = true,
		LastResortActive = true,
		DamagedBy = true
	}
	local t4318 = {}

	local function f892(p676, p677)
		if not Configuration.expectToggleValue("ParryTrace") then
			return
		end
		if not (p677 and p677.Class) then
			return
		end
		if not t4317[p677.Class] then
			return
		end
		local v3050 = #t4318
		local t4319 = { t = os.clock(), kind = p676, class = p677.Class, value = p677.Value }
		local v3051 = p677.index and p677.index.DebrisTime or nil
		t4319.debris = v3051
		t4318[v3050 + 1] = t4319
		if v3049 < #t4318 then
			table.remove(t4318, 1)
		end
	end

	function t4308.formatParryTrace()
		if #t4318 == 0 then
			return ""
		end
		local v3052 = t4318[1].t
		local t4320 = {
			(string.format(
				"=== Parry Trace (%d events, span %.3fs) ===",
				#t4318,
				t4318[#t4318].t - v3052
			))
		}
		local v3053, v3054, f893
		f893, v3054, v3053 = ipairs(t4318)
		local v3055
		while true do
			local t4321
			v3053, t4321 = f893(v3054, v3053)
			if v3053 == nil then
				break
			end
			v3055 = t4321.kind == "add" and "+" or "-"
			local v3056 = t4321.debris and string.format("D=%.2f", t4321.debris) or "D=nil"
			t4320[#t4320 + 1] = string.format(
				"[+%.3fs] %s%-22s %s  V=%s",
				t4321.t - v3052,
				v3055,
				t4321.class,
				v3056,
				tostring(t4321.value)
			)
		end
		return (table.concat(t4320, "\n"))
	end

	function t4308.copyParryTrace()
		local v3057 = t4308.formatParryTrace()
		local v3058 = #t4318
		if v3058 == 0 then
			Logger.warn("Parry trace is empty — toggle 'Parry Trace' on, trigger a scenario, then copy.")
			return 0
		end
		if setclipboard then
			setclipboard(v3057)
		end
		t4318 = {}
		Logger.warn(string.format("Parry trace copied to clipboard (%d events).", v3058))
		return v3058
	end

	function t4308.clearParryTrace()
		t4318 = {}
	end

	local function f894(p678)
		f892("add", p678)
		if Configuration.expectToggleValue("EffectLogging") then
			print(string.format("[Effect+] %s", f891(p678))) -- FIX: format result was dropped
		end
		if p678.Class == "ParrySuccess" then
			t4308.lLastParrySuccess = os.clock()
		end
		if p678.Class == "DamagedBy" then
			local Value9 = p678.Value
			if type(Value9) == "string" and Value9 ~= "" then
				setmetatable3 = Value9
				t4315 = os.clock()
			end
		end
		if (p678.Class == "Knocked" or p678.Class == "Ragdoll") and
			Configuration.expectToggleValue("AutoRagdollRecover") then
			local t4322 = players23.LocalPlayer
			if t4322 then
				t4322 = players23.LocalPlayer.Character
			end
			if t4322 then
				t4322 = t4322:FindFirstChildWhichIsA("Humanoid")
			end
			if t4322 and 0 < t4322.Health then
				v3019.feint()
			end
		end
		if p678.Class == "MantraCasted" then
			local function f895()
				local t4323 = p665("Game/QueuedBlocking")
				if not Configuration.expectToggleValue("AutoMantraFollowup") then
					return
				end
				local lAnimationValidTrack2 = t4308.lAnimationValidTrack
				if not (lAnimationValidTrack2 and lAnimationValidTrack2.IsPlaying) then
					return
				end
				local lMantraActivated2 = t4308.lMantraActivated
				if not lMantraActivated2 then
					return
				end
				local lAnimFaction2 = t4308.lAnimFaction
				if not lAnimFaction2 then
					return
				end
				if not lMantraActivated2.ToolTip:match("Press @Block@") then
					return
				end
				if Configuration.expectToggleValue("CheckIfMoveHit") and
					not p665((replicatedStorage13:WaitForChild("EffectReplicator"))):FindEffect("DamagedAnother") then
					return
				end
				t4323.invoke(t4323.BLOCK_TYPE_NORMAL, "AutoMantraFollowup", nil)
				repeat
					task.wait()
				until lAnimFaction2:when() + 0.1 - v3020.rtt() <= os.clock() - t4308.lAnimTimestamp
				t4323.stop("AutoMantraFollowup")
			end

			TaskSpawner.spawn("StateListener_AutoMantraFollowup", f895)
		end
		if p678.Class == "LightAttack" then
			p678.index.Timestamp = os.clock()
		end
		if p678.Class == "Stun" then
			p678.index.Timestamp = os.clock()
		end
		if p678.Class == "DodgeCool" then
			p678.index.Timestamp = os.clock()
		end
		if p678.Class == "ParryCool" then
			p678.index.Timestamp = os.clock()
		end
		if p678.Class == "Vented" then
			t4308.lastVent = os.clock()
		end
		if p678.Class == "PerfectStack" then
			t4308.chainStacks = 0
		end
		if p678.Class == "PerfectionCool" and t4308.chainStacks then
			t4308.chainStacks = math.min(t4308.chainStacks + 1, 20)
		end
	end

	local function f896(p679)
		f892("remove", p679)
		if p679.Class == "PerfectStack" then
			t4308.chainStacks = nil
		end
		if not Configuration.expectToggleValue("EffectLogging") then
			return
		end
		warn(string.format("[Effect-] %s", f891(p679))) -- FIX: format result was dropped
	end

	local v3059 = 0
	local v3060 = 2

	local function f897(p680)
		if not Configuration.expectToggleValue("AllEffectsSnapshot") then
			return
		end
		if not p680 then
			return
		end
		local v3061 = os.clock()
		if v3061 - v3059 < v3060 then
			return
		end
		v3059 = v3061
		local items15 = {}
		local _ = next
		local Effects3 = p680.Effects
		local v3062 = nil
		while true do
			local v3063
			v3062, v3063 = next(Effects3, v3062)
			if v3062 == nil then
				break
			end
			items15[#items15 + 1] = f891(v3063)
		end
		if #items15 == 0 then
			print(string.format("[AllEffects @ %.2f] (no active effects)", v3061))
		else
			print(string.format("[AllEffects @ %.2f] %d active:", v3061, #items15))
			for _, value50 in ipairs(items15) do
				print("  " .. value50)
			end
		end
	end

	local t4324 = {}

	local function f898(p681)
		if not Configuration.expectToggleValue("EffectChangeLogger") then
			if next(t4324) ~= nil then
				t4324 = {}
			end
			return
		end
		if not p681 then
			return
		end
		local t4325 = {}
		local _ = next
		local Effects4 = p681.Effects
		local v3064 = nil
		while true do
			local t4326
			v3064, t4326 = next(Effects4, v3064)
			if v3064 == nil then
				break
			end
			if t4326.ID then
				t4325[t4326.ID] = t4326
			end
		end
		local _ = next
		local key90 = nil
		while true do
			local v3065
			key90, v3065 = next(t4325, key90)
			if key90 == nil then
				break
			end
			if not t4324[key90] then
				warn(string.format("[Effect+] %s", f891(v3065))) -- FIX: format result was dropped
			end
		end
		local _ = next
		local v3066 = t4324
		local v3067 = nil
		while true do
			local v3068
			v3067, v3068 = next(v3066, v3067)
			if v3067 == nil then
				break
			end
			if not t4325[v3067] then
				warn(string.format("[Effect-] %s", f891(v3068))) -- FIX: format result was dropped
			end
		end
		t4324 = t4325
	end

	function t4308.init()
		local live9 = workspace:WaitForChild("Live")
		local t4327 = p665((replicatedStorage13:WaitForChild("EffectReplicator")))
		UserInputService2 = t4327
		local v3069 = Signal.new(t4327.EffectAdded)
		local v3070 = Signal.new(t4327.EffectRemoved)
		local mark3 = v3028.mark
		mark3(v3028, v3069:connect( -- FIX: self and argument were dropped
			"StateListener_EffectReplicated",
			v3024.wrap("StateListener.EffectAdded", f894)
		))
		local mark4 = v3028.mark
		mark4(v3028, v3070:connect( -- FIX: self and argument were dropped
			"StateListener_EffectRemoved",
			v3024.wrap("StateListener.EffectRemoved", f896)
		))
		v3028:mark(live9.DescendantAdded:Connect(f888))

		local function f899()
			if shared.LarpantirX_Dying then
				return
			end
			f897(t4327)
			f898(t4327)
		end

		local v3071 = v3028
		local Connect7 = runService12.Heartbeat:Connect(f899)

		local function f900()
			Connect7:Disconnect()
		end

		v3071:mark(f900)
		local _ = next
		local v3072, v3073
		v3073, v3072 = live9:QueryDescendants("Animator")
		while true do
			local v3074
			v3072, v3074 = next(v3073, v3072)
			if v3072 == nil then
				break
			end
			f888(v3074)
		end
		Logger.warn("StateListener initialized.")
	end

	function t4308.detach()
		v3028:clean()
	end

	return t4308
