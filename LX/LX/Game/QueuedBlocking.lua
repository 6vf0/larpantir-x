	local Configuration = p486("Utility/Configuration")
	local v1738 = p486("Game/InputClient")
	local KeyHandling = p486("Game/KeyHandling")
	local Logger = p486("Utility/Logger")
	local Maid = p486("Utility/Maid")
	local Signal = p486("Utility/Signal")
	local replicatedStorage9 = game:GetService("ReplicatedStorage")
	local runService9 = game:GetService("RunService")
	local t947 = { BLOCK_TYPE_DEFLECT = 1, BLOCK_TYPE_NORMAL = 2 }
	local v1742 = Maid.new()
	local RemoteEvent = "RemoteEvent"
	local t948 = {}
	local v1743 = RemoteEvent
	RemoteEvent = nil
	local v1744 = nil
	local v1744CacheRetryAt = 0

	local function f746()
		if v1744 then
			return v1744
		end
		local v1745, v1746
		v1746, v1745 = pcall(p486, "Features/Combat/StateListener")
		if v1746 and v1745 then
			v1744 = v1745
		end
		return v1744
	end

	local FireServer3 = Instance.new(v1743).FireServer

	local function f747()
		if not RemoteEvent then
			local effectReplicator16 = replicatedStorage9:FindFirstChild("EffectReplicator")
			effectReplicator16 = effectReplicator16 and p486(effectReplicator16) or nil
			RemoteEvent = effectReplicator16
		end
		local v1747 = RemoteEvent
		if not v1747 then
			return
		end
		local v1748 = false
		local _, v1749
		v1749, _ = next(t948, nil)
		if v1749 ~= nil then
			v1748 = true
		end
		if not (v1748 or v1747:HasEffect("Blocking")) then
			return
		end
		local v1750 = KeyHandling.getRemote("Block")
		if not v1750 then
			return
		end
		local v1751 = KeyHandling.getRemote("Unblock")
		if not v1751 then
			return
		end
		local t949 = f746()
		local v1752 = v1738.getInputData()
		if not v1752 then
			local v1752Now = os.clock()
			-- FIX: cache() walks getgc; retry at a bounded rate while InputClient rebuilds.
			if v1744CacheRetryAt <= v1752Now then
				v1744CacheRetryAt = v1752Now + 0.5
				pcall(function()
					v1738.cache()
				end)
			end
			v1752 = v1738.getInputData()
			if not v1752 then
				if t949 and t949.hblock() then
					return t947.empty()
				end
				-- Preserve unexpired requests. A late Blocking effect is still paired with
				-- Unblock once its request expires, even if InputClient remains unavailable.
				for key75, t950 in next, t948 do
					if t950.dt and t950.dt <= v1752Now - t950.start then
						t947.stop(key75) -- FIX: stop is keyed through dot-call syntax; colon would pass t947 instead of the queue key.
					end
				end
				if v1747:HasEffect("Blocking") and next(t948) == nil then
					FireServer3(v1751)
				end
				return
			end
		end
		if t949 and t949.hblock() then
			return (t947.empty())
		end
		local HasEffect4 = v1747:HasEffect("Blocking")
		v1752.f = true
		local _ = next
		local v1753 = t948
		local v1754, v1755
		while true do
			local t950
			v1754, t950 = next(v1753, v1754)
			if v1754 == nil then
				break
			end
			local dt = t950.dt
			if dt then
				dt = t950.dt <= os.clock() - t950.start
			end
			v1755 = t950.type == t947.BLOCK_TYPE_DEFLECT
			if v1755 then
				v1755 = HasEffect4
			end
			if v1755 or dt then
				t947.stop(v1754)
			end
		end
		local v1756 = 0
		local _ = next
		local v1757 = t948
		local v1758 = nil
		while true do
			local _
			v1758, _ = next(v1757, v1758)
			if v1758 == nil then
				break
			end
			v1756 = v1756 + 1
		end
		local v1759
		v1759 = 0 < v1756
		v1752.f = v1759
		local v1760
		if HasEffect4 then
			v1760 = v1756 <= 0
			if v1760 then
				v1760 = FireServer3(v1751)
			end
			return v1760
		end
		if v1747:FindEffect("Action") or v1747:FindEffect("Knocked") then
			return
		end
		local v1761
		v1761 = 0 < v1756
		if v1761 then
			v1761 = FireServer3(v1750)
		end
		return v1761
	end

	local v1762 = 0.05

	function t947.invoke(p487, key73, p488)
		local effectReplicator17 = replicatedStorage9:FindFirstChild("EffectReplicator")
		if not effectReplicator17 then
			return
		end
		local effectReplicatorModule = p486(effectReplicator17)
		if not effectReplicatorModule then
			return
		end
		local v1764 = KeyHandling.getRemote("Block")
		if not v1764 then
			return (Logger.warn("QueuedBlocking.invoke(...) - Missing block remote."))
		end
		local sprintFunctionCache = v1738.sprintFunctionCache
		local v1765 = v1738.getInputData()
		if not (sprintFunctionCache and v1765) then
			pcall(function() v1738.cache() end) -- FIX: repopulate on demand rather than dropping the block
			sprintFunctionCache = v1738.sprintFunctionCache
			v1765 = v1738.getInputData()
		end
		if not (sprintFunctionCache and v1765) then
			return (Logger.warn(
				"QueuedBlocking.invoke(...) - (%s, %s) - Missing important data.",
				tostring(sprintFunctionCache),
				tostring(v1765)
			))
		end
		if t948[key73] then
			return
		end
		if p487 == t947.BLOCK_TYPE_DEFLECT and
			(effectReplicatorModule:HasEffect("MidAttack") or effectReplicatorModule:HasEffect("LightAttack")) then
			return -- FIX: do not fire Block or mutate InputClient state for a deflect that cannot be queued
		end
		local FindEffect5 = effectReplicatorModule:FindEffect("M1Buffering")
		if FindEffect5 then
			FindEffect5:Remove()
		end
		if effectReplicatorModule:HasEffect("CastingSpell") then
			return
		end
		v1764:FireServer()
		v1765.f = true
		sprintFunctionCache(false)
		if Configuration.expectToggleValue("VerboseBlockLogs") then
			Logger.warn(
				"QueuedBlocking.invoke(...) - (at %.2f) Invoking block action '%s' of type %d with dead time (%s) to queue.",
				os.clock(),
				tostring(key73),
				p487,
				tostring(p488)
			)
		end
		if p487 == t947.BLOCK_TYPE_DEFLECT and not p488 then
			p488 = v1762
		end
		local t951 = { start = os.clock(), type = p487, dt = p488 }
		t948[key73] = t951
	end

	function t947.empty()
		t948 = {}
	end

	function t947.isHeld(key74)
		local v1766
		v1766 = not (t948[key74] == nil)
		return v1766
	end

	function t947:stop()
		if not t948[self] then
			return
		end
		if Configuration.expectToggleValue("VerboseBlockLogs") then
			Logger.warn(
				"QueuedBlocking.stop(...) - Stopping block action '%s' in queue.",
				tostring(self)
			)
		end
		t948[self] = nil
	end

	function t947.init()
		v1742:mark(Signal.new(runService9.RenderStepped):connect("QueuedInputs_Update", f747))
	end

	function t947.detach()
		v1742:clean()
	end

	return t947
