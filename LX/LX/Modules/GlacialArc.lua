		local Action65 = getfenv().Action

		local function f994(self, timing)
			local model = self.part.Parent
			if not model then
				return
			end
			if #model:GetChildren() <= 2 then
				return
			end
			if 15 <= self:distance(self.part) then
				return
			end
			local v3254 = Action65.new()
			v3254._when = 0
			v3254._type = "Start Block"
			v3254.ihbc = true
			v3254.name = "Dynamic Glacial Arc Timing"
			self:action(timing, v3254)
			local v3255 = Action65.new()
			v3255._when = 300
			v3255._type = "End Block"
			v3255.ihbc = true
			v3255.name = "Dynamic Glacial Arc End Timing"
			return (self:action(timing, v3255))
		end

		return f994
	
