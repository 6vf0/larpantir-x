		local v3408 = getfenv().Action

		local function f1064(p928, p929)
			p929.drl = true
			p929.ffh = true
			p929.fhb = true
			local items16 = table.create(3)
			local t4407 = {
				when = 400,
				hitbox = Vector3.new(14, 15, 22),
				name = "Precision Cuts Hit 1 (500ms)"
			}
			local t4408 = {
				when = 500,
				hitbox = Vector3.new(14, 15, 22),
				name = "Precision Cuts Hit 2 (620ms)"
			}
			local t4409 = {
				when = 600,
				hitbox = Vector3.new(14, 15, 22),
				name = "Precision Cuts Hit 3 (800ms)"
			}
			items16[1] = t4407
			items16[2] = t4408
			items16[3] = t4409
			local f1065 = nil
			if p929.iapf then
				f1065 = function(humanoidRootPart41, p930)
					if humanoidRootPart41 then
						humanoidRootPart41 = humanoidRootPart41:FindFirstChild("HumanoidRootPart")
					end
					if humanoidRootPart41 then
						return humanoidRootPart41.CFrame * CFrame.new(0, 0, -p930.hitbox.Z / 2)
					end
					return nil
				end
			end
			for _, value55 in ipairs(items16) do
				local v3409 = v3408.new()
				v3409._when = value55.when
				v3409._type = v193
				v3409.hitbox = value55.hitbox
				v3409.name = value55.name
				if f1065 then
					v3409.resolveCFrame = f1065
				end
				p928:action(p929, v3409)
			end
		end

		return f1064
	
