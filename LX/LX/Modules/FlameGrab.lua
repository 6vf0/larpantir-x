		local Action58 = getfenv().Action
		local _ = getfenv().HitboxOptions
		local _ = getfenv().StateListener
		local PartTiming11 = getfenv().PartTiming
		local Defense11 = getfenv().Defense
		local Logger = getfenv().Logger

		local function f981(p813, p814)
			p814.duih = false
			p814.fhb = false
			local v3232 = Action58.new()
			v3232._when = math.floor(100 / math.max(p813.track.Speed, 0.1))
			v3232._type = v193
			v3232.hitbox = Vector3.new(20, 20, 20)
			v3232.name = string.format(
				"(1) (%.2f) Dynamic Flame Grab Timing",
				p813.track.Speed
			)
			p813:action(p814, v3232)
			repeat
				task.wait()
			until 0.25 <= p813.track.TimePosition or not p813.track.IsPlaying

			local function f982()
				local t4368 = p813.entity
				if t4368 then
					t4368 = p813.entity:FindFirstChild("BlueFireHand", true)
				end
				if not t4368 then
					return nil
				end
				if t4368:IsA("BasePart") then
					return t4368
				end
				if t4368:IsA("Model") then
					if t4368.PrimaryPart then
						return t4368.PrimaryPart
					end
					for _, value53 in ipairs(t4368:GetDescendants()) do
						if value53:IsA("BasePart") then
							return value53
						end
					end
				end
				local Parent5 = t4368.Parent
				while Parent5 do
					if Parent5:IsA("BasePart") then
						return Parent5
					end
					Parent5 = Parent5.Parent
				end
				return nil
			end

			local function f983()
				local v3233 = os.clock()
				local v3234 = nil
				while os.clock() - v3233 < 10 do
					task.wait()
					if not (p813.entity and p813.entity.Parent) then
						return
					end
					local v3235 = f982()
					if v3235 then
						if v3234 ~= v3235 then
							local v3236 = v3235

							local function f984()
								Logger.warn(
									"[FlameGrab] attaching PartDefender to BlueFireHand: %s (%s)",
									v3236.Name,
									v3236.ClassName
								)
							end

							pcall(f984)
							local v3237 = Action58.new()
							v3237._type = v193
							v3237._when = 0
							v3237.name = "Flame Grab BlueFireHand"
							local pt = PartTiming11.new()
							pt.duih = true
							pt.fhb = true
							pt.uhc = true
							pt.name = "BlueFireHand"
							pt.hitbox = Vector3.new(25, 25, 25)
							pt.actions:push(v3237)
							pt.cbm = true
							local v3238 = Defense11.cdpo(v3235, pt)

							local function f985()
								Logger.warn("[FlameGrab] cdpo returned: %s", tostring(v3238))
							end

							pcall(f985)
							v3234 = v3235
						end
					elseif v3234 then
						return
					end
				end
			end

			task.spawn(f983)
		end

		return f981
	
