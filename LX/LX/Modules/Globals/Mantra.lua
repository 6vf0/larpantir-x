		local t4478 = {}

		function t4478:data(p1112)
			local text20 = game:GetService("Players"):GetPlayerFromCharacter(self)
			if text20 then
				text20 = text20:FindFirstChild("Backpack")
			end
			if text20 then
				text20 = text20:FindFirstChild(p1112)
			end
			if text20 then
				text20 = text20:GetAttribute("RichStats")
			end
			local v3774
			if text20 then
				v3774 = string.match(text20, "%[Blast%]")
			else
				v3774 = text20
			end
			local v3775
			if text20 then
				v3775 = string.match(text20, "%[Spring[^%]]*%]")
			else
				v3775 = text20
			end
			local token9
			if text20 then
				token9 = string.match(text20, "(%d+)%s*[xX]%s*Drift Shard")
			else
				token9 = text20
			end
			local token10
			if text20 then
				token10 = string.match(text20, "(%d+)%s*[xX]%s*Rush Shard")
			else
				token10 = text20
			end
			local token11
			if text20 then
				token11 = string.match(text20, "(%d+)%s*[xX]%s*Perfect Lens")
			else
				token11 = text20
			end
			local token12
			if text20 then
				token12 = string.match(text20, "(%d+)%s*[xX]%s*Crystal Lens")
			else
				token12 = text20
			end
			local token13
			if text20 then
				token13 = string.match(text20, "(%d+)%s*[xX]%s*Stratus Stone")
			else
				token13 = text20
			end
			local token14
			if text20 then
				token14 = string.match(text20, "(%d+)%s*[xX]%s*Cloudstone")
			else
				token14 = text20
			end
			local token15
			if text20 then
				token15 = string.match(text20, "(%d+)%s*[xX]%s*Glass Stone")
			else
				token15 = text20
			end
			if text20 then
				text20 = string.match(text20, "(%d+)%s*[xX]%s*Magnifying Stone")
			end
			local t4479 = {}
			v3774 = v3774 and true or false
			t4479.blast = v3774
			v3775 = v3775 and true or false
			t4479.spring = v3775
			token9 = token9 and tonumber(token9) or 0
			t4479.drift = token9
			token10 = token10 and tonumber(token10) or 0
			t4479.rush = token10
			token11 = token11 and tonumber(token11) or 0
			t4479.perfect = token11
			token12 = token12 and tonumber(token12) or 0
			t4479.crystal = token12
			token13 = token13 and tonumber(token13) or 0
			t4479.stratus = token13
			token14 = token14 and tonumber(token14) or 0
			t4479.cloud = token14
			token15 = token15 and tonumber(token15) or 0
			t4479.glass = token15
			text20 = text20 and tonumber(text20) or 0
			t4479.magnifying = text20
			return t4479
		end

		return t4478
	
