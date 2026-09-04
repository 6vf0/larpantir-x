		local Action95 = getfenv().Action

		local function f1042(self, timing)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if not hrp:WaitForChild("REP_SOUND_5010389678", 0.4) then
				return
			end
			local action = Action95.new()
			action._when = 150
			action._type = v193
			action.hitbox = Vector3.new(12, 12, 12)
			action.name = "Lightning Clones Timing"
			return (self:action(timing, action))
		end

		return f1042
	
