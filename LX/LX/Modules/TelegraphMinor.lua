		local v3632 = getfenv().Action
		local Waiter5 = getfenv().Waiter
		local players38 = game:GetService("Players")

		local function f1164(self, timing)
			if not self.owner then
				return
			end
			if not players38:GetPlayerFromCharacter(self.owner) then
				if not self.owner.Name:match("gigamed") then
					return
				end
				timing.fhb = false
				local v3633 = v3632.new()
				v3633._when = 0
				v3633._type = "Dodge"
				local v3634 = self.owner.Name:match("king") and Vector3.new(100, 100, 100) or
					Vector3.new(30, 30, 30)
				v3633.hitbox = v3634
				v3633.name = "Gigamed Shock Timing"
				return (self:action(timing, v3633))
			end
			local humanoid = self.owner:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			local animator = humanoid:FindFirstChildOfClass("Animator")
			if not animator then
				return
			end
			if not Waiter5.ftrack("rbxassetid://8172871094", animator) then
				return
			end
			timing.fhb = true
			local v3635 = v3632.new()
			v3635._when = 350
			v3635._type = "Dodge"
			v3635.hitbox = Vector3.new(20, 20, 50)
			v3635.name = "Kyrsieger Timing"
			return (self:action(timing, v3635))
		end

		return f1164
	
