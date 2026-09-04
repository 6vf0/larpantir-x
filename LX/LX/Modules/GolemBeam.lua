		local Action66 = getfenv().Action

		local function f995(self, timing)
			local entity = self.entity
			if not entity then
				return
			end
			if not workspace:FindFirstChild("Thrown") then
				return
			end
			if entity.Name:match("prime") then
				return
			end
			local action = Action66.new()
			action._when = 2300
			action._type = "Dodge"
			action.hitbox = Vector3.new(40, 200, 200)
			action.name = "Dynamic Beam Timing"
			return (self:action(timing, action))
		end

		return f995
	
