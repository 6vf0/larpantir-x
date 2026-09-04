		local Action55 = getfenv().Action
		local Mantra5 = getfenv().Mantra

		local function f977(self, timing)
			local data = Mantra5.data(self.entity, "Mantra:PalmFire{{Fire Palm}}")
			local v3223 = data.stratus * 3
			local v3224 = data.cloud * 2
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if hrp:WaitForChild("REP_SOUND_4377231054", 0.1) then
				local v3225 = Action55.new()
				v3225._when = 450
				v3225._type = v193
				v3225.hitbox = Vector3.new(30, 20, 30)
				v3225.name = "Gale Punch Timing"
				return (self:action(timing, v3225))
			end
			local v3226 = Action55.new()
			v3226._when = 300
			v3226._type = v193
			v3226.hitbox = Vector3.new(25, 25, 55 + (v3223 + v3224))
			v3226.name = "Fire Palm Timing"
			return (self:action(timing, v3226))
		end

		return f977
	
