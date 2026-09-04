		local v3414 = getfenv().Action

		local function f1067(self, timing)
			if not self.entity:FindFirstChildOfClass("Humanoid") then
				return
			end
			local action = v3414.new()
			action._when = 900
			action._type = "Forced Full Dodge"
			action.hitbox = Vector3.new(80, 250, 80)
			action.name = string.format("(%.2f) Dynamic Primadon Timing", self.track.Speed)
			return (self:action(timing, action))
		end

		return f1067
	
