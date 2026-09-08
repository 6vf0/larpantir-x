local runtime = require("./shared/Runtime")

local function proximity(dependencies)
	local services = dependencies.services
	local localPlayer = dependencies.localPlayer
	local routes = {}

	function routes.player_near()
		for _, player in services.Players:GetPlayers() do
			if player == localPlayer.instance or not player.Character then
				continue
			end
			if not player.Character:FindFirstChild("HumanoidRootPart") then
				continue
			end
			if (localPlayer.root_part.Position - player.Character:GetPivot().Position).Magnitude <= 200 then
				return true
			end
		end
		return false
	end

	function routes.players_near(position, radius)
		for _, player in services.Players:GetPlayers() do
			if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then
				continue
			end
			if player == localPlayer.instance then
				continue
			end
			local rootPart = player.Character.HumanoidRootPart
			if (position - player.Character:GetPivot().Position).Magnitude <= radius then
				return true
			end
		end
		return false
	end

	return routes
end

local function navigation(dependencies)
	local localPlayer = dependencies.localPlayer
	local serverUtility = dependencies.serverUtility
	local Tween = dependencies.Tween
	local CFrame = dependencies.CFrame
	local Vector3 = dependencies.Vector3
	local scheduler = dependencies.scheduler
	local random = dependencies.random
	local routes = {}

	function routes.server_hop()
		local slot = localPlayer.instance:GetAttribute("DataSlot")
		serverUtility:hop(slot, "any", true)
	end

	function routes:temp_tween(destination, speed)
		local tween = Tween.new(destination, true, speed)
		tween.wait()
	end

	function routes:tosafety()
		repeat
			localPlayer.root_part.CFrame = localPlayer.root_part.CFrame * CFrame.new(0, random(8000, 10000), 0)
			scheduler.wait()
		until not self:indanger()
	end

	function routes:player_safe_tween(destination, speed)
		if self.player_near() then
			self.server_hop()
			while scheduler.wait() do
			end
		end
		local height = random(8000, 10000)
		localPlayer.root_part.CFrame = localPlayer.root_part.CFrame
			+ Vector3.new(0, localPlayer.root_part.CFrame.Y + height, 0)
		local tempTween = self.temp_tween
		tempTween(self, destination + Vector3.new(0, destination.Y + height, 0), speed)
		if self.players_near(Vector3.new(destination.X, destination.Y, destination.Z), 200) then
			self.server_hop()
			while scheduler.wait() do
			end
		end
		localPlayer.root_part.CFrame = destination
		scheduler.wait(1)
	end

	return routes
end

local function equipment(dependencies)
	local localPlayer = dependencies.localPlayer
	local routes = {}

	function routes.ready_weapon()
		localPlayer.character:FindFirstChild("CharacterHandler").Requests.DrawWeapon:FireServer(true)
	end

	function routes:auto_m1(held)
		self.hold_m1 = held
	end

	return routes
end

local function vitals(dependencies)
	local localPlayer = dependencies.localPlayer
	local routes = {}

	function routes.health_check(threshold)
		return localPlayer.humanoid and localPlayer.humanoid.Health <= localPlayer.humanoid.MaxHealth * threshold
	end

	function routes.indanger()
		return localPlayer.humanoid:GetAttribute("DangerExpiration")
			and localPlayer.humanoid:GetAttribute("DangerExpiration") > 0
	end

	return routes
end

local function targeting(dependencies)
	local workspace = dependencies.workspace
	local localPlayer = dependencies.localPlayer
	local routes = {}

	function routes.get_closest_mob(pattern, radius)
		local closest
		for _, candidate in workspace.Live:GetChildren() do
			if not candidate:IsA("Model") or not candidate.Name:find(pattern) then
				continue
			end
			local replace = not closest
			if closest then
				replace = (localPlayer.root_part.Position - closest.HumanoidRootPart.Position).Magnitude
					> (localPlayer.root_part.Position - candidate.HumanoidRootPart.Position).Magnitude
			elseif radius then
				replace = (localPlayer.root_part.Position - candidate.HumanoidRootPart.Position).Magnitude < radius
			end
			if replace then
				closest = candidate
			end
		end
		return closest
	end

	function routes.get_closest_campfire()
		local closest
		for _, candidate in workspace.Thrown:GetChildren() do
			if not candidate.Name:match("Campfire") or not candidate:IsA("Model") then
				continue
			end
			local part = candidate:FindFirstChildOfClass("Part")
			if closest == nil then
				closest = part
			elseif
				closest
				and (localPlayer.root_part.Position - closest.Position).Magnitude
					> (localPlayer.root_part.Position - part.Position).Magnitude
			then
				closest = part
			end
		end
		return closest
	end

	return routes
end

local function grabChest(dependencies)
	local player = dependencies.localPlayer
	local workspace = dependencies.workspace
	local scheduler = dependencies.scheduler
	local automation = dependencies.automation
	local activatePrompt = dependencies.activatePrompt

	return function(routes)
		for _, chest in pairs(workspace.Thrown:GetChildren()) do
			if not chest:FindFirstChild("Lid") then
				continue
			end
			local tempTween = routes.temp_tween
			tempTween(routes, chest.Lid.CFrame, 170)
			local openingTime = 0
			repeat
				scheduler.wait(0.5)
				pcall(function()
					activatePrompt(chest:FindFirstChildWhichIsA("ProximityPrompt"))
				end)
				pcall(function()
					local move = routes.temp_tween
					move(routes, chest.Lid.CFrame, 170)
				end)
				openingTime += 0.5
			until player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
				or not automation:has_any()
				or openingTime >= 3
				or routes.player_near()
			if routes.player_near() then
				break
			end
			local lootTime = 0
			if not routes.player_near() then
				repeat
					scheduler.wait(1)
					lootTime += 1
				until not player.instance.PlayerGui:FindFirstChild("ChoicePrompt")
					or not automation:has_any()
					or lootTime >= 3
					or routes.player_near()
			end
			break
		end
	end
end

local function kill(dependencies)
	local player = dependencies.localPlayer
	local workspace = dependencies.workspace
	local scheduler = dependencies.scheduler
	local automation = dependencies.automation
	local clock = dependencies.clock
	local CFrame = dependencies.CFrame
	local Vector3 = dependencies.Vector3
	local activateTouch = dependencies.activateTouch

	return function(routes, target)
		if routes.player_near() or not target or not target:IsA("Model") then
			return
		end
		if target.Name:match(player.instance.Name) then
			return
		end
		routes.ready_weapon()
		local tempTween = routes.temp_tween
		tempTween(routes, target.HumanoidRootPart.CFrame, 170)
		if routes.player_near() then
			return
		end
		local animationActive = false
		local animationConnection = target:FindFirstChild("Animator", true).AnimationPlayed:Connect(function(track)
			if
				track.Animation.AnimationId:match("106711913879378")
				or track.Animation.AnimationId:match("111024000122473") and not animationActive
			then
				animationActive = true
				scheduler.delay(2, function()
					animationActive = false
				end)
			end
		end)
		local movementThread = scheduler.spawn(function()
			while scheduler.wait() and not routes.player_near() do
				if target.Parent == nil or not target:FindFirstChild("HumanoidRootPart") then
					break
				end
				local destination = target.HumanoidRootPart.CFrame
					* CFrame.new(0, animationActive and 60 or 10, 0)
					* CFrame.Angles(-math.pi / 2, 0, 0)
				player.root_part.AssemblyLinearVelocity = Vector3.zero
				player.root_part.CFrame = destination
			end
		end)
		local lastHealthChange = clock()
		local previousHealth
		local healthThread = scheduler.spawn(function()
			while scheduler.wait() do
				pcall(function()
					if previousHealth == nil then
						lastHealthChange = clock()
						previousHealth = target.Humanoid.Health
					end
					if previousHealth and previousHealth ~= target.Humanoid.Health then
						lastHealthChange = clock()
						previousHealth = target.Humanoid.Health
					end
				end)
			end
		end)
		routes:auto_m1(true)
		repeat
			scheduler.wait()
		until not target
			or target.Parent == nil
			or not automation:has_any()
			or routes.player_near()
			or routes.health_check(0.35)
			or clock() - lastHealthChange >= 20
		pcall(function()
			animationConnection:Disconnect()
		end)
		xpcall(function()
			scheduler.cancel(movementThread)
		end, dependencies.logger.error)
		pcall(function()
			scheduler.cancel(healthThread)
		end)
		routes:auto_m1(false)
		if not routes.player_near() then
			scheduler.wait(2)
			local lootStarted = clock()
			for _, bag in workspace.Thrown:GetChildren() do
				if not bag:IsA("Model") or not bag:FindFirstChild("LootDrop") then
					continue
				end
				if (player.root_part.Position - bag.LootDrop.Position).Magnitude > 100 then
					continue
				end
				if routes.players_near(bag.LootDrop.Position, 200) then
					continue
				end
				local move = routes.temp_tween
				move(routes, bag.LootDrop.CFrame, 120)
				repeat
					pcall(function()
						activateTouch(bag.LootDrop, player.root_part, 0)
						activateTouch(bag.LootDrop, player.root_part, 1)
					end)
					scheduler.wait()
				until bag.Parent == nil
					or routes.player_near()
					or not automation:has_any()
					or clock() - lootStarted >= 3
				if bag.Parent ~= nil then
					bag:Destroy()
				end
			end
			scheduler.wait(0.2)
		end
		if routes.health_check(0.35) then
			return
		end
		if routes.player_near() then
			return true
		end
		return not automation:has_any()
	end
end

local function handle(dependencies)
	local player = dependencies.localPlayer
	local services = dependencies.services
	local workspace = dependencies.workspace
	local scheduler = dependencies.scheduler
	local automation = dependencies.automation
	local CFrame = dependencies.CFrame
	local activatePrompt = dependencies.activatePrompt

	return function(routes)
		if routes.health_check(0.35) then
			local safeTween = routes.player_safe_tween
			safeTween(
				routes,
				CFrame.new(
					-7632.27881,
					980.369873,
					421.907501,
					-0.95457083,
					1.47911251e-20,
					0.297984123,
					-4.46200836e-20,
					1,
					-1.92574548e-19,
					-0.297984123,
					-1.97122129e-19,
					-0.95457083
				),
				170
			)
			scheduler.wait(1)
			local campfire = routes.get_closest_campfire()
			repeat
				player.root_part.CFrame = campfire.CFrame * CFrame.new(0, 1, 0)
				scheduler.wait(1)
				activatePrompt(campfire.Parent.InteractPrompt)
				scheduler.wait(1)
			until dependencies.effectReplicator:FindEffect("Resting") or not automation:has_any()
			repeat
				scheduler.wait()
			until player.humanoid.Health >= player.humanoid.MaxHealth * 0.5
			local input = dependencies.createInputManager()
			local sendKey = input.SendKeyEvent
			sendKey(input, true, dependencies.Enum.KeyCode.E, false, dependencies.game)
			scheduler.wait(0.1)
			sendKey = input.SendKeyEvent
			sendKey(input, false, dependencies.Enum.KeyCode.E, false, dependencies.game)
			scheduler.wait(1)
			input:Destroy()
		end
		local destination = services.ReplicatedStorage.MarkerWorkspace.AreaMarkers["Moon's Eyrie"].AreaMarker.CFrame
		routes:player_safe_tween(destination, 170)
		local door
		repeat
			scheduler.wait()
			door = workspace:FindFirstChild("MoonseyeDoor")
		until door
		routes.ready_weapon()
		local safeTween = routes.player_safe_tween
		safeTween(routes, door.CFrame * CFrame.new(0, -5, 0), 170)
		repeat
			pcall(function()
				activatePrompt(workspace.NPCs:FindFirstChild("MoonDoor"):FindFirstChild("InteractPrompt"))
			end)
			scheduler.wait(0.5)
		until player.instance.PlayerGui.DialogueGui.Enabled or not automation:has_any()
		services.ReplicatedStorage:WaitForChild("Requests"):WaitForChild("SendDialogue"):FireServer({
			choice = "[Interact]",
		})
		local tempTween = routes.temp_tween
		tempTween(routes, door.CFrame * CFrame.new(0, 0, -100), 170)
		local elapsed = 0
		repeat
			scheduler.wait(0.1)
			elapsed += 0.1
		until elapsed > 3 or routes.player_near() or routes.get_closest_mob("moonknight", 60)
		if routes.player_near() then
			return
		end
		local target = routes.get_closest_mob("moonknight", 60)
		local missingTarget = target == nil
		services.RunService.Heartbeat:Connect(function()
			if routes.hold_m1 then
				dependencies.features.m1_hold.held = true
				dependencies.flags.no_aerials = true
			else
				dependencies.features.m1_hold.held = false
				dependencies.flags.no_aerials = false
			end
		end)
		routes:kill(target)
		if not routes.player_near() and not routes.health_check(0.35) and not missingTarget then
			scheduler.wait(0.5)
			routes.grab_chest(routes)
		end
		target = routes.get_closest_mob("moonknight", 3000)
		if target ~= nil then
			routes:kill(target)
		end
	end
end

local function stateHandlers(dependencies, routes)
	local automation = dependencies.automation
	local persistentData = dependencies.persistentData
	local areaRestriction = dependencies.AreaRestrictionBruh
	local areaEnabled = dependencies.AreaEnabledBruh
	local scheduler = dependencies.scheduler
	local callbacks = {}

	function callbacks.onenter_check_area(machine)
		if areaRestriction then
			local setAutomation = automation.set
			setAutomation(automation, "auto_moonseyrie", not persistentData:get("auto_moonseyrie", false))
			dependencies.localPlayer.instance:Kick("Somehow ended up in depths?")
			dependencies.environment.dont_auto_hop_pls = true
			return
		end
		if areaEnabled then
			machine:moons()
		end
	end

	function callbacks.onenter_moonseyrie(machine)
		routes.handle(routes)
		if routes.player_near() then
			machine:hide()
		elseif routes:indanger() then
			machine:hide()
		else
			machine:hop()
		end
	end

	function callbacks.onenter_hide(machine)
		routes:tosafety()
		machine:hop()
	end

	function callbacks.onenter_hop()
		routes.server_hop()
		while scheduler.wait() do
		end
	end

	return callbacks
end

local definitions = runtime.definitions
local Proximity = proximity
local Navigation = navigation
local Equipment = equipment
local Vitals = vitals
local Targeting = targeting
local GrabChest = grabChest
local Kill = kill
local Handle = handle
local StateHandlers = stateHandlers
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
	local proximity = Proximity(dependencies)
	local navigation = Navigation(dependencies)
	local equipment = Equipment(dependencies)
	local vitals = Vitals(dependencies)
	local targeting = Targeting(dependencies)
	local routes = {
		player_near = proximity.player_near,
		players_near = proximity.players_near,
		player_safe_tween = navigation.player_safe_tween,
		server_hop = navigation.server_hop,
		temp_tween = navigation.temp_tween,
		ready_weapon = equipment.ready_weapon,
		hold_m1 = false,
		auto_m1 = equipment.auto_m1,
		health_check = vitals.health_check,
		get_closest_mob = targeting.get_closest_mob,
		grab_chest = GrabChest(dependencies),
		get_closest_campfire = targeting.get_closest_campfire,
		kill = Kill(dependencies),
		handle = Handle(dependencies),
		tosafety = navigation.tosafety,
		indanger = vitals.indanger,
	}
	local construct = class.construct
	local definition = definitions.Moonseyrie
	local events = {}
	for index, event in definition.events do
		events[index] = table.clone(event)
	end
	return construct(class, {
		persistent_data_store = "auto_moonseyrie_store",
		persistent_data_flag = definition.id,
		id = definition.id,
		state_machine = dependencies.StateMachine.create({
			initial = definition.initial,
			events = events,
			callbacks = StateHandlers(dependencies, routes),
		}),
		features = table.clone(definition.features),
		not_allowed = function()
			return false
		end,
		character_creator_handler_used = false,
		character_creator_handler_opts = {},
	})
end
