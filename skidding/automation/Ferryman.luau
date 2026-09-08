local runtime = require("./shared/Runtime")

local function navigation(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local navigation = {}

	function navigation.player_near()
		for _, other in dependencies.services.Players:GetPlayers() do
			if other == player.instance or not other.Character then
				continue
			end
			if not other.Character:FindFirstChild("HumanoidRootPart") then
				continue
			end
			if (player.root_part.Position - other.Character:GetPivot().Position).Magnitude <= 400 then
				return true
			end
		end
		return false
	end

	function navigation.players_near(position, radius)
		for _, other in dependencies.services.Players:GetPlayers() do
			if not other.Character or other == player.instance then
				continue
			end
			if (position - other.Character:GetPivot().Position).Magnitude <= radius then
				return true
			end
		end
		return false
	end

	function navigation.temp_tween(target, speed)
		dependencies.Tween.new(target, true, dependencies.state.fastTween and 999 or speed).wait()
	end

	function navigation.server_hop()
		local axe = player.character and player.character:FindFirstChild("Lumber Axe")
		if axe then
			axe.Parent = player.instance.Backpack
			scheduler.wait(0.4)
		end
		dependencies.serverUtility:hop(player.instance:GetAttribute("DataSlot"), true, true)
	end

	function navigation:player_safe_tween(target, speed, skipWeights, waypoints)
		local useWaypoints = waypoints and (player.root_part.Position - target.Position).Magnitude > 1750
		local training = not skipWeights
		scheduler.spawn(function()
			while training do
				self:equip_ankle_weights()
				scheduler.wait(1)
			end
		end)
		if self.player_near() then
			self.server_hop()
			while scheduler.wait() do
			end
		end
		if useWaypoints then
			dependencies.automation.requesting_aa_bypass_stop = false
			for _, waypoint in waypoints do
				self.temp_tween(waypoint, speed)
				if self.players_near(waypoint.Position, 300) then
					self.server_hop()
					while scheduler.wait() do
					end
				end
			end
		else
			self.temp_tween(target, dependencies.state.fastTween and 999 or speed)
		end
		if self.players_near(dependencies.Vector3.new(target.X, target.Y, target.Z), 200) then
			self.server_hop()
			while scheduler.wait() do
			end
		end
		player.root_part.CFrame = target
		scheduler.wait(0.4)
		if useWaypoints then
			dependencies.automation.requesting_aa_bypass_stop = true
		end
		training = false
	end

	return navigation
end

local function equipment(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local equipment = {}
	function equipment.has_ankle_weights_equipped()
		if not player.character then
			return false
		end
		local leg = player.character:FindFirstChild("Left Leg")
		if not leg then
			return false
		end
		return leg:FindFirstChild("AnkleWeight") ~= nil
	end
	function equipment:equip_ankle_weights()
		if self.has_ankle_weights_equipped() or dependencies.builder:missing_for("Agility") <= 0 then
			return
		end
		local character = player.character
		if not character then
			return
		end
		local backpack = player.instance:FindFirstChild("Backpack")
		local weights = (backpack and backpack:FindFirstChild("Ankle Weights"))
			or character:FindFirstChild("Ankle Weights")
		if not weights then
			return
		end
		pcall(function()
			player.humanoid:EquipTool(weights)
			weights:Activate()
			scheduler.wait(0.2)
			player.humanoid:UnequipTools()
		end)
	end
	function equipment.m1_hold(enabled)
		dependencies.state.attacking = not not enabled
	end
	function equipment.ready_weapon()
		player.character:FindFirstChild("CharacterHandler").Requests.DrawWeapon:FireServer(true)
	end
	function equipment.equip_axe()
		local axe = player.character and player.character:FindFirstChild("Lumber Axe")
		if axe then
			return axe
		end
		axe = player.instance.Backpack:FindFirstChild("Lumber Axe")
		if not axe then
			dependencies.environment.dont_auto_hop_pls = true
			player.instance:Kick("No Lumber Axe - auto ferryman needs one to chop wood for campfires.")
			while scheduler.wait() do
			end
		end
		axe.Parent = player.character
		local started = dependencies.clock()
		repeat
			scheduler.wait()
		until (player.character and player.character:FindFirstChild("Lumber Axe"))
			or dependencies.clock() - started >= 3
		return player.character and player.character:FindFirstChild("Lumber Axe")
	end
	return equipment
end

local function attunement(dependencies)
	local player = dependencies.localPlayer
	local attunement = {}

	function attunement:get_attunement_mantra()
		local backpack = player.instance:FindFirstChild("Backpack")
		if not backpack then
			return nil
		end
		for _, mantra in backpack:GetChildren() do
			if not mantra.Name:match("^Mantra:") then
				continue
			end
			local element = mantra:GetAttribute("Element")
			if not element or not self.attunement_elements[element] then
				continue
			end
			local name = mantra:GetAttribute("DefaultName") or mantra.Name:match("{{(.-)}}")
			if name and self.safe_attunement_mantras[name] then
				return mantra
			end
		end
		return nil
	end

	function attunement:use_attunement()
		local mantra = self:get_attunement_mantra()
		if not mantra then
			return false
		end
		local ether = player.character:FindFirstChild("Ether")
		if ether and ether.Value <= (mantra:GetAttribute("SpellCost") or 0) then
			return false
		end
		local handler = player.character:FindFirstChild("CharacterHandler")
		local requests = handler and handler:FindFirstChild("Requests")
		local activate = requests and requests:FindFirstChild("ActivateMantra")
		if not activate then
			return false
		end
		for _, effect in dependencies.effectReplicator:GetEffects() do
			if effect.Class == "ToolLockCD" and effect.Value == mantra.Name then
				return
			end
		end
		activate:FireServer(mantra)
		return true
	end

	return attunement
end

local function loot(dependencies)
	local player = dependencies.localPlayer
	local loot = {}

	function loot.find_chests(radius)
		local chests = {}
		local thrown = dependencies.workspace:FindFirstChild("Thrown")
		if not thrown then
			return chests
		end
		for _, object in thrown:GetDescendants() do
			if object.Name ~= "Lid" or not object:IsA("BasePart") then
				continue
			end
			local distance = (player.root_part.Position - object.Position).Magnitude
			if radius and distance > radius then
				continue
			end
			table.insert(chests, object.Parent)
		end
		return chests
	end

	function loot.loot_from_prompt(itemNames)
		local prompt = player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
		local frame = prompt and prompt:FindFirstChild("ChoiceFrame")
		local options = frame and frame:FindFirstChild("Options")
		local choice = prompt and prompt:FindFirstChild("Choice")
		if not options or not choice then
			return false
		end
		local selected = false
		for _, button in options:GetChildren() do
			if not button:IsA("TextButton") then
				continue
			end
			local title = button:FindFirstChild("Title")
			local text = title and title.Text
			if not text then
				continue
			end
			text = text:lower()
			for _, name in itemNames do
				if not text:find(name:lower(), 1, true) then
					continue
				end
				choice:FireServer(button.Name)
				selected = true
				dependencies.scheduler.wait(0.1)
				break
			end
		end
		return selected
	end

	return loot
end

local function grabChests(dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local automation = dependencies.automation
	local collection = dependencies.services.CollectionService

	return function(route, ignoreLooted, itemNames, radius)
		local chests = route.find_chests(radius or 2000)
		if #chests == 0 then
			return
		end

		for _, chest in chests do
			if not ignoreLooted and collection:HasTag(chest, "looted") then
				continue
			end
			route.temp_tween(chest.Lid.CFrame, 170)

			local attempts = 0
			repeat
				scheduler.wait(1)
				pcall(function()
					dependencies.activatePrompt(chest:FindFirstChildWhichIsA("ProximityPrompt", true))
				end)
				pcall(function()
					route.temp_tween(chest.Lid.CFrame, 170)
				end)
				attempts += 1
			until player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
				or not automation:has_any()
				or attempts >= 3

			if itemNames then
				pcall(function()
					route.loot_from_prompt(itemNames)
				end)
			end

			local elapsed = 0
			repeat
				scheduler.wait(1)
				elapsed += 1
			until not player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
				or not automation:has_any()
				or elapsed >= 3

			if player.instance.PlayerGui:FindFirstChild("ChoicePrompt") then
				pcall(function()
					local gui = dependencies.game:GetService("Players").LocalPlayer.PlayerGui
					local title = gui.ChoicePrompt:FindFirstChild("Title", true)
					if title and title.Text:find("Craft") then
						dependencies.game
							:GetService("Players").LocalPlayer.PlayerGui.ChoicePrompt.Choice
							:FireServer("Campfire Pit")
					end
				end)
			end
			collection:AddTag(chest, "looted")
		end
	end
end

local function resources(dependencies)
	local player = dependencies.localPlayer
	local resources = {}

	function resources.hasEnoughForCampfires(required)
		local wood = player.instance.Backpack:FindFirstChild("Wood") and player.instance.Backpack.Wood.Quantity.Value
			or 0
		local sticks = player.instance.Backpack:FindFirstChild("Stick")
				and player.instance.Backpack.Stick.Quantity.Value
			or 0
		local campfires = player.instance.Backpack:FindFirstChild("Campfire Pit")
				and player.instance.Backpack:FindFirstChild("Campfire Pit").Quantity.Value
			or 0
		return wood + campfires + math.floor(sticks / 3) >= required
	end

	function resources.flintUses()
		local uses = 0
		if player.instance.Backpack:FindFirstChild("Flint") then
			uses += player.instance.Backpack.Flint.Uses.Value
		end
		if player.instance.Backpack:FindFirstChild("Umbral Flint") then
			uses += player.instance.Backpack["Umbral Flint"].Uses.Value
		end
		return uses
	end

	function resources.findIngredient(pattern)
		local nearest
		for _, ingredient in dependencies.workspace.Ingredients:GetChildren() do
			if not ingredient.Name:match(pattern) then
				continue
			end
			if not nearest then
				nearest = ingredient
				continue
			end
			local distance = (player.root_part.Position - nearest.Position).Magnitude
			if (player.root_part.Position - ingredient.Position).Magnitude < distance then
				nearest = ingredient
			end
		end
		return nearest
	end

	function resources.findTree()
		local nearest
		for _, tree in dependencies.workspace.Destructibles:GetChildren() do
			if not tree.Name:match("Tree") then
				continue
			end
			if not tree:GetAttribute("StructureHealth") or tree:GetAttribute("StructureHealth") <= 0 then
				continue
			end
			if not nearest then
				nearest = tree
				continue
			end
			local distance = (player.root_part.Position - nearest:GetPivot().Position).Magnitude
			if (player.root_part.Position - tree:GetPivot().Position).Magnitude < distance then
				nearest = tree
			end
		end
		return nearest
	end

	return resources
end

local function crafting(dependencies)
	local game = dependencies.game
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock
	local crafting = {}

	function crafting.craft(recipe)
		game:GetService("ReplicatedStorage"):WaitForChild("Requests"):WaitForChild("Craft"):InvokeServer(recipe)
	end

	function crafting.selectCampfire()
		local title = game:GetService("Players").LocalPlayer.PlayerGui.ChoicePrompt:FindFirstChild("Title", true)
		if title and title.Text:find("Craft") then
			game:GetService("Players").LocalPlayer.PlayerGui.ChoicePrompt.Choice:FireServer("Campfire Pit")
		end
	end

	function crafting.submitQuantity()
		game:GetService("Players").LocalPlayer.PlayerGui.ChoicePrompt.ChoiceFrame.DescSheet.SliderSheet.GenericSlider.Set
			:Fire(25)
		game:GetService("Players").LocalPlayer.PlayerGui.ChoicePrompt.Choice:InvokeServer(
			tonumber(
				game:GetService("Players").LocalPlayer.PlayerGui.ChoicePrompt.ChoiceFrame.DescSheet.SliderSheet.GenericSlider.Number.Text
			)
		)
	end

	function crafting.craftCampfiresFromSticks()
		if not game:GetService("Players").LocalPlayer.Backpack:FindFirstChild("Stick") then
			return
		end
		scheduler.spawn(function()
			crafting.craft({ Stick = true })
		end)
		local startedAt = clock()
		repeat
			scheduler.wait()
		until game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("ChoicePrompt")
			or clock() - startedAt > 8.5
		repeat
			scheduler.spawn(crafting.selectCampfire)
			scheduler.spawn(crafting.submitQuantity)
			scheduler.wait(1)
		until not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("ChoicePrompt")
	end

	function crafting.craftCampfiresFromWood()
		if not game:GetService("Players").LocalPlayer.Backpack:FindFirstChild("Wood") then
			return
		end
		scheduler.spawn(function()
			crafting.craft({ Wood = true })
		end)
		local startedAt = clock()
		repeat
			scheduler.spawn(crafting.selectCampfire)
			scheduler.spawn(crafting.submitQuantity)
			scheduler.wait(1)
		until (
				player.instance.Backpack:FindFirstChild("Campfire Pit")
				and player.instance.Backpack["Campfire Pit"].Quantity.Value >= 4
			) or clock() - startedAt >= 30
	end

	return crafting
end

local function entryWorkers(dependencies)
	local state = dependencies.state
	local scheduler = dependencies.scheduler
	local workers = {}

	function workers.watchPlayers()
		while scheduler.wait() do
			if dependencies.route.player_near() then
				dependencies.route.server_hop()
			end
		end
	end

	function workers.updateAttack()
		dependencies.features.m1_hold.held = dependencies.attackState.attacking
	end

	function workers.updateMouse()
		dependencies.flags.silent_aim = true
		while scheduler.wait(1 / 30) do
			if not state.aiming then
				continue
			end
			local payload = buffer.create(24)
			buffer.writef64(payload, 0, state.mouseFrame.X)
			buffer.writef64(payload, 8, state.mouseFrame.Y)
			buffer.writef64(payload, 16, state.mouseFrame.Z)
			local requests = dependencies.services.ReplicatedStorage:FindFirstChild("Requests")
			local updateMouse = requests and requests:FindFirstChild("UpdateMouse")
			if updateMouse then
				updateMouse:FireServer(payload)
			end
		end
	end

	return workers
end

local refill
do
	local createResources = resources
	local createCrafting = crafting
	local createWorkers = entryWorkers
	refill = function(dependencies)
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local CFrame = dependencies.CFrame
		local resources = createResources(dependencies)
		local crafting = createCrafting(dependencies)

		local function readMaterials()
			local obsidian = player.instance.Backpack:FindFirstChild("Umbral Obsidian")
			local coal = player.instance.Backpack:FindFirstChild("Coal")
			local iron = player.instance.Backpack:FindFirstChild("Iron")
			local rock = player.instance.Backpack:FindFirstChild("Rock")
			return obsidian, coal, iron, rock
		end

		local function craftFlint(material)
			crafting.craft({ Coal = true, [material] = true })
		end

		local function gather(route, ingredient)
			route.temp_tween(ingredient.CFrame, 170)
			for _ = 0, 60 do
				pcall(function()
					dependencies.activatePrompt(ingredient.InteractPrompt)
				end)
				if route.player_near() then
					route.server_hop()
					break
				end
				scheduler.wait()
			end
		end

		return function(route)
			if
				not (
					player.character:GetAttribute("ssv_Passives")
					and player.character:GetAttribute("ssv_Passives"):find("Carnivore")
				)
			then
				local food = assert(dependencies.FoodPreperationBruh)
				repeat
					if not food.isReady() then
						food.firstStep("Pomar")
						food.secondStep("Pomar")
					end
				until food.isReady()
			end
			local area =
				dependencies.services.ReplicatedStorage.MarkerWorkspace.AreaMarkers["Boatman's Watch"].AreaMarker.CFrame
			local returnArea = CFrame.new(area.X, -2, area.Z)
			local hasFlint = resources.flintUses() >= 2
			local hasCampfires = player.instance.Backpack:FindFirstChild("Campfire Pit")
				and player.instance.Backpack["Campfire Pit"].Quantity.Value >= 4
			local seaFrame = CFrame.new(
				-3580.20435,
				0,
				2956.3147,
				-0.986956,
				1.81373873e-20,
				0.160990193,
				-1.15104129e-20,
				1,
				-1.83226438e-19,
				-0.160990193,
				-1.82689495e-19,
				-0.986956
			)
			local landFrame = CFrame.new(
				-3580.20435,
				113.092957,
				2956.3147,
				-0.986956,
				1.81373873e-20,
				0.160990193,
				-1.15104129e-20,
				1,
				-1.83226438e-19,
				-0.160990193,
				-1.82689495e-19,
				-0.986956
			)
			local workers = createWorkers({ route = route, scheduler = scheduler })
			local watchTask = scheduler.spawn(workers.watchPlayers)
			dependencies.automation.requesting_aa_bypass_stop = true
			if not hasFlint then
				local obsidian, coal, iron, rock = readMaterials()
				if not obsidian then
					route:grab_chests(true, { "Umbral Obsidian", "Coal" })
					obsidian, coal, iron, rock = readMaterials()
				end
				if obsidian and coal then
					scheduler.spawn(function()
						craftFlint("Umbral Obsidian")
					end)
					scheduler.wait(1)
				elseif iron and coal then
					scheduler.spawn(function()
						craftFlint("Iron")
					end)
					scheduler.wait(1)
				elseif rock and coal then
					scheduler.spawn(function()
						craftFlint("Rock")
					end)
					scheduler.wait(1)
				else
					route:player_safe_tween(seaFrame, 170)
					route:player_safe_tween(landFrame, 170)
					repeat
						local rockSource = resources.findIngredient("Rock")
						local coalSource = resources.findIngredient("Coal")
						if not obsidian then
							gather(route, rockSource)
						end
						scheduler.wait(5)
						if not coal then
							gather(route, coalSource)
						end
						if
							player.instance.Backpack:FindFirstChild("Rock")
							and player.instance.Backpack:FindFirstChild("Coal")
						then
							scheduler.spawn(function()
								pcall(function()
									craftFlint("Rock")
								end)
							end)
						elseif
							player.instance.Backpack:FindFirstChild("Umbral Obsidian")
							and player.instance.Backpack:FindFirstChild("Coal")
						then
							scheduler.spawn(function()
								pcall(function()
									craftFlint("Umbral Obsidian")
								end)
							end)
						end
						scheduler.wait(1)
					until resources.flintUses() >= 4 or route.player_near()
				end
			end
			if not hasCampfires then
				route:player_safe_tween(returnArea, 170, false, dependencies.waypoints)
				scheduler.wait(5)
				route.equip_axe()
				resources.findTree()
				dependencies.globals.has_enough_for_campfire = resources.hasEnoughForCampfires
				local tree = resources.findTree()
				route:player_safe_tween(tree:GetPivot(), 170, true)
				repeat
					if tree.Parent == nil then
						tree = resources.findTree()
						route:player_safe_tween(tree:GetPivot(), 170, true)
					end
					route.temp_tween(tree:GetPivot(), 170)
					route.equip_axe():Activate()
					scheduler.wait(0.5)
				until dependencies.globals.has_enough_for_campfire(4)
				route:player_safe_tween(returnArea, 170)
				xpcall(crafting.craftCampfiresFromSticks, function() end)
				xpcall(crafting.craftCampfiresFromWood, function() end)
			end
			pcall(function()
				scheduler.cancel(watchTask)
			end)
		end
	end
end

local function campfireSupplies(dependencies)
	local player = dependencies.localPlayer
	local supplies = {}

	function supplies.flintRemote()
		local flint = player.instance.Backpack:FindFirstChild("Flint")
		local umbralFlint = player.instance.Backpack:FindFirstChild("Umbral Flint")
		if flint then
			return flint.ActivateRt
		end
		if umbralFlint then
			return umbralFlint.ActivateRt
		end
		return nil
	end

	function supplies.countCampfires()
		local destructibles = dependencies.workspace:FindFirstChild("Destructibles")
		if not destructibles then
			return 0
		end
		local count = 0
		for _, campfire in destructibles:GetChildren() do
			if not campfire.Name:match("Campfire") then
				continue
			end
			local frame = campfire:IsA("Model") and campfire:GetPivot() or campfire
			local position = frame.Position
			for _, marker in dependencies.markers do
				if (position - marker.Position).Magnitude <= 200 then
					count += 1
					break
				end
			end
		end
		return count
	end

	function supplies.hasCampfire(position, radius)
		local destructibles = dependencies.workspace:FindFirstChild("Destructibles")
		if not destructibles then
			return false
		end
		for _, campfire in destructibles:GetChildren() do
			if not campfire.Name:match("Campfire") then
				continue
			end
			local frame = campfire:IsA("Model") and campfire:GetPivot() or campfire
			if (frame.Position - position).Magnitude <= radius then
				return true
			end
		end
		return false
	end

	function supplies.equipCampfire()
		local equipped = player.character and player.character:FindFirstChild("Campfire Pit")
		if equipped then
			return equipped
		end
		local campfire = player.instance.Backpack:FindFirstChild("Campfire Pit")
		if not campfire or not player.character then
			return nil
		end
		campfire.Parent = player.character
		local startedAt = dependencies.clock()
		repeat
			dependencies.scheduler.wait()
		until player.character and player.character:FindFirstChild("Campfire Pit")
			or dependencies.clock() - startedAt >= 3
		return player.character and player.character:FindFirstChild("Campfire Pit")
	end

	return supplies
end

local function placeCampfire(dependencies)
	local supplies = dependencies.supplies
	local state = dependencies.state
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock

	return function(placement)
		local initialCount = supplies.countCampfires()
		for _ = 1, 16 do
			state.aiming = true
			state.mouseFrame = placement.MouseCF
			dependencies.route.temp_tween(placement.CFrame, 250)
			if player.root_part then
				player.root_part.AssemblyLinearVelocity = dependencies.Vector3.zero
			end
			scheduler.wait(0.5)
			local campfire = supplies.equipCampfire()
			if not campfire then
				if not player.instance.Backpack:FindFirstChild("Campfire Pit") then
					return false
				end
				continue
			end
			pcall(function()
				campfire:Activate()
			end)
			local startedAt = clock()
			repeat
				scheduler.wait()
			until supplies.countCampfires() > initialCount or clock() - startedAt >= 4
			if supplies.countCampfires() > initialCount then
				return true
			end
		end
		return false
	end
end

local createInstance
do
	local createSupplies = campfireSupplies
	local createWorkers = entryWorkers
	local createPlacement = placeCampfire
	createInstance = function(dependencies)
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local state = dependencies.state
		local CFrame = dependencies.CFrame
		local workspace = dependencies.workspace

		return function(route)
			local entryState = {}
			local workers = createWorkers({
				state = entryState,
				attackState = state,
				route = route,
				scheduler = scheduler,
				services = dependencies.services,
				features = dependencies.features,
				flags = dependencies.flags,
			})
			local area =
				dependencies.services.ReplicatedStorage.MarkerWorkspace.AreaMarkers["Boatman's Watch"].AreaMarker.CFrame
			if (player.root_part.Position - area.Position).Magnitude >= 700 then
				scheduler.spawn(dependencies.prepareProgression)
				route:player_safe_tween(area, state.fastTween and 999 or 250, false, dependencies.waypoints)
				player.root_part.CFrame = CFrame.new(area.X, 0, area.Z)
			end
			scheduler.wait(1)
			scheduler.spawn(workers.watchPlayers)
			if not workspace:FindFirstChild("MakeFires") then
				dependencies.Tween.new(area, true, state.fastTween and 999 or 250).wait()
				repeat
					scheduler.wait()
				until workspace:FindFirstChild("MakeFires")
			end
			local markers = workspace:FindFirstChild("MakeFires"):GetChildren()
			repeat
				scheduler.wait()
			until player.character
			dependencies.services.RunService.Heartbeat:Connect(workers.updateAttack)
			for _, campfire in workspace.Destructibles:GetChildren() do
				if not campfire.Name:match("Campfire") then
					continue
				end
				for _, marker in markers do
					local frame = campfire:IsA("Model") and campfire:GetPivot() or campfire
					if (frame.Position - marker.Position).Magnitude <= 200 then
						route.ready_weapon()
						local movement
						while campfire.Parent do
							if movement then
								movement.stop()
							end
							if not campfire:IsA("Model") and not campfire.Anchored then
								break
							end
							if
								campfire:IsA("Model")
								and campfire:FindFirstChild("Campfire")
								and not campfire:FindFirstChild("Campfire").Anchored
							then
								break
							end
							frame = campfire:IsA("Model") and campfire:GetPivot() or campfire
							movement =
								dependencies.Tween.new(CFrame.new(frame.Position), true, state.fastTween and 999 or 250)
							route.m1_hold(true)
							scheduler.wait()
						end
						route.m1_hold(false)
					end
				end
			end
			player.character:FindFirstChild("CharacterHandler").Requests.DrawWeapon:FireServer(false)
			entryState.aiming = false
			scheduler.spawn(workers.updateMouse)
			scheduler.wait(1.5)
			local supplies = createSupplies({
				localPlayer = player,
				workspace = workspace,
				markers = markers,
				scheduler = scheduler,
				clock = dependencies.clock,
			})
			local placeCampfire = createPlacement({
				supplies = supplies,
				state = entryState,
				localPlayer = player,
				scheduler = scheduler,
				clock = dependencies.clock,
				route = route,
				Vector3 = dependencies.Vector3,
			})
			local placements = {
				{
					MouseCF = CFrame.new(-4092.21118, 62.9762077, 9410.96094),
					CFrame = CFrame.new(-4091.36743, 65.8562164, 9406.87793),
				},
				{
					MouseCF = CFrame.new(-4108.79053, 62.763382, 9421.04004),
					CFrame = CFrame.new(-4109.85938, 65.8506699, 9417.92773),
				},
				{
					MouseCF = CFrame.new(-4096.95654, 62.7243958, 9440.11621),
					CFrame = CFrame.new(-4098.92334, 65.8594055, 9440.22363),
				},
				{
					MouseCF = CFrame.new(-4080.64844, 62.9762077, 9428.41309),
					CFrame = CFrame.new(-4078.77832, 65.7046738, 9424.35156),
				},
			}
			for _, placement in placements do
				if not supplies.hasCampfire(placement.CFrame.Position, 12) then
					placeCampfire(placement)
				end
			end
			local function lightCampfires(target)
				route.temp_tween(target, false, 200)
				scheduler.wait(0.5)
				pcall(function()
					supplies.flintRemote():FireServer()
				end)
				scheduler.wait(3)
			end
			lightCampfires(CFrame.new(-4103.17822, 65.7434998, 9413.24609))
			lightCampfires(CFrame.new(-4086.92041, 65.7434998, 9437.04395))
			local startedAt = dependencies.clock()
			repeat
				scheduler.wait()
			until dependencies.clock() - startedAt >= 20
			route.server_hop()
		end
	end
end

local function startFightDialogue(dependencies)
	local scheduler = dependencies.scheduler

	return function(route)
		route.temp_tween(dependencies.workspace.NPCs["The Ferryman"].HumanoidRootPart.CFrame, 125)
		repeat
			pcall(function()
				dependencies.activatePrompt(dependencies.workspace.NPCs["The Ferryman"].InteractPrompt)
			end)
			scheduler.wait(0.5)
		until dependencies.localPlayer.instance.PlayerGui.DialogueGui.Enabled
		local choices = { "Who are you?", "[Tell him your name]", "A wager?", "Deal." }
		for index, choice in choices do
			dependencies.game
				:GetService("ReplicatedStorage")
				:WaitForChild("Requests")
				:WaitForChild("SendDialogue")
				:FireServer({ choice = choice })
			if index < #choices then
				scheduler.wait(0.5)
			end
		end
	end
end

local function combatEvents(dependencies)
	local state = dependencies.state
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock
	local route = dependencies.route

	local function resumeAttack()
		repeat
			scheduler.wait()
		until clock() - state.lastAttackAt >= 1.5
		route.m1_hold(true)
		state.attackPaused = false
		state.attackResumeTask = nil
	end

	local function finishRetreat()
		repeat
			scheduler.wait()
		until clock() - state.lastRetreatAt >= 1
		state.retreating = false
		state.retreatTask = nil
	end

	return function(track)
		if
			track.Animation.AnimationId:match("rbxassetid://5968282214")
			or track.Animation.AnimationId:match("rbxassetid://5968288116")
		then
			state.attackPaused = true
			state.lastAttackAt = clock()
			route.m1_hold(false)
			if state.attackResumeTask == nil then
				state.attackResumeTask = scheduler.spawn(resumeAttack)
			end
		elseif track.Animation.AnimationId:match("rbxassetid://8183996606") then
			state.retreating = true
			state.lastRetreatAt = clock()
			if state.retreatTask == nil then
				state.retreatTask = scheduler.spawn(finishRetreat)
			end
		end
	end
end

local function combatTracking(dependencies)
	local state = dependencies.state
	local cycle = dependencies.cycle
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock
	local effects = dependencies.effects
	local automation = dependencies.automation
	local flags = dependencies.flags
	local CFrame = dependencies.CFrame
	local Vector3 = dependencies.Vector3

	return function()
		while scheduler.wait() do
			if
				not automation:has_any()
				or state.boss.Parent == nil
				or not state.boss:FindFirstChild("HumanoidRootPart")
			then
				break
			end
			if effects:FindEffect("Knocked") or effects:FindEffect("Ragdoll") then
				continue
			end
			local approach = state.boss.HumanoidRootPart.CFrame * CFrame.new(0, -7, 4)
			local position = approach.Position
			local facing = CFrame.lookAt(position, state.boss.HumanoidRootPart.Position)
			local attached = false
			player.root_part.AssemblyLinearVelocity = Vector3.zero
			player.root_part.Velocity = Vector3.zero
			if (player.root_part.Position - position).Magnitude > 30 then
				cycle.nearSince = 0
				if not (state.boss.Torso.Transparency >= 1) and not state.movement then
					state.movement = dependencies.Tween.new(approach, true, 200)
					scheduler.delay(0, function()
						if state.movement then
							state.movement.stop()
						end
						state.movement = nil
					end)
				end
				continue
			end
			local invisible = state.boss.Torso.Transparency >= 1
			if not invisible then
				player.root_part.CFrame = facing
				attached = true
				if cycle.nearSince == 0 then
					cycle.nearSince = clock()
				end
			else
				cycle.nearSince = 0
			end
			if invisible then
				state.lastInvisibleAt = clock()
			end
			if
				not invisible
				or (state.boss.HumanoidRootPart.Position - Vector3.new(-4095.33, 68.5, 9425.35)).Magnitude > 13.5
			then
				state.hasEngaged = true
			end
			automation.requesting_mob_ai_breaker_stop = not state.hasEngaged
				or invisible and clock() - state.lastInvisibleAt >= 0.2
			if
				flags.allow_automation_use_solar
				and effects.Passives
				and effects.Passives.Solar
				and attached
				and cycle.nearSince > 0
				and clock() - cycle.nearSince > 0.5
				and clock() - cycle.nearSince < 2
			then
				player.character.CharacterHandler.Requests.Vent:FireServer()
			end
			if flags.allow_automation_use_attunements and attached and clock() - state.lastAttunementAt >= 4 then
				if dependencies.route:use_attunement() then
					state.lastAttunementAt = clock()
				end
			end
		end
	end
end

local combatLoop
do
	local createTracking = combatTracking
	combatLoop = function(dependencies)
		local state = dependencies.state
		local player = dependencies.localPlayer
		local route = dependencies.route
		local scheduler = dependencies.scheduler

		return function()
			repeat
				if player.humanoid.Health <= player.humanoid.MaxHealth * 0.35 then
					route.m1_hold(false)
					repeat
						route.m1_hold(false)
						route.temp_tween(dependencies.refuge, 125)
						scheduler.wait()
					until player.humanoid.Health >= player.humanoid.MaxHealth * 0.85
					if not state.attackPaused then
						route.m1_hold(true)
					end
				elseif state.retreating then
					route.temp_tween(
						dependencies.CFrame.new(player.root_part.CFrame.X, 0, player.root_part.CFrame.Z),
						125
					)
					scheduler.wait()
				elseif state.attackPaused then
					scheduler.wait()
				else
					local tracking = createTracking({
						state = state,
						cycle = { nearSince = 0 },
						localPlayer = player,
						scheduler = scheduler,
						clock = dependencies.clock,
						effects = dependencies.effects,
						automation = dependencies.automation,
						flags = dependencies.flags,
						CFrame = dependencies.CFrame,
						Vector3 = dependencies.Vector3,
						Tween = dependencies.Tween,
						route = route,
					})
					state.attackWorker = scheduler.spawn(tracking)
					repeat
						scheduler.wait()
					until state.attackPaused
						or state.retreating
						or state.boss.Parent == nil
						or player.humanoid.Health <= player.humanoid.MaxHealth * 0.25
					pcall(function()
						scheduler.cancel(state.attackWorker)
					end)
					if state.movement then
						state.movement.stop()
						state.movement = nil
					end
					dependencies.automation.requesting_mob_ai_breaker_stop = true
				end
				scheduler.wait()
			until state.boss.Parent == nil
		end
	end
end

local killFerryman
do
	local createDialogue = startFightDialogue
	local createCombatEvents = combatEvents
	local createCombatLoop = combatLoop
	killFerryman = function(dependencies)
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local workspace = dependencies.workspace
		local services = dependencies.services
		local automation = dependencies.automation
		local clock = dependencies.clock

		local function rejectPlayer()
			scheduler.delay(5, function()
				dependencies.serverUtility:hop(player.instance:GetAttribute("DataSlot") or "A", true)
			end)
			return player.instance:Kick("AAAA WTF GUY IN OUR GAME !!!")
		end

		local function sendDialogue(message)
			dependencies.game
				:GetService("ReplicatedStorage")
				:WaitForChild("Requests")
				:WaitForChild("SendDialogue")
				:FireServer(message)
		end

		return function(route)
			if #services.Players:GetPlayers() ~= 1 then
				return rejectPlayer()
			end
			services.Players.PlayerAdded:Connect(rejectPlayer)
			scheduler.spawn(dependencies.runIdlePrevention)
			services.RunService.Heartbeat:Connect(function()
				dependencies.features.m1_hold.held = dependencies.state.attacking
			end)
			local refuge = dependencies.CFrame.new(-3799, -1, 7788)
			automation.requesting_mob_ai_breaker_stop = true
			dependencies.prepareProgression()
			pcall(function()
				createDialogue(dependencies)(route)
			end)
			local boss
			repeat
				for _, character in workspace.Live:GetChildren() do
					if character == player.character or not character.Name:lower():find("ferryman") then
						continue
					end
					boss = character
					break
				end
				scheduler.wait()
			until boss
			local combatState = {
				boss = boss,
				attackPaused = false,
				lastAttackAt = clock(),
				retreating = false,
				lastRetreatAt = clock(),
				lastInvisibleAt = 0,
				lastAttunementAt = 0,
				hasEngaged = false,
			}
			boss.Humanoid.Animator.AnimationPlayed:Connect(createCombatEvents({
				state = combatState,
				scheduler = scheduler,
				clock = clock,
				route = route,
			}))
			route.ready_weapon()
			route.m1_hold(true)
			xpcall(
				createCombatLoop({
					state = combatState,
					localPlayer = player,
					route = route,
					scheduler = scheduler,
					refuge = refuge,
					clock = clock,
					effects = dependencies.effects,
					automation = automation,
					flags = dependencies.flags,
					CFrame = dependencies.CFrame,
					Vector3 = dependencies.Vector3,
					Tween = dependencies.Tween,
				}),
				dependencies.logger.log
			)
			automation.requesting_mob_ai_breaker_stop = true
			route.m1_hold(false)
			repeat
				scheduler.wait()
			until workspace.Thrown:FindFirstChild("Model")
			scheduler.wait(1)
			if dependencies.flags.auto_loot then
				route:grab_chests()
			end
			route.temp_tween(workspace.NPCs["The Ferryman, Defeated"].HumanoidRootPart.CFrame, 125)
			repeat
				pcall(function()
					dependencies.activatePrompt(workspace.NPCs["The Ferryman, Defeated"].InteractPrompt)
				end)
				scheduler.wait(0.5)
			until player.instance.PlayerGui.DialogueGui.Enabled
			sendDialogue({ choice = "Who are you?" })
			scheduler.wait(0.5)
			sendDialogue({ exit = true })
			scheduler.wait(0.5)
			dependencies.persistent:set(
				"ferryman_rounds_completed",
				(dependencies.persistent:get("ferryman_rounds_completed", 0) or 0) + 1
			)
			while scheduler.wait() do
				route.temp_tween(workspace.Ferryman.FerrymanExit.CFrame, 125)
				for _, phase in { 0, 1, 0, 1 } do
					dependencies.activateTouch(player.root_part, workspace.Ferryman.FerrymanExit, phase)
				end
			end
		end
	end
end

local function prepareProgression(dependencies)
	local player = dependencies.localPlayer
	local builder = dependencies.builder
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock

	local function needsTraining()
		return builder:missing_for("Intelligence") > 0
			or builder:missing_for("Willpower") > 0
			or builder:missing_for("Charisma") > 0
	end

	local function findMathTextbook()
		local character = player.character
		local backpack = player.instance:FindFirstChild("Backpack")
		return character and character:FindFirstChild("Math Textbook")
			or backpack and backpack:FindFirstChild("Math Textbook")
	end

	local function attributePoints()
		local success, data = pcall(function()
			return dependencies.requireModule(dependencies.services.ReplicatedStorage.Info.DataReplication).GetData()
		end)
		if not success or not data then
			return 0
		end
		return tonumber(data.AttributePoints) or 0
	end

	return function()
		if not dependencies.persistentData:get("auto_progress", false) then
			return
		end
		if not builder.build_config then
			local startedAt = clock()
			repeat
				scheduler.wait(0.5)
			until builder.build_config or clock() - startedAt >= 15
		end
		local missingAttributes = false
		for _ = 1, 3 do
			if needsTraining() then
				missingAttributes = true
				break
			end
			scheduler.wait(1)
		end
		if not missingAttributes then
			return
		end
		local textbook = findMathTextbook()
		if not textbook then
			return
		end
		dependencies.toggles.auto_math_book:SetValue(true)
		local startedAt = clock()
		repeat
			pcall(function()
				player.humanoid:EquipTool(textbook)
				textbook:Activate()
			end)
			scheduler.wait(1)
		until attributePoints() <= 0
			or not needsTraining()
			or clock() - startedAt >= 90
			or not dependencies.persistentData:get("auto_progress", false)
		dependencies.toggles.auto_math_book:SetValue(false)
		pcall(function()
			player.humanoid:UnequipTools()
		end)
	end
end

local function stateHandlers(dependencies)
	local route = dependencies.route
	local automation = dependencies.automation
	local player = dependencies.localPlayer.instance
	local locations = dependencies.locations
	local handlers = {}

	function handlers.check(machine)
		automation.requesting_mob_ai_breaker_stop = true
		automation.requesting_aa_bypass_stop = true
		dependencies.options.breaker_type.Value = "Aggressive"
		if locations.refillBeforeEntry then
			machine:refill()
			machine:initiate()
			return
		end
		if locations.prepareRealm then
			dependencies.requireModule("a89e0153aa08d915c33a0d52c")()
			return
		end

		pcall(function()
			if not player:GetAttribute("Dungeon"):match("Ferryman") then
				return
			end
			automation.requesting_aa_bypass_stop = true
			local players = dependencies.services.Players
			if #players:GetPlayers() > 1 then
				player:Kick("Somehow ended up in another players instance.")
			end
			players.PlayerAdded:Connect(function()
				player:Kick("Somehow ended up in another players instance.")
			end)
			machine:kill()
		end)

		if locations.inDepths then
			automation:set("auto_ferryman", not dependencies.persistentData:get("auto_ferryman", false))
			player:Kick("Somehow ended up in depths.")
		end
	end

	function handlers.refill(machine)
		route:refill()
		machine:initiate()
	end

	function handlers.initiate()
		automation.requesting_aa_bypass_stop = true
		route:create_instance()
	end

	function handlers.kill()
		route:kill_ferryman()
	end

	function handlers.notAllowed()
		return locations.inDepths and dependencies.persistentData:get("auto_progress")
	end

	return handlers
end

local definitions = runtime.definitions
local createNavigation = navigation
local createEquipment = equipment
local createAttunement = attunement
local createLoot = loot
local createGrabChests = grabChests
local createRefill = refill
local createEntry = createInstance
local createFight = killFerryman
local createPreparation = prepareProgression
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
	local context = setmetatable({}, { __index = dependencies })
	local class = dependencies.requireModule("a4bfa76c3d9160486756af2c5")
	local CFrame = dependencies.CFrame
	local random = dependencies.random
	context.state = { attacking = false, fastTween = false }
	context.globals = dependencies.environment
	context.prepareProgression = createPreparation(context)
	context.waypoints = {
		CFrame.new(-3993 + random(1, 5), random(10000, 99999), 7901 + random(1, 5)),
		CFrame.new(-4005 + random(1, 5), random(10000, 99999), 9022 + random(1, 5)),
		CFrame.new(-4095 + random(1, 5), random(10000, 99999), 9276 + random(1, 5)),
	}
	local route = createNavigation(context)
	for _, createMethods in { createEquipment, createAttunement, createLoot } do
		for name, method in createMethods(context) do
			route[name] = method
		end
	end
	context.route = route
	function route.bypass_ac(...)
		return dependencies.bypassAC(context.state, ...)
	end
	route.attunement_elements = {
		Fire = true,
		Ice = true,
		Lightning = true,
		Wind = true,
		Shadow = true,
		Metal = true,
		Blood = true,
		Charisma = true,
	}
	route.safe_attunement_mantras = {
		["Burning Servants"] = true,
		["Fire Blade"] = true,
		["Warden's Blades"] = true,
		["Ice Beam"] = true,
		["Frozen Servants"] = true,
		["Lightning Beam"] = true,
		["Lightning Blade"] = true,
		["Wind Blade"] = true,
		["Tornado Kick"] = true,
		["Dark Blade"] = true,
		["Clutching Shadow"] = true,
		["Blood Orb"] = true,
		["Metal Eruption"] = true,
		["Needle Barrage"] = true,
		Taunt = true,
	}
	route.grab_chests = createGrabChests(context)
	route.refill = createRefill(context)
	route.create_instance = createEntry(context)
	route.kill_ferryman = createFight(context)
	local handlers = createHandlers(context)
	local construct = class.construct
	local definition = definitions.Ferryman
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
