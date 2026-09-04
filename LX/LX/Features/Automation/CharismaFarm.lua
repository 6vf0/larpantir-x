	local t4940 = {}
	local v5191 = p1509("Utility/Attributes")
	local v5192 = p1509("Utility/Logger")
	local Maid = p1509("Utility/Maid")
	local Signal = p1509("Utility/Signal")
	local players67 = game:GetService("Players")
	local runService28 = game:GetService("RunService")
	local v5193 = Signal.new(runService28.RenderStepped)
	local v5194 = Maid.new()
	local v5195 = 0

	local function f1775()
		local AutoCharisma = Toggles.AutoCharisma
		if not (AutoCharisma and AutoCharisma.Value) then
			return
		end
		if os.clock() - v5195 < 0.2 then
			return
		end
		v5195 = os.clock()
		local CharismaCap = Options.CharismaCap
		if not CharismaCap then
			return
		end
		local LocalPlayer60 = players67.LocalPlayer
		local Character57 = LocalPlayer60.Character
		if not Character57 then
			return
		end
		if not v5191.isNotAtCap(Character57, "Stat_Charisma", CharismaCap.Value) then
			v5192.warnNotify("Charisma farm auto-stopped.")
			return (AutoCharisma:SetValue(false))
		end
		local humanoid15 = Character57:FindFirstChild("Humanoid")
		if not humanoid15 then
			return
		end
		local backpack16 = LocalPlayer60:FindFirstChild("Backpack")
		if not backpack16 then
			return
		end
		local v5196 = Character57:FindFirstChild("How to Make Friends")
		local FindFirstChild15 = backpack16:FindFirstChild("How to Make Friends")
		if not (v5196 or not FindFirstChild15) then
			return (humanoid15:EquipTool(FindFirstChild15))
		end
		local choicePrompt6 = LocalPlayer60.PlayerGui:FindFirstChild("ChoicePrompt")
		if not choicePrompt6 then
			if v5196 then
				v5196 = v5196:Activate()
			end
			return v5196
		end
		local choiceFrame2 = choicePrompt6:FindFirstChild("ChoiceFrame")
		if not choiceFrame2 then
			return
		end
		local chatChoice = choicePrompt6:FindFirstChild("ChatChoice")
		if not chatChoice then
			return
		end
		local desc4 = choiceFrame2:FindFirstChild("Desc")
		if not desc4 then
			return
		end
		chatChoice:InvokeServer((desc4.Text:split("\n")[2]:sub(2, -2)))
	end

	function t4940.init()
		v5194:add(v5193:connect("AttributeFarmCharisma_OnPreRender", f1775))
		v5192.warn("Charisma — ready.")
	end

	function t4940.detach() -- FIX: was a duplicate .init, clobbering the real one at L95398
		v5194:clean()
		v5192.warn("Charisma — detached.")
	end

	return t4940
