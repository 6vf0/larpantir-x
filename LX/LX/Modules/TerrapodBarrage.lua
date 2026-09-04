		local Signal4 = getfenv().Signal
		local v3636 = getfenv().Action

		local function f1165(p1054, p1055)
			local v3637 = 1

			local function f1166()
				v3637 = v3637 + 1
				local v3638 = v3636.new()
				v3638._when = 900
				v3638._type = v193
				v3638.hitbox = Vector3.new(20, 25, 23)
				v3638.name = string.format("(%d) Terrapod Barrage Swing 1", v3637)
				p1054:action(p1055, v3638)
				if 1 < v3637 then
					v3638._when = 400
				end
				local v3639 = v3636.new()
				v3639._when = 1400
				v3639._type = v193
				v3639.hitbox = Vector3.new(20, 25, 23)
				v3639.name = string.format("(%d) Terrapod Barrage Swing 2", v3637)
				p1054:action(p1055, v3639)
				if 1 < v3637 then
					v3639._when = 1100
				end
			end

			local v3640 = Signal4.new(p1054.track.DidLoop)
			p1054.tmaid:add(v3640:connect("TerrapodBarrage_DidLoop", f1166))
			f1166()
		end

		return f1165
	
