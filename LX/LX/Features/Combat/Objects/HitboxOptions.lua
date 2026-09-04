	local t4289 = {}
	t4289.__index = t4289
	local players20 = game:GetService("Players")
	local _ = getfenv().Configuration
	local v2929 = math.rad(60)
	local v2930 = 6
	local v2931 = math.rad(180)

	local function f869(p616)
		if p616 then
			return v2929 + (v2931 - v2929) * math.clamp(
				p616.AssemblyAngularVelocity.Magnitude / v2930,
				0,
				1
			)
		end
		return v2929
	end

	local v2932 = CFrame.new()

	local function f870(p617, p618)
		if not (p617 and not (p618 <= 0)) then
			return v2932
		end
		local t4290 = p617.AssemblyAngularVelocity * p618
		local Magnitude14 = t4290.Magnitude
		if Magnitude14 <= 0.0001 then
			return v2932
		end
		local v2933 = f869(p617)
		if v2933 < Magnitude14 then
			t4290 = t4290.Unit * v2933
			Magnitude14 = v2933
		end
		return (CFrame.fromAxisAngle(t4290.Unit, Magnitude14))
	end

	local v2934 = 60
	local v2935 = 6

	local function f871(p619)
		if p619 then
			return 0.1 * (1 + math.clamp(
				p619.AssemblyLinearVelocity.Magnitude / v2934,
				0,
				1
			) + math.clamp(p619.AssemblyAngularVelocity.Magnitude / v2935, 0, 1))
		end
		return 0.1
	end

	function t4289.ghcolor(p620, p621)
		p621 = p621 and p620.hcolor or p620.mcolor
		return p621
	end

	function t4289.gphcolor(p622, p623)
		p623 = p623 and p622.phcolor or p622.pmcolor
		return p623
	end

	function t4289:clone()
		local v2936 = setmetatable({}, t4289)
		v2936.action = self.action
		v2936.spredict = self.spredict
		v2936.entity = self.entity
		v2936.ptime = self.ptime
		v2936.entity = self.entity
		v2936.phcolor = self.phcolor
		v2936.pmcolor = self.pmcolor
		v2936.hcolor = self.hcolor
		v2936.mcolor = self.mcolor
		v2936.hmid = self.hmid
		v2936.filter = self.filter
		v2936.part = self.part
		v2936.cframe = self.cframe
		v2936.timing = self.timing
		v2936.visualize = self.visualize
		return v2936
	end

	function t4289:ucache()
		if not self.timing then
			return (error("HitboxOptions:update - no timing specified"))
		end
		local hitbox3 = self.action and self.action.hitbox or self.timing.hitbox
		if self.timing.duih then
			hitbox3 = self.timing.hitbox
		end
		if hitbox3 then
			self.cache = Vector3.new(hitbox3.X, hitbox3.Y, hitbox3.Z)
		else
			self.cache = Vector3.new(0, 0, 0)
		end
	end

	function t4289:hitbox()
		if not self.cache then
			self:ucache()
		end
		return self.cache
	end

	local v2937 = 4

	function t4289.extrapolate(p624)
		if not p624.part then
			return (error("HitboxOptions.extrapolate - unimplemented for CFrame"))
		end
		if not p624.ptime then
			return (error("HitboxOptions.extrapolate - no predicted time specified"))
		end
		local t4291 = p624.part.AssemblyLinearVelocity * p624.ptime
		if v2937 < t4291.Magnitude then
			t4291 = t4291.Unit * v2937
		end
		return CFrame.new(p624.part.Position + t4291) * f870(
			p624.part,
			(math.min(p624.ptime, f871(p624.part)))
		) * p624.part.CFrame.Rotation
	end

	function t4289.pos(p625)
		if p625.action and typeof(p625.action.resolveCFrame) == "function" then
			local v2938, v2939
			v2939, v2938 = pcall(p625.action.resolveCFrame, p625.entity, p625.action)
			if v2939 and typeof(v2938) == "CFrame" then
				return v2938
			end
		end
		if p625.action and typeof(p625.action.resolvePart) == "function" then
			local t4292, v2940
			v2940, t4292 = pcall(p625.action.resolvePart, p625.entity, p625.action)
			if v2940 and typeof(t4292) == "Instance" and t4292:IsA("BasePart") then
				return t4292.CFrame
			end
		end
		if p625.cframe then
			return p625.cframe
		end
		if p625.part then
			return CFrame.new(p625.part.Position) * f870(p625.part, (f871(p625.part))) * p625.part.CFrame.Rotation
		end
		return (error("HitboxOptions.pos - impossible condition"))
	end

	function t4289.new(p626, p627, p628)
		local t4293 = setmetatable({}, t4289)
		local IsA3
		IsA3 = typeof(p626) == "Instance"
		if IsA3 then
			IsA3 = p626:IsA("BasePart")
		end
		if IsA3 then
			IsA3 = p626
		end
		t4293.part = IsA3
		local v2941
		v2941 = typeof(p626) == "CFrame"
		if v2941 then
			v2941 = p626
		end
		t4293.cframe = v2941
		t4293.timing = p627
		t4293.action = nil
		local t4294
		if p628 then
			t4294 = p628
		else
			t4294 = {}
		end
		t4293.filter = t4294
		t4293.cache = Vector3.zero
		t4293.spredict = false
		t4293.hmid = nil
		t4293.entity = nil
		t4293.phcolor = Color3.new(1, 0, 1)
		t4293.pmcolor = Color3.new(0.349019, 0.345098, 0.345098)
		t4293.hcolor = Color3.new(0, 1, 0)
		t4293.mcolor = Color3.new(1, 0, 0)
		t4293.ptime = nil
		t4293.visualize = true
		if not ((t4293.part or t4293.cframe) and t4293.timing) then
			return (error("HitboxOptions: No part or CFrame or timing specified."))
		end
		t4293:ucache()
		if p628 then
			return t4293
		end
		local Character36 = players20.LocalPlayer.Character
		if not Character36 then
			return t4293
		end
		local t4295 = { Character36 }
		t4293.filter = t4295
		return t4293
	end

	return t4289
