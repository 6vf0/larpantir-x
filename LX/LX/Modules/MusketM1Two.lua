		local v3385 = getfenv().Action
		local v3386 = 0.75
		local v3387 = 2
		local Weapon5 = getfenv().Weapon
		local v3388 = 2.2

		local function f1055(p915, p916)
			local Speed3 = p915.track.Speed
			if Speed3 < v3386 then
				return (p915:notify(
					p916,
					"MusketM1Two — speed %.2f below M1 floor %.2f. Looks like the crit; skipping.",
					Speed3,
					v3386
				))
			end
			if v3387 < Speed3 then
				return (p915:notify(
					p916,
					"MusketM1Two — speed %.2f above M1 ceiling %.2f. Unknown variant; skipping.",
					Speed3,
					v3387
				))
			end
			local t4404 = Weapon5.data(p915.entity)
			if not t4404 then
				return (p915:notify(p916, "MusketM1Two — no weapon data."))
			end
			if not p915.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			p916.htype = Enum.PartType.Ball
			p916.fhb = false
			p916.hso = -5
			p916.nvfb = true
			p916.pbfb = true
			p916.ndfb = false
			p916.bfht = 0.3
			p916.dp = false
			p916.pfh = true
			p916.phd = false
			p916.duih = false
			p916.ffh = true
			p916.pfht = 0.5
			p916.phds = 0.6
			repeat
				task.wait()
			until p915.track.Speed ~= Speed3
			local v3389 = 0.15 / p915.track.Speed
			if p915.track.Speed == 0 then
				v3389 = 0.1
			end
			if p915.track.Speed < v3386 then
				return (p915:notify(
					p916,
					"MusketM1Two — settled speed %.2f below M1 floor. Crit late-detected; skipping.",
					p915.track.Speed
				))
			end
			p916.bp = true
			p916.bpd = math.clamp(v3389 * 0.6, 0.15, 0.3)
			p916.bpw = 0.1
			p916.bpf = 0.1
			p916.vfl = true
			p916.drl = true
			p916.bpwTrail = true
			local v3390 = v3385.new()
			v3390._when = v3389 * 1000
			v3390._type = v193
			local v3391 = t4404.length * v3388
			v3390.hitbox = Vector3.new(v3391, v3391, v3391)
			v3390.name = string.format(
				"(%.2f) MusketM1Two — Speed=%.2f Windup=%.0fms",
				t4404.length,
				p915.track.Speed,
				v3389 * 1000
			)
			p915:action(p916, v3390)
		end

		return f1055
	
