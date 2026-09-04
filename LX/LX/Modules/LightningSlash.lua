		local v3348 = 0
		local v3349 = 0
		local Action97 = getfenv().Action

		local function f1044(self, timing)
			if 3 <= os.clock() - v3349 then
				v3348 = 0
			end
			v3349 = os.clock()
			v3348 = v3348 + 1
			local action = Action97.new()
			if v3348 == 1 then
				return
			end
			if v3348 == 2 then
				action._when = 900
			end
			if v3348 == 3 then
				action._when = 200
			end
			if v3348 == 4 then
				action._when = 200
			end
			action._type = v193
			action.ihbc = true
			action.name = string.format("(%i) Lightning Slash Ferryman Timing", v3348)
			return (self:action(timing, action))
		end

		return f1044
	
