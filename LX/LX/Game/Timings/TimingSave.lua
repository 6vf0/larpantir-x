	local v2832 = p559("Game/Timings/AnimationTiming")
	local v2833 = p559("Game/Timings/EffectTiming")
	local v2834 = p559("Game/Timings/PartTiming")
	local v2835 = p559("Game/Timings/SoundTiming")
	local v2836 = p559("Game/Timings/ThrownTiming")
	local v2837 = p559("Game/Timings/TimingContainer")
	local t4254 = {}
	t4254.__index = t4254

	function t4254:get()
		return self._data
	end

	function t4254:clear()
		local _ = next
		local _data2 = self._data
		local v2838 = nil
		while true do
			local v2839
			v2838, v2839 = next(_data2, v2838)
			if v2838 == nil then
				break
			end
			v2839:clear()
		end
	end

	function t4254:load(p560)
		local _data3 = self._data
		if typeof(p560.animation) == "table" then
			_data3.animation:load(p560.animation)
		end
		if typeof(p560.effect) == "table" then
			_data3.effect:load(p560.effect)
		end
		if typeof(p560.part) == "table" then
			_data3.part:load(p560.part)
		end
		if typeof(p560.sound) == "table" then
			_data3.sound:load(p560.sound)
		end
		if typeof(p560.thrown) == "table" then
			_data3.thrown:load(p560.thrown)
		end
	end

	function t4254:clone()
		local t4255 = t4254.new()
		local _ = next
		local _data4 = self._data
		local v2840 = nil
		while true do
			local v2841
			v2840, v2841 = next(_data4, v2840)
			if v2840 == nil then
				break
			end
			t4255._data[v2840] = v2841:clone()
		end
		return t4255
	end

	function t4254:equals(p561)
		if not (p561 and typeof(p561) == "table") then
			return false
		end
		local _ = next
		local _data5 = self._data
		local key83 = nil
		while true do
			local v2842
			key83, v2842 = next(_data5, key83)
			if key83 == nil then
				break
			end
			local v2843 = p561._data[key83]
			if not v2843 then
				return false
			end
			if not v2842:equals(v2843) then
				return false
			end
		end
		return true
	end

	function t4254:count()
		local v2844 = 0
		local _ = next
		local _data6 = self._data
		local v2845 = nil
		while true do
			local v2846
			v2845, v2846 = next(_data6, v2845)
			if v2845 == nil then
				break
			end
			v2844 = v2844 + v2846:count()
		end
		return v2844
	end

	local v2847 = 1

	function t4254:serialize()
		local _data7 = self._data
		local t4256 = {
			version = v2847,
			animation = _data7.animation:serialize(),
			effect = _data7.effect:serialize(),
			part = _data7.part:serialize(),
			sound = _data7.sound:serialize(),
			thrown = _data7.thrown:serialize()
		}
		return t4256
	end

	function t4254.new(p562)
		local v2848 = setmetatable({}, t4254)
		local t4257 = {
			animation = v2837.new(v2832),
			effect = v2837.new(v2833),
			part = v2837.new(v2834),
			sound = v2837.new(v2835),
			thrown = v2837.new(v2836)
		}
		v2848._data = t4257
		if p562 then
			v2848:load(p562)
		end
		return v2848
	end

	return t4254
