		local Action36 = getfenv().Action
		local players25 = game:GetService("Players")

		local function f950(p761, p762)
			if p761.owner ~= players25.LocalPlayer.Character then
				return
			end

			local function f951()
				return true
			end

			p761:hook("target", f951)
			local v3179 = Action36.new()
			v3179._when = 0
			v3179._type = v193
			v3179.ihbc = true
			v3179.name = "Dynamic Display Thorns Red Timing"
			return (p761:action(p762, v3179))
		end

		return f950
	
