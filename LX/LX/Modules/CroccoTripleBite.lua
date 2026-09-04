		local Action25 = getfenv().Action

		local function f936(self, timing)
			local t4346 = { 400, 1000, 1400 }
			for index32 = 1, 3 do
				local action = Action25.new()
				local v3158 = t4346[index32]
				if not v3158 then
					v3158 = 0
				end
				action._when = v3158
				action._type = v193
				action.hitbox = Vector3.new(25, 25, 30)
				action.name = "Dynamic Crocco Timing"
				if self.entity.Name:match("king") then
					action.hitbox = action.hitbox * 2
				end
				self:action(timing, action)
			end
		end

		return f936
	
