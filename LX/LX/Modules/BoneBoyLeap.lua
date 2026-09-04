		local Action11 = getfenv().Action

		local function f919(self, timing)
			local action = Action11.new()
			action._when = 150
			action._type = "Teleport Up"
			action.hitbox = Vector3.new(50, 50, 50)
			action.name = "Bonekeeper Leap"
			timing.aatk = true
			return (self:action(timing, action))
		end

		return f919
	
