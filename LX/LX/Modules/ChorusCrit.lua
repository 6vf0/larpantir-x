		local Action17 = getfenv().Action

		local function f926(self, timing) -- FIX: parameters were lost (cf. f925 at L70681)
			local distance = self:distance(self.entity)
			if self.entity.Name:match("ratking") then
				self.fhb = false
				local v3139 = Action17.new()
				v3139._when = 350
				v3139._type = v193
				v3139.hitbox = Vector3.new(30, 30, 40)
				v3139.name = string.format("(%.2f) Rat King Chorus Timing", distance)
				_G.RatKingChorusTime = os.clock()
				return (self:action(timing, v3139))
			end
			local v3140 = Action17.new()
			v3140._when = 550
			v3140._type = v193
			v3140.hitbox = Vector3.new(16, 15, 15)
			v3140.name = string.format("(%.2f) Chorus Crit (1)", distance)
			self:action(timing, v3140)
			local v3141 = Action17.new()
			v3141._when = 1250
			v3141._type = v193
			v3141.hitbox = Vector3.new(20, 15, 17)
			v3141.name = string.format("(%.2f) Chorus Crit (2)", distance)
			self:action(timing, v3141)
		end

		return f926
	
