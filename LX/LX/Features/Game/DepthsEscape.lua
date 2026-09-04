	local t4943 = {}
	local v5197 = p1510("Utility/Configuration")
	local v5198 = p1510("Utility/Logger")
	local t4944 = p1510("Utility/Maid")
	local v5199 = p1510("Game/PlayerScanning")
	local v5200 = p1510("Utility/Signal")
	local players68 = game:GetService("Players")
	local replicatedStorage27 = game:GetService("ReplicatedStorage")
	local runService29 = game:GetService("RunService")
	local v5201 = nil

	local function f1776()
		if v5201 then
			return v5201
		end
		local v5202, v5203
		v5203, v5202 = pcall(Instance.new, "VirtualInputManager")
		if v5203 then
			v5201 = v5202
		end
		return v5201
	end

	local function f1777(p1511)
		local v5204 = f1776()
		if not v5204 then
			return false
		end

		local function f1778()
			v5204:SendKeyEvent(true, p1511, false, game)
		end

		pcall(f1778)
		task.wait(0.05)

		local function f1779()
			v5204:SendKeyEvent(false, p1511, false, game)
		end

		pcall(f1779)
		return true
	end

	local function f1780()
		local t4945 = players68.LocalPlayer
		if t4945 then
			t4945 = t4945.Character
		end
		return t4945
	end

	local function f1781()
		local v5205 = f1780()
		if not v5205 then
			return nil
		end
		local characterHandler7 = v5205:FindFirstChild("CharacterHandler")
		if characterHandler7 then
			return (characterHandler7:FindFirstChild("Requests"))
		end
		return nil
	end

	local function f1782(p1512, ...)
		local v5206 = f1781()
		if not v5206 then
			return false
		end
		local FindFirstChild16 = v5206:FindFirstChild(p1512)
		if not FindFirstChild16 then
			return false
		end
		FindFirstChild16.FireServer(...)
		return true
	end

	local function f1783()
		local effectReplicator38 = replicatedStorage27:FindFirstChild("EffectReplicator")
		if not effectReplicator38 then
			return nil
		end
		local v5207, v5208
		v5208, v5207 = pcall(p1510, effectReplicator38)
		v5208 = v5208 and v5207 or nil
		return v5208
	end

	local function f1784()
		local v5209 = f1783()
		local FindEffect16
		FindEffect16 = not (v5209 == nil)
		if FindEffect16 then
			FindEffect16 = v5209:FindEffect("ClientCrouch")
		end
		FindEffect16 = FindEffect16 and true or false
		return FindEffect16
	end

	local function f1785(p1513)
		local v5210 = os.clock()
		while os.clock() < v5210 + p1513 do
			local v5211 = f1780()
			if v5211 then
				local GetAttribute42 = v5211:GetAttribute("TacetRange")
				if type(GetAttribute42) == "number" and 0 < GetAttribute42 then
					return GetAttribute42
				end
			end
			local t4946 = workspace:FindFirstChild("Thrown")
			if t4946 then
				t4946 = t4946:FindFirstChild("TacetField")
			end
			if t4946 then
				t4946 = t4946:FindFirstChild("Mesh")
			end
			if t4946 and t4946:IsA("BasePart") then
				local Size13 = t4946.Size
				return math.max(Size13.X, Size13.Y, Size13.Z) * 0.5
			end
			task.wait(0.03)
		end
		return nil
	end

	local function f1786(p1514, p1515, p1516, p1517)
		if p1514 == players68.LocalPlayer then
			return false
		end
		if p1517 and v5199.isAlly and v5199.isAlly(p1514) then
			return false
		end
		local t4947 = p1514.Character
		if t4947 then
			t4947 = t4947:FindFirstChild("HumanoidRootPart")
		end
		if not t4947 then
			return false
		end
		local v5212
		v5212 = (t4947.Position - p1515).Magnitude <= p1516
		return v5212
	end

	local function f1787(p1518)
		local humanoidRootPart75 = f1780()
		if humanoidRootPart75 then
			humanoidRootPart75 = humanoidRootPart75:FindFirstChild("HumanoidRootPart")
		end
		if not humanoidRootPart75 then
			return false
		end
		local Position21 = humanoidRootPart75.Position
		local CFrame6 = humanoidRootPart75.CFrame
		humanoidRootPart75.CFrame = CFrame.new(Position21.X, p1518, Position21.Z) * (CFrame6 - Position21)
		return true
	end

	local v5213 = false
	local LeftControl2 = Enum.KeyCode.LeftControl
	local v5214 = 2
	local v5215 = 4500

	local function f1788()
		local function f1789()
			local v5216 = false
			if not f1784() then
				f1777(LeftControl2)
				v5216 = true
				task.wait(0.1)
			end
			f1782("Tacet")
			local v5217 = f1785(v5214)
			if not v5217 then
				if v5216 then
					f1777(LeftControl2)
				end
				v5198.warnNotify("Tacet Vanish — circle did not spawn (skipping TP).")
				return
			end
			local humanoidRootPart76 = f1780()
			if humanoidRootPart76 then
				humanoidRootPart76 = humanoidRootPart76:FindFirstChild("HumanoidRootPart")
			end
			if not humanoidRootPart76 then
				v5198.warnNotify("Tacet Vanish — no HumanoidRootPart.")
				return
			end
			local Position22 = humanoidRootPart76.Position
			local v5218
			v5218 = v5197.expectToggleValue("TacetVanishFilterAllies") == true
			local v5219, v5220, f1790
			f1790, v5220, v5219 = ipairs(players68:GetPlayers())
			local _leave105 = false
			local t4948
			while true do
				v5219, t4948 = f1790(v5220, v5219)
				if v5219 == nil then
					break
				end
				if f1786(t4948, Position22, v5217, v5218) then
					_leave105 = true
					break
				end
			end
			if not _leave105 then
				t4948 = nil
			end
			if t4948 then
				if v5216 then
					f1777(LeftControl2)
				end
				v5198.warnNotify(
					"Tacet Vanish aborted — %s in field (%.0f studs).",
					t4948.Name,
					v5217
				)
			else
				f1787(v5215)
				v5198.successNotify("Tacet Vanish — TP'd to Y=%d.", v5215)
			end
		end

		local v5221, v5222
		v5222, v5221 = pcall(f1789)
		if not v5222 then
			v5198.warn("Tacet Vanish error: %s", tostring(v5221))
		end
	end

	local v5223 = 4500

	local function f1791()
		local function f1792()
			if f1787(v5223) then
				v5198.successNotify("Regular Teleport — TP'd to Y=%d.", v5223)
			else
				v5198.warnNotify("Regular Teleport — no HumanoidRootPart.")
			end
		end

		local v5224, v5225
		v5225, v5224 = pcall(f1792)
		if not v5225 then
			v5198.warn("Regular Teleport error: %s", tostring(v5224))
		end
	end

	local v5226 = 4500

	local function f1793(p1519, p1520, p1521)
		local function f1794()
			local t4949 = players68.LocalPlayer
			local Character58
			if t4949 then
				Character58 = t4949.Character
			else
				Character58 = t4949
			end
			if t4949 then
				t4949 = t4949:FindFirstChild("Backpack")
			end
			if not (Character58 and t4949) then
				v5198.warnNotify("%s — no character / backpack.", p1519)
				return
			end
			if not t4949:FindFirstChild(p1520) then
				v5198.warnNotify("%s — %s not equipped.", p1519, p1520)
				return
			end
			local v5227 = Character58:FindFirstChild("CharacterHandler")
			if v5227 then
				v5227 = Character58.CharacterHandler:FindFirstChild("Requests")
			end
			local castResonance
			if v5227 then
				castResonance = v5227:FindFirstChild("CastResonance")
			else
				castResonance = v5227
			end
			if v5227 then
				v5227 = v5227:FindFirstChild("ResonanceRelease")
			end
			if not castResonance then
				v5198.warnNotify("%s — CastResonance remote unavailable.", p1519)
				return
			end
			castResonance:FireServer()
			if v5227 then
				local v5228 = v5227

				local function f1795()
					local function f1796()
						v5228:FireServer()
					end

					pcall(f1796)
				end

				task.delay(0.05, f1795)
			end
			task.wait(p1521)
			if f1787(v5226) then
				v5198.successNotify("%s — TP'd to Y=%d.", p1519, v5226)
			else
				v5198.warnNotify("%s — no HumanoidRootPart.", p1519)
			end
		end

		local v5229, v5230
		v5230, v5229 = pcall(f1794)
		if not v5230 then
			v5198.warn("%s error: %s", p1519, tostring(v5229))
		end
	end

	local function f1797()
		f1793("Smoke Screen TP", "Resonance:Smokescreen", 0.8)
	end

	local function f1798()
		f1793("Portals TP", "Resonance:Portals", 1.5)
	end

	function t4943.fakeVanish()
		if v5213 then
			return
		end
		if not t4943.isInDepths() then
			v5198.warnNotify("Fake Vanish — Depths only.")
			return
		end
		v5213 = true
		local v5231 = v5197.expectOptionValue("FakeVanishMode")
		if not v5231 then
			v5231 = "Tacet Vanish"
		end
		if v5231 == "Regular Teleport" then
			f1791()
		elseif v5231 == "Smoke Screen TP" then
			f1797()
		elseif v5231 == "Portals TP" then
			f1798()
		else
			f1788()
		end
		v5213 = false
	end

	local v5232 = t4944.new()
	local _ = setmetatable
	local t4950 = { __mode = "k" }
	local v5233 = setmetatable({}, t4950)
	local _ = setmetatable
	local t4951 = { __mode = "k" }
	local v5234 = setmetatable({}, t4951)
	local _ = setmetatable
	t4951 = {}
	local t4952 = { __mode = "k" }
	local v5235 = setmetatable(t4951, t4952)
	t4951 = 0
	local v5236 = 1
	local v5237 = 1000
	local v5238 = 30
	local v5239 = 5

	local function f1799(...)
		if not v5197.expectToggleValue("DepthsTPDetector") then
			return
		end
		if not t4943.isInDepths() then
			return
		end
		local v5240 = os.clock()
		if v5240 < t4951 then
			return
		end
		local LocalPlayer61 = players68.LocalPlayer
		local t4953
		if LocalPlayer61 then
			t4953 = LocalPlayer61.Character
		else
			t4953 = LocalPlayer61
		end
		if t4953 then
			t4953 = t4953:FindFirstChild("HumanoidRootPart")
		end
		if not t4953 then
			return
		end
		local Position23 = t4953.Position
		local v5241 = v5197.expectOptionValue("DepthsTPDetectorRange")
		if not v5241 then
			v5241 = 2000
		end
		local v5242, v5243, f1800
		f1800, v5243, v5242 = ipairs(players68:GetPlayers())
		while true do
			local _continue106 = false
			local t4954
			v5242, t4954 = f1800(v5243, v5242)
			if v5242 == nil then
				break
			end
			if t4954 ~= LocalPlayer61 then
				local t4955 = t4954.Character
				if t4955 then
					t4955 = t4955:FindFirstChild("HumanoidRootPart")
				end
				if t4955 then
					local Position24 = t4955.Position
					local t4956 = v5233[t4954]
					v5233[t4954] = Position24
					local stack27 = v5234[t4954]
					if not stack27 then
						stack27 = {}
						v5234[t4954] = stack27
					end
					local t4957 = { t = v5240, y = Position24.Y }
					stack27[#stack27 + 1] = t4957
					while stack27[1] and v5236 < v5240 - stack27[1].t do
						table.remove(stack27, 1)
					end
					local v5244 = v5235[t4954]
					if not (v5244 and v5240 < v5244 or #stack27 < 2) then
						if t4956 then
							local v5245 = t4956.X - Position23.X
							local v5246 = t4956.Y - Position23.Y
							local v5247 = t4956.Z - Position23.Z
							if v5241 * v5241 < v5245 * v5245 + v5246 * v5246 + v5247 * v5247 then
								_continue106 = true
							end
						end
						if _continue106 then
							continue
						end
						local huge17 = math.huge
						local v5248 = -math.huge
						for _, t4958 in ipairs(stack27) do
							if t4958.y < huge17 then
								huge17 = t4958.y
							end
							if v5248 < t4958.y then
								v5248 = t4958.y
							end
						end
						local v5249 = v5248 - huge17
						if 500 <= v5249 then
							v5198.warn(
								"[TPDet] %s window-delta=%.0f (%d samples / %.2fs) range=%d threshold=%d",
								t4954.Name,
								v5249,
								#stack27,
								v5236,
								v5241,
								v5237
							)
						end
						if v5237 <= v5249 then
							t4951 = v5240 + v5238
							local v5250 = Position24.Y + v5239
							v5198.warnNotify(
								"TP Detector — %s jumped %.0f studs in Y. Following to Y=%.0f.",
								t4954.Name,
								v5249,
								v5250
							)

							local function f1801()
								if pcall(f1787, v5250) then
									v5198.successNotify(
										"TP Detector — TP'd to Y=%.0f (%ds debounce).",
										v5250,
										v5238
									)
								end
							end

							task.spawn(f1801)
							return
						end
					end
				else
					v5233[t4954] = nil
					v5234[t4954] = nil
				end
			end
		end
	end

	local function f1802(p1522)
		v5233[p1522] = nil
		v5234[p1522] = nil
		v5235[p1522] = nil
	end

	local v5251 = 3

	local function f1803(p1523)
		local function f1804()
			v5233[p1523] = nil
			v5234[p1523] = nil
			v5235[p1523] = os.clock() + v5251
		end

		p1523.CharacterAdded:Connect(f1804)
	end

	function t4943.init()
		v5232:add(v5200.new(runService29.Heartbeat):connect("DepthsEscape_TPDetector", f1799))
		v5232:add(v5200.new(players68.PlayerAdded):connect("DepthsEscape_PlayerAdded", f1803))
		v5232:add(v5200.new(players68.PlayerRemoving):connect("DepthsEscape_PlayerRemoving", f1802))
		for _, v5252 in ipairs(players68:GetPlayers()) do
			if v5252 ~= players68.LocalPlayer then
				f1803(v5252)
			end
		end
		v5198.warn("DepthsEscape initialized.")
	end

	function t4943.detach()
		v5232:clean()
	end

	function t4943.isInDepths()
		local function f1805()
			local v5253 = replicatedStorage27:FindFirstChild("Info")
			if v5253 then
				v5253 = v5253:FindFirstChild("RealmInfo")
			end
			if v5253 then
				return p1510(v5253).CurrentWorld
			end
			return nil
		end

		local v5254, v5255
		v5255, v5254 = pcall(f1805)
		if v5255 then
			v5255 = v5254 == "Depths"
		end
		return v5255
	end

	return t4943
