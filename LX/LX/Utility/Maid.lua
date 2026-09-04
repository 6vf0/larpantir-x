	local t711 = { __type = "maid" }

	function t711.new()
		local _ = setmetatable
		local t712 = {
			_tasks = {}
		}
		return (setmetatable(t712, t711))
	end

	function t711.__index(p213, key42)
		if t711[key42] then
			return t711[key42]
		end
		return p213._tasks[key42]
	end

	function t711.__newindex(p214, key43, p215)
		if t711[key43] ~= nil then
			return (warn(("'%s' is reserved"):format(tostring(key43)), 2))
		end
		local _tasks = p214._tasks
		local condition73 = _tasks[key43]
		if condition73 == p215 then
			return
		end
		_tasks[key43] = p215
		local v926
		if condition73 then
			if typeof(condition73) == "thread" then
				v926 = coroutine.status(condition73) == "suspended" and
					task.cancel(condition73) or nil
				return v926
			end
			if type(condition73) == "function" then
				condition73()
			elseif typeof(condition73) == "RBXScriptConnection" then
				condition73:Disconnect()
			elseif typeof(condition73) == "Instance" and condition73:IsA("Tween") then
				condition73:Pause()
				condition73:Cancel()
				condition73:Destroy()
			elseif condition73.Destroy then
				condition73:Destroy()
			elseif condition73.detach then
				condition73:detach()
			end
		end
	end

	function t711:mark(p216)
		self:add(p216)
		return p216
	end

	function t711:add(p217)
		if not p217 then
			return (error("task cannot be false or nil", 2))
		end
		local _tasks2 = self._tasks
		local v927 = #_tasks2 + 1
		_tasks2[v927] = p217
		return v927
	end

	function t711:removeTask(p218)
		self._tasks[p218] = nil
	end

	function t711:clean()
		local _tasks3 = self._tasks
		for key44, value8 in pairs(_tasks3) do
			local f378 = typeof(value8)
			if f378 == "RBXScriptConnection" then
				_tasks3[key44] = nil
				local pcall4 = pcall
				pcall(value8.Disconnect, value8)  -- FIX: variables swapped; f378 is typeof's string, pcall4 is pcall
			end
		end
		local v928, v929
		v929, v928 = next(_tasks3)
		local t713 = v928
		while t713 ~= nil do
			_tasks3[v929] = nil
			if typeof(t713) == "thread" then
				local function f379()
					if coroutine.status(t713) == "suspended" then
						task.cancel(t713)
					end
				end

				pcall(f379)
			else
				local f380 = type(t713)
				if f380 == "function" then
					pcall(t713)  -- FIX: f380 is type()'s string, not the callee
				elseif typeof(t713) == "RBXScriptConnection" then
					pcall(t713.Disconnect, t713)
				elseif typeof(t713) == "Instance" then
					local function f381()
						if t713:IsA("Tween") then
							t713:Pause()
							t713:Cancel()
						end
						t713:Destroy()
					end

					pcall(f381)
				else
					local function f382()
						if t713.Destroy then
							t713:Destroy()
						elseif t713.detach then
							t713:detach()
						end
					end

					pcall(f382)
				end
			end
			local v930
			v929, v930 = next(_tasks3)
			t713 = v930
		end
	end

	return t711
