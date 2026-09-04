	local t710 = {}
	t710.__index = t710

	function t710:get()
		if self.stored then
			return self.value
		end
		return nil
	end

	function t710.run(p203, p204, p205, p206, p207)
		p203:set(p204, p205, p206)
		p207()
		p203:restore()
	end

	function t710:mark(p208, p209)
		if self.stored and self.data ~= p208 then
			self:restore()
		end
		if not self.stored then
			self.data = p208
			self.index = p209
			self.value = p208[p209]
			self.stored = true
		end
	end

	function t710:set(p210, p211, p212)
		self:mark(p210, p211)
		p210[p211] = p212
	end

	function t710:restore()
		if not self.stored then
			return
		end

		local function f377()
			self.data[self.index] = self.value
		end

		pcall(f377)
		self.stored = false
	end

	function t710:detach()
		self:restore()
		self.data = nil
		self.index = nil
		self.value = nil
		self.stored = false
	end

	function t710.new()
		local v925 = setmetatable({}, t710)
		v925.data = nil
		v925.index = nil
		v925.value = nil
		v925.stored = false
		return v925
	end

	return t710
