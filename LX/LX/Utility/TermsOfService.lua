	LPH_ATTRIBUTES(VM(NONE))
	local function f2270()
		local v6128 = "LarpantirX/tos_accepted.txt"
		local v6129 = "LarpantirX/tos_music.mp3"
		local v6130 = "https://files.catbox.moe/8bh5w5.mp3"
		local t5963 = {}

		local function f2271()
			if not isfolder("LarpantirX") then
				makefolder("LarpantirX")
			end
			if isfile and isfile(v6129) then
				return v6129
			end
			local v6131 = syn and syn.request or request
			if not v6131 then
				v6131 = http_request
			end
			if not v6131 then
				v6131 = http
				if v6131 then
					v6131 = http.request
				end
			end
			local Body2 = nil
			if v6131 then
				local _ = pcall
				local t5964 = { Url = v6130, Method = "GET" }
				local t5965, v6132
				v6132, t5965 = pcall(v6131, t5964)
				if v6132 and t5965 and t5965.Body then
					Body2 = t5965.Body
				end
			end
			if not Body2 then
				local v6133, v6134
				v6134, v6133 = pcall(game.HttpGet, game, v6130)
				if v6134 and v6133 then
					Body2 = v6133
				end
			end
			if not (Body2 and #Body2 ~= 0) then
				return nil
			end
			if pcall(writefile, v6129, Body2) then
				return v6129
			end
			return nil
		end

		local function f2272(...)
			local v6135 = f2271()
			if not v6135 then
				return nil
			end
			local v6136 = getcustomasset
			if not v6136 then
				v6136 = getsynasset
			end
			if not v6136 then
				return nil
			end
			local v6137, v6138
			v6138, v6137 = pcall(v6136, v6135)  -- FIX: decompiler lost the pcall callee
			if not (v6138 and v6137) then
				return nil
			end
			local v6139 = Instance.new("Sound")
			v6139.SoundId = v6137
			v6139.Volume = 0.5
			v6139.Looped = true
			local soundService4 = game:GetService("SoundService")
			v6139.Parent = soundService4

			local function f2273()
				v6139:Play()
			end

			pcall(f2273)  -- FIX: was calling the SoundService Instance
			return v6139
		end

		function t5963.accepted()
			local isfile2 = isfile
			if isfile2 then
				isfile2 = isfile(v6128)
			end
			return isfile2
		end

		local function f2274()
			if not isfolder("LarpantirX") then
				makefolder("LarpantirX")
			end
			local writefile4 = writefile
			tostring(os.time())
			writefile4(v6128, tostring(os.time())) -- FIX: args were dropped
		end

		local v6140 = "Terms of Service\n\nBy purchasing, accessing, or using this script, you agree to the following terms.\n\n1. Access & License\nYou are granted a limited, non-transferable, non-exclusive license to use the script. You may not share, resell, distribute, or leak the script or any part of it.\n\n2. Data Collection\nFor security and licensing purposes, we may collect certain information upon execution, including but not limited to your IP address, HWID (hardware ID), and basic system/PC specifications. This data is used to protect against abuse, unauthorized sharing, and to maintain the service.\n\n3. Reverse Engineering & Protection\nAny attempt to reverse engineer, deobfuscate, dump, bypass, or otherwise interfere with the script, its protections (including Lua obfuscation/armor), or its systems is strictly prohibited.\n\n4. Enforcement\nWe reserve the right to revoke your access, blacklist your HWID, or ban you from using the script at any time, with or without notice, if we detect abuse, violations, or suspicious activity.\n\n5. Payments & Refunds\nAll payments are final. Chargebacks, disputes, or refund requests are not allowed under any circumstances.\n\n6. No Guarantees\nThe script is provided \"as is\" without warranties of any kind. We do not guarantee uptime, compatibility, or continued functionality.\n\n7. Project Changes\nWe reserve the right to update, modify, or discontinue the project at any time without prior notice. Access to future versions or updates is not guaranteed unless explicitly stated.\n\n8. Account Responsibility\nYou are responsible for maintaining the security of your access. Sharing your access may result in termination without compensation.\n\n9. Game/Platform Responsibility\nWe are not responsible for any bans, suspensions, or other actions taken against your account by any platform or service as a result of using this script.\n\n10. Liability\nWe are not responsible for any damages, losses, or consequences resulting from the use or inability to use the script.\n\n11. Agreement\nBy using the script, you acknowledge that you have read, understood, and agreed to these terms."

		function t5963.prompt(...)
			local coreGui4 = game:GetService("CoreGui")
			local players79 = game:GetService("Players")
			local v6141 = f2272()
			local t5966 = Instance.new("ScreenGui")
			t5966.Name = "LarpantirX_TOS"
			t5966.IgnoreGuiInset = true
			t5966.ResetOnSpawn = false
			local Sibling = Enum.ZIndexBehavior.Sibling
			t5966.ZIndexBehavior = Sibling
			t5966.DisplayOrder = 2147483647

			local function f2275()
				if gethui then
					t5966.Parent = gethui()
				else
					t5966.Parent = coreGui4
				end
			end

			pcall(f2275)  -- FIX: Sibling is not callable
			local v6142 = nil
			if not t5966.Parent then
				t5966.Parent = players79.LocalPlayer:WaitForChild("PlayerGui")
				v6142 = nil
			end
			local v6143 = Instance.new("Frame")
			v6143.Size = UDim2.fromScale(1, 1)
			v6143.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			v6143.BackgroundTransparency = 0.4
			v6143.BorderSizePixel = 0
			v6143.ZIndex = 1
			v6143.Parent = t5966
			local v6144 = Instance.new("Frame")
			v6144.Size = UDim2.fromOffset(560, 520)
			v6144.Position = UDim2.fromScale(0.5, 0.5)
			v6144.AnchorPoint = Vector2.new(0.5, 0.5)
			v6144.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
			v6144.BorderSizePixel = 0
			v6144.ZIndex = 2
			v6144.Parent = t5966
			local v6145 = Instance.new("UICorner")
			v6145.CornerRadius = UDim.new(0, 6)
			v6145.Parent = v6144
			local v6146 = Instance.new("UIStroke")
			v6146.Color = Color3.fromRGB(60, 60, 70)
			v6146.Thickness = 1
			v6146.Parent = v6144
			local v6147 = Instance.new("TextLabel")
			v6147.Size = UDim2.new(1, -20, 0, 32)
			v6147.Position = UDim2.fromOffset(10, 8)
			v6147.BackgroundTransparency = 1
			v6147.Text = "Larpantir X — Terms of Service"
			v6147.Font = Enum.Font.GothamBold
			v6147.TextSize = 16
			v6147.TextColor3 = Color3.fromRGB(235, 235, 240)
			v6147.TextXAlignment = Enum.TextXAlignment.Left
			v6147.ZIndex = 3
			v6147.Parent = v6144
			local v6148 = Instance.new("ScrollingFrame")
			v6148.Size = UDim2.new(1, -20, 1, -120)
			v6148.Position = UDim2.fromOffset(10, 44)
			v6148.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
			v6148.BorderSizePixel = 0
			v6148.CanvasSize = UDim2.new(0, 0, 0, 0)
			v6148.AutomaticCanvasSize = Enum.AutomaticSize.Y
			v6148.ScrollBarThickness = 4
			v6148.ScrollBarImageColor3 = Color3.fromRGB(90, 90, 100)
			v6148.ZIndex = 3
			v6148.Parent = v6144
			local v6149 = Instance.new("UICorner")
			v6149.CornerRadius = UDim.new(0, 4)
			v6149.Parent = v6148
			local v6150 = Instance.new("UIPadding")
			v6150.PaddingTop = UDim.new(0, 8)
			v6150.PaddingBottom = UDim.new(0, 8)
			v6150.PaddingLeft = UDim.new(0, 10)
			v6150.PaddingRight = UDim.new(0, 10)
			v6150.Parent = v6148
			local v6151 = Instance.new("TextLabel")
			v6151.Size = UDim2.new(1, 0, 0, 0)
			v6151.AutomaticSize = Enum.AutomaticSize.Y
			v6151.BackgroundTransparency = 1
			v6151.Text = v6140
			v6151.Font = Enum.Font.Gotham
			v6151.TextSize = 13
			v6151.TextColor3 = Color3.fromRGB(210, 210, 215)
			v6151.TextWrapped = true
			v6151.TextXAlignment = Enum.TextXAlignment.Left
			v6151.TextYAlignment = Enum.TextYAlignment.Top
			v6151.RichText = false
			v6151.ZIndex = 3
			v6151.Parent = v6148

			local function f2276(p1845, p1846, p1847)
				local v6152 = Instance.new("TextButton")
				v6152.Size = UDim2.fromOffset(240, 40)
				v6152.Position = UDim2.new(0, p1847, 1, -56)
				v6152.BackgroundColor3 = p1846
				v6152.BorderSizePixel = 0
				v6152.Text = p1845
				v6152.Font = Enum.Font.GothamBold
				v6152.TextSize = 14
				v6152.TextColor3 = Color3.fromRGB(240, 240, 245)
				v6152.AutoButtonColor = true
				v6152.ZIndex = 3
				v6152.Parent = v6144
				local v6153 = Instance.new("UICorner")
				v6153.CornerRadius = UDim.new(0, 4)
				v6153.Parent = v6152
				return v6152
			end

			v6142 = Color3.fromRGB(80, 35, 35)
			local t5967 = f2276("Decline", v6142, 20)
			local t5968 = f2276("I Agree", Color3.fromRGB(35, 90, 50), 300)
			v6142 = nil
			local t5969 = Instance.new("BindableEvent")

			local function f2277()
				v6142 = true
				t5969:Fire()
			end

			t5968.MouseButton1Click:Connect(f2277)

			local function f2278()
				v6142 = false
				t5969:Fire()
			end

			t5967.MouseButton1Click:Connect(f2278)
			t5969.Event:Wait()
			local Destroy = t5966.Destroy
			Destroy(t5966)
			if v6141 then
				local function f2279()
					v6141:Stop()
				end

				pcall(f2279)  -- FIX: Destroy is not callable

				local function f2280()
					v6141:Destroy()
				end

				pcall(f2280)  -- FIX: Destroy is not callable
			end
			if v6142 then
				f2274()
			end
			local v6154
			v6154 = v6142 == true
			return v6154
		end

		function t5963.require()
			if t5963.accepted() then
				return true
			end
			return (t5963.prompt())
		end

		return t5963
	end

	return (f2270())
