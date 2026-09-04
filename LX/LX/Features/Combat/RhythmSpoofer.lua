	local t4795 = {}
	local t4796 = p1425("Utility/Maid")
	local v4826 = p1425("Utility/Configuration")
	local players60 = game:GetService("Players")
	local tweenService4 = game:GetService("TweenService")
	local lighting3 = game:GetService("Lighting")
	local runService20 = game:GetService("RunService")
	local userInputService5 = game:GetService("UserInputService")
	local replicatedStorage23 = game:GetService("ReplicatedStorage")
	local debris4 = game:GetService("Debris")
	local soundService = game:GetService("SoundService")
	local LocalPlayer48 = players60.LocalPlayer
	local v4827 = t4796.new()
	local t4797 = {}
	local new20 = Enum.KeyCode.G
	t4797.FALLBACK_KEY = new20
	t4797.MIN_DURATION = 4
	t4797.DETECTION_RANGE = 1000
	t4797.ANIMATION_ID = "rbxassetid://4746910224"
	t4797.SOUND_ID = "rbxassetid://4748402358"
	t4797.SOUND_VOLUME = 0.8
	t4797.FADE_IN_DURATION = 1
	t4797.FADE_OUT_DURATION = 1
	t4797.SATURATION_NORMAL = 0
	t4797.SATURATION_ACTIVE = -1
	new20 = Color3.new
	local v4828 = 1
	local v4829 = 1
	local v4830 = 1
	new20 = new20(v4828, v4829, v4830)
	t4797.TINT_NORMAL = new20
	new20 = Color3.fromRGB(217, 217, 217)
	t4797.TINT_ACTIVE = new20
	new20 = Color3.fromRGB(35, 55, 70)
	t4797.SONAR_COLOR = new20
	t4797.SONAR_START_SIZE = 80
	t4797.SONAR_END_SIZE = 200
	new20 = false
	v4828 = nil
	v4829 = false
	v4830 = nil
	local v4831, v4832, v4833, v4834, v4835, v4836
	local v4837 = false
	local v4838, v4839
	local t4798 = {}

	local function f1501()
		local Character50 = LocalPlayer48
		if Character50 then
			Character50 = LocalPlayer48.Character
		end
		return Character50
	end

	local function f1502()
		local humanoidRootPart64 = f1501()
		if humanoidRootPart64 then
			humanoidRootPart64 = humanoidRootPart64:FindFirstChild("HumanoidRootPart")
		end
		return humanoidRootPart64
	end

	local function f1503()
		local FindFirstChildOfClass42 = f1501()
		if FindFirstChildOfClass42 then
			FindFirstChildOfClass42 = FindFirstChildOfClass42:FindFirstChildOfClass("Humanoid")
		end
		return FindFirstChildOfClass42
	end

	local function f1504()
		local v4840 = LocalPlayer48.Character
		if v4840 then
			v4840 = LocalPlayer48.Character:GetAttribute("ssv_Passives")
		end
		if v4840 and v4840:find("Murmur: Rhythm") then
			return true
		end
		local v4841 = LocalPlayer48:FindFirstChild("Backpack")
		if v4841 then
			v4841 = v4841:FindFirstChild("Talent:Murmur: Rhythm")
		end
		return v4841
	end

	local function f1505()
		if v4839 then
			return v4839
		end
		local f1506 = replicatedStorage23
		if f1506:FindFirstChild("EffectReplicator") then
			local v4842, v4843
			v4843, v4842 = f1506(p1425, pcall)
			if v4843 then
				v4839 = v4842
			end
		end
		return v4839
	end

	local function f1507()
		local v4844 = f1505()
		if not v4844 then
			return false
		end
		local FindEffect12 = v4844:FindEffect("ClientCrouch")
		local FindEffect13 = v4844:FindEffect("Crouching")
		local v4845
		v4845 = not (FindEffect12 == nil)
		if not v4845 then
			v4845 = not (FindEffect13 == nil)
		end
		return v4845
	end

	local function f1508()
		if not f1507() then
			return false
		end
		local v4846 = f1505()
		if v4846 and v4846:FindEffect("Stun") then
			return false
		end
		return true
	end

	local function f1509(...)
		local f1510 = nil
		if v4838 then
			return v4838
		end
		local keyBinds2 = replicatedStorage23:FindFirstChild("KeyBinds")
		if keyBinds2 then
			local t4799, v4847
			v4847, t4799 = pcall(p1425, keyBinds2)
			if v4847 and t4799 and t4799.GetBinding then
				local items28 = t4799.GetBinding("Rhythm")
				if items28 and type(items28) == "table" then
					for _, value84 in ipairs(items28) do
						local v4848 = value84

						local function f1511()
							return Enum.KeyCode[v4848]
						end

						local v4849
						f1510, v4849 = f1510(f1511)
						if f1510 and v4849 then
							v4838 = v4849
							return v4838
						end
					end
				end
			end
		end
		v4838 = t4797.FALLBACK_KEY
		return v4838
	end

	local function f1512()
		local thrown15 = workspace:FindFirstChild("Thrown")
		if not thrown15 then
			thrown15 = Instance.new("Folder")
			thrown15.Name = "Thrown"
			thrown15.Parent = workspace
		end
		return thrown15
	end

	local function f1513()
		v4830 = lighting3:FindFirstChild("Rhythm")
		if not v4830 then
			v4830 = Instance.new("ColorCorrectionEffect")
			v4830.Name = "Rhythm"
			v4830.Brightness = 0
			v4830.Contrast = 0
			v4830.Saturation = 0
			v4830.TintColor = Color3.new(1, 1, 1)
			v4830.Enabled = false
			v4830.Parent = lighting3
		end
		return v4830
	end

	local function f1514()
		if not v4830 then
			f1513()
		end
		v4830.Saturation = t4797.SATURATION_NORMAL
		v4830.TintColor = t4797.TINT_NORMAL
		v4830.Enabled = true
		local t4800 = tweenService4
		local f1515 = t4800.Create
		local v4850 = v4830
		local v4851 = TweenInfo.new(t4797.FADE_IN_DURATION, Enum.EasingStyle.Linear)
		local t4801 = { Saturation = t4797.SATURATION_ACTIVE, TintColor = t4797.TINT_ACTIVE }
		f1515(t4800, v4850, v4851, t4801):Play()
	end

	local function f1516()
		if not v4830 then
			return
		end
		local t4802 = tweenService4
		local f1517 = t4802.Create
		local v4852 = v4830
		local v4853 = TweenInfo.new(t4797.FADE_OUT_DURATION, Enum.EasingStyle.Linear)
		local t4803 = { Saturation = t4797.SATURATION_NORMAL, TintColor = t4797.TINT_NORMAL }
		f1517(t4802, v4852, v4853, t4803):Play()
	end

	local function f1518()
		local v4854 = f1505()
		if not v4854 then
			return
		end
		if v4833 then
			local function f1519()
				v4833:Remove()
			end

			pcall(f1519)
			v4833 = nil
		end
		if v4834 then
			local function f1520()
				v4834:Remove()
			end

			pcall(f1520)
			v4834 = nil
		end
		if v4835 then
			local function f1521()
				v4835:Disconnect()
			end

			pcall(f1521)
			v4835 = nil
		end
		task.wait()

		local function f1522()
			v4833 = v4854:CreateEffect("ReverbOverride", {})
		end

		pcall(f1522)

		local function f1523()
			local t4804 = v4854
			local CreateEffect4 = t4804.CreateEffect
			local t4805 = { Value = 1 }
			v4834 = CreateEffect4(t4804, "AmbientVolume", t4805)
		end

		pcall(f1523)

		local function f1524()
			if new20 and soundService.AmbientReverb ~= Enum.ReverbType.Alley then
				soundService.AmbientReverb = Enum.ReverbType.Alley
			end
		end

		v4835 = runService20.Heartbeat:Connect(f1524)
		local t4806 = Instance.new("NumberValue")
		t4806.Value = 1

		local function f1525()
			if v4834 then
				v4834.Value = t4806.Value
			end
		end

		t4806.Changed:Connect(f1525)
		local t4807 = tweenService4
		local f1526 = t4807.Create
		local v4855 = TweenInfo.new(1)
		local t4808 = { Value = 0 }
		f1526(t4807, t4806, v4855, t4808):Play()

		local function f1527()
			t4806:Destroy()
		end

		task.delay(1.5, f1527)
	end

	local function f1528(p1426)
		if v4835 then
			local function f1529()
				v4835:Disconnect()
			end

			pcall(f1529)
			v4835 = nil
		end
		local v4856 = v4834
		local v4857 = v4833
		v4834 = nil
		v4833 = nil
		if v4857 then
			local function f1530()
				v4857:Remove()
			end

			pcall(f1530)
		end
		local NoReverb = Enum.ReverbType.NoReverb
		soundService.AmbientReverb = NoReverb
		if not v4856 then
			return
		end
		if p1426 then
			local function f1531()
				v4856:Remove()
			end

			pcall(f1531)
			return
		end
		local _leave95 = false

		local function f1532()
			local v4858 = Instance.new("NumberValue")
			v4858.Value = 0
			return v4858
		end

		local t4809, v4859
		v4859, t4809 = NoReverb(f1532)
		local Connect13
		if v4859 then
			Connect13 = nil
			if t4809 then
				Connect13 = nil

				local function f1533()
					local function f1534()
						v4856.Value = t4809.Value
					end

					pcall(f1534)
				end

				Connect13 = t4809.Changed:Connect(f1533)
				local t4810 = tweenService4
				local f1535 = t4810.Create
				local v4860 = TweenInfo.new(1)
				local t4811 = { Value = 1 }
				f1535(t4810, t4809, v4860, t4811):Play()

				local function f1536()
					local function f1537()
						Connect13:Disconnect()
					end

					pcall(f1537)

					local function f1538()
						t4809:Destroy()
					end

					pcall(f1538)

					local function f1539()
						v4856:Remove()
					end

					pcall(f1539)
				end

				task.delay(1.1, f1536)
				_leave95 = true
			end
		end
		if not _leave95 then
			local pcall18 = pcall

			local function f1540()
				v4856:Remove()
			end

			pcall(f1540)
			Connect13 = pcall18
		end
	end

	local function f1541()
		local v4861 = f1503()
		if not v4861 then
			return
		end
		local FindFirstChildOfClass43 = v4861:FindFirstChildOfClass("Animator")
		if not FindFirstChildOfClass43 then
			return
		end
		local v4862 = replicatedStorage23:FindFirstChild("Assets")
		if v4862 then
			v4862 = replicatedStorage23.Assets:FindFirstChild("Anims")
		end
		if v4862 then
			v4862 = replicatedStorage23.Assets.Anims:FindFirstChild("Powers")
		end
		if v4862 then
			v4862 = replicatedStorage23.Assets.Anims.Powers:FindFirstChild("Listen")
		end
		if v4862 then
			v4831 = FindFirstChildOfClass43:LoadAnimation(v4862)
		else
			local v4863 = Instance.new("Animation")
			v4863.AnimationId = t4797.ANIMATION_ID
			v4831 = FindFirstChildOfClass43:LoadAnimation(v4863)
		end
		v4831.Priority = Enum.AnimationPriority.Action
		v4831:Play()
	end

	local function f1542()
		if v4831 then
			v4831:Stop()
			v4831 = nil
		end
	end

	local function f1543()
		local v4864 = replicatedStorage23:FindFirstChild("Sounds")
		if v4864 then
			v4864 = replicatedStorage23.Sounds:FindFirstChild("Rhythm")
		end
		if v4864 then
			v4832 = v4864:Clone()
		else
			v4832 = Instance.new("Sound")
			v4832.SoundId = t4797.SOUND_ID
			v4832.Volume = t4797.SOUND_VOLUME
		end
		v4832.Name = "Rhythm"
		v4832.Parent = workspace
		v4832:Play()
		debris4:AddItem(v4832, 3)
	end

	local function f1544()
		if v4832 then
			v4832:Stop()
			v4832:Destroy()
			v4832 = nil
		end
	end

	local function f1545()
		local t4812 = f1502()
		if not t4812 then
			return
		end
		local v4865 = replicatedStorage23:FindFirstChild("Assets")
		if v4865 then
			v4865 = replicatedStorage23.Assets:FindFirstChild("Effects")
		end
		if v4865 then
			v4865 = replicatedStorage23.Assets.Effects:FindFirstChild("Sonar")
		end
		local Clone5
		if v4865 then
			Clone5 = v4865:Clone()
		else
			Clone5 = Instance.new("Part")
			Clone5.Shape = Enum.PartType.Ball
			Clone5.Color = t4797.SONAR_COLOR
			Clone5.Material = Enum.Material.ForceField
			Clone5.Anchored = true
			Clone5.CanCollide = false
			Clone5.CastShadow = false
		end
		Clone5.Name = "Sonar"
		Clone5.Transparency = 1
		Clone5.Size = Vector3.new(
			t4797.SONAR_START_SIZE,
			t4797.SONAR_START_SIZE,
			t4797.SONAR_START_SIZE
		)
		Clone5.CFrame = t4812.CFrame
		Clone5.Parent = f1512()
		local t4813 = tweenService4
		local f1546 = t4813.Create
		local v4866 = TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
		local t4814 = {
			Size = Vector3.new(
				t4797.SONAR_END_SIZE,
				t4797.SONAR_END_SIZE,
				t4797.SONAR_END_SIZE
			)
		}
		f1546(t4813, Clone5, v4866, t4814):Play()
		local t4815 = tweenService4
		local f1547 = t4815.Create
		local v4867 = TweenInfo.new(
			1,
			Enum.EasingStyle.Linear,
			Enum.EasingDirection.Out,
			0,
			true
		)
		local t4816 = { Transparency = 0 }
		f1547(t4815, Clone5, v4867, t4816):Play()
		debris4:AddItem(Clone5, 4)
	end

	local function f1548()
		local t4817 = f1502()
		if not t4817 then
			return
		end
		local v4868 = f1501()
		local Position18 = t4817.Position
		local DETECTION_RANGE = t4797.DETECTION_RANGE
		local live11 = workspace:FindFirstChild("Live")
		if not live11 then
			return
		end
		local t4818 = replicatedStorage23:FindFirstChild("Requests")
		if t4818 then
			t4818 = replicatedStorage23.Requests:FindFirstChild("ClientEffectDirect")
		end
		if not t4818 then
			return
		end
		local v4869, v4870, f1549
		f1549, v4870, v4869 = ipairs(live11:GetChildren())
		local v4871
		while true do
			local _continue96 = false
			local t4819
			v4869, t4819 = f1549(v4870, v4869)
			if v4869 == nil then
				break
			end
			local humanoidRootPart65 = t4819:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart65 and t4819 ~= v4868 and not t4819:HasTag("InTacet") then
				if t4798[t4819.Name] then
					if 1 <= tick() - t4798[t4819.Name] then
						t4798[t4819.Name] = tick()
					else
						_continue96 = true
					end
				else
					t4798[t4819.Name] = tick()
				end
				if _continue96 then
					continue
				end
				if t4819:HasTag("Disguised") then
					v4871 = DETECTION_RANGE * 0.1
				else
					v4871 = DETECTION_RANGE
				end
				if (Position18 - humanoidRootPart65.Position).Magnitude < v4871 then
					local v4872 = Color3.new(1, 1, 1)
					local FindFirstChildOfClass44 = t4819:FindFirstChildOfClass("Humanoid")
					if FindFirstChildOfClass44 and not t4819:HasTag("NoVisibleDamage") then
						local v4873 = FindFirstChildOfClass44.Health / FindFirstChildOfClass44.MaxHealth
						if v4873 < 0.33 then
							v4872 = Color3.fromRGB(255, 0, 0)
						elseif v4873 < 0.66 then
							v4872 = Color3.fromRGB(255, 179, 0)
						end
					end
					local Fire = t4818.Fire
					local t4820 = { pos = humanoidRootPart65.Position, col = v4872 }
					Fire(t4818, "sonarsmall", t4820)
				end
			end
		end
	end

	local function f1550()
		if not v4828 then
			return true
		end
		local v4874
		v4874 = t4797.MIN_DURATION <= tick() - v4828
		return v4874
	end

	local function f1551()
		if not new20 then
			return
		end
		new20 = false
		v4828 = nil
		v4829 = false
		v4837 = true
		f1542()
		v4832 = nil
		f1516()
		f1528()
		if v4836 then
			task.cancel(v4836)
			v4836 = nil
		end

		local function f1552()
			task.wait(0.2)
			v4837 = false
		end

		task.spawn(f1552)

		local function f1553()
			task.wait(1)
			if v4830 then
				v4830.Enabled = false
			end
		end

		task.spawn(f1553)
	end

	local function f1554()
		if v4837 then
			return
		end
		if new20 then
			return
		end
		new20 = true
		v4837 = true
		v4828 = tick()
		v4829 = false
		f1541()
		task.wait(0.1)
		f1543()
		task.wait(0.2)
		if not f1507() then
			new20 = false
			v4828 = nil
			v4829 = false
			f1542()
			if v4832 then
				local t4821 = tweenService4
				local f1555 = t4821.Create
				local v4875 = v4832
				local v4876 = TweenInfo.new(0.2)
				local t4822 = { Volume = 0 }
				f1555(t4821, v4875, v4876, t4822):Play()
				task.wait(0.2)
				f1544()
			end
			v4837 = false
			return
		end
		f1513()
		f1514()
		f1518()
		t4798 = {}
		f1548()

		local function f1556()
			while new20 do
				task.wait(0.2)
				f1548()
			end
		end

		v4836 = task.spawn(f1556)
		for _ = 1, 10 do
			task.spawn(f1545)
			task.wait(0.1)
		end
		task.wait(0.5)

		local function f1557()
			task.wait(0.2)
			v4837 = false
		end

		task.spawn(f1557)
	end

	local function f1558(p1427, p1428)
		if p1428 then
			return
		end
		if not v4826.expectToggleValue("RhythmSpoofer") then
			return
		end
		if f1504() then
			return
		end
		if p1427.KeyCode ~= f1509() then
			return
		end
		if new20 then
			if f1550() then
				f1551()
			else
				v4829 = true
			end
		elseif f1508() then
			f1554()
		end
	end

	local function f1559()
		if not new20 then
			return
		end
		if not v4826.expectToggleValue("RhythmSpoofer") then
			f1551()
			return
		end
		if f1550() and (v4829 or not f1508()) then
			f1551()
		end
	end

	function t4795.init()
		v4827:add(userInputService5.InputBegan:Connect(f1558))
		v4827:add(runService20.Heartbeat:Connect(f1559))

		local function f1560()
			v4831 = nil
			v4832 = nil
			f1528(true)
			if new20 then
				f1551()
			end
		end

		v4827:add(LocalPlayer48.CharacterAdded:Connect(f1560))
		f1509()
	end

	function t4795.detach()
		if new20 then
			f1551()
		end
		v4827:clean()
		if v4830 then
			v4830:Destroy()
			v4830 = nil
		end
	end

	return t4795
