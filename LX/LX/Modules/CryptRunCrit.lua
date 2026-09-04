		local Action27 = getfenv().Action

		local function f939(p742, p743)
			local t4349 = { 350, 500, 850 }
			local t4350 = {
				Vector3.new(18, 18, 18),
				Vector3.new(15, 15, 15),
				(Vector3.new(20, 20, 20))
			}
			local v3163 = 0
			local t4351 = { v193, v193, "Dodge" }
			local v3164
			while true do
				v3163 = v3163 + 1
				if not (v3163 <= 3) then
					break
				end
				p743.hitbox = t4350[v3163]
				p743.fhb = true
				local v3165 = Action27.new()
				local v3166 = t4349[v3163]
				if not v3166 then
					v3166 = 0
				end
				v3165._when = v3166
				v3165._type = t4351[v3163]
				v3165.hitbox = t4350[v3163]
				v3165.name = "Dynamic running crypt crit"
				v3165.fhb = true
				v3164 = v3163 == 3
				v3165.ihbc = v3164
				p742:action(p743, v3165)
			end
		end

		return f939
	
