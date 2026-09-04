		local Action77 = getfenv().Action
		local Mantra11 = getfenv().Mantra

		local function f1014(self, timing)
			local distance = self:distance(self.entity)
			local data = Mantra11.data(self.entity, "Mantra:EruptionMetal{{Metal Eruption}}")
			local range = data.stratus * 2.5 + data.cloud * 1.5
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if hrp:WaitForChild("REP_SOUND_13263429067", 0.1) then
				local v3292 = Action77.new()
				v3292._when = math.min(200 + distance * 15)
				v3292._type = v193
				v3292.hitbox = Vector3.new(23 + range, 20, 30 + range)
				v3292.name = string.format("(%.2f) Dynamic Metal Eruption Timing", distance)
				return (self:action(timing, v3292))
			end
			local v3293 = Action77.new()
			v3293._when = math.min(525 + distance * 13.5)
			v3293._type = "Dodge"
			v3293.hitbox = Vector3.new(22, 20, 30)
			v3293.name = string.format("(%.2f) Dynamic Ice Eruption Timing", distance)
			return (self:action(timing, v3293))
		end

		return f1014
	
