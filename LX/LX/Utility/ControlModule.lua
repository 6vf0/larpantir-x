	local function f737()
		local t944 = { forwardValue = 0, backwardValue = 0, leftValue = 0, rightValue = 0 }
		local v1727 = p478("Utility/Logger")
		local Maid = p478("Utility/Maid")
		local v1728 = p478("Utility/Profiler")
		local v1729 = Maid.new()
		local contextActionService2 = game:GetService("ContextActionService")

		local function f738(p479, p480, p481, ...)  -- FIX: 3rd arg and varargs dropped
			local function f739(p481)
				v1727.trace("onBindActionWrapperError - (%s) - %s", p479, p481)
			end

			if p480 then
				local v1730 = p480

				local function f740(...)  -- FIX: varargs dropped
					local v1731, v1732
					v1732, v1731 = xpcall(v1730, f739, ...)  -- FIX: arguments were dropped
					if v1732 then
						return v1731
					end
					return nil
				end

				p480 = v1728.wrap(
					string.format("ControlModule_BindActionWrapper_%s", p479),
					f740
				)
			end

			local function f741()
				contextActionService2:UnbindAction(p479)
			end

			v1729:add(f741)
			contextActionService2:BindAction(p479, p480, p481, ...)  -- FIX: self and args were dropped
		end

		function t944.init()
			local function f742(_, p482, _)
				local v1733
				v1733 = p482 == Enum.UserInputState.Begin and -1 or 0
				t944.forwardValue = v1733
				return Enum.ContextActionResult.Pass
			end

			f738("ControlModule_ForwardValue", f742, false, Enum.KeyCode.W)

			local function f743(_, p483, _)
				local v1734
				v1734 = p483 == Enum.UserInputState.Begin and -1 or 0
				t944.leftValue = v1734
				return Enum.ContextActionResult.Pass
			end

			f738("ControlModule_LeftValue", f743, false, Enum.KeyCode.A)

			local function f744(_, p484, _)
				local v1735
				v1735 = p484 == Enum.UserInputState.Begin and 1 or 0
				t944.backwardValue = v1735
				return Enum.ContextActionResult.Pass
			end

			f738("ControlModule_BackwardValue", f744, false, Enum.KeyCode.S)

			local function f745(_, p485, _)
				local v1736
				v1736 = p485 == Enum.UserInputState.Begin and 1 or 0
				t944.rightValue = v1736
				return Enum.ContextActionResult.Pass
			end

			f738("ControlModule_RightValue", f745, false, Enum.KeyCode.D)
			v1727.warn("ControlModule initialized.")
		end

		function t944.detach()
			v1729:clean()
			v1727.warn("ControlModule detached.")
		end

		function t944.getMoveVector()
			return (Vector3.new(
				t944.leftValue + t944.rightValue,
				0,
				t944.forwardValue + t944.backwardValue
			))
		end

		return t944
	end

	return (f737())
