local runtime = require("./shared/Runtime")

local function routeHelpers(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local Vector3 = dependencies.Vector3
	local route = {}

	function route.player_near()
		for _, other in dependencies.services.Players:GetPlayers() do
			if other == player.instance or not other.Character then
				continue
			end
			if not other.Character:FindFirstChild("HumanoidRootPart") then
				continue
			end
			if (player.root_part.Position - other.Character:GetPivot().Position).Magnitude <= 1000 then
				return true
			end
		end
		return false
	end

	function route.players_near(position, radius)
		radius = radius or 1000
		position = position or player.root_part.Position
		for _, other in dependencies.services.Players:GetPlayers() do
			if not other.Character or not other.Character:FindFirstChild("HumanoidRootPart") then
				continue
			end
			if other == player.instance then
				continue
			end
			local _ = other.Character.HumanoidRootPart
			if (position - other.Character:GetPivot().Position).Magnitude <= radius then
				return true
			end
		end
		return false
	end

	function route.server_hop()
		local slot = player.instance:GetAttribute("DataSlot")
		dependencies.serverUtility:hop(slot, true, true)
	end

	function route.temp_tween(target, speed)
		dependencies.Tween.new(target, true, speed).wait()
	end

	function route.m1_hold(enabled)
		dependencies.state.attacking = not not enabled
	end

	function route.ready_weapon()
		player.character:FindFirstChild("CharacterHandler").Requests.DrawWeapon:FireServer(true)
	end

	function route:player_safe_tween(target, speed)
		if self.player_near() then
			self.server_hop()
			while scheduler.wait() do
			end
		end
		local height = dependencies.random(8000, 10000)
		player.root_part.CFrame = player.root_part.CFrame + Vector3.new(0, player.root_part.CFrame.Y + height, 0)
		self.temp_tween(target + Vector3.new(0, target.Y + height, 0), speed)
		if self.players_near(Vector3.new(target.X, target.Y, target.Z), 200) then
			self.server_hop()
			while scheduler.wait() do
			end
		end
		player.root_part.CFrame = target
		scheduler.wait(1)
	end

	return route
end

local function grabChests(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local collection = dependencies.services.CollectionService

	return function(route)
		local lootTime = 0
		local openedAny = false
		for _, chest in pairs(dependencies.workspace.Thrown:GetChildren()) do
			if not chest:FindFirstChild("Lid") or collection:HasTag(chest, "looted") then
				continue
			end
			route.temp_tween(chest.Lid.CFrame, 170)
			local openingTime = 0
			repeat
				scheduler.wait(1)
				pcall(function()
					dependencies.activatePrompt(chest:FindFirstChildWhichIsA("ProximityPrompt"))
				end)
				pcall(function()
					route.temp_tween(chest.Lid.CFrame, 170)
				end)
				openingTime += 1
			until player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
				or not dependencies.automation:has_any()
				or openingTime >= 3
			if player.instance.PlayerGui:FindFirstChild("ChoicePrompt") then
				openedAny = true
			end
			repeat
				scheduler.wait(1)
				lootTime += 1
			until not player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
				or not dependencies.automation:has_any()
				or lootTime >= 3
			if player.instance.PlayerGui:FindFirstChild("ChoicePrompt") then
				openedAny = true
				pcall(function()
					player.instance.PlayerGui:FindFirstChild("ChoicePrompt"):FindFirstChild("Choice"):FireServer("EXIT")
				end)
			end
			collection:AddTag(chest, "looted")
		end
		return openedAny
	end
end

local function refill(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler

	local function hasEnoughWater()
		local water = player.character:FindFirstChild("Water")
		return water.Value >= water.MaxValue * 0.5
	end

	local function findIngredient(pattern)
		local found
		for _, ingredient in dependencies.workspace.Ingredients:GetChildren() do
			if ingredient.Name:match(pattern) then
				if found == nil then
					found = ingredient
				elseif found then
					local closestDistance = (player.root_part.Position - found.Position).Magnitude
					local distance = (player.root_part.Position - ingredient.Position).Magnitude
					if distance < closestDistance then
						found = ingredient
					end
				end
			end
		end
		return found
	end

	local function collectIngredient(route, ingredient)
		route:player_safe_tween(ingredient.CFrame, 200)
		local position = ingredient.CFrame
		repeat
			dependencies.Tween.new(position, true).wait()
			pcall(function()
				dependencies.activatePrompt(ingredient:FindFirstChildOfClass("ProximityPrompt"))
			end)
			scheduler.wait()
		until ingredient.Parent == nil
	end

	local function eatFood(name)
		local item = player.instance.Backpack:FindFirstChild(name)
		if not item then
			return
		end
		player.character.Humanoid:EquipTool(item)
		item:Activate()
		scheduler.wait(0.5)
		player.character.Humanoid:UnequipTools()
	end

	return function(route)
		local startedAt = dependencies.clock()
		if
			player.character:GetAttribute("ssv_Passives")
			and player.character:GetAttribute("ssv_Passives"):find("Carnivore")
		then
			return
		end
		if not hasEnoughWater() then
			while not hasEnoughWater() and dependencies.clock() - startedAt <= 45 do
				local ingredient = findIngredient("Dentifilo") or findIngredient("Calabash")
				if not ingredient then
					return
				end
				collectIngredient(route, ingredient)
				eatFood(ingredient.Name)
				scheduler.wait()
			end
		end
	end
end

local function createInstance(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local workspace = dependencies.workspace
	local CFrame = dependencies.CFrame

	local function keyNeedsCharging(handle)
		return handle.Color.R < 0.99 or handle.Color.G < 0.99 or handle.Color.B < 0.99
	end

	local function hopAfterTimeout()
		local slot = player.instance:GetAttribute("DataSlot")
		return dependencies.serverUtility:hop(slot, true)
	end

	return function(route)
		local backpack = player.instance:FindFirstChild("Backpack")
		if not backpack then
			return
		end
		local key = backpack:WaitForChild("Manor Key", 10) or player.character:WaitForChild("Manor Key", 10)
		if not key then
			return dependencies.logger:notify_sound("need manor key")
		end
		key.Parent = player.character
		local handle = key:WaitForChild("Handle", 10)
		if not handle then
			return player.instance:Kick("failsafe [1]")
		end
		if keyNeedsCharging(handle) then
			local startedAt = dependencies.clock()
			local color = handle.Color
			repeat
				scheduler.wait()
			until handle.Color ~= color or dependencies.clock() - startedAt > 10
			if keyNeedsCharging(handle) then
				return route.server_hop()
			end
		end
		route:player_safe_tween(CFrame.new(1460, 74, 3069), 200)
		local encounterStarted = false
		scheduler.delay(20, function()
			if not encounterStarted then
				return hopAfterTimeout()
			end
		end)
		workspace.Live.ChildAdded:Connect(function(enemy)
			if not (enemy.Name:find("brainsucker") or enemy.Name:find("dukecultist")) then
				return
			end
			if (enemy:GetPivot().Position - player.root_part.Position).Magnitude > 400 then
				return
			end
			encounterStarted = true
		end)
		while scheduler.wait() and not encounterStarted do
			dependencies.setHiddenProperty(player.humanoid, "MoveDirectionInternal", dependencies.Vector3.one)
			dependencies.activatePrompt(
				workspace
					:WaitForChild("Doors")
					:WaitForChild("ErisiaDungeonGate")
					:WaitForChild("Main")
					:WaitForChild("InteractPrompt")
			)
			scheduler.wait()
		end
		dependencies.services.RunService.Heartbeat:Connect(function()
			dependencies.features.m1_hold.held = dependencies.state.attacking
		end)
		route:ready_weapon()
		route:m1_hold(true)
		local cleared = false
		while scheduler.wait() and not cleared do
			cleared = true
			for _, enemy in workspace.Live:GetChildren() do
				if not (enemy.Name:find("brainsucker") or enemy.Name:find("dukecultist")) then
					continue
				end
				if (enemy:GetPivot().Position - player.root_part.Position).Magnitude > 900 then
					continue
				end
				local humanoid = enemy:FindFirstChildOfClass("Humanoid")
				while humanoid and humanoid.Health > 0 and enemy:FindFirstChild("HumanoidRootPart") do
					if route.player_near() then
						route.server_hop()
						while scheduler.wait() do
						end
					end
					if enemy:FindFirstChild("HumanoidRootPart") then
						dependencies.features.m1_hold.held = true
						dependencies.Tween.new(enemy.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3), true, 250).wait()
					end
					scheduler.wait()
				end
				cleared = false
			end
		end
		route:m1_hold(false)
		scheduler.delay(30, hopAfterTimeout)
		route:player_safe_tween(CFrame.new(1470, 84, 3586), 200)
		for _ = 1, 300 do
			if route.player_near() then
				route.server_hop()
				while scheduler.wait() do
				end
			end
			dependencies.Tween.new(CFrame.new(1470, 84, 3586), true, 250).wait()
			dependencies.activatePrompt(workspace.ErisiaElevator.Switch.InteractPrompt)
			scheduler.wait(0.1)
		end
		return true
	end
end

local function killDuke(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local workspace = dependencies.workspace
	local persistent = dependencies.persistentData
	local CFrame = dependencies.CFrame
	local Tween = dependencies.Tween
	local general = dependencies.general

	local function leaveDungeon()
		repeat
			scheduler.wait()
			Tween.new(CFrame.new(2495, 139, 1926), true, 160).wait()
		until not dependencies.effectReplicator:FindEffect("Danger")
		dependencies.requireModule("af24514f13d3311668698b6f7")()
	end

	return function(route)
		dependencies.services.RunService.Heartbeat:Connect(function()
			dependencies.features.m1_hold.held = dependencies.state.attacking
		end)
		route:ready_weapon()
		route:m1_hold(true)
		local clientEffect
		repeat
			clientEffect = dependencies.services.ReplicatedStorage:FindFirstChild("ClientEffect", true)
			if not clientEffect then
				scheduler.wait()
			end
		until clientEffect
		local dodging = false
		clientEffect.OnClientEvent:Connect(function(effect)
			if effect == "GolemLaserFire" then
				dodging = true
				scheduler.delay(0.4, function()
					dodging = false
				end)
			end
		end)
		local cleared = false
		while scheduler.wait() and not cleared do
			cleared = true
			for _, enemy in workspace.Live:GetChildren() do
				if not persistent:get("auto_duke") then
					break
				end
				if not (enemy.Name:find("prime_golem") or enemy.Name:find("dukecultist")) then
					continue
				end
				if
					(enemy:GetPivot().Position - player.root_part.Position).Magnitude > 900
					or enemy:GetPivot().Z < 2000
				then
					continue
				end
				local humanoid = enemy:FindFirstChildOfClass("Humanoid")
				while humanoid and humanoid.Health > 0 do
					if dependencies.game:GetService("UserInputService"):IsKeyDown(dependencies.Enum.KeyCode.U) then
						break
					end
					route:m1_hold(true)
					if not enemy:FindFirstChild("HumanoidRootPart") then
						break
					end
					if not dodging then
						local position = enemy.HumanoidRootPart.CFrame
						local offset = if enemy.Name:find("prime_golem")
							then CFrame.new(0, 5, 0.35)
							else CFrame.new(0, 2, 3)
						Tween.new(position * offset, true, 250).wait()
					else
						Tween.new(enemy.HumanoidRootPart.CFrame * CFrame.new(0, 100, 10), true, 250).wait()
					end
					scheduler.wait()
				end
				cleared = false
			end
			if not persistent:get("auto_duke") then
				break
			end
		end
		if not persistent:get("auto_duke") then
			return
		end
		route:m1_hold(false)
		local dialogue =
			dependencies.game:GetService("ReplicatedStorage"):WaitForChild("Requests"):WaitForChild("SendDialogue")
		local inDialogue = false
		local dialogueCount = 0
		dialogue.OnClientEvent:Connect(function(message)
			inDialogue = not message.exit
			dialogueCount += 1
		end)
		if not dependencies.shared.a then
			repeat
				dependencies.createDialogueInput().held(false)
				scheduler.wait()
				Tween.new(
					workspace.Live:WaitForChild(".theduke11"):WaitForChild("HumanoidRootPart").CFrame
						* CFrame.new(0, 0, 3),
					true,
					250
				).wait()
				dependencies.activatePrompt(workspace.Live[".theduke11"]:WaitForChild("InteractPrompt"))
				dependencies.createDialogueInput().held(true)
			until inDialogue
		end
		dependencies.shared.a = true
		while inDialogue do
			dependencies.createDialogueInput().held(false)
			scheduler.wait()
			dependencies.createDialogueInput().held(true)
			scheduler.wait()
		end
		repeat
			scheduler.wait()
		until workspace.Live[".theduke11"]:FindFirstChild("Target")
			and workspace.Live[".theduke11"]:FindFirstChild("Target").Value
		route:ready_weapon()
		scheduler.delay(5, function()
			workspace.Live:FindFirstChild(".theduke11").Humanoid.AnimationPlayed:Connect(function(track)
				if
					track.Animation.AnimationId:find("8275408994")
					or track.Animation.AnimationId:find("8290899374")
					or track.Animation.AnimationId:find("8294560344")
				then
					dodging = true
					scheduler.delay(if track.Animation.AnimationId:find("8294560344") then 7.5 else 2.5, function()
						dodging = false
					end)
				end
			end)
		end)
		local voidMobs = persistent:get("auto_duke_voids", false)
		dependencies.toggles.void_mobs:SetValue(voidMobs)
		local duke = workspace.Live[".theduke11"]
		while workspace.Live:FindFirstChild(".theduke11") do
			scheduler.wait()
			route:m1_hold(not general:playing_ap_anims(workspace.Live[".theduke11"]))
			if not persistent:get("auto_duke") then
				break
			end
			if
				not duke:FindFirstChild("HumanoidRootPart")
				or not duke:FindFirstChild("Humanoid")
				or not duke.Parent
				or duke.Humanoid.Health <= 0
			then
				break
			end
			if
				voidMobs
				and not dodging
				and not general:playing_ap_anims(workspace.Live[".theduke11"])
				and dependencies.game
					:GetService("Players").LocalPlayer.Backpack
					:FindFirstChild("Mantra:ChokeIce{{Frost Grab}}")
			then
				player.character.CharacterHandler.Requests.ActivateMantra:FireServer(
					dependencies.game
						:GetService("Players").LocalPlayer.Backpack
						:FindFirstChild("Mantra:ChokeIce{{Frost Grab}}")
				)
			end
			if workspace.Live[".theduke11"].HumanoidRootPart.CFrame.Y <= -1000 then
				continue
			end
			local x, y, z = select(1, workspace.Live[".theduke11"].HumanoidRootPart.CFrame:GetComponents())
			local offsetX = math.sin(dependencies.clock() * 2) * 30
			local offsetZ = math.cos(dependencies.clock() * 2) * 30
			if general:playing_ap_anims(workspace.Live[".theduke11"], { "rbxassetid://8085349676" }) or dodging then
				dependencies.keyHandler:get_key("CriticalClick"):FireServer(
					{ S = false, NOAERIALS = false, Space = false, Right = false, W = false, Left = true },
					false
				)
				Tween.new(
					CFrame.new(
						x + offsetX,
						if y < 70 then dependencies.random(175, 250) else dependencies.random(0, 10),
						z + offsetZ
					),
					true,
					250
				).wait()
			elseif general:playing_ap_anims(workspace.Live[".theduke11"]) then
				Tween.new(
					CFrame.new(
						x + offsetX,
						if y < 70 then dependencies.random(175, 250) else dependencies.random(0, 10),
						z + offsetZ
					),
					true,
					250
				).wait()
			else
				Tween.new(
					workspace.Live[".theduke11"].HumanoidRootPart.CFrame
						* CFrame.new(0, -6, 0)
						* CFrame.Angles(math.pi / 2, 0, 0),
					true,
					250
				).wait()
			end
		end
		dependencies.print("done")
		route:m1_hold(false)
		scheduler.delay(300, leaveDungeon)
		while true do
			local success, opened = pcall(function()
				return route:grab_chests()
			end)
			if success and opened then
				break
			end
			scheduler.wait(1)
		end
		leaveDungeon()
	end
end

local function stateHandlers(dependencies)
	local route = dependencies.route
	local locations = dependencies.locations
	local player = dependencies.localPlayer
	local handlers = {}

	function handlers.check(machine)
		if locations.refillBeforeEntry then
			machine:refill()
			machine:initiate()
			return
		elseif locations.prepareRealm then
			dependencies.requireModule("af36b055d1cb24b5da2bd1fc5")()
			return
		end
		pcall(function()
			if player.instance:GetAttribute("Dungeon"):match("Duke") then
				machine:kill()
			end
		end)
		if locations.inDepths then
			dependencies.automation:set("auto_duke", not dependencies.persistentData:get("auto_duke", false))
			dependencies.environment.dont_auto_hop_pls = true
			player.instance:Kick("Somehow ended up in depths.")
		end
	end

	function handlers.refill(machine)
		route:refill()
		machine:initiate()
	end

	function handlers.initiate()
		route:create_instance()
	end

	function handlers.kill()
		route:kill_duke()
	end

	function handlers.notAllowed()
		return false
	end

	return handlers
end

local definitions = runtime.definitions
local createHelpers = routeHelpers
local createGrabChests = grabChests
local createRefill = refill
local createEntry = createInstance
local createFight = killDuke
local createHandlers = stateHandlers
return function(dependencies)
	if not dependencies.beta then
		return {
			run = function()
				dependencies.localPlayer.instance:Kick("Attempted to start a beta-only automation whilst not on beta.")
				dependencies.persistentData:wipe()
			end,
		}
	end
	local class = dependencies.requireModule("a4bfa76c3d9160486756af2c5")
	local context = setmetatable({ state = { attacking = false } }, { __index = dependencies })
	local route = createHelpers(context)
	context.route = route
	route.grab_chests = createGrabChests(context)
	route.refill = createRefill(context)
	route.create_instance = createEntry(context)
	route.kill_duke = createFight(context)
	local handlers = createHandlers(context)
	local construct = class.construct
	local definition = definitions.Duke
	local events = {}
	for index, event in definition.events do
		events[index] = table.clone(event)
	end
	local farm = construct(class, {
		persistent_data_store = definition.id .. "_store",
		persistent_data_flag = definition.id,
		id = definition.id,
		state_machine = dependencies.StateMachine.create({
			initial = definition.initial,
			events = events,
			callbacks = {
				onenter_check_area = handlers.check,
				onenter_refill = handlers.refill,
				onenter_initiate = handlers.initiate,
				onenter_kill = handlers.kill,
			},
		}),
		features = table.clone(definition.features),
		not_allowed = handlers.notAllowed,
		character_creator_handler_used = false,
		character_creator_handler_opts = {},
	})
	return farm
end
