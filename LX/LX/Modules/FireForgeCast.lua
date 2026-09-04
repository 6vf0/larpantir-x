		local Action54 = getfenv().Action
		local _ = getfenv().Signal

		local function f976(self, timing)
			local player = game:GetService("Players"):GetPlayerFromCharacter(self.entity)
			if player then
				player = player:FindFirstChild("Backpack")
			end
			if not (player and player:FindFirstChild("Mantra:TrapWind{{Galetrap}}")) then
				return
			end
			timing.ffh = true
			local action = Action54.new()
			action._when = 300
			action._type = v193
			action.hitbox = Vector3.new(10, 25, 25)
			action.name = "Galetrap Timing"
			return (self:action(timing, action))
		end

		return f976
	
