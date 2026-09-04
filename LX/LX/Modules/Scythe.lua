		local v3516 = getfenv().Action

		local function f1106(self, timing)
			local distance = self:distance(self.entity)
			local hrp = self.entity:FindFirstChild("HumanoidRootPart")
			if not hrp then
				return
			end
			if not hrp:WaitForChild("REP_SOUND_15776883341", 0.1) then
				timing.duih = false
				timing.pfh = false
				local v3517 = v3516.new()
				v3517._when = 300
				v3517._type = v193
				v3517.hitbox = Vector3.new(16, 12, 16)
				v3517.name = "Scythe Timing"
				return (self:action(timing, v3517))
			end
			timing.duih = true
			timing.pfh = true
			local v3518 = v3516.new()
			v3518._when = 350 + distance * 18
			v3518._type = v193
			v3518.hitbox = Vector3.new(20, 15, 15)
			v3518.name = "(1) Blood Scythe Timing"
			self:action(timing, v3518)
			local v3519 = v3516.new()
			v3519._when = 500
			v3519._type = v193
			v3519.hitbox = Vector3.new(20, 15, 30)
			v3519.name = "(2) Blood Scythe Timing"
			return (self:action(timing, v3519))
		end

		return f1106
	
