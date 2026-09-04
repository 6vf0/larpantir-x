	local v5256 = p1524("Features/Automation/Objects/AutoLootOptions")
	local v5257 = p1524("Utility/Configuration")
	local v5258 = p1524("Utility/PlayerGuiDispatcher")
	local v5259 = p1524("Utility/JSON")
	local Maid = p1524("Utility/Maid")
	local Signal = p1524("Utility/Signal")
	local v5261 = p1524("Utility/Table")
	local t4960 = { ignore = false }
	local v5262 = os.clock()
	local v5263 = Maid.new()
	local v5264, v5265, v5266
	local v5267 = false
	local t4961 = {}
	game:GetService("Players")
	local runService30 = game:GetService("RunService")

	local function f1806(p1525, p1526)
		local FindFirstChild17 = p1525:FindFirstChild(v5266)
		p1526:FireServer(v5266)
		if FindFirstChild17 and FindFirstChild17.Parent then
			return
		end
		if t4961[1] ~= v5266 then
			error("We assumed that the current choice was the first in the queue, was the queue modified?")
		end
		table.remove(t4961, 1)
		v5266 = nil
	end

	local function f1807()
		v5264 = nil
		t4961 = {}
		v5266 = nil
		v5265 = nil
		v5267 = false
	end

	local function f1808(p1527)
		if p1527.Name ~= "ChoicePrompt" then
			return
		end
		if t4960.ignore then
			return
		end
		if not v5257.expectToggleValue("AutoLoot") then
			return
		end
		p1527:WaitForChild("ChoiceFrame"):WaitForChild("Options")
		local process = t4960.process
		local new26 = v5256.new
		local v5268 = v5257.expectOptionValue("AutoLootStarsMin")
		if not v5268 then
			v5268 = 0
		end
		local v5269 = v5257.expectOptionValue("AutoLootStarsMax")
		if not v5269 then
			v5269 = 0
		end
		local t4962 = v5257.expectOptionValues("ItemNameList")
		if not t4962 then
			t4962 = {}
		end
		local v5270 = v5257.expectToggleValue("AutoLootAll")
		if not v5270 then
			v5270 = false
		end
		process(p1527, new26(v5268, v5269, t4962, v5270))
	end

	local function f1809(p1528, p1529, p1530)
		repeat
			p1529:FireServer(p1530)
			task.wait()
		until not p1528.Parent
		f1807()
	end

	function t4960.active()
		local v5271
		v5271 = not (v5264 == nil)
		if v5271 then
			v5271 = not (v5265 == nil)
		end
		if v5271 then
			v5271 = 0 < #t4961
		end
		return v5271
	end

	function t4960.update()
		if os.clock() - v5262 <= 0.15 then
			return
		end
		v5262 = os.clock()
		if not (t4960.ignore or v5257.expectToggleValue("AutoLoot")) then
			return (f1807())
		end
		if not (v5264 and v5264.Parent) then
			return (f1807())
		end
		if not (v5265 and v5265.Parent) then
			return (f1807())
		end
		local v5272 = v5265:FindFirstChild("ChoiceFrame")
		if v5272 then
			v5272 = v5272:FindFirstChild("Options")
		end
		if not v5272 then
			return (f1807())
		end
		if v5267 then
			return (f1809(v5265, v5264, "LOOT_ALL"))
		end
		if v5266 then
			return (f1806(v5272, v5264))
		end
		local v5273 = t4961[1]
		if not v5273 then
			return (f1809(v5265, v5264, "EXIT"))
		end
		v5266 = v5273
		v5264:FireServer(v5273)
	end

	function t4960:process(p1531)
		local choice6 = self:FindFirstChild("Choice")
		if not (choice6 and choice6:IsA("RemoteEvent")) then
			return
		end
		local GetAttribute43 = self:GetAttribute("LootData")
		if typeof(GetAttribute43) ~= "string" then
			return
		end
		local v5274 = v5259.decode(GetAttribute43)
		if typeof(v5274) ~= "table" then
			return
		end
		f1807()
		v5265 = self
		v5264 = choice6
		v5267 = p1531.lall
		local _ = next
		local v5275 = nil
		while true do
			local t4963
			v5275, t4963 = next(v5274, v5275)
			if v5275 == nil then
				break
			end
			local gsub5 = t4963.rich:gsub("%$%S*", "")
			local text31 = t4963.text
			if text31 then
				local match7 = text31:match("★")
				match7 = match7 and #match7 or 0
				if not (match7 < p1531.smin or p1531.smax < match7) then
					local v5276 = gsub5

					local function f1810(p1532, _)
						return (v5276:match(p1532))
					end

					local _, v5277
					v5277, _ = v5261.find(p1531.wanted, f1810)
					if v5277 then
						t4961[#t4961 + 1] = text31
					end
				end
			end
		end
	end

	function t4960.init()
		local v5278 = Signal.new(runService30.PreRender)
		v5263:mark(v5258.subscribeAdded(f1808))
		v5263:mark(v5278:connect("AutoLoot_PreRender", t4960.update))
	end

	function t4960.detach()
		v5263:clean()
	end

	return t4960
