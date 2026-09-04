	local Configuration = p1497("Utility/Configuration")
	local v5115 = p1497("Utility/PlayerGuiDispatcher")
	local v5116 = p1497("Utility/JSON")
	local Maid = p1497("Utility/Maid")
	p1497("Utility/Signal")
	local t4915 = {}
	local v5117 = Maid.new()
	game:GetService("Players")

	local function f1748(p1498)
		if p1498.Name ~= "ChoicePrompt" then
			return
		end
		if not Configuration.expectToggleValue("LootAllNoCD") then
			return
		end
		if Configuration.expectToggleValue("AutoLoot") then
			return
		end
		p1498:WaitForChild("ChoiceFrame"):WaitForChild("Options")
		t4915.process(p1498)
	end

	function t4915:process()
		local choice4 = self:FindFirstChild("Choice")
		if not (choice4 and choice4:IsA("RemoteEvent")) then
			return
		end
		local GetAttribute40 = self:GetAttribute("LootData")
		if typeof(GetAttribute40) ~= "string" then
			return
		end
		local v5118 = v5116.decode(GetAttribute40)
		if typeof(v5118) ~= "table" then
			return
		end

		local function f1749()
			local v5119 = self:FindFirstChild("ChoiceFrame")
			if v5119 then
				v5119 = v5119:FindFirstChild("Options")
			end
			local _ = next
			local v5120 = v5118
			local v5121 = nil
			while true do
				local t4916
				v5121, t4916 = next(v5120, v5121)
				if v5121 == nil or not self.Parent then
					break
				end
				local text29 = t4916.text
				if text29 then
					repeat
						choice4:FireServer(text29)
						task.wait()
					until not (self.Parent and not (v5119 and not v5119:FindFirstChild(text29)))
				end
			end
			if self.Parent then
				repeat
					choice4:FireServer("EXIT")
					task.wait()
				until not self.Parent
			end
		end

		task.spawn(f1749)
	end

	function t4915.init()
		v5117:mark((v5115.subscribeAdded(f1748)))
	end

	function t4915.detach()
		v5117:clean()
	end

	return t4915
