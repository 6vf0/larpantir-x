	local t820 = {}
	local Logger = p364("Utility/Logger")
	local players11 = game:GetService("Players")
	local replicatedStorage7 = game:GetService("ReplicatedStorage")
	local v1334 = true

	local function f503(...)
		if not v1334 then
			return
		end
		Logger.warn(...)
	end

	function t820.utool(p365, p366)
		t820.etool(p365)
		f503("Activating tool '%s' until ChoicePrompt appears.", p365.Name)
		local playerGui3 = players11.LocalPlayer:WaitForChild("PlayerGui")
		local choicePrompt = nil
		while not choicePrompt do
			p365:Activate()
			choicePrompt = playerGui3:FindFirstChild("ChoicePrompt")
			task.wait()
		end
		f503("Firing ChoicePrompt ('%s') with data.", tostring(p366))
		choicePrompt:WaitForChild("Choice"):FireServer(p366)
		f503("Waiting for ChoicePrompt to disappear...")
		repeat
			task.wait()
		until not choicePrompt.Parent
		f503("ChoicePrompt has disappeared.")
	end

	function t820.etool(p367)
		local Character23 = players11.LocalPlayer.Character
		if not Character23 then
			return
		end
		local FindFirstChildOfClass9 = Character23:FindFirstChildOfClass("Humanoid")
		if not FindFirstChildOfClass9 then
			return
		end
		repeat
			FindFirstChildOfClass9:EquipTool(p367)
			task.wait()
		until p367.Parent == players11.LocalPlayer.Character
	end

	function t820.interact(p368, p369, p370)
		local Name2, GetPivot
		if not (p368 and p368.Parent) then
			return
		end
		local interactPrompt = p368:FindFirstChild("InteractPrompt")
		if not (interactPrompt and interactPrompt:IsA("ProximityPrompt")) then
			return
		end
		f503("(%s) Interacting until dialogue appears.", p368.Name)
		local dialogueGui = players11.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("DialogueGui")
		local t821 = players11.LocalPlayer.Character
		if not t821 then
			t821 = players11.LocalPlayer.CharacterAdded:Wait()
		end
		repeat
			if p370 then
				local PivotTo = t821.PivotTo
				GetPivot = p368.GetPivot
				PivotTo(t821, GetPivot(p368))
			end
			fireproximityprompt(interactPrompt)
			task.wait()
			Name2 = GetPivot
		until dialogueGui.Enabled
		Name2 = p368.Name
		f503("(%s) Going through dialogue with %i actions.", Name2, #p369)
		local requests8 = replicatedStorage7:WaitForChild("Requests")
		Name2 = requests8
		local t822 = requests8:WaitForChild("SendDialogue") -- FIX: Luau rejects dot-call on member functions
		Name2 = false

		local function f504()
			Name2 = true
		end

		t822.OnClientEvent:Connect(f504)
		local _ = next
		local v1335 = nil
		while true do
			local t823
			v1335, t823 = next(p369, v1335)
			if v1335 == nil then
				break
			end
			t822:FireServer(t823)
			Name2 = false
			local f505 = f503
			local Name3 = p368.Name
			local v1336 = t823.exit and "[EXIT]" or t823.choice
			if not v1336 then
				v1336 = v194
			end
			f505(
				"(%s) Sent dialogue action '%s' and now waiting for OnClientEvent to fire.",
				Name3,
				v1336
			)
			if t823.exit then
				break
			end
			repeat
				task.wait()
			until Name2
		end
		f503("(%s) Completed dialogue.", p368.Name)
	end

	return t820
