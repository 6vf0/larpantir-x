		local v3771 = getfenv().Action

		local function f1216(self, timing)
			timing.ffh = true
			timing.duih = false
			local dist = self:distance(self.entity)
			if dist <= 20 then
				local v3772 = v3771.new()
				v3772._when = 500
				v3772._type = v193
				v3772.ihbc = true
				v3772.name = string.format("(%.2f) Close Wyrm Crit Timing", dist)
				return (self:action(timing, v3772))
			end
			local v3773 = v3771.new()
			v3773._when = 650
			v3773._type = v193
			v3773.ihbc = true
			v3773.name = string.format("(%.2f) Far Wyrm Crit Timing", dist)
			return (self:action(timing, v3773))
		end

		return f1216
	
