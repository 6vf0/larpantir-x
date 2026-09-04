		local v3651 = getfenv().Action
		local players39 = game:GetService("Players")

		local function f1174(self, timing)
			local v3652 = players39.LocalPlayer
			if v3652 then
				v3652 = players39.LocalPlayer.Character
			end
			if v3652 then
				v3652 = players39.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			end
			if not v3652 then
				return
			end
			local _ = next
			local v3653, v3654
			v3654, v3653 = v3652:GetPlayingAnimationTracks()
			while true do
				local t4451
				v3653, t4451 = next(v3654, v3653)
				if v3653 == nil then
					break
				end
				if t4451.Animation.AnimationId == "rbxassetid://7585268054" then
					return
				end
			end
			repeat
				task.wait()
			until not (self.part.Parent and not (self:distance(self.part) < 20))
			local v3655 = v3651.new()
			v3655._when = 100
			v3655._type = "Start Block"
			v3655.name = "Tornado Start Block Timing"
			self:action(timing, v3655)
			local v3656 = v3651.new()
			v3656._when = 4200
			v3656._type = "End Block"
			v3656.name = "Tornado End Block Timing"
			return (self:action(timing, v3656))
		end

		return f1174
	
