	local v3906 = p1151("Features/Combat/Objects/Defender")
	local v3907 = p1151("Game/Timings/SaveManager")
	local v3908 = p1151("Features/Combat/Objects/RepeatInfo")
	local v3909 = p1151("Features/Combat/Objects/HitboxOptions")
	local v3910 = p1151("Utility/Configuration")
	local v3911 = p1151("Utility/Logger")
	local v3912 = p1151("Game/Latency")
	local _ = setmetatable
	local t4533 = { __index = v3906 }
	local v3913 = setmetatable({}, t4533)
	v3913.__index = v3913
	v3913.__type = "Effect"
	local players46 = game:GetService("Players")
	local function f1230()
	end
	v3913.valid = (function(c0,c1,c2,c3)
		return (function(h)
		local O = h[2]
		local S = h[0]
		local Z = h[3]
		local C = h[1]
		return function(h, s)
			if not S.valid(h, s) then
				return false
			end
			local function S(V, b)
				if not s.notify then
					return
				end
				return h:notify(V, b)
			end
			local V = s.timing
			local b = s.action
			local s = h.owner:FindFirstChild("HumanoidRootPart")
			if not s then
				return S(V, "No humanoid root part found.")
			end
			local Q = O.LocalPlayer.Character
			if not Q then
				return S(V, "No character found.")
			end
			if h.owner ~= O.LocalPlayer.Character then
				if not h:target(h.owner) then
					return S(V, "Not a viable target.")
				end
				local O = C.new(s, V)
				O.spredict = false
				O.action = b
				O:ucache()
				if not h:hc(O, V.duih and Z.new(V) or nil) then
					return h:notify(V, "Not in hitbox.")
				end
			end
			return true
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
	end)(v3906, v3909, players46, v3908)
	v3913.process = (function(c0,c1,c2,c3,c4,c5)
		return (function(h)
		local O = h[5]
		local S = h[3]
		local Z = h[1]
		local C = h[0]
		local s = h[4]
		local V = h[2]
		return function(h)
			if not h.owner then
				return
			end
			if not V.expectToggleValue("EnableAutoDefense") then
				return
			end
			local V = h:initial(h.owner, C.es, h.owner.Name, h.name)
			if not V then
				return
			end
			if V.flp and h.owner ~= Z.LocalPlayer.Character then
				return O.warn("EffectDefender.process - Effect '%s' is not on local player (%s) is being ignored.", h.name, tostring(h.owner))
			end
			if V.ilp and h.owner == Z.LocalPlayer.Character then
				return
			end
			h:clean()
			if V.umoa then
				return h:module(V)
			end
			if not V.rpue then
				return h:actions(V)
			end
			local O = s.new(V, S.rdelay(), h:uid(10))
			h:srpue(h.entity, V, O)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5})
	end)(v3907, players46, v3910, v3912, v3908, v3911)

	function v3913.new(p1152, p1153, _)
		local v3915 = setmetatable(v3906.new(), v3913)
		v3915.name = p1152
		local t4534
		if p1153 then
			t4534 = p1153
		else
			t4534 = {}
		end
		v3915.data = t4534
		v3915.owner = f1230(p1153)
		v3915:process()
		return v3915
	end

	return v3913
