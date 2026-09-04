		local Action15 = getfenv().Action
		local Mantra3 = getfenv().Mantra

		local function f924(self, timing)
			local distance = self:distance(self.entity)
			local data = Mantra3.data(self.entity, "Mantra:StreamMetal{{Chain Pull}}")
			local perfect2 = data.perfect
			local crystal2 = data.crystal
			local action = Action15.new()
			action._when = math.min(350 + distance * 10)
			action._type = v193
			action.hitbox = Vector3.new(15, 15, 40 + (perfect2 * 4 + crystal2 * 3))
			action.name = string.format("(%.2f) Dynamic Chain Pull Timing", distance)
			return (self:action(timing, action))
		end

		return f924
	
