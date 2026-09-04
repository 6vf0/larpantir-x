		local Action75 = getfenv().Action
		local Mantra10 = getfenv().Mantra
		local _ = getfenv().Signal

		local function f1006(self, timing)
			local mantra = Mantra10.data(self.entity, "Mantra:CarveIce{{Ice Carve}}")
			local v3277 = mantra.stratus * 1.2 + mantra.cloud * 0.9
			local distance22 = self:distance(self.entity)
			if mantra.spring then
				timing.iae = true
				timing.mat = 1000
				timing.hitbox = Vector3.new(40, 32, 50)
				local action = Action75.new()
				action._when = math.min(100 + distance22 * 6)
				action._type = "Dodge"
				action.hitbox = Vector3.new(40, 32, 50)
				action.ihbc = true
				action.name = "Ice Carve Spring Spark"
				return (self:action(timing, action))
			end
			timing.ffh = true
			timing.pfh = true
			timing.fhb = true
			timing.rpue = false
			timing.duih = true
			timing.hitbox = Vector3.new(12 + v3277, 12 + v3277, 12 + v3277)
			local v3279 = Action75.new()
			v3279._when = 150
			v3279._type = "Start Block"
			v3279.name = "Ice Carve Start"
			self:action(timing, v3279)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			local humanoid = self.entity:FindFirstChildOfClass("Humanoid")
			if not (hrp and humanoid) then
				return
			end
			repeat
				task.wait()
			until not self.track.IsPlaying
			local _ = next
			local v3280, v3281
			v3281, v3280 = humanoid:GetPlayingAnimationTracks()
			local _leave58 = false
			local t4380
			while true do
				v3280, t4380 = next(v3281, v3280)
				if v3280 == nil then
					break
				end
				if t4380.Animation.AnimationId == "rbxassetid://15714151635" then
					_leave58 = true
					break
				end
			end
			if not _leave58 then
				t4380 = nil
			end
			if t4380 then
				repeat
					task.wait()
				until not t4380.IsPlaying
				task.wait(0.1)
			end
			local v3282 = Action75.new()
			v3282._when = 0
			v3282._type = "End Block"
			v3282.ihbc = true
			v3282.name = "Ice Carve End"
			self:action(timing, v3282)
		end

		return f1006
	
