	local t4521 = {}
	local Configuration = p1147("Utility/Configuration")
	local Logger = p1147("Utility/Logger")
	local Maid = p1147("Utility/Maid")
	p1147("Utility/Signal")
	local players45 = game:GetService("Players")
	local tweenService2 = game:GetService("TweenService")
	local lighting2 = game:GetService("Lighting")
	local v3875 = Maid.new()
	local t4523 = {
		["Ultrakill Parry"] = "rbxassetid://122841357244559",
		Damn = "rbxassetid://17787027130",
		Crit = "rbxassetid://8255306220"
	}
	local t4524 = {
		Damn = "rbxassetid://17787027130",
		Crit = "rbxassetid://8255306220",
		FAHH = "rbxassetid://72298953503422"
	}

	local function f1221()
		local v3876 = Configuration.expectOptionValue("ParrySoundPreset")
		if v3876 and v3876 ~= "Custom" then
			return t4523[v3876]
		end
		return (Configuration.expectOptionValue("ParrySoundId"))
	end

	local function f1222()
		local v3877 = Configuration.expectOptionValue("BlockBreakSoundPreset")
		if v3877 and v3877 ~= "Custom" then
			return t4524[v3877]
		end
		local v3878 = Configuration.expectOptionValue("BlockBreakSoundId")
		local v3879
		if v3878 then
			v3879 = 0 < #v3878
		else
			v3879 = v3878
		end
		v3879 = v3879 and v3878 or "rbxassetid://2885026620"
		return v3879
	end

	local function f1223(Parent8)
		while Parent8 do
			if Parent8:IsA("Model") and Parent8:FindFirstChildOfClass("Humanoid") then
				return Parent8
			end
			Parent8 = Parent8.Parent
		end
		return nil
	end

	local v3880 = 100

	local function f1224(p1148)
		local t4525 = f1223(p1148)
		if not t4525 then
			return false
		end
		local t4526 = players45.LocalPlayer
		if t4526 then
			t4526 = players45.LocalPlayer.Character
		end
		if t4526 then
			t4526 = t4526:FindFirstChild("HumanoidRootPart")
		end
		if not t4526 then
			return false
		end
		local t4527 = t4525:FindFirstChild("HumanoidRootPart")
		if not t4527 then
			t4527 = t4525.PrimaryPart
		end
		if not t4527 then
			return false
		end
		local v3881
		v3881 = (t4527.Position - t4526.Position).Magnitude <= v3880
		return v3881
	end

	local function f1225()
		local playerGui9 = players45.LocalPlayer:FindFirstChild("PlayerGui")
		if not playerGui9 then
			return
		end
		local v3882 = Configuration.expectOptionValue("ParryFreezeFrameColor")
		if not v3882 then
			v3882 = Color3.fromRGB(255, 255, 255)
		end
		local v3883 = Instance.new("ScreenGui")
		v3883.Name = "ParryFreezeFrameGui"
		v3883.ResetOnSpawn = false
		v3883.IgnoreGuiInset = true
		v3883.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		local v3884 = Instance.new("Frame")
		v3884.Size = UDim2.fromScale(1, 1)
		v3884.Position = UDim2.fromScale(0, 0)
		v3884.BackgroundColor3 = v3882
		v3884.BackgroundTransparency = 0.55
		v3884.BorderSizePixel = 0
		v3884.Parent = v3883
		v3883.Parent = playerGui9
		local v3885 = Instance.new("BlurEffect")
		v3885.Size = 14
		v3885.Parent = lighting2

		local function f1226()
			if not v3883.Parent then
				v3885:Destroy()
				return
			end
			local t4528 = tweenService2
			local f1227 = t4528.Create
			local v3886 = v3884
			local v3887 = TweenInfo.new(0.15, Enum.EasingStyle.Linear)
			local t4529 = { BackgroundTransparency = 1 }
			local t4530 = f1227(t4528, v3886, v3887, t4529)
			local t4531 = tweenService2
			local f1228 = t4531.Create
			local v3888 = v3885
			local v3889 = TweenInfo.new(0.15, Enum.EasingStyle.Linear)
			local t4532 = { Size = 0 }
			local v3890 = f1228(t4531, v3888, v3889, t4532)
			t4530:Play()
			v3890:Play()

			local function f1229()
				v3883:Destroy()
				v3885:Destroy()
			end

			t4530.Completed:Connect(f1229)
		end

		task.delay(0.2, f1226)
	end

	function t4521.onSoundAdded(p1149)
		local v3891
		v3891 = p1149.Name == "CLIENT_SOUND_4954186776"
		if v3891 then
			local v3892 = players45.LocalPlayer.Character
			if v3892 then
				v3892 = p1149:IsDescendantOf(v3892)
			end
			if v3892 and Configuration.expectToggleValue("CustomParrySound") then
				local v3893 = f1221()
				if v3893 and 0 < #v3893 then
					p1149:Stop()
					local v3894 = p1149:FindFirstAncestorWhichIsA("BasePart")
					local v3895 = Instance.new("Sound")
					v3895.SoundId = v3893
					v3895.Volume = p1149.Volume
					if not v3894 then
						v3894 = p1149.Parent
					end
					v3895.Parent = v3894
					v3895:Play()
					game:GetService("Debris"):AddItem(v3895, 5)
				end
			end
			if Configuration.expectToggleValue("ParryFreezeFrame") and v3892 then
				f1225()
			end
		end
		local v3896
		v3896 = p1149.Name == "REP_SOUND_2885026620"
		if v3896 and Configuration.expectToggleValue("CustomBlockBreakSound") and f1224(p1149) then
			local v3897 = f1222()
			if not Configuration.expectToggleValue("BlockBreakDouble") then
				p1149:Stop()
			end
			local v3898 = p1149:FindFirstAncestorWhichIsA("BasePart")
			local v3899 = Instance.new("Sound")
			v3899.SoundId = v3897
			v3899.Volume = p1149.Volume
			if not v3898 then
				v3898 = p1149.Parent
			end
			v3899.Parent = v3898
			v3899:Play()
			game:GetService("Debris"):AddItem(v3899, 5)
		end
	end

	function t4521.onAudioPlayerAdded(p1150)
		local v3900
		v3900 = p1150.Name == "CLIENT_SOUND_4954186776"
		if v3900 then
			local v3901 = players45.LocalPlayer.Character
			if v3901 then
				v3901 = p1150:IsDescendantOf(v3901)
			end
			if v3901 and Configuration.expectToggleValue("CustomParrySound") then
				local v3902 = f1221()
				if v3902 and 0 < #v3902 then
					p1150:Stop()
					p1150.AssetId = v3902
					p1150:Play()
				end
			end
			if Configuration.expectToggleValue("ParryFreezeFrame") and v3901 then
				f1225()
			end
			return
		end
		local v3903
		v3903 = p1150.Name == "REP_SOUND_2885026620"
		if v3903 and Configuration.expectToggleValue("CustomBlockBreakSound") and f1224(p1150) then
			local v3904 = f1222()
			if Configuration.expectToggleValue("BlockBreakDouble") then
				local v3905 = Instance.new("Sound")
				v3905.SoundId = v3904
				v3905.Volume = 1
				v3905.Parent = workspace.CurrentCamera
				v3905:Play()
				game:GetService("Debris"):AddItem(v3905, 5)
			else
				p1150:Stop()
				p1150.AssetId = v3904
				p1150:Play()
			end
		end
	end

	function t4521.init()
		Logger.warn("ParryEffects — ready.")
	end

	function t4521.detach()
		v3875:clean()
		Logger.warn("ParryEffects — detached.")
	end

	return t4521
