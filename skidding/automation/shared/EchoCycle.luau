local function createEchoStatisticsUI(dependencies, title)
	local Instance = dependencies.Instance
	local Enum = dependencies.Enum
	local Vector2 = dependencies.Vector2
	local UDim2 = dependencies.UDim2
	local UDim = dependencies.UDim
	local Color3 = dependencies.Color3
	local Font = dependencies.Font
	local ColorSequenceKeypoint = dependencies.ColorSequenceKeypoint
	local ColorSequence = dependencies.ColorSequence
	local ui = {
		screenGui = Instance.new("ScreenGui"),
		frame = Instance.new("Frame"),
		corner = Instance.new("UICorner"),
		sizeConstraint = Instance.new("UISizeConstraint"),
		accent = Instance.new("Frame"),
		accentCorner = Instance.new("UICorner"),
		objects = Instance.new("Frame"),
		listLayout = Instance.new("UIListLayout"),
		title = Instance.new("TextLabel"),
		gradient = Instance.new("UIGradient"),
		details = Instance.new("Frame"),
		echoCount = Instance.new("TextLabel"),
		time = Instance.new("TextLabel"),
		echoesPerMinute = Instance.new("TextLabel"),
		cycles = Instance.new("TextLabel"),
		stage = Instance.new("TextLabel"),
		notes = Instance.new("ModuleScript"),
	}
	ui.screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ui.screenGui.Parent = dependencies.game:GetService("CoreGui")
	ui.screenGui.ScreenInsets = Enum.ScreenInsets.None
	ui.screenGui.OnTopOfCoreBlur = true
	ui.frame.AnchorPoint = Vector2.new(1, 0)
	ui.frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	ui.frame.BackgroundTransparency = 0.80000001192092896
	ui.frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.frame.BorderSizePixel = 0
	ui.frame.Position = UDim2.new(1, -20, 0, 20)
	ui.frame.Size = UDim2.new(0, 350, 0, 98)
	ui.frame.Parent = ui.screenGui
	ui.corner.CornerRadius = UDim.new(0, 2)
	ui.corner.Parent = ui.frame
	ui.sizeConstraint.MinSize = Vector2.new(300, 0)
	ui.sizeConstraint.Parent = ui.frame
	ui.accent.BackgroundColor3 = Color3.fromRGB(160.00000566244125, 195.00000357627869, 229.00000154972076)
	ui.accent.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.accent.BorderSizePixel = 0
	ui.accent.Position = UDim2.new(0, 0, 0, -2)
	ui.accent.Size = UDim2.new(1, 0, 0, 4)
	ui.accent.Parent = ui.frame
	ui.accentCorner.CornerRadius = UDim.new(0, 2)
	ui.accentCorner.Parent = ui.accent
	ui.objects.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ui.objects.BackgroundTransparency = 1
	ui.objects.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.objects.BorderSizePixel = 0
	ui.objects.Position = UDim2.new(0, 0, 0, 4)
	ui.objects.Size = UDim2.new(1, 0, 1, -4)
	ui.objects.Name = "Objects"
	ui.objects.Parent = ui.frame
	ui.listLayout.Padding = UDim.new(0, 10)
	ui.listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	ui.listLayout.Parent = ui.objects
	ui.title.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
	ui.title.Text = title
	ui.title.TextColor3 = Color3.fromRGB(160.00000566244125, 195.00000357627869, 229.00000154972076)
	ui.title.TextSize = 16
	ui.title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ui.title.BackgroundTransparency = 1
	ui.title.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.title.BorderSizePixel = 0
	ui.title.Size = UDim2.new(1, 0, 0, 16)
	ui.title.Name = "title"
	ui.title.Parent = ui.objects
	ui.gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
		ColorSequenceKeypoint.new(0.34999999403953552, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.64999997615814209, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
	})
	ui.gradient.Parent = ui.title
	ui.details.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ui.details.BackgroundTransparency = 1
	ui.details.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.details.BorderSizePixel = 0
	ui.details.Size = UDim2.new(1, 0, 0, 40)
	ui.details.Parent = ui.objects
	ui.echoCount.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
	ui.echoCount.Text = "got 124 echoes"
	ui.echoCount.TextColor3 = Color3.fromRGB(216.00000232458115, 222.00000196695328, 233.00000131130219)
	ui.echoCount.TextSize = 16
	ui.echoCount.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ui.echoCount.BackgroundTransparency = 1
	ui.echoCount.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.echoCount.BorderSizePixel = 0
	ui.echoCount.Size = UDim2.new(0.44999998800000002, 0, 0, 16)
	ui.echoCount.Name = "echo_count"
	ui.echoCount.Parent = ui.details
	ui.time.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
	ui.time.Text = "1 hour 2 minutes"
	ui.time.TextColor3 = Color3.fromRGB(153.00000607967377, 199.00000333786011, 148.00000637769699)
	ui.time.TextSize = 16
	ui.time.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ui.time.BackgroundTransparency = 1
	ui.time.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.time.BorderSizePixel = 0
	ui.time.Position = UDim2.new(0.55000001200000004, 0, 0, 0)
	ui.time.Size = UDim2.new(0.44999998800000002, 0, 0, 16)
	ui.time.Name = "time"
	ui.time.Parent = ui.details
	ui.echoesPerMinute.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
	ui.echoesPerMinute.Text = "4.12e/m"
	ui.echoesPerMinute.TextColor3 = Color3.fromRGB(216.00000232458115, 222.00000196695328, 233.00000131130219)
	ui.echoesPerMinute.TextSize = 16
	ui.echoesPerMinute.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ui.echoesPerMinute.BackgroundTransparency = 1
	ui.echoesPerMinute.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.echoesPerMinute.BorderSizePixel = 0
	ui.echoesPerMinute.Position = UDim2.new(0, 0, 0, 20)
	ui.echoesPerMinute.Size = UDim2.new(0.44999998800000002, 0, 0, 16)
	ui.echoesPerMinute.Name = "echoes_a_min"
	ui.echoesPerMinute.Parent = ui.details
	ui.cycles.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
	ui.cycles.TextColor3 = Color3.fromRGB(216.00000232458115, 222.00000196695328, 233.00000131130219)
	ui.cycles.TextSize = 16
	ui.cycles.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ui.cycles.BackgroundTransparency = 1
	ui.cycles.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.cycles.BorderSizePixel = 0
	ui.cycles.Position = UDim2.new(0.55000001200000004, 0, 0, 20)
	ui.cycles.Size = UDim2.new(0.44999998800000002, 0, 0, 16)
	ui.cycles.Name = "cycles"
	ui.cycles.Parent = ui.details
	ui.stage.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
	ui.stage.Text = "stage: ???"
	ui.stage.TextColor3 = Color3.fromRGB(216.00000232458115, 222.00000196695328, 233.00000131130219)
	ui.stage.TextSize = 16
	ui.stage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ui.stage.BackgroundTransparency = 1
	ui.stage.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ui.stage.BorderSizePixel = 0
	ui.stage.Size = UDim2.new(1, 0, 0, 16)
	ui.stage.Name = "stage"
	ui.stage.Parent = ui.objects
	return ui
end

local updateEchoStatistics
do
	local function formatDuration(seconds)
		seconds = math.floor(seconds)
		if seconds < 60 then
			return seconds .. "s"
		end
		local minutes = math.floor(seconds / 60)
		if seconds < 3600 then
			return minutes .. "m " .. seconds % 60 .. "s"
		end
		return math.floor(minutes / 60) .. "h " .. minutes % 60 .. "m"
	end

	updateEchoStatistics = function(dependencies, ui)
		local scheduler = dependencies.scheduler
		local clock = dependencies.clock
		local persistentData = dependencies.persistentData
		local machine = dependencies.machine
		dependencies.localPlayer.instance:GetAttribute("ShowLeaderboard", false)
		while true do
			ui.cycles.Text = persistentData:get("cycle_count", 0) .. " cycles"
			ui.time.Text = formatDuration(clock() - persistentData:get("started_farm_at", clock()))
			local echoes = persistentData:get("echoes_gained", 0)
			local startedAt = persistentData:get("started_farm_at", clock())
			ui.echoesPerMinute.Text = string.format("%.2f", echoes / math.max(1 / 60, (clock() - startedAt) / 60))
				.. "e/m"
			ui.echoCount.Text = "got " .. persistentData:get("echoes_gained", 0) .. " echoes"
			ui.stage.Text = "stage: "
				.. (machine.current:sub(1, 1) == "_" and machine.current:sub(2) or machine.current)
			scheduler.wait(0.2)
		end
	end
end

local function cycleReport(dependencies, previousWipe, wipedAt, score)
	local url = dependencies.persistentData:get("automation_webhook", nil)
	if not url then
		return
	end
	dependencies.request({
		Url = url,
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json" },
		Body = dependencies.game:GetService("HttpService"):JSONEncode({
			content = " ",
			embeds = {
				{
					title = "Echo Farm",
					description = string.format(
						"Finished cycle in %.2fs, Gained %i echoes.",
						wipedAt - previousWipe,
						math.floor(score.Echoes or 0)
					),
					color = 6724044,
					author = {
						name = ".gg/project-rain",
						icon_url = "https://cdn.discordapp.com/attachments/1211502078200127529/1464075011550613588/PRLOGO.png",
					},
				},
			},
			username = "Project Rain",
			avatar_url = "https://cdn.discordapp.com/attachments/1211502078200127529/1464075011550613588/PRLOGO.png",
			attachments = {},
			flags = 4096,
		}),
	})
end

local function wipeSlotAfterTeleport(dependencies, slot)
	local game = dependencies.game
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	if game.PlaceId ~= 4111023553 then
		return
	end
	dependencies.queueCycleNotification()
	game:GetService("ReplicatedStorage"):WaitForChild("Requests"):WaitForChild("WipeSlot"):InvokeServer(slot)
	dependencies.scheduler.wait(0.5)
end

local function playCycleNotification(dependencies)
	local game = dependencies.game
	if game.PlaceId == 4111023553 then
		return
	end
	xpcall(function()
		local sound = dependencies.Instance.new("Sound", game:GetService("CoreGui"))
		game:GetService("Debris"):AddItem(sound, 6)
		sound.Volume = 1.3
		sound.SoundId = dependencies.getCustomAsset("Project Rain/assets/notification.mp3")
		sound:Play()
	end, dependencies.warn)
end

return {
	createStatisticsUI = createEchoStatisticsUI,
	updateStatistics = updateEchoStatistics,
	reportCycle = cycleReport,
	wipeSlotAfterTeleport = wipeSlotAfterTeleport,
	playCycleNotification = playCycleNotification,
}
