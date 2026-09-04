		local RepeatInfo6 = getfenv().RepeatInfo
		local Latency37 = getfenv().Latency
		local PartTiming27 = getfenv().PartTiming

		local function f1148(p1027, _)
			local v3601 = PartTiming27.new()
			v3601.name = "SinisterHaloRepeat"
			v3601.duih = true
			v3601.hitbox = Vector3.new(20, 20, 20)
			v3601.fhb = false
			v3601.ndfb = true
			v3601._rsd = 0
			v3601._rpd = 200
			v3601.imxd = 120
			v3601.imdd = 0

			function v3601.rsd()
				return v3601._rsd / 1000
			end

			function v3601.rpd()
				return v3601._rpd / 1000
			end

			local function f1149()
				return p1027.part.Parent
			end

			p1027:hook("rc", f1149)
			local v3602 = RepeatInfo6.new(v3601, Latency37.rdelay(), p1027:uid(10))
			p1027:srpue(p1027.part, v3601, v3602)
		end

		return f1148
	
