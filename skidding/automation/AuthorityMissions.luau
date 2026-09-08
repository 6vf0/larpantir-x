local runtime = require("./shared/Runtime")

local function playerSafety(dependencies)
	local safeNavigation = dependencies.safeNavigation
	local localPlayer = dependencies.localPlayer
	local effectReplicator = dependencies.effectReplicator
	local serverUtility = dependencies.serverUtility
	local CFrame = dependencies.CFrame
	local state = dependencies.state

	return function()
		local playersNear = safeNavigation.PlayersNear
		if not (0 < playersNear(safeNavigation, localPlayer.root_part, 300)) then
			return
		end
		if not effectReplicator:HasEffect("Danger") then
			local slot = localPlayer.instance:GetAttribute("DataSlot") or "A"
			serverUtility:hop(slot)
		end
		if state.activeTween then
			state.activeTween:stop()
		end
		localPlayer.root_part.CFrame = CFrame.new(localPlayer.root_part.CFrame.X, 3000, localPlayer.root_part.CFrame.Z)
	end
end

local function dialogue(dependencies)
	local state = dependencies.state
	local dialogue = dependencies.dialogue
	local scheduler = dependencies.scheduler
	local callbacks = {}

	function callbacks.receiveDialogue(data)
		state.dialogueOpen = not data.exit
		state.dialogueSerial += 1
	end

	function callbacks.closeDialogue()
		while state.dialogueOpen do
			dialogue:FireServer({ exit = true })
			scheduler.wait()
		end
	end

	return callbacks
end

local function missionTracker(dependencies)
	local state = dependencies.state
	local callbacks = {}

	function callbacks.isJobAttachment(candidate)
		return candidate:IsA("Attachment") and candidate:WaitForChild("JobTrackerGui", 5)
	end

	function callbacks.observeJob(candidate)
		if state.missionFrame then
			return
		end
		local label = candidate:WaitForChild("JobTrackerGui"):WaitForChild("TextLabel")
		if not label then
			return
		end
		local missionType
		if label.Text:find("Hostage") then
			missionType = "hostage"
		elseif label.Text:lower():find("secure") then
			missionType = "secure"
		else
			missionType = label.Text:find("Armanent Sabotage")
			if missionType then
				missionType = "barrels"
			end
		end
		state.missionType = missionType
		state.missionFrame = candidate.CFrame
	end

	return callbacks
end

local function hostage(dependencies)
	local state = dependencies.state
	local scheduler = dependencies.scheduler
	local game = dependencies.game
	local localPlayer = dependencies.localPlayer
	local Tween = dependencies.Tween
	local CFrame = dependencies.CFrame
	local live = dependencies.live
	local effectReplicator = dependencies.effectReplicator
	local tick = dependencies.tick
	local activatePrompt = dependencies.activatePrompt
	local npcs = dependencies.npcs

	return function()
		repeat
			scheduler.wait(0.5)
			game:GetService("ReplicatedStorage")
				:WaitForChild("Requests")
				:WaitForChild("SendDialogue")
				:FireServer(unpack({ { exit = true } }))
		until not localPlayer.instance.PlayerGui.DialogueGui.Enabled

		state.activeTween = Tween.new(state.missionFrame * CFrame.new(0, 2000, 0), true, 225).wait()
		state.activeTween = Tween.new(state.missionFrame, true, 225).wait()

		local hostage
		repeat
			scheduler.wait()
			for _, candidate in live:GetChildren() do
				if not candidate.Name:find(".hostage") then
					continue
				end
				if not candidate:FindFirstChild("HumanoidRootPart") then
					continue
				end
				if (candidate.HumanoidRootPart.Position - localPlayer.root_part.Position).Magnitude > 1000 then
					continue
				end
				state.activeTween = Tween.new(candidate.HumanoidRootPart.CFrame, true, 225).wait()
				hostage = candidate
				break
			end
		until hostage
		state.activeTween = Tween.new(hostage.HumanoidRootPart.CFrame, true, 225).wait()

		local carryingSince
		local lastCarryRequest = 0
		repeat
			if effectReplicator:FindEffect("Carrying") then
				carryingSince = carryingSince or tick()
			else
				local handler = localPlayer.character:FindFirstChild("CharacterHandler")
				local requests = handler and handler:FindFirstChild("Requests")
				local carry = requests and requests:FindFirstChild("Carry")
				local ready = carry and tick() - lastCarryRequest > 0.75
				carryingSince = nil
				if ready then
					lastCarryRequest = tick()
					carry:FireServer()
				end
			end
			state.activeTween = Tween.new(hostage.HumanoidRootPart.CFrame, true, 225).wait()
			scheduler.wait()
		until carryingSince and tick() - carryingSince >= 2

		if effectReplicator:FindEffect("Carrying") then
			state.activeTween = Tween.new(
				CFrame.new(localPlayer.root_part.Position.X, 2000, localPlayer.root_part.Position.Z),
				true,
				225
			).wait()
		end
		repeat
			scheduler.wait()
			state.activeTween = Tween.new(CFrame.new(-7502, 2000, 3481), true, 225).wait()
			state.activeTween = Tween.new(CFrame.new(-7502, 11, 3481), true, 225).wait()
			activatePrompt(npcs:WaitForChild("Captain Trist"):WaitForChild("InteractPrompt"))
		until state.dialogueOpen
	end
end

local function barrels(dependencies)
	local state = dependencies.state
	local scheduler = dependencies.scheduler
	local game = dependencies.game
	local localPlayer = dependencies.localPlayer
	local features = dependencies.features
	local Tween = dependencies.Tween
	local CFrame = dependencies.CFrame
	local Vector3 = dependencies.Vector3
	local destructibles = dependencies.destructibles
	local activatePrompt = dependencies.activatePrompt
	local npcs = dependencies.npcs

	return function()
		repeat
			scheduler.wait(0.5)
			game:GetService("ReplicatedStorage")
				:WaitForChild("Requests")
				:WaitForChild("SendDialogue")
				:FireServer(unpack({ { exit = true } }))
		until not localPlayer.instance.PlayerGui.DialogueGui.Enabled

		localPlayer.character:FindFirstChild("CharacterHandler").Requests.DrawWeapon:FireServer(true)
		state.activeTween = Tween.new(state.missionFrame * CFrame.new(0, 1500, 0), true, 225).wait()
		state.activeTween = Tween.new(state.missionFrame * CFrame.new(0, 200, 0), true, 225).wait()

		while scheduler.wait() do
			local splash = localPlayer.instance.PlayerGui:FindFirstChild("SplashGui")
			local timeFrame = splash and splash:FindFirstChild("TimeFrame")
			local timeText = timeFrame and timeFrame:FindFirstChild("TimeText")
			if timeText and timeText.Text:lower():find("report back") then
				break
			end

			local barrels = {}
			for _, candidate in destructibles:GetChildren() do
				if not candidate.Name:find("KhanCrate") or not candidate:IsA("Model") then
					continue
				end
				local candidatePosition = Vector3.new(candidate:GetPivot().X, 0, candidate:GetPivot().Z)
				local playerPosition =
					Vector3.new(localPlayer.root_part.Position.X, 0, localPlayer.root_part.Position.Z)
				if (candidatePosition - playerPosition).Magnitude < 1200 then
					table.insert(barrels, candidate)
				end
			end
			table.sort(barrels, function(left, right)
				return (left:GetPivot().Position - localPlayer.root_part.Position).Magnitude
					< (right:GetPivot().Position - localPlayer.root_part.Position).Magnitude
			end)

			for _, barrel in barrels do
				while barrel:GetAttribute("StructureHealth") and barrel:GetAttribute("StructureHealth") > 0 do
					features.m1_hold.held = true
					state.activeTween = Tween.new(
						CFrame.new((barrel:GetPivot() * CFrame.new(0, -5, 0)).Position)
							* CFrame.Angles(math.pi / 2, 0, 0),
						true,
						225
					).wait()
					scheduler.wait()
				end
				features.m1_hold.held = false
			end
		end

		repeat
			scheduler.wait()
			state.activeTween = Tween.new(CFrame.new(-7502, 2000, 3481), true, 225).wait()
			state.activeTween = Tween.new(CFrame.new(-7502, 11, 3481), true, 225).wait()
			activatePrompt(npcs:WaitForChild("Captain Trist"):WaitForChild("InteractPrompt"))
		until state.dialogueOpen
	end
end

local function secure(dependencies)
	local state = dependencies.state
	local scheduler = dependencies.scheduler
	local localPlayer = dependencies.localPlayer
	local workspace = dependencies.workspace
	local Tween = dependencies.Tween
	local CFrame = dependencies.CFrame
	local Vector3 = dependencies.Vector3
	local tick = dependencies.tick
	local activatePrompt = dependencies.activatePrompt
	local npcs = dependencies.npcs

	local function reportBack()
		local splash = localPlayer.instance.PlayerGui:FindFirstChild("SplashGui")
		local timeFrame = splash and splash:FindFirstChild("TimeFrame")
		local timeText = timeFrame and timeFrame:FindFirstChild("TimeText")
		return timeText and timeText.Text:lower():find("report back")
	end

	return function()
		state.activeTween = Tween.new(state.missionFrame * CFrame.new(0, 1500, 0), true, 225).wait()
		state.activeTween = Tween.new(state.missionFrame, true, 225).wait()

		local checkpoint
		repeat
			scheduler.wait()
			for _, candidate in workspace:GetChildren() do
				if candidate.Name ~= "Authority Checkpoint" or not candidate:IsA("Model") then
					continue
				end
				local candidatePosition = Vector3.new(candidate:GetPivot().X, 0, candidate:GetPivot().Z)
				local playerPosition =
					Vector3.new(localPlayer.root_part.Position.X, 0, localPlayer.root_part.Position.Z)
				if (candidatePosition - playerPosition).Magnitude < 1200 then
					checkpoint = candidate
				end
			end
		until checkpoint

		while scheduler.wait() do
			Tween.new(checkpoint:GetPivot() * CFrame.new(0, 8, 0), true, 225).wait()
			local started = tick()
			local completed = false
			repeat
				scheduler.wait()
				if reportBack() then
					completed = true
					break
				end
			until tick() - started > 35
			if completed then
				break
			end

			repeat
				scheduler.wait()
				if reportBack() then
					completed = true
					break
				end
				Tween.new(checkpoint:GetPivot() * CFrame.new(0, 3000, 0), true, 225).wait()
			until tick() - started > 125
			if completed then
				break
			end

			repeat
				scheduler.wait()
				if reportBack() then
					completed = true
					break
				end
				Tween.new(checkpoint:GetPivot() * CFrame.new(0, 8, 0), true, 225).wait()
			until tick() - started > 155
			if completed or reportBack() then
				break
			end
		end

		repeat
			scheduler.wait()
			state.activeTween = Tween.new(CFrame.new(-7502, 2000, 3481), true, 225).wait()
			state.activeTween = Tween.new(CFrame.new(-7502, 11, 3481), true, 225).wait()
			activatePrompt(npcs:WaitForChild("Captain Trist"):WaitForChild("InteractPrompt"))
		until state.dialogueOpen
	end
end

local checkArea
do
	local PlayerSafety = playerSafety
	local Dialogue = dialogue
	local MissionTracker = missionTracker
	local Hostage = hostage
	local Barrels = barrels
	local Secure = secure
	checkArea = function(dependencies)
		local game = dependencies.game
		local workspace = dependencies.workspace
		local services = dependencies.services
		local flags = dependencies.flags
		local localPlayer = dependencies.localPlayer
		local scheduler = dependencies.scheduler
		local Tween = dependencies.Tween
		local CFrame = dependencies.CFrame
		local activatePrompt = dependencies.activatePrompt
		local InstanceWatcher = dependencies.InstanceWatcher
		local persistentData = dependencies.persistentData
		local serverUtility = dependencies.serverUtility
		local restricted = dependencies.RunRestrictionBruh
		local enabled = dependencies.RunEnabledBruh

		return function(machine)
			if restricted or not enabled then
				return
			end
			game:GetService("ReplicatedStorage")
				:WaitForChild("Requests")
				:WaitForChild("UpdateUXSettings")
				:FireServer(unpack({ "FriendlyFire", true }))
			flags.aa_bypass = true

			local state = {}
			local context = setmetatable({ state = state }, { __index = dependencies })
			services.RunService.PostSimulation:Connect(PlayerSafety(context))
			local dialogue = game:GetService("ReplicatedStorage"):WaitForChild("Requests"):WaitForChild("SendDialogue")
			context.destructibles = workspace:WaitForChild("Destructibles")
			local npcs = workspace:WaitForChild("NPCs")
			context.npcs = npcs
			local terrain = workspace:WaitForChild("Terrain")
			context.live = workspace:WaitForChild("Live")
			state.dialogueOpen = false
			state.dialogueSerial = 0
			context.dialogue = dialogue
			local callbacks = Dialogue(context)
			dialogue.OnClientEvent:Connect(callbacks.receiveDialogue)

			repeat
				scheduler.wait()
				state.activeTween = Tween.new(CFrame.new(-7502, 2000, 3481), true, 225).wait()
				state.activeTween = Tween.new(CFrame.new(-7502, 11, 3481), true, 225).wait()
				activatePrompt(npcs:WaitForChild("Captain Trist"):WaitForChild("InteractPrompt"))
			until state.dialogueOpen
			local serial = state.dialogueSerial
			repeat
				scheduler.wait()
				dialogue:FireServer({ choice = "Yes, Sir." })
			until state.dialogueSerial ~= serial
			scheduler.spawn(callbacks.closeDialogue)

			state.missionType = nil
			state.missionFrame = nil
			local tracker = MissionTracker(context)
			InstanceWatcher.new(terrain, tracker.isJobAttachment, tracker.observeJob)
			scheduler.wait(2.5)
			local allowed = {
				hostage = persistentData:get("auto_authority_do_hostage", false),
				barrels = persistentData:get("auto_authority_do_barrels", false),
				secure = persistentData:get("auto_authority_do_secure", false),
			}
			if not state.missionType or not allowed[state.missionType] then
				local slot = localPlayer.instance:GetAttribute("DataSlot") or "A"
				return serverUtility:hop(slot)
			end

			local missions = {
				hostage = Hostage(context),
				barrels = Barrels(context),
				secure = Secure(context),
			}
			missions[state.missionType]()
			repeat
				scheduler.wait(0.5)
				game:GetService("ReplicatedStorage")
					:WaitForChild("Requests")
					:WaitForChild("SendDialogue")
					:FireServer(unpack({ { exit = true } }))
			until not localPlayer.instance.PlayerGui.DialogueGui.Enabled
			machine:continuation()
		end
	end
end

local definitions = runtime.definitions
local CheckArea = checkArea
return function(dependencies)
	if not dependencies.beta then
		return {
			run = function()
				dependencies.localPlayer.instance:Kick("Attempted to start a beta-only automation whilst not on beta.")
				dependencies.persistentData:wipe()
			end,
		}
	end
	local safeNavigation = dependencies.requireModule("a4f663040b60e6abe76c025f8")
	local class = dependencies.requireModule("a4bfa76c3d9160486756af2c5")
	local construct = class.construct
	local context = setmetatable({ safeNavigation = safeNavigation }, { __index = dependencies })
	local definition = definitions.AuthorityMissions
	local events = {}
	for index, event in definition.events do
		events[index] = table.clone(event)
	end
	local farm = construct(class, {
		persistent_data_store = "auto_authority_missions_store",
		persistent_data_flag = definition.id,
		id = definition.id,
		state_machine = dependencies.StateMachine.create({
			initial = definition.initial,
			events = events,
			callbacks = {
				onenter_check_area = CheckArea(context),
			},
		}),
		features = table.clone(definition.features),
		not_allowed = function()
			return false
		end,
		character_creator_handler_used = false,
		character_creator_handler_opts = {},
	})
	return farm
end
