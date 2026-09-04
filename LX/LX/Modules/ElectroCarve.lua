		local _ = getfenv().Action
		local RepeatInfo2 = getfenv().RepeatInfo
		local Latency11 = getfenv().Latency
		local _ = getfenv().Signal

		local function f962(p782, p783)
			p783.ffh = true
			p783.fhb = true
			p783.rpue = false
			p783.duih = true
			p783._rpd = 100
			p783._rsd = 300
			local v3191 = Vector3.new(14, 14, 14)
			p783.hitbox = v3191
			v3191 = false

			local function f963()
				return v3191
			end

			p782:hook("rc", f963)
			local info = RepeatInfo2.new(p783, Latency11.rdelay(), p782:uid(10))
			info.track = p782.track
			p782:srpue(p782.entity, p783, info)
			if not p782.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			if not p782.entity:FindFirstChildOfClass("Humanoid") then
				return
			end
			v3191 = true
			repeat
				task.wait()
			until not p782.track.IsPlaying
			task.wait(0.8)
			v3191 = false
		end

		return f962
	
