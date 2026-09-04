	local v2149 = p546("Utility/Configuration")
	local v2150 = p546("Features/Combat/Objects/Defender")
	local v2151 = p546("Features/Combat/Objects/HitboxOptions")
	local v2152 = p546("Game/Latency")
	p546("Utility/Logger")
	p546("Utility/Maid")
	local v2153 = p546("Features/Combat/Objects/RepeatInfo")
	local v2154 = p546("Game/Timings/SaveManager")
	p546("Utility/Signal")
	local _ = setmetatable
	local t1035 = { __index = v2150 }
	local v2155 = setmetatable({}, t1035)
	v2155.__index = v2155
	v2155.__type = "Part"
	local players18 = game:GetService("Players")

	local function f861(p547)
		if not (p547 and typeof(p547) == "Instance") then
			return nil
		end
		if p547:IsA("BasePart") then
			return p547
		end
		if not p547:IsA("Model") then
			return (p547:FindFirstChildWhichIsA("BasePart", true))
		end
		local v2156 = p547.PrimaryPart
		if not v2156 then
			v2156 = p547:FindFirstChildWhichIsA("BasePart", true)
		end
		return v2156
	end

	function v2155:cframe()
		local v2157 = self.timing.uhc and self.part.CFrame or
			CFrame.new(self.part.Position)
		return v2157
	end

	function v2155.valid(p548, p549)
		if not v2150.valid(p548, p549) then
			return false
		end

		local function f862(p550, p551)
			if p549.notify then
				return (p548:notify(p550, p551))
			end
		end

		local timing4 = p549.timing
		local action3 = p549.action
		if not p548.instance.Parent then
			return (f862(timing4, "Thrown instance no longer exists."))
		end
		if not p548.part.Parent then
			return (f862(timing4, "Tracking part no longer exists."))
		end
		if not players18.LocalPlayer.Character then
			return (f862(timing4, "No character found."))
		end
		local v2158 = v2151.new(p548.part, timing4)
		v2158.spredict = false
		v2158.action = action3
		v2158:ucache()
		if not (timing4.duih and not timing4.umoa) then
			local hc = p548.hc
			local v2159 = timing4.duih and v2153.new(timing4, v2152.rdelay(), p548.vuid) or nil
			if not hc(p548, v2158, v2159) then
				return (f862(timing4, "Not in hitbox."))
			end
		end
		return true
	end

	function v2155:update()
		if not (self.timing.duih and not self.timing.umoa) then
			return
		end
		if 0 < #self.tasks then
			return
		end
		if not self.instance.Parent then
			return
		end
		if not self.part.Parent then
			return
		end
		local LocalPlayer27 = players18.LocalPlayer
		if not LocalPlayer27 then
			return
		end
		local Character35 = LocalPlayer27.Character
		if not Character35 then
			return
		end
		local _resolvedHitbox = self._resolvedHitbox
		if not _resolvedHitbox then
			local hitbox = self.timing.hitbox
			_resolvedHitbox = Vector3.new(hitbox.X, hitbox.Y, hitbox.Z)
			self._resolvedHitbox = _resolvedHitbox
		end
		local hitbox2 = self.hitbox
		local cframe = self:cframe()
		local fhb = self.timing.fhb
		local hso = self.timing.hso
		local t1036 = { Character35 }
		local v2160 = self.timing.htype
		if not v2160 then
			v2160 = Enum.PartType.Block
		end
		local v2161, v2162
		v2162, v2161 = hitbox2(self, cframe, fhb, hso, _resolvedHitbox, t1036, v2160)
		local v2163
		if v2161 then
			local visualize = self.visualize
			local vuid = self.vuid
			if v2162 then
				v2163 = Color3.fromHex("#DDF527")
			else
				v2163 = v2162
			end
			if not v2163 then
				v2163 = Color3.fromHex("#2765F5")
			end
			local v2164 = self.timing.htype
			if not v2164 then
				v2164 = Enum.PartType.Block
			end
			visualize(self, vuid, v2161, _resolvedHitbox, v2163, v2164)
		end
		if not v2162 then
			return
		end
		if self.touched and v2162 then
			return
		end
		self.touched = v2162
		self:clean()
		if not self.timing.rpue then
			return (self:actions(self.timing))
		end
		local v2165 = v2153.new(self.timing, v2152.rdelay(), self:uid(10))
		self:srpue(self.entity, self.timing, v2165)
	end

	function v2155.new(p552, p553)
		if not v2149.expectToggleValue("EnableAutoDefense") then
			return nil
		end
		if not (p552 and typeof(p552) == "Instance") then
			return nil
		end
		local Name6
		if not p553 then
			Name6 = p552.Name
			p553 = v2154.ts:index(Name6)
		end
		if not p553 then
			p553 = v2154.ts:prefix(Name6)
		end
		if not p553 then
			return nil
		end
		local t1037 = f861(p552)
		if not t1037 then
			return nil
		end
		local t1038 = shared.LarpantirX_LP
		if not t1038 then
			t1038 = players18.LocalPlayer
		end
		if t1038 then
			t1038 = t1038.Character
		end
		if t1038 then
			t1038 = t1038:FindFirstChild("HumanoidRootPart")
		end
		if t1038 then
			local Magnitude13 = (t1037.Position - t1038.Position).Magnitude
			local imdd = p553.imdd
			if not imdd then
				imdd = 0
			end
			if imdd <= 0.01 then
				imdd = 0
			end
			local imxd = p553.imxd
			if Magnitude13 < imdd or imxd and imxd < Magnitude13 then
				return nil
			end
		end
		local t1039 = setmetatable(v2150.new(), v2155)
		t1039.instance = p552
		t1039.part = t1037
		t1039.timing = p553
		t1039.touched = false
		t1039.vuid = t1039:uid(10)
		if t1039.timing.umoa then
			t1039:module(t1039.timing)
		end
		if t1039.timing.umoa or t1039.timing.duih then
			return t1039
		end
		local v2166 = v2153.new(t1039.timing, v2152.rdelay(), t1039:uid(10))
		if t1039.timing.rpue then
			t1039:srpue(t1039.entity, t1039.timing, v2166)
		else
			t1039:actions(t1039.timing)
		end
		return t1039
	end

	return v2155
