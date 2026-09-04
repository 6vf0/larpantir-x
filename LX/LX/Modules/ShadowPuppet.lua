		local v3570 = getfenv().Action
		local Timing6 = getfenv().Timing

		local function f1136(self, timing)
			local parent = self.part.Parent
			if not parent then
				return
			end
			if not parent.Name:match("Puppet") then
				return
			end
			local v3571 = Timing6.new()
			v3571.cbm = true
			v3571.duih = true
			v3571.fhb = true
			v3571.hitbox = Vector3.new(8, 8, 8)
			v3571.name = "Shadow Puppet Timing"
			v3571.imxd = 200
			v3571.imdd = 0
			local v3572 = v3570.new()
			v3572._when = 1200
			v3572._type = v193
			v3572.hitbox = Vector3.new(0, 0, 0)
			v3572.name = "Contact"
			self:action(timing, v3572)
		end

		return f1136
	
