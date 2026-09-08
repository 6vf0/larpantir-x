local runtime = require("./shared/Runtime")

local function vitals(dependencies)
	local player = dependencies.localPlayer
	local vitals = {}

	function vitals.isCarnivore()
		local passives = player.character:GetAttribute("ssv_Passives")
		return passives and passives:find("Carnivore")
	end

	function vitals.lowHunger()
		local stomach = player.character:FindFirstChild("Stomach")
		return stomach.Value <= stomach.MaxValue * 0.25
	end

	function vitals.lowThirst()
		local water = player.character:FindFirstChild("Water")
		return water.Value <= water.MaxValue * 0.25
	end

	function vitals.lowBlood()
		local blood = player.character:FindFirstChild("Blood")
		return blood.Value <= blood.MaxValue * 0.25
	end

	function vitals.healthCheck(fraction)
		return player.humanoid and player.humanoid.Health <= player.humanoid.MaxHealth * fraction
	end

	return vitals
end

local function navigation(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local Vector3 = dependencies.Vector3
	local navigation = {}

	function navigation.serverHop()
		local slot = player.instance:GetAttribute("DataSlot")
		dependencies.serverUtility:hop(slot, true, true)
	end

	function navigation.playerCheck(radius, position)
		for _, other in dependencies.services.Players:GetPlayers() do
			if not other.Character or not other.Character:FindFirstChild("HumanoidRootPart") then
				continue
			end
			if other == player.instance then
				continue
			end
			local root = other.Character.HumanoidRootPart
			local origin = position or player.root_part.Position
			if (origin - root.Position).Magnitude <= radius then
				return true
			end
		end
		return false
	end

	function navigation.clampCFrame(target)
		return dependencies.CFrame.new(
			Vector3.new(target.Position.X, dependencies.clamp(target.Position.Y, 0, 1000), target.Position.Z)
		)
	end

	function navigation.tempTween(target, speed)
		dependencies.Tween.new(target, true, speed).wait()
	end

	function navigation:playerSafeTween(target, speed)
		if self.playerCheck(200) then
			self.serverHop()
			while scheduler.wait() do
			end
		end
		local height = dependencies.random(10000, 30000)
		player.root_part.CFrame = player.root_part.CFrame + Vector3.new(0, player.root_part.CFrame.Y + height, 0)
		self.tempTween(target + Vector3.new(0, target.Y + height, 0), speed)
		if self.playerCheck(200, Vector3.new(target.X, target.Y, target.Z)) then
			self.serverHop()
			while scheduler.wait() do
			end
		end
		player.root_part.CFrame = target
		scheduler.wait(0.3)
		if (player.root_part.Position - target.Position).Magnitude > 15 then
			local saved = dependencies.flags.aa_bypass
			dependencies.flags.aa_bypass = false
			player.root_part.CFrame = target
			scheduler.wait(0.3)
			dependencies.flags.aa_bypass = saved
		end
	end

	return navigation
end

local function ore(dependencies)
	local player = dependencies.localPlayer
	local workspace = dependencies.workspace
	local scheduler = dependencies.scheduler
	local ore = {}

	function ore.getClosestOre()
		local closest
		for _, candidate in workspace:GetDescendants() do
			if not candidate or candidate.Parent == nil or not candidate:IsA("MeshPart") then
				continue
			end
			if not candidate.Name:match("MagmaOre") or not candidate:FindFirstChild("InteractPrompt") then
				continue
			end
			if closest == nil then
				closest = candidate
			elseif closest then
				local distance = (player.root_part.Position - closest.Position).Magnitude
				if (player.root_part.Position - candidate.Position).Magnitude < distance then
					closest = candidate
				end
			end
		end
		return closest
	end

	function ore:depositOre()
		local drill = workspace:FindFirstChild("Deepdrill")
		drill = drill and drill:FindFirstChild("DungeonDrill")
		local port = drill and drill:FindFirstChild("FuelPort")
		local hit = port and port:FindFirstChild("Hit")
		self.tempTween(hit.CFrame, 170)
		scheduler.wait(1)
	end

	function ore:mineOre(target)
		if not target or target.Parent == nil or not target:IsA("MeshPart") or not target.Name:match("MagmaOre") then
			return false
		end
		self.tempTween(target.CFrame, 170)
		player.root_part.CFrame = target.CFrame
		xpcall(function()
			for _ = 1, 60 do
				player.root_part.CFrame = target.CFrame
				pcall(function()
					local prompt = target:FindFirstChild("InteractPrompt")
					if target:FindFirstChild("InteractPrompt") then
						dependencies.activatePrompt(prompt)
					end
				end)
				scheduler.wait()
			end
			local startedAt = dependencies.clock()
			repeat
				scheduler.wait()
			until not target:FindFirstChild("InteractPrompt") or dependencies.clock() - startedAt > 5
		end, dependencies.logger.error)
		return true
	end

	return ore
end

local function mobSupport(dependencies)
	local player = dependencies.localPlayer
	local workspace = dependencies.workspace
	local support = {}

	function support.readyWeapon()
		player.character:FindFirstChild("CharacterHandler").Requests.DrawWeapon:FireServer(true)
	end

	function support.autoM1(enabled)
		dependencies.features.m1_hold.held = not not enabled
		dependencies.flags.no_aerials = not not enabled
	end

	function support.foundMobs()
		local found = false
		for _, candidate in pairs(workspace:WaitForChild("Live"):GetChildren()) do
			if candidate:GetAttribute("MOB_rich_name") then
				found = true
			end
		end
		return found
	end

	function support.tempGetClosest()
		local live = workspace:FindFirstChild("Live")
		if not live then
			return nil
		end
		local closestDistance = math.huge
		local closest
		for _, candidate in live:GetChildren() do
			if not candidate:IsA("Model") or candidate == player.character or candidate.Name:sub(1, 1) ~= "." then
				continue
			end
			local root = candidate:FindFirstChild("HumanoidRootPart") or candidate.PrimaryPart
			if not root then
				continue
			end
			local humanoid = candidate:FindFirstChildOfClass("Humanoid")
			if not humanoid or humanoid.Health <= 0 then
				continue
			end
			if candidate:FindFirstChild("Torso") and candidate.Torso:FindFirstChild("RagdollAttach") then
				continue
			end
			local distance = (root.Position - player.root_part.Position).Magnitude
			if distance < closestDistance then
				closestDistance = distance
				closest = candidate
			end
		end
		return closest
	end

	return support
end

local function dungeonPreparation(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local workspace = dependencies.workspace
	local CFrame = dependencies.CFrame
	local preparation = {}

	function preparation:startDungeon()
		if not dependencies.inDungeon then
			return
		end
		repeat
			scheduler.wait()
		until player.character
		if
			not player.instance.Backpack:FindFirstChild("Pickaxe") and not player.character:FindFirstChild("Pickaxe")
		then
			dependencies.logger:notify("[AUTO SARAMED] - Please buy a pickaxe.")
			repeat
				scheduler.wait()
			until player.instance.Backpack:FindFirstChild("Pickaxe") or player.character:FindFirstChild("Pickaxe")
		end
		local drill = workspace:FindFirstChild("Deepdrill")
		local drillDistance = (drill.DungeonDrill.Switch.Case.Position - player.root_part.Position).Magnitude
		local elevatorDistance = (drill.Drillevator.Switch.Case.Position - player.root_part.Position).Magnitude
		if drillDistance < elevatorDistance then
			player.root_part.CFrame = CFrame.new(
				player.root_part.CFrame.X,
				drill.DungeonDrill.Switch.Case.CFrame.Y,
				player.root_part.CFrame.Z
			)
			self.tempTween(drill.DungeonDrill.Switch.Case.CFrame, 170)
			scheduler.wait(1)
			dependencies.activatePrompt(drill.DungeonDrill.Switch.InteractPrompt)
			scheduler.wait(2)
		elseif elevatorDistance < drillDistance then
			player.root_part.CFrame =
				CFrame.new(player.root_part.CFrame.X, drill.Drillevator.Switch.Case.CFrame.Y, player.root_part.CFrame.Z)
			self.tempTween(drill.Drillevator.Switch.Case.CFrame, 170)
			scheduler.wait(1)
			dependencies.activatePrompt(drill.Drillevator.Switch.InteractPrompt)
			scheduler.wait(2)
		end
	end

	function preparation:checkPlayerStatus()
		if not dependencies.inDungeon then
			return
		end
		if self.lowHunger() or self.lowThirst() and not self.isCarnivore() then
			local exit = workspace:FindFirstChild("Deepdrill"):FindFirstChild("DungeonExit")
			self:refillFood()
			if not self.lowHunger() and not self.lowThirst() then
				return
			end
			self.tempTween(exit.CFrame, 170)
			scheduler.wait(3)
			if dependencies.replicateSignal then
				dependencies.replicateSignal(player.instance.Kill)
				scheduler.delay(1, function()
					if player.humanoid.Health <= 1 then
						return
					end
					player.root_part.CFrame *= CFrame.new(0, 9000000000, 0)
				end)
			else
				player.root_part.CFrame *= CFrame.new(0, 9000000000, 0)
			end
		end
	end

	function preparation:resetDungeon()
		if not dependencies.inDungeon or not dependencies.automation:has_any() then
			return
		end
		local drill = workspace:FindFirstChild("Deepdrill")
		drill = drill and drill:FindFirstChild("DungeonDrill")
		local switch = drill and drill:FindFirstChild("Switch")
		local radio = drill and drill:FindFirstChild("Radio")
		local destructibles = workspace:FindFirstChild("Destructibles")
		self.tempTween(switch.Case.CFrame, 170)
		repeat
			scheduler.wait()
			pcall(function()
				dependencies.activatePrompt(radio.InteractPrompt)
			end)
			self.tempTween(switch.Case.CFrame, 170)
		until player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
		player.instance.PlayerGui:FindFirstChild("ChoicePrompt").Choice:FireServer(true)
		repeat
			scheduler.wait()
		until (destructibles.Campfire:FindFirstChildWhichIsA("Part").Position - player.root_part.Position).Magnitude
			<= 150
		if not self.healthCheck(0.5) then
			return
		end
		repeat
			self.tempTween(destructibles.Campfire.Part.CFrame, 170)
			player.root_part.CFrame = destructibles.Campfire.Part.CFrame * CFrame.new(0, 1, 0)
			scheduler.wait(1)
			dependencies.activatePrompt(destructibles.Campfire.InteractPrompt)
			scheduler.wait(1)
		until dependencies.effectReplicator:FindEffect("Resting") or not dependencies.automation:has_any()
		repeat
			scheduler.wait()
		until player.humanoid.Health >= player.humanoid.MaxHealth * 0.5
		local input = dependencies.createRestInput()
		input.setHeld(true)
		scheduler.wait(0.1)
		input.setHeld(false)
		scheduler.wait(1)
		input.destroy()
	end

	return preparation
end

local function entry(dependencies)
	local locations = dependencies.locations
	local scheduler = dependencies.scheduler
	local entry = {}

	function entry:checkArea()
		pcall(function()
			if locations.prepareRealm then
				dependencies.requireModule("a89e0153aa08d915c33a0d52c")()
			end
			if locations.inDepths then
				scheduler.spawn(function()
					dependencies.automation:set(
						"auto_saramed",
						not dependencies.persistentData:get("auto_saramed", false)
					)
				end)
				dependencies.localPlayer.instance:Kick("You somehow got into the Depths while auto saramed is enabled.")
				dependencies.environment.dont_auto_hop_pls = true
			end
		end)
	end

	function entry:pathTosaramed()
		if dependencies.inDungeon or not locations.inOverworld then
			return
		end
		local entrance = dependencies.CFrame.new(
			-2856.81104,
			135.674957,
			3375.38403,
			0.541101158,
			3.91375053e-19,
			-0.840957522,
			-3.07401254e-19,
			1,
			2.67599571e-19,
			0.840957522,
			1.13712971e-19,
			0.541101158
		)
		if self.lowHunger() or self.lowThirst() and not self.isCarnivore() then
			self:refillFood()
		end
		self:playerSafeTween(entrance, 170)
		scheduler.wait(0.5)
		repeat
			scheduler.wait()
		until dependencies.workspace.NPCs:FindFirstChild("Malisae")
		dependencies.activatePrompt(dependencies.workspace.NPCs.Malisae.InteractPrompt)
		scheduler.wait(3)
		dependencies.game
			:GetService("ReplicatedStorage")
			:WaitForChild("Requests")
			:WaitForChild("SendDialogue")
			:FireServer({
				choice = "Enter alone.",
			})
		scheduler.wait(5)
	end

	return entry
end

local function foodInventory(dependencies, stomach, water)
	local player = dependencies.localPlayer
	local inventory = {}

	function inventory.hasEnoughFood()
		return stomach.Value >= stomach.MaxValue * 0.95
	end

	function inventory.hasEnoughWater()
		return water.Value >= water.Value * 0.95
	end

	local function eat(name)
		if
			player.instance.Backpack:FindFirstChild(name) and player.instance.Backpack[name]:FindFirstChild("Quantity")
		then
			local quantity = player.instance.Backpack[name]:FindFirstChild("Quantity").Value
			player.instance.Backpack[name].Parent = player.character
			for _ = 0, quantity do
				pcall(function()
					player.character[name]:Activate()
					dependencies.scheduler.wait(1)
				end)
				if inventory.hasEnoughFood() then
					break
				end
			end
		end
	end

	function inventory.eatFood()
		if not inventory.hasEnoughFood() and not inventory.hasEnoughWater() then
			eat("Pomar")
		end
		if not inventory.hasEnoughFood() and not inventory.hasEnoughWater() then
			eat("Mushroom Soup")
		end
		if not inventory.hasEnoughFood() then
			eat("Bread")
		end
	end

	return inventory
end

local function foodPreparation(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local preparation = {}

	function preparation.collectIngredient(route, ingredient)
		route:playerSafeTween(ingredient.CFrame, 170)
		repeat
			pcall(function()
				player.root_part.CFrame = ingredient.CFrame
			end)
			pcall(function()
				dependencies.activatePrompt(ingredient.InteractPrompt)
			end)
			scheduler.wait()
		until not ingredient:FindFirstChild("InteractPrompt")
	end

	function preparation.craftFood(name)
		if not name:match("Bread") then
			return
		end
		local ingredients = { ["Gathered Wheat"] = player.instance:FindFirstChild("Gathered Wheat", true) ~= nil }
		local craft = dependencies.services.ReplicatedStorage:WaitForChild("Requests"):WaitForChild("Craft")
		local wheat = player.instance.Backpack:FindFirstChild("Gathered Wheat")
		if wheat and wheat:FindFirstChild("Quantity") then
			local _ = wheat:FindFirstChild("Quantity").Value
		end
		repeat
			scheduler.spawn(function()
				pcall(function()
					craft:InvokeServer(ingredients)
				end)
			end)
			scheduler.spawn(function()
				pcall(function()
					player.instance.PlayerGui:FindFirstChild("ChoicePrompt"):FindFirstChild("Choice"):InvokeServer(99)
				end)
			end)
			scheduler.wait(0.5)
		until player.instance.Backpack:FindFirstChild("Bread")
	end

	function preparation.moveToCookingSpot(route)
		local position = dependencies.CFrame.new(
			-2819.03516,
			145.119858,
			3001.22266,
			0.350389659,
			-1.64259885e-19,
			-0.936604023,
			-4.44767584e-20,
			1,
			-1.92017197e-19,
			0.936604023,
			1.08937955e-19,
			0.350389659
		)
		route:playerSafeTween(position, 170)
		scheduler.wait(0.5)
	end

	return preparation
end

local refillFood
do
	local createInventory = foodInventory
	local createPreparation = foodPreparation
	refillFood = function(dependencies)
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local preparation = createPreparation(dependencies)

		return function(route)
			local stomach = player.character:FindFirstChild("Stomach")
			local water = player.character:FindFirstChild("Water")
			local ingredients = dependencies.workspace:FindFirstChild("Ingredients")
			local inventory = createInventory(dependencies, stomach, water)
			inventory.eatFood()
			if dependencies.inDungeon then
				return
			end
			if not inventory.hasEnoughFood() then
				for _, ingredient in ingredients:GetChildren() do
					if
						not ingredient.Name:match("Pomar")
						or not ingredient:FindFirstChild("InteractPrompt")
						or not ingredient:IsA("MeshPart")
					then
						continue
					end
					preparation.collectIngredient(route, ingredient)
					if inventory.hasEnoughFood() then
						break
					end
				end
				inventory.eatFood()
			end
			if not inventory.hasEnoughFood() then
				local gathered = 0
				for _, ingredient in ingredients:GetChildren() do
					if
						not ingredient.Name:match("Wheat")
						or not ingredient:FindFirstChild("InteractPrompt")
						or not ingredient:IsA("MeshPart")
					then
						continue
					end
					preparation.collectIngredient(route, ingredient)
					gathered += 1
					if gathered >= 36 then
						break
					end
				end
				preparation.moveToCookingSpot(route)
				preparation.craftFood("Bread")
				inventory.eatFood()
			end
			if not inventory.hasEnoughWater() then
				local position = dependencies.CFrame.new(
					-2814.17163,
					145.319962,
					3119.74023,
					0.61084187,
					1.76499301e-19,
					-0.791752636,
					-8.8454953e-20,
					1,
					1.54678768e-19,
					0.791752636,
					-2.44498239e-20,
					0.61084187
				)
				route:playerSafeTween(position, 170)
				local input = dependencies.createWaterInput()
				repeat
					input.setHeld(true)
					scheduler.wait(0.1)
					input.setHeld(false)
					scheduler.wait()
				until inventory.hasEnoughWater()
				input.destroy()
			end
		end
	end
end

local function killTarget(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local CFrame = dependencies.CFrame

	return function(route, target)
		if not target or not target:IsA("Model") or target.Name:match(player.instance.Name) then
			return
		end
		route.readyWeapon()
		route.tempTween(target.HumanoidRootPart.CFrame, 170)
		local movement
		local worker = scheduler.spawn(function()
			while scheduler.wait() do
				if target.Parent == nil or not target:FindFirstChild("HumanoidRootPart") then
					break
				end
				local position = route.clampCFrame(target.HumanoidRootPart.CFrame)
					* CFrame.new(0, dependencies.flags.auto_saramed_attach_to_mob_distance, 0)
					* CFrame.Angles(-math.pi / 2, 0, 0)
				if target.Name:lower():find("buncle") or target.Name:lower():find("knight") then
					position = route.clampCFrame(target.HumanoidRootPart.CFrame)
						* CFrame.new(0, -dependencies.flags.auto_saramed_attach_to_mob_distance, 0)
						* CFrame.Angles(math.pi / 2, 0, 0)
				end
				player.root_part.AssemblyLinearVelocity = dependencies.Vector3.zero
				if (player.root_part.Position - position.Position).Magnitude > 30 then
					if movement then
						movement.stop()
					end
					movement = dependencies.Tween.new(position, true, 100)
				else
					if movement then
						movement.stop()
					end
					player.root_part.CFrame = position
				end
			end
			if movement then
				movement.stop()
			end
		end)
		route.autoM1(true)
		repeat
			scheduler.wait()
			dependencies.features.m1_hold.held = true
		until route.healthCheck(tonumber("0." .. dependencies.flags.auto_saramed_minimum_health))
			or target.Parent == nil
			or not dependencies.automation:has_any()
		xpcall(function()
			scheduler.cancel(worker)
		end, dependencies.logger.error)
		route.autoM1(false)
		return route.healthCheck(tonumber("0." .. dependencies.flags.auto_saramed_minimum_health))
	end
end

local function grabChest(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local automation = dependencies.automation

	return function(route)
		for _, chest in pairs(dependencies.workspace.Thrown:GetChildren()) do
			if not chest:FindFirstChild("Lid") then
				continue
			end
			route.tempTween(chest.Lid.CFrame, 170)
			local openingTime = 0
			repeat
				scheduler.wait(0.1)
				pcall(function()
					dependencies.activatePrompt(chest:FindFirstChildWhichIsA("ProximityPrompt"))
				end)
				pcall(function()
					route.tempTween(chest.Lid.CFrame, 170)
				end)
				openingTime += 0.1
			until player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
				or not automation:has_any()
				or openingTime >= 5
			local lootingTime = 0
			repeat
				scheduler.wait(0.1)
				lootingTime += 0.1
			until not player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
				or not automation:has_any()
				or lootingTime >= 5
			break
		end
	end
end

local function completeDungeon(dependencies)
	local scheduler = dependencies.scheduler
	local automation = dependencies.automation
	local workspace = dependencies.workspace

	local function hasEnoughFuel()
		local drill = workspace:FindFirstChild("Deepdrill")
		local color = drill.DungeonDrill.FuelPort.Display.SurfaceGui.Bar.BackgroundColor3:ToHex()
		return color == dependencies.Color3.fromRGB(141, 239, 112):ToHex()
	end

	return function(route)
		if not dependencies.inDungeon then
			return
		end
		repeat
			scheduler.wait()
		until route.foundMobs()
		repeat
			pcall(function()
				route:killTarget(route.tempGetClosest())
			end)
			if
				route.healthCheck(tonumber("0." .. dependencies.flags.auto_saramed_minimum_health))
				or not automation:has_any()
			then
				break
			end
			scheduler.wait()
		until not route.foundMobs()
		if not automation:has_any() then
			return
		end
		if route.healthCheck(tonumber("0." .. dependencies.flags.auto_saramed_minimum_health)) then
			return
		end
		for _ = 0, 5 do
			local ore
			repeat
				ore = route.getClosestOre()
				scheduler.wait()
			until ore ~= nil or not automation:has_any()
			if not automation:has_any() then
				break
			end
			route:mineOre(ore)
		end
		if not automation:has_any() then
			return
		end
		route:depositOre()
		if not hasEnoughFuel() then
			repeat
				for _, ore in workspace:GetDescendants() do
					if not ore:IsA("MeshPart") or not ore.Name:match("MagmaOre") then
						continue
					end
					if not automation:has_any() then
						break
					end
					route:mineOre(ore)
					break
				end
				route:depositOre()
				scheduler.wait()
			until hasEnoughFuel() or not automation:has_any()
		end
		if not automation:has_any() then
			return
		end
		route:grabChest()
	end
end

local function stateHandlers(dependencies)
	local route = dependencies.route
	local automation = dependencies.automation
	local scheduler = dependencies.scheduler
	local player = dependencies.localPlayer
	local services = dependencies.services
	local handlers = {}

	function handlers.check(machine)
		if not dependencies.maid.disconnect_handler_saramed then
			dependencies.maid.disconnect_handler_saramed = services.GuiService.ErrorMessageChanged:Connect(function()
				if
					services.GuiService:GetErrorCode().Value < dependencies.Enum.ConnectionError.DisconnectErrors.Value
				then
					return
				end
				local slot = player.instance:GetAttribute("DataSlot")
				services.MemStorageService:SetItem("DataSlot", slot)
				while scheduler.wait() do
					pcall(function()
						route.serverHop()
					end)
				end
			end)
		end
		if not dependencies.maid.autoDepositOre and dependencies.inDungeon then
			dependencies.maid.autoDepositOre = scheduler.spawn(function()
				while scheduler.wait(0.2) do
					if player.character:FindFirstChild("MagmaOre") then
						local hit = dependencies.workspace.Deepdrill.DungeonDrill.FuelPort.Hit
						dependencies.activateTouch(player.character.MagmaOre, hit, 0)
						dependencies.activateTouch(player.character.MagmaOre, hit, 1)
					end
				end
			end)
		end
		route:checkArea()
		if automation:has_any() then
			machine:path()
		else
			machine:endFarm()
		end
	end

	function handlers.path(machine)
		route:pathTosaramed()
		if automation:has_any() then
			machine:status()
		else
			machine:endFarm()
		end
	end

	function handlers.status(machine)
		route:checkPlayerStatus()
		if automation:has_any() then
			machine:dungeonStart()
		else
			machine:endFarm()
		end
	end

	function handlers.start(machine)
		route:startDungeon()
		if automation:has_any() then
			machine:dungeonComplete()
		else
			machine:endFarm()
		end
	end

	function handlers.complete(machine)
		route:completeDungeon()
		if
			not route.healthCheck(tonumber("0." .. dependencies.flags.auto_saramed_minimum_health))
			and not dependencies.workspace.Deepdrill.DungeonDrill.DepthDisplay.SurfaceGui.TextLabel.Text:find("2.00")
		then
			scheduler.defer(machine.dungeonContinuation, machine)
		else
			scheduler.defer(machine.dungeonReset, machine)
		end
	end

	function handlers.reset(machine)
		route:resetDungeon()
		machine:fullReset()
		if automation:has_any() then
			machine:dungeonStart()
		else
			machine:endFarm()
		end
	end

	function handlers.notAllowed()
		return false
	end

	return handlers
end

local definitions = runtime.definitions
local createVitals = vitals
local createNavigation = navigation
local createOre = ore
local createMobSupport = mobSupport
local createPreparation = dungeonPreparation
local createEntry = entry
local createFood = refillFood
local createCombat = killTarget
local createChests = grabChest
local createCompletion = completeDungeon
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
	local context = setmetatable({}, { __index = dependencies })
	context.inDungeon = dependencies.game.PlaceId == 8668476218
	dependencies.flags.aa_bypass = not context.inDungeon
	local route = createVitals(context)
	for _, createMethods in { createNavigation, createOre, createMobSupport, createPreparation, createEntry } do
		for name, method in createMethods(context) do
			route[name] = method
		end
	end
	context.route = route
	route.refillFood = createFood(context)
	route.killTarget = createCombat(context)
	route.grabChest = createChests(context)
	route.completeDungeon = createCompletion(context)
	local construct = class.construct
	local handlers = createHandlers(context)
	local definition = definitions.Saramed
	local events = {}
	for index, event in definition.events do
		events[index] = table.clone(event)
	end
	return construct(class, {
		persistent_data_store = "saramed_store",
		persistent_data_flag = definition.id,
		id = definition.id,
		state_machine = dependencies.StateMachine.create({
			initial = definition.initial,
			events = events,
			callbacks = {
				onenter_check_Area = handlers.check,
				onenter_path_To_saramed = handlers.path,
				onenter_check_Player_Status = handlers.status,
				onenter_start_Dungeon = handlers.start,
				onenter_complete_Dungeon = handlers.complete,
				onenter_reset_Dungeon = handlers.reset,
			},
		}),
		features = table.clone(definition.features),
		not_allowed = handlers.notAllowed,
		character_creator_handler_used = false,
		character_creator_handler_opts = {},
	})
end
