	local t4917 = {}
	local v5122 = p1499("Utility/Attributes")
	local v5123 = p1499("Utility/Logger")
	local Maid = p1499("Utility/Maid")
	local Signal = p1499("Utility/Signal")
	local players64 = game:GetService("Players")
	local runService25 = game:GetService("RunService")
	local v5124 = Signal.new(runService25.RenderStepped)
	local v5125 = Maid.new()
	local v5126 = 0

	local function f1750()
		local AutoIntelligence = Toggles.AutoIntelligence
		if not (AutoIntelligence and AutoIntelligence.Value) then
			return
		end
		if os.clock() - v5126 < 0.2 then
			return
		end
		v5126 = os.clock()
		local IntelligenceCap = Options.IntelligenceCap
		if not IntelligenceCap then
			return
		end
		local LocalPlayer54 = players64.LocalPlayer
		local Character52 = LocalPlayer54.Character
		if not Character52 then
			return
		end
		if not v5122.isNotAtCap(Character52, "Stat_Intelligence", IntelligenceCap.Value) then
			v5123.warnNotify("Intel farm auto-stopped.")
			return (AutoIntelligence:SetValue(false))
		end
		local humanoid12 = Character52:FindFirstChild("Humanoid")
		if not humanoid12 then
			return
		end
		local backpack12 = LocalPlayer54:FindFirstChild("Backpack")
		if not backpack12 then
			return
		end
		local v5127 = Character52:FindFirstChild("Math Textbook")
		local FindFirstChild12 = backpack12:FindFirstChild("Math Textbook")
		if not (v5127 or not FindFirstChild12) then
			return (humanoid12:EquipTool(FindFirstChild12))
		end
		local choicePrompt5 = LocalPlayer54.PlayerGui:FindFirstChild("ChoicePrompt")
		if not choicePrompt5 then
			if v5127 then
				v5127 = v5127:Activate()
			end
			return v5127
		end
		local choice5 = choicePrompt5:FindFirstChild("Choice")
		if not choice5 then
			return
		end
		local choiceFrame = choicePrompt5:FindFirstChild("ChoiceFrame")
		if not choiceFrame then
			return
		end
		local t4920 = choiceFrame:FindFirstChild("DescSheet")
		if t4920 then
			t4920 = t4920:FindFirstChild("Desc")
		end
		if not t4920 then
			return
		end
		local options2 = choiceFrame:FindFirstChild("Options")
		if not options2 then
			return
		end
		local stack26 = {}
		local _ = next
		local v5128, v5129
		v5129, v5128 = options2:GetChildren()
		while true do
			local t4921
			v5128, t4921 = next(v5129, v5128)
			if v5128 == nil then
				break
			end
			if t4921:IsA("TextButton") then
				local v5130 = tonumber(t4921.Name)
				if v5130 then
					table.insert(stack26, v5130)
				end
			end
		end
		local gsub4 = tostring(t4920.Text):gsub("What is", ""):gsub(" ", ""):gsub("?", ""):gsub("by", "")
		local v5131 = nil
		if gsub4:match("divided") then
			v5131 = "divided"
		end
		if gsub4:match("times") then
			v5131 = "times"
		end
		if gsub4:match("plus") then
			v5131 = "plus"
		end
		if gsub4:match("minus") then
			v5131 = "minus"
		end
		if not v5131 then
			return
		end
		local split = gsub4:split(v5131)
		local _ = tonumber
		local token16 = split[1]
		if not token16 then
			token16 = ""
		end
		local v5132 = tonumber(token16)
		local _ = tonumber
		local token17 = split[2]
		if not token17 then
			token17 = ""
		end
		local v5133 = tonumber(token17)
		if not (v5132 and v5133) then
			return
		end
		local v5134 = nil
		if v5131 == "divided" then
			v5134 = v5132 / v5133
		end
		if v5131 == "times" then
			v5134 = v5132 * v5133
		end
		if v5131 == "plus" then
			v5134 = v5132 + v5133
		end
		if v5131 == "minus" then
			v5134 = v5132 - v5133
		end
		local v5135, v5136
		local _ = next
		local v5137 = nil
		while true do
			local v5138
			v5137, v5138 = next(stack26, v5137)
			if v5137 == nil then
				break
			end
			local v5139 = math.abs(v5134 - v5138)
			if not (v5136 and v5136 < v5139) then
				v5135 = v5138
				v5136 = v5139
			end
		end
		if not v5135 then
			return
		end
		choice5:FireServer(tostring(v5135))
	end

	function t4917.init()
		v5125:add(v5124:connect("AttributeFarmIntelligence_OnPreRender", f1750))
		v5123.warn("Intel — ready.")
	end

	function t4917.detach()
		v5125:clean()
		v5123.warn("Intel — detached.")
	end

	return t4917
