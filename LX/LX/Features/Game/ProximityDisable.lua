	local t5716 = {}
	local Configuration = p1771("Utility/Configuration")
	local players75 = game:GetService("Players")
	local runService33 = game:GetService("RunService")
	local v5922 = table.create(5)
	local t5717 = { key = "Flight", toggle = "Flight" }
	local t5718 = { key = "Speedhack", toggle = "Speedhack" }
	local t5719 = { key = "NoClip", toggle = "NoClip" }
	local t5720 = { key = "Sticky Attach", toggle = "StickyAttach" }
	local t5721 = { key = "Tween To Back", toggle = "TweenToBack" }
	v5922[1] = t5717
	v5922[2] = t5718
	v5922[3] = t5719
	v5922[4] = t5720
	v5922[5] = t5721
	local t5722 = {}
	t5718 = Color3.fromRGB(255, 50, 50)
	t5722.Red = t5718
	t5718 = Color3.fromRGB(255, 165, 0)
	t5722.Orange = t5718
	t5718 = Color3.fromRGB(255, 255, 0)
	t5722.Yellow = t5718
	t5718 = Color3.fromRGB(255, 255, 255)
	t5722.White = t5718
	t5718 = nil
	t5719 = nil
	t5720 = {}
	t5721 = 0
	local v5923 = 0
	local v5924 = 100
	local v5925 = false
	local v5926 = false
	local v5927 = false
	local v5928 = false
	local t5723 = {}

	local function f2121()
		local v5929 = Configuration.expectOptionValue("PlayerProximityRange")
		if not v5929 then
			v5929 = 1000
		end
		v5924 = v5929
		local v5930
		v5930 = Configuration.expectToggleValue("ProxHitboxVisualizer") == true
		v5925 = v5930
		local v5931
		v5931 = Configuration.expectToggleValue("ProxAutoDisable") == true
		v5926 = v5931
		local v5932
		v5932 = Configuration.expectToggleValue("PlayerProximity") == true
		v5927 = v5932
		local v5933
		v5933 = Configuration.expectToggleValue("PlayerProximityVW") == true
		v5928 = v5933
		local t5724 = Configuration.expectOptionValue("ProxDisableFeatures")
		if not t5724 then
			t5724 = {}
		end
		local v5934, v5935, f2122
		f2122, v5935, v5934 = ipairs(v5922)
		local v5936
		while true do
			local t5725
			v5934, t5725 = f2122(v5935, v5934)
			if v5934 == nil then
				break
			end
			local v5937 = t5725.key
			v5936 = t5724[t5725.key] == true
			t5723[v5937] = v5936
		end
	end

	local v5938, v5939
	local t5726 = {}
	local t5727 = {}

	local function f2123(p1772)
		local t5728 = t5727[p1772]
		if t5728 and t5728.Parent then
			t5728:Destroy()
		end
		t5727[p1772] = nil
	end

	local function f2124(p1773)
		f2123(p1773)
		local humanoidRootPart82 = p1773:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart82 then
			return
		end
		local v5940 = v5924
		local Red = Configuration.expectOptionValue("ProxHitboxColor")
		if not Red then
			Red = "Red"
		end
		local v5941 = Configuration.expectOptionValue("ProxHitboxTransparency")
		if not v5941 then
			v5941 = 0.5
		end
		local v5942 = Instance.new("Part")
		v5942.Name = "ProxHitboxSphere"
		v5942.Shape = Enum.PartType.Ball
		v5942.Size = Vector3.new(v5940 * 2, v5940 * 2, v5940 * 2)
		local Red2 = t5722[Red]
		if not Red2 then
			Red2 = t5722.Red
		end
		v5942.Color = Red2
		v5942.Transparency = v5941
		v5942.CanCollide = false
		v5942.Anchored = false
		v5942.CastShadow = false
		v5942.Material = Enum.Material.ForceField
		local v5943 = Instance.new("WeldConstraint")
		v5943.Part0 = v5942
		v5943.Part1 = humanoidRootPart82
		v5943.Parent = v5942
		v5942.CFrame = humanoidRootPart82.CFrame
		v5942.Parent = workspace
		t5727[p1773] = v5942
	end

	local function f2125()
		local _ = next
		local v5944 = t5727
		local v5945 = nil
		while true do
			local _
			v5945, _ = next(v5944, v5945)
			if v5945 == nil then
				break
			end
			f2123(v5945)
		end
	end

	local function f2126(p1774)
		if not Toggles[p1774.toggle] then
			return
		end
		if not Toggles[p1774.toggle].Value then
			return
		end
		t5720[p1774.toggle] = true
		Toggles[p1774.toggle]:SetValue(false)
	end

	local function f2127(p1775)
		if not t5720[p1775.toggle] then
			return
		end
		if not Toggles[p1775.toggle] then
			return
		end
		t5720[p1775.toggle] = nil
		Toggles[p1775.toggle]:SetValue(true)
	end

	local function f2128()
		for _, v5946 in ipairs(v5922) do
			f2127(v5946)
		end
	end

	local v5947 = 0.1

	function t5716.start()
		t5716.stop()
		table.clear(t5726)
		for _, v5948 in ipairs(players75:GetPlayers()) do
			t5726[#t5726 + 1] = v5948
		end

		local function f2129(p1776)
			t5726[#t5726 + 1] = p1776
		end

		v5938 = players75.PlayerAdded:Connect(f2129)

		local function f2130(p1777)
			local v5949 = table.find(t5726, p1777)
			if v5949 then
				table.remove(t5726, v5949)
			end
		end

		v5939 = players75.PlayerRemoving:Connect(f2130)

		local function f2131(p1778)
			if not p1778:IsA("Model") then
				return
			end
			if not t5727[p1778] then
				return
			end
			f2123(p1778)
			local t5729 = players75.LocalPlayer.Character
			if t5729 then
				t5729 = t5729:FindFirstChild("HumanoidRootPart")
			end
			if not t5729 then
				f2128()
				return
			end
			local v5950 = false
			for _, t5730 in ipairs(players75:GetPlayers()) do
				if t5730 ~= players75.LocalPlayer then
					local Character63 = t5730.Character
					if Character63 and Character63 ~= p1778 then
						local humanoidRootPart83 = Character63:FindFirstChild("HumanoidRootPart")
						if humanoidRootPart83 and
							(humanoidRootPart83.Position - t5729.Position).Magnitude <= v5924 then
							if not v5928 then
								v5950 = true
								break
							end
							local backpack17 = t5730:FindFirstChild("Backpack")
							if backpack17 and backpack17:FindFirstChild("Talent:Voideye") then
								v5950 = true
								break
							end
						end
					end
				end
			end
			if not v5950 then
				f2128()
			end
		end

		t5719 = workspace.DescendantRemoving:Connect(f2131)

		local function f2132()
			local v5951 = os.clock()
			if v5951 - v5923 < v5947 then
				return
			end
			v5923 = v5951
			f2121()
			if not (v5927 and v5926) then
				t5716.stop()
				return
			end
			local Character64 = players75.LocalPlayer.Character
			if not Character64 then
				return
			end
			local humanoidRootPart84 = Character64:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart84 then
				return
			end
			local v5952 = v5924
			local v5953 = v5925
			local v5954 = false
			local v5955, v5956, f2133
			f2133, v5956, v5955 = ipairs(t5726)
			local v5957
			while true do
				local t5731
				v5955, t5731 = f2133(v5956, v5955)
				if v5955 == nil then
					break
				end
				if t5731 ~= players75.LocalPlayer then
					local Character65 = t5731.Character
					if Character65 then
						local humanoidRootPart85 = Character65:FindFirstChild("HumanoidRootPart")
						if humanoidRootPart85 then
							v5957 = (humanoidRootPart85.Position - humanoidRootPart84.Position).Magnitude <= v5952
							if v5957 and v5928 then
								local backpack18 = t5731:FindFirstChild("Backpack")
								if not (backpack18 and backpack18:FindFirstChild("Talent:Voideye")) then
									v5957 = false
								end
							end
							if v5957 then
								v5954 = true
							end
							if v5953 then
								if v5957 and not t5727[Character65] then
									f2124(Character65)
								elseif not (v5957 or not t5727[Character65]) then
									f2123(Character65)
								end
							elseif t5727[Character65] then
								f2123(Character65)
							end
						end
					end
				end
			end
			if v5954 then
				for _, t5732 in ipairs(v5922) do
					if t5723[t5732.key] then
						f2126(t5732)
					end
				end
			else
				f2128()
			end
		end

		t5718 = runService33.Heartbeat:Connect(f2132)
	end

	function t5716.stop()
		if t5718 then
			t5718:Disconnect()
			t5718 = nil
		end
		if t5719 then
			t5719:Disconnect()
			t5719 = nil
		end
		if v5938 then
			v5938:Disconnect()
			v5938 = nil
		end
		if v5939 then
			v5939:Disconnect()
			v5939 = nil
		end
		table.clear(t5726)
		f2128()
		t5720 = {}
		f2125()
	end

	function t5716.refreshSpheres()
		local _ = next
		local v5958 = t5727
		local v5959 = nil
		while true do
			local _
			v5959, _ = next(v5958, v5959)
			if v5959 == nil then
				break
			end
			f2124(v5959)
		end
	end

	return t5716
