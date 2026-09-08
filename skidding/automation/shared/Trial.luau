local function navigation(dependencies)
	local services = dependencies.services
	local workspace = dependencies.workspace
	local localPlayer = dependencies.localPlayer
	local hub = dependencies.hub
	local toggles = dependencies.toggles
	local clock = dependencies.clock
	local random = dependencies.random
	local CFrame = dependencies.CFrame
	local Vector3 = dependencies.Vector3
	local Navigation = {}
	Navigation.__index = Navigation

	function Navigation.new(destination, destinationPartGetter, stopCondition)
		local self = setmetatable({}, Navigation)
		self.last_stream_request = 0
		self.destination = destination
		self.destinationPartGetter = destinationPartGetter
		self.stop_condition = stopCondition
		return self
	end

	function Navigation:requestStreamAroundDestination()
		if not workspace.StreamingEnabled then
			return
		end
		if clock() - self.last_stream_request > 1 / 30 then
			self.last_stream_request = clock()
			local instance = localPlayer.instance
			local requestStream = instance.RequestStreamAroundAsync
			requestStream(instance, Vector3.new(self.destination.X, self.destination.Y, self.destination.Z))
		end
	end

	function Navigation:run()
		local enabledNoclip
		if not hub.flags.noclip then
			enabledNoclip = true
			toggles.noclip:SetValue(true)
		end
		self.conn = services.RunService.PostSimulation:Connect(function()
			self:requestStreamAroundDestination()
			if self.stop_condition and self:stop_condition() then
				self.conn:Disconnect()
				if enabledNoclip then
					toggles.noclip:SetValue(false)
				end
			end
			local part = self:destinationPartGetter()
			if part then
				localPlayer.root_part.AssemblyLinearVelocity = Vector3.one * (random() / 100)
				localPlayer.root_part.CFrame = self.destination
					* CFrame.new(random() / 100, random() / 100, random() / 100)
				if part:FindFirstChild("TouchInterest") and localPlayer.root_part.Parent then
					xpcall(function()
						dependencies.activateTouch(localPlayer.root_part, part, true)
						dependencies.activateTouch(localPlayer.root_part, part, false)
					end, dependencies.print)
				end
			end
			if localPlayer.humanoid then
				dependencies.setHiddenProperty(localPlayer.humanoid, "MoveDirectionInternal", Vector3.one)
			end
		end)
	end

	return Navigation
end

local function entry(dependencies)
	local requireModule = dependencies.requireModule
	local services = dependencies.services
	local scheduler = dependencies.scheduler
	local CFrame = dependencies.CFrame
	local workspace = dependencies.workspace

	local function unequip()
		local requests = services.ReplicatedStorage:FindFirstChild("Requests")
		local remote = requests and requests:FindFirstChild("Unequip")
		if not remote then
			return
		end
		local data
		pcall(function()
			data = requireModule(services.ReplicatedStorage.Info.DataReplication).GetData()
		end)
		if not data or not data.Equipment then
			return
		end
		for slot in pairs(data.Equipment) do
			pcall(function()
				remote:InvokeServer(slot, true)
			end)
			scheduler.wait(0.05)
		end
	end

	return function()
		unequip()
		local route = requireModule("a3618dc91e90bf11e907cb3eb").new(
			CFrame.new(
				-959.787659,
				146.996887,
				-6659.63037,
				0.0000591874123,
				0.88701129,
				-0.461747706,
				1,
				-0.0000591278076,
				0.0000144988298,
				-0.0000144988298,
				-0.461747706,
				-0.88701129
			),
			function()
				return workspace:FindFirstChild("OneEntrance")
			end
		)
		route:run()
	end
end

local function findMob(dependencies)
	local workspace = dependencies.workspace

	return function(name)
		for _, mob in pairs(workspace.Live:GetChildren()) do
			if mob.Name:lower():find(name:lower()) then
				return mob
			end
		end
		return false
	end
end

local function attachment(dependencies)
	local services = dependencies.services
	local hub = dependencies.hub
	local localPlayer = dependencies.localPlayer
	local CFrame = dependencies.CFrame
	local Vector3 = dependencies.Vector3
	local Tween = dependencies.Tween
	local clock = dependencies.clock
	local activeTween

	return function(enabled, mob, offset)
		if not enabled then
			hub.maid.UtilAttachToBack = nil
			if activeTween then
				activeTween.stop()
			end
			return
		end
		clock()
		local maid = hub.maid
		maid.UtilAttachToBack = services.RunService.Heartbeat:Connect(function()
			if not mob or not mob:FindFirstChild("HumanoidRootPart") or not mob.Parent then
				if activeTween then
					activeTween.stop()
				end
				return
			end
			local frame = mob.HumanoidRootPart.CFrame
			if frame.Y < -10 then
				localPlayer.root_part.Velocity = Vector3.zero
				return
			end
			local displacement = offset or CFrame.new(0, 0, 5)
			local position = (frame * displacement).Position
			local destination = CFrame.lookAt(position, frame.Position)
			if (frame.Position - localPlayer.root_part.Position).Magnitude > 50 then
				if activeTween then
					activeTween.stop()
				end
				activeTween = Tween.new(destination, true, 150)
			else
				localPlayer.root_part.Velocity = Vector3.zero
				localPlayer.root_part.CFrame = destination
			end
		end)
	end
end

local function combat(dependencies)
	local environment = dependencies.environment
	local workspace = dependencies.workspace
	local scheduler = dependencies.scheduler
	local toggles = dependencies.toggles
	local hub = dependencies.hub

	return function(name, offset)
		local mob = environment.FindMob(name)
		if not mob then
			return false
		end
		if name == "Megalodaunt" then
			repeat
				scheduler.wait()
			until workspace.Live[mob.Name]:FindFirstChild("HumanoidRootPart")
		elseif name == "Angel" then
			toggles.void_mobs:SetValue(true)
			toggles.mob_ai_breaker:SetValue(true)
			scheduler.wait(0.3)
		elseif name == "Enforcer" then
			toggles.void_mobs:SetValue(false)
			toggles.mob_ai_breaker:SetValue(false)
			scheduler.wait(0.3)
			toggles.mob_ai_breaker:SetValue(true)
		elseif name == "StoneKnight" then
			toggles.mob_ai_breaker:SetValue(false)
		else
			scheduler.wait(0.3)
		end
		repeat
			environment.attachToBack(true, mob, offset)
			scheduler.wait(0.2)
			hub.features.m1_hold.held = true
		until not environment.FindMob(name)
		hub.features.m1_hold.held = false
		return true
	end
end

local function handleTrial(dependencies)
	local game = dependencies.game
	local workspace = dependencies.workspace
	local localPlayer = dependencies.localPlayer
	local scheduler = dependencies.scheduler
	local environment = dependencies.environment
	local Tween = dependencies.Tween
	local CFrame = dependencies.CFrame
	local Vector3 = dependencies.Vector3
	local origin = dependencies.origin
	local offsets = dependencies.offsets

	local function carry()
		game:GetService("Players").LocalPlayer.Character
			:WaitForChild("CharacterHandler")
			:WaitForChild("Requests")
			:WaitForChild("Carry")
			:FireServer()
	end

	return function()
		local drawWeapon = game.Players.LocalPlayer.Character:FindFirstChild("DrawWeapon", true)
		drawWeapon:FireServer(true)
		local backpack = localPlayer.instance.Backpack
		localPlayer.humanoid:UnequipTools()
		scheduler.wait(0.1)
		local humanoid = localPlayer.humanoid
		local equipTool = humanoid.EquipTool
		equipTool(humanoid, backpack.Weapon)
		dependencies.activateTouch(workspace.One.OneStartTrigger, localPlayer.character.Head, 0)
		dependencies.activateTouch(workspace.One.OneStartTrigger, localPlayer.character.Head, 1)
		Tween.new(origin, true, 200).wait()
		localPlayer.root_part.CFrame = origin
		while not environment.FindMob("Nomad") do
			scheduler.wait(0.3)
			dependencies.activateTouch(workspace.One.OneTrigger, localPlayer.character.Head, 0)
			dependencies.activateTouch(workspace.One.OneTrigger, localPlayer.character.Head, 1)
		end
		Tween.new(CFrame.new(76, 1257, 255), true, 200).wait()
		repeat
			scheduler.wait()
		until environment.FindMob("Nomad")
		scheduler.wait(0.25)
		carry()
		repeat
			scheduler.wait()
		until not environment.FindMob("Nomad")
		localPlayer.root_part.Velocity = Vector3.new(0, 10, 0)
		localPlayer.root_part.CFrame = origin + Vector3.new(0, 10, 0)
		local waves = {
			{ Name = "Megalodaunt", Offset = offsets.Megalodaunt },
			{ Name = "Golem", Offset = offsets.Golem },
			{ Name = "Crocco", Offset = offsets.Crocco },
			{ Name = "Angel", Offset = offsets.Angel },
			{ Name = "Enforcer", Offset = offsets.Enforcer },
			{ Name = "StoneKnight", Offset = offsets.StoneKnight },
			{ Name = "Nomad", Offset = offsets.StoneKnight },
			{ Name = "Megalodaunt_Alpha", Offset = offsets.Megalodaunt_Alpha },
		}
		for _, wave in ipairs(waves) do
			repeat
				scheduler.wait()
			until environment.FindMob(wave.Name)
			if wave.Name == "Nomad" then
				Tween.new(CFrame.new(76, 1257, 255), true, 200).wait()
				repeat
					scheduler.wait()
				until environment.FindMob("Nomad")
				scheduler.wait(0.25)
				carry()
				local previous = localPlayer.root_part.CFrame
				scheduler.wait(2.5)
				localPlayer.root_part.CFrame = CFrame.new(previous.X, 0, previous.Z)
				scheduler.wait(1)
				carry()
				scheduler.wait(1)
				localPlayer.root_part.CFrame = previous + Vector3.new(0, 10, 0)
			else
				environment.InitiateCombat(wave.Name, wave.Offset)
				environment.attachToBack(false, nil)
				if wave.Name == "Angel" then
					Tween.new(CFrame.new(76, 1257, 255), true, 200).wait()
				end
				Tween.new(origin, true, 150).wait()
				localPlayer.root_part.CFrame = origin
			end
		end
	end
end

local createRunner
do
	local Attachment = attachment
	local FindMob = findMob
	local Combat = combat
	local HandleTrial = handleTrial
	createRunner = function(dependencies)
		dependencies.requireModule("a23ab92a197d2e97d690a87e9")
		local CFrame = dependencies.CFrame
		local origin = CFrame.new(114.923668, 1120.30823, 256.767151)
		local offsets = {
			Megalodaunt = CFrame.new(0, -20, 0),
			Golem = CFrame.new(0, -20, 0),
			Crocco = CFrame.new(0, -6, 8),
			Angel = CFrame.new(0, -5, 2),
			Enforcer = CFrame.new(0, -6, 0),
			StoneKnight = CFrame.new(0, -17.5, 0),
			Nomad = CFrame.new(0, 0, 0),
			Megalodaunt_Alpha = CFrame.new(0, -20, 0),
		}
		local context = setmetatable({ origin = origin, offsets = offsets }, { __index = dependencies })
		local environment = dependencies.environment
		environment.attachToBack = Attachment(context)
		environment.FindMob = FindMob(context)
		environment.InitiateCombat = Combat(context)
		environment.HandleTrial = HandleTrial(context)
		return environment.HandleTrial
	end
end

return {
	navigation = navigation,
	entry = entry,
	findMob = findMob,
	attachment = attachment,
	combat = combat,
	handleTrial = handleTrial,
	createRunner = createRunner,
}
