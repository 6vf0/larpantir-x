		local Action47 = getfenv().Action
		local players26 = game:GetService("Players")

		local function f965(self, timing)
			local player = players26:GetPlayerFromCharacter(self.entity)
			if not player then
				return
			end
			local backpack = player:FindFirstChild("Backpack")
			if not backpack then
				return
			end
			local assumeJailer = backpack:FindFirstChild("Talent:Rending Needle: Jailer")
			local action = Action47.new()
			local v3195
			v3195 = assumeJailer and 0 or assumeJailer
			if not v3195 then
				v3195 = 700
			end
			action._when = v3195
			action._type = v193
			action.hitbox = Vector3.new(100, 100, 100)
			assumeJailer = assumeJailer and "Jailer Timing" or "Enforcer Pull Human Timing"
			action.name = assumeJailer
			return (self:action(timing, action))
		end

		return f965
	
