		local Action6 = getfenv().Action
		local Finder = getfenv().Finder

		local function f912(p698, p699)
			if Finder.entity("knell") then
				return
			end
			p699.duih = true
			p699.fhb = false
			p699.hso = 0
			p699.hitbox = Vector3.new(20, 20, 20)
			local v3114 = Action6.new()
			v3114._when = 500
			v3114._type = "Dodge"
			v3114.hitbox = Vector3.new(20, 20, 20)
			v3114.name = "Dynamic Big Bell Timing"
			return (p698:action(p699, v3114))
		end

		return f912
	
