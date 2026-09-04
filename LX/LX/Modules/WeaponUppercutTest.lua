		local v3724 = getfenv().Action
		local Weapon12 = getfenv().Weapon
		local v3725 = 6
		local v3726 = 2.4
		local v3727 = 1.4
		local t4470 = {
			Fist = 2.7,
			Dagger = 2.7,
			Sword = 2.4,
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

		local function f1194(self, timing)
			local data = Weapon12.data(self.entity)
			if not data then
				return
			end
			timing.ffh = true
			timing.phd = true
			timing.nvfb = true
			timing.pfht = 0.25
			timing.phds = 1
			local windup = nil
			if data.type == "Dagger" then
				windup = 0.166 / self.track.Speed + 0.12
			elseif data.type == "Greataxe" then
				windup = 0.141 / self.track.Speed + 0.1
			elseif data.type == "Greathammer" then
				windup = 0.15 / self.track.Speed + 0.1
			elseif data.type == "Greatsword" then
				windup = 0.157 / self.track.Speed + 0.1
			elseif data.type == "Greatcannon" then
				windup = 0.166 / self.track.Speed + 0.1
			elseif data.type == "Twinblade" then
				windup = 0.163 / self.track.Speed + 0.13
			elseif data.type == "Bow" then
				windup = 0.15 / self.track.Speed + 0.14
			elseif data.type == "Club" then
				windup = 0.166 / self.track.Speed + 0.14
			elseif data.type == "Pistol" then
				repeat
					task.wait()
				until 0.1 <= self.track.Speed
				windup = 0.166 / self.track.Speed + 0.15
			elseif data.type == "Rifle" then
				windup = 0.159 / self.track.Speed + 0.14
			elseif data.type == "Rapier" then
				windup = 0.181 / self.track.Speed + 0.13
			elseif data.type == "Fist" then
				windup = 0.15 / self.track.Speed + 0.12
			elseif data.type == "Sword" or data.type == "Staff" then
				windup = 0.15 / self.track.Speed + 0.1
			elseif data.type == "Spear" then
				windup = 0.163 / self.track.Speed + 0.1 + 0.05 / data.ss
			end
			if not windup then
				return (self:notify(timing, "(%s) No windup for this weapon type.", data.type))
			end
			timing.bp = true
			timing.silent = true
			timing.bpd = math.clamp(windup * 0.6, 0.15, 0.3)
			timing.drl = true
			timing.hso = v3725
			local v3729 = t4470[data.type]
			if not v3729 then
				v3729 = v3726
			end
			local v3730 = data.length * v3729
			local v3731 = Vector3.new(v3730 * v3727, v3730, v3730)
			local action = v3724.new()
			action._when = windup * 1000
			action._type = v193
			action.hitbox = v3731
			action.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f, mult=%.1f) Dynamic Weapon Upper",
				data.oss,
				data.ss,
				self.track.Speed,
				data.length,
				v3729
			)
			return (self:action(timing, action))
		end

		return f1194
	
