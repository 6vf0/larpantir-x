	local t4582 = {}
	local Configuration = p1194("Utility/Configuration")
	local Logger = p1194("Utility/Logger")
	local Maid = p1194("Utility/Maid")
	local Signal = p1194("Utility/Signal")
	local v4162 = p1194("Features/Combat/StateListener")
	local v4163 = p1194("Features/Combat/Targeting")
	local players51 = game:GetService("Players")
	local RunService2 = "RunService"
	local GetService7 = game:GetService(RunService2)
	local v4164 = Maid.new()
	RunService2 = nil
	local v4165 = nil

	local function f1299()
		return workspace.CurrentCamera
	end

	local v4166 = false
	local v4167 = false
	local v4168 = false
	local v4169 = 90
	local v4170 = 0
	local v4171 = 0.5
	local fromRGB = Color3.fromRGB
	local v4172 = 255
	fromRGB = fromRGB(v4172, 255, 255)
	v4172 = 0

	local function f1300()
		v4172 = os.clock()
		local v4173
		v4173 = Configuration.expectToggleValue("MantraSilentAim") == true
		v4166 = v4173
		local v4174
		v4174 = Configuration.expectToggleValue("MantraSilentAimRotation") == true
		v4167 = v4174
		local v4175
		v4175 = Configuration.expectToggleValue("MantraSilentAimFOVCircle") == true
		v4168 = v4175
		local v4176 = Configuration.expectOptionValue("SilentAimFOV")
		if not v4176 then
			v4176 = 90
		end
		v4169 = v4176
		local v4177 = Configuration.expectOptionValue("MantraSilentAimPrediction")
		if not v4177 then
			v4177 = 0
		end
		v4170 = v4177
		local v4178 = Configuration.expectOptionValue("MantraSilentAimSmoothness")
		if not v4178 then
			v4178 = 0.5
		end
		v4171 = v4178
		local v4179 = Configuration.expectOptionValue("SilentAimFOVColor")
		if not v4179 then
			v4179 = Color3.fromRGB(255, 255, 255)
		end
		fromRGB = v4179
	end

	local function f1301()
		local t4584 = v4163.best()
		if not (t4584 and #t4584 ~= 0) then
			return nil
		end
		local v4180 = v4169
		if 180 <= v4180 then
			return t4584[1]
		end
		local v4181 = math.cos(math.rad(v4180))
		local _ = next
		local v4182 = nil
		while true do
			local t4585
			v4182, t4585 = next(t4584, v4182)
			if v4182 == nil then
				break
			end
			if t4585.root and v4181 < t4585.fov * -1 then
				return t4585
			end
		end
		return nil
	end

	local function f1302()
		return v4165
	end

	t4582.getOverrideData = f1302

	f1302 = function()
		if not v4167 then
			return false
		end
		local v4183 = os.clock()
		local t4586 = v4162.lAnimationValidTrack
		local v4184
		v4184 = v4183 - v4162.lMantraActiveTick < 1.5
		if not v4184 then
			if t4586 then
				t4586 = t4586.IsPlaying
			end
			if t4586 then
				v4184 = v4183 - v4162.lMantraActiveTick < 5
			else
				v4184 = t4586
			end
		end
		if not v4184 then
			return false
		end
		if v4165 and v4165.Target then
			return true
		end
		return false
	end

	t4582.isOverridingRotation = f1302
	f1302 = 0

	local function f1303(p1195)
		f1300()
		if not v4166 then
			if t4582._autoRotateStolen then
				local v4185 = players51.LocalPlayer.Character
				if v4185 then
					v4185 = v4185:FindFirstChildWhichIsA("Humanoid")
				end
				if v4185 then
					v4185.AutoRotate = true
				end
				t4582._autoRotateStolen = false
			end
			v4165 = nil
			return
		end
		if not p1195 then
			p1195 = 0.016666666666666666
		end
		local v4186 = os.clock()
		local t4587 = v4162.lAnimationValidTrack
		local v4187
		v4187 = v4186 - v4162.lMantraActiveTick < 1.5
		if not v4187 then
			if t4587 then
				t4587 = t4587.IsPlaying
			end
			if t4587 then
				v4187 = v4186 - v4162.lMantraActiveTick < 5
			else
				v4187 = t4587
			end
		end
		local t4588 = players51.LocalPlayer.Character
		local FindFirstChildWhichIsA9
		if t4588 then
			FindFirstChildWhichIsA9 = t4588:FindFirstChildWhichIsA("Humanoid")
		else
			FindFirstChildWhichIsA9 = t4588
		end
		if FindFirstChildWhichIsA9 then
			if v4167 and v4187 and v4162.lMantraSnapshotPos then
				FindFirstChildWhichIsA9.AutoRotate = false
				t4582._autoRotateStolen = true
			elseif t4582._autoRotateStolen and
				(0.05 < FindFirstChildWhichIsA9.MoveDirection.Magnitude or not v4167) then
				FindFirstChildWhichIsA9.AutoRotate = true
				t4582._autoRotateStolen = false
			end
		end
		if not (v4187 or not (v4186 - f1302 < 0.1)) then
			return
		end
		f1302 = v4186
		local t4589
		if v4187 and v4165 and (v4165.Target and v4165.Target.Parent) then
			t4589 = v4165.Target
		else
			local t4590 = f1301()
			if not (t4590 and t4590.root) then
				v4165 = nil
				return
			end
			t4589 = t4590.root
		end
		local t4591 = f1299()
		local t4592 = t4589.Parent
		if t4592 then
			t4592 = t4592:FindFirstChild("Head")
		end
		t4592 = t4592 and t4592.Position or t4589.Position + Vector3.new(0, 1.5, 0)
		local v4188 = v4170
		if 0 < v4188 then
			local t4593 = t4589.AssemblyLinearVelocity * v4188
			if 20 < t4593.Magnitude then
				t4593 = t4593.Unit * 20
			end
			t4592 = t4592 + t4593
		end
		local Position7 = t4591.CFrame.Position
		local Unit7 = (t4592 - Position7).Unit
		local v4189 = CFrame.new(t4592, t4592 - Unit7)
		local WorldToViewportPoint2 = t4591:WorldToViewportPoint(t4592)
		local t4594 = {
			Hit = v4189,
			Target = t4589,
			X = WorldToViewportPoint2.X,
			Y = WorldToViewportPoint2.Y,
			UnitRay = Ray.new(Position7, Unit7),
			CameraDir = CFrame.lookAt(Position7, t4592)
		}
		v4165 = t4594
		if v4167 and v4187 then
			if t4588 then
				t4588 = t4588:FindFirstChild("HumanoidRootPart")
			end
			if t4588 and t4592 then
				local v4190 = Vector3.new(t4592.X, t4588.Position.Y, t4592.Z)
				local v4191 = math.clamp(v4171 * (p1195 * 60), 0, 1)
				local Rotation = CFrame.lookAt(t4588.Position, v4190).Rotation
				t4588.CFrame = CFrame.new(t4588.Position) * t4588.CFrame.Rotation:Lerp(Rotation, v4191)
			end
		end
	end

	local function f1304()
		if not Drawing then
			return
		end
		f1300()
		if not (v4168 and v4166) then
			if RunService2 then
				RunService2.Visible = false
				RunService2.Position = Vector2.new(-9999, -9999)
				RunService2.Radius = 0
				RunService2.Color = Color3.new(0, 0, 0)
			end
			return
		end
		if not RunService2 then
			RunService2 = Drawing.new("Circle")
			RunService2.Thickness = 1
			RunService2.NumSides = 64
			RunService2.Filled = false
		end
		local v4192 = v4169
		if v4192 <= 0 or 180 <= v4192 then
			RunService2.Visible = false
			return
		end
		local t4595 = f1299()
		local ViewportSize = t4595.ViewportSize
		local v4193 = ViewportSize.X
		local v4194 = ViewportSize.Y
		local v4195 = ViewportSize.Y
		local v4196 = math.tan(math.rad(t4595.FieldOfView * 0.5))
		local v4197 = math.tan(math.rad(v4192 * 0.5))
		RunService2.Position = Vector2.new(v4193 * 0.5, v4194 * 0.5)
		RunService2.Radius = v4197 * (v4195 * 0.5 / v4196)
		RunService2.Color = fromRGB
		RunService2.Visible = true
	end

	function t4582.init()
		local v4198 = Signal.new(GetService7.RenderStepped)
		v4164:add(v4198:connect("MantraSilentAim_FOVCircle", f1304))
		v4164:add(v4198:connect("MantraSilentAim_TargetCache", f1303))

		local function f1305()
			task.wait(0.1)
			f1304()
		end

		task.spawn(f1305)
		Logger.warn("MantraSilentAim initialized.")
	end

	function t4582.getSpoofedMousePosition()
		local t4596 = v4165
		if t4596 then
			return t4596.Hit.Position
		end
		return nil
	end

	function t4582.getCameraToMouseCFrame()
		local t4597 = v4165
		if t4597 then
			return t4597.CameraDir, false
		end
		return nil
	end

	function t4582.detach()
		if RunService2 then
			local function f1306()
				RunService2:Remove()
			end

			pcall(f1306)
			RunService2 = nil
		end
		if t4582._autoRotateStolen then
			local v4199 = players51.LocalPlayer.Character
			if v4199 then
				v4199 = v4199:FindFirstChildWhichIsA("Humanoid")
			end
			if v4199 then
				v4199.AutoRotate = true
			end
			t4582._autoRotateStolen = false
		end
		v4165 = nil
		v4164:clean()
		Logger.warn("MantraSilentAim detached.")
	end

	return t4582
