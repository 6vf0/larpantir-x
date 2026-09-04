	local t849 = {
		wanters = {}
	}
	local Maid = p394("Utility/Maid")
	local Signal = p394("Utility/Signal")
	local players13 = game:GetService("Players")
	local v1372 = Maid.new()

	function t849:start()
		t849.wanters[self] = true
	end

	function t849:stop()
		t849.wanters[self] = nil
	end

	function t849.init()
		local function f517()
			if not (t849.wanters and #t849.wanters ~= 0) then
				return
			end
			local virtualUser = game:GetService("VirtualUser")
			virtualUser:CaptureController()
			virtualUser:ClickButton2(Vector2.new())
		end

		Signal.new(players13.LocalPlayer.Idled):connect("AntiAFK_OnIdled", f517)
	end

	function t849.detach()
		v1372:clean()
	end

	return t849
