		local Action22 = getfenv().Action

		local function f933(self, timing)
			local action = Action22.new()
			action._when = 0
			action._type = "Dodge"
			action.hitbox = Vector3.new(30, 30, 30)
			action.name = "Dynamic Crocco Timing"
			if self.entity.Name:match("king") then
				action.hitbox = action.hitbox * 2
			end
			return (self:action(timing, action))
		end

		return f933
	
