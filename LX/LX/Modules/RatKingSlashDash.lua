		local v3465 = getfenv().Action

		local function f1086(self, timing)
			local distance = self:distance(self.entity)
			local v3466 = v3465.new()
			v3466._when = 580
			v3466._type = v193
			v3466.hitbox = Vector3.new(40, 40, 40)
			v3466.name = string.format("(%.2f) Rat King Slash (1)", distance)
			self:action(timing, v3466)
			local v3467 = v3465.new()
			v3467._when = 1390
			v3467._type = v193
			v3467.hitbox = Vector3.new(40, 40, 40)
			v3467.name = string.format("(%.2f) Rat King Slash (2)", distance)
			self:action(timing, v3467)
			local v3468 = v3465.new()
			v3468._when = math.min(2300 + distance * 8)
			v3468._type = v193
			v3468.hitbox = Vector3.new(50, 50, 50)
			v3468.name = string.format("(%.2f) Dynamic Rat King Dash (3)", distance)
			return (self:action(timing, v3468))
		end

		return f1086
	
