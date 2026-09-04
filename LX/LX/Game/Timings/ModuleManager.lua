	local t4332 = {}

	function t4332.AirForce()
		local Action = getfenv().Action
		local Mantra = getfenv().Mantra

		local function f904(self, timing)
			local data = Mantra.data(self.entity, "Mantra:BlastWind{{Air Force}}")
			local perfect = data.perfect
			local crystal = data.crystal
			local size = data.stratus * 1.5 + data.cloud * 1
			local action = Action.new()
			action._when = 0
			action._type = v193
			action.hitbox = Vector3.new(
				20 + size,
				20 + size,
				50 + (perfect * 8 + crystal * 6)
			)
			action.name = "Dynamic Air Force Timing"
			timing.ffh = true
			self:action(timing, action)
		end

		return f904
	end

	function t4332.ArcBeam()
		local PartTiming = getfenv().PartTiming
		local Action2 = getfenv().Action
		local ProjectileTracker2 = getfenv().ProjectileTracker
		local Defense = getfenv().Defense
		local Latency = getfenv().Latency

		local function f905(p687, p688)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f906(p689)
				local Parent4
				Parent4 = p689.Name == "Spread"
				if not Parent4 then
					Parent4 = p689.Name == "Projectile"
				end
				if not Parent4 then
					Parent4 = p689.Parent
					if Parent4 then
						Parent4 = p689.Parent.Name == "Beam"
					end
				end
				return Parent4
			end

			local v3104 = ProjectileTracker2.new(f906)
			task.wait(math.max(0, 0.5 - Latency.rtt()))
			if p687:distance(p687.entity) <= 20 then
				local v3105 = Action2.new()
				v3105._type = v193
				v3105._when = 100
				v3105.name = "Arc Beam Close Timing"
				v3105.ihbc = true
				v3105.fhb = true
				return (p687:action(p688, v3105))
			end
			local v3106 = Action2.new()
			v3106._when = 0
			v3106._type = v193
			v3106.name = "Arc Beam Part"
			local t4334 = PartTiming.new()
			t4334.uhc = true
			t4334.duih = true
			t4334.fhb = true
			t4334.name = "ArcBeamProjectile"
			t4334.hitbox = Vector3.new(20, 25, 40)
			t4334.actions:push(v3106)
			t4334.cbm = true
			Defense.cdpo(v3104:wait(), t4334)
		end

		return f905
	end

	function t4332.ArrowModel()
		local PartTiming2 = getfenv().PartTiming
		local Action3 = getfenv().Action
		local ProjectileTracker3 = getfenv().ProjectileTracker
		local Defense2 = getfenv().Defense
		local Latency2 = getfenv().Latency

		local function f907(p690, p691)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f908(p692)
				local v3107
				v3107 = p692.Name == "ArrowModel_" .. p690.entity.Name
				return v3107
			end

			local v3108 = ProjectileTracker3.new(f908)
			task.wait(1 - Latency2.rtt())
			if p690:distance(p690.entity) <= 25 then
				local v3109 = Action3.new()
				v3109._type = v193
				v3109._when = 0
				v3109.name = "Arrow Close Timing"
				v3109.ihbc = true
				return (p690:action(p691, v3109))
			end
			local v3110 = Action3.new()
			v3110._when = 0
			v3110._type = v193
			v3110.name = "Arrow Part"
			local t4335 = PartTiming2.new()
			t4335.uhc = true
			t4335.duih = true
			t4335.name = "ArrowProjectile"
			t4335.hitbox = Vector3.new(50, 50, 100)
			t4335.actions:push(v3110)
			t4335.cbm = true
			Defense2.cdpo(v3108:wait(), t4335)
		end

		return f907
	end

	function t4332.Ascension()
		local Action4 = getfenv().Action

		local function f909(self, timing)
			local distance = self:distance(self.entity)
			local action = Action4.new()
			action._when = math.min(1020 + distance * 10)
			action._type = "Forced Full Dodge"
			action.hitbox = Vector3.new(30, 60, 50)
			action.name = string.format("(%.2f) Dynamic Ascension Timing", distance)
			return (self:action(timing, action))
		end

		return f909
	end

	function t4332.BellCrit()
		local Action5 = getfenv().Action
		local ProjectileTracker4 = getfenv().ProjectileTracker

		local function f910(p695, p696)
			local function f911(p697)
				local v3112 = p697:IsA("MeshPart")
				if v3112 then
					v3112 = p697.Name:match("bigbell")
				end
				return v3112
			end

			local wait4 = ProjectileTracker4.new(f911):wait()
			if not (wait4 and wait4.Parent) then
				return
			end
			local humanoidRootPart25 = p695.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart25 then
				return
			end
			repeat
				task.wait()
			until not (wait4.Parent and
				not (wait4.Position.Y - humanoidRootPart25.Position.Y < 5 and
					(wait4.Position - humanoidRootPart25.Position).Magnitude <= 20))
			if not wait4.Parent then
				return
			end
			local v3113 = Action5.new()
			v3113._when = 400
			v3113._type = "Forced Full Dodge"
			v3113.hitbox = Vector3.new(40, 40, 40)
			v3113.name = "Bell Crit bigbell"
			v3113.ihbc = true
			return (p695:action(p696, v3113))
		end

		return f910
	end

	function t4332.BigBell()
		local Action6 = getfenv().Action
		local Finder = getfenv().Finder

		local function f912(p698, p699)
			if Finder.entity("knell") then
				return
			end
			p699.duih = true
			p699.fhb = false
			p699.hso = 0
			p699.hitbox = Vector3.new(20, 20, 20)
			local v3114 = Action6.new()
			v3114._when = 500
			v3114._type = "Dodge"
			v3114.hitbox = Vector3.new(20, 20, 20)
			v3114.name = "Dynamic Big Bell Timing"
			return (p698:action(p699, v3114))
		end

		return f912
	end

	function t4332.BlindingDawn()
		local Waiter = getfenv().Waiter
		local RepeatInfo = getfenv().RepeatInfo
		local Latency3 = getfenv().Latency

		local function f913(self, timing)
			local humanoid = self.entity:FindFirstChild("Humanoid")
			if not humanoid then
				return
			end
			local animator = humanoid:FindFirstChild("Animator")
			if not animator then
				return
			end
			timing.fhb = false
			timing.duih = true
			timing.rpue = true
			timing._rsd = 500
			timing._rpd = 150
			timing.hitbox = Vector3.new(60, 20, 60)
			local track = Waiter.fet("rbxassetid://10622235550", animator)
			local info = RepeatInfo.new(timing, Latency3.rdelay(), self:uid(10))
			info.track = track
			self:srpue(self.entity, timing, info)
		end

		return f913
	end

	function t4332.Blitz()
		local Action7 = getfenv().Action

		local function f914(self, timing)
			local distance = self:distance(self.entity)
			local action = Action7.new()
			action._when = math.min(0 + distance * 7.5)
			action._type = v193
			action.name = string.format("(%.2f) Dynamic Tempest Blitz Timing", distance)
			return (self:action(timing, action))
		end

		return f914
	end

	function t4332.BloodCross()
		local PartTiming3 = getfenv().PartTiming
		local Action8 = getfenv().Action
		local ProjectileTracker5 = getfenv().ProjectileTracker
		local Defense3 = getfenv().Defense

		local function f915(p704, _)
			local function f916(p705)
				local v3118
				v3118 = p705.Name == "BloodCross_" .. p704.entity.Name
				return v3118
			end

			local v3119 = ProjectileTracker5.new(f916)
			local v3120 = Action8.new()
			v3120._when = 0
			v3120._type = v193
			v3120.name = "Blood Cross Part"
			local t4336 = PartTiming3.new()
			t4336.uhc = true
			t4336.duih = true
			t4336.fhb = true
			t4336.name = "BloodCrossProjectile"
			t4336.hitbox = Vector3.new(20, 35, 15)
			t4336.actions:push(v3120)
			t4336.cbm = true
			Defense3.cdpo(v3119:wait(), t4336)
		end

		return f915
	end

	function t4332.BoltcrusherRunning()
		local Action9 = getfenv().Action

		local function f917(self, timing)
			timing.ffh = true
			self:distance(self.entity)
			local action = Action9.new()
			action._when = 700
			action._type = v193
			action.hitbox = Vector3.new(20, 16, 16)
			action.name = "Boltcrusher Running Timing"
			return (self:action(timing, action))
		end

		return f917
	end

	function t4332.BoneBoyBoneFloor()
		local Action10 = getfenv().Action

		local function f918(self, timing)
			local distance = self:distance(self.entity)
			local action = Action10.new()
			action._when = math.min(800 + distance * 6.5, 3000)
			action._type = "Jump"
			action.hitbox = Vector3.new(35, 35, 120)
			action.name = string.format("(%.2f) Dynamic Bonekeeper Bone Floor Timing", distance)
			return (self:action(timing, action))
		end

		return f918
	end

	function t4332.BoneBoyLeap()
		local Action11 = getfenv().Action

		local function f919(self, timing)
			local action = Action11.new()
			action._when = 150
			action._type = "Teleport Up"
			action.hitbox = Vector3.new(50, 50, 50)
			action.name = "Bonekeeper Leap"
			timing.aatk = true
			return (self:action(timing, action))
		end

		return f919
	end

	function t4332.BoneBoyThrowBone()
		local PartTiming4 = getfenv().PartTiming
		local Action12 = getfenv().Action
		local ProjectileTracker6 = getfenv().ProjectileTracker
		local Defense4 = getfenv().Defense
		local Latency4 = getfenv().Latency

		local function f920(p712, p713)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f921(p714)
				local v3124
				v3124 = p714.Name == "BoneSpear"
				return v3124
			end

			local v3125 = ProjectileTracker6.new(f921)
			task.wait(2.7 - Latency4.rtt())
			if p712:distance(p712.entity) <= 25 then
				local v3126 = Action12.new()
				v3126._type = v193
				v3126._when = 0
				v3126.name = "Bone Throw Close Timing"
				v3126.ihbc = true
				return (p712:action(p713, v3126))
			end
			local v3127 = Action12.new()
			v3127._when = 0
			v3127._type = v193
			v3127.name = "Bone Throw Part"
			local t4337 = PartTiming4.new()
			t4337.uhc = true
			t4337.duih = true
			t4337.name = "BoneThrowProjectile"
			t4337.hitbox = Vector3.new(50, 50, 50)
			t4337.actions:push(v3127)
			t4337.cbm = true
			Defense4.cdpo(v3125:wait(), t4337)
		end

		return f920
	end

	function t4332.BrutePunch()
		local Action13 = getfenv().Action

		local function f922(self, timing)
			repeat
				task.wait()
			until 0.41 <= self.track.TimePosition
			local action = Action13.new()
			action._when = 0
			action._type = v193
			action.hitbox = Vector3.new(15, 25, 28)
			action.name = string.format("(%.2f) Dynamic Brute Punch Timing", self.track.Speed)
			self:action(timing, action)
		end

		return f922
	end

	function t4332.BurningServants()
		local Action14 = getfenv().Action
		local Mantra2 = getfenv().Mantra
		local _ = getfenv().Signal
		game:GetService("Players")

		local function f923(self, timing)
			if not self.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			local player = game:GetService("Players"):GetPlayerFromCharacter(self.entity)
			if player then
				player = player:FindFirstChild("Backpack")
			end
			if player and player:FindFirstChild("Mantra:SquadFire{{Burning Servants}}") then
				local t4338 = Mantra2.data(self.entity, "Mantra:SquadFire{{Burning Servants}}")
				local v3130 = t4338.stratus * 2 + t4338.cloud * 1
				local v3131 = Action14.new()
				v3131._when = 500
				v3131._type = v193
				v3131.hitbox = Vector3.new(30 + v3130, 25, 30 + v3130)
				v3131.name = "(1) Burning Servants Timing"
				self:action(timing, v3131)
				local v3132 = Action14.new()
				v3132._when = 2300
				v3132._type = v193
				v3132.hitbox = Vector3.new(30 + v3130, 25, 30 + v3130)
				v3132.name = "(2) Burning Servants Timing 2"
				return (self:action(timing, v3132))
			end
			local t4339 = Mantra2.data(self.entity, "Mantra:SquadIce{{Frozen Servants}}")
			local v3133 = t4339.stratus * 2 + t4339.cloud * 1
			local v3134 = Action14.new()
			v3134._when = 750
			v3134._type = v193
			v3134.hitbox = Vector3.new(20 + v3133, 25, 20 + v3133)
			v3134.name = "(1) Frozen Servants Timing"
			self:action(timing, v3134)
			local v3135 = Action14.new()
			v3135._when = 1050
			v3135._type = v193
			v3135.hitbox = Vector3.new(20 + v3133, 25, 20 + v3133)
			v3135.name = "(2) Frozen Servants Timing 2"
			return (self:action(timing, v3135))
		end

		return f923
	end

	function t4332.ChainPull()
		local Action15 = getfenv().Action
		local Mantra3 = getfenv().Mantra

		local function f924(self, timing)
			local distance = self:distance(self.entity)
			local data = Mantra3.data(self.entity, "Mantra:StreamMetal{{Chain Pull}}")
			local perfect2 = data.perfect
			local crystal2 = data.crystal
			local action = Action15.new()
			action._when = math.min(350 + distance * 10)
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 40 + (perfect2 * 4 + crystal2 * 3))
			action.name = string.format("(%.2f) Dynamic Chain Pull Timing", distance)
			return (self:action(timing, action))
		end

		return f924
	end

	function t4332.ChaserSlam()
		local Action16 = getfenv().Action

		local function f925(self, timing)
			repeat
				task.wait()
			until 0.92 <= self.track.TimePosition
			local action = Action16.new()
			action._when = 0
			action._type = v193
			action.hitbox = Vector3.new(70, 70, 70)
			action.name = string.format("(%.2f) Dynamic Chaser Slam Timing", self.track.Speed)
			self:action(timing, action)
		end

		return f925
	end

	function t4332.ChorusCrit()
		local Action17 = getfenv().Action

		local function f926(self, timing) -- FIX: parameters were lost (cf. f925 at L70681)
			local distance = self:distance(self.entity)
			if self.entity.Name:match("ratking") then
				self.fhb = false
				local v3139 = Action17.new()
				v3139._when = 350
				v3139._type = v193
				v3139.hitbox = Vector3.new(30, 30, 40)
				v3139.name = string.format("(%.2f) Rat King Chorus Timing", distance)
				_G.RatKingChorusTime = os.clock()
				return (self:action(timing, v3139))
			end
			local v3140 = Action17.new()
			v3140._when = 550
			v3140._type = v193
			v3140.hitbox = Vector3.new(16, 15, 15)
			v3140.name = string.format("(%.2f) Chorus Crit (1)", distance)
			self:action(timing, v3140)
			local v3141 = Action17.new()
			v3141._when = 1250
			v3141._type = v193
			v3141.hitbox = Vector3.new(20, 15, 17)
			v3141.name = string.format("(%.2f) Chorus Crit (2)", distance)
			self:action(timing, v3141)
		end

		return f926
	end

	function t4332.CloseShave()
		local Action18 = getfenv().Action
		local Timing = getfenv().Timing

		local function f927(self, timing)
			local distance = self:distance(self.entity)
			local v3142 = Timing.new()
			v3142.hitbox = Vector3.new(20, 60, 20)
			local v3143 = 700 + distance * 2
			local v3144 = Action18.new()
			v3144._when = v3143
			v3144._type = v193
			v3144.hitbox = Vector3.new(20, 60, 20)
			v3144.name = string.format(
				"(%.2f studs, %dms) Close Shave Scout Parry",
				distance,
				v3143
			)
			self:action(v3142, v3144)
			task.wait(0.65)
			timing.duih = true
			timing.hitbox = Vector3.new(50, 90, 50)
			local v3145 = math.clamp(750 - distance * 10, 0, 300)
			local v3146 = Action18.new()
			v3146._when = v3145
			v3146._type = v193
			v3146.hitbox = Vector3.new(50, 90, 50)
			v3146.name = string.format(
				"(%.2f studs, %dms) Close Shave Main (duih)",
				distance,
				v3145
			)
			return (self:action(timing, v3146))
		end

		return f927
	end

	function t4332.CrescentCrit()
		local Action19 = getfenv().Action
		local Timing2 = getfenv().Timing

		local function f928(self, timing)
			local dist = self:distance(self.entity)
			local v3147 = Timing2.new()
			v3147.fhb = false
			v3147.hitbox = Vector3.new(18, 18, 18)
			local v3148 = timing.name
			if not v3148 then
				v3148 = "CrescentCrit"
			end
			v3147.name = v3148 .. "_Scout"
			local v3149 = Action19.new()
			v3149._when = 500
			v3149._type = v193
			v3149.hitbox = Vector3.new(18, 18, 18)
			v3149.svrv = true
			v3149.name = string.format("(%.2f) Crescent Crit Scout Parry", dist)
			self:action(v3147, v3149)
			task.wait(0.45)
			timing.fhb = true
			timing.duih = true
			timing.hitbox = Vector3.new(25, 25, 25)
			local v3150 = Action19.new()
			v3150._when = 300
			v3150._type = v193
			v3150.hitbox = Vector3.new(25, 25, 25)
			v3150.svrv = true
			v3150.name = string.format("(%.2f) Crescent Crit Main (duih)", dist)
			return (self:action(timing, v3150))
		end

		return f928
	end

	function t4332.CrimsonRain()
		local Action20 = getfenv().Action
		local PartTiming5 = getfenv().PartTiming
		local ProjectileListener = getfenv().ProjectileListener
		local Defense5 = getfenv().Defense
		local Latency5 = getfenv().Latency
		local v3151 = ProjectileListener.new("CrimsonRain")

		local function f929(p727, p728)
			local distance7 = p727:distance(p727.entity)
			local v3152 = Action20.new()
			v3152._when = math.min(450 + distance7 * 7.5)
			v3152._type = v193
			v3152.hitbox = Vector3.new(20, 20, 20)
			v3152.name = string.format("(%.2f) Dynamic Crimson Rain Timing", distance7)
			p727:action(p728, v3152)

			local function f930(p729)
				if not p729.Name:match("BloodDagger") then
					return
				end
				local v3153 = 0.01 - Latency5.rtt()
				if 0 < v3153 then
					task.wait(v3153)
				end
				local v3154 = Action20.new()
				v3154._when = 0
				v3154._type = v193
				v3154.name = "Crimson Rain Dagger"
				local t4341 = PartTiming5.new()
				t4341.uhc = true
				t4341.duih = true
				t4341.fhb = true
				t4341.name = "CrimsonRainProjectile"
				t4341.hitbox = Vector3.new(12, 12, 30)
				t4341.actions:push(v3154)
				t4341.cbm = true
				Defense5.cdpo(p729, t4341)
			end

			v3151:connect(f930)
		end

		return f929
	end

	function t4332.CrimsonRainRecall()
		local ProjectileListener2 = getfenv().ProjectileListener
		local PartTiming6 = getfenv().PartTiming
		local Action21 = getfenv().Action
		local Defense6 = getfenv().Defense
		local Latency6 = getfenv().Latency
		local v3155 = ProjectileListener2.new("CrimsonRain")

		local function f931()
			local function f932(p730)
				if not p730.Name:match("BloodDagger") then
					return
				end
				local v3156 = 0.01 - Latency6.rtt()
				if 0 < v3156 then
					task.wait(v3156)
				end
				local v3157 = Action21.new()
				v3157._when = 0
				v3157._type = v193
				v3157.name = "Crimson Rain Dagger"
				local t4342 = PartTiming6.new()
				t4342.uhc = true
				t4342.duih = true
				t4342.fhb = true
				t4342.name = "CrimsonRainProjectile"
				t4342.hitbox = Vector3.new(12, 12, 30)
				t4342.actions:push(v3157)
				t4342.cbm = true
				Defense6.cdpo(p730, t4342)
			end

			v3155:connect(f932)
		end

		return f931
	end

	function t4332.CroccoGroundLeave()
		local Action22 = getfenv().Action

		local function f933(self, timing)
			local action = Action22.new()
			action._when = 0
			action._type = "Dodge"
			action.hitbox = Vector3.new(30, 30, 30)
			action.name = "Dynamic Crocco Timing"
			if self.entity.Name:match("king") then
				action.hitbox = action.hitbox * 2
			end
			return (self:action(timing, action))
		end

		return f933
	end

	function t4332.CroccoSwipes()
		local Action23 = getfenv().Action

		local function f934(self, timing)
			for index31 = 0, 1 do
				local action = Action23.new()
				action._when = 400
				action._type = v193
				action.hitbox = Vector3.new(25, 25, 30)
				action.name = "Dynamic Crocco Timing"
				if index31 == 1 then
					action._when = 1100
				end
				if self.entity.Name:match("king") then
					action.hitbox = action.hitbox * 2
				end
				self:action(timing, action)
			end
		end

		return f934
	end

	function t4332.CroccoTailWhip()
		local Action24 = getfenv().Action

		local function f935(self, timing)
			local action = Action24.new()
			action._when = 700
			action._type = v193
			action.hitbox = Vector3.new(25, 25, 30)
			action.name = "Dynamic Crocco Timing"
			if self.entity.Name:match("king") then
				action.hitbox = action.hitbox * 2
			end
			return (self:action(timing, action))
		end

		return f935
	end

	function t4332.CroccoTripleBite()
		local Action25 = getfenv().Action

		local function f936(self, timing)
			local t4346 = { 400, 1000, 1400 }
			for index32 = 1, 3 do
				local action = Action25.new()
				local v3158 = t4346[index32]
				if not v3158 then
					v3158 = 0
				end
				action._when = v3158
				action._type = v193
				action.hitbox = Vector3.new(25, 25, 30)
				action.name = "Dynamic Crocco Timing"
				if self.entity.Name:match("king") then
					action.hitbox = action.hitbox * 2
				end
				self:action(timing, action)
			end
		end

		return f936
	end

	function t4332.Crucifixion()
		local PartTiming7 = getfenv().PartTiming
		local Action26 = getfenv().Action
		local ProjectileTracker7 = getfenv().ProjectileTracker
		local Defense7 = getfenv().Defense
		local Latency7 = getfenv().Latency

		local function f937(p739, p740)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f938(p741)
				local v3159
				v3159 = p741.Name == "BloodCross"
				return v3159
			end

			local v3160 = ProjectileTracker7.new(f938)
			task.wait(0.2 - Latency7.rtt())
			if p739:distance(p739.entity) <= 15 then
				local v3161 = Action26.new()
				v3161._type = v193
				v3161._when = 0
				v3161.name = "Crucifixion Close Timing"
				v3161.fhb = false
				v3161.ihbc = true
				return (p739:action(p740, v3161))
			end
			local v3162 = Action26.new()
			v3162._when = 0
			v3162._type = v193
			v3162.name = "Crucifixion Part"
			local t4348 = PartTiming7.new()
			t4348.uhc = true
			t4348.duih = true
			t4348.fhb = true
			t4348.name = "CrucifixionProjectile"
			t4348.hitbox = Vector3.new(35, 35, 20)
			t4348.actions:push(v3162)
			t4348.cbm = true
			Defense7.cdpo(v3160:wait(), t4348)
		end

		return f937
	end

	function t4332.CryptRunCrit()
		local Action27 = getfenv().Action

		local function f939(p742, p743)
			local t4349 = { 350, 500, 850 }
			local t4350 = {
				Vector3.new(18, 18, 18),
				Vector3.new(15, 15, 15),
				(Vector3.new(20, 20, 20))
			}
			local v3163 = 0
			local t4351 = { v193, v193, "Dodge" }
			local v3164
			while true do
				v3163 = v3163 + 1
				if not (v3163 <= 3) then
					break
				end
				p743.hitbox = t4350[v3163]
				p743.fhb = true
				local v3165 = Action27.new()
				local v3166 = t4349[v3163]
				if not v3166 then
					v3166 = 0
				end
				v3165._when = v3166
				v3165._type = t4351[v3163]
				v3165.hitbox = t4350[v3163]
				v3165.name = "Dynamic running crypt crit"
				v3165.fhb = true
				v3164 = v3163 == 3
				v3165.ihbc = v3164
				p742:action(p743, v3165)
			end
		end

		return f939
	end

	function t4332.DaggerCritical()
		local Action28 = getfenv().Action

		local function f940(self, timing)
			local distance = self:distance(self.entity)
			local action = Action28.new()
			action._when = 400
			if 11 <= distance then
				action._when = 650
			end
			if 13 <= distance then
				action._when = 800
			end
			action._type = v193
			action.hitbox = Vector3.new(14, 15, 25)
			action.name = string.format("(%.2f) Dynamic Dagger Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f940
	end

	function t4332.DaggerThrow()
		local Action29 = getfenv().Action
		local _ = getfenv().ProjectileTracker

		local function f941(p746)
			local _ = next
			local v3168 = nil
			while true do
				local t4352
				v3168, t4352 = next(p746, v3168)
				if v3168 == nil then
					break
				end
				if t4352.Parent and t4352:FindFirstChild("PointLight") then
					return true
				end
			end
			return false
		end

		local Latency8 = getfenv().Latency

		local function f942(p747, p748)
			p748.drl = true
			local thrown6 = workspace:FindFirstChild("Thrown")
			if not thrown6 then
				return
			end
			task.wait(0.7 - Latency8.rtt())
			local t4353 = {}
			for _, value51 in pairs(thrown6:GetChildren()) do
				if value51:IsA("BasePart") and value51.Name:match("LightningMote") then
					t4353[#t4353 + 1] = value51
				end
			end
			local v3169 = false
			while task.wait() do
				local _ = next
				local v3170 = nil
				while true do
					local t4354
					v3170, t4354 = next(t4353, v3170)
					if v3170 == nil then
						break
					end
					if not f941(t4353) then
						local v3171 = Action29.new()
						v3171._when = 0
						v3171._type = "End Block"
						v3171.name = "Fleeting Sparks End"
						v3171.ihbc = true
						return (p747:action(p748, v3171))
					end
					if t4354 and t4354.Parent and not (50 <= p747:distance(t4354)) and not v3169 then
						local v3172 = Action29.new()
						v3172._when = 0
						v3172._type = "Start Block"
						v3172.name = "Fleeting Sparks Start"
						v3172.ihbc = true
						p747:action(p748, v3172)
						v3169 = true
					end
				end
			end
		end

		return f942
	end

	function t4332.Decimate()
		local Action30 = getfenv().Action
		local Latency9 = getfenv().Latency

		local function f943(self, timing)
			local humanoidRootPart = self.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return
			end
			local v3173 = 0.1 - Latency9.rtt()
			if 0 < v3173 then
				task.wait(v3173)
			end
			timing.iae = true
			if not (humanoidRootPart:FindFirstChild("REP_SOUND_3755634435") and
				not humanoidRootPart:FindFirstChild("REP_SOUND_16022272502") and
				not humanoidRootPart:FindFirstChild("REP_SOUND_16528213414")) then
				local v3174 = Action30.new()
				v3174._when = 400
				v3174._type = v193
				v3174.hitbox = Vector3.new(20, 20, 20)
				v3174.name = "Decimate Normal"
				self:action(timing, v3174)
				return
			end
			local v3175 = Action30.new()
			v3175._when = 0
			v3175._type = "Start Block"
			v3175.hitbox = Vector3.new(45, 25, 45)
			v3175.name = "Float Start Block"
			self:action(timing, v3175)
			local v3176 = Action30.new()
			v3176._when = 850
			v3176._type = "End Block"
			v3176.name = "Float End Block"
			v3176.ihbc = true
			return (self:action(timing, v3176))
		end

		return f943
	end

	function t4332.DeepSpiderBite()
		local Action31 = getfenv().Action

		local function f944(self, timing)
			repeat
				task.wait()
			until 0.45 <= self.track.TimePosition
			local action = Action31.new()
			action._when = 0
			action._type = "Dodge"
			action.hitbox = Vector3.new(40, 40, 40)
			action.name = string.format("(%.2f) Dynamic Spider Bite Timing", self.track.Speed)
			if self.entity.Name:match(".miniwidow") then
				action.hitbox = action.hitbox / 3
			end
			self:action(timing, action)
		end

		return f944
	end

	function t4332.DeepSpiderDouble()
		local Action32 = getfenv().Action

		local function f945(self, timing)
			local action = Action32.new()
			action._when = 400
			action._type = v193
			action.hitbox = Vector3.new(40, 40, 40)
			action.name = string.format(
				"(%.2f) Dynamic Spider Double Stab Timing",
				self.track.Speed
			)
			if self.entity.Name:match(".miniwidow") then
				action.hitbox = action.hitbox / 4
			end
			self:action(timing, action)
		end

		return f945
	end

	function t4332.DeepSpiderSwing()
		local Action33 = getfenv().Action

		local function f946(self, timing)
			local speed = self.track.Speed
			local action = Action33.new()
			action._when = 300
			action._type = v193
			action.hitbox = Vector3.new(40, 40, 40)
			action.name = string.format("(%.2f) Dynamic Spider Timing", speed)
			if 0.45 <= speed and speed <= 0.55 then
				action._when = 1050
			end
			if 0.75 <= speed and speed <= 0.85 then
				action._when = 750
			end
			if 0.9 <= speed and speed <= 1 then
				action._when = 540
			end
			if self.entity.Name:match(".miniwidow") then
				action.hitbox = action.hitbox / 3
			end
			return (self:action(timing, action))
		end

		return f946
	end

	function t4332.DeepspindleCrit()
		local Action34 = getfenv().Action

		local function f947(self, timing)
			local distance = self:distance(self.entity)
			local action = Action34.new()
			action._when = 850
			if 15 <= distance then
				action._when = 960
			end
			if 20 <= distance then
				action._when = 1020
			end
			if 25 <= distance then
				action._when = 1080
			end
			if 33 <= distance then
				action._when = 1150
			end
			action._type = v193
			action.hitbox = Vector3.new(20, 19, 39)
			action.name = string.format("(%.2f) Dynamic Deepspindle Running Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f947
	end

	function t4332.DisplayThorns()
		local Action35 = getfenv().Action
		local players24 = game:GetService("Players")

		local function f948(p759, p760)
			if p759.owner ~= players24.LocalPlayer.Character then
				return
			end

			local function f949()
				return true
			end

			p759:hook("target", f949)
			local v3178 = Action35.new()
			v3178._when = (p759.data.Time - p759.data.Window) * 1000
			v3178._type = v193
			v3178.ihbc = true
			v3178.name = "Dynamic Display Thorns Timing"
			return (p759:action(p760, v3178))
		end

		return f948
	end

	function t4332.DisplayThornsRed()
		local Action36 = getfenv().Action
		local players25 = game:GetService("Players")

		local function f950(p761, p762)
			if p761.owner ~= players25.LocalPlayer.Character then
				return
			end

			local function f951()
				return true
			end

			p761:hook("target", f951)
			local v3179 = Action36.new()
			v3179._when = 0
			v3179._type = v193
			v3179.ihbc = true
			v3179.name = "Dynamic Display Thorns Red Timing"
			return (p761:action(p762, v3179))
		end

		return f950
	end

	function t4332.DreadBreath()
		local Action37 = getfenv().Action

		local function f952(self, timing)
			local distance = self:distance(self.entity)
			local action = Action37.new()
			action._when = math.min(500 + distance * 3, 800)
			action._type = v193
			action.hitbox = Vector3.new(25, 25, 85)
			action.name = string.format("(%.2f) Dynamic Dread Breath Timing", distance)
			return (self:action(timing, action))
		end

		return f952
	end

	function t4332.DualCurvedBladeCrit()
		local Action38 = getfenv().Action

		local function f953(self, timing)
			local distance = self:distance(self.entity)
			local action = Action38.new()
			action._when = 300
			if 12 <= distance then
				action._when = 350
			end
			if 15 <= distance then
				action._when = 480
			end
			if 20 <= distance then
				action._when = 500
			end
			if 22 <= distance then
				action._when = 680
			end
			if 27 <= distance then
				action._when = 710
			end
			if 30 <= distance then
				action._when = 800
			end
			action._type = v193
			action.hitbox = Vector3.new(25, 15, 40)
			action.name = string.format("(%.2f) Dynamic Dual Curved Blade Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f953
	end

	function t4332.DukeGrasp()
		local Action39 = getfenv().Action

		local function f954(self, timing)
			local distance = self:distance(self.entity)
			local action = Action39.new()
			action._when = 1100
			if 10 <= distance then
				action._when = math.min(1290 + distance * 5.2, 3500)
			end
			action._type = v193
			action.hitbox = Vector3.new(160, 120, 160)
			action.name = string.format("(%.2f) Dynamic Duke Grasp Timing", distance)
			return (self:action(timing, action))
		end

		return f954
	end

	function t4332.DukeStomp()
		local Action40 = getfenv().Action

		local function f955(self, timing)
			local distance = self:distance(self.entity)
			local action = Action40.new()
			action._when = 650
			action._type = "Dodge"
			if 25 <= distance then
				action._when = math.min(325 + distance * 13, 3000)
			end
			action.hitbox = Vector3.new(40, 40, 100)
			action.name = string.format("(%.2f) Pillars of Erisia Timing", distance)
			if self.entity.Name:match(".theduke") then
				action._when = math.min(650 + distance * 9, 3000)
				action._type = "Dodge"
				action.hitbox = Vector3.new(40, 40, 100)
				action.name = string.format("(%.2f) Dynamic Duke Stomp Timing", distance)
			end
			return (self:action(timing, action))
		end

		return f955
	end

	function t4332.Edenstaff()
		local PartTiming8 = getfenv().PartTiming
		local Action41 = getfenv().Action
		local ProjectileTracker8 = getfenv().ProjectileTracker
		local Defense8 = getfenv().Defense
		local Latency10 = getfenv().Latency

		local function f956(p771, p772)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f957(p773)
				return (p773.Name:match("SpiritProjectile"))
			end

			local v3184 = ProjectileTracker8.new(f957)
			task.wait(0.6 - Latency10.rtt())
			if p771:distance(p771.entity) <= 25 then
				local v3185 = Action41.new()
				v3185._type = v193
				v3185._when = 150
				v3185.name = "Putrid Edenstaff Close Timing (1)"
				v3185.hitbox = Vector3.new(25, 25, 25)
				v3185.fhb = false
				v3185.ihbc = false
				p771:action(p772, v3185)
			end
			local v3186 = Action41.new()
			v3186._when = 0
			v3186._type = "Dodge"
			v3186.name = "Putrid Edenstaff Part"
			local t4358 = PartTiming8.new()
			t4358.uhc = true
			t4358.duih = true
			t4358.fhb = true
			t4358.name = "PutridEdenstaffProjectile"
			t4358.hitbox = Vector3.new(20, 20, 32)
			t4358.actions:push(v3186)
			t4358.cbm = true
			Defense8.cdpo(v3184:wait(), t4358)
		end

		return f956
	end

	function t4332.ElderPrimaSixStomp()
		local Action42 = getfenv().Action

		local function f958(self, timing)
			local t4359 = { 550, 1000, 1450, 1800, 2250, 2700 }
			local humanoid = self.entity:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			for index33 = 1, 6 do
				local action = Action42.new()
				local v3187 = t4359[index33]
				if not v3187 then
					v3187 = 0
				end
				action._when = v3187
				action._type = v193
				action.hitbox = Vector3.new(100, 250, 100)
				action.name = string.format(
					"(%.2f) Dynamic Primadon Timing",
					self.track.Speed
				)
				if humanoid.Health <= humanoid.MaxHealth / 2 then
					action._when = action._when / 1.25
				end
				self:action(timing, action)
			end
		end

		return f958
	end

	function t4332.ElderPrimaSlam()
		local Action43 = getfenv().Action

		local function f959(self, timing)
			local action = Action43.new()
			action._when = 1452 / self.track.Speed
			action._type = "Dodge"
			action.hitbox = Vector3.new(80, 250, 140)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f959
	end

	function t4332.ElderPrimaStompFeint()
		local Action44 = getfenv().Action

		local function f960(self, timing)
			local action = Action44.new()
			action._when = 907.5 / self.track.Speed
			action._type = v193
			action.hitbox = Vector3.new(80, 250, 140)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f960
	end

	function t4332.ElderPrimaUltimateStomp()
		local Action45 = getfenv().Action

		local function f961(self, timing)
			local action = Action45.new()
			action._when = 2577.2999999999997 / self.track.Speed
			action._type = v193
			action.hitbox = Vector3.new(100, 250, 100)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f961
	end

	function t4332.ElectroCarve()
		local _ = getfenv().Action
		local RepeatInfo2 = getfenv().RepeatInfo
		local Latency11 = getfenv().Latency
		local _ = getfenv().Signal

		local function f962(p782, p783)
			p783.ffh = true
			p783.fhb = true
			p783.rpue = false
			p783.duih = true
			p783._rpd = 100
			p783._rsd = 300
			local v3191 = Vector3.new(14, 14, 14)
			p783.hitbox = v3191
			v3191 = false

			local function f963()
				return v3191
			end

			p782:hook("rc", f963)
			local v3192 = RepeatInfo2.new(p783, Latency11.rdelay(), p782:uid(10))
			v3192.track = p782.track
			p782:srpue(p782.entity, p783, v3192)
			if not p782.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			if not p782.entity:FindFirstChildOfClass("Humanoid") then
				return
			end
			v3191 = true
			repeat
				task.wait()
			until not p782.track.IsPlaying
			task.wait(0.8)
			v3191 = false
		end

		return f962
	end

	function t4332.ElectroCarveMagnet()
		local Action46 = getfenv().Action

		local function f964(self, timing)
			local distance = self:distance(self.entity)
			local action = Action46.new()
			action._when = math.min(375 + distance * 5)
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 150)
			action.name = string.format("(%.2f) Dynamic Electro Carve Magnet Timing", distance)
			return (self:action(timing, action))
		end

		return f964
	end

	function t4332.EnforcerPullHuman()
		local Action47 = getfenv().Action
		local players26 = game:GetService("Players")

		local function f965(self, timing)
			local player = players26:GetPlayerFromCharacter(self.entity)
			if not player then
				return
			end
			local backpack = player:FindFirstChild("Backpack")
			if not backpack then
				return
			end
			local assumeJailer = backpack:FindFirstChild("Talent:Rending Needle: Jailer")
			local action = Action47.new()
			local v3195
			v3195 = assumeJailer and 0 or assumeJailer
			if not v3195 then
				v3195 = 700
			end
			action._when = v3195
			action._type = v193
			action.hitbox = Vector3.new(100, 100, 100)
			assumeJailer = assumeJailer and "Jailer Timing" or "Enforcer Pull Human Timing"
			action.name = assumeJailer
			return (self:action(timing, action))
		end

		return f965
	end

	function t4332.Eruption()
		local Action48 = getfenv().Action

		local function f966(self, timing)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if hrp:WaitForChild("REP_SOUND_13263429067", 0.1) then
				local distance15 = self:distance(self.entity)
				local v3196 = Action48.new()
				v3196._when = math.min(310 + distance15 * 13, 1000)
				v3196._type = v193
				v3196.hitbox = Vector3.new(35, 20, 50)
				v3196.name = "Metal Eruption Timing"
				return (self:action(timing, v3196))
			end
			local distance16 = self:distance(self.entity)
			local v3197 = Action48.new()
			v3197._when = 470
			if 13 <= distance16 then
				v3197._when = 570
			end
			if 16 <= distance16 then
				v3197._when = 590
			end
			if 20 <= distance16 then
				v3197._when = 770
			end
			v3197._type = "Dodge"
			v3197.hitbox = Vector3.new(25, 20, 30)
			v3197.name = "Ice Eruption Timing"
			return (self:action(timing, v3197))
		end

		return f966
	end

	function t4332.EruptionModule()
		local Action49 = getfenv().Action
		local Signal = getfenv().Signal

		local function f967(p790, p791)
			local v3198 = Signal.new(p790.part.DescendantAdded)

			local function f968(p792)
				if p792.Name ~= "CLIENT_SOUND_5033484755" then
					return
				end
				local v3199 = Action49.new()
				v3199._when = 1100
				v3199._type = v193
				v3199.hitbox = Vector3.new(20, 20, 20)
				v3199.name = "Lava Serpent Windup"
				return (p790:action(p791, v3199))
			end

			p790.tmaid:add(v3198:connect("LavaSerpent_WindupListener", f968))
		end

		return f967
	end

	function t4332.EtherBarrage()
		local _ = getfenv().PartTiming
		local Action50 = getfenv().Action

		local function f969(p793)
			local _ = next
			local v3200 = nil
			while true do
				local t4361
				v3200, t4361 = next(p793, v3200)
				if v3200 == nil then
					break
				end
				if t4361.Parent then
					return true
				end
			end
			return false
		end

		local ProjectileTracker9 = getfenv().ProjectileTracker
		local Latency12 = getfenv().Latency

		local function f970(p794, p795)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f971(p796)
				local v3201
				v3201 = p796.Name == "IntBangs"
				return v3201
			end

			local v3202 = ProjectileTracker9.new(f971)
			if p794:distance(p794.entity) <= 20 then
				local v3203 = Action50.new()
				v3203._when = 500
				v3203._type = "Start Block"
				v3203.name = "Close Ether Barrage Start"
				v3203.ihbc = true
				p794:action(p795, v3203)
				local v3204 = Action50.new()
				v3204._when = 1000
				v3204._type = "End Block"
				v3204.name = "Close Ether Barrage End"
				v3204.ihbc = true
				return (p794:action(p795, v3204))
			end
			task.wait(0.7 - Latency12.rtt())
			local wait5 = v3202:wait()
			if not wait5 then
				return
			end
			local t4362 = {}
			for _, value52 in pairs(wait5:GetChildren()) do
				if value52:IsA("BasePart") and value52.Name:match("etherorb") then
					t4362[#t4362 + 1] = value52
				end
			end
			local v3205 = false
			while task.wait() do
				local _ = next
				local v3206 = nil
				while true do
					local t4363
					v3206, t4363 = next(t4362, v3206)
					if v3206 == nil then
						break
					end
					if not f969(t4362) then
						local v3207 = Action50.new()
						v3207._when = 0
						v3207._type = "End Block"
						v3207.name = "Ether Barrage End"
						v3207.ihbc = true
						return (p794:action(p795, v3207))
					end
					if t4363 and t4363.Parent and not (30 <= p794:distance(t4363)) and not v3205 then
						local v3208 = Action50.new()
						v3208._when = 0
						v3208._type = "Start Block"
						v3208.name = "Ether Barrage Start"
						v3208.ihbc = true
						p794:action(p795, v3208)
						v3205 = true
					end
				end
			end
		end

		return f970
	end

	function t4332.EthironBeam()
		local Action51 = getfenv().Action
		local RepeatInfo3 = getfenv().RepeatInfo
		local Latency13 = getfenv().Latency

		local function f972(self, timing)
			if not self.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			local rarm3 = self.entity:FindFirstChild("RArm3")
			if not rarm3 then
				return
			end
			if not rarm3:WaitForChild("Attach", 0.1) then
				local action = Action51.new()
				action._when = 1400
				action._type = v193
				action.hitbox = Vector3.new(800, 800, 800)
				action.name = "Ethiron Blind Timing"
				self:action(timing, action)
				return
			end
			local info = RepeatInfo3.new(timing, Latency13.rdelay(), self:uid(10))
			info.track = self.track
			timing.mat = 3000
			timing.fhb = false
			timing.ieae = true
			timing.iae = true
			timing.rpue = true
			timing.duih = false
			timing.imdd = 0
			timing.imxd = 1000
			timing._rsd = 800
			timing._rpd = 150
			return (self:srpue(self.entity, timing, info))
		end

		return f972
	end

	function t4332.FireEruption()
		local Action52 = getfenv().Action
		local Mantra4 = getfenv().Mantra

		local function f973(self, timing)
			local data = Mantra4.data(self.entity, "Mantra:EruptionFire{{Fire Eruption}}")
			local range = data.magnifying * 4 + data.glass * 3
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if hrp:WaitForChild("REP_SOUND_3755636152", 0.1) then
				local v3212 = Action52.new()
				v3212._when = 450
				v3212._type = v193
				v3212.hitbox = Vector3.new(20, 15, 20)
				v3212.name = "(1) Ignition Crit Timing"
				self:action(timing, v3212)
				local v3213 = Action52.new()
				v3213._when = 900
				v3213._type = v193
				v3213.hitbox = Vector3.new(40, 15, 40)
				v3213.name = "(2) Ignition Crit Timing"
				self:action(timing, v3213)
			elseif hrp:WaitForChild("REP_SOUND_13263429067", 0.1) then
				local v3214 = Action52.new()
				v3214._when = 250
				v3214._type = v193
				v3214.hitbox = Vector3.new(30, 15, 35)
				v3214.name = "(1) Pleetsky's Inferno Crit"
				self:action(timing, v3214)
			else
				local v3215 = Action52.new()
				v3215._when = 150
				v3215._type = v193
				v3215.hitbox = Vector3.new(30 + range, 25, 35 + range)
				v3215.name = "(1) Fire Eruption Timing"
				self:action(timing, v3215)
				local v3216 = Action52.new()
				v3216._when = 900
				v3216._type = v193
				v3216.hitbox = Vector3.new(30 + range, 25, 30 + range)
				v3216.name = "(2) Fire Eruption Timing"
				self:action(timing, v3216)
			end
		end

		return f973
	end

	function t4332.FireForge()
		local ProjectileListener3 = getfenv().ProjectileListener
		local PartTiming9 = getfenv().PartTiming
		local Action53 = getfenv().Action
		local Defense9 = getfenv().Defense
		local v3217 = ProjectileListener3.new("FireForge")
		local Latency14 = getfenv().Latency

		local function f974(p801, p802)
			local function f975(p803)
				if not p803.Name:match("FireDagger") then
					return
				end
				local v3218 = 0.05 - Latency14.rtt()
				if 0 < v3218 then
					task.wait(v3218)
				end
				if p801:distance(p801.entity) <= 20 then
					local v3219 = Action53.new()
					v3219._type = v193
					v3219._when = 0
					v3219.name = "Fire Forge Close Timing"
					v3219.hitbox = Vector3.new(18, 18, 25)
					v3219.fhb = true
					v3219.ihbc = false
					return (p801:action(p802, v3219))
				end
				local v3220 = Action53.new()
				v3220._when = 0
				v3220._type = v193
				v3220.name = "Fire Forge Part"
				local t4365 = PartTiming9.new()
				t4365.uhc = true
				t4365.duih = true
				t4365.fhb = false
				t4365.name = "FireForgeProjectile"
				t4365.hitbox = Vector3.new(5, 25, 5)
				t4365.actions:push(v3220)
				t4365.cbm = true
				Defense9.cdpo(p803, t4365)
			end

			v3217:connect(f975)
		end

		return f974
	end

	function t4332.FireForgeCast()
		local Action54 = getfenv().Action
		local _ = getfenv().Signal

		local function f976(self, timing)
			local player = game:GetService("Players"):GetPlayerFromCharacter(self.entity)
			if player then
				player = player:FindFirstChild("Backpack")
			end
			if not (player and player:FindFirstChild("Mantra:TrapWind{{Galetrap}}")) then
				return
			end
			timing.ffh = true
			local action = Action54.new()
			action._when = 300
			action._type = v193
			action.hitbox = Vector3.new(10, 25, 25)
			action.name = "Galetrap Timing"
			return (self:action(timing, action))
		end

		return f976
	end

	function t4332.FirePalm()
		local Action55 = getfenv().Action
		local Mantra5 = getfenv().Mantra

		local function f977(self, timing)
			local data = Mantra5.data(self.entity, "Mantra:PalmFire{{Fire Palm}}")
			local v3223 = data.stratus * 3
			local v3224 = data.cloud * 2
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if hrp:WaitForChild("REP_SOUND_4377231054", 0.1) then
				local v3225 = Action55.new()
				v3225._when = 450
				v3225._type = v193
				v3225.hitbox = Vector3.new(30, 20, 30)
				v3225.name = "Gale Punch Timing"
				return (self:action(timing, v3225))
			end
			local v3226 = Action55.new()
			v3226._when = 300
			v3226._type = v193
			v3226.hitbox = Vector3.new(25, 25, 55 + (v3223 + v3224))
			v3226.name = "Fire Palm Timing"
			return (self:action(timing, v3226))
		end

		return f977
	end

	function t4332.FiringLine()
		local ProjectileListener4 = getfenv().ProjectileListener
		local Action56 = getfenv().Action
		local Defense10 = getfenv().Defense
		local PartTiming10 = getfenv().PartTiming
		local Mantra6 = getfenv().Mantra
		local Latency15 = getfenv().Latency
		local v3227 = ProjectileListener4.new("FiringLine")
		task.wait(math.max(0, 0.5 - Latency15.rtt()))

		local function f978(p808, p809)
			if not (p808:distance(p808.entity) <= 20 and
				Mantra6.data(p808.entity, "Mantra:GunMetal{{Firing Line}}").blast) then
				local function f979(p810)
					if not (p810.Name == "MetalBullet" or p810.Name == "CannonBullet") then
						return
					end
					local v3228 = Action56.new()
					v3228._when = 0
					v3228._type = v193
					v3228.name = "Bullet Part"
					local t4367 = PartTiming10.new()
					t4367.uhc = true
					t4367.duih = true
					t4367.fhb = true
					t4367.ndfb = true
					t4367.name = "BulletProjectile"
					t4367.hitbox = Vector3.new(100, 100, 100)
					t4367.actions:push(v3228)
					t4367.cbm = true
					Defense10.cdpo(p810, t4367)
				end

				v3227:connect(f979)
				return
			end
			p809.iae = true
			p809.mat = 1000
			local v3229 = Action56.new()
			v3229._when = 300
			v3229._type = v193
			v3229.name = "(1) Firing Line Close Timing"
			v3229.ihbc = true
			p808:action(p809, v3229)
			local v3230 = Action56.new()
			v3230._when = 500
			v3230._type = v193
			v3230.name = "(2) Firing Line Close Timing"
			v3230.ihbc = true
			return (p808:action(p809, v3230))
		end

		return f978
	end

	function t4332.FlameBallista()
		local Action57 = getfenv().Action

		local function f980(self, timing)
			local distance = self:distance(self.entity)
			repeat
				task.wait()
			until 1.18 <= self.track.TimePosition
			local action = Action57.new()
			action._when = math.min(0 + distance * 8)
			action._type = v193
			action.hitbox = Vector3.new(50, 50, 50)
			action.name = string.format(
				"(%.2f) Dynamic Flame Ballista Timing",
				self.track.Speed
			)
			self:action(timing, action)
		end

		return f980
	end

	function t4332.FlameGrab()
		local Action58 = getfenv().Action
		local _ = getfenv().HitboxOptions
		local _ = getfenv().StateListener
		local PartTiming11 = getfenv().PartTiming
		local Defense11 = getfenv().Defense
		local Logger = getfenv().Logger

		local function f981(p813, p814)
			p814.duih = false
			p814.fhb = false
			local v3232 = Action58.new()
			v3232._when = math.floor(100 / math.max(p813.track.Speed, 0.1))
			v3232._type = v193
			v3232.hitbox = Vector3.new(20, 20, 20)
			v3232.name = string.format(
				"(1) (%.2f) Dynamic Flame Grab Timing",
				p813.track.Speed
			)
			p813:action(p814, v3232)
			repeat
				task.wait()
			until 0.25 <= p813.track.TimePosition or not p813.track.IsPlaying

			local function f982()
				local t4368 = p813.entity
				if t4368 then
					t4368 = p813.entity:FindFirstChild("BlueFireHand", true)
				end
				if not t4368 then
					return nil
				end
				if t4368:IsA("BasePart") then
					return t4368
				end
				if t4368:IsA("Model") then
					if t4368.PrimaryPart then
						return t4368.PrimaryPart
					end
					for _, value53 in ipairs(t4368:GetDescendants()) do
						if value53:IsA("BasePart") then
							return value53
						end
					end
				end
				local Parent5 = t4368.Parent
				while Parent5 do
					if Parent5:IsA("BasePart") then
						return Parent5
					end
					Parent5 = Parent5.Parent
				end
				return nil
			end

			local function f983()
				local v3233 = os.clock()
				local v3234 = nil
				while os.clock() - v3233 < 10 do
					task.wait()
					if not (p813.entity and p813.entity.Parent) then
						return
					end
					local v3235 = f982()
					if v3235 then
						if v3234 ~= v3235 then
							local v3236 = v3235

							local function f984()
								Logger.warn(
									"[FlameGrab] attaching PartDefender to BlueFireHand: %s (%s)",
									v3236.Name,
									v3236.ClassName
								)
							end

							pcall(f984)
							local v3237 = Action58.new()
							v3237._type = v193
							v3237._when = 0
							v3237.name = "Flame Grab BlueFireHand"
							local t4369 = PartTiming11.new()
							t4369.duih = true
							t4369.fhb = true
							t4369.uhc = true
							t4369.name = "BlueFireHand"
							t4369.hitbox = Vector3.new(25, 25, 25)
							t4369.actions:push(v3237)
							t4369.cbm = true
							local v3238 = Defense11.cdpo(v3235, t4369)

							local function f985()
								Logger.warn("[FlameGrab] cdpo returned: %s", tostring(v3238))
							end

							pcall(f985)
							v3234 = v3235
						end
					elseif v3234 then
						return
					end
				end
			end

			task.spawn(f983)
		end

		return f981
	end

	function t4332.FlameRepulsion()
		local Action59 = getfenv().Action
		local Mantra7 = getfenv().Mantra

		local function f986(self, timing)
			local data = Mantra7.data(self.entity, "Mantra:RepulsionFire{{Flame Repulsion}}")
			local range = data.stratus * 14 + data.cloud * 10
			local action = Action59.new()
			action._when = 100
			action._type = v193
			action.hitbox = Vector3.new(32 + range, 32 + range, 32 + range)
			action.name = "Dynamic Flame Repulsion Timing"
			timing.hitbox = action.hitbox
			self:action(timing, action)
		end

		return f986
	end

	function t4332.FlameRepulsionSpring()
		local PartTiming12 = getfenv().PartTiming
		local Action60 = getfenv().Action
		local Mantra8 = getfenv().Mantra
		local ProjectileTracker10 = getfenv().ProjectileTracker
		local Defense12 = getfenv().Defense
		local Latency16 = getfenv().Latency

		local function f987(p817, p818)
			local t4372 = Mantra8.data(p817.entity, "Mantra:RepulsionFire{{Flame Repulsion}}")
			local v3240 = t4372.stratus * 2 + t4372.cloud * 2
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f988(p819)
				return (p819.Name:match("FlameRepulsionRanged"))
			end

			local v3241 = ProjectileTracker10.new(f988)
			task.wait(0.9 - Latency16.rtt())
			if p817:distance(p817.entity) <= 25 then
				local v3242 = Action60.new()
				v3242._type = v193
				v3242._when = 0
				v3242.name = "Flame Repulsion Ranged Close Timing"
				v3242.ihbc = true
				return (p817:action(p818, v3242))
			end
			local v3243 = Action60.new()
			v3243._when = 0
			v3243._type = "Start Block"
			v3243.name = "Flame Repulsion Ranged Part"
			local v3244 = Action60.new()
			v3244._when = 300
			v3244._type = "End Block"
			local t4373 = PartTiming12.new()
			t4373.uhc = true
			t4373.duih = true
			t4373.fhb = false
			t4373.name = "FlameRepulsionRangedProjectile"
			t4373.hitbox = Vector3.new(40 + v3240, 40 + v3240, 40 + v3240)
			t4373.actions:push(v3243)
			t4373.cbm = true
			Defense12.cdpo(v3241:wait(), t4373)
		end

		return f987
	end

	function t4332.FlareVolley()
		local Action61 = getfenv().Action

		local function f989(self, timing)
			local distance = self:distance(self.entity)
			local action = Action61.new()
			action._when = math.min(1 + distance * 8, 3000)
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 100)
			action.name = string.format("(%.2f) Dynamic Flare Volley Timing", distance)
			return (self:action(timing, action))
		end

		return f989
	end

	function t4332.Fractine()
		local Action62 = getfenv().Action
		local Weapon = getfenv().Weapon

		local function f990(self, timing)
			local v3246 = Weapon.handWeapon(self.entity)
			if not v3246 then
				return
			end
			if v3246:GetAttribute("WeaponName") == "Ferractine" then
				local v3247 = Action62.new()
				v3247._when = 250
				v3247._type = v193
				v3247.hitbox = Vector3.new(24, 15, 27)
				v3247.name = string.format("(%.2f) VOI Fractine Crit (1)", self.track.Speed)
				self:action(timing, v3247)
				local v3248 = Action62.new()
				v3248._when = 850
				v3248._type = v193
				v3248.hitbox = Vector3.new(30, 15, 35)
				v3248.name = string.format("(%.2f) VOI Fractine Crit (2)", self.track.Speed)
				return (self:action(timing, v3248))
			end
			local v3249 = Action62.new()
			v3249._when = 500
			v3249._type = v193
			v3249.hitbox = Vector3.new(24, 15, 27)
			v3249.name = string.format("(%.2f) Fractine Crit (1)", self.track.Speed)
			self:action(timing, v3249)
			local v3250 = Action62.new()
			v3250._when = 1300
			v3250._type = v193
			v3250.hitbox = Vector3.new(30, 15, 35)
			v3250.name = string.format("(%.2f) Fractine Crit (2)", self.track.Speed)
			return (self:action(timing, v3250))
		end

		return f990
	end

	function t4332.GaleHeroblade()
		local Action63 = getfenv().Action

		local function f991(self, timing)
			local distance = self:distance(self.entity)
			local action = Action63.new()
			action._when = math.min(300 + distance * 3)
			action._type = v193
			action.hitbox = Vector3.new(30, 23, 27)
			action.name = string.format("(%.2f) Gale Heroblade Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f991
	end

	function t4332.GenericTelegraph()
		local Action64 = getfenv().Action
		local players27 = game:GetService("Players")

		local function f992(p826, p827)
			local Character38 = players27.LocalPlayer.Character
			if p826.owner ~= Character38 then
				return
			end
			local data2 = p826.data
			local telegraph = data2.telegraph
			local part2 = data2.part
			if not (part2 and part2:IsDescendantOf(Character38) and
				part2.Name == "HumanoidRootPart") then
				return
			end
			if data2.dur ~= 1 then
				return
			end
			local _ = table.find
			local t4374 = { "dodge_only", "block_only", "parry_only" }
			if not table.find(t4374, telegraph) then
				return
			end

			local function f993()
				return true
			end

			p826:hook("target", f993)
			local v3252 = Action64.new()
			v3252._when = 950
			local v3253
			v3253 = telegraph == "dodge_only" and "Dodge" or v193
			v3252._type = v3253
			v3252.ihbc = true
			v3252.name = "Dynamic Weapon Manual Timing"
			return (p826:action(p827, v3252))
		end

		return f992
	end

	function t4332.GlacialArc()
		local Action65 = getfenv().Action

		local function f994(self, timing)
			local model = self.part.Parent
			if not model then
				return
			end
			if #model:GetChildren() <= 2 then
				return
			end
			if 15 <= self:distance(self.part) then
				return
			end
			local v3254 = Action65.new()
			v3254._when = 0
			v3254._type = "Start Block"
			v3254.ihbc = true
			v3254.name = "Dynamic Glacial Arc Timing"
			self:action(timing, v3254)
			local v3255 = Action65.new()
			v3255._when = 300
			v3255._type = "End Block"
			v3255.ihbc = true
			v3255.name = "Dynamic Glacial Arc End Timing"
			return (self:action(timing, v3255))
		end

		return f994
	end

	function t4332.GolemBeam()
		local Action66 = getfenv().Action

		local function f995(self, timing)
			local entity = self.entity
			if not entity then
				return
			end
			if not workspace:FindFirstChild("Thrown") then
				return
			end
			if entity.Name:match("prime") then
				return
			end
			local action = Action66.new()
			action._when = 2300
			action._type = "Dodge"
			action.hitbox = Vector3.new(40, 200, 200)
			action.name = "Dynamic Beam Timing"
			return (self:action(timing, action))
		end

		return f995
	end

	function t4332.GolemGreathammer()
		local Action67 = getfenv().Action

		local function f996(self, timing)
			repeat
				task.wait()
			until 0.3 <= self.track.TimePosition
			local action = Action67.new()
			action._when = 0
			action._type = "Dodge"
			action.hitbox = Vector3.new(35, 35, 35)
			action.name = string.format(
				"(%.2f) Dynamic Golem Hammer Timing",
				self.track.Speed
			)
			self:action(timing, action)
		end

		return f996
	end

	function t4332.GrandJavelin()
		local PartTiming13 = getfenv().PartTiming
		local Action68 = getfenv().Action
		local ProjectileTracker11 = getfenv().ProjectileTracker
		local Defense13 = getfenv().Defense
		local Latency17 = getfenv().Latency

		local function f997(p834, p835)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f998(p836)
				local v3258
				v3258 = p836.Name == "SpearPart"
				return v3258
			end

			local v3259 = ProjectileTracker11.new(f998)
			task.wait(0.45 - Latency17.rtt())
			if p834:distance(p834.entity) <= 41 then
				local v3260 = Action68.new()
				v3260._type = v193
				v3260._when = 0
				v3260.name = "Grand Javelin Close Timing"
				v3260.hitbox = Vector3.new(20, 20, 45)
				v3260.fhb = true
				v3260.ihbc = false
				return (p834:action(p835, v3260))
			end
			local v3261 = Action68.new()
			v3261._when = 0
			v3261._type = v193
			v3261.name = "Grand Javelin Part"
			local t4375 = PartTiming13.new()
			t4375.uhc = true
			t4375.duih = true
			t4375.fhb = true
			t4375.name = "GrandJavelinProjectile"
			t4375.hitbox = Vector3.new(20, 20, 70)
			t4375.actions:push(v3261)
			t4375.cbm = true
			Defense13.cdpo(v3259:wait(), t4375)
		end

		return f997
	end

	function t4332.GreataxeCritical()
		local Action69 = getfenv().Action
		local Weapon2 = getfenv().Weapon

		local function f999(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local v3262 = Weapon2.handWeapon(self.entity)
			if not v3262 then
				return
			end
			local distance = self:distance(self.entity)
			if v3262:GetAttribute("WeaponName") == "Relic Axe" then
				local v3263 = Action69.new()
				v3263._when = 750
				v3263._type = v193
				v3263.hitbox = Vector3.new(15, 30, 40)
				v3263.name = string.format("(%.2f) Dynamic Relic Axe Critical", distance)
				return (self:action(timing, v3263))
			end
			local v3264 = Action69.new()
			v3264._when = 750
			v3264._type = v193
			v3264.hitbox = Vector3.new(15, 15, 20)
			v3264.name = "Static Greataxe Critical"
			return (self:action(timing, v3264))
		end

		return f999
	end

	function t4332.GreatswordCritical()
		local Action70 = getfenv().Action

		local function f1000(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local action = Action70.new()
			action._when = 700
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 20)
			action.name = "Static Greatsword Critical"
			return (self:action(timing, action))
		end

		return f1000
	end

	function t4332.GremorianLongSpear()
		local PartTiming14 = getfenv().PartTiming
		local Action71 = getfenv().Action
		local ProjectileTracker12 = getfenv().ProjectileTracker
		local Defense14 = getfenv().Defense
		local Latency18 = getfenv().Latency
		local Weapon3 = getfenv().Weapon

		local function f1001(p841, p842)
			local v3266 = Weapon3.handWeapon(p841.entity)
			if not v3266 then
				return
			end
			local GetAttribute20 = v3266:GetAttribute("WeaponName")
			if not (GetAttribute20 == "Gremorian Longspear" or GetAttribute20 == "Bloodtide Trident") then
				return
			end
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1002(p843)
				return (p843.Name:match("BloodtideProjectile"))
			end

			local v3267 = ProjectileTracker12.new(f1002)
			task.wait(0.5 - Latency18.rtt())
			if GetAttribute20 == "Gremorian Longspear" then
				if p841:distance(p841.entity) <= 35 then
					local v3268 = Action71.new()
					v3268._type = v193
					v3268._when = 0
					v3268.name = "Gremorian Longspear Close Timing"
					v3268.fhb = false
					v3268.ihbc = true
					return (p841:action(p842, v3268))
				end
				local v3269 = Action71.new()
				v3269._when = 0
				v3269._type = v193
				v3269.hitbox = Vector3.new(15, 30, 40)
				v3269.name = string.format(
					"(%.2f) Gremorian Longspear Critical",
					p841.track.Speed
				)
				v3269.fhb = true
				return (p841:action(p842, v3269))
			end
			if p841:distance(p841.entity) <= 35 then
				local v3270 = Action71.new()
				v3270._type = v193
				v3270._when = 0
				v3270.name = "Bloodtide Trident Close Timing"
				v3270.fhb = false
				v3270.ihbc = true
				return (p841:action(p842, v3270))
			end
			local v3271 = Action71.new()
			v3271._when = 0
			v3271._type = v193
			v3271.name = "Bloodtide Trident Part"
			local t4376 = PartTiming14.new()
			t4376.uhc = true
			t4376.duih = true
			t4376.fhb = false
			t4376.name = "BloodtideTridentProjectile"
			t4376.hitbox = Vector3.new(20, 50, 20)
			t4376.actions:push(v3271)
			t4376.cbm = true
			Defense14.cdpo(v3267:wait(), t4376)
		end

		return f1001
	end

	function t4332.GroundSlideSilentheart()
		local _ = getfenv().Waiter
		return ((function(c0,c1)
			return (function(h)
			local O = h[0]
			local S = h[1]
			return function(h, Z)
				local C = h.entity
				if not C then
					return
				end
				if h.entity.Name:match(".evengarde") then
					local C = S.new()
					C._when = 290
					C._type = v193
					C.hitbox = Vector3.new(100, 100, 100)
					C.name = "Gap Closer Maestro Timing"
					return h:action(Z, C)
				end
				local C = S.new()
				C._when = 375
				C._type = v193
				C.hitbox = Vector3.new(40, 20, 40)
				C.name = string.format("(reported %.2f, fixed) Ground Slide Silentheart", h.track.Speed)
				h:action(Z, C)
			end
		end)({[0]=c0,[1]=c1})
		end)(v193, getfenv().Action))
	end

	function t4332.HeavenlyWind()
		local Action72 = getfenv().Action

		local function f1003(self, timing)
			local action = Action72.new()
			action._when = 250
			action._type = v193
			action.hitbox = Vector3.new(30, 75, 55)
			action.name = string.format("(%.2f) Heavenly Wind Timing", self.track.Speed)
			if self.entity.Name:match(".evengarde") then
				timing.ieae = true
				timing.iae = true
				action._when = 200
				action.hitbox = Vector3.new(55, 55, 55)
				action.name = string.format(
					"(%.2f) Maestro Heavenly Wind Timing",
					self.track.Speed
				)
			end
			return (self:action(timing, action))
		end

		return f1003
	end

	function t4332.HitTendril()
		local Action73 = getfenv().Action
		local Finder2 = getfenv().Finder

		local function f1004(self, timing)
			local chaser = Finder2.entity("chaser")
			if not chaser then
				return
			end
			local hrp = chaser:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			timing.duih = false
			timing.uhc = false
			if hrp:WaitForChild("TelegraphAttach", 0.1) then
				local v3274 = Action73.new()
				v3274._when = 585
				v3274._type = "Forced Full Dodge"
				v3274.ihbc = true
				v3274.name = "Dodge Hit Tendril Timing"
				return (self:action(timing, v3274))
			end
			local v3275 = Action73.new()
			v3275._when = 600
			v3275._type = v193
			v3275.ihbc = true
			v3275.name = "Hit Tendril Timing"
			return (self:action(timing, v3275))
		end

		return f1004
	end

	function t4332.IceBeam()
		local Action74 = getfenv().Action
		local Mantra9 = getfenv().Mantra

		local function f1005(self, timing)
			local distance = self:distance(self.entity)
			local data = Mantra9.data(self.entity, "Mantra:BeamIce{{Ice Beam}}")
			local range = data.stratus * 2 + data.cloud * 1
			local action = Action74.new()
			action._when = math.min(570 + distance * 5, 1000)
			action._type = v193
			action.hitbox = Vector3.new(15 + range, 15 + range, 85)
			action.name = "Dynamic Ice Beam Timing"
			timing.hitbox = action.hitbox
			self:action(timing, action)
		end

		return f1005
	end

	function t4332.IceCarve()
		local Action75 = getfenv().Action
		local Mantra10 = getfenv().Mantra
		local _ = getfenv().Signal

		local function f1006(self, timing)
			local mantra = Mantra10.data(self.entity, "Mantra:CarveIce{{Ice Carve}}")
			local v3277 = mantra.stratus * 1.2 + mantra.cloud * 0.9
			local distance22 = self:distance(self.entity)
			if mantra.spring then
				timing.iae = true
				timing.mat = 1000
				timing.hitbox = Vector3.new(40, 32, 50)
				local v3278 = Action75.new()
				v3278._when = math.min(100 + distance22 * 6)
				v3278._type = "Dodge"
				v3278.hitbox = Vector3.new(40, 32, 50)
				v3278.ihbc = true
				v3278.name = "Ice Carve Spring Spark"
				return (self:action(timing, v3278))
			end
			timing.ffh = true
			timing.pfh = true
			timing.fhb = true
			timing.rpue = false
			timing.duih = true
			timing.hitbox = Vector3.new(12 + v3277, 12 + v3277, 12 + v3277)
			local v3279 = Action75.new()
			v3279._when = 150
			v3279._type = "Start Block"
			v3279.name = "Ice Carve Start"
			self:action(timing, v3279)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			local humanoid = self.entity:FindFirstChildOfClass("Humanoid")
			if not (hrp and humanoid) then
				return
			end
			repeat
				task.wait()
			until not self.track.IsPlaying
			local _ = next
			local v3280, v3281
			v3281, v3280 = humanoid:GetPlayingAnimationTracks()
			local _leave58 = false
			local t4380
			while true do
				v3280, t4380 = next(v3281, v3280)
				if v3280 == nil then
					break
				end
				if t4380.Animation.AnimationId == "rbxassetid://15714151635" then
					_leave58 = true
					break
				end
			end
			if not _leave58 then
				t4380 = nil
			end
			if t4380 then
				repeat
					task.wait()
				until not t4380.IsPlaying
				task.wait(0.1)
			end
			local v3282 = Action75.new()
			v3282._when = 0
			v3282._type = "End Block"
			v3282.ihbc = true
			v3282.name = "Ice Carve End"
			self:action(timing, v3282)
		end

		return f1006
	end

	function t4332.IceDaggers()
		local players28 = game:GetService("Players")
		local _ = getfenv().PartTiming
		local Action76 = getfenv().Action
		local Signal2 = getfenv().Signal
		local TaskSpawner = getfenv().TaskSpawner
		local _ = getfenv().Defense
		local Latency19 = getfenv().Latency

		local function f1007(p852, p853)
			if not workspace:FindFirstChild("Thrown") then
				return
			end
			p853.forced = true

			local function f1008(p854)
				local Name7
				if p854 then
					Name7 = p854.Name
				else
					Name7 = p854
				end
				if Name7 then
					Name7 = p854.Name == "IceDagger"
					if not Name7 then
						Name7 = p854.Name == "LightningMote"
					end
				end
				return Name7
			end

			local v3283 = ProjectileTracker.new(f1008)
			task.wait(0.5 - Latency19.rtt())
			local humanoidRootPart32 = p852.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart32 then
				return
			end

			local function f1009()
				local wait6 = v3283:wait()
				if not (wait6 and wait6:IsA("BasePart")) then
					return
				end
				local Name8 = wait6.Name
				if Name8 == "LightningMote" then
					local function f1010()
						local v3284 = Signal2.new(players28.LocalPlayer.Character.DescendantAdded)
						task.wait(0.4 - Latency19.rtt())
						local distance23 = p852:distance(p852.entity)
						local v3285 = distance23
						if distance23 <= 5 then
							local v3286 = Action76.new()
							v3286._when = 0
							v3286.ihbc = true
							v3286._type = v193
							v3286.name = "Fleeting Sparks Close"
							return (p852:action(p853, v3286))
						end
						v3285 = true

						local function f1011(p855)
							if p855.Name ~= "Targeted" then
								return
							end
							if not (p855.Parent and p855.Parent:IsA("Attachment")) then
								return
							end
							if v3285 then
								v3285 = false
								return
							end
							local v3287 = Action76.new()
							v3287._when = 100
							v3287.ihbc = true
							v3287._type = v193
							v3287.name = "Fleeting Sparks Effect"
							return (p852:action(p853, v3287))
						end

						local connect = v3284:connect("FleetingSparks_EffectListener", f1011)
						task.wait(1.2)
						connect:Disconnect()
					end

					TaskSpawner.spawn("FleetingSparks_MoveStack", f1010)
				elseif Name8 == "IceDagger" then
					local function f1012()
						local function f1013(p856)
							if p856.Name ~= "Targeted" then
								return
							end
							if not (p856.Parent and p856.Parent:IsA("Attachment")) then
								return
							end
							local v3288 = Action76.new()
							v3288._when = 200
							v3288.ihbc = true
							v3288._type = v193
							v3288.name = "Ice Daggers Effect"
							return (p852:action(p853, v3288))
						end

						local connect2 = Signal2.new(players28.LocalPlayer.Character.DescendantAdded):connect("IceDaggers_EffectListener", f1013)
						task.wait(1.2)
						connect2:Disconnect()
					end

					TaskSpawner.spawn("IceDagger_MoveStack", f1012)
				end
			end

			local v3289 = TaskSpawner.spawn("ProjectileWaiter", f1009)
			local v3290 = Signal2.new(p852.entity.DescendantAdded)
			p852.tmaid:add(v3290:connect(
				"IceDaggersClose",
				((function(c0,c1,c2,c3,c4)
					return (function(h)
					local O = h[1]
					local S = h[4]
					local Z = h[2]
					local C = h[3]
					local s = h[0]
					return function(h)
						if h.Name ~= "REP_SOUND_5033484755" then
							return
						end
						local h = C:distance(C.entity)
						if h > 10 then
							return
						end
						task.cancel(S)
						local S = Z.new()
						S.ihbc = true
						S._when = 100
						S._type = "Start Block"
						S.name = string.format("(%.2f) (%.2f) Ice Daggers Close Timing", h, s.AssemblyLinearVelocity.Magnitude)
						C:action(O, S)
						local h = Z.new()
						h._when = 1000
						h.ihbc = true
						h._type = "End Block"
						h.name = "Ice Daggers Close End"
						return C:action(O, h)
					end
				end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
				end)(humanoidRootPart32, p853, Action76, p852, v3289))
			))
			p852.tmaid:add(v3289)
		end

		return f1007
	end

	function t4332.IceEruption()
		local Action77 = getfenv().Action
		local Mantra11 = getfenv().Mantra

		local function f1014(self, timing)
			local distance = self:distance(self.entity)
			local data = Mantra11.data(self.entity, "Mantra:EruptionMetal{{Metal Eruption}}")
			local range = data.stratus * 2.5 + data.cloud * 1.5
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if hrp:WaitForChild("REP_SOUND_13263429067", 0.1) then
				local v3292 = Action77.new()
				v3292._when = math.min(200 + distance * 15)
				v3292._type = v193
				v3292.hitbox = Vector3.new(23 + range, 20, 30 + range)
				v3292.name = string.format("(%.2f) Dynamic Metal Eruption Timing", distance)
				return (self:action(timing, v3292))
			end
			local v3293 = Action77.new()
			v3293._when = math.min(525 + distance * 13.5)
			v3293._type = "Dodge"
			v3293.hitbox = Vector3.new(22, 20, 30)
			v3293.name = string.format("(%.2f) Dynamic Ice Eruption Timing", distance)
			return (self:action(timing, v3293))
		end

		return f1014
	end

	function t4332.IceForgeCast()
		local Action78 = getfenv().Action
		local _ = getfenv().ProjectileTracker
		local Latency20 = getfenv().Latency

		local function f1015(p859)
			local _ = next
			local v3294 = nil
			while true do
				local t4382
				v3294, t4382 = next(p859, v3294)
				if v3294 == nil then
					break
				end
				if t4382.Parent and not (0.5 <= t4382.Transparency) then
					return true
				end
			end
			return false
		end

		local TaskSpawner2 = getfenv().TaskSpawner

		local function f1016(p860, p861)
			local entity4 = p860.entity
			if not entity4 then
				return
			end
			local humanoidRootPart34 = entity4:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart34 then
				return
			end
			p861.iae = false
			if not humanoidRootPart34:WaitForChild("REP_SOUND_15214335898", 0.1) then
				local function f1017()
					task.wait(1.9 - Latency20.rtt())
					if not humanoidRootPart34:FindFirstChild("REP_SOUND_13692212248") then
						return
					end
					local thrown7 = workspace:FindFirstChild("Thrown")
					if not thrown7 then
						return
					end
					local t4383 = {}
					for _, value54 in pairs(thrown7:GetChildren()) do
						if value54:IsA("BasePart") and value54.Name:match("Cube") then
							t4383[#t4383 + 1] = value54
						end
					end
					if #t4383 <= 0 then
						return
					end
					local v3295 = t4383[1]
					repeat
						task.wait()
					until v3295:FindFirstChild("BodyVelocity")
					local v3296 = false
					p861.mat = 5000
					p861.iae = true
					while task.wait() do
						local _ = next
						local v3297 = nil
						while true do
							local t4384
							v3297, t4384 = next(t4383, v3297)
							if v3297 == nil then
								break
							end
							if not f1015(t4383) then
								local v3298 = Action78.new()
								v3298._when = 0
								v3298._type = "End Block"
								v3298.name = "Ice Cubes End"
								v3298.ihbc = true
								return (p860:action(p861, v3298))
							end
							if t4384 and t4384.Parent and not (12 <= p860:distance(t4384)) and not v3296 then
								local v3299 = Action78.new()
								v3299._when = 0
								v3299._type = "Start Block"
								v3299.name = "Ice Cubes Start"
								v3299.ihbc = true
								p860:action(p861, v3299)
								v3296 = true
							end
						end
					end
				end

				TaskSpawner2.spawn("IceCubes_Spawn", f1017)
				return
			end
			local v3300 = Action78.new()
			v3300._when = 0
			v3300._type = v193
			v3300.hitbox = Vector3.new(50, 50, 50)
			v3300.name = "Storm Blades Timing"
			return (p860:action(p861, v3300))
		end

		return f1016
	end

	function t4332.IceForgeNewCharge()
		local PartTiming15 = getfenv().PartTiming
		local Action79 = getfenv().Action
		local ProjectileTracker13 = getfenv().ProjectileTracker
		local Defense15 = getfenv().Defense
		local Latency21 = getfenv().Latency

		local function f1018(p862, p863)
			local function f1019()
				if not workspace:FindFirstChild("Thrown") then
					return
				end

				local function f1020(p864)
					local v3301
					v3301 = p864.Name == "IceShuriken"
					return v3301
				end

				local v3302 = ProjectileTracker13.new(f1020)
				task.wait(0.9 - Latency21.rtt())
				if p862:distance(p862.entity) <= 20 then
					local v3303 = Action79.new()
					v3303._type = "Start Block"
					v3303._when = 400
					v3303.name = "Ice Forge Close Timing"
					v3303.fhb = true
					v3303.ihbc = false
					p862:action(p863, v3303)
					local v3304 = Action79.new()
					v3304._type = "End Block"
					v3304._when = 700
					v3304.fhb = true
					v3304.ihbc = false
					p862:action(p863, v3304)
				end
				local v3305 = Action79.new()
				v3305._when = 0
				v3305._type = "Start Block"
				v3305.name = "Ice Forge Part"
				local v3306 = Action79.new()
				v3306._when = 300
				v3306._type = "End Block"
				v3306.name = "Ice Forge Part"
				local t4385 = PartTiming15.new()
				t4385.uhc = true
				t4385.duih = true
				t4385.fhb = false
				t4385.name = "IceForgeProjectile"
				t4385.hitbox = Vector3.new(20, 20, 20)
				t4385.actions:push(v3305)
				t4385.cbm = true
				Defense15.cdpo(v3302:wait(), t4385)
			end

			task.spawn(f1019)
		end

		return f1018
	end

	function t4332.IceGuySniper()
		local Action80 = getfenv().Action

		local function f1021(self, timing)
			local action = Action80.new()
			action._when = 1150
			action._type = v193
			action.hitbox = Vector3.new(30, 55, 55)
			action.name = string.format("(%.2f) Ice Guy Regular Timing", self.track.Speed)
			if self.entity.Name:match(".iceguysniperepic") then
				action._when = 950
				action.name = string.format("(%.2f) Ice Guy Sniper Timing", self.track.Speed)
			end
			return (self:action(timing, action))
		end

		return f1021
	end

	function t4332.IceHeroBlade()
		local v3308 = nil
		local Action81 = getfenv().Action

		local function f1022(p867, p868)
			if 80 < p867:distance(p867.entity) then
				return
			end
			if v3308 and os.clock() - v3308 <= 1 then
				return
			end

			local function f1023()
				return true
			end

			p867:hook("target", f1023)
			v3308 = os.clock()
			p868.fhb = false
			local v3309 = Action81.new()
			v3309._when = 500
			v3309._type = v193
			v3309.hitbox = Vector3.new(50, 50, 50)
			v3309.name = "Ice Hero Blade Parry (1)"
			p867:action(p868, v3309)
			local v3310 = Action81.new()
			v3310._when = 1000
			v3310._type = v193
			v3309.hitbox = Vector3.new(50, 50, 50)
			v3309.name = "Ice Hero Blade Parry (2)"
			p867:action(p868, v3310)
			local v3311 = Action81.new()
			v3311._when = 1500
			v3311._type = v193
			v3309.hitbox = Vector3.new(50, 50, 50)
			v3309.name = "Ice Hero Blade Parry (3)"
			p867:action(p868, v3311)
			local v3312 = Action81.new()
			v3312._when = 2000
			v3312._type = v193
			v3309.hitbox = Vector3.new(50, 50, 50)
			v3309.name = "Ice Hero Blade Parry (4)"
			p867:action(p868, v3312)
		end

		return f1022
	end

	function t4332.IceLance()
		local Action82 = getfenv().Action
		local QueuedBlocking = getfenv().QueuedBlocking

		local function f1024(p869, p870)
			local distance25 = p869:distance(p869.entity)
			local v3313 = Action82.new()
			v3313._when = math.min(400 + distance25 * 7.5)
			v3313._type = "Start Block"
			v3313.hitbox = Vector3.new(19, 15, 26)
			v3313.name = string.format("(%.2f) Dynamic Ice Lance Timing", distance25)
			p869:action(p870, v3313)
			local v3314 = Action82.new()
			v3314._when = math.min(700 + distance25 * 13)
			v3314.ihbc = true
			v3314._type = "End Block"
			v3314.name = string.format("(%.2f) Dynamic Ice Lance End", distance25)
			p869:action(p870, v3314)
			local track = p869.track
			if not track then
				return
			end

			local function f1025()
				while track.IsPlaying do
					task.wait()
				end
				QueuedBlocking.stop("Defender_StartBlock")
				QueuedBlocking.stop("Defender_Deflect")
				QueuedBlocking.stop("Defender_BlockFallback")
			end

			task.spawn(f1025)
		end

		return f1024
	end

	function t4332.IceLunge()
		local Action83 = getfenv().Action
		local Timing3 = getfenv().Timing
		local Latency22 = getfenv().Latency

		local function f1026(p871, p872)
			local humanoid4 = p871.entity:FindFirstChild("Humanoid")
			if not humanoid4 then
				return
			end
			if not humanoid4:FindFirstChild("Animator") then
				return
			end
			task.wait(0.4 - Latency22.rtt())
			if p871:distance(p871.entity) <= 10 then
				local v3315 = Timing3.new()
				v3315.fhb = true
				v3315.duih = false
				v3315.rpue = false
				v3315.name = "IceLunge"
				v3315.cbm = true
				local v3316 = Action83.new()
				v3316._when = 0
				v3316._type = v193
				v3316.ihbc = true
				v3316.name = "Ice Lunge Close"
				return (p871:action(v3315, v3316))
			end
			local v3317 = os.clock()
			p872.fhb = true
			p872.duih = true
			p872.rpue = false
			p872.hitbox = Vector3.new(10, 10, 20)

			local function f1027()
				local v3318
				v3318 = 2 <= os.clock() - v3317
				return v3318
			end

			p871:hook("stopped", f1027)
			local v3319 = Action83.new()
			v3319._when = 0
			v3319._type = v193
			v3319.hitbox = Vector3.new(10, 10, 20)
			v3319.name = "Ice Lunge Far"
			p871:action(p872, v3319)
		end

		return f1026
	end

	function t4332.IceSpike()
		local ProjectileListener5 = getfenv().ProjectileListener
		local Action84 = getfenv().Action
		local Defense16 = getfenv().Defense
		local PartTiming16 = getfenv().PartTiming
		local v3320 = ProjectileListener5.new("IceSpike")

		local function f1028()
			local function f1029(p873)
				if p873.Name ~= "IceCircle" then
					return
				end
				local v3321 = Action84.new()
				v3321._when = 250
				v3321._type = v193
				v3321.name = "Ice Circle Part"
				v3321.hitbox = Vector3.new(15, 50, 15)
				local t4386 = PartTiming16.new()
				t4386.uhc = false
				t4386.duih = false
				t4386.fhb = false
				t4386.imdd = 0
				t4386.imxd = 100
				t4386.name = "IceCircleProjectile"
				t4386.actions:push(v3321)
				t4386.cbm = true
				Defense16.cdpo(p873, t4386)
			end

			v3320:connect(f1029)
		end

		return f1028
	end

	function t4332.ImperatorRunCrit()
		local Action85 = getfenv().Action

		local function f1030(self, timing)
			local distance = self:distance(self.entity)
			local action = Action85.new()
			action._when = math.min(500 + distance * 9)
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 100)
			action.name = string.format(
				"(%.2f) Dynamic Imperator's Edge Running Crit Timing",
				distance
			)
			return (self:action(timing, action))
		end

		return f1030
	end

	function t4332.InfernoRunningCrit()
		local Action86 = getfenv().Action
		local TaskSpawner3 = getfenv().TaskSpawner
		local PartTiming17 = getfenv().PartTiming
		local Defense17 = getfenv().Defense

		local function f1031(p876, p877)
			local humanoidRootPart35 = p876.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart35 then
				return
			end
			if humanoidRootPart35:WaitForChild("REP_SOUND_15237686618", 0.1) then
				local function f1032()
					if p876:distance(p876.entity) <= 35 then
						local v3323 = Action86.new()
						v3323._when = 300
						v3323._type = v193
						v3323.ihbc = true
						v3323.name = "Inferno Running Crit Close"
						return (p876:action(p877, v3323))
					end

					local function f1033(p878)
						local Name9
						if p878 then
							Name9 = p878.Name
						else
							Name9 = p878
						end
						if Name9 then
							Name9 = p878.Name == "Fireball"
						end
						return Name9
					end

					local v3324 = ProjectileTracker.new(f1033)
					local wait7 = v3324:wait()
					if not (wait7 and wait7:IsA("BasePart")) then
						return
					end
					local v3325 = Action86.new()
					v3325._when = 0
					v3325._type = v193
					v3325.name = "Contact"
					local t4387 = PartTiming17.new()
					t4387.uhc = true
					t4387.duih = true
					t4387.fhb = false
					t4387.imxd = 45
					t4387.imdd = 0
					t4387.name = "FireballInfernoRunningCrit"
					t4387.hitbox = Vector3.new(10, 10, 60)
					t4387.actions:push(v3325)
					t4387.cbm = true
					Defense17.cdpo(v3324:wait(), t4387)
				end

				TaskSpawner3.spawn("InfernoRunningCrit", f1032)
			end
		end

		return f1031
	end

	function t4332.IronQuills()
		local Action87 = getfenv().Action
		local Mantra12 = getfenv().Mantra

		local function f1034(self, timing)
			local data = Mantra12.data(self.entity, "Mantra:PalmMetal{{Iron Quills}}")
			local range = data.perfect * 2 + data.crystal * 1.5
			local action = Action87.new()
			action._when = 350
			action._type = v193
			action.hitbox = Vector3.new(20 + range, 20 + range, 20 + range)
			action.name = "Dynamic Iron Quills Timing"
			timing.hitbox = action.hitbox
			self:action(timing, action)
		end

		return f1034
	end

	function t4332.IronSlam()
		local Action88 = getfenv().Action
		local Mantra13 = getfenv().Mantra

		local function f1035(self, timing)
			local data = Mantra13.data(self.entity, "Mantra:SmashMetal{{Iron Slam}}")
			local range = data.stratus * 4 + data.cloud * 2
			local action = Action88.new()
			action._when = 530
			action._type = v193
			action.hitbox = Vector3.new(24 + range, 24, 24 + range)
			action.name = "Dynamic Iron Slam Timing"
			self:action(timing, action)
		end

		return f1035
	end

	function t4332.JetKick()
		local Action89 = getfenv().Action
		local _ = getfenv().Configuration
		local _ = getfenv().StateListener
		local Latency23 = getfenv().Latency
		game:GetService("Players")

		local function f1036(p883, p884)
			if not p883.entity:FindFirstChild("HumanoidRootPart") then
				return (p883:notify(p884, "JetKick — no HRP on attacker"))
			end
			local track2 = p883.track
			if not track2 then
				return (p883:notify(p884, "JetKick — no track on defender"))
			end
			os.clock()
			task.wait(0.4 + Latency23.rtt())
			local v3329 = Action89.new()
			local distance27 = p883:distance(p883.entity)
			v3329._when = math.min(0 + distance27 * 14)
			v3329._type = v193
			v3329.ihbc = true
			v3329.hitbox = Vector3.new(23, 20, 32)
			v3329.name = string.format(
				"JetKick (t=%.2fs, dist %.1f)",
				track2.TimePosition,
				distance27
			)
			p883:action(p884, v3329)
		end

		return f1036
	end

	function t4332.JusKaritaCritical()
		local Action90 = getfenv().Action

		local function f1037(self, timing)
			local action = Action90.new()
			action._when = 500
			action._type = v193
			action.hitbox = Vector3.new(16, 14, 20)
			action.name = "Static Jus Karita Critical"
			return (self:action(timing, action))
		end

		return f1037
	end

	function t4332.KaritaLeap()
		local Action91 = getfenv().Action
		local players29 = game:GetService("Players")

		local function f1038(self, timing)
			timing.iae = true
			timing.ieae = true
			local v3331 = os.clock()
			while not (self.track and 0.215 <= self.track.TimePosition or
				10 < os.clock() - v3331) do
				task.wait()
			end
			local distance = self:distance(self.entity)
			local v3332 = 0
			local t4391 = players29.LocalPlayer
			if t4391 then
				t4391 = t4391.Character
			end
			if t4391 then
				t4391 = t4391:FindFirstChild("HumanoidRootPart")
			end
			local t4392 = self.entity
			if t4392 then
				t4392 = self.entity:FindFirstChild("HumanoidRootPart")
			end
			if t4391 and t4392 then
				local t4393 = t4392.Position - t4391.Position
				if 0.01 < t4393.Magnitude then
					local Unit3 = t4393.Unit
					v3332 = -(t4392.AssemblyLinearVelocity - t4391.AssemblyLinearVelocity):Dot(Unit3)
				end
			end
			local v3333 = math.min(300 + distance * 7.5, 700)
			local v3334 = math.clamp(distance - v3332 * (v3333 / 1000), 0, 200)
			local v3335 = Action91.new()
			v3335._when = 300
			v3335._type = v193
			v3335.hitbox = Vector3.new(20, 20, 60)
			v3335.name = string.format(
				"Dynamic Karita Leap Timing [d=%.1f→%.1f, close=%.1f]",
				distance,
				v3334,
				v3332
			)
			timing.bp = true
			timing.bpd = 0.2
			timing.bpw = 0.3
			timing.fhb = true
			timing.hso = 20
			return (self:action(timing, v3335))
		end

		return f1038
	end

	function t4332.KatanaCritical()
		local Action92 = getfenv().Action
		local Weapon4 = getfenv().Weapon
		local players30 = game:GetService("Players")
		local Signal3 = getfenv().Signal

		local function f1039(p889, p890)
			local t4394 = Weapon4.data(p889.entity)
			if not t4394 then
				return
			end
			if not p889.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			local Character39 = players30.LocalPlayer.Character
			if not Character39 then
				return
			end
			local humanoidRootPart36 = Character39:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart36 then
				return
			end
			local v3336 = false
			local _ = next
			local v3337, v3338
			v3338, v3337 = humanoidRootPart36:GetChildren()
			while true do
				local t4395
				v3337, t4395 = next(v3338, v3337)
				if v3337 == nil then
					break
				end
				if t4395.Name == "REP_EMIT" then
					local FindFirstChildWhichIsA8 = t4395:FindFirstChildWhichIsA("ParticleEmitter")
					if FindFirstChildWhichIsA8 and
						FindFirstChildWhichIsA8.Texture == "rbxassetid://11889781532" then
						v3336 = true
						break
					end
				end
			end
			local v3339 = Action92.new()
			v3339._when = 350
			v3339._type = v193
			v3339.hitbox = Vector3.new(25, 15, 25)
			v3339.name = "Dynamic Katana Crit Timing"
			if t4394.nemesis and v3336 then
				v3339._when = 550
				v3339.ihbc = true
			end
			p889:action(p890, v3339)
			local _lastScheduledAction = p889._lastScheduledAction
			local v3340 = Signal3.new(p889.entity.DescendantAdded)
			p889.tmaid:add(v3340:connect(
				"KatanaCritical_DetectManiKatti",
				((function(c0)
					return (function(h)
					local O = h[0]
					return function(h)
						if not O then
							return
						end
						if h.Name ~= "CLIENT_SOUND_5033483075" then
							return
						end
						O:cancel()
					end
				end)({[0]=c0})
				end)(_lastScheduledAction))
			))
		end

		return f1039
	end

	function t4332.LightningAssault()
		local Action93 = getfenv().Action
		local Mantra14 = getfenv().Mantra

		local function f1040(self, timing)
			local data = Mantra14.data(
				self.entity,
				"Mantra:StrikeLightning{{Lightning Assault}}"
			)
			local stratus = data.stratus
			local cloud = data.cloud
			local distance = self:distance(self.entity)
			local action = Action93.new()
			action._when = math.min(400 + distance * 3, 1500)
			action._type = v193
			action.hitbox = Vector3.new(35, 35, 50 + (stratus * 2 + cloud * 1))
			action.name = string.format("(%.2f) Dynamic Lightning Assault Timing", distance)
			return (self:action(timing, action))
		end

		return f1040
	end

	function t4332.LightningBeam()
		local Action94 = getfenv().Action

		local function f1041(self, timing)
			local humanoid = self.entity:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			local animator = humanoid:FindFirstChildOfClass("Animator")
			if not animator then
				return
			end
			local tracks = animator:GetPlayingAnimationTracks()
			local _ = next
			local v3342 = nil
			while true do
				local t4397
				v3342, t4397 = next(tracks, v3342)
				if v3342 == nil then
					break
				end
				if t4397.Animation.AnimationId == "rbxassetid://7618253833" then
					local v3343 = Action94.new()
					v3343._when = 0
					v3343._type = "Start Block"
					v3343.hitbox = Vector3.new(15, 15, 90)
					v3343.name = "Shared Soul Beam Start"
					self:action(timing, v3343)
					local v3344 = Action94.new()
					v3344._when = 5000
					v3344._type = "End Block"
					v3344.hitbox = Vector3.new(15, 15, 90)
					v3344.name = "Shared Soul Beam End"
					return (self:action(timing, v3344))
				end
			end
			local v3345 = Action94.new()
			v3345._when = 0
			v3345._type = v193
			v3345.hitbox = Vector3.new(15, 15, 90)
			v3345.name = "Dynamic Lightning Beam Timing"
			return (self:action(timing, v3345))
		end

		return f1041
	end

	function t4332.LightningClones()
		local Action95 = getfenv().Action

		local function f1042(self, timing)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if not hrp:WaitForChild("REP_SOUND_5010389678", 0.4) then
				return
			end
			local action = Action95.new()
			action._when = 150
			action._type = v193
			action.hitbox = Vector3.new(12, 12, 12)
			action.name = "Lightning Clones Timing"
			return (self:action(timing, action))
		end

		return f1042
	end

	function t4332.LightningHerCrit()
		local Action96 = getfenv().Action

		local function f1043(self, timing)
			local distance = self:distance(self.entity)
			local action = Action96.new()
			action._when = math.min(300 + distance * 11)
			action._type = v193
			action.hitbox = Vector3.new(20, 25, 55)
			action.name = string.format("(%.2f) Dynamic Lightning HB Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1043
	end

	function t4332.LightningSlash()
		local v3348 = 0
		local v3349 = 0
		local Action97 = getfenv().Action

		local function f1044(self, timing)
			if 3 <= os.clock() - v3349 then
				v3348 = 0
			end
			v3349 = os.clock()
			v3348 = v3348 + 1
			local action = Action97.new()
			if v3348 == 1 then
				return
			end
			if v3348 == 2 then
				action._when = 900
			end
			if v3348 == 3 then
				action._when = 200
			end
			if v3348 == 4 then
				action._when = 200
			end
			action._type = v193
			action.ihbc = true
			action.name = string.format("(%i) Lightning Slash Ferryman Timing", v3348)
			return (self:action(timing, action))
		end

		return f1044
	end

	function t4332.LightningStream()
		local PartTiming18 = getfenv().PartTiming
		local Action98 = getfenv().Action
		local Mantra15 = getfenv().Mantra
		local ProjectileTracker14 = getfenv().ProjectileTracker
		local Defense18 = getfenv().Defense
		local Latency24 = getfenv().Latency

		local function f1045(p901, p902)
			local t4398 = Mantra15.data(
				p901.entity,
				"Mantra:StreamLightning{{Lightning Stream}}"
			)
			local v3351 = t4398.perfect * 26 + t4398.crystal * 24
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1046(p903)
				local v3352
				v3352 = p903.Name == "STREAMPART"
				return v3352
			end

			local v3353 = ProjectileTracker14.new(f1046)
			task.wait(0.3 - Latency24.rtt())
			if p901:distance(p901.entity) <= 8 then
				local v3354 = Action98.new()
				v3354._type = v193
				v3354._when = 300
				v3354.name = "Lightning Stream Close Timing"
				v3354.ihbc = true
				return (p901:action(p902, v3354))
			end
			if p901:distance(p901.entity) <= 16 then
				local v3355 = Action98.new()
				v3355._type = v193
				v3355._when = 400
				v3355.name = "Lightning Stream Close Timing"
				v3355.ihbc = true
				return (p901:action(p902, v3355))
			end
			if p901:distance(p901.entity) <= 24 then
				local v3356 = Action98.new()
				v3356._type = v193
				v3356._when = 500
				v3356.name = "Lightning Stream Mid Timing"
				v3356.ihbc = true
				return (p901:action(p902, v3356))
			end
			if p901:distance(p901.entity) <= 30 then
				local v3357 = Action98.new()
				v3357._type = v193
				v3357._when = 600
				v3357.name = "Lightning Stream Mid Timing"
				v3357.ihbc = true
				return (p901:action(p902, v3357))
			end
			local v3358 = Action98.new()
			v3358._when = 0
			v3358._type = "Start Block"
			v3358.name = "Lightning Stream Part"
			local v3359 = Action98.new()
			v3359._when = 500
			v3359._type = "End Block"
			v3359.name = "Lightning Stream End"
			v3359.ihbc = true
			local t4399 = PartTiming18.new()
			t4399.uhc = true
			t4399.duih = true
			t4399.fhb = false
			t4399.name = "LightningStreamProjectile"
			t4399.hitbox = Vector3.new(55 + v3351, 55 + v3351, 55 + v3351)
			t4399.actions:push(v3358)
			t4399.actions:push(v3359)
			t4399.cbm = true
			Defense18.cdpo(v3353:wait(), t4399)
		end

		return f1045
	end

	function t4332.LionfishBeam()
		local Action99 = getfenv().Action

		local function f1047(self, timing)
			local charging = false
			timing.imb = true
			while task.wait() do
				local v3361, _, _
				_, _, v3361 = self.entity:GetPivot():ToOrientation()
				if not (charging or not (v3361 <= -1.7)) then
					charging = true
				end
				if charging and not (v3361 <= -0.9) then
					local root = self.entity:FindFirstChild("HumanoidRootPart")
					if root then
						local corrupted = root:FindFirstChild("Fog")
						local glacial = self.entity.Name:match("ice")
						local action = Action99.new()
						action._when = 150
						action._type = "Forced Full Dodge"
						action.hitbox = Vector3.new(50, 100, 130)
						action.name = "Lionfish Beam Dodge"
						if glacial then
							action.name = "Glacial Lionfish Beam Dodge"
							action._when = 150
						elseif corrupted then
							action.name = "Corrupted Lionfish Beam Dodge"
							action._when = 150
						end
						return (self:action(timing, action))
					end
				end
			end
		end

		return f1047
	end

	function t4332.LordsSlice()
		local v3363 = getfenv().Action

		local function f1048(self, timing)
			local distance = self:distance(self.entity)
			local action = v3363.new()
			action._when = math.min(375 + distance * 12)
			action._type = v193
			action.hitbox = Vector3.new(70, 70, 70)
			action.name = string.format("(%.2f) Dynamic Lord's Slice Timing", distance)
			return (self:action(timing, action))
		end

		return f1048
	end

	function t4332.MetalBall()
		local v3365 = getfenv().Action
		local Latency25 = getfenv().Latency

		local function f1049(self, timing)
			task.wait(0.5 - Latency25.rtt())
			timing.ieae = true
			timing.iae = true
			local t4400 = self.entity:FindFirstChild("SpikeBall")
			if not t4400 then
				t4400 = self.entity:FindFirstChild("SpikeBall2")
			end
			if not t4400 then
				local v3366 = os.clock()
				while os.clock() < v3366 + 2 do
					t4400 = self.entity:FindFirstChild("SpikeBall")
					if not t4400 then
						t4400 = self.entity:FindFirstChild("SpikeBall2")
					end
					if t4400 then
						break
					end
					task.wait()
				end
			end
			if not t4400 then
				return
			end
			local isBlocking = false
			while task.wait() do
				if not (t4400 and t4400.Parent) then
					local v3368 = v3365.new()
					v3368._when = 0
					v3368._type = "End Block"
					v3368.ihbc = true
					v3368.name = "Metal Ball End"
					return (self:action(timing, v3368))
				end
				if not (isBlocking or 30 <= self:distance(self.entity)) then
					local v3369 = v3365.new()
					v3369._when = 0
					v3369.ihbc = true
					v3369._type = "Start Block"
					v3369.name = "Metal Ball Block"
					self:action(timing, v3369)
					isBlocking = true
				end
			end
		end

		return f1049
	end

	function t4332.MetalKickNormal()
		local v3370 = 0.2
		local v3371 = getfenv().Action
		local v3372 = 50
		local v3373 = 8

		local function f1050(p910, p911)
			task.wait(v3370)
			local entity5 = p910.entity
			local humanoidRootPart39
			if entity5 then
				humanoidRootPart39 = entity5:FindFirstChild("HumanoidRootPart")
			else
				humanoidRootPart39 = entity5
			end
			local FindFirstChildOfClass25
			if entity5 then
				FindFirstChildOfClass25 = entity5:FindFirstChildOfClass("Humanoid")
			else
				FindFirstChildOfClass25 = entity5
			end
			if FindFirstChildOfClass25 then
				FindFirstChildOfClass25 = not (FindFirstChildOfClass25.FloorMaterial == Enum.Material.Air)
			end
			local v3374 = v3371.new()
			v3374._type = v193
			v3374.hitbox = Vector3.new(20, 30, 20)
			if FindFirstChildOfClass25 then
				v3374._when = 400
				v3374.name = "Metal Kick Grounded Parry"
				p910:action(p911, v3374)
			else
				local v3375 = RaycastParams.new()
				local t4401 = { entity5 }
				v3375.FilterDescendantsInstances = t4401
				v3375.FilterType = Enum.RaycastFilterType.Exclude
				local v3376 = false
				while p910.track.IsPlaying and humanoidRootPart39 and humanoidRootPart39.Parent do
					local v3377 = humanoidRootPart39

					local function f1051()
						return (workspace:Raycast(
							v3377.Position,
							Vector3.new(0, -v3372, 0),
							v3375
						))
					end

					local t4402, v3378
					v3378, t4402 = pcall(f1051)
					if v3378 and t4402 and t4402.Distance <= v3373 then
						v3374._when = 100
						v3374.name = "Metal Kick Falling-Ground Parry"
						p910:action(p911, v3374)
						v3376 = true
						break
					end
					task.wait()
				end
				if not v3376 then
					return
				end
			end
			repeat
				task.wait()
			until not p910.track.IsPlaying
			if 1.5 <= p910.track.Speed then
				return
			end
			local v3379 = v3371.new()
			v3379._when = 150
			v3379._type = "Dodge"
			v3379.hitbox = Vector3.new(20, 30, 20)
			v3379.name = "Metal Kick Slow Dodge"
			p910:action(p911, v3379)
		end

		return f1050
	end

	function t4332.MetalRain()
		local ProjectileListener6 = getfenv().ProjectileListener
		local v3380 = getfenv().Action
		local PartTiming19 = getfenv().PartTiming
		local Defense19 = getfenv().Defense
		local v3381 = ProjectileListener6.new("MetalRain")

		local function f1052()
			local function f1053(p912)
				if not (p912.Name == "RodMetalRain" or p912.Name == "RodMetalRain2") then
					return
				end
				local v3382 = v3380.new()
				v3382._when = 200
				v3382._type = v193
				v3382.name = "Metal Rod Part"
				v3382.hitbox = Vector3.new(30, 150, 30)
				local t4403 = PartTiming19.new()
				t4403.uhc = false
				t4403.duih = false
				t4403.fhb = false
				t4403.name = "MetalRodProjectile"
				t4403.imdd = 0
				t4403.imxd = 20
				t4403.actions:push(v3382)
				t4403.cbm = true
				Defense19.cdpo(p912, t4403)
			end

			v3381:connect(f1053)
		end

		return f1052
	end

	function t4332.MetalRush()
		local v3383 = getfenv().Action

		local function f1054(self, timing)
			local distance = self:distance(self.entity)
			local action = v3383.new()
			action._when = math.min(325 + distance * 15)
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 20)
			action.name = string.format("(%.2f) Dynamic Metal Rush Timing", distance)
			return (self:action(timing, action))
		end

		return f1054
	end

	function t4332.MusketM1Two()
		local v3385 = getfenv().Action
		local v3386 = 0.75
		local v3387 = 2
		local Weapon5 = getfenv().Weapon
		local v3388 = 2.2

		local function f1055(p915, p916)
			local Speed3 = p915.track.Speed
			if Speed3 < v3386 then
				return (p915:notify(
					p916,
					"MusketM1Two — speed %.2f below M1 floor %.2f. Looks like the crit; skipping.",
					Speed3,
					v3386
				))
			end
			if v3387 < Speed3 then
				return (p915:notify(
					p916,
					"MusketM1Two — speed %.2f above M1 ceiling %.2f. Unknown variant; skipping.",
					Speed3,
					v3387
				))
			end
			local t4404 = Weapon5.data(p915.entity)
			if not t4404 then
				return (p915:notify(p916, "MusketM1Two — no weapon data."))
			end
			if not p915.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			p916.htype = Enum.PartType.Ball
			p916.fhb = false
			p916.hso = -5
			p916.nvfb = true
			p916.pbfb = true
			p916.ndfb = false
			p916.bfht = 0.3
			p916.dp = false
			p916.pfh = true
			p916.phd = false
			p916.duih = false
			p916.ffh = true
			p916.pfht = 0.5
			p916.phds = 0.6
			repeat
				task.wait()
			until p915.track.Speed ~= Speed3
			local v3389 = 0.15 / p915.track.Speed
			if p915.track.Speed == 0 then
				v3389 = 0.1
			end
			if p915.track.Speed < v3386 then
				return (p915:notify(
					p916,
					"MusketM1Two — settled speed %.2f below M1 floor. Crit late-detected; skipping.",
					p915.track.Speed
				))
			end
			p916.bp = true
			p916.bpd = math.clamp(v3389 * 0.6, 0.15, 0.3)
			p916.bpw = 0.1
			p916.bpf = 0.1
			p916.vfl = true
			p916.drl = true
			p916.bpwTrail = true
			local v3390 = v3385.new()
			v3390._when = v3389 * 1000
			v3390._type = v193
			local v3391 = t4404.length * v3388
			v3390.hitbox = Vector3.new(v3391, v3391, v3391)
			v3390.name = string.format(
				"(%.2f) MusketM1Two — Speed=%.2f Windup=%.0fms",
				t4404.length,
				p915.track.Speed,
				v3389 * 1000
			)
			p915:action(p916, v3390)
		end

		return f1055
	end

	function t4332.NavaeCritical()
		local v3392 = getfenv().Action

		local function f1056(self, timing)
			local action = v3392.new()
			action._when = 700
			action._type = v193
			action.hitbox = Vector3.new(10, 10, 15)
			action.name = "Static Navae Critical"
			return (self:action(timing, action))
		end

		return f1056
	end

	function t4332.NeedleBarrage()
		local PartTiming20 = getfenv().PartTiming
		local v3394 = getfenv().Action
		local ProjectileTracker15 = getfenv().ProjectileTracker
		local Defense20 = getfenv().Defense
		local Latency26 = getfenv().Latency

		local function f1057(p919, p920)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1058(p921)
				local v3395
				v3395 = p921.Name == "MetalRod2"
				return v3395
			end

			local v3396 = ProjectileTracker15.new(f1058)
			task.wait(0.4 - Latency26.rtt())
			if p919:distance(p919.entity) <= 25 then
				local v3397 = v3394.new()
				v3397._type = v193
				v3397._when = 0
				v3397.name = "Needle Barrage Close Timing"
				v3397.fhb = false
				v3397.ihbc = true
				return (p919:action(p920, v3397))
			end
			local v3398 = v3394.new()
			v3398._when = 0
			v3398._type = v193
			v3398.name = "Needle Barrage Part"
			local t4405 = PartTiming20.new()
			t4405.uhc = true
			t4405.duih = true
			t4405.fhb = true
			t4405.name = "NeedleBarrageProjectile"
			t4405.hitbox = Vector3.new(12, 12, 51)
			t4405.actions:push(v3398)
			t4405.cbm = true
			Defense20.cdpo(v3396:wait(), t4405)
		end

		return f1057
	end

	function t4332.OwlDisperse()
		local Logger2 = getfenv().Logger
		local RepeatInfo4 = getfenv().RepeatInfo
		local Latency27 = getfenv().Latency

		local function f1059(p922, p923)
			local owner2 = p922.owner
			if not owner2 then
				return
			end
			local Duration = p922.data.Duration
			if not Duration then
				return
			end

			local function f1060(_, p924)
				if Duration + 0.4 <= os.clock() - p924.start then
					return (Logger2.warn(
						"(%.2f) Stopping RPUE '%s' because we've went past the duration.",
						Duration,
						p923.name
					))
				end
				return true
			end

			p922:hook("rc", f1060)
			p923.fhb = false
			p923.ndfb = true
			p923.rpue = true
			p923._rsd = Duration / 2.5 * 1000
			p923._rpd = 250
			p923.imxd = 120
			p923.imdd = 0
			p922:srpue(
				owner2,
				p923,
				(RepeatInfo4.new(p923, Latency27.rdelay(), p922:uid(10)))
			)
		end

		return f1059
	end

	function t4332.ParasolTendrils()
		local PartTiming21 = getfenv().PartTiming
		local Defense21 = getfenv().Defense
		local v3399 = getfenv().Action
		local TaskSpawner4 = getfenv().TaskSpawner
		local Latency28 = getfenv().Latency
		local players31 = game:GetService("Players")

		local function f1061(p925)
			local v3400 = players31.LocalPlayer
			if v3400 then
				v3400 = players31.LocalPlayer.Character
			end
			if not v3400 then
				return false
			end
			local humanoidRootPart40 = v3400:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart40 then
				return false
			end
			local v3401
			v3401 = p925.CFrame.UpVector:Dot((humanoidRootPart40.Position - p925.Position).Unit) < -0.75
			return v3401
		end

		local function f1062(p926, p927)
			local part3 = p926.part
			if not part3 then
				return
			end
			if not part3.Name:match("ParaHook") then
				return
			end
			local v3402 = false
			local v3403 = os.clock()
			while os.clock() - v3403 < 1 do
				if not part3.Parent then
					return
				end
				if f1061(part3) then
					v3402 = true
					break
				end
				task.wait()
			end
			if not v3402 then
				return
			end
			local v3404 = os.clock()
			if p926:distance(part3) <= 100 then
				local v3405 = v3404 - v3403

				local function f1063()
					task.wait(math.max(0, 1.35 - Latency28.rtt() - v3405))
					local v3406 = v3399.new()
					v3406._when = 0
					v3406._type = v193
					v3406.ihbc = true
					v3406.name = "Parasol Tendril Close Parry"
					p926:action(p927, v3406)
				end

				TaskSpawner4.spawn("ParasolTendrilClose", f1063)
				return
			end
			local v3407 = v3399.new()
			v3407._when = 0
			v3407._type = v193
			v3407.ihbc = true
			v3407.name = "Parasol Tendril Parry"
			local t4406 = PartTiming21.new()
			t4406.uhc = true
			t4406.duih = true
			t4406.fhb = false
			t4406.name = "Parasol Tendril"
			t4406.hitbox = Vector3.new(25, 200, 25)
			t4406.actions:push(v3407)
			t4406.cbm = true
			Defense21.cdpo(part3, t4406)
		end

		return f1062
	end

	function t4332.PrecisionCuts()
		local v3408 = getfenv().Action

		local function f1064(p928, p929)
			p929.drl = true
			p929.ffh = true
			p929.fhb = true
			local items16 = table.create(3)
			local t4407 = {
				when = 400,
				hitbox = Vector3.new(14, 15, 22),
				name = "Precision Cuts Hit 1 (500ms)"
			}
			local t4408 = {
				when = 500,
				hitbox = Vector3.new(14, 15, 22),
				name = "Precision Cuts Hit 2 (620ms)"
			}
			local t4409 = {
				when = 600,
				hitbox = Vector3.new(14, 15, 22),
				name = "Precision Cuts Hit 3 (800ms)"
			}
			items16[1] = t4407
			items16[2] = t4408
			items16[3] = t4409
			local f1065 = nil
			if p929.iapf then
				f1065 = function(humanoidRootPart41, p930)
					if humanoidRootPart41 then
						humanoidRootPart41 = humanoidRootPart41:FindFirstChild("HumanoidRootPart")
					end
					if humanoidRootPart41 then
						return humanoidRootPart41.CFrame * CFrame.new(0, 0, -p930.hitbox.Z / 2)
					end
					return nil
				end
			end
			for _, value55 in ipairs(items16) do
				local v3409 = v3408.new()
				v3409._when = value55.when
				v3409._type = v193
				v3409.hitbox = value55.hitbox
				v3409.name = value55.name
				if f1065 then
					v3409.resolveCFrame = f1065
				end
				p928:action(p929, v3409)
			end
		end

		return f1064
	end

	function t4332.PressureBlast()
		local v3410 = getfenv().Action
		local Mantra16 = getfenv().Mantra

		local function f1066(self, timing)
			local data = Mantra16.data(
				self.entity,
				"Mantra:StrongPunchWeaponHeavy{{Pressure Blast}}"
			)
			local range = data.magnifying * 1.5 + data.glass * 1
			timing.pfh = true
			local distance = self:distance(self.entity)
			local v3412 = v3410.new()
			v3412._when = 500
			if 8 <= distance then
				v3412._when = 550
			end
			if 18 < distance then
				v3412._when = 650
			end
			v3412._type = "Start Block"
			v3412.hitbox = Vector3.new(30 + range, 20 + range, 50 + range)
			v3412.name = string.format("(%.2f) Dynamic Pressure Blast Timing", distance)
			self:action(timing, v3412)
			local v3413 = v3410.new()
			v3413._when = 1400
			v3413._type = "End Block"
			v3413.ihbc = true
			v3413.name = string.format("(%.2f) Dynamic Pressure Blast Timing", distance)
			return (self:action(timing, v3413))
		end

		return f1066
	end

	function t4332.PrimadonGrab()
		local v3414 = getfenv().Action

		local function f1067(self, timing)
			if not self.entity:FindFirstChildOfClass("Humanoid") then
				return
			end
			local action = v3414.new()
			action._when = 900
			action._type = "Forced Full Dodge"
			action.hitbox = Vector3.new(80, 250, 80)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1067
	end

	function t4332.PrimadonKick()
		local v3416 = getfenv().Action

		local function f1068(self, timing)
			local action = v3416.new()
			action._when = 855 / self.track.Speed
			action._type = "Dodge"
			action.hitbox = Vector3.new(80, 250, 80)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1068
	end

	function t4332.PrimadonMidPunch()
		local v3418 = getfenv().Action

		local function f1069(self, timing)
			local action = v3418.new()
			action._when = 672.0000000000001 / self.track.Speed
			action._type = v193
			action.hitbox = Vector3.new(80, 250, 80)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1069
	end

	function t4332.PrimadonPunch()
		local v3420 = getfenv().Action

		local function f1070(self, timing)
			local action = v3420.new()
			action._when = 735 / self.track.Speed
			action._type = v193
			action.hitbox = Vector3.new(80, 250, 80)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1070
	end

	function t4332.PrimadonStomp()
		local v3422 = getfenv().Action

		local function f1071(self, timing)
			local action = v3422.new()
			action._when = 907.5 / self.track.Speed
			action._type = v193
			local hitbox = Vector3.new(50, 250, 50)
			if self.entity.Name:match(".monkyking") then
				hitbox = Vector3.new(80, 250, 80)
			end
			action.hitbox = hitbox
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1071
	end

	function t4332.PrimadonTripleStomp()
		local v3425 = getfenv().Action

		local function f1072(self, timing)
			local t4411 = { 800, 1400, 2050 }
			local humanoid = self.entity:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			if self.entity.Name:match(".monkyking") and 1.5 <= self.track.Speed and
				self.track.Speed <= 1.7 then
				t4411 = { 600, 1000, 1400 }
			end
			if self.entity.Name:match(".monkyking") and 1.7 <= self.track.Speed and
				self.track.Speed <= 2.15 then
				t4411 = { 500, 900, 1400 }
			end
			for index34 = 1, 3 do
				local action = v3425.new()
				local v3426 = t4411[index34]
				if not v3426 then
					v3426 = 0
				end
				action._when = v3426
				action._type = v193
				local hitbox = Vector3.new(50, 250, 50)
				if self.entity.Name:match(".monkyking") then
					hitbox = Vector3.new(80, 250, 80)
				end
				action.hitbox = hitbox
				action.name = string.format(
					"(%.2f) Dynamic Primadon Timing",
					self.track.Speed
				)
				if humanoid.Health <= humanoid.MaxHealth / 2 then
					action._when = action._when / 1.25
				end
				self:action(timing, action)
			end
		end

		return f1072
	end

	function t4332.PromDraw()
		local v3428 = getfenv().Action

		local function f1073(self, timing)
			local distance = self:distance(self.entity)
			local action = v3428.new()
			action._when = math.min(330 + distance * 4)
			action._type = v193
			action.name = string.format("(%.2f) Dynamic Prominence Draw Timing", distance)
			return (self:action(timing, action))
		end

		return f1073
	end

	function t4332.PumpkinThrow()
		local PartTiming22 = getfenv().PartTiming
		local v3430 = getfenv().Action
		local ProjectileTracker16 = getfenv().ProjectileTracker
		local Defense22 = getfenv().Defense
		local Latency29 = getfenv().Latency

		local function f1074(p947, p948)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1075(p949)
				return (p949.Name:match("PumpkinProjectile"))
			end

			local v3431 = ProjectileTracker16.new(f1075)
			task.wait(0.5 - Latency29.rtt())
			if p947:distance(p947.entity) <= 20 then
				local v3432 = v3430.new()
				v3432._type = v193
				v3432._when = 0
				v3432.name = "Pumpkin Throw Close Timing"
				v3432.ihbc = true
				return (p947:action(p948, v3432))
			end
			local v3433 = v3430.new()
			v3433._when = 0
			v3433._type = v193
			v3433.name = "Pumpkin Throw Part"
			local t4413 = PartTiming22.new()
			t4413.uhc = true
			t4413.duih = true
			t4413.fhb = false
			t4413.name = "PumpinProjectile"
			t4413.hitbox = Vector3.new(30, 30, 40)
			t4413.actions:push(v3433)
			t4413.cbm = true
			Defense22.cdpo(v3431:wait(), t4413)
		end

		return f1074
	end

	function t4332.PyreKeeperCritSliding()
		local v3434 = getfenv().Action

		local function f1076(self, timing)
			local distance = self:distance(self.entity)
			local action = v3434.new()
			action._when = 400
			if 22 <= distance then
				action._when = 550
			end
			if 28 <= distance then
				action._when = 700
			end
			if 32 <= distance then
				action._when = 720
			end
			if 36 <= distance then
				action._when = 770
			end
			if 38 <= distance then
				action._when = 780
			end
			if 40 <= distance then
				action._when = 810
			end
			if 42 <= distance then
				action._when = 840
			end
			action._type = v193
			action.hitbox = Vector3.new(25, 20, 50)
			action.name = string.format(
				"(%.2f) Dynamic Pyre Keeper Sliding Crit Timing",
				distance
			)
			return (self:action(timing, action))
		end

		return f1076
	end

	function t4332.RailbladeCrit()
		local v3436 = getfenv().Action

		local function f1077(self, timing)
			timing.duih = false
			timing.fhb = false
			local v3437 = v3436.new()
			v3437._when = 350
			v3437._type = v193
			v3437.hitbox = Vector3.new(20, 20, 25)
			v3437.name = string.format(
				"(1) (%.2f) Dynamic Railblade Crit Timing",
				self.track.Speed
			)
			self:action(timing, v3437)
			repeat
				task.wait()
			until 0.5 <= self.track.TimePosition or not self.track.IsPlaying
			if not self.track.IsPlaying then
				return
			end
			timing.duih = true
			timing.hitbox = Vector3.new(20, 15, 20)
			timing.fhb = true
			local v3438 = v3436.new()
			v3438._when = 0
			v3438._type = v193
			v3438.name = string.format(
				"(2) (%.2f) Dynamic Railblade Crit Timing",
				self.track.Speed
			)
			self:action(timing, v3438)
		end

		return f1077
	end

	function t4332.RapidPunches()
		local v3439 = getfenv().Action
		local Timing4 = getfenv().Timing
		local Waiter2 = getfenv().Waiter
		local Configuration2 = getfenv().Configuration
		local QueuedBlocking2 = getfenv().QueuedBlocking
		local StateListener = getfenv().StateListener
		local players32 = game:GetService("Players")
		local replicatedStorage14 = game:GetService("ReplicatedStorage")

		local function f1078(...)
			if StateListener then
				local cparry = StateListener.cparry
				if cparry then
					local v3440, v3441
					v3441, v3440 = cparry(StateListener.cparry)
					if v3441 then
						return v3440
					end
				end
			end
			local effectReplicator26 = replicatedStorage14:FindFirstChild("EffectReplicator")
			if not effectReplicator26 then
				return true
			end
			local t4414, v3442
			v3442, t4414 = pcall(p684, effectReplicator26)
			if v3442 and t4414 then
				local FindEffect10 = t4414.FindEffect
				local v3443 = FindEffect10
				if FindEffect10 then
					v3443 = nil

					local function f1079()
						v3443 = t4414:FindEffect("ParryCool")
					end

					;pcall(f1079)  -- FIX: decompiler lost the pcall callee
					return not v3443
				end
			end
			return true
		end

		local v3444 = Vector3.new(16, 10, 18)

		local function f1080(p954, p955)
			local humanoid5 = p954.entity:FindFirstChild("Humanoid")
			if not humanoid5 then
				return
			end
			local humanoidRootPart42 = p954.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart42 then
				return
			end
			local animator2 = humanoid5:FindFirstChild("Animator")
			if not animator2 then
				return
			end
			if humanoidRootPart42:WaitForChild("REP_SOUND_6323221579", 0.1) then
				local v3445 = Timing4.new()
				v3445.fhb = false
				v3445.duih = false
				v3445.rpue = false
				v3445.imxd = 175
				v3445.name = "RadiantKick"
				v3445.iae = true
				v3445.cbm = true
				local v3446 = v3439.new()
				v3446._when = 500
				v3446._type = v193
				v3446.hitbox = Vector3.new(100, 100, 100)
				v3446.name = "Radiant Kick Shared"
				return (p954:action(v3445, v3446))
			end
			p955.fhb = true
			p955._rsd = 0
			p955._rpd = 600
			p955.duih = true
			p955.rpue = true
			p955.iae = true
			p955.ieae = true
			p955.mat = 500
			if not (p955.hitbox and
				not (p955.hitbox.X == 0 and p955.hitbox.Y == 0 and p955.hitbox.Z == 0)) then
				p955.hitbox = v3444
			end
			local v3447 = Waiter2.fet("rbxassetid://8150846354", animator2)
			if not v3447 then
				return
			end
			local _rpd = p955._rpd
			if not _rpd then
				_rpd = 400
			end
			local _rsd = p955._rsd
			if not _rsd then
				_rsd = 0
			end
			local v3448 = _rsd / 1000
			local v3449 = _rpd / 1000

			local function f1081()
				if 0 < v3448 then
					task.wait(v3448)
				end
				local v3450 = nil
				if Configuration2.expectToggleValue("EnableVisualizations") == true then
					v3450 = Instance.new("Part")
					v3450.Name = "RapidPunches_Hitbox"
					v3450.Anchored = true
					v3450.CanCollide = false
					v3450.CanQuery = false
					v3450.CanTouch = false
					v3450.CastShadow = false
					v3450.Material = Enum.Material.ForceField
					v3450.Shape = Enum.PartType.Block
					v3450.Transparency = 0.4
					v3450.Parent = workspace
				end
				local v3451 = 0
				local v3452 = 0
				local v3453, v3454, v3455
				while v3447.IsPlaying do
					local t4415 = p954.entity
					if t4415 then
						t4415 = p954.entity:FindFirstChild("HumanoidRootPart")
					end
					if not t4415 then
						break
					end
					local v3456 = players32.LocalPlayer
					if v3456 then
						v3456 = players32.LocalPlayer.Character
					end
					if v3456 then
						local t4416 = { v3456 }
						v3456 = t4416
					end
					if not v3456 then
						v3456 = {}
					end
					local hitbox4 = p955.hitbox
					local hitbox5 = p954:hitbox(
						t4415.CFrame,
						p955.fhb,
						p955.hso,
						hitbox4,
						v3456,
						Enum.PartType.Block
					)
					if v3450 then
						v3450.CFrame = t4415.CFrame
						v3450.Size = hitbox4
						if hitbox5 then
							v3455 = Color3.fromRGB(0, 255, 0)
						else
							v3455 = hitbox5
						end
						if not v3455 then
							v3455 = Color3.fromRGB(255, 0, 0)
						end
						v3450.Color = v3455
					end
					if hitbox5 then
						v3454 = v3449 <= os.clock() - v3451
						local v3457 = f1078()
						if v3457 and v3454 then
							v3451 = os.clock()
							local v3458 = v3439.new()
							v3458._when = 0
							v3458._type = v193
							v3458.ihbc = true
							v3458.hitbox = hitbox4
							v3458.name = "Rapid Punches (polled)"
							p954:action(p955, v3458)
						else
							QueuedBlocking2.invoke(
								QueuedBlocking2.BLOCK_TYPE_NORMAL,
								"Defender_BlockFallback",
								0.5
							)
							local v3459 = os.clock()
							if v3452 then
								v3453 = v3452
							else
								v3453 = 0
							end
							if 0.5 <= v3459 - v3453 then
								v3452 = os.clock()
								local v3460 = not v3457 and "ParryCool" or "rate-limit"
								local v3461 = v3460

								local function f1082()
									p954:notify(p955, "Rapid Punches → block fallback (%s)", v3461)
								end

								pcall(f1082)
							end
						end
					end
					task.wait()
				end
				QueuedBlocking2.stop("Defender_BlockFallback")
				if p954.hmaid and p954.hmaid.clean then
					local function f1083()
						p954.hmaid:clean()
					end

					pcall(f1083)
				end
				local v3462 = v3450
				if v3450 then
					local function f1084()
						v3462:Destroy()
					end

					pcall(f1084)
				end
			end

			task.spawn(f1081)
		end

		return f1080
	end

	function t4332.RapidSlashes()
		local v3463 = getfenv().Action
		local Mantra17 = getfenv().Mantra

		local function f1085(self, timing)
			local data = Mantra17.data(self.entity, "Mantra:DashWeaponLight{{Rapid Slashes}}")
			local range = data.perfect * 2 + data.crystal * 1
			local action = v3463.new()
			action._when = 450
			action._type = v193
			action.hitbox = Vector3.new(60 + range, 50, 60 + range)
			action.name = "Dynamic Rapid Slashes Timing"
			timing.fhb = false
			timing.hitbox = action.hitbox
			self:action(timing, action)
		end

		return f1085
	end

	function t4332.RatKingSlashDash()
		local v3465 = getfenv().Action

		local function f1086(self, timing)
			local distance = self:distance(self.entity)
			local v3466 = v3465.new()
			v3466._when = 580
			v3466._type = v193
			v3466.hitbox = Vector3.new(40, 40, 40)
			v3466.name = string.format("(%.2f) Rat King Slash (1)", distance)
			self:action(timing, v3466)
			local v3467 = v3465.new()
			v3467._when = 1390
			v3467._type = v193
			v3467.hitbox = Vector3.new(40, 40, 40)
			v3467.name = string.format("(%.2f) Rat King Slash (2)", distance)
			self:action(timing, v3467)
			local v3468 = v3465.new()
			v3468._when = math.min(2300 + distance * 8)
			v3468._type = v193
			v3468.hitbox = Vector3.new(50, 50, 50)
			v3468.name = string.format("(%.2f) Dynamic Rat King Dash (3)", distance)
			return (self:action(timing, v3468))
		end

		return f1086
	end

	function t4332.RatKingTurnDash()
		local v3469 = getfenv().Action

		local function f1087(self, timing)
			local distance = self:distance(self.entity)
			local action = v3469.new()
			action._when = math.min(350 + distance * 6)
			action._type = v193
			action.hitbox = Vector3.new(50, 40, 50)
			action.name = string.format("(%.2f) Dynamic Rat King Turn Dash", distance)
			return (self:action(timing, action))
		end

		return f1087
	end

	function t4332.RegentGrab()
		local v3471 = getfenv().Action

		local function f1088(self, timing)
			local action = v3471.new()
			action._when = 600
			action._type = "Dodge"
			action.hitbox = Vector3.new(500, 500, 500)
			action.name = string.format("(%.2f) Lord Regent Grab Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1088
	end

	function t4332.RegentGrapple()
		local v3473 = getfenv().Action
		local Finder3 = getfenv().Finder
		local players33 = game:GetService("Players")
		if not _G.RegentStringState then
			local _G2 = _G
			local t4419 = { firstTime = nil, count = 0 }
			_G2.RegentStringState = t4419
		end
		local RegentStringState = _G.RegentStringState

		local function f1089(self, timing)
			if not RegentStringState.firstTime then
				RegentStringState.firstTime = os.clock()
				RegentStringState.count = 0
				return
			end
			RegentStringState.count = RegentStringState.count + 1
			if RegentStringState.count == 10 then
				local speed = players33.LocalPlayer.Character
				if speed then
					speed = speed:FindFirstChild("HumanoidRootPart")
				end
				if speed then
					local v3474 = os.clock()
					while task.wait() and not (3 < os.clock() - v3474) do
						local v3475 = Finder3.entity("lordregent")
						if v3475 then
							local humanoidRootPart43 = v3475:FindFirstChild("HumanoidRootPart")
							if humanoidRootPart43 then
								local Magnitude16 = (speed.Position - humanoidRootPart43.Position).Magnitude
								if Magnitude16 <= 10 then
									local v3476 = v3473.new()
									v3476._type = v193
									v3476._when = 50
									v3476.ihbc = true
									v3476.name = string.format(
										"Regent String Grapple (dist: %.1f)",
										Magnitude16
									)
									RegentStringState.firstTime = nil
									RegentStringState.count = 0
									return (self:action(timing, v3476))
								end
							end
						end
					end
				end
				RegentStringState.firstTime = nil
				RegentStringState.count = 0
			end
		end

		return f1089
	end

	function t4332.Revenge()
		local v3477 = getfenv().Action
		local Mantra18 = getfenv().Mantra
		local Latency30 = getfenv().Latency

		local function f1090(self, timing)
			timing.iae = true
			timing.ieae = true
			local v3478 = os.clock()
			while not (self.track and 0.18 <= self.track.TimePosition or
				10 < os.clock() - v3478) do
				task.wait()
			end
			local data = Mantra18.data(self.entity, "Mantra:RevengeAgility{{Revenge}}")
			local v3479 = data.rush * 12.2
			local v3480 = data.drift * 6.2
			timing.ffh = true
			local _ = math.max
			local v3481 = self.track and self.track.Speed or 1
			local v3482 = math.max(v3481, 0.1)
			local v3483 = v3477.new()
			v3483._when = math.max(0, math.floor(300 / v3482 - Latency30.rtt() * 1000))
			v3483._type = v193
			v3483.hitbox = Vector3.new(15, 15, 34 + (v3479 + v3480))
			v3483.name = string.format("(%.2f) Dynamic Revenge Timing", v3482)
			timing.bp = true
			timing.bpd = 0.2
			timing.bpw = 0.3
			self:action(timing, v3483)
		end

		return f1090
	end

	function t4332.RifleGunMotif()
	end

	function t4332.RifleSpear()
		local v3484 = getfenv().Action
		local Weapon6 = getfenv().Weapon

		local function f1091(self, timing)
			local v3485 = Weapon6.handWeapon(self.entity)
			if not v3485 then
				return
			end
			if v3485:GetAttribute("WeaponName") == "Rifle Spear" then
				local action = v3484.new()
				action._when = 370
				action._type = v193
				action.hitbox = Vector3.new(14, 14, 20)
				action.name = "Rifle Spear Critical"
				self:action(timing, action)
			end
		end

		return f1091
	end

	function t4332.RifleSpearCrit()
		local v3487 = getfenv().Action
		local Weapon7 = getfenv().Weapon

		local function f1092(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local v3488 = Weapon7.handWeapon(self.entity)
			if not v3488 then
				return
			end
			if v3488:GetAttribute("WeaponName") == "Kyrsieger" then
				return
			end
			local action = v3487.new()
			action._when = 370
			action._type = v193
			action.hitbox = Vector3.new(14, 11, 20)
			action.name = "Rifle Spear Crit Timing"
			return (self:action(timing, action))
		end

		return f1092
	end

	function t4332.RisingFlame()
		local v3490 = getfenv().Action
		local Mantra19 = getfenv().Mantra

		local function f1093(self, timing)
			local data = Mantra19.data(self.entity, "Mantra:RisingSlashFire{{Rising Flame}}")
			local v3491 = data.stratus * 12 + data.cloud * 12
			local action = v3490.new()
			action._when = 400
			action._type = v193
			action.hitbox = Vector3.new(30 + v3491, 25, 30 + v3491)
			action.name = "Dynamic Rising Flame Timing"
			self:action(timing, action)
		end

		return f1093
	end

	function t4332.RisingShadow()
		local PartTiming23 = getfenv().PartTiming
		local v3493 = getfenv().Action
		local Mantra20 = getfenv().Mantra
		local ProjectileTracker17 = getfenv().ProjectileTracker
		local Defense23 = getfenv().Defense
		local TaskSpawner5 = getfenv().TaskSpawner
		local Latency31 = getfenv().Latency

		local function f1094(p974, p975)
			p975.forced = true

			local function f1095()
				local t4423 = Mantra20.data(
					p974.entity,
					"Mantra:RisingSlashShadow{{Rising Shadow}}"
				)
				local v3494 = t4423.rush * 3 + t4423.drift * 2
				if not workspace:FindFirstChild("Thrown") then
					return
				end

				local function f1096(p976)
					local v3495
					v3495 = p976.Name == "TRACKER"
					if not v3495 then
						v3495 = p976.Name == "Projectile"
					end
					if not v3495 then
						v3495 = p976.Name == "ShadowCircle"
					end
					return v3495
				end

				local v3496 = ProjectileTracker17.new(f1096)
				task.wait(math.max(0, 0.5 - Latency31.rtt()))
				if p974:distance(p974.entity) <= 15 then
					local v3497 = v3493.new()
					v3497._type = v193
					v3497._when = 150
					v3497.name = "Rising Shadow Close Timing"
					v3497.ihbc = true
					v3497.fhb = true
					return (p974:action(p975, v3497))
				end
				local v3498 = v3493.new()
				v3498._when = 75
				v3498._type = v193
				v3498.name = "Rising Shadow Part"
				local t4424 = PartTiming23.new()
				t4424.uhc = true
				t4424.duih = true
				t4424.fhb = true
				t4424.name = "RisingShadowProjectile"
				t4424.hitbox = Vector3.new(22 + v3494, 22 + v3494, 22 + v3494)
				t4424.actions:push(v3498)
				t4424.cbm = true
				Defense23.cdpo(v3496:wait(), t4424)
			end

			TaskSpawner5.spawn("Module_RisingShadow", f1095)
		end

		return f1094
	end

	function t4332.RisingThunder()
		local v3499 = getfenv().Action
		local Timing5 = getfenv().Timing
		local PartTiming24 = getfenv().PartTiming
		local Defense24 = getfenv().Defense
		local Latency32 = getfenv().Latency

		local function f1097(p977, p978)
			local distance38 = p977:distance(p977.entity)

			local function f1098()
				local workspace2 = workspace
				local thrown8 = workspace2:FindFirstChild("Thrown")
				local v3500 = workspace2
				if not thrown8 then
					return
				end
				v3500 = nil

				local function f1099(p979)
					if p979.Name ~= "BoltModel" then
						return
					end
					if v3500 then
						return
					end
					local endPart = p979:WaitForChild("End", 1)
					if not (endPart and endPart:IsA("BasePart")) then
						return
					end
					local t4425 = game:GetService("Players").LocalPlayer.Character
					if t4425 then
						t4425 = game:GetService("Players").LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					end
					if not t4425 then
						return
					end
					if 50 < (endPart.Position - t4425.Position).Magnitude then
						return
					end
					v3500 = endPart
				end

				local Connect8 = thrown8.ChildAdded:Connect(f1099)
				repeat
					task.wait()
				until v3500
				Connect8:Disconnect()
				local v3501 = v3499.new()
				v3501._when = 600
				v3501._type = v193
				v3501.name = string.format("(%.2f) Rising Thunder Bolt", distance38)
				local t4426 = PartTiming24.new()
				t4426.uhc = true
				t4426.duih = true
				t4426.fhb = true
				t4426.name = "BoltEnd"
				t4426.hitbox = Vector3.new(30, 50, 30)
				t4426.actions:push(v3501)
				t4426.cbm = true
				Defense24.cdpo(v3500, t4426)
			end

			task.spawn(f1098)
			local v3502 = Timing5.new()
			v3502.hitbox = Vector3.new(15, 15, 15)
			v3502.fhb = true
			local v3503 = v3499.new()
			v3503._when = 450 + distance38
			v3503._type = v193
			v3503.hitbox = Vector3.new(15, 15, 15)
			v3503.name = string.format("(%.2f) Rising Thunder Scout Parry", distance38)
			p977:action(v3502, v3503)
			task.wait(math.max(0.42 - Latency32.rtt(), 0))
			p978.fhb = true
			p978.hitbox = Vector3.new(20, 20, 20)
			p978.bp = true
			p978.bpd = 0.2
			p978.bpw = 0.3
			local v3504 = v3499.new()
			v3504._when = 250
			v3504._type = v193
			v3504.hitbox = Vector3.new(20, 20, 20)
			v3504.name = string.format("(%.2f) Rising Thunder Timing", distance38)
			return (p977:action(p978, v3504))
		end

		return f1097
	end

	function t4332.RocketLance()
		local v3505 = getfenv().Action

		local function f1100(self, timing)
			local distance = self:distance(self.entity)
			local action = v3505.new()
			action._when = 300
			action._type = v193
			action.hitbox = Vector3.new(20, 16, 26)
			action.name = string.format("(%.2f) Static Rocket Lance Timing", distance)
			return (self:action(timing, action))
		end

		return f1100
	end

	function t4332.Rockmaller()
		local v3507 = getfenv().Action

		local function f1101(self, timing)
			local distance = self:distance(self.entity)
			local action = v3507.new()
			action._when = 350
			if 11 <= distance then
				action._when = math.min(225 + distance * 26)
			end
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 25)
			action.name = string.format("(%.2f) Dynamic Rockmaller Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1101
	end

	function t4332.RockmallerAerial()
		local v3509 = getfenv().Action

		local function f1102(self, timing)
			local distance = self:distance(self.entity)
			local action = v3509.new()
			action._when = 400
			if 11 <= distance then
				action._when = 580
			end
			if 15 <= distance then
				action._when = 600
			end
			if 24 <= distance then
				action._when = 620
			end
			if 30 <= distance then
				action._when = 610
			end
			if 45 <= distance then
				action._when = 680
			end
			action._type = v193
			action.hitbox = Vector3.new(18, 70, 50)
			action.name = string.format("(%.2f) Dynamic Rockmaller Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1102
	end

	function t4332.SanguineDive()
		local v3511 = getfenv().Action

		local function f1103(self, timing)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if not hrp:FindFirstChild("REP_SOUND_2786917519") then
				return
			end
			local action = v3511.new()
			action._when = 0
			action._type = v193
			action.hitbox = Vector3.new(19, 14, 12)
			action.name = "Sanguine Dive Timing"
			self:action(timing, action)
		end

		return f1103
	end

	function t4332.ScarletCannon()
		local ProjectileListener7 = getfenv().ProjectileListener
		local v3513 = getfenv().Action
		local PartTiming25 = getfenv().PartTiming
		local Defense25 = getfenv().Defense
		local v3514 = ProjectileListener7.new("ScarletCannon")

		local function f1104()
			local function f1105(p988)
				if p988.Name ~= "sphereinner" then
					return
				end
				local v3515 = v3513.new()
				v3515._when = 0
				v3515._type = v193
				v3515.name = "Scarlet Cannon Part"
				v3515.ihbc = true
				local t4427 = PartTiming25.new()
				t4427.uhc = true
				t4427.duih = true
				t4427.fhb = false
				t4427.name = "ScarletCannonProjectile"
				t4427.hitbox = Vector3.new(20, 20, 80)
				t4427.imdd = 0
				t4427.imxd = 100
				t4427.actions:push(v3515)
				t4427.cbm = true
				Defense25.cdpo(p988, t4427)
			end

			v3514:connect(f1105)
		end

		return f1104
	end

	function t4332.Scythe()
		local v3516 = getfenv().Action

		local function f1106(self, timing)
			local distance = self:distance(self.entity)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if not hrp:WaitForChild("REP_SOUND_15776883341", 0.1) then
				timing.duih = false
				timing.pfh = false
				local v3517 = v3516.new()
				v3517._when = 300
				v3517._type = v193
				v3517.hitbox = Vector3.new(16, 12, 16)
				v3517.name = "Scythe Timing"
				return (self:action(timing, v3517))
			end
			timing.duih = true
			timing.pfh = true
			local v3518 = v3516.new()
			v3518._when = 350 + distance * 18
			v3518._type = v193
			v3518.hitbox = Vector3.new(20, 15, 15)
			v3518.name = "(1) Blood Scythe Timing"
			self:action(timing, v3518)
			local v3519 = v3516.new()
			v3519._when = 500
			v3519._type = v193
			v3519.hitbox = Vector3.new(20, 15, 30)
			v3519.name = "(2) Blood Scythe Timing"
			return (self:action(timing, v3519))
		end

		return f1106
	end

	function t4332.Shadestep()
		local v3520 = getfenv().Action

		local function f1107(p991, p992)
			p992.iae = true
			p992.ieae = true
			local t4428 = p991.entity
			if t4428 then
				t4428 = p991.entity:FindFirstChild("HumanoidRootPart")
			end
			local v3521 = nil
			if not t4428 then
				return
			end
			v3521 = false

			local function f1108()
				if v3521 then
					return
				end
				v3521 = true
				local v3522 = v3520.new()
				v3522._when = 0
				v3522._type = v193
				v3522.hitbox = Vector3.new(20, 20, 20)
				v3522.ihbc = true
				v3522.name = "Shadestep Audio Parry"
				p991:action(p992, v3522)
			end

			local REP_SOUND_2786917519 = "REP_SOUND_2786917519"

			local function f1109(p993)
				local v3523
				v3523 = p993.Name == REP_SOUND_2786917519
				if v3523 then
					v3523 = p993.ClassName == "AudioPlayer"
				end
				return v3523
			end

			local v3524, v3525, f1110
			f1110, v3525, v3524 = ipairs(t4428:GetDescendants())
			local Connect9
			while true do
				local v3526
				v3524, v3526 = f1110(v3525, v3524)
				Connect9 = f1110
				if v3524 == nil then
					break
				end
				if f1109(v3526) then
					f1108()
					return
				end
			end
			Connect9 = nil

			local function f1111(p994)
				if not f1109(p994) then
					return
				end
				if Connect9 then
					Connect9:Disconnect()
					Connect9 = nil
				end
				f1108()
			end

			Connect9 = t4428.DescendantAdded:Connect(f1111)

			local function f1112()
				if Connect9 then
					Connect9:Disconnect()
					Connect9 = nil
				end
			end

			task.delay(5, f1112)
		end

		return f1107
	end

	function t4332.ShadowEncircle()
		local v3527 = nil
		local v3528 = 0
		local _ = setmetatable
		local t4429 = { __mode = "k" }
		local v3529 = setmetatable({}, t4429)
		local v3530 = getfenv().Action
		local v3531 = "102826072183074"
		local Players2 = "Players"
		local GetService6 = game:GetService(Players2)
		local game9 = game
		Players2 = game9
		local v3532 = Players2
		Players2 = nil
		local v3533 = game9.GetService(v3532, "ReplicatedStorage")

		local function f1113()
			if Players2 then
				return Players2
			end
			local f1114 = v3533
			if not f1114:FindFirstChild("EffectReplicator") then
				return nil
			end
			local v3534, v3535
			v3535, v3534 = f1114(p684, pcall)
			if v3535 and v3534 then
				Players2 = v3534
			end
			return Players2
		end

		local function f1115()
			local t4430 = f1113()
			if not (t4430 and t4430.FindEffect) then
				return false
			end

			local function f1116()
				return (t4430:FindEffect("ParryCool"))
			end

			local v3536, v3537
			v3537, v3536 = pcall(f1116)
			if v3537 then
				v3537 = not (v3536 == nil)
			end
			return v3537
		end

		local function f1117(p995, p996)
			local v3538
			v3538 = type(p995) == "string"
			if v3538 then
				v3538 = not (p995:find(p996, 1, true) == nil)
			end
			return v3538
		end

		local function f1118(p997)
			if not p997 then
				return false
			end
			local items17, v3539
			v3539, items17 = pcall(p997.GetPlayingAnimationTracks, p997)
			if not (v3539 and type(items17) == "table") then
				return false
			end
			for _, value56 in ipairs(items17) do
				local Animation = value56.Animation
				if Animation and f1117(Animation.AnimationId, v3531) then
					return true
				end
			end
			return false
		end

		local v3540 = "15449849389"

		local function f1119(p998)
			if not p998 then
				return false
			end
			local humanoidRootPart46 = p998:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart46 then
				for _, value57 in ipairs(humanoidRootPart46:GetDescendants()) do
					if f1117(value57.Name, v3540) then
						return true
					end
				end
			end
			local FindFirstChildOfClass27 = p998:FindFirstChildOfClass("Humanoid")
			if FindFirstChildOfClass27 then
				FindFirstChildOfClass27 = FindFirstChildOfClass27:FindFirstChildOfClass("Animator")
			end
			if f1118(FindFirstChildOfClass27) then
				return true
			end
			return false
		end

		local function f1120()
			for _, value58 in ipairs(GetService6:GetPlayers()) do
				if f1119(value58.Character) then
					return true
				end
			end
			return false
		end

		local v3541 = 5

		local function f1121(p999, p1000, p1001)
			v3528 = os.clock() + v3541

			local function f1122()
				p999:notify(
					p1000,
					"[ShadowEncircle] air-counter detected (%s) — cancel ALL + suppress %.1fs",
					p1001,
					v3541
				)
			end

			pcall(f1122)
			local _ = next
			local v3542 = v3529
			local v3543 = nil
			while true do
				local _
				v3543, _ = next(v3542, v3543)
				if v3543 == nil then
					break
				end
				local v3544 = v3543

				local function f1123()
					v3544:clean()
				end

				pcall(f1123)
			end
		end

		local function f1124(p1002, p1003)
			if 12 < p1002:distance(p1002.entity) then
				return
			end
			if os.clock() < v3528 then
				return
			end
			if v3527 and os.clock() - v3527 <= 1 then
				return
			end
			if f1120(p1002.entity) then
				f1121(p1002, p1003, "t=0")
				return
			end

			local function f1125()
				return true
			end

			p1002:hook("target", f1125)
			v3527 = os.clock()
			p1003.fhb = false
			local v3545 = v3530.new()
			v3545._when = 750
			v3545._type = v193
			v3545.ihbc = true
			v3545.name = "Shadow Encircle Timing"
			p1002:action(p1003, v3545)
			v3529[p1002] = true

			local function f1126(...)
				local v3546 = false
				local t4431 = {}

				local function f1127(p1004)
					if not p1004 then
						return
					end

					local function f1128()
						local function f1129(Animation2)
							if Animation2 then
								Animation2 = Animation2.Animation
							end
							if Animation2 and f1117(Animation2.AnimationId, v3531) then
								v3546 = true
							end
						end

						return (p1004.AnimationPlayed:Connect(f1129))
					end

					local v3547, v3548
					v3548, v3547 = pcall(f1128)
					if v3548 and v3547 then
						t4431[#t4431 + 1] = v3547
					end
				end

				if p1002.entity then
					local FindFirstChildOfClass28 = p1002.entity:FindFirstChildOfClass("Humanoid")
					if FindFirstChildOfClass28 then
						FindFirstChildOfClass28 = FindFirstChildOfClass28:FindFirstChildOfClass("Animator")
					end
					f1127(FindFirstChildOfClass28)
				end
				local t4432 = GetService6.LocalPlayer
				if t4432 then
					t4432 = t4432.Character
				end
				if t4432 then
					local FindFirstChildOfClass29 = t4432:FindFirstChildOfClass("Humanoid")
					if FindFirstChildOfClass29 then
						FindFirstChildOfClass29 = FindFirstChildOfClass29:FindFirstChildOfClass("Animator")
					end
					f1127(FindFirstChildOfClass29)
				end
				local v3549 = f1115()
				local v3550 = os.clock()
				while not (v3546 or not (os.clock() - v3550 < 0.72)) do
					task.wait()
					if f1120(p1002.entity) then
						v3546 = true
						break
					end
					if not (v3549 or not f1115()) then
						v3546 = true
						break
					end
				end
				local _ = next
				local v3551 = nil
				while true do
					local v3552
					v3551, v3552 = next(t4431, v3551)
					if v3551 == nil then
						break
					end
					local v3553 = v3552

					local function f1130()
						v3553:Disconnect()
					end

					pcall(f1130)
				end
				if v3546 then
					f1121(p1002, p1003, "mid-windup")
				else
					local t4433 = {}
					local v3554, v3555, f1131
					f1131, v3555, v3554 = ipairs(GetService6:GetPlayers())
					while true do
						local t4434
						v3554, t4434 = f1131(v3555, v3554)
						if v3554 == nil then
							break
						end
						local Character40 = t4434.Character
						if Character40 then
							local FindFirstChildOfClass30 = Character40:FindFirstChildOfClass("Humanoid")
							if FindFirstChildOfClass30 then
								FindFirstChildOfClass30 = FindFirstChildOfClass30:FindFirstChildOfClass("Animator")
							end
							if FindFirstChildOfClass30 then
								local items18, v3556
								v3556, items18 = pcall(
									FindFirstChildOfClass30.GetPlayingAnimationTracks,
									FindFirstChildOfClass30
								)
								if v3556 and items18 then
									for _, value59 in ipairs(items18) do
										local v3557 = value59.Animation
										if v3557 then
											v3557 = value59.Animation.AnimationId
										end
										if v3557 then
											t4433[#t4433 + 1] = string.format(
												"%s:%s",
												t4434.Name,
												tostring(v3557):sub(-15)
											)
										end
									end
								end
							end
						end
					end

					local function f1132()
						p1002:notify(
							p1003,
							"[ShadowEncircle] no air-counter in 720ms — playing: [%s]",
							table.concat(t4433, ", ")
						)
					end

					f1131(f1132)
				end
				v3529[p1002] = nil
			end

			task.spawn(f1126)
		end

		return f1124
	end

	function t4332.ShadowEruptionCast()
		local v3558 = getfenv().Action
		local Mantra21 = getfenv().Mantra

		local function f1133(self, timing)
			local distance = self:distance(self.entity)
			local data = Mantra21.data(
				self.entity,
				"Mantra:EruptionShadow{{Shadow Eruption}}"
			)
			local dataTwo = Mantra21.data(self.entity, "Mantra:RestraintShadow{{Shadow Chains}}")
			local size = data.stratus * 5.5 + data.cloud * 4.5
			local range = dataTwo.perfect * 8 + dataTwo.crystal * 6
			local thrown = workspace:FindFirstChild("Thrown")
			if not thrown then
				return
			end
			local root = self.entity:FindFirstChild("HumanoidRootPart")
			if not root then
				return
			end
			local action = v3558.new()
			action._type = v193
			if root:FindFirstChild("REP_SOUND_5188185503") then
				action._when = 1200
				action.hitbox = Vector3.new(10, 10, 15)
				action.name = "Ice Chains Timing"
				timing.iae = true
				timing.fhb = true
			elseif thrown:FindFirstChild("ChainPortalShadow") then
				action._when = math.min(200 + distance * 6)
				action.hitbox = Vector3.new(55 + range, 55 + range, 55 + range)
				action.name = "Shadow Chains Timing"
				timing.fhb = false
			else
				action._when = 0
				action.hitbox = Vector3.new(35 + size, 35 + size, 35 + size)
				action.name = "Shadow Eruption Timing"
				timing.fhb = false
			end
			self:action(timing, action)
		end

		return f1133
	end

	function t4332.ShadowGun()
		local v3562 = getfenv().Action
		local Mantra22 = getfenv().Mantra

		local function f1134(p1007, p1008)
			p1008.iae = true
			p1008.ieae = true
			local t4437 = Mantra22.data(p1007.entity, "Mantra:GunShadow{{Shadow Gun}}")
			local v3563 = t4437.perfect * 7
			local v3564 = t4437.crystal * 5
			local v3565 = t4437.stratus * 0.4 + t4437.cloud * 0.3

			local function f1135()
				if typeof(getnilinstances) ~= "function" then
					return nil
				end
				local _ = next
				local v3566, v3567
				v3567, v3566 = getnilinstances()
				while true do
					local t4438
					v3566, t4438 = next(v3567, v3566)
					if v3566 == nil then
						break
					end
					if t4438.ClassName == "Part" and t4438.Name == "ShadowPunctureCharge" then
						return t4438
					end
				end
				return nil
			end

			local t4439 = v3562.new()
			t4439._when = 550
			t4439._type = v193
			local distance44 = p1007:distance(p1007.entity)
			if not distance44 then
				distance44 = 0
			end
			local v3568 = math.max(25 + (v3563 + v3564), distance44 + 20)
			t4439.hitbox = Vector3.new(10 + v3565, 10 + v3565, v3568)
			t4439.name = string.format(
				"Dynamic Shadow Gun Timing [d=%.1f, Z=%.0f]",
				distance44,
				v3568
			)
			if t4437.blast then
				t4439.hitbox = Vector3.new(
					t4439.hitbox.X * 2.5,
					t4439.hitbox.Y * 2.5,
					t4439.hitbox.Z
				)
			end
			local players34 = game:GetService("Players")

			function t4439.resolveCFrame()
				local t4440 = f1135()
				if not t4440 then
					return nil
				end
				local t4441 = players34.LocalPlayer
				if t4441 then
					t4441 = t4441.Character
				end
				if t4441 then
					t4441 = t4441:FindFirstChild("HumanoidRootPart")
				end
				if not t4441 then
					return t4440.CFrame
				end
				local t4442 = t4440.Position - t4441.Position
				local v3569
				v3569 = 0.01 < t4442.Magnitude and t4442.Unit or Vector3.new(0, 0, -1)
				return (CFrame.lookAt(t4441.Position, t4441.Position + v3569))
			end

			p1008.duih = false
			p1008.mat = 1000
			p1008.ffh = true
			p1008.fhb = true
			p1008.bp = true
			p1008.bpd = 0.2
			p1008.bpw = 0.4
			p1007:action(p1008, t4439)
		end

		return f1134
	end

	function t4332.ShadowPuppet()
		local v3570 = getfenv().Action
		local Timing6 = getfenv().Timing

		local function f1136(self, timing)
			local parent = self.part.Parent
			if not parent then
				return
			end
			if not parent.Name:match("Puppet") then
				return
			end
			local v3571 = Timing6.new()
			v3571.cbm = true
			v3571.duih = true
			v3571.fhb = true
			v3571.hitbox = Vector3.new(8, 8, 8)
			v3571.name = "Shadow Puppet Timing"
			v3571.imxd = 200
			v3571.imdd = 0
			local v3572 = v3570.new()
			v3572._when = 1200
			v3572._type = v193
			v3572.hitbox = Vector3.new(0, 0, 0)
			v3572.name = "Contact"
			self:action(timing, v3572)
		end

		return f1136
	end

	function t4332.ShadowRoar()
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
			local v3576 = RepeatInfo5.new(p1012, Latency33.rdelay(), p1011:uid(10))
			v3576.track = v3575
			p1011:srpue(p1011.entity, p1012, v3576)
		end

		return f1137
	end

	function t4332.ShadowSaintsworn()
		local PartTiming26 = getfenv().PartTiming
		local v3577 = getfenv().Action
		local ProjectileTracker18 = getfenv().ProjectileTracker
		local Defense26 = getfenv().Defense
		local Latency34 = getfenv().Latency

		local function f1138(p1013, p1014)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1139(p1015)
				local v3578
				v3578 = p1015.Name == "ShadowSlash"
				return v3578
			end

			local v3579 = ProjectileTracker18.new(f1139)
			task.wait(math.max(0, 0.5 - Latency34.rtt()))
			if p1013:distance(p1013.entity) <= 20 then
				local v3580 = v3577.new()
				v3580._type = v193
				v3580._when = 0
				v3580.name = "Shadow SlashClose"
				v3580.ihbc = true
				v3580.fhb = true
				return (p1013:action(p1014, v3580))
			end
			local v3581 = v3577.new()
			v3581._when = 0
			v3581._type = v193
			v3581.name = "Shadow Slash Part"
			local t4443 = PartTiming26.new()
			t4443.uhc = true
			t4443.duih = true
			t4443.fhb = true
			t4443.name = "ShadowSlash"
			t4443.hitbox = Vector3.new(30, 25, 30)
			t4443.hso = 15
			t4443.actions:push(v3581)
			t4443.cbm = true
			Defense26.cdpo(v3579:wait(), t4443)
		end

		return f1138
	end

	function t4332.ShadowSludge()
		local v3582 = getfenv().Action
		local _ = getfenv().Signal
		local _ = getfenv().Maid
		local v3583 = getfenv().TerrainListener.new("ShadowSludge")

		local function f1140(p1016, p1017)
			if 50 <= p1016:distance(p1016.owner) then
				return
			end
			local humanoidRootPart48 = p1016.owner:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart48 then
				return
			end
			if not workspace:FindFirstChild("Terrain") then
				return
			end

			local function f1141(p1018)
				if p1018.Name ~= "REP_EMIT" then
					return
				end
				if not p1018:IsA("Attachment") then
					return
				end
				task.wait(0.02)
				if 5 <= (p1018.Position - humanoidRootPart48.Position).Magnitude then
					return
				end
				if 50 <= p1016:distance(p1016.owner) then
					return
				end
				p1017.fhb = false
				local v3584 = v3582.new()
				v3584._when = 0
				v3584._type = v193
				v3584.ihbc = true
				v3584.name = "Dynamic Shadow Sludge Timing"
				p1016:action(p1017, v3584)
			end

			v3583:connect(f1141)
		end

		return f1140
	end

	function t4332.SharkoCero()
		local v3585 = getfenv().Action

		local function f1142(self, timing)
			repeat
				task.wait()
			until 2.85 <= self.track.TimePosition
			local action = v3585.new()
			action._when = 0
			action._type = "Forced Full Dodge"
			action.hitbox = Vector3.new(50, 65, 145)
			action.name = string.format(
				"(%.2f) Dynamic Sharko Cero Timing",
				self.track.Speed
			)
			self:action(timing, action)
		end

		return f1142
	end

	function t4332.SharkoKick()
		local v3587 = getfenv().Action
		local Latency35 = getfenv().Latency

		local function f1143(self, timing)
			if not self.entity.Name:match("mecha") then
				local v3588 = v3587.new()
				v3588._when = 530
				v3588._type = "Dodge"
				v3588.hitbox = Vector3.new(25, 70, 25)
				v3588.name = "Normal Kick Timing"
				return (self:action(timing, v3588))
			end
			local v3589 = v3587.new()
			v3589._when = 0
			v3589._type = "Dodge"
			v3589.hitbox = Vector3.new(25, 70, 25)
			v3589.name = "Normal Kick Timing"
			local v3590 = os.clock()
			while task.wait() and not (0.6 - Latency35.rtt() < os.clock() - v3590) do
				if not (self.track.TimePosition < 0.2 or self.track.Speed ~= 0) then
					v3589._when = 280
					v3589._type = "Dodge"
				end
			end
			return (self:action(timing, v3589))
		end

		return f1143
	end

	function t4332.ShoulderBash()
		local v3591 = getfenv().Action
		local Waiter4 = getfenv().Waiter
		local Timing7 = getfenv().Timing
		local Latency36 = getfenv().Latency

		local function f1144(p1023, p1024)
			local humanoid7 = p1023.entity:FindFirstChild("Humanoid")
			if not humanoid7 then
				return
			end
			local animator4 = humanoid7:FindFirstChild("Animator")
			if not animator4 then
				return
			end
			task.wait(0.35 - Latency36.rtt())
			if p1023:distance(p1023.entity) <= 10 then
				local v3592 = Timing7.new()
				v3592.fhb = true
				v3592.duih = false
				v3592.rpue = false
				v3592.name = "ShoulderBashWindup"
				v3592.cbm = true
				local v3593 = v3591.new()
				v3593._when = 0
				v3593._type = v193
				v3593.ihbc = true
				v3593.name = "Shoulder Bash Close"
				return (p1023:action(v3592, v3593))
			end
			local v3594 = Waiter4.fet("rbxassetid://9400896040", animator4)
			if not v3594 then
				return
			end
			p1024.fhb = true
			p1024.duih = true
			p1024.rpue = false
			p1024.hitbox = Vector3.new(10, 10, 18)

			local function f1145()
				return not v3594.IsPlaying
			end

			p1023:hook("stopped", f1145)
			local v3595 = v3591.new()
			v3595._when = 0
			v3595._type = v193
			v3595.hitbox = Vector3.new(10, 10, 18)
			v3595.name = "Shoulder Bash Far"
			p1023:action(p1024, v3595)
		end

		return f1144
	end

	function t4332.SilentheartHeavyMayhem()
		return ((function(c0,c1)
			return (function(h)
			local O = h[1]
			local S = h[0]
			return function(h, Z)
				local C = 0.615
				repeat
					task.wait()
				until h.track.TimePosition >= C
				local C = S.new()
				C._when = 0
				C._type = v193
				C.hitbox = Vector3.new(30, 50, 30)
				C.name = string.format("(%.2f) Mayhem Silentheart Timing", h.track.Speed)
				h:action(Z, C)
			end
		end)({[0]=c0,[1]=c1})
		end)(getfenv().Action, v193))
	end

	function t4332.SilentheartHeavyRisingStar()
		return ((function(c0,c1)
			return (function(h)
			local O = h[1]
			local S = h[0]
			return function(h, Z)
				local C = h.track.Speed
				local s
				if C > 1.24 then
					s = 350
				elseif C < 0.88 then
					s = 700
				elseif C <= 1.24 then
					s = 500
				else
					s = 300
				end
				local V = S.new()
				V._when = s
				V._type = v193
				V.hitbox = Vector3.new(40, 40, 40)
				V.name = string.format("(%.2f) Rising Star Silentheart Timing", C)
				h:action(Z, V)
			end
		end)({[0]=c0,[1]=c1})
		end)(getfenv().Action, v193))
	end

	function t4332.SilentheartLightMayhem()
		return ((function(c0,c1,c2)
			return (function(h)
			local O = h[0]
			local S = h[2]
			local Z = h[1]
			return function(h, C)
				local s = h:distance(h.entity)
				C.pfh = true
				local V = 0
				do
					local b = Z.LocalPlayer
					local Z = b and b.Character
					local b = Z and Z:FindFirstChild("HumanoidRootPart")
					local Z = h.entity and h.entity:FindFirstChild("HumanoidRootPart")
					if b and Z then
						local Q = Z.Position - b.Position
						if Q.Magnitude > 0.01 then
							local d = Q.Unit
							local Q = Z.AssemblyLinearVelocity - b.AssemblyLinearVelocity
							V = -Q:Dot(d)
						end
					end
				end
				local Z = math.min(400 + s * 14.5, 700)
				if h.track.Speed >= 0.7 then
					Z = math.min(350 + s * 20, 700)
				end
				local b = math.clamp(s - V * (Z / 1000), 0, 200)
				local Z = O.new()
				Z._when = math.min(400 + b * 14.5, 700)
				if h.track.Speed >= 0.7 then
					Z._when = math.min(350 + b * 20, 700)
				end
				Z._type = v193
				Z.hitbox = Vector3.new(40, 40, 40)
				Z.name = string.format("(%.2f) Mayhem Silentheart Timing [d=%.1f\226\134\146%.1f, close=%.1f]", h.track.Speed, s, b, V)
				C.bp = true
				C.bpd = 0.2
				C.iae = true
				C.ieae = true
				C.hso = 10
				h:action(C, Z)
			end
		end)({[0]=c0,[1]=c1,[2]=c2})
		end)(getfenv().Action, game:GetService("Players"), v193))
	end

	function t4332.SilentheartLightRisingStar()
		return ((function(c0,c1)
			return (function(h)
			local O = h[1]
			local S = h[0]
			return function(h, Z)
				local C = h:distance(h.entity)
				local s = S.new()
				s._when = math.min(250 + C * 4)
				s._type = v193
				s.hitbox = Vector3.new(16, 20, 20)
				s.name = string.format("(%.2f) Rising Star Silentheart Timing", h.track.Speed)
				h:action(Z, s)
			end
		end)({[0]=c0,[1]=c1})
		end)(getfenv().Action, v193))
	end

	function t4332.SilentheartMediumMayhem()
		local function f1146(p1025, p1026)
			local v3596 = 400
			if 0.7 <= p1026 then
				v3596 = 350
			end
			if 10 <= p1025 then
				v3596 = v3596 + 25
			end
			if 20 <= p1025 then
				v3596 = v3596 + 25
			end
			return v3596
		end

		return ((function(c0,c1,c2,c3)
			return (function(h)
			local O = h[1]
			local S = h[2]
			local Z = h[0]
			local C = h[3]
			return function(h, s)
				s.pfh = true
				local V = h:distance(h.entity)
				local b = 0
				do
					local Q = O.LocalPlayer
					local O = Q and Q.Character
					local Q = O and O:FindFirstChild("HumanoidRootPart")
					local O = h.entity and h.entity:FindFirstChild("HumanoidRootPart")
					if Q and O then
						local d = O.Position - Q.Position
						if d.Magnitude > 0.01 then
							local M = d.Unit
							local d = O.AssemblyLinearVelocity - Q.AssemblyLinearVelocity
							b = -d:Dot(M)
						end
					end
				end
				local O = S(V, h.track.Speed)
				local Q = math.clamp(V - b * (O / 1000), 0, 200)
				local O = C.new()
				O._when = S(Q, h.track.Speed)
				O._type = v193
				O.hitbox = Vector3.new(20, 15, 45)
				O.name = string.format("(%.2f) Mayhem Silentheart Med Timing [d=%.1f\226\134\146%.1f, close=%.1f]", h.track.Speed, V, Q, b)
				s.bp = true
				s.bpd = 0.2
				s.iae = true
				s.ieae = true
				s.hso = 10
				h:action(s, O)
			end
		end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
		end)(v193, game:GetService("Players"), f1146, getfenv().Action))
	end

	function t4332.SilentheartMediumRisingStar()
		return ((function(c0,c1)
			return (function(h)
			local O = h[0]
			local S = h[1]
			return function(h, Z)
				local C = S.new()
				C._when = h.track.Speed <= 1 and 350 or 300
				C._type = v193
				C.hitbox = Vector3.new(15, 20, 27)
				C.name = string.format("(%.2f) Rising Star Silentheart Timing", h.track.Speed)
				h:action(Z, C)
			end
		end)({[0]=c0,[1]=c1})
		end)(v193, getfenv().Action))
	end

	function t4332.SilentheartWarn()
		local v3597 = getfenv().Action
		local players35 = game:GetService("Players")

		local function f1147()
			local Character41 = players35.LocalPlayer.Character
			if not Character41 then
				return
			end
			local humanoidRootPart49 = Character41:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart49 then
				return
			end
			local _ = next
			local v3598, v3599
			v3599, v3598 = humanoidRootPart49:GetChildren()
			while true do
				local v3600
				v3598, v3600 = next(v3599, v3598)
				if v3598 == nil then
					break
				end
				if v3600:IsA("Attachment") then
					local recolor = v3600:FindFirstChild("Recolor")
					if recolor then
						return recolor
					end
				end
			end
		end

		return ((function(c0,c1,c2,c3)
			return (function(h)
			local O = h[0]
			local S = h[3]
			local Z = h[2]
			local C = h[1]
			return function(h, s)
				local V = O.LocalPlayer.Character and O.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not V then
					return
				end
				local O = nil
				repeat
					task.wait()
					O = C()
				until O
				local C = S.new()
				C._when = 250
				C._type = v193
				C.ihbc = true
				C.name = string.format("(%.6f - %.6f) Dynamic Relentless Hunt Timing", O.Speed.Min, O.Speed.Max)
				return h:action(s, C)
			end
		end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
		end)(players35, f1147, v193, v3597))
	end

	function t4332.SinisterHalo()
		local RepeatInfo6 = getfenv().RepeatInfo
		local Latency37 = getfenv().Latency
		local PartTiming27 = getfenv().PartTiming

		local function f1148(p1027, _)
			local v3601 = PartTiming27.new()
			v3601.name = "SinisterHaloRepeat"
			v3601.duih = true
			v3601.hitbox = Vector3.new(20, 20, 20)
			v3601.fhb = false
			v3601.ndfb = true
			v3601._rsd = 0
			v3601._rpd = 200
			v3601.imxd = 120
			v3601.imdd = 0

			function v3601.rsd()
				return v3601._rsd / 1000
			end

			function v3601.rpd()
				return v3601._rpd / 1000
			end

			local function f1149()
				return p1027.part.Parent
			end

			p1027:hook("rc", f1149)
			local v3602 = RepeatInfo6.new(v3601, Latency37.rdelay(), p1027:uid(10))
			p1027:srpue(p1027.part, v3601, v3602)
		end

		return f1148
	end

	function t4332.Smite()
		local _ = getfenv().Action
		local function f1150()
		end
		return f1150
	end

	function t4332.SmoulderingHallow()
		local ProjectileListener8 = getfenv().ProjectileListener
		local PartTiming28 = getfenv().PartTiming
		local v3603 = getfenv().Action
		local Defense27 = getfenv().Defense
		local _ = getfenv().Latency
		local v3604 = ProjectileListener8.new("SmoulderingCrit")

		local function f1151(p1028, p1029)
			if not (p1028:distance(p1028.entity) <= 20) then
				local function f1152(p1030)
					if not p1030.Name:match("PumpkinProjectile") then
						return
					end
					local v3605 = v3603.new()
					v3605._when = 0
					v3605._type = v193
					v3605.name = "Pumpkin Part"
					local t4444 = PartTiming28.new()
					t4444.uhc = true
					t4444.duih = true
					t4444.fhb = false
					t4444.name = "PumpkinProjectile"
					t4444.hitbox = Vector3.new(25, 25, 25)
					t4444.actions:push(v3605)
					t4444.cbm = true
					Defense27.cdpo(p1030, t4444)
				end

				v3604:connect(f1152)
				return
			end
			local v3606 = v3603.new()
			v3606._type = "Start Block"
			v3606._when = 650
			v3606.name = "Smouldering Crit Start Timing"
			v3606.hitbox = Vector3.new(18, 18, 25)
			p1028:action(p1029, v3606)
			local v3607 = v3603.new()
			v3607._type = "End Block"
			v3607._when = 2500
			v3607.name = "Smouldering Crit End Timing"
			return (p1028:action(p1029, v3607))
		end

		return f1151
	end

	function t4332.SoulthornCrit()
		local v3608 = getfenv().Action

		local function f1153(self, timing)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if not hrp:WaitForChild("REP_SOUND_18511675827", 0.1) then
				return
			end
			local action = v3608.new()
			action._when = 200
			action._type = v193
			action.hitbox = Vector3.new(30, 30, 30)
			action.name = "Soulthorn 3 Stacks Timing"
			return (self:action(timing, action))
		end

		return f1153
	end

	function t4332.SpearCritical()
		local v3610 = getfenv().Action

		local function f1154(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local action = v3610.new()
			action._when = 400
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 20)
			action.name = "Static Spear Critical"
			return (self:action(timing, action))
		end

		return f1154
	end

	function t4332.SquibboAxeKick()
		local v3612 = getfenv().Action

		local function f1155(self, timing)
			local distance = self:distance(self.entity)
			local action = v3612.new()
			action._when = 350
			action._type = v193
			action.hitbox = Vector3.new(20, 33, 33)
			action.name = string.format("(%.2f) Squibbo Axe Kick Timing", distance)
			if self.entity.Name:match(".squidward_enforcer") then
				action._when = 550
				action._type = "Dodge"
				action.hitbox = Vector3.new(20, 40, 33)
				action.name = string.format(
					"(%.2f) Squibbo Enforcer Axe Kick Timing",
					self.track.Speed
				)
			end
			return (self:action(timing, action))
		end

		return f1155
	end

	function t4332.SquidwardEruption()
		local v3614 = getfenv().Action

		local function f1156(self, timing)
			local speed = self.track.Speed
			local distance = self:distance(self.entity)
			local action = v3614.new()
			action._when = 400 + distance * 3.8
			action._type = "Dodge"
			action.hitbox = Vector3.new(40, 40, 50)
			action.name = string.format(
				"(%.2f) Dynamic Squidward Timing",
				distance,
				self.track.Speed
			)
			if speed == 0.25 then
				action._when = 975
				action._type = "Jump"
			end
			return (self:action(timing, action))
		end

		return f1156
	end

	function t4332.Stormbreaker()
		local PartTiming29 = getfenv().PartTiming
		local v3616 = getfenv().Action
		local ProjectileTracker19 = getfenv().ProjectileTracker
		local Defense28 = getfenv().Defense
		local players36 = game:GetService("Players")

		local function f1157(p1039, p1040)
			local distance47 = p1039:distance(p1039.entity)
			if distance47 <= 30 then
				local v3617 = v3616.new()
				v3617._when = 300
				if 15 <= distance47 then
					v3617._when = 100
				end
				if 25 <= distance47 then
					v3617._when = 200
				end
				v3617._type = v193
				v3617.hitbox = Vector3.new(30, 30, 30)
				v3617.name = string.format("(%.2f) Stormbreaker melee timing", distance47)
				return (p1039:action(p1040, v3617))
			end
			if not workspace:FindFirstChild("Thrown") then
				return
			end
			local t4445 = players36.LocalPlayer
			if t4445 then
				t4445 = t4445.Name
			end
			local v3618 = t4445

			local function f1158(p1041)
				if p1041.Name:sub(1, 11) ~= "HandWeapon_" then
					return false
				end
				if v3618 and p1041.Name:find(v3618, 1, true) then
					return false
				end
				return true
			end

			local v3619 = ProjectileTracker19.new(f1158)
			local v3620 = v3616.new()
			v3620._when = 0
			v3620._type = v193
			v3620.name = "Stormbreaker Thrown Part"
			local t4446 = PartTiming29.new()
			t4446.name = "HandWeapon_"
			t4446.pname = "HandWeapon_"
			t4446.uhc = true
			t4446.pfx = true
			t4446.pis = true
			t4446.fhb = true
			t4446.duih = true
			t4446.hso = 20
			t4446.hitbox = Vector3.new(35, 35, 50)
			t4446.actions:push(v3620)
			t4446.cbm = true
			Defense28.cdpo(v3619:wait(), t4446)
		end

		return f1157
	end

	function t4332.StrongLeft()
		local v3621 = getfenv().Action

		local function f1159(self, timing)
			local distance = self:distance(self.entity)
			local action = v3621.new()
			action._when = 500
			action._type = v193
			action.hitbox = Vector3.new(23, 15, 25)
			action.name = string.format("(%.2f) Strong Left Timing", distance)
			if self.entity.Name:match(".theduke") then
				action.ihbc = true
				action.name = string.format(
					"(%.2f) Duke Strong Left Timing",
					self.track.Speed
				)
			end
			if self.entity.Name:match(".ratking") then
				action._when = 240
				action.hitbox = Vector3.new(30, 30, 40)
				action.name = string.format(
					"(%.2f) Rat King Strong Left Timing",
					self.track.Speed
				)
			end
			return (self:action(timing, action))
		end

		return f1159
	end

	function t4332.SwordCritical()
		local v3623 = getfenv().Action

		local function f1160(self, timing)
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.3
			timing.phds = 1
			local action = v3623.new()
			action._when = 650
			action._type = v193
			action.hitbox = Vector3.new(10, 10, 20)
			action.name = "Static Sword Critical"
			return (self:action(timing, action))
		end

		return f1160
	end

	function t4332.TableFlip()
		local v3625 = getfenv().Action

		local function f1161(self, timing)
			local distance = self:distance(self.entity)
			local action = v3625.new()
			action._when = math.min(400 + distance * 10.5)
			if 51 < self:distance(self.entity) then
				action._when = 1025
			end
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 70)
			action.name = string.format("(%.2f) Dynamic Table Flip Timing", distance)
			return (self:action(timing, action))
		end

		return f1161
	end

	function t4332.TantoCrit()
		local v3627 = getfenv().Action

		local function f1162(self, timing)
			local distance = self:distance(self.entity)
			local action = v3627.new()
			action._when = 550
			if 13 <= distance then
				action._when = 750
			end
			if 18 <= distance then
				action._when = 800
			end
			action._type = v193
			action.hitbox = Vector3.new(12, 12, 21)
			action.name = string.format("(%.2f) Dynamic Tanto Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1162
	end

	function t4332.TelegraphMajor()
		local v3629 = getfenv().Action
		local _ = getfenv().Waiter
		local Finder4 = getfenv().Finder
		local players37 = game:GetService("Players")

		local function f1163(self, timing)
			if not self.owner then
				return
			end
			local v3630 = players37.LocalPlayer
			if v3630 then
				v3630 = players37.LocalPlayer.Character
			end
			if not v3630 then
				return
			end
			if self.owner ~= v3630 then
				return
			end
			if not Finder4.entity("lordregent") then
				return
			end
			local action = v3629.new()
			action._when = 1000
			action._type = "Teleport Up"
			action.ihbc = true
			action.name = "Lord Regent Lariat"
			self:action(timing, action)
		end

		return f1163
	end

	function t4332.TelegraphMinor()
		local v3632 = getfenv().Action
		local Waiter5 = getfenv().Waiter
		local players38 = game:GetService("Players")

		local function f1164(self, timing)
			if not self.owner then
				return
			end
			if not players38:GetPlayerFromCharacter(self.owner) then
				if not self.owner.Name:match("gigamed") then
					return
				end
				timing.fhb = false
				local v3633 = v3632.new()
				v3633._when = 0
				v3633._type = "Dodge"
				local v3634 = self.owner.Name:match("king") and Vector3.new(100, 100, 100) or
					Vector3.new(30, 30, 30)
				v3633.hitbox = v3634
				v3633.name = "Gigamed Shock Timing"
				return (self:action(timing, v3633))
			end
			local humanoid = self.owner:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			local animator = humanoid:FindFirstChildOfClass("Animator")
			if not animator then
				return
			end
			if not Waiter5.ftrack("rbxassetid://8172871094", animator) then
				return
			end
			timing.fhb = true
			local v3635 = v3632.new()
			v3635._when = 350
			v3635._type = "Dodge"
			v3635.hitbox = Vector3.new(20, 20, 50)
			v3635.name = "Kyrsieger Timing"
			return (self:action(timing, v3635))
		end

		return f1164
	end

	function t4332.TerrapodBarrage()
		local Signal4 = getfenv().Signal
		local v3636 = getfenv().Action

		local function f1165(p1054, p1055)
			local v3637 = 1

			local function f1166()
				v3637 = v3637 + 1
				local v3638 = v3636.new()
				v3638._when = 900
				v3638._type = v193
				v3638.hitbox = Vector3.new(20, 25, 23)
				v3638.name = string.format("(%d) Terrapod Barrage Swing 1", v3637)
				p1054:action(p1055, v3638)
				if 1 < v3637 then
					v3638._when = 400
				end
				local v3639 = v3636.new()
				v3639._when = 1400
				v3639._type = v193
				v3639.hitbox = Vector3.new(20, 25, 23)
				v3639.name = string.format("(%d) Terrapod Barrage Swing 2", v3637)
				p1054:action(p1055, v3639)
				if 1 < v3637 then
					v3639._when = 1100
				end
			end

			local v3640 = Signal4.new(p1054.track.DidLoop)
			p1054.tmaid:add(v3640:connect("TerrapodBarrage_DidLoop", f1166))
			f1166()
		end

		return f1165
	end

	function t4332.Throw()
		local v3641 = getfenv().Action

		local function f1167(self, timing)
			local action = v3641.new()
			action._when = 500
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 15)
			action.name = "Dynamic Titus Drive Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = action.hitbox * 1.5
				action._when = 500
				action._type = "Dodge"
			end
			return (self:action(timing, action))
		end

		return f1167
	end

	function t4332.TitusDrive()
		local v3642 = getfenv().Action

		local function f1168(self, timing)
			local distance = self:distance(self.entity)
			local action = v3642.new()
			action._when = math.min(375 + distance * 5, 800)
			action._type = v193
			action.hitbox = Vector3.new(30, 20, 50)
			action.name = "Dynamic Titus Drive Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = action.hitbox * 1.7
				action._when = 700
				action._type = "Dodge"
			end
			return (self:action(timing, action))
		end

		return f1168
	end

	function t4332.TitusKick()
		local v3643 = getfenv().Action

		local function f1169(self, timing)
			local action = v3643.new()
			action._when = 250
			action._type = v193
			action.hitbox = Vector3.new(30, 30, 30)
			action.name = "Dynamic Warp Kick Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = action.hitbox * 2
				action._type = "Dodge"
				action.name = "Dynamic Titus Kick Timing"
			end
			return (self:action(timing, action))
		end

		return f1169
	end

	function t4332.TitusKickWindup()
		local v3644 = getfenv().Action

		local function f1170(self, timing)
			local action = v3644.new()
			action._when = 400
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 30)
			action.name = "Dynamic Warp Kick Windup Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = Vector3.new(20, 20, 50)
				action._type = "Dodge"
				action.name = "Dynamic Titus Kick Windup Timing"
			end
			return (self:action(timing, action))
		end

		return f1170
	end

	function t4332.TitusSkycrash()
		local v3646 = getfenv().Action

		local function f1171(self, timing)
			local action = v3646.new()
			action._when = 175
			action._type = "Dodge"
			action.hitbox = Vector3.new(30, 30, 30)
			action.name = "Dynamic Skycrash End Timing"
			if self.entity.Name:match(".titus") then
				action.hitbox = action.hitbox * 2
				action.name = "Dynamic Titus Skycrash End Timing"
			end
			return (self:action(timing, action))
		end

		return f1171
	end

	function t4332.TitusSkycrashGo()
		local v3647 = getfenv().Action

		local function f1172(self, timing)
			local distance = self:distance(self.entity)
			local action = v3647.new()
			timing.duih = true
			action._when = math.min(0 + distance * 8)
			action._type = v193
			timing.hitbox = Vector3.new(22, 50, 53)
			action.name = "Dynamic Skycrash Loop Timing"
			if self.entity.Name:match(".titus") then
				timing.hitbox = timing.hitbox * 2
				action._type = "Dodge"
				action.name = "Dynamic Titus Skycrash Loop Timing"
			end
			return (self:action(timing, action))
		end

		return f1172
	end

	function t4332.TitusVault()
		local v3649 = getfenv().Action

		local function f1173(self, timing)
			local action = v3649.new()
			action._when = 1000
			action._type = v193
			action.hitbox = Vector3.new(50, 50, 50)
			action.name = "Dynamic Sovereign Bangle Crit Timing"
			if self.entity.Name:match(".titus") then
				action._when = 1300
				action.hitbox = Vector3.new(70, 100, 75)
				action._type = "Dodge"
				action.name = "Dynamic Titus Vault Timing"
			end
			return (self:action(timing, action))
		end

		return f1173
	end

	function t4332.Tornado()
		local v3651 = getfenv().Action
		local players39 = game:GetService("Players")

		local function f1174(self, timing)
			local v3652 = players39.LocalPlayer
			if v3652 then
				v3652 = players39.LocalPlayer.Character
			end
			if v3652 then
				v3652 = players39.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			end
			if not v3652 then
				return
			end
			local _ = next
			local v3653, v3654
			v3654, v3653 = v3652:GetPlayingAnimationTracks()
			while true do
				local t4451
				v3653, t4451 = next(v3654, v3653)
				if v3653 == nil then
					break
				end
				if t4451.Animation.AnimationId == "rbxassetid://7585268054" then
					return
				end
			end
			repeat
				task.wait()
			until not (self.part.Parent and not (self:distance(self.part) < 20))
			local v3655 = v3651.new()
			v3655._when = 100
			v3655._type = "Start Block"
			v3655.name = "Tornado Start Block Timing"
			self:action(timing, v3655)
			local v3656 = v3651.new()
			v3656._when = 4200
			v3656._type = "End Block"
			v3656.name = "Tornado End Block Timing"
			return (self:action(timing, v3656))
		end

		return f1174
	end

	function t4332.TornadoKick()
		local v3657 = getfenv().Action

		local function f1175(self, timing)
			local distance = self:distance(self.entity)
			local action = v3657.new()
			action._when = math.min(300 + distance * 5)
			action._type = v193
			action.hitbox = Vector3.new(20, 20, 130)
			action.name = string.format("Tornado Kick Timing", distance)
			return (self:action(timing, action))
		end

		return f1175
	end

	function t4332.TridentSpear()
		local v3659 = getfenv().Action

		local function f1176(self, timing)
			local distance = self:distance(self.entity)
			local action = v3659.new()
			action._when = math.min(325 + distance * 17)
			action._type = v193
			action.hitbox = Vector3.new(20, 12, 15)
			action.name = string.format("(%.2f) Dynamic Trident Spear Critical", distance)
			return (self:action(timing, action))
		end

		return f1176
	end

	function t4332.TwinBladeCritNew()
		local v3661 = getfenv().Action
		local PartTiming30 = getfenv().PartTiming
		local ProjectileTracker20 = getfenv().ProjectileTracker
		local Defense29 = getfenv().Defense

		local function f1177()
			local function f1178(p1076)
				local v3662 = p1076:IsA("MeshPart")
				if v3662 then
					v3662 = p1076.Name:match("littlebell")
				end
				return v3662
			end

			local wait8 = ProjectileTracker20.new(f1178):wait()
			if not (wait8 and wait8.Parent) then
				return
			end
			local v3663 = v3661.new()
			v3663._when = 100
			v3663._type = v193
			v3663.name = "TwinBlade Crit littlebell"
			local t4452 = PartTiming30.new()
			t4452.uhc = true
			t4452.duih = true
			t4452.fhb = false
			t4452.name = "littlebell"
			t4452.hitbox = Vector3.new(30, 30, 30)
			t4452.actions:push(v3663)
			t4452.cbm = true
			Defense29.cdpo(wait8, t4452)
		end

		return f1177
	end

	function t4332.Twisterkicks()
		local v3664 = getfenv().Action
		local Configuration3 = getfenv().Configuration
		local QueuedBlocking3 = getfenv().QueuedBlocking
		local StateListener2 = getfenv().StateListener
		local players40 = game:GetService("Players")
		local replicatedStorage15 = game:GetService("ReplicatedStorage")

		local function f1179()
			if StateListener2 and StateListener2.cparry then
				local v3665, v3666
				v3666, v3665 = pcall(StateListener2.cparry)
				if v3666 then
					return v3665
				end
			end
			local effectReplicator27 = replicatedStorage15:FindFirstChild("EffectReplicator")
			if not effectReplicator27 then
				return true
			end
			local t4453, v3667
			v3667, t4453 = pcall(p684, effectReplicator27)
			if v3667 and t4453 then
				local FindEffect11 = t4453.FindEffect
				local v3668 = FindEffect11
				if FindEffect11 then
					v3668 = nil

					local function f1180()
						v3668 = t4453:FindEffect("ParryCool")
					end

					pcall(f1180)
					return not v3668
				end
			end
			return true
		end

		local t4454 = { White = true, Green = true }

		local function f1181(p1077)
			local _ = next
			local v3669, v3670
			v3670, v3669 = p1077:GetChildren()
			while true do
				local t4455
				v3669, t4455 = next(v3670, v3669)
				if v3669 == nil then
					break
				end
				if t4454[t4455.Name] and t4455:IsA("ParticleEmitter") and t4455.Enabled then
					return true
				end
			end
			return false
		end

		local v3671 = Vector3.new(32, 32, 32)
		local v3672 = 1.5
		local v3673 = 0.2

		local function f1182(p1078, p1079)
			local humanoidRootPart51 = p1078.entity:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart51 then
				return (p1078:notify(p1079, "Twister Kicks — no HRP on attacker"))
			end
			local v3674 = v3671
			local v3675 = os.clock()
			while not f1181(humanoidRootPart51) do
				if v3672 <= os.clock() - v3675 then
					return (p1078:notify(p1079, "Twister Kicks — timeout waiting for particle"))
				end
				if not humanoidRootPart51.Parent then
					return (p1078:notify(p1079, "Twister Kicks — HRP gone before particle spawned"))
				end
				if not p1078.track.IsPlaying then
					return (p1078:notify(
						p1079,
						"Twister Kicks — track ended before particle spawned (feint?)"
					))
				end
				task.wait()
			end
			local v3676 = nil
			if Configuration3.expectToggleValue("EnableVisualizations") == true then
				v3676 = Instance.new("Part")
				v3676.Name = "TwisterKicks_Hitbox"
				v3676.Anchored = true
				v3676.CanCollide = false
				v3676.CanQuery = false
				v3676.CanTouch = false
				v3676.CastShadow = false
				v3676.Material = Enum.Material.ForceField
				v3676.Shape = Enum.PartType.Block
				v3676.Transparency = 0.4
				v3676.Parent = workspace
			end
			local v3677 = 0
			local v3678 = 0
			local v3679, v3680
			while p1078.track.IsPlaying and f1181(humanoidRootPart51) and
				humanoidRootPart51.Parent do
				local v3681 = players40.LocalPlayer
				if v3681 then
					v3681 = players40.LocalPlayer.Character
				end
				if v3681 then
					local t4456 = { v3681 }
					v3681 = t4456
				end
				if not v3681 then
					v3681 = {}
				end
				local hitbox6 = p1078:hitbox(
					humanoidRootPart51.CFrame,
					p1079.fhb,
					p1079.hso,
					v3674,
					v3681,
					Enum.PartType.Block
				)
				if v3676 then
					v3676.CFrame = humanoidRootPart51.CFrame
					v3676.Size = v3674
					if hitbox6 then
						v3680 = Color3.fromRGB(0, 255, 0)
					else
						v3680 = hitbox6
					end
					if not v3680 then
						v3680 = Color3.fromRGB(255, 0, 0)
					end
					v3676.Color = v3680
				end
				if hitbox6 then
					v3679 = v3673 <= os.clock() - v3677
					local v3682 = f1179()
					if v3682 and v3679 then
						v3677 = os.clock()
						local v3683 = v3664.new()
						v3683._when = 0
						v3683._type = v193
						v3683.ihbc = true
						v3683.hitbox = v3674
						v3683.name = "Twister Kicks (polled)"
						p1078:action(p1079, v3683)
					else
						QueuedBlocking3.invoke(
							QueuedBlocking3.BLOCK_TYPE_NORMAL,
							"Defender_BlockFallback",
							0.5
						)
						if 0.5 <= os.clock() - v3678 then
							v3678 = os.clock()
							local v3684 = not v3682 and "ParryCool" or "rate-limit"
							local v3685 = v3684

							local function f1183()
								p1078:notify(p1079, "Twister Kicks → block fallback (%s)", v3685)
							end

							pcall(f1183)
						end
					end
				end
				task.wait()
			end
			QueuedBlocking3.stop("Defender_BlockFallback")
			local v3686 = v3676
			if v3676 then
				local function f1184()
					v3686:Destroy()
				end

				pcall(f1184)
			end
		end

		return f1182
	end

	function t4332.Veinbreaker()
		local v3687 = getfenv().Action

		local function f1185(self, timing)
			local distance = self:distance(self.entity)
			timing.pfh = true
			local action = v3687.new()
			action._when = 0
			action._type = "Forced Full Dodge"
			action.hitbox = Vector3.new(30, 20, 35)
			action.name = string.format("(%.2f) Dynamic Veinbreaker Timing", distance)
			return (self:action(timing, action))
		end

		return f1185
	end

	function t4332.WSRoar()
		local v3689 = getfenv().Action

		local function f1186(self, timing)
			local distance = self:distance(self.entity)
			local action = v3689.new()
			action._when = 5400
			action._type = v193
			action.hitbox = Vector3.new(800, 800, 800)
			action.name = string.format("(%.2f) World Serpent Roar Timing", distance)
			return (self:action(timing, action))
		end

		return f1186
	end

	function t4332.WardensBlade()
		local RepeatInfo7 = getfenv().RepeatInfo
		local Latency38 = getfenv().Latency

		local function f1187(p1084, p1085)
			local function f1188()
				local iceBladeCenter = p1084.entity:FindFirstChild("IceBladeCenter")
				if not iceBladeCenter then
					return
				end
				if iceBladeCenter:FindFirstChild("IceSword") then
					return true
				end
			end

			p1084:hook("rc", f1188)
			local v3691 = RepeatInfo7.new(p1085, Latency38.rdelay(), p1084:uid(10))
			v3691.track = p1084.track
			p1085.fhb = false
			p1085.ieae = true
			p1085.iae = true
			p1085.rpue = true
			p1085.duih = true
			p1085.imdd = 0
			p1085.imxd = 100
			p1085._rsd = 750
			p1085._rpd = 400
			p1085.hitbox = Vector3.new(15, 15, 15)
			p1084:srpue(p1084.entity, p1085, v3691)
		end

		return f1187
	end

	function t4332.WeaponAerialAttackTest()
		local v3692 = getfenv().Action
		local Weapon8 = getfenv().Weapon

		local function f1189(self, timing)
			local data = Weapon8.data(self.entity)
			if not data then
				return
			end
			timing.iae = false
			timing.ffh = true
			timing.dp = false
			timing.pfht = 0.15
			timing.phd = true
			timing.pfh = true
			timing.nvfb = true
			local windup = nil
			local ispeed = self.track.Speed
			if data.type == "Dagger" then
				windup = 0.165 / self.track.Speed + 0.1
			elseif data.type == "Greataxe" then
				windup = 0.168 / self.track.Speed + 0.125
			elseif data.type == "Twinblade" then
				windup = 0.16 / self.track.Speed + 0.1
			elseif data.type == "Bow" then
				windup = 0.145 / self.track.Speed + 0.17
			elseif data.type == "Club" then
				windup = 0.163 / self.track.Speed + 0.14
			elseif data.type == "Pistol" then
				windup = 0.5 / data.ss
			elseif data.type == "Rifle" and not timing.name:match("Fist") then
				repeat
					task.wait()
				until self.track.Speed ~= ispeed
				windup = 0.3 / self.track.Speed
				if self.track.Speed == 0 then
					windup = 0.1
				end
			elseif data.type == "Rifle" then
				windup = 0.199 / self.track.Speed + 0.1
			elseif data.type == "Greatsword" then
				windup = 0.166 / self.track.Speed + 0.16
			elseif data.type == "Rapier" then
				windup = 0.225 / self.track.Speed + 0.08
			elseif data.type == "Greatcannon" then
				windup = 0.163 / self.track.Speed + 0.183
			elseif data.type == "Greathammer" then
				windup = 0.15 / self.track.Speed + 0.17
			elseif data.type == "Fist" then
				windup = 0.16 / self.track.Speed + 0.13
			elseif data.type == "Sword" or data.type == "Staff" then
				windup = 0.16 / self.track.Speed + 0.1
			elseif data.type == "Spear" then
				windup = 0.15 / self.track.Speed + 0.17
			end
			if not windup then
				return (self:notify(timing, "(%s) No windup for this weapon type.", data.type))
			end
			local action = v3692.new()
			action._when = windup * 1000
			action._type = v193
			action.hitbox = Vector3.new(
				data.length * 1.7,
				data.length * 3,
				data.length * 2.5
			)
			action.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f) Dynamic Weapon Aerial",
				data.oss,
				data.ss,
				self.track.Speed,
				data.length
			)
			return (self:action(timing, action))
		end

		return f1189
	end

	function t4332.WeaponFlourishTest()
		local v3695 = getfenv().Action
		local Weapon9 = getfenv().Weapon

		local function f1190(self, timing)
			local data = Weapon9.data(self.entity)
			if not data then
				return
			end
			timing.htype = Enum.PartType.Ball
			timing.fhb = false
			timing.hso = -5
			timing.nvfb = true
			timing.pbfb = false
			timing.ndfb = false
			timing.bfht = 0.3
			timing.dp = false
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.25
			timing.phds = 0.6
			local v3696
			if data.type == "Fist" or data.type == "Dagger" then
				timing.pbfb = true
				timing.bfht = 0.6
				v3696 = data.type == "Dagger" and 0.6 or 0.25
				timing.phds = v3696
				timing.pfh = false
				timing.dp = true
			end
			if data.type == "Sword" or data.type == "Staff" or
				(data.type == "Twinblade" or data.type == "Spear") or
				(data.type == "Club" or data.type == "Rifle" or data.type == "Pistol") then
				timing.pbfb = true
				timing.bfht = 0.6
				timing.phd = false
				timing.ffh = true
			end
			if data.type == "Greathammer" or data.type == "Greatcannon" or
				(data.type == "Greatsword" or data.type == "Greataxe") then
				timing.phd = false
				timing.ffh = true
				timing.pfht = 0.5
				timing.dp = false
			end
			local windup = nil
			if data.type == "Greataxe" then
				windup = 0.18 / self.track.Speed + 0.1
			elseif data.type == "Greathammer" then
				windup = 0.14 / self.track.Speed + 0.14
			elseif data.type == "Greatsword" then
				windup = 0.17 / self.track.Speed + 0.05
			elseif data.type == "Twinblade" then
				windup = 0.166 / self.track.Speed + 0.14
			elseif data.type == "Bow" then
				windup = 0.172 / self.track.Speed + 0.14
			elseif data.type == "Pistol" then
				windup = 0.5 / data.ss
			elseif data.type == "Greatcannon" then
				windup = 0.173 / self.track.Speed + 0.16
			elseif data.type == "Dagger" then
				windup = 0.165 / self.track.Speed + 0.1
			elseif data.type == "Rapier" then
				windup = 0.163 / self.track.Speed + 0.12
			elseif data.type == "Spear" then
				windup = 0.135 / self.track.Speed + 0.18
			elseif data.type == "Fist" then
				windup = 0.16 / self.track.Speed + 0.14
			elseif data.type == "Sword" or data.type == "Staff" then
				windup = 0.16 / self.track.Speed + 0.12
			elseif data.type == "Club" then
				windup = 0.16 / self.track.Speed + 0.15
			elseif data.type == "Rifle" then
				windup = 0.16 / self.track.Speed + 0.15
			end
			if not windup then
				return (self:notify(timing, "(%s) No windup for this weapon type.", data.type))
			end
			local action = v3695.new()
			action._when = windup * 1000
			action._type = v193
			action.hitbox = Vector3.new(
				data.length * 2.1,
				data.length * 2.1,
				data.length * 2.1
			)
			action.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f) Dynamic Weapon Flourish",
				data.oss,
				data.ss,
				self.track.Speed,
				data.length
			)
			return (self:action(timing, action))
		end

		return f1190
	end

	function t4332.WeaponRunningAttackTest()
		local v3699 = getfenv().Action
		local Weapon10 = getfenv().Weapon
		local players41 = game:GetService("Players")
		local v3700 = 0.3
		local t4459 = {
			Fist = 0.3,
			Dagger = 0.35,
			Sword = 0.35,
			Rapier = 0.3,
			Twinblade = 0.3,
			Spear = 0.35,
			Club = 0.35,
			Staff = 0.3,
			Greatsword = 0.35,
			Greataxe = 0.35,
			Greathammer = 0.35,
			Greatcannon = 0.35,
			Rifle = 0.3,
			Pistol = 0.3,
			Bow = 0.3
		}

		local function f1191(self, timing)
			local data = Weapon10.data(self.entity)
			if not data then
				return
			end
			timing.ffh = true
			timing.duih = false
			timing.fhb = true
			timing.dp = false
			timing.nvfb = true
			timing.pfht = 0.15
			local windup = nil
			if data.type == "Dagger" then
				windup = 0.1 / self.track.Speed + 0.08
			elseif data.type == "Greatsword" then
				windup = 0.14 / self.track.Speed + 0.14 + 0.08 / data.ss
			elseif data.type == "Greatcannon" then
				windup = 0.16 / self.track.Speed + 0.18 + 0.1 / data.ss
			elseif data.type == "Greataxe" then
				windup = 0.18 / self.track.Speed + 0.2 + 0.15 / data.ss
			elseif data.type == "Greathammer" then
				windup = 0.17 / self.track.Speed + 0.2 + 0.15 / data.ss
			elseif data.type == "Spear" then
				windup = 0.1 / self.track.Speed + 0.1 + 0.06 / data.ss
			elseif data.type == "Pistol" then
				repeat
					task.wait()
				until 0.1 <= self.track.Speed
				windup = 0.22 / self.track.Speed
			elseif data.type == "Rifle" then
				windup = 0.09 / self.track.Speed + 0.09 + 0.08 / data.ss
			elseif data.type == "Sword" then
				windup = 0.09 / self.track.Speed + 0.08 + 0.08 / data.ss
			elseif data.type == "Rapier" then
				windup = 0.17 / self.track.Speed + 0.02
			elseif data.type == "Club" then
				windup = 0.12 / self.track.Speed + 0.08 + 0.08 / data.ss
			elseif data.type == "Bow" then
				windup = 0.11 / self.track.Speed + 0.08
			elseif data.type == "Twinblade" then
				windup = 0.11 / self.track.Speed + 0.08 + 0.08 / data.ss
			elseif data.type == "Fist" then
				windup = 0.1 / self.track.Speed + 0.08
			elseif data.type == "Staff" then
				windup = 0.1 / self.track.Speed + 0.1 + 0.08 / data.ss
			end
			if not windup then
				return (self:notify(timing, "(%s) No windup for this weapon type.", data.type))
			end
			timing.bp = true
			timing.silent = true
			timing.bpd = math.clamp(windup * 0.6, 0.08, 0.3)
			local v3702 = t4459[data.type]
			if not v3702 then
				v3702 = v3700
			end
			timing.bpw = v3702
			timing.vfl = true
			timing.drl = true
			local v3703 = 0
			local t4461 = players41.LocalPlayer
			if t4461 then
				t4461 = t4461.Character
			end
			if t4461 then
				t4461 = t4461:FindFirstChild("HumanoidRootPart")
			end
			local t4462 = self.entity
			if t4462 then
				t4462 = self.entity:FindFirstChild("HumanoidRootPart")
			end
			if t4461 and t4462 then
				local t4463 = t4462.Position - t4461.Position
				if 0.01 < t4463.Magnitude then
					local Unit4 = t4463.Unit
					v3703 = -(t4462.AssemblyLinearVelocity - t4461.AssemblyLinearVelocity):Dot(Unit4)
				end
			end
			local v3704 = math.clamp(v3703 * 5, 0, 100)
			local t4464 = v3699.new()
			t4464._when = math.max((windup * 1000 - v3704) * 0.9, 50)
			t4464._type = v193
			t4464.hitbox = Vector3.new(
				data.length * 2.75,
				data.length * 2.5,
				data.length * 3
			)
			t4464.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f) [close=%.1f] Dynamic Weapon Run",
				data.oss,
				data.ss,
				self.track.Speed,
				data.length,
				v3703
			)
			if data.type == "Twinblade" then
				t4464.hitbox = Vector3.new(
					data.length * 2.31,
					data.length * 1.7,
					data.length * 3.6
				)
				local v3705 = v3699.new()
				v3705._when = t4464._when + 300 / data.ss
				v3705._type = v193
				v3705.hitbox = t4464.hitbox
				v3705.name = "(2)" .. " " .. t4464.name
				self:action(timing, v3705)
			end
			return (self:action(timing, t4464))
		end

		return f1191
	end

	function t4332.WeaponTest()
		local v3706 = getfenv().Action
		local Weapon11 = getfenv().Weapon
		local Signal5 = getfenv().Signal
		local Configuration4 = getfenv().Configuration
		local _ = getfenv().RepeatInfo
		local _ = getfenv().Latency
		local TaskSpawner6 = getfenv().TaskSpawner
		local _ = getfenv().StateListener
		local t4465 = {
			Fist = 2.7,
			Dagger = 2.7,
			Sword = 2.2,
			Rapier = 2.4,
			Twinblade = 2.4,
			Spear = 2.5,
			Club = 2.4,
			Staff = 2,
			Greatsword = 2,
			Greataxe = 2.2,
			Greathammer = 2.1,
			Greatcannon = 2.1,
			Rifle = 2.2,
			Pistol = 2,
			Bow = 2.1
		}
		local t4466 = {
			Fist = 0.08,
			Dagger = 0.14,
			Sword = 0.16,
			Rapier = 0.1,
			Twinblade = 0.08,
			Spear = 0.14,
			Club = 0.14,
			Staff = 0.12,
			Greatsword = 0.22,
			Greataxe = 0.2,
			Greathammer = 0.2,
			Greatcannon = 0.28,
			Rifle = 0.1,
			Pistol = 0.08,
			Bow = 0.12
		}
		local v3707 = 0.1
		local v3708 = 2.4
		local v3709 = 0.12
		local t4467 = { ["Purple Cloud"] = 2.7 }
		local t4468 = { ["Purple Cloud"] = 0.1 }

		local function f1192(p1092, p1093)
			if p1092.entity.Name:match("evengarde") and
				(p1093.name:match("1SwordSwing1") or p1093.name:match("1SwordSwing2")) then
				if _G.EvengardeSwingGuard and os.clock() - _G.EvengardeSwingGuard < 4 then
					return
				end
				_G.EvengardeSwingGuard = os.clock()
				p1093.ndfb = true
				p1093.pbfb = true
				p1093.bfht = 0.15

				local function f1193()
					task.wait(0.4)
					local v3710 = os.clock()
					while os.clock() - v3710 < 3 do
						local v3711 = v3706.new()
						v3711._when = 0
						v3711._type = v193
						v3711.hitbox = Vector3.new(55, 55, 55)
						v3711.name = "Evengarde Sword Swing"
						p1092:action(p1093, v3711)
						task.wait(0.01)
					end
				end

				TaskSpawner6.spawn("EvengardeSwingParry", f1193)
				return
			end
			local t4469 = Weapon11.data(p1092.entity)
			if not t4469 then
				return
			end
			if not p1092.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			if p1092._lastWeaponTestSchedule and
				os.clock() - p1092._lastWeaponTestSchedule < v3707 then
				return (p1092:notify(
					p1093,
					"Skipping — duplicate WeaponTest call %.2fs after last action (guard %.2fs).",
					os.clock() - p1092._lastWeaponTestSchedule,
					v3707
				))
			end
			p1092._lastWeaponTestSchedule = os.clock()
			p1093.htype = Enum.PartType.Ball
			p1093.fhb = false
			p1093.hso = -5
			p1093.nvfb = true
			p1093.pbfb = false
			p1093.ndfb = false
			p1093.bfht = 0.3
			p1093.dp = false
			p1093.pfh = true
			p1093.phd = true
			p1093.pfht = 0.25
			p1093.phds = 0.6
			local v3712
			if t4469.type == "Fist" or t4469.type == "Dagger" then
				p1093.pbfb = true
				p1093.bfht = 0.6
				v3712 = t4469.type == "Dagger" and 0.6 or 0.25
				p1093.phds = v3712
				p1093.pfh = false
				p1093.dp = true
			end
			if t4469.type == "Sword" or t4469.type == "Staff" or
				(t4469.type == "Twinblade" or t4469.type == "Spear") or
				(t4469.type == "Club" or t4469.type == "Rifle" or t4469.type == "Pistol") then
				p1093.pbfb = true
				p1093.bfht = 0.3
				p1093.phd = false
				p1093.duih = false
				p1093.ffh = true
				p1093.pfht = 0.5
			end
			if t4469.type == "Greathammer" or t4469.type == "Greatcannon" or
				(t4469.type == "Greatsword" or t4469.type == "Greataxe") then
				p1093.phd = false
				p1093.duih = false
				p1093.ffh = true
				p1093.pfht = 0.5
				p1093.dp = false
			end
			local v3713 = nil
			local Speed6 = p1092.track.Speed
			if t4469.type == "Greataxe" and p1092.track.Speed ~= 1 then
				v3713 = 0.171 / p1092.track.Speed + 0.07
			elseif t4469.type == "Greataxe" and p1092.track.Speed == 1 then
				v3713 = 0.171 / p1092.track.Speed + 0.2 / t4469.ss
			elseif t4469.type == "Greathammer" and p1092.track.Speed ~= 1 then
				v3713 = 0.15 / p1092.track.Speed + 0.15
			elseif t4469.type == "Greathammer" and p1092.track.Speed == 1 then
				v3713 = 0.15 / p1092.track.Speed + 0.2 / t4469.ss
			elseif t4469.type == "Greatcannon" and p1092.track.Speed ~= 1 then
				v3713 = 0.155 / p1092.track.Speed + 0.11
			elseif t4469.type == "Greatcannon" and p1092.track.Speed == 1 then
				v3713 = 0.155 / p1092.track.Speed + 0.25
			elseif t4469.type == "Rapier" then
				v3713 = 0.155 / p1092.track.Speed + 0.07
			elseif t4469.type == "Bow" then
				v3713 = 0.147 / p1092.track.Speed + 0.11
			elseif t4469.type == "Pistol" and not p1093.name:match("Shot") then
				v3713 = 0.3 / t4469.ss
			elseif t4469.type == "Pistol" and p1093.name:match("Shot") then
				repeat
					task.wait()
				until p1092.track.Speed ~= Speed6
				v3713 = 0.075 / p1092.track.Speed
				if p1092.track.Speed == 0 then
					v3713 = 0.1
				end
			elseif t4469.type == "Rifle" and p1093.name:match("2") then
				repeat
					task.wait()
				until p1092.track.Speed ~= Speed6
				v3713 = 0.15 / p1092.track.Speed
				if p1092.track.Speed == 0 then
					v3713 = 0.1
				end
			elseif t4469.type == "Rifle" then
				v3713 = 0.174 / p1092.track.Speed + 0.075
			elseif t4469.type == "Club" then
				v3713 = 0.18 / p1092.track.Speed + 0.05
			elseif t4469.type == "Twinblade" then
				v3713 = 0.15 / p1092.track.Speed
			elseif t4469.type == "Spear" then
				v3713 = 0.15 / p1092.track.Speed + 0.05
			elseif t4469.type == "Greatsword" then
				v3713 = 0.158 / p1092.track.Speed + 0.1
			elseif t4469.type == "Fist" then
				v3713 = 0.14 / p1092.track.Speed + 0.08
			elseif t4469.type == "Dagger" then
				v3713 = 0.15 / p1092.track.Speed + 0.025
			elseif t4469.type == "Staff" then
				v3713 = 0.3
			elseif t4469.type == "Sword" then
				v3713 = 0.15 / p1092.track.Speed + 0.05
			end
			if p1092.entity.Name:lower():match("titus") and t4469.type == "Fist" then
				repeat
					task.wait()
				until 0 < p1092.track.Speed
				local v3714 = p1092.track.Speed + 0.2
				p1092:notify(p1093, "Titus M1 Windup")
				local v3715 = v3706.new()
				v3715._when = 429.4 / v3714
				v3715._type = v193
				local v3716 = t4465[t4469.type]
				if not v3716 then
					v3716 = v3708
				end
				local v3717 = t4469.length * v3716
				v3715.hitbox = Vector3.new(v3717, v3717, v3717)
				v3715.name = string.format("(%.2f) Titus M1 Windup", v3714)
				return (p1092:action(p1093, v3715))
			end
			if not v3713 then
				return (p1092:notify(p1093, "(%s) No windup for this weapon type.", t4469.type))
			end
			p1093.bp = true
			p1093.silent = true
			p1093.bpd = math.clamp(v3713 * 0.6, 0.15, 0.3)
			local key93 = t4469.hw
			if key93 then
				key93 = t4469.hw.Name
			end
			local v3718
			if key93 then
				v3718 = t4468[key93]
			else
				v3718 = key93
			end
			if not v3718 then
				v3718 = t4466[t4469.type]
			end
			if not v3718 then
				v3718 = v3709
			end
			p1093.bpw = v3718
			p1093.bpf = 0.1
			p1093.vfl = true
			p1093.drl = true
			local v3719 = v3706.new()
			v3719._when = v3713 * 1000
			v3719._type = v193
			local v3720
			if key93 then
				v3720 = t4467[key93]
			else
				v3720 = key93
			end
			if not v3720 then
				v3720 = t4465[t4469.type]
			end
			if not v3720 then
				v3720 = v3708
			end
			local v3721 = t4469.length * v3720
			v3719.hitbox = Vector3.new(v3721, v3721, v3721)
			p1093.bpwTrail = true
			local _ = string.format
			local oss = t4469.oss
			local ss = t4469.ss
			local Speed7 = p1092.track.Speed
			local length = t4469.length
			local v3722
			if key93 then
				v3722 = t4467[key93]
				if not v3722 then
					v3722 = t4468[key93]
				end
			else
				v3722 = key93
			end
			v3722 = v3722 and string.format(" [%s]", key93) or ""
			v3719.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f) Dynamic Weapon Swing%s",
				oss,
				ss,
				Speed7,
				length,
				v3722
			)
			p1092:action(p1093, v3719)
			local _lastScheduledAction2 = p1092._lastScheduledAction
			local v3723 = Signal5.new(p1092.entity.DescendantAdded)
			p1092.tmaid:add(v3723:connect(
				"WeaponTest_DetectFakeSwing",
				((function(c0,c1)
					return (function(h)
					local O = h[0]
					local S = h[1]
					return function(h)
						if not O then
							return
						end
						if h.Name ~= "REP_SOUND_5115545256" and h.Name ~= "REP_SOUND_4954198253" then
							return
						end
						local h = S.expectToggleValue("AllowFailure")
						local Z = S.expectOptionValue("FailureRate") or 0
						if h and Z > 0 then
							if math.random() * 100 < Z then
								return
							end
						end
						O:cancel()
					end
				end)({[0]=c0,[1]=c1})
				end)(_lastScheduledAction2, Configuration4))
			))
		end

		return f1192
	end

	function t4332.WeaponUppercutTest()
		local v3724 = getfenv().Action
		local Weapon12 = getfenv().Weapon
		local v3725 = 6
		local v3726 = 2.4
		local v3727 = 1.4
		local t4470 = {
			Fist = 2.7,
			Dagger = 2.7,
			Sword = 2.4,
			Rapier = 2.4,
			Twinblade = 2.4,
			Spear = 2.5,
			Club = 2.4,
			Staff = 2,
			Greatsword = 2,
			Greataxe = 2.2,
			Greathammer = 2.1,
			Greatcannon = 2.1,
			Rifle = 2.2,
			Pistol = 2,
			Bow = 2.1
		}

		local function f1194(self, timing)
			local data = Weapon12.data(self.entity)
			if not data then
				return
			end
			timing.ffh = true
			timing.phd = true
			timing.nvfb = true
			timing.pfht = 0.25
			timing.phds = 1
			local windup = nil
			if data.type == "Dagger" then
				windup = 0.166 / self.track.Speed + 0.12
			elseif data.type == "Greataxe" then
				windup = 0.141 / self.track.Speed + 0.1
			elseif data.type == "Greathammer" then
				windup = 0.15 / self.track.Speed + 0.1
			elseif data.type == "Greatsword" then
				windup = 0.157 / self.track.Speed + 0.1
			elseif data.type == "Greatcannon" then
				windup = 0.166 / self.track.Speed + 0.1
			elseif data.type == "Twinblade" then
				windup = 0.163 / self.track.Speed + 0.13
			elseif data.type == "Bow" then
				windup = 0.15 / self.track.Speed + 0.14
			elseif data.type == "Club" then
				windup = 0.166 / self.track.Speed + 0.14
			elseif data.type == "Pistol" then
				repeat
					task.wait()
				until 0.1 <= self.track.Speed
				windup = 0.166 / self.track.Speed + 0.15
			elseif data.type == "Rifle" then
				windup = 0.159 / self.track.Speed + 0.14
			elseif data.type == "Rapier" then
				windup = 0.181 / self.track.Speed + 0.13
			elseif data.type == "Fist" then
				windup = 0.15 / self.track.Speed + 0.12
			elseif data.type == "Sword" or data.type == "Staff" then
				windup = 0.15 / self.track.Speed + 0.1
			elseif data.type == "Spear" then
				windup = 0.163 / self.track.Speed + 0.1 + 0.05 / data.ss
			end
			if not windup then
				return (self:notify(timing, "(%s) No windup for this weapon type.", data.type))
			end
			timing.bp = true
			timing.silent = true
			timing.bpd = math.clamp(windup * 0.6, 0.15, 0.3)
			timing.drl = true
			timing.hso = v3725
			local v3729 = t4470[data.type]
			if not v3729 then
				v3729 = v3726
			end
			local v3730 = data.length * v3729
			local v3731 = Vector3.new(v3730 * v3727, v3730, v3730)
			local action = v3724.new()
			action._when = windup * 1000
			action._type = v193
			action.hitbox = v3731
			action.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f, mult=%.1f) Dynamic Weapon Upper",
				data.oss,
				data.ss,
				self.track.Speed,
				data.length,
				v3729
			)
			return (self:action(timing, action))
		end

		return f1194
	end

	function t4332.WhalingCrit()
		local v3733 = getfenv().Action

		local function f1195(self, timing)
			local distance = self:distance(self.entity)
			local action = v3733.new()
			action._when = math.min(300 + distance * 6.5)
			action._type = v193
			action.hitbox = Vector3.new(17, 10, 18)
			action.name = string.format("(%.2f) Dynamic Whaling Crit Timing", distance)
			return (self:action(timing, action))
		end

		return f1195
	end

	function t4332.WindBlade()
		local PartTiming31 = getfenv().PartTiming
		local v3735 = getfenv().Action
		local ProjectileTracker21 = getfenv().ProjectileTracker
		local Defense30 = getfenv().Defense
		local Latency39 = getfenv().Latency

		local function f1196(p1098, p1099)
			if not workspace:FindFirstChild("Thrown") then
				return
			end

			local function f1197(p1100)
				local v3736
				v3736 = p1100.Name == "WindSlashProjectile"
				return v3736
			end

			local v3737 = ProjectileTracker21.new(f1197)
			task.wait(0.5 - Latency39.rtt())
			if p1098:distance(p1098.entity) <= 20 then
				local v3738 = v3735.new()
				v3738._type = v193
				v3738._when = 0
				v3738.name = "Arc Beam Close Timing"
				v3738.ihbc = true
				return (p1098:action(p1099, v3738))
			end
			local v3739 = v3735.new()
			v3739._when = 0
			v3739._type = v193
			v3739.name = "Wind Slash Part"
			local t4472 = PartTiming31.new()
			t4472.uhc = true
			t4472.duih = true
			t4472.fhb = true
			t4472.name = "WindSlashProjectile"
			t4472.hitbox = Vector3.new(10, 10, 10)
			t4472.actions:push(v3739)
			t4472.cbm = true
			Defense30.cdpo(v3737:wait(), t4472)
		end

		return f1196
	end

	function t4332.WindCarve()
		local QueuedBlocking4 = getfenv().QueuedBlocking
		local Configuration5 = getfenv().Configuration
		local Mantra24 = getfenv().Mantra
		local v3740 = "rbxassetid://15714151635"

		local function f1198(p1101)
			if not p1101 then
				return false
			end
			local _ = next
			local v3741, v3742
			v3742, v3741 = p1101:GetDescendants()
			while true do
				local v3743
				v3741, v3743 = next(v3742, v3741)
				if v3741 == nil then
					break
				end
				if v3743:IsA("Animator") then
					local _ = next
					local v3744, v3745
					v3745, v3744 = v3743:GetPlayingAnimationTracks()
					while true do
						local t4473
						v3744, t4473 = next(v3745, v3744)
						if v3744 == nil then
							break
						end
						local Animation3 = t4473.Animation
						if Animation3 and tostring(Animation3.AnimationId) == v3740 then
							return true
						end
					end
				end
			end
			return false
		end

		local players42 = game:GetService("Players")

		local function f1199(p1102, p1103)
			local instance = p1102.instance
			local v3746
			if instance then
				local IsA4 = instance:IsA("BasePart")
				local v3747 = IsA4
				local v3748 = instance
				if IsA4 then
					v3747 = false
					v3748 = false

					local function f1200(p1104)
						if v3748 or v3747 then
							return
						end
						v3748 = true
						QueuedBlocking4.invoke(
							QueuedBlocking4.BLOCK_TYPE_NORMAL,
							"Defender_StartBlock",
							20
						)

						local function f1201()
							p1102:notify(p1103, "[WindCarve] Block — %s", p1104)
						end

						pcall(f1201)
					end

					local function f1202(p1105)
						if v3747 then
							return
						end
						v3747 = true
						if v3748 then
							QueuedBlocking4.empty()
						end

						local function f1203()
							p1102:notify(p1103, "[WindCarve] end — %s", p1105)
						end

						pcall(f1203)
					end

					local function f1204()
						local function f1205()
							return instance.Position
						end

						local v3749, v3750
						v3750, v3749 = pcall(f1205)
						if not v3750 then
							return nil
						end
						local v3751 = nil
						local huge10 = math.huge
						local _ = next
						local v3752, v3753
						v3753, v3752 = players42:GetPlayers()
						local humanoidRootPart52
						while true do
							local t4474
							v3752, t4474 = next(v3753, v3752)
							if v3752 == nil then
								break
							end
							if t4474 ~= players42.LocalPlayer then
								local Character42 = t4474.Character
								if Character42 then
									humanoidRootPart52 = Character42:FindFirstChild("HumanoidRootPart")
								else
									humanoidRootPart52 = Character42
								end
								if humanoidRootPart52 then
									local Magnitude17 = (humanoidRootPart52.Position - v3749).Magnitude
									if Magnitude17 < huge10 then
										v3751 = Character42
										huge10 = Magnitude17
									end
								end
							end
						end
						return v3751
					end

					if not f1198((f1204())) then
						p1102:notify(
							p1103,
							"[WindCarve] skipped — Wind Carve cast anim not playing on attacker"
						)
						return
					end
					local t4475 = f1204()
					t4475 = t4475 and Mantra24.data(t4475, "Mantra:CarveWind{{Wind Carve}}") or nil
					if t4475 then
						local v3754 = t4475.stratus * 1.4 + t4475.cloud * 0.9
						p1103.hitbox = Vector3.new(16 + v3754, 16 + v3754, 16 + v3754)
						p1102:notify(
							p1103,
							"[WindCarve] hitbox sized from attacker — stratus=%d cloud=%d → %d studs",
							t4475.stratus,
							t4475.cloud,
							20 + v3754
						)
					elseif not (p1103.hitbox and
						not (p1103.hitbox.X == 0 and p1103.hitbox.Y == 0 and p1103.hitbox.Z == 0)) then
						p1103.hitbox = Vector3.new(50, 50, 50)
						p1102:notify(
							p1103,
							"[WindCarve] couldn't resolve attacker — using default 50x50x50 hitbox"
						)
					end

					local function f1206()
						return p1103.hitbox
					end

					local function f1207()
						local function f1208()
							return instance.Position
						end

						local v3755, v3756
						v3756, v3755 = pcall(f1208)
						if not v3756 then
							return false
						end
						local v3757 = players42.LocalPlayer
						if v3757 then
							v3757 = players42.LocalPlayer.Character
						end
						if v3757 then
							local t4476 = { v3757 }
							v3757 = t4476
						end
						if not v3757 then
							v3757 = {}
						end
						local v3758 = p1103.htype
						if not v3758 then
							v3758 = Enum.PartType.Block
						end
						return (p1102:hitbox(
							CFrame.new(v3755),
							false,
							0,
							f1206(),
							v3757,
							v3758
						))
					end

					v3746 = Configuration5.expectToggleValue("EnableVisualizations") == true
					if v3746 then
						local function f1209()
							local v3759 = Instance.new("Part")
							v3759.Name = "WindCarve_Hitbox"
							v3759.Anchored = true
							v3759.CanCollide = false
							v3759.CanQuery = false
							v3759.CanTouch = false
							v3759.CastShadow = false
							v3759.Material = Enum.Material.ForceField
							v3759.Shape = Enum.PartType.Block
							v3759.Size = f1206()
							v3759.Transparency = 0.4
							v3759.Parent = workspace
							while not v3747 do
								local function f1210()
									return instance.Position
								end

								local v3760, v3761
								v3761, v3760 = pcall(f1210)
								if not v3761 then
									break
								end
								v3759.CFrame = CFrame.new(v3760)
								v3759.Size = f1206()
								local v3762 = f1207() and Color3.fromRGB(0, 255, 0) or
									Color3.fromRGB(255, 0, 0)
								v3759.Color = v3762
								task.wait()
							end

							local function f1211()
								v3759:Destroy()
							end

							pcall(f1211)
						end

						task.spawn(f1209)
					else
						p1102:notify(
							p1103,
							"[WindCarve] no hitbox drawn — EnableVisualizations is OFF"
						)
					end

					local function f1212()
						local v3763 = os.clock()
						local v3764 = false
						while not (v3747 or not (os.clock() - v3763 < 10)) do
							if f1207() then
								f1200("in hitbox")
							end
							if 0.05 <= os.clock() - v3763 then
								local function f1213()
									return instance.Transparency
								end

								local v3765, v3766
								v3766, v3765 = pcall(f1213)
								if not v3766 then
									return (f1202("AirSwirl destroyed"))
								end
								if not (v3764 or not (v3765 < 1)) then
									v3764 = true
								end
								if v3764 and 1 <= v3765 then
									return (f1202("Transparency back to 1"))
								end
							end
							task.wait()
						end
						if not v3764 then
							return (f1202("active phase never started"))
						end
						if not v3747 then
							f1202("timeout (10s)")
						end
					end

					task.spawn(f1212)
					return
				end
			end
		end

		return f1199
	end

	function t4332.WindGun()
		local v3767 = getfenv().Action

		local function f1214(self, timing)
			timing.ffh = true
			local distance = self:distance(self.entity)
			local action = v3767.new()
			action._when = 400
			if 20 <= distance then
				action._when = 550
			end
			action._type = v193
			action.name = string.format("(%.2f) Dynamic Wind Gun Timing", distance)
			action.hitbox = Vector3.new(30, 20, 40)
			return (self:action(timing, action))
		end

		return f1214
	end

	function t4332.WraithclawCrit()
		local v3769 = getfenv().Action
		local RepeatInfo8 = getfenv().RepeatInfo
		local Latency40 = getfenv().Latency

		local function f1215(self, timing)
			local info = RepeatInfo8.new(timing, Latency40.rdelay(), self:uid(10))
			info.track = self.track
			v3769.new()
			timing.fhb = false
			timing.rpue = true
			timing.duih = true
			timing.imdd = 0
			timing.imxd = 100
			timing._rsd = 450
			timing._rpd = 500
			timing.hitbox = Vector3.new(18, 15, 27)
			self:srpue(self.entity, timing, info)
		end

		return f1215
	end

	function t4332.WyrmCrit()
		local v3771 = getfenv().Action

		local function f1216(self, timing)
			timing.ffh = true
			timing.duih = false
			local dist = self:distance(self.entity)
			if dist <= 20 then
				local v3772 = v3771.new()
				v3772._when = 500
				v3772._type = v193
				v3772.ihbc = true
				v3772.name = string.format("(%.2f) Close Wyrm Crit Timing", dist)
				return (self:action(timing, v3772))
			end
			local v3773 = v3771.new()
			v3773._when = 650
			v3773._type = v193
			v3773.ihbc = true
			v3773.name = string.format("(%.2f) Far Wyrm Crit Timing", dist)
			return (self:action(timing, v3773))
		end

		return f1216
	end

	local t4477 = {}

	function t4477.Mantra()
		local t4478 = {}

		function t4478:data(p1112)
			local text20 = game:GetService("Players"):GetPlayerFromCharacter(self)
			if text20 then
				text20 = text20:FindFirstChild("Backpack")
			end
			if text20 then
				text20 = text20:FindFirstChild(p1112)
			end
			if text20 then
				text20 = text20:GetAttribute("RichStats")
			end
			local v3774
			if text20 then
				v3774 = string.match(text20, "%[Blast%]")
			else
				v3774 = text20
			end
			local v3775
			if text20 then
				v3775 = string.match(text20, "%[Spring[^%]]*%]")
			else
				v3775 = text20
			end
			local token9
			if text20 then
				token9 = string.match(text20, "(%d+)%s*[xX]%s*Drift Shard")
			else
				token9 = text20
			end
			local token10
			if text20 then
				token10 = string.match(text20, "(%d+)%s*[xX]%s*Rush Shard")
			else
				token10 = text20
			end
			local token11
			if text20 then
				token11 = string.match(text20, "(%d+)%s*[xX]%s*Perfect Lens")
			else
				token11 = text20
			end
			local token12
			if text20 then
				token12 = string.match(text20, "(%d+)%s*[xX]%s*Crystal Lens")
			else
				token12 = text20
			end
			local token13
			if text20 then
				token13 = string.match(text20, "(%d+)%s*[xX]%s*Stratus Stone")
			else
				token13 = text20
			end
			local token14
			if text20 then
				token14 = string.match(text20, "(%d+)%s*[xX]%s*Cloudstone")
			else
				token14 = text20
			end
			local token15
			if text20 then
				token15 = string.match(text20, "(%d+)%s*[xX]%s*Glass Stone")
			else
				token15 = text20
			end
			if text20 then
				text20 = string.match(text20, "(%d+)%s*[xX]%s*Magnifying Stone")
			end
			local t4479 = {}
			v3774 = v3774 and true or false
			t4479.blast = v3774
			v3775 = v3775 and true or false
			t4479.spring = v3775
			token9 = token9 and tonumber(token9) or 0
			t4479.drift = token9
			token10 = token10 and tonumber(token10) or 0
			t4479.rush = token10
			token11 = token11 and tonumber(token11) or 0
			t4479.perfect = token11
			token12 = token12 and tonumber(token12) or 0
			t4479.crystal = token12
			token13 = token13 and tonumber(token13) or 0
			t4479.stratus = token13
			token14 = token14 and tonumber(token14) or 0
			t4479.cloud = token14
			token15 = token15 and tonumber(token15) or 0
			t4479.glass = token15
			text20 = text20 and tonumber(text20) or 0
			t4479.magnifying = text20
			return t4479
		end

		return t4478
	end

	function t4477.ProjectileListener()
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
	end

	function t4477.ProjectileTracker()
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
	end

	function t4477.TerrainListener()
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
	end

	function t4477.Waiter()
		local t4490 = {}
		local Latency41 = getfenv().Latency

		function t4490.ftrack(p1118, p1119)
			local _ = next
			local v3786, v3787
			v3787, v3786 = p1119:GetPlayingAnimationTracks()
			while true do
				local t4491
				v3786, t4491 = next(v3787, v3786)
				if v3786 == nil then
					break
				end
				local Animation4 = t4491.Animation
				if Animation4 and Animation4.AnimationId == p1118 then
					return t4491
				end
			end
		end

		function t4490.stw(_, p1120, p1121)
			local v3788 = os.clock()
			local v3789 = Latency41.rtt()
			while os.clock() - v3788 <= p1120 - v3789 do
				task.wait()
				p1121()
			end
		end

		function t4490.fet(p1122, p1123)
			while task.wait() do
				local v3790 = t4490.ftrack(p1122, p1123)
				if v3790 then
					return v3790
				end
			end
		end

		return t4490
	end

	function t4477.Weapon()
		local _ = getfenv().Action
		local t4492 = {}

		local function f1218(p1124)
			local thrown12 = workspace:FindFirstChild("Thrown")
			if not thrown12 then
				return nil
			end
			local FindFirstChild10 = thrown12:FindFirstChild("Attach_" .. p1124)
			if FindFirstChild10 then
				return (FindFirstChild10:FindFirstChild("HandWeapon"))
			end
			return nil
		end

		function t4492:data()
			local v3791 = self:FindFirstChild("LeftHand")
			local rightHand = self:FindFirstChild("RightHand")
			if not (v3791 or rightHand) then
				return
			end
			if v3791 then
				v3791 = v3791:FindFirstChild("HandWeapon")
			end
			if not (v3791 or not rightHand) then
				v3791 = rightHand:FindFirstChild("HandWeapon")
			end
			if not v3791 then
				v3791 = f1218(self.Name)
			end
			if not v3791 then
				return
			end
			local stats = v3791:FindFirstChild("Stats")
			if not stats then
				return
			end
			local swingSpeed = stats:FindFirstChild("SwingSpeed")
			if not swingSpeed then
				return
			end
			local length2 = stats:FindFirstChild("Length")
			if not length2 then
				return
			end
			local type3 = v3791:FindFirstChild("Type")
			if not type3 then
				return
			end
			local v3792 = false
			local _ = next
			local v3793, v3794
			v3794, v3793 = v3791:GetChildren()
			while true do
				local t4493
				v3793, t4493 = next(v3794, v3793)
				if v3793 == nil then
					break
				end
				if t4493:IsA("ParticleEmitter") and t4493.Texture == "rbxassetid://11889781532" then
					v3792 = true
					break
				end
			end
			local t4494 = { hw = v3791, ss = swingSpeed.Value }
			local v3795 = swingSpeed:GetAttribute("OldValue")
			if not v3795 then
				v3795 = swingSpeed.Value
			end
			t4494.oss = v3795
			t4494.length = length2.Value
			local Value10 = type3.Value
			if not Value10 then
				Value10 = v194
			end
			t4494.type = Value10
			t4494.nemesis = v3792
			return t4494
		end

		function t4492.handWeapon(p1125)
			local v3796 = p1125:FindFirstChild("LeftHand")
			local rightHand2 = p1125:FindFirstChild("RightHand")
			if v3796 then
				v3796 = v3796:FindFirstChild("HandWeapon")
			end
			if not (v3796 or not rightHand2) then
				v3796 = rightHand2:FindFirstChild("HandWeapon")
			end
			if not v3796 then
				v3796 = f1218(p1125.Name)
			end
			return v3796
		end

		return t4492
	end

	local t4495 = {
		modules = {},
		globals = {}
	}
	local v3797 = p684("Game/Timings/Action")
	local v3798 = p684("Utility/Configuration")
	local t4496 = p684("Utility/Filesystem")
	local v3799 = p684("Utility/Finder")
	local v3800 = p684("Features/Combat/Objects/HitboxOptions")
	local v3801 = p684("Game/InputClient")
	local Logger_2 = p684("Utility/Logger")
	local v3803 = p684("Utility/Maid")
	local v3804 = p684("Game/Timings/PartTiming")
	local v3805 = p684("Game/QueuedBlocking")
	local v3806 = p684("Features/Combat/Objects/RepeatInfo")
	local v3807 = p684("Utility/Signal")
	local v3808 = p684("Features/Combat/StateListener")
	local v3809 = p684("Features/Combat/Targeting")
	local v3810 = p684("Features/Combat/Objects/Task")
	local v3811 = p684("Utility/TaskSpawner")
	local v3812 = p684("Game/Timings/Timing")
	local t4497 = t4496.new("LarpantirX/Modules")
	local new8 = t4496.new
	local f1219 = t4497.append
	local v3813 = new8(f1219(t4497, "Globals"))
	f1219 = {}

	function t4495.execute(p1126, p1127, p1128, p1129)
		local v3814 = p684("Features/Combat/Defense")
		local v3815 = p684("Game/Latency")
		getfenv(p1126).Timing = v3812
		getfenv(p1126).PartTiming = v3804
		getfenv(p1126).Defense = v3814
		getfenv(p1126).Action = v3797
		getfenv(p1126).Task = v3810
		getfenv(p1126).Maid = v3803
		getfenv(p1126).Signal = v3807
		getfenv(p1126).InputClient = v3801
		getfenv(p1126).TaskSpawner = v3811
		getfenv(p1126).Targeting = v3809
		getfenv(p1126).Finder = v3799
		getfenv(p1126).Logger = Logger_2
		getfenv(p1126).HitboxOptions = v3800
		getfenv(p1126).RepeatInfo = v3806
		getfenv(p1126).StateListener = v3808
		getfenv(p1126).Latency = v3815
		getfenv(p1126).Configuration = v3798
		getfenv(p1126).QueuedBlocking = v3805
		local _ = next
		local v3816 = not p1129 and t4495.globals or {}
		local v3817 = nil
		while true do
			local v3818
			v3817, v3818 = next(v3816, v3817)
			if v3817 == nil then
				break
			end
			getfenv(p1126)[v3817] = v3818
		end
		local t4498, v3819
		v3819, t4498 = pcall(p1126)  -- FIX: pcall callee lost; result pair is (ok, err)
		if not v3819 then
			local warn11 = Logger_2.warn
			if not p1128 then
				p1128 = p1127
			end
			return (warn11(
				"Module '%s' failed to load due to error '%s' while executing.",
				p1128,
				t4498
			))
		end
		if p1129 and typeof(t4498) ~= "table" then
			local warn12 = Logger_2.warn
			if not p1128 then
				p1128 = p1127
			end
			return (warn12(
				"Global module '%s' is invalid because it does not return a table.",
				p1128
			))
		end
		;(p1129 and t4495.globals or t4495.modules)[p1127] = t4498
		if typeof(t4498) == "table" and typeof(t4498.detach) == "function" then
			f1219[#f1219 + 1] = t4498.detach
		end
	end

	function t4495:load(p1130, p1131)
		local v3820 = 0
		local _ = next
		local v3821, v3822
		v3822, v3821 = self:list(false)
		while true do
			local v3823
			v3821, v3823 = next(v3822, v3821)
			if v3821 == nil then
				break
			end
			if string.sub(v3823, #v3823 - 3, #v3823) == ".lua" then
				local read = self:read(v3823)
				local v3824, v3825
				v3825, v3824 = loadstring(read)
				if v3825 then
					t4495.execute(v3825, string.sub(v3823, 1, #v3823 - 4), v3823, p1130)
					v3820 = v3820 + 1
					if v3820 % 25 == 0 and p1131 then
						p1131()
					end
				else
					Logger_2.warn(
						"Module file '%s' failed to load due to error '%s' while loading.",
						v3823,
						v3824
					)
				end
			end
		end
		if p1131 then
			p1131()
		end
	end

	function t4495.loaded()
		local stack23 = {}
		local _ = next
		local modules = t4495.modules
		local v3826 = nil
		while true do
			local _
			v3826, _ = next(modules, v3826)
			if v3826 == nil then
				break
			end
			table.insert(stack23, v3826)
		end
		return stack23
	end

	function t4495.detach()
		local _ = next
		local v3827 = f1219
		local v3828 = nil
		while true do
			local f1220
			v3828, f1220 = next(v3827, v3828)
			if v3828 == nil then
				break
			end
			f1220()
		end
		f1219 = {}
	end

	function t4495.refresh(p1132)
		t4495.detach()
		t4495.modules = {}
		t4495.globals = {}
		local _ = next
		local v3829 = t4477
		local v3830 = nil
		while true do
			local v3831
			v3830, v3831 = next(v3829, v3830)
			if v3830 == nil then
				break
			end
			t4495.execute(v3831, v3830, nil, true)
		end
		if p1132 then
			p1132()
		end
		local v3832 = 0
		local _ = next
		local v3833 = t4332
		local v3834 = nil
		while true do
			local v3835
			v3834, v3835 = next(v3833, v3834)
			if v3834 == nil then
				break
			end
			t4495.execute(v3835, v3834, nil, false)
			v3832 = v3832 + 1
			if v3832 % 25 == 0 and p1132 then
				p1132()
			end
		end
		if p1132 then
			p1132()
		end
		t4495.load(v3813, true, p1132)
		if p1132 then
			p1132()
		end
		t4495.load(t4497, false, p1132)
	end

	return t4495
