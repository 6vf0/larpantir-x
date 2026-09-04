	local v2870 = p574("Game/Timings/ActionContainer")
	local t4266 = {}
	t4266.__index = t4266

	function t4266.rsd(p575)
		return p575._rsd / 1000
	end

	function t4266.rpd(p576)
		return p576._rpd / 1000
	end

	function t4266:id()
		return self.name
	end

	function t4266:set(p577)
		self.name = p577
	end

	function t4266:load(p578)
		self.cbm = false
		if typeof(p578.name) == "string" then
			self.name = p578.name
		end
		if typeof(p578.tag) == "string" then
			self.tag = p578.tag
		end
		if typeof(p578.imdd) == "number" then
			self.imdd = p578.imdd
		end
		if typeof(p578.imxd) == "number" then
			self.imxd = p578.imxd
		end
		if typeof(p578.duih) == "boolean" then
			self.duih = p578.duih
		end
		if typeof(p578.punishable) == "number" then
			self.punishable = p578.punishable
		end
		if typeof(p578.after) == "number" then
			self.after = p578.after
		end
		if typeof(p578.actions) == "table" then
			self.actions:load(p578.actions)
		end
		if typeof(p578.smn) == "boolean" then
			self.smn = p578.smn
		end
		if typeof(p578.hitbox) == "table" then
			local new7 = Vector3.new
			local v2871 = p578.hitbox.X
			if not v2871 then
				v2871 = 0
			end
			local v2872 = p578.hitbox.Y
			if not v2872 then
				v2872 = 0
			end
			local v2873 = p578.hitbox.Z
			if not v2873 then
				v2873 = 0
			end
			self.hitbox = new7(v2871, v2872, v2873)
		end
		if typeof(p578.umoa) == "boolean" then
			self.umoa = p578.umoa
		end
		if typeof(p578.srpn) == "boolean" then
			self.srpn = p578.srpn
		end
		if typeof(p578.smod) == "string" then
			self.smod = p578.smod
		end
		if typeof(p578.aatk) == "boolean" then
			self.aatk = p578.aatk
		end
		if typeof(p578.fhb) == "boolean" then
			self.fhb = p578.fhb
		end
		if typeof(p578.hso) == "number" then
			self.hso = p578.hso
		end
		if typeof(p578.ndfb) == "boolean" then
			self.ndfb = p578.ndfb
		end
		if typeof(p578.nvfb) == "boolean" then
			self.nvfb = p578.nvfb
		end
		if typeof(p578.bfht) == "number" then
			self.bfht = p578.bfht
		end
		if typeof(p578.rsd) == "string" then
			local v2874 = tonumber(p578.rsd)
			if not v2874 then
				v2874 = 0
			end
			self._rsd = v2874
		end
		if typeof(p578.rpd) == "string" then
			local v2875 = tonumber(p578.rpd)
			if not v2875 then
				v2875 = 0
			end
			self._rpd = v2875
		end
		if typeof(p578.rsd) == "number" then
			self._rsd = p578.rsd
		end
		if typeof(p578.rpd) == "number" then
			self._rpd = p578.rpd
		end
		if typeof(p578.rpue) == "boolean" then
			self.rpue = p578.rpue
		end
		if typeof(p578.nbfb) == "boolean" then
			self.nbfb = p578.nbfb
		end
		if typeof(p578.drl) == "boolean" then
			self.drl = p578.drl
		end
		if typeof(p578.iapf) == "boolean" then
			self.iapf = p578.iapf
		end
		if typeof(p578.ibfc) == "boolean" then
			self.ibfc = p578.ibfc
		end
	end

	function t4266:equals(p579)
		if self.name ~= p579.name then
			return false
		end
		if self.tag ~= p579.tag then
			return false
		end
		if self.imdd ~= p579.imdd then
			return false
		end
		if self.imxd ~= p579.imxd then
			return false
		end
		if self.duih ~= p579.duih then
			return false
		end
		if self.punishable ~= p579.punishable then
			return false
		end
		if self.after ~= p579.after then
			return false
		end
		if not self.actions:equals(p579.actions) then
			return false
		end
		if self.smn ~= p579.smn then
			return false
		end
		if self.hitbox ~= p579.hitbox then
			return false
		end
		if self.umoa ~= p579.umoa then
			return false
		end
		if self.hso ~= p579.hso then
			return false
		end
		if self.srpn ~= p579.srpn then
			return false
		end
		if self.smod ~= p579.smod then
			return false
		end
		if self.aatk ~= p579.aatk then
			return false
		end
		if self.fhb ~= p579.fhb then
			return false
		end
		if self.ndfb ~= p579.ndfb then
			return false
		end
		if self.nvfb ~= p579.nvfb then
			return false
		end
		if self.bfht ~= p579.bfht then
			return false
		end
		if self.rpue ~= p579.rpue then
			return false
		end
		if self._rsd ~= p579._rsd then
			return false
		end
		if self._rpd ~= p579._rpd then
			return false
		end
		if self.drl ~= p579.drl then
			return false
		end
		if self.ibfc ~= p579.ibfc then
			return false
		end
		if self.iapf ~= p579.iapf then
			return false
		end
		if self.nbfb == p579.nbfb then
			return true
		end
		return false
	end

	function t4266:clone()
		local v2876 = t4266.new()
		v2876.name = self.name
		v2876.tag = self.tag
		v2876.duih = self.duih
		v2876.imdd = self.imdd
		v2876.imxd = self.imxd
		v2876.smn = self.smn
		v2876.punishable = self.punishable
		v2876.after = self.after
		v2876.actions = self.actions:clone()
		v2876.hitbox = self.hitbox
		v2876.umoa = self.umoa
		v2876.srpn = self.srpn
		v2876.smod = self.smod
		v2876.aatk = self.aatk
		v2876.fhb = self.fhb
		v2876.ndfb = self.ndfb
		v2876.hso = self.hso
		v2876.nvfb = self.nvfb
		v2876.bfht = self.bfht
		v2876.rpue = self.rpue
		v2876._rsd = self._rsd
		v2876._rpd = self._rpd
		v2876.nbfb = self.nbfb
		v2876.drl = self.drl
		v2876.iapf = self.iapf
		v2876.ibfc = self.ibfc
		v2876.cbm = self.cbm
		return v2876
	end

	function t4266:serialize()
		local t4267 = {
			name = self.name,
			tag = self.tag,
			imdd = self.imdd,
			imxd = self.imxd,
			duih = self.duih,
			punishable = self.punishable,
			smn = self.smn,
			after = self.after,
			actions = self.actions:serialize()
		}
		local t4268 = { X = self.hitbox.X, Y = self.hitbox.Y, Z = self.hitbox.Z }
		t4267.hitbox = t4268
		t4267.srpn = self.srpn
		t4267.umoa = self.umoa
		t4267.smod = self.smod
		t4267.aatk = self.aatk
		t4267.fhb = self.fhb
		t4267.ndfb = self.ndfb
		t4267.phd = self.phd
		t4267.pfh = self.pfh
		t4267.hso = self.hso
		t4267.nvfb = self.nvfb
		t4267.bfht = self.bfht
		t4267.rpue = self.rpue
		t4267.rsd = self._rsd
		t4267.rpd = self._rpd
		t4267.nbfb = self.nbfb
		t4267.drl = self.drl
		t4267.iapf = self.iapf
		t4267.ibfc = self.ibfc
		return t4267
	end

	function t4266.new(p580)
		local v2877 = setmetatable({}, t4266)
		v2877.tag = v195
		v2877.name = v194
		v2877.imdd = 0
		v2877.imxd = 0
		v2877.smn = false
		v2877.punishable = 0
		v2877.after = 0
		v2877.rpue = false
		v2877._rsd = 0
		v2877._rpd = 0
		v2877.duih = false
		v2877.actions = v2870.new()
		v2877.hitbox = Vector3.zero
		v2877.umoa = false
		v2877.srpn = false
		v2877.smod = v194
		v2877.aatk = false
		v2877.fhb = true
		v2877.ndfb = false
		v2877.hso = 0
		v2877.nvfb = false
		v2877.bfht = 0.3
		v2877.nbfb = false
		v2877.drl = false
		v2877.iapf = false
		v2877.ibfc = false
		v2877.cbm = true
		if p580 then
			v2877:load(p580)
		end
		return v2877
	end

	return t4266
