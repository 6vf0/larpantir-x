		local Action23 = getfenv().Action

		local function f934(self, timing)
			for index31 = 0, 1 do
				local action = Action23.new()
				action._when = 400
				action._type = v193
				action.hitbox = Vector3.new(25, 25, 30)
				action.name = "Dynamic Crocco Timing"
				if index31 == 1 then
					action._when = 1100
				end
				if self.entity.Name:match("king") then
					action.hitbox = action.hitbox * 2
				end
				self:action(timing, action)
			end
		end

		return f934
	
