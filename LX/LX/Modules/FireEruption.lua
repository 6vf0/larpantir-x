		local Action52 = getfenv().Action
		local Mantra4 = getfenv().Mantra

		local function f973(self, timing)
			local data = Mantra4.data(self.entity, "Mantra:EruptionFire{{Fire Eruption}}")
			local range = data.magnifying * 4 + data.glass * 3
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if hrp:WaitForChild("REP_SOUND_3755636152", 0.1) then
				local v3212 = Action52.new()
				v3212._when = 450
				v3212._type = v193
				v3212.hitbox = Vector3.new(20, 15, 20)
				v3212.name = "(1) Ignition Crit Timing"
				self:action(timing, v3212)
				local v3213 = Action52.new()
				v3213._when = 900
				v3213._type = v193
				v3213.hitbox = Vector3.new(40, 15, 40)
				v3213.name = "(2) Ignition Crit Timing"
				self:action(timing, v3213)
			elseif hrp:WaitForChild("REP_SOUND_13263429067", 0.1) then
				local v3214 = Action52.new()
				v3214._when = 250
				v3214._type = v193
				v3214.hitbox = Vector3.new(30, 15, 35)
				v3214.name = "(1) Pleetsky's Inferno Crit"
				self:action(timing, v3214)
			else
				local v3215 = Action52.new()
				v3215._when = 150
				v3215._type = v193
				v3215.hitbox = Vector3.new(30 + range, 25, 35 + range)
				v3215.name = "(1) Fire Eruption Timing"
				self:action(timing, v3215)
				local v3216 = Action52.new()
				v3216._when = 900
				v3216._type = v193
				v3216.hitbox = Vector3.new(30 + range, 25, 30 + range)
				v3216.name = "(2) Fire Eruption Timing"
				self:action(timing, v3216)
			end
		end

		return f973
	
