	local t4300 = {}
	t4300.__index = t4300

	function t4300.new(action, timing)
		local self = setmetatable({}, t4300)
		self.sstun = false
		self.action = action
		self.timing = timing
		self.notify = true
		self.visualize = true
		return self
	end

	return t4300
