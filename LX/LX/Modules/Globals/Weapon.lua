		local _ = getfenv().Action
		local t4492 = {}

		local function f1218(p1124)
			local thrown12 = workspace:FindFirstChild("Thrown")
			if not thrown12 then
				return nil
			end
			local FindFirstChild10 = thrown12:FindFirstChild("Attach_" .. p1124)
			if FindFirstChild10 then
				return (FindFirstChild10:FindFirstChild("HandWeapon"))
			end
			return nil
		end

		function t4492:data()
			local v3791 = self:FindFirstChild("LeftHand")
			local rightHand = self:FindFirstChild("RightHand")
			if not (v3791 or rightHand) then
				return
			end
			if v3791 then
				v3791 = v3791:FindFirstChild("HandWeapon")
			end
			if not (v3791 or not rightHand) then
				v3791 = rightHand:FindFirstChild("HandWeapon")
			end
			if not v3791 then
				v3791 = f1218(self.Name)
			end
			if not v3791 then
				return
			end
			local stats = v3791:FindFirstChild("Stats")
			if not stats then
				return
			end
			local swingSpeed = stats:FindFirstChild("SwingSpeed")
			if not swingSpeed then
				return
			end
			local length2 = stats:FindFirstChild("Length")
			if not length2 then
				return
			end
			local type3 = v3791:FindFirstChild("Type")
			if not type3 then
				return
			end
			local v3792 = false
			local _ = next
			local v3793, v3794
			v3794, v3793 = v3791:GetChildren()
			while true do
				local t4493
				v3793, t4493 = next(v3794, v3793)
				if v3793 == nil then
					break
				end
				if t4493:IsA("ParticleEmitter") and t4493.Texture == "rbxassetid://11889781532" then
					v3792 = true
					break
				end
			end
			local t4494 = { hw = v3791, ss = swingSpeed.Value }
			local v3795 = swingSpeed:GetAttribute("OldValue")
			if not v3795 then
				v3795 = swingSpeed.Value
			end
			t4494.oss = v3795
			t4494.length = length2.Value
			local Value10 = type3.Value
			if not Value10 then
				Value10 = v194
			end
			t4494.type = Value10
			t4494.nemesis = v3792
			return t4494
		end

		function t4492.handWeapon(p1125)
			local v3796 = p1125:FindFirstChild("LeftHand")
			local rightHand2 = p1125:FindFirstChild("RightHand")
			if v3796 then
				v3796 = v3796:FindFirstChild("HandWeapon")
			end
			if not (v3796 or not rightHand2) then
				v3796 = rightHand2:FindFirstChild("HandWeapon")
			end
			if not v3796 then
				v3796 = f1218(p1125.Name)
			end
			return v3796
		end

		return t4492
	
