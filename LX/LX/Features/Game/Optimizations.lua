	LPH_ATTRIBUTES(VM(NONE)) -- FIX: do not virtualize the per-frame game optimization path.
	local t4865 = {}
	local v5000 = p1462("Utility/Configuration")
	local v5001 = p1462("Utility/Logger")
	local t4866 = p1462("Utility/Maid")
	local v5002 = p1462("Features/Game/SeaOptimizer")
	local v5003 = p1462("Utility/Signal")
	local runService23 = game:GetService("RunService")
	local players62 = game:GetService("Players")
	game:GetService("CollectionService")
	local v5004 = t4866.new()
	local t4867 = {
		hiddenNPCs = {},
		disabledClouds = {},
		disabledAdorns = {},
		disabledParticles = {},
		mutedSounds = {},
		savedSoundServiceVolume = nil,
		soundEnforceConn = nil,
		disabledCastShadows = {},
		savedPhysicsStepping = nil,
		savedInterpolation = nil,
		overriddenMaterials = {},
		trueBoostConn = nil,
		trueBoostSaved = nil,
		originalLowGraphics = nil,
		lowGraphicsApplied = false,
		statsThrottleHook = nil,
		statsThrottleLast = 0
	}

	local function f1649(p1463)
		if not v5000.expectToggleValue("OptimizeGame") then
			return false
		end
		local t4868 = v5000.expectOptionValue("OptimizeGameOptions")
		if t4868 then
			t4868 = t4868[p1463]
		end
		return t4868
	end

	local function f1650()
		local FindFirstChildOfClass45 = workspace:FindFirstChildOfClass("Terrain")
		if FindFirstChildOfClass45 then
			local _ = next
			local v5005, v5006
			v5006, v5005 = FindFirstChildOfClass45:GetChildren()
			while true do
				local t4869
				v5005, t4869 = next(v5006, v5005)
				if v5005 == nil then
					break
				end
				if t4869:IsA("Clouds") then
					if t4867.disabledClouds[t4869] == nil then
						t4867.disabledClouds[t4869] = t4869.Enabled
					end
					t4869.Enabled = false
				end
			end
		end
	end

	local function f1651()
		local _ = next
		local disabledClouds = t4867.disabledClouds
		local t4870 = nil
		while true do
			local v5007
			t4870, v5007 = next(disabledClouds, t4870)
			if t4870 == nil then
				break
			end
			if t4870 and t4870.Parent then
				t4870.Enabled = v5007
			end
		end
		t4867.disabledClouds = {}
	end

	local function f1652()
		local thrown16 = workspace:FindFirstChild("Thrown")
		if not thrown16 then
			return
		end
		local _ = next
		local v5008, v5009
		v5009, v5008 = thrown16:GetChildren()
		while true do
			local t4871
			v5008, t4871 = next(v5009, v5008)
			if v5008 == nil then
				break
			end
			if t4871:IsA("ImageHandleAdornment") and t4871.Name == "CloudAdorn" then
				if t4867.disabledAdorns[t4871] == nil then
					t4867.disabledAdorns[t4871] = t4871.Transparency
				end
				t4871.Transparency = 1
				local _ = next
				local v5010, v5011
				v5011, v5010 = t4871:GetChildren()
				while true do
					local t4872
					v5010, t4872 = next(v5011, v5010)
					if v5010 == nil then
						break
					end
					if t4872:IsA("ImageHandleAdornment") then
						if t4867.disabledAdorns[t4872] == nil then
							t4867.disabledAdorns[t4872] = t4872.Transparency
						end
						t4872.Transparency = 1
					end
				end
			end
		end
	end

	local function f1653()
		local _ = next
		local disabledAdorns = t4867.disabledAdorns
		local t4873 = nil
		while true do
			local v5012
			t4873, v5012 = next(disabledAdorns, t4873)
			if t4873 == nil then
				break
			end
			if t4873 and t4873.Parent then
				t4873.Transparency = v5012
			end
		end
		t4867.disabledAdorns = {}
	end

	local function f1654(p1464)
		if not p1464:IsA("BasePart") then
			return
		end

		local function f1655()
			p1464.Transparency = 1
		end

		pcall(f1655)

		local function f1656()
			p1464.CanCollide = false
		end

		pcall(f1656)

		local function f1657()
			p1464.CanQuery = false
		end

		pcall(f1657)

		local function f1658()
			p1464.CanTouch = false
		end

		pcall(f1658)
	end

	local function f1659()
		local ships = workspace:FindFirstChild("Ships")
		if not ships then
			return
		end
		local _ = next
		local v5013, v5014
		v5014, v5013 = ships:GetChildren()
		while true do
			local v5015
			v5013, v5015 = next(v5014, v5013)
			if v5013 == nil then
				break
			end
			local _ = next
			local v5016, v5017
			v5017, v5016 = v5015:GetChildren()
			while true do
				local t4874
				v5016, t4874 = next(v5017, v5016)
				if v5016 == nil then
					break
				end
				if t4874.Name == "ClientDetail" then
					f1654(t4874)
				end
			end
		end
	end

	local function f1660()
		local v5018 = players62.LocalPlayer
		if v5018 then
			v5018 = players62.LocalPlayer.Character
		end
		if not v5018 then
			return
		end
		local humanoidRootPart67 = v5018:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart67 then
			return
		end
		local Position19 = humanoidRootPart67.Position
		local v5019 = v5000.expectOptionValue("NPCHideRange")
		if not v5019 then
			v5019 = 200
		end
		local npCs2 = workspace:FindFirstChild("NPCs")
		if not npCs2 then
			return
		end
		local _ = next
		local v5020, v5021
		v5021, v5020 = npCs2:GetChildren()
		while true do
			local t4875
			v5020, t4875 = next(v5021, v5020)
			if v5020 == nil then
				break
			end
			if t4875:IsA("Model") then
				local t4876 = t4875:FindFirstChild("HumanoidRootPart")
				if not t4876 then
					t4876 = t4875.PrimaryPart
				end
				if t4876 then
					if v5019 < (t4876.Position - Position19).Magnitude then
						if not t4867.hiddenNPCs[t4875] then
							t4867.hiddenNPCs[t4875] = t4875.LevelOfDetail
							t4875.LevelOfDetail = Enum.ModelLevelOfDetail.StreamingMesh
						end
					elseif t4867.hiddenNPCs[t4875] then
						t4875.LevelOfDetail = t4867.hiddenNPCs[t4875]
						t4867.hiddenNPCs[t4875] = nil
					end
				end
			end
		end
	end

	local function f1661()
		local _ = next
		local hiddenNPCs = t4867.hiddenNPCs
		local t4877 = nil
		while true do
			local v5022
			t4877, v5022 = next(hiddenNPCs, t4877)
			if t4877 == nil then
				break
			end
			if t4877 and t4877.Parent then
				t4877.LevelOfDetail = v5022
			end
		end
		t4867.hiddenNPCs = {}
	end

	local function f1662()
		local LocalPlayer51 = players62.LocalPlayer
		if not LocalPlayer51 then
			return
		end
		if not t4867.lowGraphicsApplied then
			t4867.originalLowGraphics = LocalPlayer51:GetAttribute("LowGraphics")
			t4867.lowGraphicsApplied = true
		end
		LocalPlayer51:SetAttribute("LowGraphics", true)
	end

	local function f1663()
		local LocalPlayer52 = players62.LocalPlayer
		if not LocalPlayer52 then
			return
		end
		if not t4867.lowGraphicsApplied then
			return
		end
		LocalPlayer52:SetAttribute("LowGraphics", t4867.originalLowGraphics)
		t4867.originalLowGraphics = nil
		t4867.lowGraphicsApplied = false
	end

	local function f1664()
		local t4878 = players62.LocalPlayer
		if t4878 then
			t4878 = t4878.Character
		end
		local v5023 = t4878

		local function f1665(p1465)
			if v5023 then
				return (p1465:IsDescendantOf(v5023))
			end
			return false
		end

		local _ = next
		local v5024, v5025
		v5025, v5024 = workspace:GetDescendants()
		while true do
			local t4879
			v5024, t4879 = next(v5025, v5024)
			if v5024 == nil then
				break
			end
			if t4879:IsA("ParticleEmitter") and not f1665(t4879) then
				if t4867.disabledParticles[t4879] == nil then
					t4867.disabledParticles[t4879] = t4879.Enabled
				end
				t4879.Enabled = false
			end
		end
	end

	local function f1666()
		local _ = next
		local disabledParticles = t4867.disabledParticles
		local t4880 = nil
		while true do
			local v5026
			t4880, v5026 = next(disabledParticles, t4880)
			if t4880 == nil then
				break
			end
			if t4880 and t4880.Parent then
				t4880.Enabled = v5026
			end
		end
		t4867.disabledParticles = {}
	end

	local function f1667()
		local soundService2 = game:GetService("SoundService")
		local f1668 = t4867.savedSoundServiceVolume
		if f1668 == nil then
			f1668 = soundService2.Volume
			t4867.savedSoundServiceVolume = f1668
		end
		local pcall19 = pcall

		local function f1669()
			soundService2.Volume = 0
		end

		pcall19(f1669)

		local function f1670(p1466)
			if not (p1466:IsA("Sound") or p1466:IsA("AudioPlayer")) then
				return
			end
			if t4867.mutedSounds[p1466] == nil then
				t4867.mutedSounds[p1466] = p1466.Volume
			end

			local function f1671()
				p1466.Volume = 0
			end

			pcall(f1671)
		end

		local _ = next
		local v5027, v5028
		v5028, v5027 = workspace:GetDescendants()
		while true do
			local v5029
			v5027, v5029 = next(v5028, v5027)
			if v5027 == nil then
				break
			end
			f1670(v5029)
		end
		local _ = next
		local v5030, v5031
		v5031, v5030 = soundService2:GetDescendants()
		while true do
			local v5032
			v5030, v5032 = next(v5031, v5030)
			if v5030 == nil then
				break
			end
			f1670(v5032)
		end
	end

	local function f1672()
		if t4867.savedSoundServiceVolume ~= nil then
			local function f1673()
				game:GetService("SoundService").Volume = t4867.savedSoundServiceVolume
			end

			pcall(f1673)
			t4867.savedSoundServiceVolume = nil
		end
		local _ = next
		local mutedSounds = t4867.mutedSounds
		local t4881 = nil
		while true do
			local v5033
			t4881, v5033 = next(mutedSounds, t4881)
			if t4881 == nil then
				break
			end
			if t4881 and t4881.Parent then
				local v5034 = t4881
				local v5035 = v5033

				local function f1674()
					v5034.Volume = v5035
				end

				pcall(f1674)
			end
		end
		t4867.mutedSounds = {}
		if t4867.soundEnforceConn then
			t4867.soundEnforceConn:Disconnect()
			t4867.soundEnforceConn = nil
		end
	end

	local Lighting = "Lighting"
	local GetService8 = game:GetService(Lighting)
	local t4882 = {
		BloomEffect = true,
		SunRaysEffect = true,
		DepthOfFieldEffect = true,
		ColorCorrectionEffect = true,
		BlurEffect = true,
		Atmosphere = true
	}
	Lighting = false

	local function f1675()
		if not (shared.LarpantirX_IsVolt or type(setthreadidentity) ~= "function") then
			pcall(setthreadidentity, 8)
		end
		if GetService8.Technology ~= Enum.Technology.Compatibility then
			local function f1676()
				GetService8.Technology = Enum.Technology.Compatibility
			end

			local v5036, v5037
			v5037, v5036 = pcall(f1676)
			if not (v5037 and GetService8.Technology == Enum.Technology.Compatibility or Lighting) then
				Lighting = true
				warn("[Larpantir X] Lighting.Technology downgrade blocked by engine — Future stays. (err: " .. tostring(v5036) .. ")")
			end
		end
		if GetService8.GlobalShadows then
			local function f1677()
				GetService8.GlobalShadows = false
			end

			pcall(f1677)
		end
		if GetService8.Ambient ~= Color3.new(1, 1, 1) then
			local function f1678()
				GetService8.Ambient = Color3.new(1, 1, 1)
			end

			pcall(f1678)
		end
		if GetService8.OutdoorAmbient ~= Color3.new(1, 1, 1) then
			local function f1679()
				GetService8.OutdoorAmbient = Color3.new(1, 1, 1)
			end

			pcall(f1679)
		end
		if 0 < GetService8.Brightness then
			local function f1680()
				GetService8.Brightness = 0
			end

			pcall(f1680)
		end
		if 0 < GetService8.EnvironmentSpecularScale then
			local function f1681()
				GetService8.EnvironmentSpecularScale = 0
			end

			pcall(f1681)
		end
		if 0 < GetService8.EnvironmentDiffuseScale then
			local function f1682()
				GetService8.EnvironmentDiffuseScale = 0
			end

			pcall(f1682)
		end
		local _ = next
		local v5038, v5039
		v5039, v5038 = GetService8:GetChildren()
		while true do
			local t4883
			v5038, t4883 = next(v5039, v5038)
			if v5038 == nil then
				break
			end
			if t4882[t4883.ClassName] and t4883.Enabled then
				local v5040 = t4883

				local function f1683()
					v5040.Enabled = false
				end

				pcall(f1683)
			end
		end
	end

	local function f1684()
		if t4867.trueBoostConn then
			return
		end
		local t4884 = {
			Technology = GetService8.Technology,
			GlobalShadows = GetService8.GlobalShadows,
			Ambient = GetService8.Ambient,
			OutdoorAmbient = GetService8.OutdoorAmbient,
			Brightness = GetService8.Brightness,
			EnvironmentSpecularScale = GetService8.EnvironmentSpecularScale,
			EnvironmentDiffuseScale = GetService8.EnvironmentDiffuseScale,
			postFX = {}
		}
		t4867.trueBoostSaved = t4884
		local _ = next
		local v5041, v5042
		v5042, v5041 = GetService8:GetChildren()
		while true do
			local t4885
			v5041, t4885 = next(v5042, v5041)
			if v5041 == nil then
				break
			end
			if t4882[t4885.ClassName] then
				t4867.trueBoostSaved.postFX[t4885] = t4885.Enabled
			end
		end
		if type(setthreadidentity) == "function" then
			pcall(setthreadidentity, 8)
		end
		t4867.trueBoostConn = runService23.Heartbeat:Connect(f1675)
	end

	local function f1685()
		if t4867.trueBoostConn then
			t4867.trueBoostConn:Disconnect()
			t4867.trueBoostConn = nil
		end
		local trueBoostSaved = t4867.trueBoostSaved
		if not trueBoostSaved then
			return
		end

		local function f1686()
			GetService8.Technology = trueBoostSaved.Technology
		end

		pcall(f1686)

		local function f1687()
			GetService8.GlobalShadows = trueBoostSaved.GlobalShadows
		end

		pcall(f1687)

		local function f1688()
			GetService8.Ambient = trueBoostSaved.Ambient
		end

		pcall(f1688)

		local function f1689()
			GetService8.OutdoorAmbient = trueBoostSaved.OutdoorAmbient
		end

		pcall(f1689)

		local function f1690()
			GetService8.Brightness = trueBoostSaved.Brightness
		end

		pcall(f1690)

		local function f1691()
			GetService8.EnvironmentSpecularScale = trueBoostSaved.EnvironmentSpecularScale
		end

		pcall(f1691)

		local function f1692()
			GetService8.EnvironmentDiffuseScale = trueBoostSaved.EnvironmentDiffuseScale
		end

		pcall(f1692)
		local _ = next
		local postFX = trueBoostSaved.postFX
		local t4886 = nil
		while true do
			local v5043
			t4886, v5043 = next(postFX, t4886)
			if t4886 == nil then
				break
			end
			if t4886 and t4886.Parent then
				local v5044 = t4886
				local v5045 = v5043

				local function f1693()
					v5044.Enabled = v5045
				end

				pcall(f1693)
			end
		end
		t4867.trueBoostSaved = nil
	end

	local t4887 = {
		[Enum.Material.Glass] = true,
		[Enum.Material.ForceField] = true,
		[Enum.Material.Neon] = true,
		[Enum.Material.Foil] = true
	}

	local function f1694()
		local t4888 = players62.LocalPlayer
		if t4888 then
			t4888 = t4888.Character
		end
		local v5046 = t4888

		local function f1695(p1467)
			if v5046 then
				return (p1467:IsDescendantOf(v5046))
			end
			return false
		end

		local _ = next
		local v5047, v5048
		v5048, v5047 = workspace:GetDescendants()
		while true do
			local t4889
			v5047, t4889 = next(v5048, v5047)
			if v5047 == nil then
				break
			end
			if t4889:IsA("BasePart") and t4887[t4889.Material] and
				not (f1695(t4889) or t4889:GetAttribute("_LarpantirX_Visualizer")) then
				if t4867.overriddenMaterials[t4889] == nil then
					t4867.overriddenMaterials[t4889] = t4889.Material
				end
				local v5049 = t4889

				local function f1696()
					v5049.Material = Enum.Material.Plastic
				end

				pcall(f1696)
			end
		end
	end

	local function f1697()
		local _ = next
		local overriddenMaterials = t4867.overriddenMaterials
		local t4890 = nil
		while true do
			local v5050
			t4890, v5050 = next(overriddenMaterials, t4890)
			if t4890 == nil then
				break
			end
			if t4890 and t4890.Parent then
				local v5051 = t4890
				local v5052 = v5050

				local function f1698()
					v5051.Material = v5052
				end

				pcall(f1698)
			end
		end
		t4867.overriddenMaterials = {}
	end

	local function f1699()
		local t4891 = players62.LocalPlayer
		if t4891 then
			t4891 = t4891.Character
		end
		local v5053 = t4891

		local function f1700(p1468)
			if v5053 then
				return (p1468:IsDescendantOf(v5053))
			end
			return false
		end

		local _ = next
		local v5054, v5055
		v5055, v5054 = workspace:GetDescendants()
		while true do
			local t4892
			v5054, t4892 = next(v5055, v5054)
			if v5054 == nil then
				break
			end
			if t4892:IsA("BasePart") and t4892.CastShadow and not f1700(t4892) then
				if t4867.disabledCastShadows[t4892] == nil then
					t4867.disabledCastShadows[t4892] = true
				end
				local v5056 = t4892

				local function f1701()
					v5056.CastShadow = false
				end

				pcall(f1701)
			end
		end
		local savedPhysicsStepping = t4867.savedPhysicsStepping
		if savedPhysicsStepping == nil then
			local function f1702()
				t4867.savedPhysicsStepping = workspace.PhysicsSteppingMethod
			end

			pcall(f1702)  -- FIX: savedPhysicsStepping is not callable
		end

		local function f1703()
			workspace.PhysicsSteppingMethod = Enum.PhysicsSteppingMethod.Fixed
		end

		pcall(f1703)
		local savedInterpolation = t4867.savedInterpolation
		if savedInterpolation == nil then
			local function f1704()
				t4867.savedInterpolation = workspace.InterpolationThrottling
			end

			pcall(f1704)  -- FIX: savedInterpolation is not callable
		end

		local function f1705()
			workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Disabled
		end

		pcall(f1705)
	end

	local function f1706()
		local _ = next
		local disabledCastShadows = t4867.disabledCastShadows
		local t4893 = nil
		while true do
			local _
			t4893, _ = next(disabledCastShadows, t4893)
			if t4893 == nil then
				break
			end
			if t4893 and t4893.Parent then
				local v5057 = t4893

				local function f1707()
					v5057.CastShadow = true
				end

				pcall(f1707)
			end
		end
		t4867.disabledCastShadows = {}
		if t4867.savedPhysicsStepping ~= nil then
			local function f1708()
				workspace.PhysicsSteppingMethod = t4867.savedPhysicsStepping
			end

			pcall(f1708)
			t4867.savedPhysicsStepping = nil
		end
		if t4867.savedInterpolation ~= nil then
			local function f1709()
				workspace.InterpolationThrottling = t4867.savedInterpolation
			end

			pcall(f1709)
			t4867.savedInterpolation = nil
		end
	end

	local function f1710()
		for index52 = 2, 7 do
			local v5058, v5059
			v5059, v5058 = pcall(debug.info, index52, "s")
			if v5059 and type(v5058) == "string" and v5058:find("StatsClient", 1, true) then
				return true
			end
		end
		return false
	end

	local v5060 = 150

	local function f1711()
		if t4867.statsThrottleHook then
			return
		end
		if type(hookfunction) ~= "function" then
			return
		end
		if not (type(task) == "table" and type(task.spawn) == "function") then
			return
		end
		local t4894 = { original = nil }

		local function f1712(p1469, ...)
			if not t4894.original then
				return
			end
			if type(p1469) == "function" and f1710() then
				local v5061 = os.clock() * 1000
				if v5061 - t4867.statsThrottleLast < v5060 then
					return
				end
				t4867.statsThrottleLast = v5061
			end
			return (t4894.original(p1469, ...))
		end

		local v5062, v5063
		v5063, v5062 = pcall(hookfunction, task.spawn, f1712)
		if not (v5063 and type(v5062) == "function") then
			return
		end
		t4894.original = v5062
		t4867.statsThrottleHook = t4894
	end

	local function f1713()
		local statsThrottleHook = t4867.statsThrottleHook
		if not (statsThrottleHook and statsThrottleHook.original) then
			return
		end
		pcall(hookfunction, task.spawn, statsThrottleHook.original)
		t4867.statsThrottleHook = nil
	end

	function t4865.applyOptimizeGameSelection()
		if f1649("No Map Clouds") then
			f1650()
		end
		if f1649("No Cloud Adorns") then
			f1652()
		end
		if f1649("No Ship Details") then
			f1659()
		end
		if f1649("Low Client Effects") then
			f1662()
		end
		if f1649("Strip Particles") then
			f1664()
		end
		if f1649("Throttle Stats HUD") then
			f1711()
		end
		if f1649("Mute World Audio") then
			f1667()
		end
		if f1649("Engine Bulldozer") then
			f1699()
		end
		if f1649("Strip Expensive Materials") then
			f1694()
		end
		if f1649("True FPS Boost") then
			f1684()
		end
		if f1649("No Animated Sea") then
			pcall(v5002.install)
		end
	end

	function t4865.restoreOptimizeGameSelection()
		f1651()
		f1653()
		f1661()
		f1663()
		pcall(v5002.uninstall)
		f1666()
		f1713()
		f1672()
		f1706()
		f1697()
		f1685()
	end

	function t4865.init()
		local v5064 = v5003.new(runService23.RenderStepped)
		if f1649("No Map Clouds") then
			f1650()
		end
		if f1649("No Cloud Adorns") then
			f1652()
		end
		if f1649("No Ship Details") then
			f1659()
		end
		if f1649("Low Client Effects") then
			f1662()
		end
		if f1649("Strip Particles") then
			f1664()
		end
		if f1649("Throttle Stats HUD") then
			f1711()
		end
		if f1649("Mute World Audio") then
			f1667()
		end
		if f1649("Engine Bulldozer") then
			f1699()
		end
		if f1649("Strip Expensive Materials") then
			f1694()
		end
		if f1649("True FPS Boost") then
			f1684()
		end
		if f1649("No Animated Sea") then
			pcall(v5002.install)
		end
		if f1649("Reduce Heavy Effects") then
			local function f1714()
				local clientEffectModules = game:GetService("ReplicatedStorage"):FindFirstChild("ClientEffectModules")
				if not clientEffectModules then
					return
				end
				local character = clientEffectModules:FindFirstChild("Character")
				if not character then
					return
				end
				local movement = character:FindFirstChild("Movement")
				if not movement then
					return
				end
				local t4895, v5065
				v5065, t4895 = character(p1462, movement)
				if not (v5065 and type(t4895) == "table") then
					return
				end
				local function f1715()
				end
				local _ = ipairs
				local items29 = {
					"BounderSpooky",
					"RegentHaunt",
					"InWindZone",
					"AmbientSound",
					"Shine"
				}
				for _, value94 in ipairs(items29) do
					if type(t4895[value94]) == "function" then
						t4895[value94] = f1715
					end
				end
			end

			task.spawn(f1714)
		end
		if f1649("Block Anti-Cheat Probes") then
			local LocalPlayer53 = game:GetService("Players").LocalPlayer

			local function f1716()
				if LocalPlayer53.DevCameraOcclusionMode == Enum.DevCameraOcclusionMode.Invisicam then
					local function f1717()
						LocalPlayer53.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Zoom
					end

					pcall(f1717)
				end
			end

			v5004:mark(LocalPlayer53:GetPropertyChangedSignal("DevCameraOcclusionMode"):Connect(f1716))

			local function f1718()
				if 800 <= LocalPlayer53.CameraMaxZoomDistance then
					local function f1719()
						LocalPlayer53.CameraMaxZoomDistance = 799
					end

					pcall(f1719)
				end
			end

			v5004:mark(LocalPlayer53:GetPropertyChangedSignal("CameraMaxZoomDistance"):Connect(f1718))
			v5067 = LocalPlayer53
		end
		v5067 = 0

		local function f1720()
			if not f1649("Fast NPC Hide") then
				return
			end
			if os.clock() - v5067 < 1 then
				return
			end
			v5067 = os.clock()
			f1660()
		end

		v5004:mark(v5064:connect("Optimizations_UpdateNPCs", f1720))
		local FindFirstChildOfClass46 = workspace:FindFirstChildOfClass("Terrain")
		if FindFirstChildOfClass46 then
			local function f1721(p1470)
				if p1470:IsA("Clouds") and f1649("No Map Clouds") then
					if t4867.disabledClouds[p1470] == nil then
						t4867.disabledClouds[p1470] = p1470.Enabled
					end
					p1470.Enabled = false
				end
			end

			v5004:mark(FindFirstChildOfClass46.ChildAdded:Connect(f1721))
		end
		local thrown17 = workspace:FindFirstChild("Thrown")
		if thrown17 then
			local function f1722(p1471)
				if p1471:IsA("ImageHandleAdornment") and p1471.Name == "CloudAdorn" and
					f1649("No Cloud Adorns") then
					if t4867.disabledAdorns[p1471] == nil then
						t4867.disabledAdorns[p1471] = p1471.Transparency
					end
					p1471.Transparency = 1
				end
			end

			v5004:mark(thrown17.ChildAdded:Connect(f1722))
		end

		local function f1723(p1472)
			if not f1649("Strip Particles") then
				return
			end
			if not p1472:IsA("ParticleEmitter") then
				return
			end
			local t4896 = players62.LocalPlayer
			if t4896 then
				t4896 = t4896.Character
			end
			if t4896 and p1472:IsDescendantOf(t4896) then
				return
			end
			if t4867.disabledParticles[p1472] == nil then
				t4867.disabledParticles[p1472] = p1472.Enabled
			end
			p1472.Enabled = false
		end

		v5004:mark(workspace.DescendantAdded:Connect(f1723))

		local function f1724(p1473)
			if not f1649("Mute World Audio") then
				return
			end
			if not (p1473:IsA("Sound") or p1473:IsA("AudioPlayer")) then
				return
			end
			if t4867.mutedSounds[p1473] == nil then
				t4867.mutedSounds[p1473] = p1473.Volume
			end

			local function f1725()
				p1473.Volume = 0
			end

			pcall(f1725)
		end

		v5004:mark(workspace.DescendantAdded:Connect(f1724))

		local function f1726(p1474)
			if not f1649("Engine Bulldozer") then
				return
			end
			if not p1474:IsA("BasePart") then
				return
			end
			if not p1474.CastShadow then
				return
			end
			local t4897 = players62.LocalPlayer
			if t4897 then
				t4897 = t4897.Character
			end
			if t4897 and p1474:IsDescendantOf(t4897) then
				return
			end
			if t4867.disabledCastShadows[p1474] == nil then
				t4867.disabledCastShadows[p1474] = true
			end

			local function f1727()
				p1474.CastShadow = false
			end

			pcall(f1727)
		end

		v5004:mark(workspace.DescendantAdded:Connect(f1726))

		local function f1728(p1475)
			if not f1649("Strip Expensive Materials") then
				return
			end
			if not p1475:IsA("BasePart") then
				return
			end
			if not t4887[p1475.Material] then
				return
			end
			if p1475:GetAttribute("_LarpantirX_Visualizer") then
				return
			end
			local t4898 = players62.LocalPlayer
			if t4898 then
				t4898 = t4898.Character
			end
			if t4898 and p1475:IsDescendantOf(t4898) then
				return
			end
			local f1729 = t4867.overriddenMaterials[p1475]
			if f1729 == nil then
				t4867.overriddenMaterials[p1475] = p1475.Material
			end

			local function f1730()
				p1475.Material = Enum.Material.Plastic
			end

			pcall(f1730)
		end

		v5004:mark(workspace.DescendantAdded:Connect(f1728))
		local ships2 = workspace:FindFirstChild("Ships")
		if ships2 then
			local function f1731(p1476)
				if p1476.Name == "ClientDetail" and f1649("No Ship Details") then
					f1654(p1476)
				end
			end

			v5004:mark(ships2.DescendantAdded:Connect(f1731))
		end
		v5001.warn("Optimizations — ready.")
	end

	function t4865.detach()
		f1651()
		f1653()
		f1661()
		f1663()
		f1666()
		f1713()
		f1672()
		f1706()
		f1697()
		f1685()
		pcall(v5002.uninstall)
		v5004:clean()
		v5001.warn("Optimizations — detached.")
	end

	return t4865
