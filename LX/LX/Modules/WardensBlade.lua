		local RepeatInfo7 = getfenv().RepeatInfo
		local Latency38 = getfenv().Latency

		local function f1187(p1084, p1085)
			local function f1188()
				local iceBladeCenter = p1084.entity:FindFirstChild("IceBladeCenter")
				if not iceBladeCenter then
					return
				end
				if iceBladeCenter:FindFirstChild("IceSword") then
					return true
				end
			end

			p1084:hook("rc", f1188)
			local info = RepeatInfo7.new(p1085, Latency38.rdelay(), p1084:uid(10))
			info.track = p1084.track
			p1085.fhb = false
			p1085.ieae = true
			p1085.iae = true
			p1085.rpue = true
			p1085.duih = true
			p1085.imdd = 0
			p1085.imxd = 100
			p1085._rsd = 750
			p1085._rpd = 400
			p1085.hitbox = Vector3.new(15, 15, 15)
			p1084:srpue(p1084.entity, p1085, info)
		end

		return f1187
	
