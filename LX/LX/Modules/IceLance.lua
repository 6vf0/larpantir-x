		local Action82 = getfenv().Action
		local QueuedBlocking = getfenv().QueuedBlocking

		local function f1024(p869, p870)
			local distance25 = p869:distance(p869.entity)
			local v3313 = Action82.new()
			v3313._when = math.min(400 + distance25 * 7.5)
			v3313._type = "Start Block"
			v3313.hitbox = Vector3.new(19, 15, 26)
			v3313.name = string.format("(%.2f) Dynamic Ice Lance Timing", distance25)
			p869:action(p870, v3313)
			local v3314 = Action82.new()
			v3314._when = math.min(700 + distance25 * 13)
			v3314.ihbc = true
			v3314._type = "End Block"
			v3314.name = string.format("(%.2f) Dynamic Ice Lance End", distance25)
			p869:action(p870, v3314)
			local track = p869.track
			if not track then
				return
			end

			local function f1025()
				while track.IsPlaying do
					task.wait()
				end
				QueuedBlocking.stop("Defender_StartBlock")
				QueuedBlocking.stop("Defender_Deflect")
				QueuedBlocking.stop("Defender_BlockFallback")
			end

			task.spawn(f1025)
		end

		return f1024
	
