	local t4288 = {}
	t4288.__index = t4288

	function t4288.new(timing, irdelay, hmid)
		local self = setmetatable({}, t4288)
		self.track = nil
		self.timing = timing
		self.start = os.clock()
		self.index = 0
		self.irdelay = irdelay
		self.hmid = hmid
		return self
	end

	return t4288
