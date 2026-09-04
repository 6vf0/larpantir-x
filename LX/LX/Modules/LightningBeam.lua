		local Action94 = getfenv().Action

		local function f1041(self, timing)
			local humanoid = self.entity:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			local animator = humanoid:FindFirstChildOfClass("Animator")
			if not animator then
				return
			end
			local tracks = animator:GetPlayingAnimationTracks()
			local _ = next
			local v3342 = nil
			while true do
				local t4397
				v3342, t4397 = next(tracks, v3342)
				if v3342 == nil then
					break
				end
				if t4397.Animation.AnimationId == "rbxassetid://7618253833" then
					local v3343 = Action94.new()
					v3343._when = 0
					v3343._type = "Start Block"
					v3343.hitbox = Vector3.new(15, 15, 90)
					v3343.name = "Shared Soul Beam Start"
					self:action(timing, v3343)
					local v3344 = Action94.new()
					v3344._when = 5000
					v3344._type = "End Block"
					v3344.hitbox = Vector3.new(15, 15, 90)
					v3344.name = "Shared Soul Beam End"
					return (self:action(timing, v3344))
				end
			end
			local v3345 = Action94.new()
			v3345._when = 0
			v3345._type = v193
			v3345.hitbox = Vector3.new(15, 15, 90)
			v3345.name = "Dynamic Lightning Beam Timing"
			return (self:action(timing, v3345))
		end

		return f1041
	
