	local function f736()
		local t942 = {}
		t942.__index = t942

		function t942:path()
			if not isfolder(self._path) then
				makefolder(self._path)
			end
			return self._path
		end

		function t942:append(p470)
			return self:path() .. "\\" .. p470
		end

		function t942:file(p471)
			return (isfile(self:append(p471)))
		end

		function t942:read(p472)
			if self:file(p472) then
				return (readfile(self:append(p472)))
			end
			return (error("File does not exist or is a folder.", 2))
		end

		function t942:delete(p473)
			if self:file(p473) then
				return (delfile(self:append(p473)))
			end
			return (error("File does not exist or is a folder.", 2))
		end

		function t942:write(p474, p475)
			local writefile3 = writefile
			local append = self:append(p474)
			if not p475 then
				p475 = ""
			end
			writefile3(append, p475)
		end

		function t942:list(p476)
			local v1722 = listfiles(self:path())
			if not v1722 then
				return (error("File list does not exist.", 2))
			end
			local t943 = {}
			local _ = next
			local v1723, v1724
			while true do
				local v1725
				v1723, v1725 = next(v1722, v1723)
				if v1723 == nil then
					break
				end
				if p476 then
					v1724 = v1725
				else
					v1724 = p476
				end
				if not v1724 then
					v1724 = string.sub(v1725, #(self:path() .. "\\") + 1, #v1725)
				end
				t943[v1723] = v1724
			end
			return t943
		end

		function t942.new(p477)
			local v1726 = setmetatable({}, t942)
			v1726._path = p477
			return v1726
		end

		return t942
	end

	return (f736())
