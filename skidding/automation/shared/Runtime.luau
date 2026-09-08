local farmPreferences
do
	local autoStartFlags = {
		"auto_saramed",
		"soup_echofarm",
		"flask_echofarm",
		"autoecho_titus",
		"auto_titus",
		"ministry_notefarm",
		"auto_moonseyrie",
		"auto_layertwo",
		"auto_ferryman",
		"auto_authority_missions",
		"auto_duke",
		"auto_progress",
	}

	local FarmPreferences = {}
	FarmPreferences.__index = FarmPreferences

	function FarmPreferences.new(persistentData, farms, start)
		return setmetatable({
			persistentData = persistentData,
			farms = farms,
			start = start,
		}, FarmPreferences)
	end

	function FarmPreferences:hasAny()
		for _, farm in pairs(self.farms) do
			if self.persistentData:get(farm.persistent_data_flag, false) == true then
				return true
			end
		end

		return false
	end

	function FarmPreferences:shouldAutoStart()
		for _, flag in pairs(autoStartFlags) do
			if self.persistentData:get(flag, false) == true then
				return true
			end
		end

		return false
	end

	function FarmPreferences:set(flag, value)
		self.persistentData:set(flag, value)
		self.start()
	end

	farmPreferences = FarmPreferences
end

local moduleIds = {
	farms = {
		"a473953230c95304a0d1d58cc",
		"a9bae049aa63dff0be0e3f6eb",
		"a49e85e06f50624494a7ab1b1",
		"af26ebee6dbe41e9e0f96e552",
		"a182ce984c2f7d2a07496141b",
		"a230e3b03110543472ff1f032",
		"a620e50d456094aaf58f6f8b3",
		"ac6005e44922e912fa856a1da",
		"a4662a4d675bc9bc677610356",
		"a7191210f18fa2633830ef099",
		"a480aa7a5b9a43f991e080f82",
		"a84a749bd7dcdfe5bdb0b2e0f",
		"a49dd2e850ea8672c12eecf29",
	},
	afterStart = "a54e46c0a969d042c15f330bc",
}

local controller
do
	local FarmPreferences = farmPreferences
	local ModuleIds = moduleIds
	local Controller = {}
	Controller.__index = Controller

	function Controller.new(dependencies)
		local self = setmetatable({
			farms = dependencies.farms,
			persistentData = dependencies.persistentData,
			services = dependencies.services,
			serverUtility = dependencies.serverUtility,
			scheduler = dependencies.scheduler,
			environment = dependencies.environment,
			disconnectErrorCode = dependencies.disconnectErrorCode,
			resolveModule = dependencies.resolveModule,
			runIdlePrevention = dependencies.runIdlePrevention,
		}, Controller)

		self.preferences = FarmPreferences.new(self.persistentData, self.farms, function()
			self:start()
		end)

		return self
	end

	function Controller:initialize()
		for _, moduleId in ModuleIds.farms do
			local farm = self.resolveModule(moduleId)
			if farm and typeof(farm) == "table" and farm.persistent_data_flag then
				self.farms[farm.id] = farm
			end
		end
	end

	function Controller:start()
		if not self.services.NetworkClient:FindFirstChild("ClientReplicator") then
			return self.serverUtility:quick_hop()
		end

		local hasHopped = false
		self.services.GuiService.ErrorMessageChanged:Connect(function()
			if self.environment.dont_auto_hop_pls or hasHopped then
				return
			end

			local errorCode = self.services.GuiService:GetErrorCode().Value
			if errorCode >= self.disconnectErrorCode then
				self.scheduler.wait(60)
				hasHopped = true
				return self.serverUtility:quick_hop()
			end
		end)

		local started = false
		for _, farm in pairs(self.farms) do
			if not self.persistentData:get(farm.persistent_data_flag, false) then
				continue
			end

			if farm.not_allowed and farm:not_allowed() then
				continue
			end

			started = true
			self.scheduler.spawn(function()
				farm:run()
			end)
		end

		if started then
			self.scheduler.spawn(self.runIdlePrevention)
			self.resolveModule(ModuleIds.afterStart)
		end
	end

	function Controller:hasAny()
		return self.preferences:hasAny()
	end

	function Controller:shouldAutoStart()
		return self.preferences:shouldAutoStart()
	end

	function Controller:set(flag, value)
		self.preferences:set(flag, value)
	end

	controller = Controller
end

local function createFarm(class, config)
	local farm = setmetatable({}, class)
	farm.persistent_data_store = config.persistent_data_store
	farm.persistent_data_flag = config.persistent_data_flag
	farm.state_machine = config.state_machine
	farm.not_allowed = config.not_allowed
	farm.features = config.features
	farm.id = config.id
	farm.on_run = config.on_run
	farm.character_creator_handler_used = config.character_creator_handler_used or false
	farm.character_creator_handler_opts = config.character_creator_handler_opts or {}
	farm.active_features = {}
	farm.threads = {}
	farm.toggled_for_user = {}
	return farm
end

local function runFarm(farm, dependencies)
	local flags = dependencies.flags
	local features = dependencies.features
	local toggles = dependencies.toggles
	local scheduler = dependencies.scheduler
	local logger = dependencies.logger

	farm.threads = {}
	farm.toggled_for_user = {}

	for _, featureId in pairs(farm.features) do
		if flags[featureId] then
			continue
		end

		flags[featureId] = true
		local feature = features[featureId]
		if not feature then
			continue
		end

		if feature.conn and not feature.current_connection then
			feature.current_connection = feature.conn:Connect(function(...)
				xpcall(feature.update, function(message)
					logger.warn(string.format("%s | %s", featureId, message))
				end, ...)
			end)
			dependencies.maid:give_task(feature.current_connection)
		end

		scheduler.spawn(xpcall, function()
			feature:enable()
		end, logger.warn)

		if toggles[featureId] then
			toggles[featureId].Value = true
			toggles[featureId]:Display()
		end

		farm.active_features[featureId] = feature
	end

	if farm.on_run then
		scheduler.spawn(farm.on_run)
	end

	table.insert(
		farm.threads,
		scheduler.spawn(function()
			farm.state_machine:start()
		end)
	)
end

local function createCharacter(farm, dependencies)
	local options = farm.character_creator_handler_opts
	local player = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local requests = dependencies.services.ReplicatedStorage:WaitForChild("Requests")
	local creator = requests:WaitForChild("CharacterCreator")
	local pickSpawn = creator:WaitForChild("PickSpawn")
	local changeWeapon = creator:WaitForChild("ChangeWeapon")
	local finishCreation = creator:WaitForChild("FinishCreation")
	local toggleModifier = requests:WaitForChild("ToggleMetaModifier", 20)
	local playerGui = player.instance:WaitForChild("PlayerGui")
	local standard = playerGui
		:WaitForChild("CharacterCreator")
		:WaitForChild("GameMode")
		:WaitForChild("Options")
		:WaitForChild("Standard")
		:WaitForChild("Element")

	pcall(function()
		if dependencies.persistentData and dependencies.persistentData:get("auto_progress") then
			return
		end
		for _ = 1, 5 do
			dependencies.activateSignal(standard.MouseButton1Click)
			scheduler.wait(0.1)
		end
	end)

	if options.origin then
		for _ = 1, 10 do
			if pickSpawn:InvokeServer(options.origin) then
				break
			end
			scheduler.wait(0.1)
		end
	end
	if options.weapon then
		for _ = 1, 10 do
			if changeWeapon:InvokeServer(options.weapon) then
				break
			end
			scheduler.wait(0.1)
		end
	end
	if options.modifiers and toggleModifier then
		for _, modifier in options.modifiers do
			toggleModifier:FireServer(modifier)
			if #options.modifiers == 1 then
				break
			end
			scheduler.wait(1)
		end
	end

	local pickBoon = creator:WaitForChild("PickBoon")
	local pickFlaw = creator:WaitForChild("PickFlaw")
	local replication =
		dependencies.game:GetService("ReplicatedStorage"):WaitForChild("Info"):WaitForChild("DataReplication")
	local data = dependencies.resolveModule(replication).GetData()
	for _, flaw in next, data.Flaws do
		pickFlaw:InvokeServer(tostring(flaw))
	end
	for _, boon in next, data.Boons do
		pickBoon:InvokeServer(tostring(boon))
	end
	pickBoon:InvokeServer("Autodidact")
	scheduler.wait(1.5)
	pickFlaw:InvokeServer("Obvious")

	scheduler.spawn(function()
		finishCreation:InvokeServer()
	end)
	scheduler.spawn(function()
		local choice = playerGui:WaitForChild("ChoicePrompt"):WaitForChild("Choice", 30)
		if not choice then
			return
		end
		choice:FireServer(true)
	end)

	repeat
		scheduler.wait()
	until player.character and player.character.Parent and player.character.Parent.Name == "Live"
	player.character:WaitForChild("HumanoidRootPart")
	player.character:WaitForChild("Humanoid")
end

local farmDefinitions = {
	LayerTwo = {
		id = "auto_layertwo",
		features = { "no_fall", "noclip", "no_kill_bricks", "mod_detector", "fly", "anti_afk", "no_wind", "m1_hold" },
		initial = "idle",
		events = {
			{
				to = "_check_area",
				name = "start",
				from = "idle",
			},
			{
				to = "_to_layer_two_floor_one",
				name = "todepths",
				from = "_check_area",
			},
			{
				to = "_to_layer_two_floor_one",
				name = "depths",
				from = "_check_area",
			},
			{
				to = "_floor_one",
				name = "floorone",
				from = "_check_area",
			},
			{
				to = "_floor_two",
				name = "floortwo",
				from = "_check_area",
			},
		},
	},
	Titus = {
		id = "auto_titus",
		features = { "no_fall", "noclip", "fly", "mob_ai_breaker", "auto_loot" },
		initial = "idle",
		events = {
			{
				to = "_check_area",
				name = "start",
				from = "idle",
			},
			{
				to = "_check_area",
				name = "continuation",
				from = "_create_character",
			},
			{
				to = "_bank_relics",
				name = "bank",
				from = "_check_area",
			},
			{
				to = "_die",
				name = "die",
				from = "_bank_relics",
			},
			{
				to = "_die",
				name = "die",
				from = "_check_area",
			},
			{
				to = "_handle_fragments",
				name = "fragments",
				from = "_check_area",
			},
			{
				to = "_create_character",
				name = "cc",
				from = "_check_area",
			},
			{
				to = "_check_area",
				name = "continuation",
				from = "_bank_relics",
			},
			{
				to = "_enter_dungeon",
				name = "enter",
				from = "_check_area",
			},
			{
				to = "_run_dungeon",
				name = "run",
				from = "_check_area",
			},
			{
				to = "_exit",
				name = "exit",
				from = "_run_dungeon",
			},
		},
	},
	TitusEchoes = {
		id = "autoecho_titus",
		features = { "no_fall", "noclip", "fly", "no_one_bit", "mob_ai_breaker", "jesus", "auto_loot" },
		initial = "idle",
		events = {
			{
				to = "_check_area",
				name = "start",
				from = "idle",
			},
			{
				to = "_check_area",
				name = "continuation",
				from = "_create_character",
			},
			{
				to = "_die",
				name = "die",
				from = "_check_area",
			},
			{
				to = "_handle_fragments",
				name = "fragments",
				from = "_check_area",
			},
			{
				to = "_create_character",
				name = "cc",
				from = "_check_area",
			},
			{
				to = "_enter_dungeon",
				name = "enter",
				from = "_check_area",
			},
			{
				to = "_run_dungeon",
				name = "run",
				from = "_check_area",
			},
			{
				to = "_exit",
				name = "exit",
				from = "_run_dungeon",
			},
		},
	},
	SoupEchoes = {
		id = "soup_echofarm",
		features = { "no_fall", "noclip", "mod_detector", "jesus", "fly" },
		initial = "idle",
		events = {
			{
				to = "_check_area",
				name = "start",
				from = "idle",
			},
			{
				to = "_check_area",
				name = "continuation",
				from = "_create_character",
			},
			{
				to = "_handle_fragments",
				name = "fragments",
				from = "_check_area",
			},
			{
				to = "_craft_soup",
				name = "soup",
				from = "_check_area",
			},
			{
				to = "_die",
				name = "die",
				from = "_check_area",
			},
			{
				to = "_die",
				name = "die",
				from = "_craft_soup",
			},
			{
				to = "_create_character",
				name = "cc",
				from = "_check_area",
			},
		},
	},
	Duke = {
		id = "auto_duke",
		features = { "no_fall", "noclip", "no_kill_bricks", "mod_detector", "fly", "m1_hold", "auto_wisp" },
		initial = "idle",
		events = {
			{
				to = "_check_area",
				name = "start",
				from = "idle",
			},
			{
				to = "_refill",
				name = "refill",
				from = "_check_area",
			},
			{
				to = "_initiate",
				name = "initiate",
				from = "_check_area",
			},
			{
				to = "_initiate",
				name = "initiate",
				from = "_refill",
			},
			{
				to = "_kill",
				name = "kill",
				from = "_check_area",
			},
		},
	},
	Ferryman = {
		id = "auto_ferryman",
		features = {
			"no_fall",
			"noclip",
			"no_kill_bricks",
			"mod_detector",
			"fly",
			"aa_bypass",
			"m1_hold",
			"anti_fire",
			"auto_wisp",
			"mob_ai_breaker",
			"jesus",
			"auto_decline_guild_invites",
			"auto_decline_squad_invites",
			"auto_train_agility",
			"auto_parry",
			"block_input",
		},
		initial = "idle",
		events = {
			{
				to = "_check_area",
				name = "start",
				from = "idle",
			},
			{
				to = "_refill",
				name = "refill",
				from = "_check_area",
			},
			{
				to = "_initiate",
				name = "initiate",
				from = "_check_area",
			},
			{
				to = "_initiate",
				name = "initiate",
				from = "_refill",
			},
			{
				to = "_kill",
				name = "kill",
				from = "_check_area",
			},
		},
	},
	AuthorityMissions = {
		id = "auto_authority_missions",
		features = { "fly", "noclip", "no_fall", "no_kill_bricks", "m1_hold", "no_fire" },
		initial = "idle",
		events = {
			{
				to = "_check_area",
				name = "start",
				from = "idle",
			},
			{
				to = "_check_area",
				name = "continuation",
				from = "_check_area",
			},
		},
	},
	Moonseyrie = {
		id = "auto_moonseyrie",
		features = { "no_fall", "noclip", "fly", "no_fire", "m1_hold", "no_stun", "fast_swing" },
		initial = "idle",
		events = {
			{
				to = "_check_area",
				name = "start",
				from = "idle",
			},
			{
				to = "_mooonseyrie",
				name = "continuation",
				from = "_hide",
			},
			{
				to = "_moonseyrie",
				name = "moons",
				from = "_check_area",
			},
			{
				to = "_hide",
				name = "hide",
				from = "_check_area",
			},
			{
				to = "_hide",
				name = "hide",
				from = "_moonseyrie",
			},
			{
				to = "_hop",
				name = "hop",
				from = "_moonseyrie",
			},
			{
				to = "_hop",
				name = "hop",
				from = "_hide",
			},
		},
	},
	Progression = {
		id = "auto_progress",
		features = {
			"no_fall",
			"noclip",
			"fly",
			"no_fire",
			"m1_hold",
			"no_stun",
			"fast_swing",
			"auto_decline_guild_invites",
			"auto_decline_squad_invites",
			"auto_train_agility",
			"knocked_ownership",
		},
	},
	Saramed = {
		id = "auto_saramed",
		features = { "no_fall", "noclip", "fly", "no_fire", "no_stun", "fast_swing", "m1_hold" },
		initial = "idle",
		events = {
			{
				to = "_check_Area",
				name = "start",
				from = "idle",
			},
			{
				to = "_path_To_saramed",
				name = "path",
				from = "_check_Area",
			},
			{
				to = "_check_Player_Status",
				name = "status",
				from = "_path_To_saramed",
			},
			{
				to = "_start_Dungeon",
				name = "dungeonStart",
				from = "_check_Player_Status",
			},
			{
				to = "_complete_Dungeon",
				name = "dungeonComplete",
				from = "_start_Dungeon",
			},
			{
				to = "_start_Dungeon",
				name = "dungeonContinuation",
				from = "_complete_Dungeon",
			},
			{
				to = "_reset_Dungeon",
				name = "dungeonReset",
				from = "_complete_Dungeon",
			},
			{
				to = "_check_Area",
				name = "fullReset",
				from = "_reset_Dungeon",
			},
			{
				to = "idle",
				name = "endFarm",
				from = "_check_Area",
			},
			{
				to = "idle",
				name = "endFarm",
				from = "_path_To_saramed",
			},
			{
				to = "idle",
				name = "endFarm",
				from = "_start_Dungeon",
			},
			{
				to = "idle",
				name = "endFarm",
				from = "_check_Player_Status",
			},
			{
				to = "idle",
				name = "endFarm",
				from = "_reset_Dungeon",
			},
		},
	},
	MinistryNotes = {
		id = "ministry_notefarm",
		features = { "no_fall", "noclip", "mod_detector", "fly" },
		initial = "idle",
		events = {
			{
				to = "_check_area",
				name = "start",
				from = "idle",
			},
			{
				to = "_suicide",
				name = "is_etrean",
				from = "_check_area",
			},
			{
				to = "_overworld",
				name = "overworld",
				from = "_check_area",
			},
			{
				to = "_handle_fragments",
				name = "fragments",
				from = "_check_area",
			},
			{
				to = "_die",
				name = "depths",
				from = "_check_area",
			},
			{
				to = "_create_character",
				name = "cc",
				from = "_check_area",
			},
			{
				to = "_check_area",
				name = "continuation",
				from = "_create_character",
			},
		},
	},
}

return {
	preferences = farmPreferences,
	moduleIds = moduleIds,
	controller = controller,
	constructFarm = createFarm,
	runFarm = runFarm,
	createCharacter = createCharacter,
	definitions = farmDefinitions,
}
