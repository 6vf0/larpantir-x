	local v4971 = Instance.new("Part")
	v4971.Parent = workspace

	local function f1638()
		return (gethiddenproperty(v4971, "NetworkOwnerV3"))
	end

	local v4972, v4973
	v4973, v4972 = pcall(f1638)
	v4971:Destroy()

	local function f1639(p1459)
		local f1640 = isnetworkowner
		if not f1640 then
			f1640 = function()
				return false
			end
		end
		if false then
			return (f1640(p1459))
		end
		if false then
			return (f1640(p1459))
		end
		if not v4973 then
			return (f1640(p1459))
		end

		local function f1641()
			return (gethiddenproperty(p1459, "NetworkOwnerV3"))
		end

		local v4974, v4975
		v4975, v4974 = pcall(f1641)
		if not v4975 then
			return (f1640(p1459))
		end
		local v4976
		v4976 = v4974 == v4972
		return v4976
	end

	local function f1642()
		local t4859 = {
			modelsToScan = {},
			parts = {}
		}
		local runService22 = game:GetService("RunService")
		local Configuration = p1458("Utility/Configuration")
		local v4978 = p1458("Features/Automation/EchoFarm")
		local v4979 = p1458("Utility/InstanceWrapper")
		local Logger = p1458("Utility/Logger")
		local Maid = p1458("Utility/Maid")
		local Signal = p1458("Utility/Signal")
		local v4981 = Signal.new(runService22.RenderStepped)
		local v4982 = Maid.new()

		local function f1643()
			local _ = next
			local modelsToScan = t4859.modelsToScan
			local v4983 = nil
			while true do
				local v4984
				v4983, v4984 = next(modelsToScan, v4983)
				if v4983 == nil then
					break
				end
				v4984:clean()
			end
		end

		local function f1644(p1460)
			if not p1460:IsA("Model") then
				return
			end
			if t4859.modelsToScan[p1460] then
				return
			end
			t4859.modelsToScan[p1460] = Maid.new()
		end

		local function f1645(p1461)
			if not t4859.modelsToScan[p1461] then
				return
			end
			t4859.modelsToScan[p1461]:clean()
			t4859.modelsToScan[p1461] = nil
		end

		local v4985 = 0

		local function f1646()
			if not (Configuration.expectToggleValue("ShowOwnership") or
				Configuration.expectToggleValue("VoidMobs") or v4978.voiding) then
				return (f1643())
			end
			if os.clock() - v4985 < 0.2 then
				return
			end
			v4985 = os.clock()
			local t4862 = {}
			local _ = next
			local modelsToScan2 = t4859.modelsToScan
			local v4986, v4987
			while true do
				local v4988
				v4986, v4988 = next(modelsToScan2, v4986)
				if v4986 == nil then
					break
				end
				local humanoidRootPart66 = v4986:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart66 then
					local v4989 = f1639(humanoidRootPart66)
					local v4990 = v4979.create(v4988, "NetworkVisual", "Part", v4986)
					v4990.Size = Vector3.new(10, 10, 10)
					local v4991 = Configuration.expectToggleValue("ShowOwnership") and 0.8 or 1
					v4990.Transparency = v4991
					if v4989 then
						v4987 = Color3.fromRGB(0, 255, 0)
					else
						v4987 = v4989
					end
					if not v4987 then
						v4987 = Color3.fromRGB(255, 0, 0)
					end
					v4990.Color = v4987
					v4990.CFrame = humanoidRootPart66.CFrame
					v4990.Anchored = true
					v4990.CanCollide = false
					local t4863 = t4859.parts[humanoidRootPart66]
					if not t4863 then
						t4863 = { owned = v4989, model = v4986 }
					end
					t4863.owned = v4989
					t4863.model = v4986
					t4859.parts[humanoidRootPart66] = t4863
					t4862[humanoidRootPart66] = t4863
				end
			end
			t4859.parts = t4862
		end

		function t4859.get()
			return t4859.parts
		end

		function t4859.init()
			local live12 = workspace:WaitForChild("Live")
			local v4992 = Signal.new(live12.ChildAdded)
			local new22 = Signal.new
			local f1647 = live12.ChildRemoved
			local v4993 = new22(f1647)
			f1647 = v4982
			local v4994 = f1647
			f1647 = f1647.add
			f1647(v4994, v4992:connect("OwnershipWatcher_OnLiveChildAdded", f1644))
			f1647 = v4982
			local v4995 = f1647
			f1647 = f1647.add
			f1647(v4995, v4993:connect("OwnershipWatcher_OnLiveChildRemoved", f1645))
			f1647 = nil

			local function f1648()
				local v4996
				v4996 = Configuration.expectToggleValue("ShowOwnership") == true
				if v4996 and not f1647 then
					f1647 = v4981:connect("OwnershipWatcher_RenderStepped", f1646)
					v4982:add(f1647)
				elseif not (v4996 or not f1647) then
					f1647:Disconnect()
					f1647 = nil
				end
			end

			f1648()
			local t4864 = Toggles
			if t4864 then
				t4864 = Toggles.ShowOwnership
			end
			if t4864 and t4864.OnChanged then
				t4864:OnChanged(f1648)
			end
			local _ = next
			local v4997, v4998
			v4998, v4997 = live12:GetChildren()
			while true do
				local v4999
				v4997, v4999 = next(v4998, v4997)
				if v4997 == nil then
					break
				end
				f1644(v4999)
			end
			Logger.warn("OwnershipWatcher initialized.")
		end

		function t4859.detach()
			v4982:clean()
			f1643()
			Logger.warn("OwnershipWatcher detached.")
		end

		return t4859
	end

	return (f1642())
