		local v3511 = getfenv().Action

		local function f1103(self, timing)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if not hrp:FindFirstChild("REP_SOUND_2786917519") then
				return
			end
			local action = v3511.new()
			action._when = 0
			action._type = v193
			action.hitbox = Vector3.new(19, 14, 12)
			action.name = "Sanguine Dive Timing"
			self:action(timing, action)
		end

		return f1103
	
