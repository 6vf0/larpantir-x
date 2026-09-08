local runtime = require("./shared/Runtime")

local function navigation(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local navigation = {}

	function navigation:playerCheck(radius, position)
		for _, other in dependencies.services.Players:GetPlayers() do
			if not other.Character or not other.Character:FindFirstChild("HumanoidRootPart") then
				continue
			end
			if other == player.instance then
				continue
			end
			if
				((position or player.root_part.Position) - other.Character.HumanoidRootPart.Position).Magnitude
				<= radius
			then
				return true
			end
		end
		return false
	end

	function navigation:players_near(target, radius)
		for _, other in dependencies.services.Players:GetPlayers() do
			if other == player.instance then
				continue
			end
			if
				other.Character
				and other.Character:FindFirstChild("HumanoidRootPart")
				and (other.Character:FindFirstChild("HumanoidRootPart").Position - target.Position).Magnitude
					<= radius
			then
				return true
			end
		end
		return false
	end

	function navigation:serverHop()
		dependencies.serverUtility:hop(player.instance:GetAttribute("DataSlot"), "any", false)
	end

	function navigation:tempTween(target, speed)
		dependencies.Tween.new(target, true, speed).wait()
	end

	function navigation:player_safe_tween(target, speed, height)
		if self:playerCheck(200) then
			self:serverHop()
			while scheduler.wait() do
			end
		end
		if height == nil then
			height = -20
		end
		player.root_part.CFrame += dependencies.Vector3.new(0, player.root_part.CFrame.Y + height, 0)
		self:tempTween(target + dependencies.Vector3.new(0, target.Y + height, 0), speed)
		if self:playerCheck(200, dependencies.Vector3.new(target.X, target.Y, target.Z)) then
			self:serverHop()
			while scheduler.wait() do
			end
		end
		player.root_part.CFrame = target
	end

	return navigation
end

local function banking(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local banking = {}

	function banking:sendDialogue_choice(choice)
		dependencies.game
			:GetService("ReplicatedStorage")
			:WaitForChild("Requests")
			:WaitForChild("SendDialogue")
			:FireServer({
				choice = choice,
			})
	end

	function banking:sendDialogue_exit()
		dependencies.game
			:GetService("ReplicatedStorage")
			:WaitForChild("Requests")
			:WaitForChild("SendDialogue")
			:FireServer({
				exit = true,
			})
	end

	function banking:click(button)
		if button then
			dependencies.activateSignal(button.MouseButton1Click)
			scheduler.wait(0.2)
		end
	end

	function banking:getCurrentNotesAmount()
		local digits = player.instance.PlayerGui.CurrencyGui.CurrencyFrame.Notes.Amount.Text:gsub("%D", "")
		return tonumber(digits) or 0
	end

	function banking:setBankAmountAndConfirm(amount)
		repeat
			scheduler.wait(0.1)
		until player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
		local sheet = player.instance.PlayerGui.ChoicePrompt
			:FindFirstChild("ChoiceFrame", true)
			:FindFirstChild("DescSheet", true)
			:FindFirstChild("SliderSheet", true)
		if not sheet then
			return false
		end
		local slider = sheet:FindFirstChild("GenericSlider")
		local number = slider and slider:FindFirstChild("Number")
		if number and number:IsA("TextBox") then
			number.Text = tostring(amount)
			scheduler.wait(0.2)
			number:CaptureFocus()
			scheduler.wait(0.1)
			number:ReleaseFocus()
			scheduler.wait(0.2)
		end
		local buttons = sheet:FindFirstChild("Buttons")
		local submit = buttons and buttons:FindFirstChild("Submit")
		if submit then
			self:click(submit)
			return true
		end
		return false
	end

	function banking:depositAllNotes()
		local amount = self:getCurrentNotesAmount()
		if amount == 0 then
			return false
		end
		local bank = player.instance.PlayerGui:FindFirstChild("BankGui")
		if not bank then
			return false
		end
		bank:WaitForChild("Choice"):FireServer("notes_deposit")
		scheduler.wait(1)
		return self:setBankAmountAndConfirm(amount)
	end

	function banking:closeBankGuiFunc()
		local bank = player.instance.PlayerGui:FindFirstChild("BankGui")
		local close = bank and bank:FindFirstChild("Close")
		if close then
			self:click(close)
		end
	end

	function banking:openBankAndDeposit()
		local banker = dependencies.workspace.NPCs:FindFirstChild("Banker")
		if not banker then
			return false
		end
		dependencies.game:GetService("ReplicatedStorage").Requests.InteractPrompt:FireServer(banker.InteractPrompt)
		scheduler.wait(1)
		repeat
			scheduler.wait(0.1)
		until player.instance.PlayerGui:FindFirstChild("DialogueGui") and player.instance.PlayerGui.DialogueGui.Enabled
		self:sendDialogue_choice("Can I access my account?")
		scheduler.wait(1)
		repeat
			scheduler.wait(0.5)
		until player.instance.PlayerGui:FindFirstChild("BankGui")
		scheduler.wait(1)
		local deposited = self:depositAllNotes()
		self:closeBankGuiFunc()
		self:sendDialogue_exit()
		return deposited
	end

	function banking:stop()
		dependencies.automation:set(
			"ministry_notefarm",
			not dependencies.persistentData:get("ministry_notefarm", false)
		)
		dependencies.persistentData:remove("max_notes")
	end

	return banking
end

local function placeGuildDoor(route, dependencies)
	local CFrame = dependencies.CFrame
	local workspace = dependencies.workspace
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local positions = {
		CFrame.new(
			-996.915771,
			998.557617,
			-7053.39062,
			0.20362483,
			3.06991864e-20,
			-0.979048967,
			-3.81919831e-21,
			1,
			3.05618033e-20,
			0.979048967,
			-2.48395997e-21,
			0.20362483
		),
		CFrame.new(
			-376.312347,
			1109.97266,
			-6917.1875,
			0.830629528,
			3.56421993e-19,
			0.556825459,
			-6.59231309e-19,
			1,
			3.43294301e-19,
			-0.556825459,
			-6.52227105e-19,
			0.830629528
		),
		CFrame.new(
			237.318726,
			1135.56323,
			-7003.09619,
			0.981070876,
			2.48859064e-20,
			0.193649009,
			-6.12415687e-21,
			1,
			-9.74839719e-20,
			-0.193649009,
			9.44527492e-20,
			0.981070876
		),
	}
	for _, position in pairs(positions) do
		local occupied = false
		for _, object in workspace:GetChildren() do
			if not object:IsA("Part") or (object:IsA("Part") and not object.Name:find("Guild")) then
				continue
			end
			if (position.Position - object.Position).Magnitude <= 50 or route:players_near(position, 400) then
				occupied = true
				break
			end
		end
		if occupied then
			continue
		end
		route:player_safe_tween(position, 250)
		break
	end
	scheduler.wait(1)
	player.instance.Backpack["Chime of Dwelling"].Parent = player.character
	player.character["Chime of Dwelling"]:Activate()
	local door
	repeat
		for _, object in workspace:GetChildren() do
			if
				not object:IsA("Part")
				or not object.Name:find("GuildDoor")
				or not object:FindFirstChild("InteractPrompt")
			then
				continue
			end
			if (player.root_part.Position - object.Position).Magnitude <= 5 then
				door = object
				break
			end
		end
		scheduler.wait()
	until door
	repeat
		pcall(function()
			dependencies.activatePrompt(door:FindFirstChild("InteractPrompt"))
		end)
		scheduler.wait(0.5)
	until player.instance:GetAttribute("CurrentArea") and player.instance:GetAttribute("CurrentArea"):find("Base")
	scheduler.wait(1)
end

local function overworld(route, dependencies)
	local player = dependencies.localPlayer
	local workspace = dependencies.workspace
	local scheduler = dependencies.scheduler
	local CFrame = dependencies.CFrame
	local persistentData = dependencies.persistentData
	local function hasNotes()
		return tonumber((player.instance.PlayerGui.CurrencyGui.CurrencyFrame.Notes.Amount.Text:gsub("%D", ""))) > 0
	end
	repeat
		scheduler.wait()
	until player.character
	if (tonumber(player.instance.PlayerGui.CurrencyGui.CurrencyFrame.ShrinePoints.Amount.Text) or 0) > 0 then
		route:player_safe_tween(
			CFrame.new(
				-541.776306,
				935.564697,
				-7180.49707,
				0.850063145,
				5.35196099e-20,
				0.526680827,
				-2.07649427e-20,
				1,
				-6.81021482e-20,
				-0.526680827,
				4.69546296e-20,
				0.850063145
			),
			250
		)
		local soothsayer = workspace.NPCs:FindFirstChild("Soothsayer")
		if not soothsayer then
			repeat
				soothsayer = workspace.NPCs:FindFirstChild("Soothsayer")
				scheduler.wait()
			until soothsayer
		end
		repeat
			pcall(function()
				dependencies.activatePrompt(soothsayer:FindFirstChildOfClass("ProximityPrompt"))
			end)
			scheduler.wait(0.5)
		until player.instance.PlayerGui.DialogueGui.Enabled
		scheduler.wait(1)
		route:sendDialogue_choice("[Share your Knowledge]")
		scheduler.wait(0.5)
		route:sendDialogue_choice(
			tonumber(player.instance.PlayerGui.CurrencyGui.CurrencyFrame.ShrinePoints.Amount.Text)
		)
		scheduler.wait(0.5)
		route:sendDialogue_exit()
		scheduler.wait(0.5)
	end
	if not hasNotes() then
		return
	end
	if persistentData:get("use_guild") then
		route:placeGuildDoor()
		local guild = player.instance
			:GetAttribute("Guild")
			:lower()
			:gsub("%s*%[.-%]%s*", " ")
			:gsub("^%d+", "")
			:gsub("z%w+divider", "")
			:gsub("[^%a%d]", "")
		local banker, treasurer
		for _, npc in workspace.NPCs:GetChildren() do
			if not npc:IsA("Model") or not npc:GetAttribute("Guild") or not npc:GetAttribute("Guild"):match(guild) then
				continue
			end
			if npc.Name:match("Banker") then
				banker = npc
			elseif npc.Name:match("Treasurer") then
				treasurer = npc
			end
			if banker and treasurer then
				break
			end
		end
		if banker and not persistentData:get("max_notes", false) then
			route:tempTween(banker.HumanoidRootPart.CFrame * CFrame.new(5, 0, 0), 170)
			dependencies.route:openBankAndDeposit()
			scheduler.wait(3.5)
			if hasNotes() then
				persistentData:set("max_notes", true)
			end
		end
		if hasNotes() then
			route:tempTween(treasurer.HumanoidRootPart.CFrame * CFrame.new(5, 0, 0), 170)
			repeat
				pcall(function()
					dependencies.activatePrompt(treasurer:FindFirstChildOfClass("ProximityPrompt"))
				end)
				scheduler.wait(0.5)
			until player.instance.PlayerGui.DialogueGui.Enabled
			route:sendDialogue_choice("I'd like to add money to the treasury. [Add to Treasury]")
			scheduler.wait(0.5)
			route:sendDialogue_choice(20000)
			scheduler.wait(0.5)
			route:sendDialogue_exit()
		end
	else
		if not persistentData:get("max_notes", false) then
			route:player_safe_tween(
				CFrame.new(
					1563.5769,
					164.524414,
					-4312.33643,
					-0.104543328,
					0,
					-0.994520426,
					0,
					1,
					0,
					0.994520426,
					0,
					-0.104543328
				) * CFrame.new(0, -5, 0),
				170,
				dependencies.random(10000, 30000)
			)
			local banker
			repeat
				for _, npc in workspace.NPCs:GetChildren() do
					if not npc.Name:match("Banker") then
						continue
					end
					banker = npc
				end
				scheduler.wait()
			until banker
			dependencies.route:openBankAndDeposit()
			scheduler.wait(3.5)
			if hasNotes() then
				persistentData:set("max_notes", true)
			end
		end
		if persistentData:get("max_notes", false) then
			route:stop()
		end
	end
end

local function stateHandlers(dependencies)
	local player = dependencies.localPlayer
	local workspace = dependencies.workspace
	local scheduler = dependencies.scheduler
	local handlers = {}
	function handlers.onenter_check_area(machine)
		pcall(function()
			if
				player.instance:GetAttribute("CurrentArea")
				and player.instance:GetAttribute("CurrentArea"):match("Fragments of Self")
			then
				machine:fragments()
			end
		end)
		pcall(function()
			if
				workspace:FindFirstChild("CharacterCreator")
				and player.character.Parent == workspace.CharacterCreator
			then
				machine:cc()
				scheduler.wait()
			end
		end)
		pcall(function()
			if
				player.instance:GetAttribute("CurrentArea")
				and player.instance:GetAttribute("CurrentArea"):match("Trial of One")
			then
				machine:to1()
			end
		end)
		if
			player.instance:GetAttribute("CurrentArea")
			and player.instance:GetAttribute("CurrentArea"):match("The Depths")
		then
			machine:depths()
			return
		end
		if dependencies.inOverworld then
			if
				player.instance:GetAttribute("CurrentArea") and player.instance:GetAttribute("CurrentArea"):find("Base")
			then
				dependencies.requireModule("af24514f13d3311668698b6f7")()
				repeat
					scheduler.wait()
				until player.instance.PlayerGui:FindFirstChild("SpawnPrompt")
				player.instance.PlayerGui.SpawnPrompt.Choice:FireServer("Inn")
				repeat
					scheduler.wait()
				until player.character
			end
			machine:overworld()
		end
	end
	function handlers.onenter_create_character(machine)
		dependencies.farm:create_character()
		machine:continuation()
	end
	function handlers.onenter_suicide()
		dependencies.requireModule("af24514f13d3311668698b6f7")()
		repeat
			scheduler.wait()
		until player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
		player.instance.PlayerGui.ChoicePrompt.Choice:FireServer("Death")
	end
	function handlers.onenter_die()
		dependencies.serverUtility:obliteration(player.instance:GetAttribute("DataSlot"))
	end
	function handlers.onenter_overworld()
		dependencies.route:overworld()
		dependencies.serverUtility:obliteration(player.instance:GetAttribute("DataSlot"))
	end
	return handlers
end

local function handleFragments(dependencies, machine)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local workspace = dependencies.workspace
	local route = dependencies.route
	local function finishCycle()
		local target = (workspace.NPCs.Self:GetPivot() - dependencies.Vector3.new(0, 15.7, 0))
			* dependencies.CFrame.Angles(math.pi, math.pi / 2, math.pi)
		if route:playerCheck(200, target.Position) then
			route:serverHop()
			while scheduler.wait() do
			end
		end
		player.root_part.CFrame = target
		local slot = player.instance:GetAttribute("DataSlot") or "A"
		dependencies.queueSlotWipe(string.format("%s", slot))
		local scoreRemote = dependencies.services.ReplicatedStorage:WaitForChild("Requests"):WaitForChild("GetScore")
		scoreRemote.OnClientEvent:Connect(function()
			scoreRemote:FireServer()
		end)
		while scheduler.wait() do
			player.root_part.CFrame = target
			if route:playerCheck(200, target.Position) then
				route:serverHop()
				while scheduler.wait() do
				end
			end
			dependencies.activatePrompt(
				workspace:WaitForChild("NPCs"):WaitForChild("Self"):WaitForChild("InteractPrompt")
			)
			dependencies.game
				:GetService("ReplicatedStorage")
				:WaitForChild("Requests")
				:WaitForChild("SendDialogue")
				:FireServer({ choice = "[The End]" })
		end
	end
	dependencies.scheduler.delay(40, function()
		machine:serverHop()
	end)
	local function retry()
		if not workspace.NPCs:FindFirstChild("Self") then
			dependencies.requireModule("af24514f13d3311668698b6f7")()
			repeat
				scheduler.wait()
			until player.character and workspace.NPCs:FindFirstChild("Self")
		end
		xpcall(finishCycle, function()
			scheduler.wait(0.1)
			retry()
		end)
	end
	retry()
end

local definitions = runtime.definitions
local createNavigation = navigation
local createBanking = banking
local createHandlers = stateHandlers
return function(dependencies)
	local context = setmetatable({}, { __index = dependencies })
	local class = dependencies.requireModule("a4bfa76c3d9160486756af2c5")
	local definition = definitions.MinistryNotes
	local route = createNavigation(context)
	for name, method in createBanking(context) do
		route[name] = method
	end
	context.route = route
	function route:placeGuildDoor()
		placeGuildDoor(self, context)
	end
	function route:overworld()
		overworld(self, context)
	end
	local callbacks = createHandlers(context)
	function callbacks.onenter_handle_fragments(machine)
		handleFragments(context, machine)
	end
	local events = {}
	for index, event in definition.events do
		events[index] = table.clone(event)
	end
	local machine =
		dependencies.StateMachine.create({ initial = definition.initial, events = events, callbacks = callbacks })
	context.farm = class:construct({
		persistent_data_store = definition.id .. "_store",
		persistent_data_flag = definition.id,
		id = definition.id,
		state_machine = machine,
		features = table.clone(definition.features),
		not_allowed = function()
			return false
		end,
		character_creator_handler_used = true,
		character_creator_handler_opts = { gamemode = "Pathfinder", origin = "Etris" },
	})
	return context.farm
end
