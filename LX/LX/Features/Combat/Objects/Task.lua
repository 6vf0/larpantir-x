	local Configuration = p649("Utility/Configuration")
	local v2990 = p649("Utility/TaskSpawner")
	local t4301 = {}
	t4301.__index = t4301

	function t4301.blocking(p650)
		if coroutine.status(p650.thread) == "dead" then
			return false
		end
		local v2991
		if p650:when() <= os.clock() then
			v2991 = os.clock() <= p650:when() + p650.after
			return v2991
		end
		local v2992
		v2992 = p650:when() - p650.punishable <= os.clock()
		return v2992
	end

	function t4301:cancel()
		if self.linkedTasks then
			local _ = next
			local linkedTasks = self.linkedTasks
			local v2993 = nil
			while true do
				local v2994
				v2993, v2994 = next(linkedTasks, v2993)
				if v2993 == nil then
					break
				end
				if v2994 and v2994 ~= self then
					v2994:cancel()
				end
			end
		end
		if coroutine.status(self.thread) ~= "suspended" then
			return
		end
		task.cancel(self.thread)
	end

	function t4301:when()
		return self.createdAt + self.delay() -- FIX: was self.when, which resolves via __index to this very method (function + number)
	end

	function t4301.new(p651, p652, p653, p654, ...) -- FIX: callback + its args were dropped (cf. L68868; afeint sites pass 11)
		local t4302 = setmetatable({}, t4301)
		t4302.identifier = p651
		t4302.delay = p652
		t4302.punishable = p653
		t4302.after = p654
		t4302.createdAt = os.clock()
		t4302.thread = v2990.delay("Action_" .. p651, p652, ...) -- FIX: was called with no arguments; label also lost its "Action_" prefix
		t4302.forced = false
		if not (t4302.punishable and not (t4302.punishable <= 0)) then
			local v2995 = Configuration.expectOptionValue("DefaultPunishableWindow")
			if not v2995 then
				v2995 = 0.7
			end
			t4302.punishable = v2995
		end
		if not (t4302.after and not (t4302.after <= 0)) then
			local v2996 = Configuration.expectOptionValue("DefaultAfterWindow")
			if not v2996 then
				v2996 = 0.1
			end
			t4302.after = v2996
		end
		return t4302
	end

	return t4301
