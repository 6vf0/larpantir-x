local runtime = require("./shared/Runtime")

local echoCycle = require("./shared/EchoCycle")

local function navigation(dependencies, echoFarm)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local navigation = {}

	function navigation.serverHop()
		dependencies.serverUtility:hop(player.instance:GetAttribute("DataSlot"), if echoFarm then true else "any", true)
	end

	function navigation.playerCheck(radius, position)
		for _, other in dependencies.services.Players:GetPlayers() do
			if not other.Character or other == player.instance then
				continue
			end
			local root = other.Character:FindFirstChild("HumanoidRootPart")
			if not root then
				continue
			end
			if ((position or player.root_part.Position) - root.Position).Magnitude <= radius then
				return true
			end
		end
		return false
	end

	function navigation.tempTween(target, speed)
		dependencies.Tween.new(target, true, speed or 150).wait()
	end

	function navigation:player_safe_tween(target, speed)
		if self.playerCheck(200) then
			self.serverHop()
			while scheduler.wait() do
			end
		end
		local root = player.root_part
		if not root then
			return
		end
		if echoFarm then
			root.CFrame = dependencies.CFrame.new(root.CFrame.X, 0, root.CFrame.Z)
			self.tempTween(dependencies.CFrame.new(target.X, 0, target.Z), speed)
		else
			local height = dependencies.random(8000, 10000)
			root.CFrame += dependencies.Vector3.new(0, height, 0)
			self.tempTween(target + dependencies.Vector3.new(0, height, 0), speed)
		end
		if self.playerCheck(200, target.Position) then
			self.serverHop()
			while scheduler.wait() do
			end
		end
		root.CFrame = target
	end

	return navigation
end

local function stateHandlers(dependencies, echoFarm)
	local route = dependencies.route
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local handlers = {}

	function handlers.onenter_check_area(machine)
		local workspace = dependencies.workspace
		if workspace:FindFirstChild("CharacterCreator") and player.character.Parent == workspace.CharacterCreator then
			machine:cc()
			return
		end
		if dependencies.game.PlaceId == 6473861193 then
			if not echoFarm then
				local items = dependencies.options.relic_farm_bank_items
				if items and dependencies.clock() - route.bnk > 45 then
					for name, selected in items.Value do
						if selected and route.cnt(name) >= 25 then
							route.bnk = dependencies.clock()
							return machine:bank()
						end
					end
				end
				if not dependencies.persistentData:get("auto_titus_wipe_char", false) then
					local breaker = dependencies.farm.active_features.mob_ai_breaker
					breaker.current_connection:Disconnect()
					breaker:disable()
					if route.need_food() then
						route:refillfood()
					end
				end
			end
			return machine:enter()
		end
		if dependencies.game.PlaceId == 8668476218 then
			machine:run()
			return
		end
		if echoFarm then
			repeat
				scheduler.wait()
			until player.instance:GetAttribute("CurrentArea")
			if
				player.instance:GetAttribute("CurrentArea")
				and player.instance:GetAttribute("CurrentArea"):match("Fragments of Self")
			then
				machine:fragments()
			elseif
				player.instance:GetAttribute("CurrentArea")
				and player.instance:GetAttribute("CurrentArea"):match("The Depths")
			then
				machine:die()
			end
		else
			pcall(function()
				if player.instance:GetAttribute("CurrentArea"):match("Fragments of Self") then
					machine:fragments()
				end
			end)
		end
	end

	function handlers.onenter_create_character(machine)
		dependencies.farm:create_character()
		machine:continuation()
	end

	function handlers.onenter_enter_dungeon(machine)
		route:enterDungeon()
		if not echoFarm then
			scheduler.defer(machine.loop, machine)
		end
	end

	function handlers.onenter_run_dungeon(machine)
		route:runDungeon()
		scheduler.wait(if echoFarm then 1 else 2)
		player.root_part.CFrame *= dependencies.CFrame.new(0, 10000, 0)
		while
			player.humanoid:GetAttribute("DangerExpiration")
			and player.humanoid:GetAttribute("DangerExpiration") > 0
		do
			scheduler.wait()
		end
		scheduler.defer(if echoFarm then machine.die else machine.exit, machine)
	end

	function handlers.onenter_die()
		if echoFarm then
			dependencies.serverUtility:obliteration(player.instance:GetAttribute("DataSlot"))
		else
			dependencies.serverUtility:hop(player.instance:GetAttribute("DataSlot"))
		end
	end

	function handlers.onenter_exit()
		if dependencies.replicateSignal then
			dependencies.replicateSignal(player.instance.Kill)
			scheduler.delay(1, function()
				if player.humanoid.Health <= 1 then
					return
				end
				player.root_part.CFrame *= dependencies.CFrame.new(0, 9000000000, 0)
			end)
		else
			player.root_part.CFrame *= dependencies.CFrame.new(0, 9000000000, 0)
		end
	end

	if not echoFarm then
		function handlers.onenter_bank_relics_old() end
	end
	return handlers
end

local function attachToTitus(route, dependencies)
	local scheduler = dependencies.scheduler
	local automation = dependencies.automation
	local CFrame = dependencies.CFrame
	local Vector3 = dependencies.Vector3
	local titus

	repeat
		for _, candidate in dependencies.workspace.Live:GetChildren() do
			if candidate.Name:lower():find("titus") and candidate.Name:find(".") then
				titus = candidate
				break
			end
		end
		scheduler.wait()
	until titus or not automation:has_any()
	if not titus then
		return
	end

	local torso = titus:WaitForChild("Torso")
	if not torso then
		return
	end
	local rootPart = dependencies.localPlayer.root_part

	scheduler.spawn(function()
		while titus and titus.Parent and automation:has_any() do
			dependencies.setDodgeHeld(true)
			scheduler.wait(0.05)
			dependencies.setDodgeHeld(false)
			scheduler.wait(0.3)
		end
	end)

	scheduler.spawn(function()
		local movement
		local approach = CFrame.new(torso.CFrame.X, 288, torso.CFrame.Z)
		rootPart.AssemblyLinearVelocity = Vector3.zero
		dependencies.Tween.new(approach, true, 250).wait()
		scheduler.wait(0.5)
		dependencies.Tween.new(approach, true, 250).wait()

		while scheduler.wait() do
			if not titus or not titus.Parent or not torso.Parent or not automation:has_any() then
				if movement then
					movement.stop()
				end
				return
			end
			if torso.Position.Y > 2000 then
				return route:serverHop()
			end

			local target = CFrame.new((torso.CFrame * CFrame.new(0, 1, 0)).Position) * CFrame.Angles(-math.pi / 2, 0, 0)
			rootPart.AssemblyLinearVelocity = Vector3.zero
			local distance = (Vector3.new(rootPart.Position.X, 0, rootPart.Position.Z) - Vector3.new(
				target.Position.X,
				0,
				target.Position.Z
			)).Magnitude
			if target.Position.Y < -3 then
				target = CFrame.new(target.X, -3, target.Z)
				rootPart.CFrame = CFrame.new(rootPart.Position.X, -3, rootPart.Position.Z)
			end

			if distance > 35 then
				if movement then
					movement.stop()
				end
				movement = nil
				movement = dependencies.Tween.new(target, true, 200)
				pcall(function()
					dependencies.localPlayer.character.CharacterHandler.Requests.DrawWeapon:FireServer(true)
				end)
			else
				rootPart.CFrame = target
			end
		end
	end)
end

local enterDungeon
do
	local EnterDungeon = {}

	local function enter(route, dependencies, echoFarm)
		local game = dependencies.game
		local scheduler = dependencies.scheduler
		local clock = dependencies.clock
		game:GetService("ReplicatedStorage").Requests.UpdateUXSettings:FireServer("FriendlyFire", true)
		local entrance = dependencies.CFrame.new(-6875.86, 336.2, 2827.95)
		route:player_safe_tween(entrance, if echoFarm then 225 else 170)
		game:GetService("ReplicatedStorage").Requests.UpdateUXSettings:FireServer("FriendlyFire", true)
		local entry = dependencies.workspace.Map:WaitForChild("MeritEntry", if echoFarm then 5 else 10)
		local startedAt = clock()
		repeat
			if dependencies.route.playerCheck(200, entrance.Position) then
				dependencies.route.serverHop()
				while scheduler.wait() do
				end
			end
			if echoFarm then
				dependencies.Tween.new(entrance, true, 200).wait()
			end
			if entry and entry:FindFirstChild("InteractPrompt") then
				dependencies.activatePrompt(entry.InteractPrompt)
			end
			scheduler.wait(0.1)
		until clock() - startedAt > (if echoFarm then 15 else 30)
			or game.PlaceId ~= 6473861193
			or not dependencies.automation:has_any()
	end

	function EnterDungeon.relics(route, dependencies)
		enter(route, dependencies, false)
	end

	function EnterDungeon.echoes(route, dependencies)
		enter(route, dependencies, true)
	end

	enterDungeon = EnterDungeon
end

local runDungeon
do
	local RunDungeon = {}

	local function run(route, dependencies, echoFarm)
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local clock = dependencies.clock
		local serverUtility = dependencies.serverUtility
		if echoFarm then
			scheduler.spawn(pcall, dependencies.prepareEchoRealm)
		end

		local startedAt = clock()
		repeat
			if echoFarm then
				scheduler.wait()
			else
				scheduler.wait(0.2)
			end
		until (
				player.instance:GetAttribute("CurrentArea")
				and player.instance:GetAttribute("CurrentArea"):match("Detainment")
			) or not dependencies.automation:has_any()

		if not echoFarm then
			scheduler.wait(1)
		end
		route:attachToTitus()
		player.humanoid.Died:Connect(function()
			if echoFarm then
				serverUtility:obliteration(player.instance:GetAttribute("DataSlot"))
			else
				serverUtility:hop(player.instance:GetAttribute("DataSlot"), false, true)
			end
		end)

		local exitFound = false
		local connection = dependencies.workspace:WaitForChild("DetainmentCore").ChildAdded:Connect(function(child)
			if child.Name == "DungeonExitFinal" then
				exitFound = true
			end
		end)

		repeat
			scheduler.wait(0.2)
			if clock() - startedAt > 30 then
				if connection then
					connection:Disconnect()
				end
				route.serverHop()
				while scheduler.wait() do
				end
			end
		until exitFound or not dependencies.automation:has_any()

		if connection then
			connection:Disconnect()
		end
		scheduler.wait(0.5)
		xpcall(function()
			local breaker = dependencies.farm.active_features.mob_ai_breaker
			breaker.current_connection:Disconnect()
			breaker:disable()
			route:grabChest()
			if echoFarm then
				route:getechoes()
			else
				player.root_part.CFrame *= dependencies.CFrame.new(0, 8000, 0)
			end
		end, dependencies.logger.log)

		if echoFarm then
			scheduler.wait(3.75)
			serverUtility:obliteration(player.instance:GetAttribute("DataSlot"))
		end
	end

	function RunDungeon.relics(route, dependencies)
		run(route, dependencies, false)
	end

	function RunDungeon.echoes(route, dependencies)
		run(route, dependencies, true)
	end

	runDungeon = RunDungeon
end

local grabChest
do
	local GrabChest = {}

	local function grab(route, dependencies, echoFarm)
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local clock = dependencies.clock
		local automation = dependencies.automation
		if echoFarm then
			dependencies.options.loot_options:SetValue({ "Loot All" })
		end

		local chest
		local startedAt = clock()
		repeat
			if echoFarm then
				for _, candidate in dependencies.workspace.Thrown:GetChildren() do
					if not candidate:FindFirstChild("Lid") then
						continue
					end
					if (player.root_part.Position - candidate.Lid.Position).Magnitude > 1000 then
						continue
					end
					if
						not chest
						or (player.root_part.Position - candidate.Lid.Position).Magnitude
							< (player.root_part.Position - chest.Lid.Position).Magnitude
					then
						chest = candidate
					end
				end
			else
				for _, candidate in route.find_chests(1000) do
					if
						not chest
						or (player.root_part.Position - candidate.Lid.Position).Magnitude
							< (player.root_part.Position - chest.Lid.Position).Magnitude
					then
						chest = candidate
					end
				end
			end
			scheduler.wait()
		until chest or not automation:has_any() or clock() - startedAt > 15
		if not chest then
			return
		end

		local openedAt = clock()
		repeat
			pcall(function()
				route.tempTween(chest.Lid.CFrame, 150)
			end)
			pcall(function()
				dependencies.activatePrompt(chest:FindFirstChildWhichIsA("ProximityPrompt"))
			end)
			scheduler.wait(0.1)
		until player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
			or not automation:has_any()
			or clock() - openedAt > 15
		if not player.instance.PlayerGui:FindFirstChild("ChoicePrompt") then
			return
		end

		local lootingAt = clock()
		if echoFarm then
			repeat
				scheduler.wait()
				if player.instance.PlayerGui:FindFirstChild("ChoicePrompt") then
					pcall(function()
						player.instance.PlayerGui
							:FindFirstChild("ChoicePrompt")
							:FindFirstChild("Choice")
							:FireServer("LOOT_ALL")
					end)
				end
			until not player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
				or not automation:has_any()
				or clock() - lootingAt >= 3
		else
			repeat
				scheduler.wait()
			until clock() - lootingAt >= 3 or not player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
		end

		if player.instance.PlayerGui:FindFirstChild("ChoicePrompt") then
			pcall(function()
				player.instance.PlayerGui:FindFirstChild("ChoicePrompt"):FindFirstChild("Choice"):FireServer("EXIT")
			end)
		end
		route.tempTween(dependencies.CFrame.new(chest.Lid.CFrame.X, 0, chest.Lid.CFrame.Z), 150)
	end

	function GrabChest.relics(route, dependencies)
		grab(route, dependencies, false)
	end

	function GrabChest.echoes(route, dependencies)
		grab(route, dependencies, true)
	end

	grabChest = GrabChest
end

local function getEchoes(dependencies)
	local instance = dependencies.localPlayer.instance
	local backpack = instance.Backpack
	local character = dependencies.localPlayer.character
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock

	local function activateTool(pattern)
		for _, tool in ipairs(backpack:GetChildren()) do
			if tool:IsA("Tool") and tool.Name:match(pattern) then
				character.Humanoid:EquipTool(tool)
				scheduler.wait(0.1)
				tool:Activate()
				return true
			end
		end
	end

	local idol = backpack:FindFirstChild("Idol of Yun'Shul")
	if idol and dependencies.automation:has_any() then
		character.Humanoid:EquipTool(idol)
		scheduler.wait(0.3)
		for _ = 1, 3 do
			idol:Activate()
			scheduler.wait(0.1)
			if instance.PlayerGui:FindFirstChild("ChoicePrompt") then
				break
			end
		end

		local prompt = instance.PlayerGui:WaitForChild("ChoicePrompt", 5)
		if prompt and prompt:FindFirstChild("Choice") then
			prompt.Choice:FireServer("Give me relief from my Flaws.")
			local startedAt = clock()
			repeat
				scheduler.wait(0.1)
			until not instance.PlayerGui:FindFirstChild("ChoicePrompt") or clock() - startedAt > 5
		end
	end

	local enchant
	for _, tool in ipairs(backpack:GetChildren()) do
		if tool:IsA("Tool") and tool.Name:match("Enchant") then
			enchant = tool
			break
		end
	end
	if enchant and dependencies.automation:has_any() then
		local weapon = instance.Backpack:FindFirstChild("Weapon")
		local weaponName = weapon and instance.Backpack:FindFirstChild("Weapon").Weapon.Value
		pcall(function()
			dependencies.services.ReplicatedStorage
				:WaitForChild("Requests")
				:WaitForChild("Unequip")
				:InvokeServer("Weapon", true)
		end)
		scheduler.wait(0.5)
		activateTool(weaponName)
		character.Humanoid:EquipTool(enchant)
		scheduler.wait(0.5)
		enchant:Activate()

		if instance.PlayerGui:WaitForChild("ChoicePrompt", 5) then
			local choice = instance.PlayerGui:WaitForChild("ChoicePrompt", 5):WaitForChild("Choice", 5)
			if choice then
				choice:FireServer(true)
				scheduler.wait(1)
			end
		end
	end
end

local inventory
do
	local Inventory = {}

	function Inventory.needsFood(dependencies)
		local character = dependencies.localPlayer.character
		local water = character:FindFirstChild("Water")
		local stomach = character:FindFirstChild("Stomach")
		return water.Value <= water.MaxValue * 0.3 and stomach.Value <= stomach.MaxValue * 0.3
	end

	function Inventory.count(name, dependencies)
		local count = 0
		for _, item in dependencies.localPlayer.instance.Backpack:GetChildren() do
			if item.Name == name then
				count += 1
			end
		end
		return count
	end

	function Inventory.isBankFull(dependencies)
		local prompt = dependencies.localPlayer.instance.PlayerGui:FindFirstChild("ChoicePrompt")
		if not prompt then
			return false
		end
		local sheet = prompt:FindFirstChild("DescSheet", true)
		if not sheet or not sheet:FindFirstChild("Ok") then
			return false
		end
		local description = sheet:FindFirstChild("Desc", true)
		return description ~= nil and description.Text == "You don't have any bank slots free."
	end

	inventory = Inventory
end

local function findChests(distance, dependencies)
	local chests = {}
	local thrown = dependencies.workspace:FindFirstChild("Thrown")
	if not thrown then
		return chests
	end
	for _, part in thrown:GetDescendants() do
		if part.Name ~= "Lid" or not part:IsA("BasePart") then
			continue
		end
		if distance and (dependencies.localPlayer.root_part.Position - part.Position).Magnitude > distance then
			continue
		end
		table.insert(chests, part.Parent)
	end
	return chests
end

local function findNearestBanker(dependencies)
	local nearest
	for _, npc in dependencies.workspace.NPCs:GetChildren() do
		if not npc.Name:match("Banker") then
			continue
		end
		if nearest == nil then
			nearest = npc
		else
			local nearestDistance = (dependencies.localPlayer.root_part.Position - nearest.HumanoidRootPart.Position).Magnitude
			local distance = (dependencies.localPlayer.root_part.Position - npc.HumanoidRootPart.Position).Magnitude
			if distance < nearestDistance then
				nearest = npc
			end
		end
	end
	return nearest
end

local function refillWater(route, dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler

	local function nearestWater()
		local nearest
		for _, water in dependencies.workspace.Terrain.Water:GetChildren() do
			if not water.Name:match("DrinkingWater") then
				continue
			end
			if nearest == nil then
				nearest = water
			else
				local nearestDistance = (player.root_part.Position - nearest:GetPivot().Position).Magnitude
				local distance = (player.root_part.Position - water:GetPivot().Position).Magnitude
				if distance < nearestDistance then
					nearest = water
				end
			end
		end
		return nearest
	end

	local water = player.character:FindFirstChild("Water")
	if water.Value >= water.MaxValue * 0.75 then
		return
	end
	local target = nearestWater()
	route:player_safe_tween(target:GetPivot(), 250)
	repeat
		target = nearestWater()
		scheduler.wait()
	until target
	repeat
		pcall(function()
			dependencies.activatePrompt(target.InteractPrompt)
		end)
		scheduler.wait(0.2)
	until water.Value >= water.MaxValue * 0.75
end

local function submitMaximum(dependencies)
	local prompt = dependencies.localPlayer.instance.PlayerGui:FindFirstChild("ChoicePrompt")
	if not prompt then
		return false
	end
	local maximum = prompt:GetAttribute("Max")
	local choice = prompt:FindFirstChild("Choice")
	if maximum and choice then
		dependencies.scheduler.spawn(function()
			pcall(function()
				choice:InvokeServer(maximum)
			end)
		end)
		return true
	end
	return false
end

local function returnToMenu(dependencies)
	local instance = dependencies.localPlayer.instance
	local startedAt = dependencies.clock()
	while instance.Character and dependencies.clock() - startedAt < 15 do
		pcall(function()
			dependencies.services.ReplicatedStorage.Requests.ReturnToMenu:FireServer()
		end)
		dependencies.game:GetService("RunService").PreRender:Wait()
		local prompt = instance.PlayerGui:FindFirstChild("ChoicePrompt")
		if prompt then
			pcall(function()
				prompt.Enabled = false
			end)
			pcall(function()
				prompt.Choice:FireServer(true)
			end)
		end
		pcall(function()
			dependencies.services.ReplicatedStorage.Requests.TeleportFailed:FireServer()
		end)
	end
end

local function bankRelics(dependencies, machine)
	local route = dependencies.route
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local banker = dependencies.workspace.NPCs:WaitForChild("Banker")
	pcall(function()
		route:player_safe_tween(banker.HumanoidRootPart.CFrame * dependencies.CFrame.new(0, -6, 0), 150)
	end)
	pcall(function()
		player.root_part.CFrame = banker.HumanoidRootPart.CFrame * dependencies.CFrame.new(0, -6, 0)
	end)
	local openedAt = dependencies.clock()
	repeat
		local dialogue = player.instance.PlayerGui:FindFirstChild("DialogueGui")
		if dialogue and dialogue.Enabled then
			dependencies.services.ReplicatedStorage.Requests.SendDialogue:FireServer({
				choice = "Can I access my account?",
			})
		else
			dependencies.activatePrompt(banker.InteractPrompt)
		end
		scheduler.wait(0.5)
	until player.instance.PlayerGui:FindFirstChild("BankGui") or dependencies.clock() - openedAt > 15
	local bank = player.instance.PlayerGui:FindFirstChild("BankGui")
	local items = dependencies.options.relic_farm_bank_items
	if bank and items then
		for name, selected in items.Value do
			if selected and route.cnt(name) >= 25 then
				local attempts = 0
				while route.cnt(name) > 0 and attempts < 6 do
					attempts += 1
					local previousCount = route.cnt(name)
					local deposit = {}
					for _, item in player.instance.Backpack:GetChildren() do
						if item.Name == name then
							table.insert(deposit, item)
						end
					end
					if #deposit == 0 then
						break
					end
					bank:WaitForChild("Choice"):FireServer("deposit", deposit)
					local submittedAt = dependencies.clock()
					repeat
						if route.ful() then
							pcall(function()
								dependencies.logger:short_notify("Bank full, Titus farm stopped.")
							end)
							pcall(function()
								dependencies.automation:set("auto_titus", false)
							end)
							route.mnu()
							return
						end
						route.sub()
						scheduler.wait(0.3)
					until route.cnt(name) < previousCount or dependencies.clock() - submittedAt > 8
				end
			end
		end
	end
	machine:continuation()
end

local handleFragments
do
	local reportCycle = echoCycle.reportCycle
	handleFragments = function(dependencies, machine, echoFarm)
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local workspace = dependencies.workspace
		local route = dependencies.route
		local persistentData = dependencies.persistentData

		local function finishCycle()
			local target = (workspace.NPCs.Self:GetPivot() - dependencies.Vector3.new(0, 15.7, 0))
				* dependencies.CFrame.Angles(math.pi, math.pi / 2, math.pi)
			if route.playerCheck(200, target.Position) then
				route.serverHop()
				while scheduler.wait() do
				end
			end
			player.root_part.CFrame = target
			local slot = player.instance:GetAttribute("DataSlot") or "A"
			dependencies.queueSlotWipe(string.format("%s", slot))
			local scoreRemote =
				dependencies.services.ReplicatedStorage:WaitForChild("Requests"):WaitForChild("GetScore")
			scoreRemote.OnClientEvent:Connect(function(score)
				local previousWipe
				if not echoFarm then
					previousWipe = persistentData:get("wiped_at", nil)
				end
				local wipedAt = dependencies.clock()
				persistentData:set(
					"echoes_gained",
					persistentData:get("echoes_gained", 0) + (score and typeof(score) == "table" and score.Echoes or 0)
				)
				persistentData:set("cycle_count", persistentData:get("cycle_count", 0) + 1)
				persistentData:set("wiped_at", wipedAt)
				if not echoFarm then
					scheduler.spawn(pcall, function()
						if not previousWipe or not dependencies.cycleReportsEnabled then
							return
						end
						scheduler.spawn(xpcall, function()
							reportCycle(dependencies, previousWipe, wipedAt, score)
						end, dependencies.warn)
					end)
				end
				scoreRemote:FireServer()
			end)
			while scheduler.wait() do
				player.root_part.CFrame = target
				dependencies.activatePrompt(
					workspace:WaitForChild("NPCs"):WaitForChild("Self"):WaitForChild("InteractPrompt")
				)
				dependencies.game
					:GetService("ReplicatedStorage")
					:WaitForChild("Requests")
					:WaitForChild("SendDialogue")
					:FireServer({
						choice = "[The End]",
					})
			end
		end

		if echoFarm then
			scheduler.delay(40, function()
				machine.serverHop()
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
		else
			xpcall(function()
				finishCycle()
			end, function()
				if not workspace.NPCs:FindFirstChild("Self") then
					dependencies.requireModule("af24514f13d3311668698b6f7")()
					repeat
						scheduler.wait()
					until player.character
					repeat
						scheduler.wait()
					until workspace.NPCs:FindFirstChild("Self")
				end
				finishCycle()
			end)
		end
	end
end

local createStatisticsUI
do
	local createUI = echoCycle.createStatisticsUI
	createStatisticsUI = function(dependencies)
		return createUI(dependencies, "Titus Echo Farm")
	end
end

local runEchoStatistics
do
	local createUI = createStatisticsUI
	local updateStatistics = echoCycle.updateStatistics
	runEchoStatistics = function(dependencies)
		local scheduler = dependencies.scheduler
		if dependencies.toggles.chime_safety then
			dependencies.toggles.chime_safety:SetValue(false)
		end
		scheduler.spawn(xpcall, function()
			repeat
				scheduler.wait(0.1)
			until dependencies.options and dependencies.options.loot_options
		end, dependencies.warn)
		local ui = createUI(dependencies)
		updateStatistics(dependencies, ui)
	end
end

local function prepareEchoRealm(dependencies)
	local player = dependencies.localPlayer.instance
	if not player:HasTag("CharacterCreation") then
		player:AddTag("CharacterCreation")
	end
	local function markDepths()
		dependencies.requireGameModule(dependencies.services.ReplicatedStorage.Info.RealmInfo).IsDepths = true
	end
	pcall(markDepths)
	while dependencies.scheduler.wait(5) do
		pcall(markDepths)
	end
end

local definitions = runtime.definitions
local createNavigation = navigation
local createHandlers = stateHandlers
return function(dependencies, echoFarm)
	local context = setmetatable({}, { __index = dependencies })
	local class = dependencies.requireModule("a4bfa76c3d9160486756af2c5")
	local definition = if echoFarm then definitions.TitusEchoes else definitions.Titus
	local variant = if echoFarm then "echoes" else "relics"
	local route = createNavigation(context, echoFarm)
	context.route = route
	context.prepareEchoRealm = function()
		prepareEchoRealm(context)
	end

	function route:enterDungeon()
		return enterDungeon[variant](self, context)
	end
	function route:attachToTitus()
		return attachToTitus(self, context)
	end
	function route:grabChest()
		return grabChest[variant](self, context)
	end
	function route:runDungeon()
		return runDungeon[variant](self, context)
	end
	if echoFarm then
		function route:getechoes()
			return getEchoes(context)
		end
	else
		route.bnk = 0
		function route.find_chests(distance)
			return findChests(distance, context)
		end
		function route.get_nearest_banker()
			return findNearestBanker(context)
		end
		function route.need_food()
			return inventory.needsFood(context)
		end
		function route.cnt(name)
			return inventory.count(name, context)
		end
		function route.sub()
			return submitMaximum(context)
		end
		function route.ful()
			return inventory.isBankFull(context)
		end
		function route.mnu()
			return returnToMenu(context)
		end
		function route:refillfood()
			return refillWater(self, context)
		end
	end

	local callbacks = createHandlers(context, echoFarm)
	function callbacks.onenter_handle_fragments(machine)
		return handleFragments(context, machine, echoFarm)
	end
	if not echoFarm then
		function callbacks.onenter_bank_relics(machine)
			return bankRelics(context, machine)
		end
	end
	local events = {}
	for index, event in definition.events do
		events[index] = table.clone(event)
	end
	local config = {
		persistent_data_store = definition.id .. "_store",
		persistent_data_flag = definition.id,
		id = definition.id,
		state_machine = dependencies.StateMachine.create({
			initial = definition.initial,
			events = events,
			callbacks = callbacks,
		}),
		features = table.clone(definition.features),
		character_creator_handler_used = true,
		character_creator_handler_opts = { gamemode = "Pathfinder", origin = "Merit", attributes = "Random" },
	}
	context.machine = config.state_machine
	if echoFarm then
		config.rand_attunement = true
		config.character_creator_handler_opts.weapon = "Sword"
		config.character_creator_handler_opts.modifiers = { "All" }
		config.on_run = function()
			runEchoStatistics(context)
		end
	end
	context.farm = class:construct(config)
	return context.farm
end
