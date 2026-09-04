		local v3695 = getfenv().Action
		local Weapon9 = getfenv().Weapon

		local function f1190(self, timing)
			local data = Weapon9.data(self.entity)
			if not data then
				return
			end
			timing.htype = Enum.PartType.Ball
			timing.fhb = false
			timing.hso = -5
			timing.nvfb = true
			timing.pbfb = false
			timing.ndfb = false
			timing.bfht = 0.3
			timing.dp = false
			timing.pfh = true
			timing.phd = true
			timing.pfht = 0.25
			timing.phds = 0.6
			local v3696
			if data.type == "Fist" or data.type == "Dagger" then
				timing.pbfb = true
				timing.bfht = 0.6
				v3696 = data.type == "Dagger" and 0.6 or 0.25
				timing.phds = v3696
				timing.pfh = false
				timing.dp = true
			end
			if data.type == "Sword" or data.type == "Staff" or
				(data.type == "Twinblade" or data.type == "Spear") or
				(data.type == "Club" or data.type == "Rifle" or data.type == "Pistol") then
				timing.pbfb = true
				timing.bfht = 0.6
				timing.phd = false
				timing.ffh = true
			end
			if data.type == "Greathammer" or data.type == "Greatcannon" or
				(data.type == "Greatsword" or data.type == "Greataxe") then
				timing.phd = false
				timing.ffh = true
				timing.pfht = 0.5
				timing.dp = false
			end
			local windup = nil
			if data.type == "Greataxe" then
				windup = 0.18 / self.track.Speed + 0.1
			elseif data.type == "Greathammer" then
				windup = 0.14 / self.track.Speed + 0.14
			elseif data.type == "Greatsword" then
				windup = 0.17 / self.track.Speed + 0.05
			elseif data.type == "Twinblade" then
				windup = 0.166 / self.track.Speed + 0.14
			elseif data.type == "Bow" then
				windup = 0.172 / self.track.Speed + 0.14
			elseif data.type == "Pistol" then
				windup = 0.5 / data.ss
			elseif data.type == "Greatcannon" then
				windup = 0.173 / self.track.Speed + 0.16
			elseif data.type == "Dagger" then
				windup = 0.165 / self.track.Speed + 0.1
			elseif data.type == "Rapier" then
				windup = 0.163 / self.track.Speed + 0.12
			elseif data.type == "Spear" then
				windup = 0.135 / self.track.Speed + 0.18
			elseif data.type == "Fist" then
				windup = 0.16 / self.track.Speed + 0.14
			elseif data.type == "Sword" or data.type == "Staff" then
				windup = 0.16 / self.track.Speed + 0.12
			elseif data.type == "Club" then
				windup = 0.16 / self.track.Speed + 0.15
			elseif data.type == "Rifle" then
				windup = 0.16 / self.track.Speed + 0.15
			end
			if not windup then
				return (self:notify(timing, "(%s) No windup for this weapon type.", data.type))
			end
			local action = v3695.new()
			action._when = windup * 1000
			action._type = v193
			action.hitbox = Vector3.new(
				data.length * 2.1,
				data.length * 2.1,
				data.length * 2.1
			)
			action.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f) Dynamic Weapon Flourish",
				data.oss,
				data.ss,
				self.track.Speed,
				data.length
			)
			return (self:action(timing, action))
		end

		return f1190
	
