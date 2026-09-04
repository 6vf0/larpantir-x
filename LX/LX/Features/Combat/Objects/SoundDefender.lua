	local v3853 = p1141("Features/Combat/Objects/Defender")
	local v3854 = p1141("Game/Timings/SaveManager")
	local Signal = p1141("Utility/Signal")
	local v3856 = p1141("Utility/Configuration")
	local v3857 = p1141("Features/Combat/Objects/RepeatInfo")
	local v3858 = p1141("Features/Combat/Objects/HitboxOptions")
	local v3859 = p1141("Game/Latency")
	local _ = setmetatable
	local t4517 = { __index = v3853 }
	local v3860 = setmetatable({}, t4517)
	v3860.__index = v3860
	v3860.__type = "Sound"
	local players43 = game:GetService("Players")
	v3860.valid = (function(c0,c1,c2,c3,c4)
		return (function(h)
		local O = h[0]
		local S = h[1]
		local Z = h[3]
		local C = h[2]
		local s = h[4]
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
			if h.owner and not h:target(h.owner) then
				if not b.alp or not C.LocalPlayer.Character or h.owner ~= C.LocalPlayer.Character then
					return S(b, "Not a viable target.")
				end
			end
			local V = C.LocalPlayer.Character
			if not V then
				return S(b, "No character found.")
			end
			local C = s.new(h.part, b)
			C.spredict = false
			C.action = Q
			C:ucache()
			if not h:hc(C, b.duih and O.new(b, Z.rdelay(), h:uid(10)) or nil) then
				return S(b, "Not in hitbox.")
			end
			return true
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
	end)(v3857, v3853, players43, v3859, v3858)
	function v3860.rc()
	end
	v3860.process = (function(c0,c1,c2,c3,c4)
		return (function(h)
		local O = h[0]
		local S = h[1]
		local Z = h[4]
		local C = h[3]
		local s = h[2]
		return function(h)
			local V = h:initial(h.owner or h.part, C.ss, h.owner and h.owner.Name or h.part.Name, tostring(h.sound.SoundId))
			if not V then
				return
			end
			if not Z.expectToggleValue("EnableAutoDefense") then
				return
			end
			if not V.alp and (O.LocalPlayer.Character and h.owner == O.LocalPlayer.Character) then
				return
			end
			h:clean()
			if V.umoa then
				return h:module(V)
			end
			if not V.rpue then
				return h:actions(V)
			end
			local O = S.new(V, s.rdelay(), h:uid(10))
			h:srpue(h.entity, V, O)
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
	end)(players43, v3857, v3859, v3854, v3856)

	function v3860.new(p1142, p1143)
		local t4518 = setmetatable(v3853.new(), v3860)
		local v3862 = Signal.new(p1142.Played)
		t4518.sound = p1142
		t4518.part = p1143
		t4518.owner = p1142:FindFirstAncestorWhichIsA("Model")
		t4518.maid:mark(v3862:connect(
			"SoundDefender_OnSoundPlayed",
			((function(c0)
				return (function(h)
				local O = h[0]
				return function()
					O:process()
				end
			end)({[0]=c0})
			end)(t4518))
		))
		if p1142.Playing then
			t4518:process()
		end
		return t4518
	end

	return v3860
