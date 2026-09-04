		local Action73 = getfenv().Action
		local Finder2 = getfenv().Finder

		local function f1004(self, timing)
			local chaser = Finder2.entity("chaser")
			if not chaser then
				return
			end
			local hrp = chaser:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			timing.duih = false
			timing.uhc = false
			if hrp:WaitForChild("TelegraphAttach", 0.1) then
				local v3274 = Action73.new()
				v3274._when = 585
				v3274._type = "Forced Full Dodge"
				v3274.ihbc = true
				v3274.name = "Dodge Hit Tendril Timing"
				return (self:action(timing, v3274))
			end
			local v3275 = Action73.new()
			v3275._when = 600
			v3275._type = v193
			v3275.ihbc = true
			v3275.name = "Hit Tendril Timing"
			return (self:action(timing, v3275))
		end

		return f1004
	
