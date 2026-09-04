	local t5733 = {}
	local runService34 = game:GetService("RunService")
	local userInputService10 = game:GetService("UserInputService")
	local ContextActionService = "ContextActionService"
	local GetService9 = game:GetService(ContextActionService)
	local game11 = game
	ContextActionService = game11
	local Players3 = "Players"
	local v5960 = game11.GetService(ContextActionService, Players3)
	ContextActionService = nil
	Players3 = nil
	local v5961 = false
	local v5962 = CFrame.new()
	local v5963 = 0
	local v5964 = 0
	local new29 = Vector2.new
	local v5965 = 0
	local v5966 = 0
	new29 = new29(v5965, v5966)
	v5965 = 16
	v5966 = 50
	local v5967 = false
	local FreecamSinkMovement = "FreecamSinkMovement"
	local v5968 = table.create(11)
	local v5969 = Enum.KeyCode.W
	local v5970 = Enum.KeyCode.A
	local v5971 = Enum.KeyCode.S
	local v5972 = Enum.KeyCode.D
	local Up2 = Enum.KeyCode.Up
	local Down2 = Enum.KeyCode.Down
	local Left2 = Enum.KeyCode.Left
	local Right2 = Enum.KeyCode.Right
	local Space2 = Enum.KeyCode.Space
	local LeftShift2 = Enum.KeyCode.LeftShift
	local RightShift2 = Enum.KeyCode.RightShift
	v5968[1] = v5969
	v5968[2] = v5970
	v5968[3] = v5971
	v5968[4] = v5972
	v5968[5] = Up2
	v5968[6] = Down2
	v5968[7] = Left2
	v5968[8] = Right2
	v5968[9] = Space2
	v5968[10] = LeftShift2
	v5968[11] = RightShift2
	local t5734 = {
		[Enum.KeyCode.W] = Vector3.new(0, 0, -1),
		[Enum.KeyCode.S] = Vector3.new(0, 0, 1),
		[Enum.KeyCode.A] = Vector3.new(-1, 0, 0),
		[Enum.KeyCode.D] = Vector3.new(1, 0, 0)
	}

	local function f2134()
		local Character66 = v5960.LocalPlayer.Character
		if Character66 then
			return (Character66:FindFirstChildOfClass("Humanoid"))
		end
		return nil
	end

	local function f2135()
		local Character67 = v5960.LocalPlayer.Character
		if Character67 then
			return (Character67:FindFirstChild("HumanoidRootPart"))
		end
		return nil
	end

	local function f2136()
		local function f2137()
			return Options.FreecamSpeed.Value
		end

		local v5973, v5974
		v5974, v5973 = pcall(f2137)
		if v5974 and type(v5973) == "number" then
			return v5973
		end
		return 50
	end

	local function f2138()
		local function f2139()
			return Options.FreecamSensitivity.Value
		end

		local v5975, v5976
		v5976, v5975 = pcall(f2139)
		if v5976 and type(v5975) == "number" then
			return v5975
		end
		return 0.3
	end

	local function f2140(p1779)
		if not (new29.X == 0 and new29.Y == 0) then
			local v5977 = f2138() * 0.005
			v5964 = v5964 - new29.X * v5977
			v5963 = math.clamp(
				v5963 - new29.Y * v5977,
				-math.pi * 0.499,
				math.pi * 0.499
			)
			new29 = Vector2.new(0, 0)
		end
		local v5978 = CFrame.Angles(0, v5964, 0) * CFrame.Angles(v5963, 0, 0)
		local Unit10 = Vector3.new(0, 0, 0)
		local _ = next
		local v5979 = t5734
		local v5980 = nil
		while true do
			local v5981
			v5980, v5981 = next(v5979, v5980)
			if v5980 == nil then
				break
			end
			if userInputService10:IsKeyDown(v5980) then
				Unit10 = Unit10 + v5981
			end
		end
		if 0 < Unit10.Magnitude then
			Unit10 = Unit10.Unit
		end
		local v5982 = f2136()
		if userInputService10:IsKeyDown(Enum.KeyCode.LeftControl) then
			v5982 = v5982 * 2
		end
		local v5983 = v5978:VectorToWorldSpace(Unit10) * v5982 * p1779
		if userInputService10:IsKeyDown(Enum.KeyCode.Space) then
			v5983 = v5983 + Vector3.new(0, v5982 * p1779, 0)
		end
		v5962 = CFrame.new(v5962.Position + v5983) * v5978
		workspace.CurrentCamera.CFrame = v5962
	end

	function t5733.enable()
		if v5961 then
			return
		end
		v5961 = true

		local function f2141()
			return Enum.ContextActionResult.Sink
		end

		GetService9:BindActionAtPriority(
			FreecamSinkMovement,
			f2141,
			false,
			Enum.ContextActionPriority.High.Value,
			table.unpack(v5968)
		)
		local t5735 = f2135()
		if t5735 then
			v5967 = t5735.Anchored
			t5735.Anchored = true
		end
		local t5736 = f2134()
		if t5736 then
			v5965 = t5736.WalkSpeed
			v5966 = t5736.JumpPower
			t5736.WalkSpeed = 0
			t5736.JumpPower = 0
		end
		local CurrentCamera7 = workspace.CurrentCamera
		v5962 = CurrentCamera7.CFrame
		local LookVector2 = v5962.LookVector
		v5964 = math.atan2(-LookVector2.X, -LookVector2.Z)
		v5963 = math.asin(math.clamp(LookVector2.Y, -1, 1))
		new29 = Vector2.new(0, 0)
		CurrentCamera7.CameraType = Enum.CameraType.Scriptable

		local function f2142(p1780)
			if p1780.UserInputType == Enum.UserInputType.MouseMovement and
				userInputService10:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
				new29 = new29 + Vector2.new(p1780.Delta.X, p1780.Delta.Y)
			end
		end

		Players3 = userInputService10.InputChanged:Connect(f2142)
		ContextActionService = runService34.RenderStepped:Connect(f2140)
	end

	function t5733.disable()
		if not v5961 then
			return
		end
		v5961 = false
		GetService9:UnbindAction(FreecamSinkMovement)
		if ContextActionService then
			ContextActionService:Disconnect()
			ContextActionService = nil
		end
		if Players3 then
			Players3:Disconnect()
			Players3 = nil
		end
		local v5984 = f2135()
		if v5984 then
			v5984.Anchored = v5967
		end
		local v5985 = f2134()
		if v5985 then
			v5985.WalkSpeed = v5965
			v5985.JumpPower = v5966
		end
		local CurrentCamera8 = workspace.CurrentCamera
		CurrentCamera8.CameraType = Enum.CameraType.Custom
		userInputService10.MouseBehavior = Enum.MouseBehavior.Default
		local Character68 = v5960.LocalPlayer.Character
		if Character68 then
			local humanoidRootPart86 = Character68:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart86 then
				CurrentCamera8.CameraSubject = humanoidRootPart86
			end
		end
	end

	function t5733.isActive()
		return v5961
	end

	return t5733
