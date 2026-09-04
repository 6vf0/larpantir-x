	local t784 = {}
	local v1250 = Vector3.new(2910, 1133.03, 1474)
	local v1251 = p314("Utility/Finder")
	local v1252 = p314("Features/Game/Interactions")
	local Logger = p314("Utility/Logger")
	local v1254 = p314("Utility/PersistentData")
	local v1255 = p314("Game/ServerHop")
	local players9 = game:GetService("Players")
	local replicatedStorage5 = game:GetService("ReplicatedStorage")
	local v1256 = true

	local function f472(...)
		if not v1256 then
			return
		end
		Logger.warn(...)
	end

	function t784.pwait()
		local t785 = v1254.get("wdata")
		if not t785 then
			return (error("No wipe data set in PersistentData."))
		end
		local v1257 = os.clock()
		while task.wait() do
			if 30 <= os.clock() - v1257 then
				return (v1255.hop(t785.slot, true))
			end
			if v1251.near(v1250, 200) then
				break
			end
		end
	end

	function t784.pitems()
		local t786 = v1254.get("wdata")
		if not t786 then
			return (error("No wipe data set in PersistentData."))
		end
		local WaitForChild = workspace:WaitForChild("NPCs"):WaitForChild("Hippocampal Pool")
		local _ = next
		local weapons = t786.weapons
		local v1258 = nil
		while true do
			local v1259
			v1258, v1259 = next(weapons, v1258)
			if v1258 == nil then
				break
			end
			local v1260 = v1251.weweapon(v1259)
			if v1260 then
				v1252.etool(v1260)
				local interact = v1252.interact
				local v1261 = table.create(3)
				local t787 = { choice = "[Inspect]" }
				local t788 = { choice = "[Pass down item]" }
				local t789 = { exit = true }
				v1261[1] = t787
				v1261[2] = t788
				v1261[3] = t789
				interact(WaitForChild, v1261, true)
			end
		end
	end

	function t784.depths()
		local start2 = replicatedStorage5:WaitForChild("Requests"):WaitForChild("StartMenu"):WaitForChild("Start")
		f472("(Depths) Requesting start.")
		start2:FireServer()
		t784.pwait()
		f472("(Depths) Looking for anyone in the Fragments of Self area.")
		local t790 = v1254.get("wdata")
		if not t790 then
			return (error("No wipe data set in PersistentData."))
		end
		if v1251.pnear(v1250, 500) then
			return (v1255.hop(t790.slot, true))
		end
		t784.pitems()
		local self = workspace:WaitForChild("NPCs"):WaitForChild("Self")
		f472("(Depths) Teleporting and interacting with Self NPC.")
		repeat
			local interact2 = v1252.interact
			local v1262 = table.create(1)
			local t791 = { choice = "[The End]" }
			v1262[1] = t791
			interact2(self, v1262, true)
			task.wait()
		until not players9.LocalPlayer.Character
		f472("(Depths) Wiped slot. Removing marker.")
		v1254.set("wdata", nil)
		if v1254.get("efdata") then
			v1254.stf("efdata", "wiped", true)
		end
	end

	function t784.lobby()
		f472("(Lobby) (Step 1) Wiping slot in lobby.")
		local wipeSlot = replicatedStorage5:WaitForChild("Requests"):WaitForChild("WipeSlot")
		local t792 = v1254.get("wdata")
		if not t792 then
			return (error("No wipe data set in PersistentData."))
		end
		repeat
			task.wait()
		until wipeSlot:InvokeServer(t792.slot)
		f472("(Lobby) (Step 2) Wiped slot. Server hopping.")
		v1255.hop(t792.slot, false)
	end

	local v1263 = 4111023553

	function t784.invoke(p315, p316)
		local set = v1254.set
		local t793 = { slot = p315 }
		if not p316 then
			p316 = {}
		end
		t793.weapons = p316
		set("wdata", t793)
		f472("(Invoke) (Step 1) Marked slot %s in data.", p315)
		if game.PlaceId == v1263 then
			return (t784.lobby())
		end
		return (v1255.rlobby())
	end

	return t784
