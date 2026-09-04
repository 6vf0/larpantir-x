	local t55 = {}
	local v362 = f60("Utility/Logger")
	local v363 = f60("Utility/Profiler")
	local runService2 = game:GetService("RunService")

	function t55.delay(p41, p42, p43, ...)
		local function f136(p44)
			v362.trace("onTaskFunctionError - (%s) - %s", p41, p44)
		end

		local function f137(...)
			local v364 = os.clock()
			while not shared.LarpantirX_Dying do
				local v365 = p42() - (os.clock() - v364)
				if v365 <= 0 then
					if shared.LarpantirX_Dying then
						return
					end
					return (xpcall(p43, f136, ...)) -- FIX: arguments were dropped
				end
				if 0.05 < v365 then
					task.wait(v365 - 0.05) -- FIX: was passing the callback's varargs; sleep until ~50ms remain
				else
					runService2.Heartbeat:Wait()
				end
			end
		end

		return (task.spawn(v363.wrap(p41, f137), ...)) -- FIX: wrapped fn was discarded; spawn got the varargs
	end

	function t55.spawn(p45, p46, ...)
		local function f138(p47)
			v362.trace("onTaskFunctionError - (%s) - %s", p45, p47)
		end

		local function f139(...)
			if shared.LarpantirX_Dying then
				return
			end
			return (xpcall(p46, f138, ...)) -- FIX: arguments were dropped
		end

		return (task.spawn(v363.wrap(p45, f139), ...)) -- FIX: wrapped fn was discarded; spawn got the varargs
	end

	return t55
