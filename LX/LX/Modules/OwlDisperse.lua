		local Logger2 = getfenv().Logger
		local RepeatInfo4 = getfenv().RepeatInfo
		local Latency27 = getfenv().Latency

		local function f1059(p922, p923)
			local owner2 = p922.owner
			if not owner2 then
				return
			end
			local Duration = p922.data.Duration
			if not Duration then
				return
			end

			local function f1060(_, p924)
				if Duration + 0.4 <= os.clock() - p924.start then
					return (Logger2.warn(
						"(%.2f) Stopping RPUE '%s' because we've went past the duration.",
						Duration,
						p923.name
					))
				end
				return true
			end

			p922:hook("rc", f1060)
			p923.fhb = false
			p923.ndfb = true
			p923.rpue = true
			p923._rsd = Duration / 2.5 * 1000
			p923._rpd = 250
			p923.imxd = 120
			p923.imdd = 0
			p922:srpue(
				owner2,
				p923,
				(RepeatInfo4.new(p923, Latency27.rdelay(), p922:uid(10)))
			)
		end

		return f1059
	
