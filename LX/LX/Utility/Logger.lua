	local function f63()
		local t57 = {}
		t57.__index = t57
		local Configuration = p51("Utility/Configuration")
		local v379 = p51("GUI/Library")

		local function f141(p52)
			return (string.format("[LX %s] %s", os.date("%H:%M:%S"), p52))
		end

		local v380 = false
		local t58 = {}

		local function f142(p53)
			local function f143()
				if not shared.LarpantirX_IsVolt then
					if type(setthreadidentity) == "function" then
						pcall(setthreadidentity, 8)
					elseif type(setidentity) == "function" then
						pcall(setidentity, 8)
					elseif type(syn) == "table" and type(syn.set_thread_identity) == "function" then
						pcall(syn.set_thread_identity, 8)
					end
				end
				pcall(p53)
			end

			task.spawn(f143)
		end

		function t57.suppressNotifications()
			v380 = true
		end

		function t57.dismissAll()
			t58 = {}

			local function f144()
				v379:DismissAllNotifications()
			end

			pcall(f144)
		end

		function t57.releaseNotifications()
			v380 = false
			local v381 = t58
			t58 = {}
			local _ = next
			local v382 = nil
			while true do
				local v383
				v382, v383 = next(v381, v382)
				if v382 == nil then
					break
				end
				local v384 = v383

				local function f145()
					v379:Notify(v384.str, v384.duration, v384.level)
				end

				f142(f145)
			end
		end

		local function f146(p54, p55, p56)
			if not v380 then
				local function f147()
					v379:Notify(p54, p55, p56)
				end

				f142(f147)
				return
			end
			local t59 = { str = p54, duration = p55, level = p56 }
			t58[#t58 + 1] = t59
		end

		function t57.mnnotify(...)
			local ManuallyManagedNotify = v379.ManuallyManagedNotify
			return (ManuallyManagedNotify(v379, string.format(...))) -- FIX: self and argument were dropped
		end

		function t57.qnotify(...)
			local v385 = Configuration.expectOptionValue("QuickNotificationSpeed")
			if not v385 then
				v385 = 0.5
			end
			f146(string.format(...), v385)  -- FIX: select(2,...) dropped the format string
		end

		function t57.notify(...)
			f146(string.format(...), 3)  -- FIX: select(2,...) dropped the format string
		end

		function t57.longNotify(...)
			f146(string.format(...), 5)  -- FIX: select(2,...) dropped the format string
		end

		function t57.warnNotify(...)
			f146(string.format(...), 4, "warning")  -- FIX: select(2,...) dropped the format string
		end

		function t57.errorNotify(...)
			f146(string.format(...), 5, "error")  -- FIX: select(2,...) dropped the format string
		end

		function t57.successNotify(...)
			f146(string.format(...), 3, "success")  -- FIX: select(2,...) dropped the format string
		end

		function t57.warn(p57, ...) -- FIX: extra args were dropped
			local Palantir3 = shared.Palantir
			if not (Palantir3 == nil or not Palantir3.silent) then
				return
			end
			local t60 = table.pack(...) -- FIX: vararg pack was dropped

			local function f148()
				warn(string.format(f141(p57), table.unpack(t60, 1, t60.n)))
			end

			pcall(f148)
		end

		function t57.trace(...)
			local Palantir4 = shared.Palantir
			if not (Palantir4 == nil or not Palantir4.silent) then
				return
			end
			t57.warn(...) -- FIX: select(2,...) dropped the format string
		end

		return t57
	end

	return (f63())
