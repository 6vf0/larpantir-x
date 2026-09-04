		local Action99 = getfenv().Action

		local function f1047(self, timing)
			local charging = false
			timing.imb = true
			while task.wait() do
				local v3361, _, _
				_, _, v3361 = self.entity:GetPivot():ToOrientation()
				if not (charging or not (v3361 <= -1.7)) then
					charging = true
				end
				if charging and not (v3361 <= -0.9) then
					local root = self.entity:FindFirstChild("HumanoidRootPart")
					if root then
						local corrupted = root:FindFirstChild("Fog")
						local glacial = self.entity.Name:match("ice")
						local action = Action99.new()
						action._when = 150
						action._type = "Forced Full Dodge"
						action.hitbox = Vector3.new(50, 100, 130)
						action.name = "Lionfish Beam Dodge"
						if glacial then
							action.name = "Glacial Lionfish Beam Dodge"
							action._when = 150
						elseif corrupted then
							action.name = "Corrupted Lionfish Beam Dodge"
							action._when = 150
						end
						return (self:action(timing, action))
					end
				end
			end
		end

		return f1047
	
