		local v3692 = getfenv().Action
		local Weapon8 = getfenv().Weapon

		local function f1189(self, timing)
			local data = Weapon8.data(self.entity)
			if not data then
				return
			end
			timing.iae = false
			timing.ffh = true
			timing.dp = false
			timing.pfht = 0.15
			timing.phd = true
			timing.pfh = true
			timing.nvfb = true
			local windup = nil
			local ispeed = self.track.Speed
			if data.type == "Dagger" then
				windup = 0.165 / self.track.Speed + 0.1
			elseif data.type == "Greataxe" then
				windup = 0.168 / self.track.Speed + 0.125
			elseif data.type == "Twinblade" then
				windup = 0.16 / self.track.Speed + 0.1
			elseif data.type == "Bow" then
				windup = 0.145 / self.track.Speed + 0.17
			elseif data.type == "Club" then
				windup = 0.163 / self.track.Speed + 0.14
			elseif data.type == "Pistol" then
				windup = 0.5 / data.ss
			elseif data.type == "Rifle" and not timing.name:match("Fist") then
				repeat
					task.wait()
				until self.track.Speed ~= ispeed
				windup = 0.3 / self.track.Speed
				if self.track.Speed == 0 then
					windup = 0.1
				end
			elseif data.type == "Rifle" then
				windup = 0.199 / self.track.Speed + 0.1
			elseif data.type == "Greatsword" then
				windup = 0.166 / self.track.Speed + 0.16
			elseif data.type == "Rapier" then
				windup = 0.225 / self.track.Speed + 0.08
			elseif data.type == "Greatcannon" then
				windup = 0.163 / self.track.Speed + 0.183
			elseif data.type == "Greathammer" then
				windup = 0.15 / self.track.Speed + 0.17
			elseif data.type == "Fist" then
				windup = 0.16 / self.track.Speed + 0.13
			elseif data.type == "Sword" or data.type == "Staff" then
				windup = 0.16 / self.track.Speed + 0.1
			elseif data.type == "Spear" then
				windup = 0.15 / self.track.Speed + 0.17
			end
			if not windup then
				return (self:notify(timing, "(%s) No windup for this weapon type.", data.type))
			end
			local action = v3692.new()
			action._when = windup * 1000
			action._type = v193
			action.hitbox = Vector3.new(
				data.length * 1.7,
				data.length * 3,
				data.length * 2.5
			)
			action.name = string.format(
				"(%.2f, %.2f, %.2f) (%.2f) Dynamic Weapon Aerial",
				data.oss,
				data.ss,
				self.track.Speed,
				data.length
			)
			return (self:action(timing, action))
		end

		return f1189
	
