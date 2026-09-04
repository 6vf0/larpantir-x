		local Action48 = getfenv().Action

		local function f966(self, timing)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if hrp:WaitForChild("REP_SOUND_13263429067", 0.1) then
				local distance15 = self:distance(self.entity)
				local v3196 = Action48.new()
				v3196._when = math.min(310 + distance15 * 13, 1000)
				v3196._type = v193
				v3196.hitbox = Vector3.new(35, 20, 50)
				v3196.name = "Metal Eruption Timing"
				return (self:action(timing, v3196))
			end
			local distance16 = self:distance(self.entity)
			local v3197 = Action48.new()
			v3197._when = 470
			if 13 <= distance16 then
				v3197._when = 570
			end
			if 16 <= distance16 then
				v3197._when = 590
			end
			if 20 <= distance16 then
				v3197._when = 770
			end
			v3197._type = "Dodge"
			v3197.hitbox = Vector3.new(25, 20, 30)
			v3197.name = "Ice Eruption Timing"
			return (self:action(timing, v3197))
		end

		return f966
	
