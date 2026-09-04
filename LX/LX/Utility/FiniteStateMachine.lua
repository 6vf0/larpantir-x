	local t844 = {}
	t844.__index = t844
	local Logger = p381("Utility/Logger")

	function t844.new(p382, p383)
		local t845 = setmetatable({}, t844)
		t845.states = p382
		t845.current = p383
		t845.initial = p383
		t845.started = false
		t845:get(t845.current)
		return t845
	end

	function t844:get(p384)
		local _ = next
		local states = self.states
		local v1366 = nil
		while true do
			local t846
			v1366, t846 = next(states, v1366)
			if v1366 == nil then
				break
			end
			if t846.identifier == p384 then
				return t846
			end
		end
		return (Logger.warn(string.format("(%s) State does not exist in states table.", p384)))
	end

	function t844.has(p385, p386)
		local _ = next
		local states2 = p385.states
		local v1367 = nil
		while true do
			local t847
			v1367, t847 = next(states2, v1367)
			if v1367 == nil then
				break
			end
			if t847.identifier == p386 then
				return true
			end
		end
		return false
	end

	function t844:stop()
		if not self.started then
			return (Logger.warn("Finite state machine has not been started."))
		end
		self:get(self.current):detach()
		self.started = false
		self.current = self.initial
	end

	local function f516(p387)
		if p387.started then
			return (Logger.warn("Finite state machine has already been started."))
		end
		p387.started = true
		p387.current = p387.initial
		p387:get(p387.current):start(p387)
	end

	t844["Utility/Logger"] = f516

	function t844:transition(p388)
		if not self.started then
			return (Logger.warn("Finite state machine has not been started."))
		end
		self:get(self.current):detach()
		self.current = p388
		self:get(p388):start(self)
	end

	return t844
