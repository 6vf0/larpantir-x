	local v3863 = p1144("Features/Combat/Objects/Defender")
	local v3864 = p1144("Game/Timings/SaveManager")
	local v3865 = p1144("Features/Combat/Objects/RepeatInfo")
	local v3866 = p1144("Features/Combat/Objects/HitboxOptions")
	local Configuration = p1144("Utility/Configuration")
	local v3868 = p1144("Game/Latency")
	local _ = setmetatable
	local t4519 = { __index = v3863 }
	local v3869 = setmetatable({}, t4519)
	v3869.__index = v3869
	v3869.__type = "Part"
	local players44 = game:GetService("Players")
	function v3869.cframe()
	end
	v3869.valid = (function(c0,c1,c2,c3,c4)
		return (function(h)
		local O = h[2]
		local S = h[1]
		local Z = h[4]
		local C = h[0]
		local s = h[3]
		return function(h, V)
			if not S.valid(h, V) then
				return false
			end
			local function S(b, Q)
				if not V.notify then
					return
				end
				return h:notify(b, Q)
			end
			local b = V.timing
			local Q = V.action
			local V = C.LocalPlayer.Character
			if not V then
				return S(b, "No character found.")
			end
			local C = Z.new(h.part, b)
			C.spredict = false
			C.action = Q
			C:ucache()
			if not b.duih or b.umoa then
				if not h:hc(C, b.duih and s.new(b, O.rdelay(), h.vuid) or nil) then
					return S(b, "Not in hitbox.")
				end
			end
			return true
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
	end)(players44, v3863, v3868, v3865, v3866)
	v3869.update = (function(c0,c1,c2)
		return (function(h)
		local O = h[1]
		local S = h[2]
		local Z = h[0]
		return function(h)
			if not h.timing.duih or h.timing.umoa then
				return
			end
			if #h.tasks > 0 then
				return
			end
			local C = Z.LocalPlayer
			if not C then
				return
			end
			local Z = C.Character
			if not Z then
				return
			end
			local C = h._resolvedHitbox
			if not C then
				local s = h.timing.hitbox
				C = Vector3.new((s.X), (s.Y), (s.Z))
				h._resolvedHitbox = C
			end
			local s, V = h:hitbox(h:cframe(), h.timing.fhb, h.timing.hso, C, {Z}, h.timing.htype or Enum.PartType.Block)
			if V then
				h:visualize(h.vuid, V, C, s and Color3.fromHex("#DDF527") or Color3.fromHex("#2765F5"), h.timing.htype or Enum.PartType.Block)
			end
			if not s then
				return
			end
			if h.touched and s then
				return
			end
			h.touched = s
			h:clean()
			if not h.timing.rpue then
				return h:actions(h.timing)
			end
			local Z = O.new(h.timing, S.rdelay(), h:uid(10))
			h:srpue(h.entity, h.timing, Z)
		end
	end)({[0]=c0,[1]=c1,[2]=c2})
	end)(players44, v3865, v3868)

	function v3869.new(p1145, p1146)
		if not Configuration.expectToggleValue("EnableAutoDefense") then
			return nil
		end
		local v3871 = nil
		if p1145.Name:match("VengefulSlash") then
			v3871 = "VengefulSlashes"
		end
		local t4520 = setmetatable(v3863.new(), v3869)
		t4520.part = p1145
		if not p1146 then
			local initial = t4520.initial
			local ps = v3864.ps
			if not v3871 then
				v3871 = p1145.Name
			end
			p1146 = initial(t4520, p1145, ps, nil, v3871)
		end
		t4520.timing = p1146
		t4520.touched = false
		t4520.vuid = t4520:uid(10)
		if not t4520.timing then
			return nil
		end
		if t4520.timing.umoa then
			t4520:module(t4520.timing)
		end
		if t4520.timing.umoa or t4520.timing.duih then
			return t4520
		end
		local v3872 = v3865.new(t4520.timing, v3868.rdelay(), t4520:uid(10))
		if t4520.timing.rpue then
			t4520:srpue(t4520.entity, t4520.timing, v3872)
		else
			t4520:actions(t4520.timing)
		end
		return t4520
	end

	return v3869
