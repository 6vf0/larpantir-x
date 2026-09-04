		local v3706 = getfenv().Action
		local Weapon11 = getfenv().Weapon
		local Signal5 = getfenv().Signal
		local Configuration4 = getfenv().Configuration
		local _ = getfenv().RepeatInfo
		local _ = getfenv().Latency
		local TaskSpawner6 = getfenv().TaskSpawner
		local _ = getfenv().StateListener
		local t4465 = {
			Fist = 2.7,
			Dagger = 2.7,
			Sword = 2.2,
			Rapier = 2.4,
			Twinblade = 2.4,
			Spear = 2.5,
			Club = 2.4,
			Staff = 2,
			Greatsword = 2,
			Greataxe = 2.2,
			Greathammer = 2.1,
			Greatcannon = 2.1,
			Rifle = 2.2,
			Pistol = 2,
			Bow = 2.1
		}
		local t4466 = {
			Fist = 0.08,
			Dagger = 0.14,
			Sword = 0.16,
			Rapier = 0.1,
			Twinblade = 0.08,
			Spear = 0.14,
			Club = 0.14,
			Staff = 0.12,
			Greatsword = 0.22,
			Greataxe = 0.2,
			Greathammer = 0.2,
			Greatcannon = 0.28,
			Rifle = 0.1,
			Pistol = 0.08,
			Bow = 0.12
		}
		local v3707 = 0.1
		local v3708 = 2.4
		local v3709 = 0.12
		local t4467 = { ["Purple Cloud"] = 2.7 }
		local t4468 = { ["Purple Cloud"] = 0.1 }

		local function f1192(p1092, p1093)
			if p1092.entity.Name:match("evengarde") and
				(p1093.name:match("1SwordSwing1") or p1093.name:match("1SwordSwing2")) then
				if _G.EvengardeSwingGuard and os.clock() - _G.EvengardeSwingGuard < 4 then
					return
				end
				_G.EvengardeSwingGuard = os.clock()
				p1093.ndfb = true
				p1093.pbfb = true
				p1093.bfht = 0.15

				local function f1193()
					task.wait(0.4)
					local v3710 = os.clock()
					while os.clock() - v3710 < 3 do
						local v3711 = v3706.new()
						v3711._when = 0
						v3711._type = v193
						v3711.hitbox = Vector3.new(55, 55, 55)
						v3711.name = "Evengarde Sword Swing"
						p1092:action(p1093, v3711)
						task.wait(0.01)
					end
				end

				TaskSpawner6.spawn("EvengardeSwingParry", f1193)
				return
			end
			local t4469 = Weapon11.data(p1092.entity)
			if not t4469 then
				return
			end
			if not p1092.entity:FindFirstChild("HumanoidRootPart") then
				return
			end
			if p1092._lastWeaponTestSchedule and
				os.clock() - p1092._lastWeaponTestSchedule < v3707 then
				return (p1092:notify(
					p1093,
					"Skipping — duplicate WeaponTest call %.2fs after last action (guard %.2fs).",
					os.clock() - p1092._lastWeaponTestSchedule,
					v3707
				))
			end
			p1092._lastWeaponTestSchedule = os.clock()
			p1093.htype = Enum.PartType.Ball
			p1093.fhb = false
			p1093.hso = -5
			p1093.nvfb = true
			p1093.pbfb = false
			p1093.ndfb = false
			p1093.bfht = 0.3
			p1093.dp = false
			p1093.pfh = true
			p1093.phd = true
			p1093.pfht = 0.25
			p1093.phds = 0.6
			local v3712
			if t4469.type == "Fist" or t4469.type == "Dagger" then
				p1093.pbfb = true
				p1093.bfht = 0.6
				v3712 = t4469.type == "Dagger" and 0.6 or 0.25
				p1093.phds = v3712
				p1093.pfh = false
				p1093.dp = true
			end
			if t4469.type == "Sword" or t4469.type == "Staff" or
				(t4469.type == "Twinblade" or t4469.type == "Spear") or
				(t4469.type == "Club" or t4469.type == "Rifle" or t4469.type == "Pistol") then
				p1093.pbfb = true
				p1093.bfht = 0.3
				p1093.phd = false
				p1093.duih = false
				p1093.ffh = true
				p1093.pfht = 0.5
			end
			if t4469.type == "Greathammer" or t4469.type == "Greatcannon" or
				(t4469.type == "Greatsword" or t4469.type == "Greataxe") then
				p1093.phd = false
				p1093.duih = false
				p1093.ffh = true
				p1093.pfht = 0.5
				p1093.dp = false
			end
			local v3713 = nil
			local Speed6 = p1092.track.Speed
			if t4469.type == "Greataxe" and p1092.track.Speed ~= 1 then
				v3713 = 0.171 / p1092.track.Speed + 0.07
			elseif t4469.type == "Greataxe" and p1092.track.Speed == 1 then
				v3713 = 0.171 / p1092.track.Speed + 0.2 / t4469.ss
			elseif t4469.type == "Greathammer" and p1092.track.Speed ~= 1 then
				v3713 = 0.15 / p1092.track.Speed + 0.15
			elseif t4469.type == "Greathammer" and p1092.track.Speed == 1 then
				v3713 = 0.15 / p1092.track.Speed + 0.2 / t4469.ss
			elseif t4469.type == "Greatcannon" and p1092.track.Speed ~= 1 then
				v3713 = 0.155 / p1092.track.Speed + 0.11
			elseif t4469.type == "Greatcannon" and p1092.track.Speed == 1 then
				v3713 = 0.155 / p1092.track.Speed + 0.25
			elseif t4469.type == "Rapier" then
				v3713 = 0.155 / p1092.track.Speed + 0.07
			elseif t4469.type == "Bow" then
				v3713 = 0.147 / p1092.track.Speed + 0.11
			elseif t4469.type == "Pistol" and not p1093.name:match("Shot") then
				v3713 = 0.3 / t4469.ss
			elseif t4469.type == "Pistol" and p1093.name:match("Shot") then
				repeat
					task.wait()
				until p1092.track.Speed ~= Speed6
				v3713 = 0.075 / p1092.track.Speed
				if p1092.track.Speed == 0 then
					v3713 = 0.1
				end
			elseif t4469.type == "Rifle" and p1093.name:match("2") then
				repeat
					task.wait()
				until p1092.track.Speed ~= Speed6
				v3713 = 0.15 / p1092.track.Speed
				if p1092.track.Speed == 0 then
					v3713 = 0.1
				end
			elseif t4469.type == "Rifle" then
				v3713 = 0.174 / p1092.track.Speed + 0.075
			elseif t4469.type == "Club" then
				v3713 = 0.18 / p1092.track.Speed + 0.05
			elseif t4469.type == "Twinblade" then
				v3713 = 0.15 / p1092.track.Speed
			elseif t4469.type == "Spear" then
				v3713 = 0.15 / p1092.track.Speed + 0.05
			elseif t4469.type == "Greatsword" then
				v3713 = 0.158 / p1092.track.Speed + 0.1
			elseif t4469.type == "Fist" then
				v3713 = 0.14 / p1092.track.Speed + 0.08
			elseif t4469.type == "Dagger" then
				v3713 = 0.15 / p1092.track.Speed + 0.025
			elseif t4469.type == "Staff" then
				v3713 = 0.3
			elseif t4469.type == "Sword" then
				v3713 = 0.15 / p1092.track.Speed + 0.05
			end
			if p1092.entity.Name:lower():match("titus") and t4469.type == "Fist" then
				repeat
					task.wait()
				until 0 < p1092.track.Speed
				local v3714 = p1092.track.Speed + 0.2
				p1092:notify(p1093, "Titus M1 Windup")
				local v3715 = v3706.new()
				v3715._when = 429.4 / v3714
				v3715._type = v193
				local v3716 = t4465[t4469.type]
				if not v3716 then
					v3716 = v3708
				end
				local v3717 = t4469.length * v3716
				v3715.hitbox = Vector3.new(v3717, v3717, v3717)
				v3715.name = string.format("(%.2f) Titus M1 Windup", v3714)
				return (p1092:action(p1093, v3715))
			end
			if not v3713 then
				return (p1092:notify(p1093, "(%s) No windup for this weapon type.", t4469.type))
			end
			p1093.bp = true
			p1093.silent = true
			p1093.bpd = math.clamp(v3713 * 0.6, 0.15, 0.3)
			local key93 = t4469.hw
			if key93 then
				key93 = t4469.hw.Name
			end
			local v3718
			if key93 then
				v3718 = t4468[key93]
			else
				v3718 = key93
			end
			if not v3718 then
				v3718 = t4466[t4469.type]
			end
			if not v3718 then
				v3718 = v3709
			end
			p1093.bpw = v3718
			p1093.bpf = 0.1
			p1093.vfl = true
			p1093.drl = true
			local v3719 = v3706.new()
			v3719._when = v3713 * 1000
			v3719._type = v193
			local v3720
			if key93 then
				v3720 = t4467[key93]
			else
				v3720 = key93
			end
			if not v3720 then
				v3720 = t4465[t4469.type]
			end
			if not v3720 then
				v3720 = v3708
			end
			local v3721 = t4469.length * v3720
			v3719.hitbox = Vector3.new(v3721, v3721, v3721)
			p1093.bpwTrail = true
			local _ = string.format
			local oss = t4469.oss
			local ss = t4469.ss
			local Speed7 = p1092.track.Speed
			local length = t4469.length
			local v3722
			if key93 then
				v3722 = t4467[key93]
				if not v3722 then
					v3722 = t4468[key93]
				end
			else
				v3722 = key93
			end
			v3722 = v3722 and string.format(" [%s]", key93) or ""
			v3719.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f) Dynamic Weapon Swing%s",
				oss,
				ss,
				Speed7,
				length,
				v3722
			)
			p1092:action(p1093, v3719)
			local _lastScheduledAction2 = p1092._lastScheduledAction
			local v3723 = Signal5.new(p1092.entity.DescendantAdded)
			p1092.tmaid:add(v3723:connect(
				"WeaponTest_DetectFakeSwing",
				((function(c0,c1)
					return (function(h)
					local O = h[0]
					local S = h[1]
					return function(h)
						if not O then
							return
						end
						if h.Name ~= "REP_SOUND_5115545256" and h.Name ~= "REP_SOUND_4954198253" then
							return
						end
						local h = S.expectToggleValue("AllowFailure")
						local Z = S.expectOptionValue("FailureRate") or 0
						if h and Z > 0 then
							if math.random() * 100 < Z then
								return
							end
						end
						O:cancel()
					end
				end)({[0]=c0,[1]=c1})
				end)(_lastScheduledAction2, Configuration4))
			))
		end

		return f1192
	
