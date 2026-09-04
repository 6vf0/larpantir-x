	local t4303 = {}
	local Configuration = p655("Utility/Configuration")
	local v2998 = p655("Game/PlayerScanning")
	local v2999 = p655("Utility/Table")
	local v3000 = p655("Features/Combat/Objects/Target")
	local players22 = game:GetService("Players")
	local v3001 = Random.new()

	local function f881(p656)
		local v3002 = Configuration.expectOptionValue(p656)
		if not v3002 then
			v3002 = 0
		end
		if v3002 <= 0 then
			return false
		end
		local v3003
		v3003 = v3001:NextNumber(1, 100) <= v3002
		return v3003
	end

	local v3004 = 0
	local v3005, f882
	local v3006 = 0.03

	function t4303.viable()
		local v3007 = os.clock()
		if v3005 and v3007 - v3004 < v3006 then
			return v3005
		end
		v3004 = v3007
		v3005 = f882()
		return v3005
	end

	local v3008 = 2500

	f882 = function()
		local live8 = workspace:FindFirstChild("Live")
		if not live8 then
			return {}
		end
		local t4304 = shared.LarpantirX_LP
		if not t4304 then
			t4304 = players22.LocalPlayer
		end
		if t4304 then
			t4304 = t4304.Character
		end
		if not t4304 then
			return {}
		end
		local humanoidRootPart22
		if t4304 then
			humanoidRootPart22 = t4304:FindFirstChild("HumanoidRootPart")
		else
			humanoidRootPart22 = t4304
		end
		if not humanoidRootPart22 then
			return {}
		end
		local t4305 = {}
		local _ = next
		local v3009, v3010
		v3010, v3009 = live8:GetChildren()
		while true do
			local v3011
			v3009, v3011 = next(v3010, v3009)
			if v3009 == nil then
				break
			end
			if v3011 ~= t4304 then
				local GetPlayerFromCharacter = players22:GetPlayerFromCharacter(v3011)
				if (GetPlayerFromCharacter or not f881("IgnoreMobs")) and
					not (GetPlayerFromCharacter and f881("IgnorePlayers")) then
					local FindFirstChildWhichIsA7 = v3011:FindFirstChildWhichIsA("Humanoid")
					if FindFirstChildWhichIsA7 then
						local humanoidRootPart23 = v3011:FindFirstChild("HumanoidRootPart")
						if humanoidRootPart23 and not (FindFirstChildWhichIsA7.Health <= 0) and
							not (GetPlayerFromCharacter and
								v2998.isAlly(GetPlayerFromCharacter) and f881("IgnoreAllies")) then
							local Magnitude15 = (humanoidRootPart23.Position - humanoidRootPart22.Position).Magnitude
							if not (v3008 < Magnitude15) then
								t4305[#t4305 + 1] = v3000.new(
									v3011,
									FindFirstChildWhichIsA7,
									humanoidRootPart23,
									0,
									0,
									Magnitude15
								)
							end
						end
					end
				end
			end
		end
		return t4305
	end

	function t4303.best()
		local v3012 = t4303.viable()

		local function f883(p657, p658)
			local v3013
			v3013 = p657.du < p658.du
			return v3013
		end

		table.sort(v3012, f883)
		local v3014 = Configuration.expectOptionValue("MaxTargets")
		if not v3014 then
			v3014 = 4
		end
		return (v2999.slice(v3012, 1, v3014))
	end

	function t4303:find()
		local _ = next
		local v3015, v3016
		v3016, v3015 = t4303.best()
		while true do
			local t4306
			v3015, t4306 = next(v3016, v3015)
			if v3015 == nil then
				break
			end
			if t4306.character == self then
				return t4306
			end
		end
	end

	return t4303
