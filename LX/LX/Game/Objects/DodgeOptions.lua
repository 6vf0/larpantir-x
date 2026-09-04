	local t4299 = {}
	t4299.__index = t4299

	function t4299.new()
		local self = setmetatable({}, t4299)
		self.rollCancel = false
		self.rollCancelDelay = 0
		self.direct = false
		self.actionRolling = false
		return self
	end

	return t4299
