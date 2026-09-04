		local Action10 = getfenv().Action

		local function f918(self, timing)
			local distance = self:distance(self.entity)
			local action = Action10.new()
			action._when = math.min(800 + distance * 6.5, 3000)
			action._type = "Jump"
			action.hitbox = Vector3.new(35, 35, 120)
			action.name = string.format("(%.2f) Dynamic Bonekeeper Bone Floor Timing", distance)
			return (self:action(timing, action))
		end

		return f918
	
