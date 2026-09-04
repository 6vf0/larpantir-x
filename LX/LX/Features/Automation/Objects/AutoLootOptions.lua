	local t4964 = {}

	function t4964.new(smin, smax, wanted, lall)
		local self = setmetatable({}, t4964)
		self.smin = smin
		self.smax = smax
		self.wanted = wanted
		self.lall = lall
		return self
	end

	return t4964
