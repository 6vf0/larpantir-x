	local t4923 = {}
	local v5143 = p1502("Game/AntiAFK")
	local Configuration = p1502("Utility/Configuration")
	local Logger = p1502("Utility/Logger")
	local Maid = p1502("Utility/Maid")
	local Signal = p1502("Utility/Signal")
	local players65 = game:GetService("Players")
	local runService26 = game:GetService("RunService")
	local v5146 = Signal.new(runService26.RenderStepped)
	local v5147 = Maid.new()
	local v5148 = os.clock()
	local v5149 = false

	local function f1752()
		if os.clock() - v5148 < 0.1 then
			return
		end
		v5148 = os.clock()
		v5143.stop("FishFarm")
		if not Configuration.expectToggleValue("AutoFish") then
			return
		end
		v5143.start("FishFarm")
		local LocalPlayer55 = players65.LocalPlayer
		local Character53 = LocalPlayer55.Character
		if not Character53 then
			return
		end
		local humanoid13 = Character53:FindFirstChild("Humanoid")
		if not humanoid13 then
			return
		end
		local backpack13 = LocalPlayer55:FindFirstChild("Backpack")
		if not backpack13 then
			return
		end
		local FindFirstChild13 = Character53:FindFirstChild("Fishing Rod")
		local v5150 = backpack13:FindFirstChild("Fishing Rod")
		if not FindFirstChild13 then
			if v5150 then
				v5150 = humanoid13:EquipTool(v5150)
			end
			return v5150
		end
		local v5151 = FindFirstChild13:FindFirstChild("Handle")
		if v5151 then
			v5151 = v5151:FindFirstChild("Rod")
		end
		if v5151 then
			v5151 = v5151:FindFirstChild("bobby")
		end
		if not v5151 then
			return
		end
		local addBait = FindFirstChild13:FindFirstChild("AddBait")
		if not addBait then
			return
		end
		local t4926 = {
			"Plumfruit",
			"Pomar",
			"Gobletto",
			"Squid",
			"Dentifilo",
			"Seaweed Bundle",
			"Urchin",
			"Browncap",
			"Chum",
			"Calabash",
			"Pufferfish",
			"Redd"
		}
		local _ = next
		local v5152 = nil
		while true do
			local v5153
			v5152, v5153 = next(t4926, v5152)
			if v5152 == nil then
				break
			end
			local FindFirstChild14 = backpack13:FindFirstChild(v5153)
			if FindFirstChild14 then
				if v5151:FindFirstChild("bait") then
					break
				end
				return (addBait:FireServer(FindFirstChild14))
			end
		end
		local hook = v5151:FindFirstChild("hook")
		if not hook then
			return
		end
		if hook.Transparency ~= 1 then
			v5149 = not v5149
			local v5154 = v5149 and FindFirstChild13:Deactivate() or FindFirstChild13:Activate()
			return v5154
		end
		local inputUpdate = FindFirstChild13:FindFirstChild("InputUpdate")
		if not inputUpdate then
			return
		end
		local playerGui16 = LocalPlayer55:FindFirstChild("PlayerGui")
		if not playerGui16 then
			return
		end
		local fishingGui = playerGui16:FindFirstChild("FishingGui")
		if not (fishingGui and fishingGui.Enabled) then
			return
		end
		local mainFrame2 = fishingGui:FindFirstChild("MainFrame")
		if not mainFrame2 then
			return
		end
		local holdA = mainFrame2:FindFirstChild("HoldA")
		local holdS = mainFrame2:FindFirstChild("HoldS")
		local holdD = mainFrame2:FindFirstChild("HoldD")
		if not (holdA and holdS and holdD) then
			return
		end
		local FireServer4 = inputUpdate.FireServer
		local t4927 = { a = holdA.Visible, s = holdS.Visible, d = holdD.Visible }
		FireServer4(inputUpdate, t4927)
	end

	function t4923.init()
		v5147:add(v5146:connect("FishFarm_RenderStepped", f1752))
		Logger.warn("Fishing — ready.")
	end

	function t4923.detach()
		v5147:clean()
		Logger.warn("Fishing — detached.")
	end

	return t4923
