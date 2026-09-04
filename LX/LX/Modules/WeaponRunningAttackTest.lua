		local v3699 = getfenv().Action
		local Weapon10 = getfenv().Weapon
		local players41 = game:GetService("Players")
		local v3700 = 0.3
		local t4459 = {
			Fist = 0.3,
			Dagger = 0.35,
			Sword = 0.35,
			Rapier = 0.3,
			Twinblade = 0.3,
			Spear = 0.35,
			Club = 0.35,
			Staff = 0.3,
			Greatsword = 0.35,
			Greataxe = 0.35,
			Greathammer = 0.35,
			Greatcannon = 0.35,
			Rifle = 0.3,
			Pistol = 0.3,
			Bow = 0.3
		}

		local function f1191(self, timing)
			local data = Weapon10.data(self.entity)
			if not data then
				return
			end
			timing.ffh = true
			timing.duih = false
			timing.fhb = true
			timing.dp = false
			timing.nvfb = true
			timing.pfht = 0.15
			local windup = nil
			if data.type == "Dagger" then
				windup = 0.1 / self.track.Speed + 0.08
			elseif data.type == "Greatsword" then
				windup = 0.14 / self.track.Speed + 0.14 + 0.08 / data.ss
			elseif data.type == "Greatcannon" then
				windup = 0.16 / self.track.Speed + 0.18 + 0.1 / data.ss
			elseif data.type == "Greataxe" then
				windup = 0.18 / self.track.Speed + 0.2 + 0.15 / data.ss
			elseif data.type == "Greathammer" then
				windup = 0.17 / self.track.Speed + 0.2 + 0.15 / data.ss
			elseif data.type == "Spear" then
				windup = 0.1 / self.track.Speed + 0.1 + 0.06 / data.ss
			elseif data.type == "Pistol" then
				repeat
					task.wait()
				until 0.1 <= self.track.Speed
				windup = 0.22 / self.track.Speed
			elseif data.type == "Rifle" then
				windup = 0.09 / self.track.Speed + 0.09 + 0.08 / data.ss
			elseif data.type == "Sword" then
				windup = 0.09 / self.track.Speed + 0.08 + 0.08 / data.ss
			elseif data.type == "Rapier" then
				windup = 0.17 / self.track.Speed + 0.02
			elseif data.type == "Club" then
				windup = 0.12 / self.track.Speed + 0.08 + 0.08 / data.ss
			elseif data.type == "Bow" then
				windup = 0.11 / self.track.Speed + 0.08
			elseif data.type == "Twinblade" then
				windup = 0.11 / self.track.Speed + 0.08 + 0.08 / data.ss
			elseif data.type == "Fist" then
				windup = 0.1 / self.track.Speed + 0.08
			elseif data.type == "Staff" then
				windup = 0.1 / self.track.Speed + 0.1 + 0.08 / data.ss
			end
			if not windup then
				return (self:notify(timing, "(%s) No windup for this weapon type.", data.type))
			end
			timing.bp = true
			timing.silent = true
			timing.bpd = math.clamp(windup * 0.6, 0.08, 0.3)
			local v3702 = t4459[data.type]
			if not v3702 then
				v3702 = v3700
			end
			timing.bpw = v3702
			timing.vfl = true
			timing.drl = true
			local v3703 = 0
			local t4461 = players41.LocalPlayer
			if t4461 then
				t4461 = t4461.Character
			end
			if t4461 then
				t4461 = t4461:FindFirstChild("HumanoidRootPart")
			end
			local t4462 = self.entity
			if t4462 then
				t4462 = self.entity:FindFirstChild("HumanoidRootPart")
			end
			if t4461 and t4462 then
				local t4463 = t4462.Position - t4461.Position
				if 0.01 < t4463.Magnitude then
					local Unit4 = t4463.Unit
					v3703 = -(t4462.AssemblyLinearVelocity - t4461.AssemblyLinearVelocity):Dot(Unit4)
				end
			end
			local v3704 = math.clamp(v3703 * 5, 0, 100)
			local t4464 = v3699.new()
			t4464._when = math.max((windup * 1000 - v3704) * 0.9, 50)
			t4464._type = v193
			t4464.hitbox = Vector3.new(
				data.length * 2.75,
				data.length * 2.5,
				data.length * 3
			)
			t4464.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f) [close=%.1f] Dynamic Weapon Run",
				data.oss,
				data.ss,
				self.track.Speed,
				data.length,
				v3703
			)
			if data.type == "Twinblade" then
				t4464.hitbox = Vector3.new(
					data.length * 2.31,
					data.length * 1.7,
					data.length * 3.6
				)
				local v3705 = v3699.new()
				v3705._when = t4464._when + 300 / data.ss
				v3705._type = v193
				v3705.hitbox = t4464.hitbox
				v3705.name = "(2)" .. " " .. t4464.name
				self:action(timing, v3705)
			end
			return (self:action(timing, t4464))
		end

		return f1191
	
