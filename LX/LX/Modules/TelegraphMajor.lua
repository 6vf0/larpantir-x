		local v3629 = getfenv().Action
		local _ = getfenv().Waiter
		local Finder4 = getfenv().Finder
		local players37 = game:GetService("Players")

		local function f1163(self, timing)
			if not self.owner then
				return
			end
			local v3630 = players37.LocalPlayer
			if v3630 then
				v3630 = players37.LocalPlayer.Character
			end
			if not v3630 then
				return
			end
			if self.owner ~= v3630 then
				return
			end
			if not Finder4.entity("lordregent") then
				return
			end
			local action = v3629.new()
			action._when = 1000
			action._type = "Teleport Up"
			action.ihbc = true
			action.name = "Lord Regent Lariat"
			self:action(timing, action)
		end

		return f1163
	
