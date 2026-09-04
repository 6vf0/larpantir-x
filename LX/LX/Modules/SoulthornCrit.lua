		local v3608 = getfenv().Action

		local function f1153(self, timing)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if not hrp:WaitForChild("REP_SOUND_18511675827", 0.1) then
				return
			end
			local action = v3608.new()
			action._when = 200
			action._type = v193
			action.hitbox = Vector3.new(30, 30, 30)
			action.name = "Soulthorn 3 Stacks Timing"
			return (self:action(timing, action))
		end

		return f1153
	
