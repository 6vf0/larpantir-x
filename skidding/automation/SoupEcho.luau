local runtime = require("./shared/Runtime")

local echoCycle = require("./shared/EchoCycle")

local function navigation(dependencies)
	local player = dependencies.localPlayer
	local route = {}

	function route.playerCheck(radius, position)
		for _, other in dependencies.services.Players:GetPlayers() do
			if
				not other.Character
				or not other.Character:FindFirstChild("HumanoidRootPart")
				or other == player.instance
			then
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

	function route.serverHop(server)
		dependencies.serverUtility:hop(player.instance:GetAttribute("DataSlot"), true, false, server)
	end

	function route.tempTween(target, speed)
		dependencies.Tween.new(target, true, speed).wait()
	end

	function route:player_safe_tween(target, speed)
		if self.playerCheck(300) then
			self.serverHop()
			while dependencies.scheduler.wait() do
			end
		end
		player.root_part.CFrame = dependencies.CFrame.new(player.root_part.CFrame.X, 0, player.root_part.CFrame.Z)
		self.tempTween(dependencies.CFrame.new(target.X, 0, target.Z), speed)
		if self.playerCheck(300, target.Position) then
			self.serverHop()
			while dependencies.scheduler.wait() do
			end
		end
		player.root_part.CFrame = target
	end

	return route
end

local function stateHandlers(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local route = dependencies.route
	local workspace = dependencies.workspace
	local handlers = {}

	function handlers.onenter_check_area(machine)
		local inCreator = workspace:FindFirstChild("CharacterCreator")
			and player.character.Parent == workspace.CharacterCreator
		scheduler.delay(60, function()
			route.serverHop()
		end)
		if inCreator then
			machine:cc()
			repeat
				scheduler.wait()
			until not workspace:FindFirstChild("CharacterCreator")
				or player.character.Parent ~= workspace.CharacterCreator
			return
		end
		if dependencies.inDepths then
			machine:die()
			return
		end
		if dependencies.inOverworld then
			if
				player.instance:GetAttribute("CurrentArea")
				and player.instance:GetAttribute("CurrentArea"):find("Base")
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
			machine:soup()
			return
		end
		repeat
			scheduler.wait()
		until player.instance:GetAttribute("CurrentArea")
		if player.instance:GetAttribute("CurrentArea"):match("Fragments of Self") then
			machine:fragments()
		end
	end

	function handlers.onenter_create_character(machine)
		dependencies.farm:create_character()
		machine:continuation()
	end

	function handlers.onenter_die()
		dependencies.serverUtility:obliteration(player.instance:GetAttribute("DataSlot"))
	end

	function handlers.onenter_craft_soup(machine)
		local function countIngredients()
			local gobletto = player.instance.Backpack:FindFirstChild("Gobletto") ~= nil
			local dentifilo = player.instance.Backpack:FindFirstChild("Dentifilo") ~= nil
			local browncap = player.instance.Backpack:FindFirstChild("Browncap") ~= nil
			return (if gobletto then 1 else 0) + (if dentifilo then 1 else 0) + (if browncap then 1 else 0)
		end
		local count = countIngredients()
		while count < 2 do
			route:craft_soup()
			count = countIngredients()
			scheduler.wait()
		end
		machine:die()
	end

	return handlers
end

local function gatherIngredients(dependencies, route)
	local localPlayer = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local function countIngredients()
		local gobletto = localPlayer.instance.Backpack:FindFirstChild("Gobletto") ~= nil
		local dentifilo = localPlayer.instance.Backpack:FindFirstChild("Dentifilo") ~= nil
		local browncap = localPlayer.instance.Backpack:FindFirstChild("Browncap") ~= nil
		return (if gobletto then 1 else 0) + (if dentifilo then 1 else 0) + (if browncap then 1 else 0)
	end
	local finished = false
	local function hasEnough()
		if localPlayer.instance:FindFirstChild("Backpack"):FindFirstChild("Mushroom Soup") then
			return true
		end
		return countIngredients() >= 2
	end
	scheduler.spawn(function()
		scheduler.wait(45)
		while not finished and not hasEnough() do
			scheduler.wait(1)
		end
		if not finished then
			dependencies.serverUtility:obliteration(localPlayer.instance:GetAttribute("DataSlot"))
		end
	end)
	local collected = 0
	local function pickup(ingredient)
		route:player_safe_tween(ingredient.CFrame, if collected == 0 then 250 else 280)
		collected += 1
		repeat
			dependencies.Tween.new(ingredient.CFrame, true).wait()
			pcall(function()
				dependencies.activatePrompt(ingredient:FindFirstChildOfClass("ProximityPrompt"))
			end)
			scheduler.wait()
		until ingredient.Parent == nil
	end
	local function findIngredient(name)
		local nearest
		for _, ingredient in dependencies.workspace:FindFirstChild("Ingredients"):GetChildren() do
			if ingredient.Name:match(name) then
				if nearest == nil then
					nearest = ingredient
				elseif nearest then
					local previousDistance = (localPlayer.root_part.Position - nearest.Position).Magnitude
					local distance = (localPlayer.root_part.Position - ingredient.Position).Magnitude
					if distance <= 1000 and distance < previousDistance then
						nearest = ingredient
					end
				end
			end
		end
		return nearest
	end
	local function ingredientPosition(name)
		local ingredient = findIngredient(name)
		return if ingredient then ingredient.Position else nil
	end
	local function routeDistance(first, second)
		local firstPosition = ingredientPosition(first)
		local secondPosition = ingredientPosition(second)
		if not firstPosition or not secondPosition then
			return math.huge
		end
		return (localPlayer.root_part.Position - firstPosition).Magnitude + (firstPosition - secondPosition).Magnitude
	end
	local count = countIngredients()
	if not localPlayer.instance.Backpack:FindFirstChild("Mushroom Soup", true) and count < 2 then
		local pair
		local bestDistance
		local function considerPair(first, second)
			local ownsFirst = localPlayer.instance.Backpack:FindFirstChild(first) ~= nil
			local ownsSecond = localPlayer.instance.Backpack:FindFirstChild(second) ~= nil
			if ownsFirst and ownsSecond then
				return
			end
			local distance = routeDistance(first, second)
			if distance == math.huge then
				return
			end
			if not bestDistance or distance < bestDistance then
				bestDistance = distance
				pair = { first, second }
			end
		end
		repeat
			scheduler.wait()
			considerPair("Dentifilo", "Gobletto")
			considerPair("Browncap", "Gobletto")
			considerPair("Browncap", "Dentifilo")
		until pair and #pair == 2
		while count < 2 do
			if not localPlayer.instance.Backpack:FindFirstChild(pair[1]) then
				local ingredient = findIngredient(pair[1])
				if ingredient then
					pickup(ingredient)
				end
			end
			count = countIngredients()
			if count >= 2 then
				break
			end
			if not localPlayer.instance.Backpack:FindFirstChild(pair[2]) then
				local ingredient = findIngredient(pair[2])
				if ingredient then
					pickup(ingredient)
				end
			end
			count = countIngredients()
			if count >= 2 then
				break
			end
			scheduler.wait(0.1)
		end
	end
	finished = true
end

local function findCampfire(dependencies, position)
	local nearest
	for _, object in dependencies.workspace.Thrown:GetChildren() do
		if not object.Name:match("Campfire") or not object:IsA("Model") then
			continue
		end
		local part = object:FindFirstChildOfClass("Part")
		if nearest == nil then
			nearest = part
		elseif nearest then
			local previousDistance = ((position or dependencies.localPlayer.root_part.Position) - nearest.Position).Magnitude
			local distance = ((position or dependencies.localPlayer.root_part.Position) - part.Position).Magnitude
			if distance < previousDistance then
				nearest = part
			end
		end
	end
	return nearest
end

local cookSoup
do
	cookSoup = function(dependencies, target)
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local route = dependencies.route
		local campfire = findCampfire(dependencies)
		repeat
			scheduler.wait()
			campfire = findCampfire(dependencies)
		until campfire
		dependencies.print("got campfire")
		local frame = campfire.CFrame
		route:player_safe_tween(frame, 2800)
		scheduler.wait()
		local craft = dependencies.game:GetService("ReplicatedStorage"):WaitForChild("Requests"):WaitForChild("Craft")
		local startedAt = dependencies.clock()
		repeat
			local gobletto = player.instance.Backpack:FindFirstChild("Gobletto") ~= nil
			local dentifilo = player.instance.Backpack:FindFirstChild("Dentifilo") ~= nil
			local browncap = player.instance.Backpack:FindFirstChild("Browncap") ~= nil
			if route.playerCheck(130, target.Position) or route.playerCheck(130, player.root_part.Position) then
				route.serverHop(300)
				while scheduler.wait() do
				end
			end
			scheduler.wait()
			if
				player.instance:FindFirstChild("Backpack")
				and player.instance:FindFirstChild("Backpack"):FindFirstChild("Mushroom Soup", true)
			then
				break
			end
			dependencies.Tween.new(frame, true, 2000).wait()
			scheduler.spawn(pcall, function()
				craft:InvokeServer({ Gobletto = gobletto, Dentifilo = dentifilo, Browncap = browncap })
			end)
			scheduler.wait()
		until dependencies.clock() - startedAt > 10
			or (
				player.instance:FindFirstChild("Backpack")
				and player.instance:FindFirstChild("Backpack"):FindFirstChild("Mushroom Soup", true)
			)
	end
end

local handleFragments
do
	local reportCycle = echoCycle.reportCycle
	handleFragments = function(dependencies)
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local workspace = dependencies.workspace
		local route = dependencies.route
		local persistentData = dependencies.persistentData

		local function finishCycle()
			local target = (workspace.NPCs.Self:GetPivot() - dependencies.Vector3.new(0, 15.7, 0))
				* dependencies.CFrame.Angles(-math.pi / 4, 0, 0)
			if
				not player.instance:FindFirstChild("Backpack"):FindFirstChild("Mushroom Soup")
				and (
					player.instance.Backpack:FindFirstChild("Gobletto") ~= nil
					or player.instance.Backpack:FindFirstChild("Dentifilo") ~= nil
					or player.instance.Backpack:FindFirstChild("Browncap") ~= nil
				)
			then
				cookSoup(dependencies, target)
			end
			if route.playerCheck(230, target.Position) or route.playerCheck(230, player.root_part.Position) then
				route.serverHop(300)
				while scheduler.wait() do
				end
			end
			player.root_part.CFrame = target
			local slot = player.instance:GetAttribute("DataSlot") or "A"
			dependencies.queueSlotWipe(string.format("%s", slot))
			local scoreRemote =
				dependencies.services.ReplicatedStorage:WaitForChild("Requests"):WaitForChild("GetScore")
			scoreRemote.OnClientEvent:Connect(function(score)
				local previousWipe = persistentData:get("wiped_at", nil)
				local wipedAt = dependencies.clock()
				persistentData:set(
					"echoes_gained",
					persistentData:get("echoes_gained", 0) + (score and typeof(score) == "table" and score.Echoes or 0)
				)
				persistentData:set("cycle_count", persistentData:get("cycle_count", 0) + 1)
				persistentData:set("wiped_at", wipedAt)
				scheduler.spawn(pcall, function()
					if not previousWipe then
						return
					end
					scheduler.spawn(xpcall, function()
						reportCycle(dependencies, previousWipe, wipedAt, score)
					end, dependencies.warn)
				end)
				scoreRemote:FireServer()
			end)
			pcall(function()
				for _, animation in
					dependencies.game:GetService("ReplicatedStorage").Assets.Anims.Mobs.Monky:GetChildren()
				do
					player.humanoid:LoadAnimation(animation):Play(0, 1, 0)
				end
			end)
			while scheduler.wait() do
				player.root_part.CFrame = target
				if route.playerCheck(100, target.Position) then
					route.serverHop(300)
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

		xpcall(function()
			finishCycle()
		end, function(message)
			if not workspace.NPCs:FindFirstChild("Self") then
				dependencies.requireModule("af24514f13d3311668698b6f7")()
				repeat
					scheduler.wait()
				until player.character
				repeat
					scheduler.wait()
				until workspace.NPCs:FindFirstChild("Self")
			end
			dependencies.warn(message)
			finishCycle()
		end)
	end
end

local runStatistics
do
	local createUI = echoCycle.createStatisticsUI
	local updateStatistics = echoCycle.updateStatistics
	runStatistics = function(dependencies)
		local ui = createUI(dependencies, "Soup Echo Farm")
		updateStatistics(dependencies, ui)
	end
end

local definitions = runtime.definitions
local createNavigation = navigation
local createHandlers = stateHandlers
return function(dependencies)
	local context = setmetatable({}, { __index = dependencies })
	local class = dependencies.requireModule("a4bfa76c3d9160486756af2c5")
	local definition = definitions.SoupEchoes
	local route = createNavigation(context)
	context.route = route
	function route:craft_soup()
		gatherIngredients(context, self)
	end
	local callbacks = createHandlers(context)
	function callbacks.onenter_handle_fragments()
		handleFragments(context)
	end
	local events = {}
	for index, event in definition.events do
		events[index] = table.clone(event)
	end
	local machine = dependencies.StateMachine.create({
		initial = definition.initial,
		events = events,
		callbacks = callbacks,
	})
	context.machine = machine
	context.farm = class:construct({
		persistent_data_store = definition.id .. "_store",
		persistent_data_flag = definition.id,
		id = definition.id,
		rand_attunement = true,
		state_machine = machine,
		features = table.clone(definition.features),
		not_allowed = function()
			return false
		end,
		character_creator_handler_used = true,
		character_creator_handler_opts = {
			origin = dependencies.persistentData:get("soup_echo_farm_origin", "Etris"),
			modifiers = { "All" },
			attributes = "Random",
		},
		on_run = function()
			runStatistics(context)
		end,
	})
	return context.farm
end
