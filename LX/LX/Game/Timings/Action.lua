	local t4271 = {}
	t4271.__index = t4271

	function t4271:when()
		return self._when / 1000
	end

	function t4271:load(p589)
		self.cbm = false
		if typeof(p589._type) == "string" then
			self._type = p589._type
		end
		if typeof(p589.when) == "number" then
			self._when = p589.when
		end
		if typeof(p589.name) == "string" then
			self.name = p589.name
		end
		if typeof(p589.hitbox) == "table" then
			self.hitbox = Vector3.new(
				p589.hitbox.X,
				p589.hitbox.Y,
				p589.hitbox.Z
			)
		end
		if typeof(p589.ihbc) == "boolean" then
			self.ihbc = p589.ihbc
		end
	end

	function t4271:equals(p590)
		if self._type ~= p590._type then
			return false
		end
		if self._when ~= p590._when then
			return false
		end
		if self.name ~= p590.name then
			return false
		end
		if self.hitbox ~= p590.hitbox then
			return false
		end
		if self.ihbc == p590.ihbc then
			return true
		end
		return false
	end

	function t4271:clone()
		local v2891 = t4271.new()
		v2891._type = self._type
		v2891._when = self._when
		v2891.name = self.name
		v2891.hitbox = self.hitbox
		v2891.ihbc = self.ihbc
		v2891.cbm = self.cbm
		return v2891
	end

	function t4271:serialize()
		local t4272 = { _type = self._type, when = self._when, name = self.name }
		local t4273 = { X = self.hitbox.X, Y = self.hitbox.Y, Z = self.hitbox.Z }
		t4272.hitbox = t4273
		t4272.ihbc = self.ihbc
		return t4272
	end

	function t4271.new(p591)
		local v2892 = setmetatable({}, t4271)
		v2892._type = v194
		v2892._when = 0
		v2892.name = ""
		v2892.hitbox = Vector3.zero
		v2892.ihbc = false
		v2892.tp = 0
		v2892.cbm = true
		if p591 then
			v2892:load(p591)
		end
		return v2892
	end

	return t4271
