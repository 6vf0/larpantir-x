	local Maid = p389("Utility/Maid")
	local TaskSpawner = p389("Utility/TaskSpawner")
	local t848 = {}
	t848.__index = t848

	function t848:detach()
		self.maid:clean()
		if not self.scallback then
			return
		end
		self.scallback()
	end

	function t848:start(p390)
		self.maid:add(TaskSpawner.spawn(
			string.format("FiniteStateCallback_%s", self.identifier),
			self.callback,
			self,
			p390
		))
	end

	function t848.new(p391, p392, p393)
		local v1370 = setmetatable({}, t848)
		v1370.identifier = p391
		v1370.callback = p392
		v1370.scallback = p393
		v1370.maid = Maid.new()
		return v1370
	end

	return t848
