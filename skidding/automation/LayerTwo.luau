local runtime = require("./shared/Runtime")

local function routeHelpers(dependencies)
	local player = dependencies.localPlayer
	local workspace = dependencies.workspace
	local route = {}

	function route.avatar_exists()
		for _, character in workspace.Live:GetChildren() do
			if character.Name:match(".avatar") then
				return true
			end
		end
		return false
	end

	function route.player_near()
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

	function route:get_position(object)
		if object:IsA("BasePart") then
			return object.Position
		elseif object:IsA("Model") then
			if object.GetPivot then
				return object:GetPivot().Position
			elseif object.PrimaryPart then
				return object.PrimaryPart.Position
			end
			dependencies.warn("model or pivot not available")
		elseif object:IsA("ObjectValue") and object.Value then
			return self:get_position(object.Value)
		end
		return nil
	end

	function route:get_nearest(objects, predicate)
		local nearest, distance = nil, 9000000000
		for _, object in pairs(objects) do
			if predicate(object) then
				local currentDistance = (self:get_position(object) - player.root_part.Position).Magnitude
				if currentDistance < distance then
					nearest = object
					distance = (self:get_position(object) - player.root_part.Position).Magnitude
				end
			end
		end
		return nearest
	end

	function route.get_nearest_bonespear()
		local nearest
		for _, object in workspace.Thrown:GetChildren() do
			if not object.Name:match("BoneSpear") or not object:FindFirstChild("InteractPrompt") then
				continue
			end
			if nearest == nil then
				nearest = object
			elseif nearest then
				local nearestDistance = (player.root_part.Position - nearest.Position).Magnitude
				local distance = (player.root_part.Position - object.Position).Magnitude
				if distance < nearestDistance then
					nearest = object
				end
			end
		end
		return nearest
	end

	function route.found_flying_bonespear()
		for _, object in workspace.Thrown:GetChildren() do
			if object.Name:match("BoneSpear") and not object:FindFirstChild("InteractPrompt") then
				return true
			end
		end
		return false
	end

	function route.get_nearest_altar()
		local nearest
		local room = workspace.TrueAvatarBossRoom
		local function scan(floor, thirdFloor)
			local finished = true
			for _, altar in floor:GetChildren() do
				if not altar.Name:match("Altar") or altar:FindFirstChild("BoneSpear") then
					continue
				end
				finished = false
				if thirdFloor then
					dependencies.state.floorThreeDone = false
				end
				if nearest == nil then
					nearest = altar
				else
					local nearestDistance = (player.root_part.Position - nearest:GetPivot().Position).Magnitude
					local distance = (player.root_part.Position - altar:GetPivot().Position).Magnitude
					if distance < nearestDistance then
						nearest = altar
					end
				end
			end
			return finished
		end
		local secondFloorFinished = true
		if scan(room.Floor1Stuff, false) then
			secondFloorFinished = scan(room.Floor2Stuff, false)
		end
		if secondFloorFinished then
			scan(room.Floor3Stuff, true)
		end
		return nearest
	end

	function route.get_blood_jar(character)
		local root = character:FindFirstChild("HumanoidRootPart")
		if not root then
			return nil
		end
		local jar = root:FindFirstChild("BloodJar")
		if jar and jar.Value then
			return jar.Value
		end
		return nil
	end

	function route.m1_hold(held)
		dependencies.features.m1_hold.held = not not held
	end

	function route.temp_tween(target, speed)
		dependencies.Tween.new(target, true, speed).wait()
	end

	function route.ready_weapon()
		player.character:FindFirstChild("CharacterHandler").Requests.DrawWeapon:FireServer(true)
	end

	function route.server_hop()
		dependencies.serverUtility:hop(player.instance:GetAttribute("DataSlot"), true, true)
	end

	function route.send_dialogue(choice, exiting)
		local message = if exiting then { exit = true } else { choice = choice }
		dependencies.game
			:GetService("ReplicatedStorage")
			:WaitForChild("Requests")
			:WaitForChild("SendDialogue")
			:FireServer(message)
		if not exiting then
			dependencies.scheduler.wait(0.5)
		end
	end

	function route.detect_bomb_fully_charged()
		while dependencies.scheduler.wait() do
			local count = 0
			for _, object in workspace.Thrown:GetChildren() do
				if object.Name:lower():find("bombspec") then
					count += 1
				end
			end
			if count > 7 then
				return
			end
		end
	end

	function route.detect_bomb_fired()
		while dependencies.scheduler.wait() do
			local count = 0
			for _, object in workspace.Thrown:GetChildren() do
				if object.Name:lower():find("bombspec") then
					count += 1
				end
			end
			if count <= 5 then
				return
			end
		end
	end

	function route.get_highest_point()
		local params = dependencies.RaycastParams.new()
		params.FilterDescendantsInstances = { workspace.Live, workspace.NPCs }
		params.FilterType = dependencies.Enum.RaycastFilterType.Blacklist
		local result = workspace:Raycast(
			dependencies.Vector3.new(player.root_part.Position.X, 5000, player.root_part.Position.Z),
			dependencies.Vector3.new(0, -10000, 0),
			params
		)
		if not result or not result.Instance then
			return 50000
		end
		return result.Position.Y + 1.3
	end

	return route
end

local function stateHandlers(dependencies)
	local route = dependencies.route
	local player = dependencies.localPlayer
	local inOverworld = dependencies.inOverworld
	local inDepths = dependencies.inDepths
	local handlers = {}

	function handlers.onenter_check_area(machine)
		if inOverworld then
			machine:todepths()
			return
		end
		pcall(function()
			if player.instance:GetAttribute("Dungeon"):match("Layer2Floor1") then
				machine:floorone()
			end
		end)
		pcall(function()
			if player.instance:GetAttribute("Dungeon"):match("Layer2Floor2") then
				machine:floortwo()
			end
		end)
		if inDepths then
			machine:depths()
			return
		end
		pcall(function()
			player.instance:GetAttribute("CurrentArea"):match("Fragments of Self")
		end)
	end

	function handlers.onenter_to_layer_two_floor_one()
		if dependencies.persistentData:get("auto_layertwo_allow_loops") then
			return route:go_to_layer_two()
		end
		dependencies.automation:set("auto_layertwo", false)
		dependencies.persistentData:wipe()
		player.instance:Kick("Escaped layer 2 successfully - You are in scyphozia/l1f1/depths.")
		dependencies.environment.dont_auto_hop_pls = true
	end

	function handlers.onenter_floor_one()
		route:floorone()
	end

	function handlers.onenter_floor_two()
		route:floortwo()
	end

	function handlers.notAllowed()
		local denied = not dependencies.flags.auto_parry
		if denied then
			dependencies.scheduler.delay(1, function()
				dependencies.logger:notify_sound(
					"Skipped running Auto L2 because Auto Parry is not on, Please setup auto parry on your auto load configuration."
				)
			end)
		end
		return denied
	end

	return handlers
end

local chests
do
	local Chests = {}

	function Chests.grabTarget(route, dependencies, chest)
		if chest == nil then
			for _, candidate in pairs(dependencies.workspace.Thrown:GetChildren()) do
				if candidate:FindFirstChild("Lid") then
					chest = candidate
					break
				end
			end
			if chest == nil then
				return
			end
		end
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		route.temp_tween(chest.Lid.CFrame, 170)
		local elapsed = 0
		repeat
			scheduler.wait(0.1)
			pcall(function()
				dependencies.activatePrompt(chest:FindFirstChildWhichIsA("ProximityPrompt"))
			end)
			pcall(function()
				route.temp_tween(chest.Lid.CFrame, 170)
			end)
			elapsed += 0.1
		until player.instance.PlayerGui:FindFirstChild("ChoicePrompt") or elapsed >= 3
		elapsed = 0
		repeat
			scheduler.wait(0.1)
			elapsed += 0.1
		until not player.instance.PlayerGui:FindFirstChild("ChoicePrompt") or elapsed >= 3
	end

	function Chests.grabNearest(route, dependencies)
		local nearest
		local player = dependencies.localPlayer
		for _, chest in dependencies.workspace.Thrown:GetChildren() do
			if not chest:FindFirstChild("Lid") then
				continue
			end
			if not nearest then
				nearest = chest
			elseif nearest then
				local nearestDistance = (player.root_part.Position - nearest.Lid.Position).Magnitude
				local distance = (player.root_part.Position - chest.Lid.Position).Magnitude
				if distance < nearestDistance then
					nearest = chest
				end
			end
		end
		if nearest then
			route:grab_target_chest(nearest)
		end
	end

	chests = Chests
end

local function enterLayerTwo(route, dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local clock = dependencies.clock
	local function findPlane()
		local nearest, distance = nil, 9000000000
		for _, plane in dependencies.workspace:QueryDescendants("#KillPlane") do
			dependencies.print(plane)
			local currentDistance = (plane.Position - player.root_part.Position).Magnitude
			if currentDistance < distance then
				nearest = plane
				distance = currentDistance
			end
		end
		return nearest
	end
	if dependencies.flags.no_kill_bricks then
		dependencies.toggles.no_kill_bricks:SetValue(false)
	end
	if player.humanoid.Health <= player.humanoid.MaxHealth / 2 then
		return player.instance:Kick("Too low of health.")
	end
	local startedAt = clock()
	local plane = findPlane()
	repeat
		plane = findPlane()
		scheduler.wait()
	until plane or clock() - startedAt > 15
	scheduler.spawn(function()
		while scheduler.wait() do
			if route.player_near() then
				route.server_hop()
			end
		end
	end)
	dependencies.toggles.fly:SetValue(false)
	local movement
	while clock() - startedAt < 60 do
		if not plane then
			break
		end
		if movement then
			movement.stop()
		end
		movement = dependencies.Tween.new(plane.CFrame, false, 200)
		player.root_part.Velocity = dependencies.Vector3.new(0, -999, 0)
		scheduler.wait()
	end
	return player.instance:Kick("Failed to enter plane somehow.")
end

local function handleMedallions(route, dependencies)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local function interact(npc)
		repeat
			pcall(function()
				dependencies.activatePrompt(npc.InteractPrompt)
			end)
			scheduler.wait(0.5)
		until player.instance.PlayerGui.DialogueGui.Enabled
	end
	local medallions = player.instance.PlayerGui.CurrencyGui.CurrencyFrame:FindFirstChild("KyrsanMedallions")
	local amount = medallions and medallions.Amount
	if not amount or tonumber(amount.Text) < 5 then
		return
	end
	repeat
		scheduler.wait()
	until player.character
	local function destination()
		return dependencies.CFrame.new(
			5211.48926,
			-1889.79028,
			-498.766296,
			-0.0895125493,
			0.000309288444,
			0.995985627,
			1.03505154e-05,
			0.99999994,
			-0.000309604802,
			-0.995985687,
			-1.74045508e-05,
			-0.0895125493
		)
	end
	dependencies.safeNavigation:PlayerSafeTween(destination(), 250, dependencies.random(3000, 4000))
	local monitor = scheduler.spawn(function()
		while scheduler.wait() do
			if dependencies.safeNavigation:PlayerNear(300) then
				dependencies.actions:ServerHop()
			end
		end
	end)
	scheduler.wait(1)
	local npc = dependencies.workspace.NPCs:FindFirstChild("Klaris")
	repeat
		dependencies.Tween.new(destination(), true, 175).wait()
		npc = dependencies.workspace.NPCs:FindFirstChild("Klaris")
		scheduler.wait()
	until npc
	interact(npc)
	route.send_dialogue("Why do you need competent people?", nil)
	route.send_dialogue("So where does that leave me?", nil)
	route.send_dialogue("Light Hook? What's that?", nil)
	route.send_dialogue(nil, true)
	scheduler.wait(0.5)
	interact(npc)
	route.send_dialogue("What do you have to offer?", nil)
	route.send_dialogue("What can you offer for Medallions?")
	local function waitForShop()
		repeat
			scheduler.wait()
		until player.instance.PlayerGui.DialogueGui.DialogueExtents.ShopFrame.Visible
			and player.instance.PlayerGui.DialogueGui.DialogueExtents.ShopFrame:FindFirstChild(
				"Category_Medallion Exchange"
			)
	end
	waitForShop()
	repeat
		local knowledgeFull = tonumber(player.instance.PlayerGui.CurrencyGui.CurrencyFrame.ShrinePoints.Amount.Text)
			>= 999
		if not knowledgeFull then
			route.send_dialogue("Knowledge [1 Medallion]")
			route.send_dialogue(100)
			route.send_dialogue(nil, true)
			scheduler.wait(0.5)
			interact(npc)
			route.send_dialogue("What do you have to offer?")
			route.send_dialogue("What can you offer for Medallions?")
			waitForShop()
		elseif knowledgeFull then
			local items = { ".EnchantStone", ".EnchantGrease" }
			local choice = items[dependencies.random(1, 2)]
			dependencies.game
				:GetService("ReplicatedStorage")
				:WaitForChild("Requests")
				:WaitForChild("SendDialogue")
				:FireServer({ shopchoice = choice })
			scheduler.wait(0.5)
		end
		scheduler.wait()
	until not medallions.Parent or tonumber(amount.Text) < 5
	scheduler.wait(0.5)
	route.send_dialogue(nil, true)
	pcall(function()
		scheduler.cancel(monitor)
	end)
end

local function openDoor(route, dependencies)
	local world = dependencies.workspace
	local tween = dependencies.Tween
	local player = dependencies.localPlayer

	dependencies.actions:ReadyWeapon(true)

	repeat
		pcall(function()
			tween.new(world.NPCs:FindFirstChild("TheKey"):GetPivot(), true, 175).wait()
		end)
		pcall(function()
			dependencies.activatePrompt(world.NPCs.TheKey.InteractPrompt)
		end)
		dependencies.scheduler.wait(0.5)
	until player.instance.PlayerGui.DialogueGui.Enabled

	route.send_dialogue(nil, true)
	tween.new(world.NPCs:FindFirstChild("TheDoor"):GetPivot(), true, 175).wait()

	repeat
		pcall(function()
			dependencies.activatePrompt(world.NPCs:FindFirstChild("TheDoor").InteractPrompt)
		end)
		dependencies.scheduler.wait(0.5)
	until player.instance.PlayerGui.DialogueGui.Enabled

	route.send_dialogue(nil, true)
end

local function restartGenerator(route, dependencies)
	dependencies.Tween.new(dependencies.CFrame.new(-5555, 529, -6475), true, 175).wait()

	repeat
		dependencies.scheduler.wait(0.5)
		pcall(function()
			dependencies.activatePrompt(dependencies.workspace.NPCs.TheGenerator.InteractPrompt)
		end)
	until dependencies.localPlayer.instance.PlayerGui.DialogueGui.Enabled

	route.send_dialogue("[Restart it]")
	route.send_dialogue(nil, true)
end

local function findBurnOff(dependencies)
	local nearest
	local player = dependencies.localPlayer
	for _, object in dependencies.workspace.Layer2Floor1:GetChildren() do
		if not object:IsA("Model") or not object:FindFirstChild("BurnOff") then
			continue
		end
		if not object.BurnOff:FindFirstChild("InteractPrompt") then
			continue
		end
		if not nearest then
			nearest = object.BurnOff
		else
			local nearestDistance = (player.root_part.Position - nearest.Position).Magnitude
			local distance = (player.root_part.Position - object.BurnOff.Position).Magnitude
			if distance < nearestDistance then
				nearest = object.BurnOff
			end
		end
	end
	return nearest
end

local floorOneStages
do
	local FloorOneStages = {}

	function FloorOneStages.crossBonekeeperBridge(dependencies)
		local Tween = dependencies.Tween
		local CFrame = dependencies.CFrame
		local workspace = dependencies.workspace
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local approach = CFrame.new(-5747, 459, -6357)
		Tween.new(CFrame.new(-4954, 531, -6130), true, 200).wait()
		Tween.new(CFrame.new(-4954, 531, -6130), true, 200).wait()
		Tween.new(CFrame.new(-5452, 494, -6609), true, 175).wait()
		Tween.new(approach, true, 175).wait()
		dependencies.toggles.void_mobs:SetValue(true)
		local mob
		repeat
			Tween.new(CFrame.new(-5889, 459, -6308), true, 175).wait()
			for _, character in workspace.Live:GetChildren() do
				if character == player.character or not character.Name:find(".boneboy") then
					continue
				end
				if not character:FindFirstChild("Target") or not character.Target.Value then
					continue
				end
				mob = character
			end
			if not mob then
				Tween.new(CFrame.new(-5747, 459, -6357), true, 175).wait()
			end
			scheduler.wait()
		until mob
		Tween.new(CFrame.new(-5745, 469, -6444), true, 175).wait()
		repeat
			scheduler.wait()
		until not workspace.EncounterTriggers:FindFirstChild("BonekeeperBridge")
			or workspace.EncounterTriggers:FindFirstChild("BoneKeeperBridge")
				and not workspace.EncounterTriggers.BoneKeeperBridge:FindFirstChild("Barrier")
	end

	function FloorOneStages.findChaser(dependencies)
		local Tween = dependencies.Tween
		local CFrame = dependencies.CFrame
		local workspace = dependencies.workspace
		local player = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		repeat
			Tween.new(CFrame.new(-5898, 479, -5921), true, 175).wait()
			local burnOff = findBurnOff(dependencies)
			pcall(function()
				dependencies.activatePrompt(burnOff.InteractPrompt)
			end)
			scheduler.wait(1)
		until not player.character.Torso:FindFirstChild("NewSnowClump")
		local chaser
		repeat
			Tween.new(CFrame.new(-5361, 285, -4801), true, 175).wait()
			scheduler.wait(1)
			for _, character in workspace.Live:GetChildren() do
				if character ~= player.character and character.Name:find("chaser") then
					chaser = character
					break
				end
			end
			Tween.new(
				CFrame.new(
					-5224.36523,
					194.26561,
					-4633.03223,
					-0.803056717,
					-9.8259835e-20,
					-0.595902622,
					-3.56286109e-20,
					1,
					-1.16878229e-19,
					0.595902622,
					-7.26286614e-20,
					-0.803056717
				),
				true,
				175
			).wait()
			scheduler.wait(1)
		until chaser
		return chaser
	end

	function FloorOneStages.talkToChaser(route, dependencies, chaser)
		dependencies.Tween.new(chaser:GetPivot(), true, 175).wait()
		repeat
			pcall(function()
				dependencies.activatePrompt(chaser.InteractPrompt)
			end)
			dependencies.scheduler.wait(0.5)
		until dependencies.localPlayer.instance.PlayerGui.DialogueGui.Enabled
		route.send_dialogue("Ethiron's Wake?")
		route.send_dialogue("What happened here?")
		route.send_dialogue("They mutinied?")
		route.send_dialogue("The City?")
	end

	function FloorOneStages.collectChaserChest(route, dependencies, position)
		local chest
		repeat
			dependencies.Tween.new(position * dependencies.CFrame.new(0, 40, 0), true, 175).wait()
			for _, object in dependencies.workspace.Thrown:GetChildren() do
				if not object:FindFirstChild("Lid") then
					continue
				end
				if (dependencies.localPlayer.root_part.Position - object.Lid.Position).Magnitude > 400 then
					continue
				end
				chest = object
				break
			end
			dependencies.scheduler.wait()
		until chest
		route:grab_target_chest(chest)
	end

	floorOneStages = FloorOneStages
end

local fightChaser
do
	fightChaser = function(route, dependencies, chaser)
		local player = dependencies.localPlayer
		local workspace = dependencies.workspace
		local scheduler = dependencies.scheduler
		local actions = dependencies.actions
		local clock = dependencies.clock
		local CFrame = dependencies.CFrame
		local Tween = dependencies.Tween
		local position = chaser.HumanoidRootPart.CFrame
		local attackThread
		local cleanedAt = clock()
		local mantraAt = 0
		local movement
		pcall(function()
			repeat
				local jar = route.get_blood_jar(chaser)
				local attackSound = chaser.HumanoidRootPart:FindFirstChild("REP_SOUND_10463439228")
				local ring = chaser.HumanoidRootPart:FindFirstChild("TelegraphAttach")
				if ring then
					ring = chaser.HumanoidRootPart.TelegraphAttach:FindFirstChild("Ring")
				end
				if clock() - cleanedAt >= 250 and player.character.Torso:FindFirstChild("NewSnowClump") then
					actions:Auto_M1(false)
					repeat
						Tween.new(CFrame.new(-5898, 479, -5921), true, 135).wait()
						local burnOff = findBurnOff(dependencies)
						pcall(function()
							dependencies.activatePrompt(burnOff.InteractPrompt)
						end)
						scheduler.wait(1)
					until not player.character.Torso:FindFirstChild("NewSnowClump")
					cleanedAt = clock()
				end
				local spikes = false
				for _, object in workspace.SpecialSpikeTrap:GetChildren() do
					if not object.Name:match("SpikeMod") or not object:FindFirstChild("Stalagmite") then
						continue
					end
					if #object.Stalagmite:GetChildren() > 0 then
						spikes = true
					end
				end
				dependencies.features.void_mobs.let_me_void_chaser = true
				if chaser.Parent ~= nil then
					local voidChaser = dependencies.persistentData:get("auto_layertwo_void_chaser", false)
					dependencies.toggles.void_mobs:SetValue(voidChaser and attackSound)
					if jar and not ring and not spikes then
						Tween.new(CFrame.new(route:get_position(jar)), true, 125).wait()
						actions:Auto_M1(true)
						scheduler.wait(0.1)
						actions:Auto_M1(false)
						scheduler.wait(0.1)
					elseif attackSound then
						if voidChaser then
							actions:Auto_M1(clock() - mantraAt > 2 and clock() - mantraAt < 3)
						else
							actions:Auto_M1(true)
						end
						attackThread = scheduler.spawn(function()
							while chaser.Parent ~= nil and scheduler.wait() do
								if chaser.Parent == nil or not chaser:FindFirstChild("HumanoidRootPart") then
									return
								end
								local target = chaser.HumanoidRootPart.CFrame
									* CFrame.new(0, -5, 0)
									* CFrame.Angles(math.pi / 2, 0, 0)
								player.root_part.AssemblyLinearVelocity = dependencies.Vector3.zero
								if target.Y < 20 then
									continue
								end
								if (player.root_part.Position - target.Position).Magnitude > 30 then
									if not movement then
										movement = Tween.new(target, true, 240)
										scheduler.delay(0, function()
											movement.stop()
											movement = nil
										end)
									end
								else
									if voidChaser and clock() - mantraAt > 5 then
										player.character.CharacterHandler.Requests.ActivateMantra:FireServer(
											dependencies.game
												:GetService("Players").LocalPlayer.Backpack
												:FindFirstChild("Mantra:ChokeIce{{Frost Grab}}")
										)
										mantraAt = clock()
									end
									player.root_part.CFrame = target
								end
							end
						end)
						table.insert(dependencies.farm.threads, attackThread)
						repeat
							scheduler.wait()
						until not chaser.HumanoidRootPart:FindFirstChild("REP_SOUND_10463439228")
							or chaser.Parent == nil
						scheduler.wait(0.25)
						pcall(function()
							scheduler.cancel(attackThread)
						end)
					else
						actions:Auto_M1(false)
						Tween.new(CFrame.new(-4523, 745, -5069), true, 125).wait()
					end
				end
				scheduler.wait()
			until chaser.Parent == nil
		end)
		pcall(function()
			scheduler.cancel(attackThread)
		end)
		if movement then
			movement.stop()
		end
		actions:Auto_M1(false)
		return position
	end
end

local function solveTrapdoorPuzzle(dependencies)
	local player = dependencies.localPlayer
	local workspace = dependencies.workspace
	local scheduler = dependencies.scheduler
	local CFrame = dependencies.CFrame
	local Tween = dependencies.Tween
	Tween.new(
		CFrame.new(
			-5538.2334,
			43.929615,
			-5194.18164,
			0.383664161,
			9.29316303e-14,
			-0.923472703,
			-8.4064537e-14,
			1,
			6.57074967e-14,
			0.923472703,
			5.242169e-14,
			0.383664161
		),
		true,
		175
	).wait()
	local shapes = {}
	for _, object in workspace.Layer2Floor1:GetChildren() do
		if not object.Name:match("PuzzlePart") then
			continue
		end
		if not object:FindFirstChild("Requires") then
			continue
		end
		local shape = object:FindFirstChild("Requires").Value
		if shape:match("AShape") then
			shapes.A = object
		elseif shape:match("DShape") then
			shapes.D = object
		elseif shape:match("CShape") then
			shapes.C = object
		elseif shape:match("BShape") then
			shapes.B = object
		end
	end
	repeat
		Tween.new(
			CFrame.new(
				-5579.28174,
				6.74480486,
				-5203.97754,
				0.490061522,
				4.77236426e-19,
				0.871687829,
				-2.21196962e-19,
				1,
				-4.23128888e-19,
				-0.871687829,
				1.4544488e-20,
				0.490061522
			),
			true,
			175
		).wait()
		dependencies.activateTouch(player.root_part, workspace.EncounterTriggers.TrapDoorPuzzle.Spawner, 0)
		dependencies.activateTouch(player.root_part, workspace.EncounterTriggers.TrapDoorPuzzle.Spawner, 1)
		scheduler.wait(1)
		Tween.new(
			CFrame.new(
				-5510.97363,
				5.74480391,
				-5181.09619,
				-0.191880465,
				-1.82673041e-19,
				-0.981418312,
				-1.15571244e-20,
				1,
				-1.83872104e-19,
				0.981418312,
				-2.39390916e-20,
				-0.191880465
			),
			true,
			175
		).wait()
		dependencies.activateTouch(player.root_part, workspace.EncounterTriggers.TrapDoorPuzzle.Spawner, 0)
		dependencies.activateTouch(player.root_part, workspace.EncounterTriggers.TrapDoorPuzzle.Spawner, 1)
		scheduler.wait(1)
	until shapes.A:FindFirstChild("InteractPrompt", true)
	local function rotate(shape, times)
		Tween.new(shape:GetPivot() * CFrame.new(0, 4, 0), true, 175).wait()
		for _ = 1, times do
			repeat
				pcall(function()
					dependencies.activatePrompt(shape:FindFirstChild("InteractPrompt", true))
				end)
				scheduler.wait()
			until shape:FindFirstChild("Shifting", true)
			repeat
				scheduler.wait()
			until not shape:FindFirstChild("Shifting", true)
		end
	end
	rotate(shapes.A, 2)
	rotate(shapes.D, 1)
	rotate(shapes.C, 3)
	rotate(shapes.B, 4)
	Tween.new(workspace.Layer2Floor1.WindPortal.CFrame, true, 175).wait()
	dependencies.activateTouch(player.root_part, workspace.Layer2Floor1.WindPortal, 0)
	dependencies.activateTouch(player.root_part, workspace.Layer2Floor1.WindPortal, 1)
	dependencies.activateTouch(player.root_part, workspace.Layer2Floor1.WindPortal, 0)
	dependencies.activateTouch(player.root_part, workspace.Layer2Floor1.WindPortal, 1)
end

local floorOne
do
	local stages = floorOneStages
	floorOne = function(route, dependencies)
		local preferences = dependencies.persistentData
		local scheduler = dependencies.scheduler
		if
			not preferences:get("auto_layertwo_kill_chaser", false)
			and preferences:get("auto_layertwo_killed_chaser", false)
		then
			solveTrapdoorPuzzle(dependencies)
			while scheduler.wait() do
			end
		end

		openDoor(route, dependencies)
		stages.crossBonekeeperBridge(dependencies)
		restartGenerator(route, dependencies)
		dependencies.toggles.void_mobs:SetValue(false)
		local chaser = stages.findChaser(dependencies)
		stages.talkToChaser(route, dependencies, chaser)
		local position = fightChaser(route, dependencies, chaser)
		stages.collectChaserChest(route, dependencies, position)

		if preferences:get("auto_layertwo_kill_ethiron", false) then
			dependencies.Tween.new(dependencies.workspace.SecondStage, true, 175).wait()
		else
			dependencies.Tween.new(dependencies.workspace.InGameLightHook.CFrame, true, 175).wait()
			while scheduler.wait() do
			end
		end
	end
end

local floorTwoStages
do
	local FloorTwoStages = {}

	function FloorTwoStages.activateObelisks(route, dependencies)
		local collectionService = dependencies.game.CollectionService
		repeat
			local obelisk = route:get_nearest(collectionService:GetTagged("BuzzObelisk"), function(object)
				return object.Name:match("Buzz")
			end)
			if obelisk then
				dependencies.Tween.new(obelisk.CFrame, true, 175).wait()
				pcall(function()
					dependencies.activatePrompt(obelisk.InteractPrompt)
				end)
			end
			dependencies.scheduler.wait()
		until #collectionService:GetTagged("BuzzObelisk") <= 0
	end

	function FloorTwoStages.collectMedallionChests(route, dependencies)
		local player = dependencies.localPlayer
		local currency = player.instance.PlayerGui.CurrencyGui.CurrencyFrame:FindFirstChild("KyrsanMedallions")
		local amount = currency and currency.Amount
		if amount and amount.Text == "250" then
			return
		end
		local chests = {}
		for _, object in dependencies.workspace.Thrown:GetChildren() do
			if object:FindFirstChild("Lid") then
				table.insert(chests, object)
			end
		end
		repeat
			local nearest, nearestIndex
			for index, chest in chests do
				if
					not nearest
					or (player.root_part.Position - nearest.Lid.Position).Magnitude
						> (player.root_part.Position - chest.Lid.Position).Magnitude
				then
					nearest = chest
					nearestIndex = index
				end
			end
			if nearest then
				dependencies.Tween.new(nearest.Lid.CFrame, true, 175).wait()
				route:grab_target_chest(nearest)
				table.remove(chests, nearestIndex)
			end
			dependencies.scheduler.wait()
		until #chests == 0
	end

	function FloorTwoStages.seekPower(route, dependencies)
		local Tween = dependencies.Tween
		local CFrame = dependencies.CFrame
		local npcs = dependencies.workspace.NPCs
		local scheduler = dependencies.scheduler
		local player = dependencies.localPlayer
		Tween.new(
			CFrame.new(
				263.157104,
				1013.80902,
				5536.84668,
				0.984595954,
				2.55551505e-20,
				0.174845025,
				-5.52093428e-20,
				1,
				1.64738719e-19,
				-0.174845025,
				-1.71854152e-19,
				0.984595954
			),
			true,
			175
		).wait()
		local miserables = npcs:FindFirstChild("Miserables")
		repeat
			miserables = npcs:FindFirstChild("Miserables")
			scheduler.wait()
		until miserables
		repeat
			pcall(function()
				dependencies.activatePrompt(miserables.InteractPrompt)
			end)
			scheduler.wait(0.5)
		until player.instance.PlayerGui.DialogueGui.Enabled
		route.send_dialogue("Rose")
		route.send_dialogue("Relax")
		route.send_dialogue("Peace of mind, friend.")
		route.send_dialogue("I seek power in my upcoming battles.")
		route.send_dialogue("I'm interested.")
		route.send_dialogue("Here are the coins.")
		route.send_dialogue(nil, true)
		if dependencies.persistentData:get("auto_layertwo_kill_champion", false) then
			Tween.new(
				CFrame.new(
					1259.44861,
					1189.7738,
					5303.23584,
					0.0604383796,
					0.000191673607,
					0.998171926,
					-0.000752008054,
					0.999999702,
					-0.000146491191,
					-0.998171628,
					-0.00074177963,
					0.0604385063
				),
				true,
				175
			).wait()
			local shrine = npcs:FindFirstChild("Purge Shrine")
			repeat
				shrine = npcs:FindFirstChild("Purge Shrine")
				scheduler.wait()
			until shrine
			repeat
				pcall(function()
					dependencies.activatePrompt(shrine.InteractPrompt)
				end)
				scheduler.wait(0.5)
			until player.instance.PlayerGui.DialogueGui.Enabled
			route.send_dialogue("[Call out]")
			route.send_dialogue(nil, true)
		end
	end

	function FloorTwoStages.summonEthiron(route, dependencies)
		local Tween = dependencies.Tween
		local npcs = dependencies.workspace.NPCs
		Tween.new(dependencies.CFrame.new(787.787598, 1311.22559, 7324.95801), true, 175).wait()
		Tween.new(npcs.EthironSummonPodium:GetPivot(), true, 175).wait()
		repeat
			pcall(function()
				dependencies.activatePrompt(npcs.EthironSummonPodium.InteractPrompt)
			end)
			dependencies.scheduler.wait(0.5)
		until dependencies.localPlayer.instance.PlayerGui.DialogueGui.Enabled
		route.send_dialogue("[Resist it]")
		route.send_dialogue("[Resist further]")
		route.send_dialogue("[Resist with all that you are]")
		route.send_dialogue("[Breathe out]")
	end

	function FloorTwoStages.collectEthironChest(route, dependencies)
		dependencies.Tween.new(dependencies.CFrame.new(791.660889, 563.343811, 7120.29248), true, 175).wait()
		route:grab_nearest_chest()
	end

	function FloorTwoStages.waitForChampion(route, dependencies)
		if not dependencies.persistentData:get("auto_layertwo_kill_champion", false) then
			return
		end
		while dependencies.scheduler.wait() do
		end
	end

	function FloorTwoStages.finish() end

	floorTwoStages = FloorTwoStages
end

local ethironEvents
do
	local EthironEvents = {}

	function EthironEvents.bomb(route, dependencies, state, object)
		if not object.Name:lower():find("bombcharge") or not route.avatar_exists() then
			return
		end
		state.bombActive = true
		if state.moving then
			repeat
				dependencies.scheduler.wait()
			until not state.moving
		end
		dependencies.Tween.new(dependencies.CFrame.new(787.787598, 1380, 7324.95801), true, 175).wait()
		route.detect_bomb_fully_charged()
		route.detect_bomb_fired()
		dependencies.Tween.new(dependencies.CFrame.new(774.600281, 2000, 7465.85791), true, 175).wait()
		state.bombActive = false
	end

	function EthironEvents.animation(route, dependencies, state, track)
		if track.Animation.AnimationId:match("rbxassetid://10880826811") then
			state.vulnerable = true
		end
		if track.Animation.AnimationId:match("rbxassetid://10978735338") then
			state.vulnerable = false
		end
	end

	ethironEvents = EthironEvents
end

local function ethironCombat(route, dependencies, state)
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local Tween = dependencies.Tween
	local CFrame = dependencies.CFrame
	local actions = dependencies.actions
	repeat
		local spear = route.get_nearest_bonespear()
		local altar = route.get_nearest_altar()
		if player.humanoid.Health <= player.humanoid.MaxHealth * 0.25 then
			repeat
				if not state.bombActive then
					Tween.new(CFrame.new(774.600281, 1380, 7465.85791), true, 175).wait()
				end
				scheduler.wait()
			until player.humanoid.Health >= player.humanoid.MaxHealth * 0.25
		elseif state.bombActive then
			scheduler.wait()
		else
			if
				(spear and altar and not route.found_flying_bonespear())
				or (altar and player.character:FindFirstChild("BoneSpear"))
			then
				if
					not state.bombActive
					and not player.character:FindFirstChild("BoneSpear")
					and player.humanoid.Health > player.humanoid.MaxHealth * 0.4
				then
					state.moving = true
					repeat
						pcall(function()
							Tween.new(spear.CFrame, true, 175).wait()
						end)
						pcall(function()
							dependencies.activatePrompt(spear.InteractPrompt)
						end)
						scheduler.wait()
					until spear == nil
						or spear.Parent == nil
						or player.character:FindFirstChild("BoneSpear")
						or state.bombActive
						or player.humanoid.Health <= player.humanoid.MaxHealth * 0.4
				end
				if
					not state.bombActive
					and player.character:FindFirstChild("BoneSpear")
					and player.humanoid.Health > player.humanoid.MaxHealth * 0.4
				then
					state.moving = true
					repeat
						pcall(function()
							Tween.new(altar:GetPivot(), true, 175).wait()
						end)
						pcall(function()
							dependencies.activatePrompt(altar.InteractPrompt)
						end)
						scheduler.wait()
					until not player.character:FindFirstChild("BoneSpear")
						or state.bombActive
						or player.humanoid.Health <= player.humanoid.MaxHealth * 0.4
				end
				state.moving = false
			elseif state.vulnerable and not route.found_flying_bonespear() then
				repeat
					state.moving = true
					Tween.new(state.boss.Head.CFrame * CFrame.new(0, -5, 0), true, 175).wait()
					state.moving = false
					actions:Auto_M1(true)
					scheduler.wait()
				until not state.vulnerable or player.humanoid.Health <= player.humanoid.MaxHealth * 0.4
				actions:Auto_M1(false)
			else
				state.moving = true
				Tween.new(state.headFrame * CFrame.new(0, 150, 0), true, 175).wait()
				state.moving = false
			end
		end
		scheduler.wait()
	until state.boss.Parent == nil
end

local fightEthiron
do
	local events = ethironEvents
	local combat = ethironCombat
	fightEthiron = function(route, dependencies)
		local workspace = dependencies.workspace
		local scheduler = dependencies.scheduler
		local state = { bombActive = false, moving = false, vulnerable = false }
		workspace.DescendantAdded:Connect(function(object)
			events.bomb(route, dependencies, state, object)
		end)

		repeat
			for _, character in workspace.Live:GetChildren() do
				if character.Name:find(".avatar") then
					state.boss = character
					break
				end
			end
			scheduler.wait()
		until state.boss

		repeat
			pcall(function()
				state.headFrame = state.boss:FindFirstChild("Head").CFrame
			end)
			scheduler.wait()
		until state.headFrame

		state.boss.Humanoid.Animator.AnimationPlayed:Connect(function(track)
			events.animation(route, dependencies, state, track)
		end)
		repeat
			xpcall(function()
				combat(route, dependencies, state)
			end, dependencies.logger.log)
			scheduler.wait()
		until state.boss.Parent == nil
		dependencies.actions:Auto_M1(false)
	end
end

local floorTwo
do
	local stages = floorTwoStages
	floorTwo = function(route, dependencies)
		dependencies.actions:ReadyWeapon(true)
		stages.activateObelisks(route, dependencies)
		stages.collectMedallionChests(route, dependencies)
		stages.seekPower(route, dependencies)
		stages.summonEthiron(route, dependencies)
		fightEthiron(route, dependencies)
		stages.collectEthironChest(route, dependencies)
		stages.waitForChampion(route, dependencies)
		stages.finish()
		dependencies.Tween.new(dependencies.CFrame.new(944.20166, 850.517029, 4173.19775), true, 175).wait()
		dependencies.activateTouch(dependencies.localPlayer.root_part, dependencies.workspace.InGameLightHook, 0)
		dependencies.activateTouch(dependencies.localPlayer.root_part, dependencies.workspace.InGameLightHook, 1)
		dependencies.activateTouch(dependencies.localPlayer.root_part, dependencies.workspace.InGameLightHook, 0)
		dependencies.activateTouch(dependencies.localPlayer.root_part, dependencies.workspace.InGameLightHook, 1)
	end
end

local definitions = runtime.definitions
local createRoute = routeHelpers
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
	context.actions = dependencies.requireModule("a23ab92a197d2e97d690a87e9")
	context.safeNavigation = dependencies.requireModule("a4f663040b60e6abe76c025f8")
	local class = dependencies.requireModule("a4bfa76c3d9160486756af2c5")
	local route = createRoute(context)
	context.route = route
	function route:grab_target_chest(chest)
		return chests.grabTarget(self, context, chest)
	end
	function route:grab_nearest_chest()
		return chests.grabNearest(self, context)
	end
	function route:handle_medallions()
		return handleMedallions(self, context)
	end
	function route:floorone()
		return floorOne(self, context)
	end
	function route:floortwo()
		return floorTwo(self, context)
	end
	function route:go_to_layer_two()
		return enterLayerTwo(self, context)
	end
	local definition = definitions.LayerTwo
	local handlers = createHandlers(context)
	local events = {}
	for index, event in definition.events do
		events[index] = table.clone(event)
	end
	context.farm = class:construct({
		persistent_data_store = definition.id .. "_store",
		persistent_data_flag = definition.id,
		id = definition.id,
		state_machine = dependencies.StateMachine.create({
			initial = definition.initial,
			events = events,
			callbacks = {
				onenter_check_area = handlers.onenter_check_area,
				onenter_to_layer_two_floor_one = handlers.onenter_to_layer_two_floor_one,
				onenter_floor_one = handlers.onenter_floor_one,
				onenter_floor_two = handlers.onenter_floor_two,
			},
		}),
		features = table.clone(definition.features),
		not_allowed = handlers.notAllowed,
		character_creator_handler_used = false,
		character_creator_handler_opts = {},
	})
	return context.farm
end
