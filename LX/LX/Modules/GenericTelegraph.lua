		local Action64 = getfenv().Action
		local players27 = game:GetService("Players")

		local function f992(p826, p827)
			local Character38 = players27.LocalPlayer.Character
			if p826.owner ~= Character38 then
				return
			end
			local data2 = p826.data
			local telegraph = data2.telegraph
			local part2 = data2.part
			if not (part2 and part2:IsDescendantOf(Character38) and
				part2.Name == "HumanoidRootPart") then
				return
			end
			if data2.dur ~= 1 then
				return
			end
			local _ = table.find
			local t4374 = { "dodge_only", "block_only", "parry_only" }
			if not table.find(t4374, telegraph) then
				return
			end

			local function f993()
				return true
			end

			p826:hook("target", f993)
			local v3252 = Action64.new()
			v3252._when = 950
			local v3253
			v3253 = telegraph == "dodge_only" and "Dodge" or v193
			v3252._type = v3253
			v3252.ihbc = true
			v3252.name = "Dynamic Weapon Manual Timing"
			return (p826:action(p827, v3252))
		end

		return f992
	
