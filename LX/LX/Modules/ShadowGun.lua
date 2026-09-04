		local v3562 = getfenv().Action
		local Mantra22 = getfenv().Mantra

		local function f1134(p1007, p1008)
			p1008.iae = true
			p1008.ieae = true
			local t4437 = Mantra22.data(p1007.entity, "Mantra:GunShadow{{Shadow Gun}}")
			local v3563 = t4437.perfect * 7
			local v3564 = t4437.crystal * 5
			local v3565 = t4437.stratus * 0.4 + t4437.cloud * 0.3

			local function f1135()
				if typeof(getnilinstances) ~= "function" then
					return nil
				end
				local _ = next
				local v3566, v3567
				v3567, v3566 = getnilinstances()
				while true do
					local t4438
					v3566, t4438 = next(v3567, v3566)
					if v3566 == nil then
						break
					end
					if t4438.ClassName == "Part" and t4438.Name == "ShadowPunctureCharge" then
						return t4438
					end
				end
				return nil
			end

			local t4439 = v3562.new()
			t4439._when = 550
			t4439._type = v193
			local distance44 = p1007:distance(p1007.entity)
			if not distance44 then
				distance44 = 0
			end
			local v3568 = math.max(25 + (v3563 + v3564), distance44 + 20)
			t4439.hitbox = Vector3.new(10 + v3565, 10 + v3565, v3568)
			t4439.name = string.format(
				"Dynamic Shadow Gun Timing [d=%.1f, Z=%.0f]",
				distance44,
				v3568
			)
			if t4437.blast then
				t4439.hitbox = Vector3.new(
					t4439.hitbox.X * 2.5,
					t4439.hitbox.Y * 2.5,
					t4439.hitbox.Z
				)
			end
			local players34 = game:GetService("Players")

			function t4439.resolveCFrame()
				local t4440 = f1135()
				if not t4440 then
					return nil
				end
				local t4441 = players34.LocalPlayer
				if t4441 then
					t4441 = t4441.Character
				end
				if t4441 then
					t4441 = t4441:FindFirstChild("HumanoidRootPart")
				end
				if not t4441 then
					return t4440.CFrame
				end
				local t4442 = t4440.Position - t4441.Position
				local v3569
				v3569 = 0.01 < t4442.Magnitude and t4442.Unit or Vector3.new(0, 0, -1)
				return (CFrame.lookAt(t4441.Position, t4441.Position + v3569))
			end

			p1008.duih = false
			p1008.mat = 1000
			p1008.ffh = true
			p1008.fhb = true
			p1008.bp = true
			p1008.bpd = 0.2
			p1008.bpw = 0.4
			p1007:action(p1008, t4439)
		end

		return f1134
	
