		local Action35 = getfenv().Action
		local players24 = game:GetService("Players")

		local function f948(p759, p760)
			if p759.owner ~= players24.LocalPlayer.Character then
				return
			end

			local function f949()
				return true
			end

			p759:hook("target", f949)
			local v3178 = Action35.new()
			v3178._when = (p759.data.Time - p759.data.Window) * 1000
			v3178._type = v193
			v3178.ihbc = true
			v3178.name = "Dynamic Display Thorns Timing"
			return (p759:action(p760, v3178))
		end

		return f948
	
