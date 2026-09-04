		local Action49 = getfenv().Action
		local Signal = getfenv().Signal

		local function f967(p790, p791)
			local v3198 = Signal.new(p790.part.DescendantAdded)

			local function f968(p792)
				if p792.Name ~= "CLIENT_SOUND_5033484755" then
					return
				end
				local v3199 = Action49.new()
				v3199._when = 1100
				v3199._type = v193
				v3199.hitbox = Vector3.new(20, 20, 20)
				v3199.name = "Lava Serpent Windup"
				return (p790:action(p791, v3199))
			end

			p790.tmaid:add(v3198:connect("LavaSerpent_WindupListener", f968))
		end

		return f967
	
