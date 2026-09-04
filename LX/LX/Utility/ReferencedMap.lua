	local function f1421()
		local t4727 = {}
		t4727.__index = t4727

		function t4727:insert(p1362, p1363)
			local _map = self._map
			self._map[#_map + 1] = p1363
			self._references[p1362] = p1363
		end

		function t4727:remove(p1364)
			local v4648 = self._references[p1364]
			if not v4648 then
				return nil
			end
			self._references[p1364] = nil
			local v4649 = table.find(self._map, v4648)
			if not v4649 then
				return nil
			end
			table.remove(self._map, v4649)
			return v4648
		end

		function t4727.size(p1365)
			return #p1365._map
		end

		function t4727:data()
			return self._map
		end

		function t4727.new()
			local v4650 = setmetatable({}, t4727)
			v4650._map = {}
			v4650._references = {}
			return v4650
		end

		return t4727
	end

	return (f1421())
