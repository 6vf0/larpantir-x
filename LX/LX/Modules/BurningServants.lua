		local Action14 = getfenv().Action
		local Mantra2 = getfenv().Mantra
		local _ = getfenv().Signal
		game:GetService("Players")

		local function f923(self, timing)
			if not self.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			local player = game:GetService("Players"):GetPlayerFromCharacter(self.entity)
			if player then
				player = player:FindFirstChild("Backpack")
			end
			if player and player:FindFirstChild("Mantra:SquadFire{{Burning Servants}}") then
				local t4338 = Mantra2.data(self.entity, "Mantra:SquadFire{{Burning Servants}}")
				local v3130 = t4338.stratus * 2 + t4338.cloud * 1
				local v3131 = Action14.new()
				v3131._when = 500
				v3131._type = v193
				v3131.hitbox = Vector3.new(30 + v3130, 25, 30 + v3130)
				v3131.name = "(1) Burning Servants Timing"
				self:action(timing, v3131)
				local v3132 = Action14.new()
				v3132._when = 2300
				v3132._type = v193
				v3132.hitbox = Vector3.new(30 + v3130, 25, 30 + v3130)
				v3132.name = "(2) Burning Servants Timing 2"
				return (self:action(timing, v3132))
			end
			local t4339 = Mantra2.data(self.entity, "Mantra:SquadIce{{Frozen Servants}}")
			local v3133 = t4339.stratus * 2 + t4339.cloud * 1
			local v3134 = Action14.new()
			v3134._when = 750
			v3134._type = v193
			v3134.hitbox = Vector3.new(20 + v3133, 25, 20 + v3133)
			v3134.name = "(1) Frozen Servants Timing"
			self:action(timing, v3134)
			local v3135 = Action14.new()
			v3135._when = 1050
			v3135._type = v193
			v3135.hitbox = Vector3.new(20 + v3133, 25, 20 + v3133)
			v3135.name = "(2) Frozen Servants Timing 2"
			return (self:action(timing, v3135))
		end

		return f923
	
