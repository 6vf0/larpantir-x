	LPH_ATTRIBUTES(VM(NONE))
	local function f2255()
		local t5954 = {}
		local tweenService7 = game:GetService("TweenService")
		local httpService12 = game:GetService("HttpService")
		local players78 = game:GetService("Players")
		local soundService3 = game:GetService("SoundService")
		local runService35 = game:GetService("RunService")
		local v6113 = Color3.fromRGB(170, 100, 255)
		local v6114 = Color3.fromRGB(235, 235, 240)
		local v6115 = "LarpantirX/Configs"
		local v6116 = v6115 .. "/autoload.txt"

		local function f2256()
			local t5955 = { enabled = true }
			if not (isfile and readfile) then
				return t5955
			end
			if not isfile(v6116) then
				return t5955
			end
			local v6117, v6118
			v6118, v6117 = pcall(readfile, v6116)
			if not (v6118 and v6117 and v6117 ~= "") then
				return t5955
			end
			local v6119 = v6115 .. "/" .. v6117 .. ".json"
			local f2257 = isfile(v6119)
			if not f2257 then
				return t5955
			end
			local v6120, v6121
			v6121, v6120 = pcall(readfile, v6119) -- FIX: f2257 holds isfile's boolean; slot reused for pcall
			if not (v6121 and v6120) then
				return t5955
			end

			local function f2258()
				return (httpService12:JSONDecode(v6120))
			end

			local t5956, v6122
			v6122, t5956 = pcall(f2258)
			if not (v6122 and type(t5956) == "table" and type(t5956.objects) == "table") then
				return t5955
			end
			local _ = next
			local objects2 = t5956.objects
			local v6123, v6124
			while true do
				local t5957
				v6123, t5957 = next(objects2, v6123)
				if v6123 == nil then
					break
				end
				if t5957.idx == "LoadingScreenEnabled" and t5957.type == "Toggle" then
					v6124 = not (t5957.value == false)
					t5955.enabled = v6124
				end
			end
			return t5955
		end

		local t5958 = { screenGui = nil, label = nil }

		function t5954.show()
			if t5958.screenGui then
				return
			end
			if not f2256().enabled then
				return
			end
			local t5959 = Instance.new("ScreenGui")
			t5959.Name = "LarpantirX_Loading"
			t5959.IgnoreGuiInset = true
			t5959.ResetOnSpawn = false
			t5959.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			t5959.DisplayOrder = 2147483646

			local function f2259()
				if gethui then
					t5959.Parent = gethui()
				else
					t5959.Parent = game:GetService("CoreGui")
				end
			end

			pcall(f2259)
			if not t5959.Parent then
				t5959.Parent = players78.LocalPlayer:WaitForChild("PlayerGui")
			end
			local v6125 = Instance.new("TextLabel")
			v6125.Size = UDim2.new(1, 0, 0, 300)
			v6125.Position = UDim2.new(0, 0, 0.5, -150)
			v6125.BackgroundTransparency = 1
			v6125.Text = "LARPANTIR X"
			v6125.Font = Enum.Font.GothamBlack
			v6125.TextSize = 220
			v6125.TextColor3 = v6114
			v6125.TextTransparency = 0
			v6125.TextStrokeTransparency = 1
			v6125.ZIndex = 2
			v6125.Parent = t5959
			t5958.screenGui = t5959
			t5958.label = v6125
		end

		function t5954.yield()
			if not t5958.screenGui then
				return
			end
			for _ = 1, 1 do
				runService35.RenderStepped:Wait()
			end
		end

		function t5954.hide()
			if not t5958.screenGui then
				return
			end
			local screenGui = t5958.screenGui
			t5958.screenGui = nil
			t5958.label = nil

			local function f2260()
				screenGui:Destroy()
			end

			pcall(f2260)
		end

		local v6126 = "rbxassetid://6026984224"

		local function f2261()
			local t5960 = Instance.new("Sound")
			t5960.SoundId = v6126
			t5960.Volume = 0.8
			t5960.Parent = soundService3

			local function f2262()
				t5960:Play()
			end

			pcall(f2262)

			local function f2263()
				local function f2264()
					t5960:Destroy()
				end

				pcall(f2264)
			end

			t5960.Ended:Once(f2263)

			local function f2265()
				local function f2266()
					t5960:Destroy()
				end

				pcall(f2266)
			end

			task.delay(3, f2265)
		end

		function t5954.complete(p1844)
			if not t5958.screenGui then
				if p1844 then
					p1844()
				end
				return
			end
			local label = t5958.label
			local screenGui2 = t5958.screenGui
			t5958.screenGui = nil
			t5958.label = nil
			label.TextTransparency = 0
			f2261()
			local t5961 = tweenService7
			local f2267 = t5961.Create
			local v6127 = TweenInfo.new(
				0.35,
				Enum.EasingStyle.Quad,
				Enum.EasingDirection.Out
			)
			local t5962 = { TextColor3 = v6113 }
			f2267(t5961, label, v6127, t5962):Play()

			local function f2268()
				local function f2269()
					screenGui2:Destroy()
				end

				pcall(f2269)
				runService35.RenderStepped:Wait()
				if p1844 then
					p1844()
				end
			end

			task.delay(0.8, f2268)
		end

		return t5954
	end

	return (f2255())
