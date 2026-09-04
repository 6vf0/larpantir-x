		local Action24 = getfenv().Action

		local function f935(self, timing)
			local action = Action24.new()
			action._when = 700
			action._type = v193
			action.hitbox = Vector3.new(25, 25, 30)
			action.name = "Dynamic Crocco Timing"
			if self.entity.Name:match("king") then
				action.hitbox = action.hitbox * 2
			end
			return (self:action(timing, action))
		end

		return f935
	
