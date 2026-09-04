		local v3520 = getfenv().Action

		local function f1107(p991, p992)
			p992.iae = true
			p992.ieae = true
			local t4428 = p991.entity
			if t4428 then
				t4428 = p991.entity:FindFirstChild("HumanoidRootPart")
			end
			local v3521 = nil
			if not t4428 then
				return
			end
			v3521 = false

			local function f1108()
				if v3521 then
					return
				end
				v3521 = true
				local v3522 = v3520.new()
				v3522._when = 0
				v3522._type = v193
				v3522.hitbox = Vector3.new(20, 20, 20)
				v3522.ihbc = true
				v3522.name = "Shadestep Audio Parry"
				p991:action(p992, v3522)
			end

			local REP_SOUND_2786917519 = "REP_SOUND_2786917519"

			local function f1109(p993)
				local v3523
				v3523 = p993.Name == REP_SOUND_2786917519
				if v3523 then
					v3523 = p993.ClassName == "AudioPlayer"
				end
				return v3523
			end

			local v3524, v3525, f1110
			f1110, v3525, v3524 = ipairs(t4428:GetDescendants())
			local Connect9
			while true do
				local v3526
				v3524, v3526 = f1110(v3525, v3524)
				Connect9 = f1110
				if v3524 == nil then
					break
				end
				if f1109(v3526) then
					f1108()
					return
				end
			end
			Connect9 = nil

			local function f1111(p994)
				if not f1109(p994) then
					return
				end
				if Connect9 then
					Connect9:Disconnect()
					Connect9 = nil
				end
				f1108()
			end

			Connect9 = t4428.DescendantAdded:Connect(f1111)

			local function f1112()
				if Connect9 then
					Connect9:Disconnect()
					Connect9 = nil
				end
			end

			task.delay(5, f1112)
		end

		return f1107
	
