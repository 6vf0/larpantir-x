	LPH_ATTRIBUTES(VM(NONE))
	local v4228 = p1199("Features/Visuals/Objects/BoneAltarESP")
	local v4229 = p1199("Features/Visuals/Objects/ChestESP")
	local v4230 = p1199("Utility/Configuration")
	local v4231 = p1199("Features/Visuals/Objects/FilteredESP")
	local v4232 = p1199("Features/Visuals/Group")
	local v4233 = p1199("Utility/InstanceWrapper")
	local v4234 = p1199("Utility/Logger")
	local Maid = p1199("Utility/Maid")
	local v4235 = p1199("Features/Visuals/Objects/MobESP")
	local v4236 = p1199("Features/Visuals/Objects/ModelESP")
	local v4237 = p1199("Features/Visuals/Objects/ObeliskESP")
	local OriginalStoreManager = p1199("Utility/OriginalStoreManager")
	local v4238 = p1199("Features/Visuals/Objects/PartESP")
	local v4239 = p1199("Features/Visuals/Objects/PlayerESP")
	local v4240 = p1199("Utility/Profiler")
	local Signal = p1199("Utility/Signal")
	local v4241 = p1199("Features/Combat/StateListener")
	p1199("Utility/Table")
	local TaskSpawner = p1199("Utility/TaskSpawner")
	local v4243 = p1199("Utility/PlayerGuiDispatcher")
	local t4602 = { bdata = nil, drinfo = nil }
	local runService15 = game:GetService("RunService")
	local players52 = game:GetService("Players")
	local replicatedStorage19 = game:GetService("ReplicatedStorage")
	local textChatService3 = game:GetService("TextChatService")
	local userInputService4 = game:GetService("UserInputService")
	local guiService = game:GetService("GuiService")
	local v4244 = Signal.new(runService15.RenderStepped)
	local t4603 = Maid.new()
	local v4245 = Maid.new()
	local t4604 = {}
	local t4605 = {}
	local _ = setmetatable
	local t4606 = { __mode = "k" }
	local v4246 = setmetatable({}, t4606)
	local t4607 = {}
	t4606 = nil
	local v4247 = nil
	local v4248 = false
	local v4249 = nil
	local t4608 = {}
	local mark6 = t4603:mark(OriginalStoreManager.new())
	local mark7 = t4603:mark(OriginalStoreManager.new())
	local mark8 = t4603:mark(OriginalStoreManager.new())
	local mark9 = t4603:mark(OriginalStoreManager.new())
	local mark10 = t4603.mark
	local new9 = OriginalStoreManager.new
	local v4250 = mark10(t4603, new9())
	new9 = t4603
	local mark11 = t4603.mark
	local new10 = OriginalStoreManager.new
	local v4251 = mark11(new9, new10())
	new9 = nil
	new10 = false
	local v4252 = 0
	local t4609 = {}
	local t4610 = {
		rare = Color3.fromRGB(145, 94, 95),
		common = Color3.fromRGB(98, 97, 90),
		advanced = Color3.fromRGB(58, 117, 129),
		whisper = Color3.fromRGB(143, 110, 145),
		mystery = Color3.fromRGB(145, 158, 172),
		oath = Color3.fromRGB(25, 44, 62),
		faction = Color3.fromRGB(52, 83, 41),
		quest = Color3.fromRGB(153, 125, 47),
		resonance = Color3.fromRGB(63, 78, 129),
		["corrupted resonance"] = Color3.fromRGB(117, 48, 81),
		["drowned resonance"] = Color3.fromRGB(198, 199, 255),
		["legendary resonance"] = Color3.fromRGB(222, 209, 191),
		artifact = Color3.fromRGB(114, 77, 222)
	}
	local t4611 = {
		Strength = "STR",
		Fortitude = "FTD",
		Agility = "AGI",
		Intelligence = "INT",
		Willpower = "WIL",
		Charisma = "CHA",
		Mind = "MIND",
		Body = "BODY",
		["Heavy Wep."] = "WEP",
		["Medium Wep."] = "WEP",
		["Light Wep."] = "WEP",
		Flamecharm = "FLM",
		Frostdraw = "FRST",
		Thundercall = "THUN",
		Galebreathe = "GALE",
		Shadowcast = "SDW",
		Ironsing = "IRON",
		Bloodrend = "BLD"
	}
	local t4612 = { "Agility", "Strength", "Fortitude", "Intelligence", "Willpower", "Charisma" }
	local t4613 = {
		ElementBlood = "Bloodrend",
		ElementFire = "Flamecharm",
		ElementIce = "Frostdraw",
		ElementLightning = "Thundercall",
		ElementWind = "Galebreathe",
		ElementShadow = "Shadowcast",
		ElementMetal = "Ironsing"
	}
	local t4614 = {
		WeaponHeavy = "Heavy Wep.",
		WeaponMedium = "Medium Wep.",
		WeaponLight = "Light Wep."
	}
	local t4615 = {
		Ether = "Erudition",
		Health = "Vitality",
		WeaponDamage = "Proficiency",
		MantraDamage = "Songchant"
	}

	local function f1308(p1200)
		return (p1200:gsub("%s*%[.-%]$", ""))
	end

	local t4616 = { ["Shadow Meteors"] = "Shadow Meteor" }

	local function f1309(p1201)
		local v4253 = t4616[p1201]
		if not v4253 then
			v4253 = p1201
		end
		return v4253
	end

	local t4617 = {
		["Tornado Kick"] = "HeavyKick:Wind",
		["Ice Forge"] = "Forge:Ice",
		["Fire Forge"] = "Forge:Fire",
		["Storm Blades"] = "Forge:Lightning",
		["Wind Forge"] = "Forge:Wind",
		["Iron Tether"] = "Forge:Metal",
		["Blood Orb"] = "Forge:Blood",
		["Flaming Scourge"] = "Whip:Fire",
		["Ice Cubes"] = "Push:Ice",
		["Bloodtide Ritual"] = "Judgement:Blood",
		["Relentless Flames"] = "RapidArms:Fire",
		Reinforce = "Reinforce:Fortitude",
		Iceberg = "Reinforce:Ice",
		["Iron Skin"] = "Reinforce:Metal",
		["Shade Devour"] = "Devour:Shadow",
		["Devouring Eye"] = "SilenceField:Shadow",
		["Warden's Blades"] = "Dice:Ice",
		Taunt = "Taunt:Charisma",
		Glare = "Glare:Willpower",
		Sing = "Sing:Charisma",
		["Strong Left"] = "StrongPunch:Strength",
		["Ash Slam"] = "StrongPunch:Fire",
		["Master's Flourish"] = "StrongPunch:WeaponMedium",
		["Pressure Blast"] = "StrongPunch:WeaponHeavy",
		["Eclipse Kick"] = "StrongPunch:Shadow",
		["Rocket Lance"] = "StrongPunch:Metal",
		Veinbreaker = "StrongPunch:Blood",
		["Adrenaline Surge"] = "Adrenaline:Agility",
		Dash = "Dash:Agility",
		["Metal Fakeout"] = "Dash:Metal",
		["Rapid Slashes"] = "Dash:WeaponLight",
		["Slice 'n' Dice"] = "Dash:WeaponMedium",
		Revenge = "Revenge:Agility",
		Punishment = "Revenge:WeaponHeavy",
		Twincleave = "Revenge:WeaponMedium",
		["Permafrost Prison"] = "Zone:Shadow",
		["Ether Barrage"] = "Barrage:Intelligence",
		["Metal Gatling"] = "Barrage:Metal",
		["Rapid Punches"] = "Barrage:Strength",
		Encircle = "Encircle:Shadow",
		["Shadow Vortex"] = "Attract:Shadow",
		["Emotion Wave"] = "Wave:Lightning",
		["Champion's Whirlthrow"] = "Toss:Wind",
		["Grand Javelin"] = "Toss:Lightning",
		["Needle Barrage"] = "Toss:Metal",
		["Flame Ballista"] = "Toss:Fire",
		["Ice Flock"] = "Toss:Ice",
		["Table Flip"] = "Toss:Strength",
		["Sanguine Dive"] = "Toss:Blood",
		["Thunder Kick"] = "Kick:Lightning",
		["Metal Kick"] = "Kick:Metal",
		["Flashfire Sweep"] = "Kick:Fire",
		["Twister Kicks"] = "Kick:Wind",
		Crucifixion = "Conjure:Blood",
		["Bolt Piercer"] = "SkyArrow:Lightning",
		["Metal Rain"] = "SkyArrow:Metal",
		["Flame Sentinel"] = "SkyArrow:Fire",
		["Ice Skate"] = "Skate:Ice",
		Gaze = "Gaze:Willpower",
		["Ice Fissure"] = "Fissure:Ice",
		["Ice Smash"] = "Smash:Ice",
		["Iron Slam"] = "Smash:Metal",
		["Shadow Meteor"] = "Palm:Shadow",
		["Gale Punch"] = "Palm:Wind",
		["Fire Palm"] = "Palm:Fire",
		["Lightning Impact"] = "Palm:Lightning",
		["Iron Quills"] = "Palm:Metal",
		["Flame Blind"] = "Blind:Fire",
		["Ice Spikes"] = "Pillar:Ice",
		["Metal Rampart"] = "Pillar:Metal",
		["Flame Leap"] = "Leap:Fire",
		["Strong Leap"] = "Leap:Strength",
		["Neural Pathway"] = "Leap:Intelligence",
		["Spark Swap"] = "Swap:Lightning",
		["Crimson Surge"] = "UpSmash:Blood",
		["Flashdraw Strike"] = "UpSmash:WeaponMedium",
		["Shade Step"] = "UpSmash:Shadow",
		Updraft = "UpSmash:Wind",
		["Ice Chain"] = "Restraint:Ice",
		["Shadow Chains"] = "Restraint:Shadow",
		Bloodcurdle = "Restraint:Blood",
		["Wind Carve"] = "Carve:Wind",
		["Electro Carve"] = "Carve:Lightning",
		["Ice Carve"] = "Carve:Ice",
		["Ice Daggers"] = "Dagger:Ice",
		["Shadow Seekers"] = "Dagger:Shadow",
		["Fleeting Sparks"] = "Dagger:Lightning",
		["Crimson Rain"] = "Dagger:Blood",
		["Vicious Descent"] = "DownAir:Blood",
		["Tempest Blitz"] = "DownAir:Lightning",
		Prediction = "Prediction:Intelligence",
		["Heavenly Wind"] = "HeavenlyStrike:Wind",
		["Gale Lunge"] = "Pierce:Wind",
		["Metal Ball"] = "Pierce:Metal",
		["Ice Lance"] = "Pierce:Ice",
		["Blood Stakes"] = "Pierce:Blood",
		["Lightning Stream"] = "Stream:Lightning",
		["Chain Pull"] = "Stream:Metal",
		["Lightning Clones"] = "Clones:Lightning",
		["Shadow Assault"] = "Strike:Shadow",
		["Flame Assault"] = "Strike:Fire",
		["Shoulder Bash"] = "Strike:Fortitude",
		["Prominence Draw"] = "Strike:WeaponMedium",
		["Lightning Assault"] = "Strike:Lightning",
		["Oxidizing Rush"] = "Strike:Metal",
		["Razor Blitz"] = "Strike:Blood",
		["Wind Passage"] = "Strike:Wind",
		["Burning Servants"] = "Squad:Fire",
		["Frozen Servants"] = "Squad:Ice",
		["Glacial Arc"] = "Arc:Ice",
		["Astral Wind"] = "Astral:Wind",
		["Ceaseless Slashes"] = "Astral:WeaponLight",
		["Rising Flame"] = "RisingSlash:Fire",
		["Rising Shadow"] = "RisingSlash:Shadow",
		["Rising Thunder"] = "RisingSlash:Lightning",
		["Rising Frost"] = "RisingSlash:Ice",
		["Rising Wind"] = "RisingSlash:Wind",
		["Exhaustion Strike"] = "Exhaustion:Willpower",
		["Flame Repulsion"] = "Repulsion:Fire",
		["Fire Gun"] = "Gun:Fire",
		["Wind Gun"] = "Gun:Wind",
		["Shadow Gun"] = "Gun:Shadow",
		["Firing Line"] = "Gun:Metal",
		["Lightning Cloak"] = "Cloak:Lightning",
		["Flame Grab"] = "Choke:Fire",
		["Clutching Shadow"] = "Choke:Shadow",
		["Jolt Grab"] = "Choke:Lightning",
		["Iron Hug"] = "Choke:Metal",
		["Soulflare Siphon"] = "Choke:Blood",
		["Frost Grab"] = "Choke:Ice",
		["Dread Whisper"] = "Choke:Charisma",
		["Metal Turret"] = "Turret:Metal",
		Galetrap = "Trap:Wind",
		Caltrops = "Trap:Metal",
		["Searing Snare"] = "Trap:Fire",
		["Ice Eruption"] = "Eruption:Ice",
		Tornado = "Eruption:Wind",
		["Shadow Eruption"] = "Eruption:Shadow",
		["Fire Eruption"] = "Eruption:Fire",
		["Lightning Strike"] = "Eruption:Lightning",
		["Metal Eruption"] = "Eruption:Metal",
		["Scarlet Cyclone"] = "Eruption:Blood",
		["Ice Beam"] = "Beam:Ice",
		["Lightning Beam"] = "Beam:Lightning",
		["Flare Volley"] = "Beam:Fire",
		["Scarlet Cannon"] = "Beam:Blood",
		["Air Force"] = "Blast:Wind",
		["Flame of Denial"] = "Clutch:Fire",
		["Vein Tendrils"] = "Clutch:Blood",
		["Summon Cauldron"] = "Cauldron:Intelligence",
		["Shade Bringer"] = "Bringer:Shadow",
		Onslaught = "Bringer:WeaponHeavy",
		["Fire Blade"] = "Blade:Fire",
		["Wind Blade"] = "Blade:Wind",
		["Dark Blade"] = "Blade:Shadow",
		["Ice Blade"] = "Blade:Ice",
		["Lightning Blade"] = "Blade:Lightning",
		["Metal Armament"] = "Blade:Metal",
		Bloodedge = "Blade:Blood",
		["Blood Wisp"] = "Wisp:Blood",
		["Flame Wisp"] = "Wisp:Fire",
		["Frost Wisp"] = "Wisp:Ice",
		["Thunder Wisp"] = "Wisp:Lightning",
		["Metal Wisp"] = "Wisp:Metal",
		["Shade Wisp"] = "Wisp:Shadow",
		["Gale Wisp"] = "Wisp:Wind",
		["Shadow Roar"] = "Roar:Shadow",
		["Graceful Flame"] = "Graceful:Fire",
		["Umbral Slash"] = "Slash:Shadow"
	}

	local function f1310(p1202)
		local attributes = p1202:attributes(t4602.drinfo)
		local _ = next
		local v4254 = t4612
		local v4255, v4256
		while true do
			local v4257
			v4255, v4257 = next(v4254, v4255)
			if v4255 == nil then
				break
			end
			v4256[v4257] = attributes.base[v4257]
		end
		local _ = next
		local v4258 = t4613
		local v4259 = nil
		while true do
			local v4260, v4261
			v4261, v4260 = next(v4258, v4259)
			if v4261 == nil then
				local _ = next
				local v4262 = t4614
				local v4263 = nil
				while true do
					local v4264
					v4263, v4264 = next(v4262, v4263)
					if v4263 == nil then
						break
					end
					v4256[v4263] = attributes.weapon[v4264]
				end
				p1202:ipre(t4602.drinfo)
			else
				v4256[v4261] = attributes.attunement[v4260]
				v4259 = v4261
			end
		end
	end

	local function f1311(p1203, p1204)
		local _ = next
		local v4265 = nil
		while true do
			local v4266
			v4265, v4266 = next(p1203, v4265)
			if v4265 == nil then
				break
			end
			local v4267 = t4611[v4265]
			if v4267 and v4266 ~= 0 then
				p1204[#p1204 + 1] = string.format("%s %s", v4266, v4267)
			end
		end
	end

	local function f1312(p1205, p1206)
		if p1206 < p1205 then
			return (Color3.fromRGB(128, 128, 128))
		end
		if p1205 == p1206 then
			return (Color3.fromRGB(127, 0, 2))
		end
		return (Color3.fromRGB(9, 136, 0))
	end

	local function f1313()
		local LocalPlayer40 = players52.LocalPlayer
		if not LocalPlayer40 then
			return
		end
		local v4268 = LocalPlayer40.PlayerGui
		if v4268 then
			v4268 = LocalPlayer40.PlayerGui:FindFirstChild("CurrencyGui")
		end
		if v4268 then
			v4268 = v4268:FindFirstChild("CurrencyFrame")
		end
		local crowns
		if v4268 then
			crowns = v4268:FindFirstChild("Crowns")
		else
			crowns = v4268
		end
		if not crowns then
			return
		end
		local v4269 = v4233.mark(t4603, "StackTextLabel", crowns:Clone())
		v4269.Name = "ChainStacks"
		v4269.Parent = v4268
		v4269.Visible = true
		local amount = v4269:FindFirstChild("Amount")
		if amount then
			local _ = tostring
			local chainStacks = v4241.chainStacks
			if not chainStacks then
				chainStacks = 0
			end
			amount.Text = tostring(chainStacks)
			amount.TextColor3 = Color3.new(255, 255, 255)
		end
		local icon = v4269:FindFirstChild("Icon")
		if icon then
			icon.Image = "rbxassetid://92751444684393"
			icon.ImageColor3 = Color3.new(255, 255, 255)
			icon.ImageRectOffset = Vector2.new(0, 0)
			icon.ImageRectSize = Vector2.new(0, 0)
		end
		v4269:SetAttribute("Tip_Title", "Chain Stacks")
		v4269:SetAttribute(
			"Tip_Desc",
			"This shows how many 'Chain of Perfection' stacks you currently have. This number is a prediction."
		)
	end

	local function f1314()
		local LocalPlayer41 = players52.LocalPlayer
		if not LocalPlayer41 then
			return
		end
		local v4270 = LocalPlayer41.PlayerGui
		if v4270 then
			v4270 = LocalPlayer41.PlayerGui:FindFirstChild("CurrencyGui")
		end
		if v4270 then
			v4270 = v4270:FindFirstChild("CurrencyFrame")
		end
		local crowns2
		if v4270 then
			crowns2 = v4270:FindFirstChild("Crowns")
		else
			crowns2 = v4270
		end
		if not crowns2 then
			return
		end
		local t4618 = LocalPlayer41.Character
		if t4618 then
			t4618 = LocalPlayer41.Character:FindFirstChild("Sanity")
		end
		if not t4618 then
			return
		end
		local v4271 = t4618.Value / t4618.MaxValue
		local v4272
		v4272 = t4618.Value <= 0
		if v4272 then
			v4272 = Color3.fromRGB(114, 114, 114)
		end
		if not v4272 then
			v4272 = v4271 <= 0.1
			if v4272 then
				v4272 = Color3.fromRGB(255, 0, 0)
			end
		end
		if not v4272 then
			v4272 = v4271 <= 0.4
			if v4272 then
				v4272 = Color3.fromRGB(255, 111, 0)
			end
		end
		if not v4272 then
			v4272 = v4271 <= 0.5
			if v4272 then
				v4272 = Color3.fromRGB(255, 216, 110)
			end
		end
		if not v4272 then
			v4272 = v4271 <= 0.7
			if v4272 then
				v4272 = Color3.fromRGB(255, 239, 94)
			end
		end
		if not v4272 then
			v4272 = Color3.fromRGB(0, 191, 255)
		end
		local v4273 = v4233.mark(t4603, "SanityTextLabel", crowns2:Clone())
		v4273.Name = "Sanity"
		v4273.Parent = v4270
		v4273.Visible = true
		local amount2 = v4273:FindFirstChild("Amount")
		local v4274
		if amount2 then
			v4274 = v4271 * 100 <= 1 and "%.2f" or "%i"
			amount2.Text = string.format(v4274, v4271 * 100) .. "%"
			amount2.TextColor3 = v4272
		end
		local icon2 = v4273:FindFirstChild("Icon")
		if icon2 then
			icon2.Image = "http://www.roblox.com/asset/?id=16865012250"
			icon2.ImageColor3 = v4272
			icon2.ImageRectOffset = Vector2.new(0, 0)
			icon2.ImageRectSize = Vector2.new(0, 0)
		end
		v4273:SetAttribute("Tip_Title", "Sanity")
		v4273:SetAttribute(
			"Tip_Desc",
			"The Flicker is a creeping affliction, awarded by the abyss for prolonged exposure to its horrors or a perverse talent for understanding its maddening secrets. This erosion of the mind holds a terrifying value in the afflicted's perception, granting a twisted understanding of the unseen, marking them as touched by powers beyond mortal comprehension."
		)
	end

	local function f1315(p1207)
		if p1207.Name == "CardFrame" then
			t4604[p1207] = true
		end
	end

	local function f1316(p1208)
		if t4604[p1208] then
			t4604[p1208] = nil
		end
	end

	local function f1317()
		local drinfo = t4602.drinfo
		local bdata = t4602.bdata
		if not (drinfo and bdata) then
			return
		end
		local traits = bdata.traits
		local t4619 = {
			Vitality = drinfo.TraitHealth,
			Erudition = drinfo.TraitEther,
			Proficiency = drinfo.TraitWeaponDamage,
			Songchant = drinfo.TraitMantraDamage
		}
		local _ = next
		local v4275 = t4604
		local v4276 = nil
		while true do
			local _
			v4276, _ = next(v4275, v4276)
			if v4276 == nil then
				break
			end
			local title2 = v4276:FindFirstChild("Title")
			local border = v4276:FindFirstChild("Border")
			if title2 and border then
				local v4277 = string.gsub(title2.Text, "^%s*(.-)%s*$", "%1")
				local v4278 = table.find(bdata.talents, v4277)
				if not v4278 then
					v4278 = table.find(bdata.mantras, v4277)
				end
				if v4278 then
					local possible = bdata.ddata:possible(v4277, bdata.pre)
					if possible then
						possible = not bdata.ddata:possible(v4277, bdata.post)
					end
					local t4620 = mark9
					local add = t4620.add
					possible = possible and Color3.new(255, 0, 255) or Color3.new(0, 255, 0)
					add(t4620, border, "ImageColor3", possible)
				else
					local v4279 = Color3.new(255, 0, 0)
					local _ = next
					local v4280 = nil
					while true do
						local v4281
						v4280, v4281 = next(t4619, v4280)
						if v4280 == nil then
							break
						end
						if title2.Text:match(v4280) and traits[v4280] ~= v4281 then
							v4279 = Color3.new(0, 255, 0)
							break
						end
					end
					mark9:add(border, "ImageColor3", v4279)
				end
			end
		end
	end

	local function f1318(p1209)
		local bdata2 = t4602.bdata
		if not (bdata2 and t4602.drinfo and bdata2:dshrine()) then
			return
		end
		local v4282 = p1209:FindFirstChild("Panels")
		if v4282 then
			v4282 = v4282:FindFirstChild("InfoFrame")
		end
		if v4282 then
			v4282 = v4282:FindFirstChild("Sheets")
		end
		if v4282 then
			v4282 = v4282:FindFirstChild("Power")
		end
		if v4282 then
			v4282 = v4282:FindFirstChild("Background")
		end
		if not v4282 then
			return
		end
		local ipre = bdata2:ipre(t4602.drinfo)
		local v4283
		v4283 = ipre == 0
		if v4283 then
			v4283 = Color3.fromRGB(97, 4, 113)
		end
		if not v4283 then
			v4283 = ipre == 1
			if v4283 then
				v4283 = Color3.fromRGB(37, 129, 236)
			end
		end
		if not v4283 then
			v4283 = Color3.fromRGB(245, 137, 5)
		end
		mark9:add(v4282, "BackgroundColor3", v4283)
	end

	local function f1319(p1210)
		if not (t4602.drinfo and t4602.bdata) then
			return
		end
		local v4284 = p1210:FindFirstChild("Panels")
		if v4284 then
			v4284 = v4284:FindFirstChild("AttributeFrame")
		end
		if v4284 then
			v4284 = v4284:FindFirstChild("Sheets")
		end
		if not v4284 then
			return
		end
		local drinfo2 = t4602.drinfo
		local v4285, t4621
		t4621, v4285 = f1310(t4602.bdata)
		local _ = next
		local v4286, v4287
		v4287, v4286 = v4284:GetDescendants()
		local v4288
		while true do
			local t4622
			v4286, t4622 = next(v4287, v4286)
			if v4286 == nil then
				break
			end
			if t4622:IsA("TextButton") then
				local v4289 = t4621[t4622.Name]
				if v4289 then
					local background = t4622:FindFirstChild("Background")
					local value71 = t4622:FindFirstChild("Value")
					local abbrev = t4622:FindFirstChild("Abbrev")
					if background and value71 and abbrev then
						local v4290 = tonumber(drinfo2["Stat" .. t4622.Name])
						if v4290 then
							v4288 = v4285 == 0
							if v4288 then
								v4288 = v4290 <= 0
							end
							v4288 = v4288 and v4290 or tonumber(value71.Text)
							if v4288 then
								mark9:add(background, "BackgroundColor3", f1312(v4288, v4289))
								mark9:add(abbrev, "Text", string.format("GET (%i)", v4289))
							end
						end
					end
				end
			end
		end
	end

	local function f1320(p1211)
		if not (t4602.drinfo and t4602.bdata) then
			return
		end
		local v4291 = p1211:FindFirstChild("Panels")
		if v4291 then
			v4291 = v4291:FindFirstChild("InfoFrame")
		end
		if v4291 then
			v4291 = v4291:FindFirstChild("Sheets")
		end
		if not v4291 then
			return
		end
		local traits2 = t4602.bdata.traits
		local t4623 = {}
		local _ = next
		local v4292 = t4615
		local v4293 = nil
		while true do
			local v4294
			v4293, v4294 = next(v4292, v4293)
			if v4293 == nil then
				break
			end
			t4623[v4293] = traits2[v4294]
		end
		local _ = next
		local v4295, v4296
		v4296, v4295 = v4291:GetDescendants()
		while true do
			local t4624
			v4295, t4624 = next(v4296, v4295)
			if v4295 == nil then
				break
			end
			if t4624:IsA("Frame") then
				local v4297 = t4623[t4624.Name]
				if v4297 then
					local background2 = t4624:FindFirstChild("Background")
					local value72 = t4624:FindFirstChild("Value")
					if background2 and value72 then
						local v4298 = tonumber(value72.Text)
						if v4298 then
							mark9:add(background2, "BackgroundColor3", f1312(v4298, v4297))
						end
					end
				end
			end
		end
	end

	local v4299, v4300, v4301, v4302

	local function f1321(p1212)
		local drinfo3 = t4602.drinfo
		local bdata3 = t4602.bdata
		if not (drinfo3 and bdata3) then
			return
		end
		local v4303 = p1212:FindFirstChild("TalentSheet")
		if v4303 then
			v4303 = v4303:FindFirstChild("Container")
		end
		if v4303 then
			v4303 = v4303:FindFirstChild("TalentScroll")
		end
		if not v4303 then
			return
		end
		if bdata3 == v4299 and v4303 == v4300 and not (v4301 and v4301.Parent ~= v4303) and
			not (v4302 and v4302.Parent ~= v4303) then
			return
		end
		task.wait()
		local v4304, v4305
		local _ = next
		local v4306, v4307
		v4307, v4306 = v4303:GetChildren()
		while true do
			local v4308
			v4306, v4308 = next(v4307, v4306)
			if v4306 == nil then
				break
			end
			if v4308:IsA("Frame") and v4308:FindFirstChild("Title") then
				if not v4305 then
					v4305 = v4308
				end
				-- FIX: iteration header dropped. The decompiler emitted
				-- "repeat v4304 = nil until v4304:IsA(...)", which indexes nil on the first pass.
				-- Original: find the first talent Frame with a Title inside this category.
				for _, v4304c in next, v4308:GetChildren() do
					if v4304c:IsA("Frame") and v4304c:FindFirstChild("Title") then
						v4304 = v4304c
						break
					end
				end
				if v4304 then
					break
				end
			end
		end
		if not (v4304 and v4305) then
			return
		end
		v4245:clean()
		t4605 = {}
		-- FIX: the decompiler dropped this entire tail. It emitted "table.clone(bdata3.talents)"
		-- with the result discarded, then a bare "while true do end" -- an unbounded empty loop
		-- that HARD-FROZE the client (a hang is not catchable by the xpcall in Signal:connect).
		-- Ported from the reference implementation of updateTalentSheet. Identifier mapping:
		--   f1308 = stripTags, f1309 = correctBuilderName, mark9 = build-assistance store,
		--   v4245 = build-assistance maid, t4605 = label map, v4233 = InstanceWrapper,
		--   v4303 = TalentScroll, v4304 = talent frame template, v4305 = category group template.
		-- Deviation from the reference: the Backpack lookup is FindFirstChild-guarded and inlined
		-- rather than using Table.find, which this module does not import.
		local ptTalents = table.clone(bdata3.talents)
		local ptNameToIdx = {}
		for ptIdx, ptTalent in next, ptTalents do
			ptNameToIdx[f1308(ptTalent)] = ptIdx
			ptNameToIdx[ptTalent] = ptIdx
		end
		-- Step 1: colour talents already owned, and drop them from the missing set.
		for _, ptInst in next, v4303:GetDescendants() do
			if ptInst:IsA("TextLabel") and ptInst.Name == "Title" then
				local ptIdx = ptNameToIdx[ptInst.Text]
				if ptIdx then
					mark9:add(ptInst, "TextColor3", Color3.fromRGB(9, 255, 0))
					local ptOwned = ptTalents[ptIdx]
					ptNameToIdx[f1308(ptOwned)] = nil
					ptNameToIdx[ptOwned] = nil
					ptTalents[ptIdx] = nil
				end
			end
		end
		-- Step 2: missing talents group.
		local ptTalentGroup = v4233.mark(v4245, "missingTalentGroup", v4305:Clone())
		for _, ptChild in next, ptTalentGroup:GetChildren() do
			if ptChild:IsA("Frame") then
				ptChild:Destroy()
			end
		end
		ptTalentGroup.Name = "LMissingTalents"
		ptTalentGroup.LayoutOrder = 9990
		local ptTalentTitle = ptTalentGroup:FindFirstChild("Title")
		if ptTalentTitle then
			ptTalentTitle.Text = "MISSING"
			ptTalentTitle.TextColor3 = Color3.fromRGB(255, 0, 2)
		end
		local ptHasTalents = false
		local ptTalentOrder = 1
		for _, ptTalent in next, ptTalents do
			local ptData = bdata3.ddata:get(ptTalent)
			if ptData then
				ptHasTalents = true
				local ptClean = f1308(ptTalent)
				local ptFrame = v4233.mark(v4245, ptTalent, v4304:Clone())
				local ptLocked = bdata3.ddata:possible(ptTalent, bdata3.pre) and
					not bdata3.ddata:possible(ptTalent, bdata3.post)
				ptFrame.Name = "M" .. ptClean
				ptFrame.LayoutOrder = ptTalentOrder
				ptTalentOrder = ptTalentOrder + 1
				local ptIcon = ptFrame:FindFirstChild("Icon")
				if ptIcon then
					ptIcon:Destroy()
				end
				local ptTitle = ptFrame:FindFirstChild("Title")
				if ptTitle then
					ptTitle.Name = "M" .. ptClean
					ptTitle.Text = ptClean
					ptTitle.TextColor3 = ptLocked and Color3.fromRGB(255, 4, 255) or
						Color3.fromRGB(255, 0, 2)
					ptTitle.TextTransparency = 0.4
				end
				ptFrame.Parent = ptTalentGroup
				t4605["M" .. ptClean] = ptData
			end
		end
		if ptHasTalents then
			ptTalentGroup.Parent = v4303
		end
		-- Step 3: missing mantras group.
		local ptMantraGroup = v4233.mark(v4245, "missingMantraGroup", v4305:Clone())
		for _, ptChild in next, ptMantraGroup:GetChildren() do
			if ptChild:IsA("Frame") then
				ptChild:Destroy()
			end
		end
		ptMantraGroup.Name = "XMissingMantras"
		ptMantraGroup.LayoutOrder = 9995
		local ptMantraTitle = ptMantraGroup:FindFirstChild("Title")
		if ptMantraTitle then
			ptMantraTitle.Text = "MISSING MANTRAS"
			ptMantraTitle.TextColor3 = Color3.fromRGB(255, 0, 2)
		end
		local ptHasMantras = false
		local ptMantraOrder = 1
		for _, ptMantra in next, bdata3.mantras do
			local ptData = bdata3.ddata:get(ptMantra)
			if ptData then
				local ptClean = f1309(f1308(ptMantra))
				local ptOwned = nil
				local ptLp = players52.LocalPlayer
				local ptBackpack = ptLp and ptLp:FindFirstChild("Backpack")
				if ptBackpack then
					for _, ptItem in next, ptBackpack:GetChildren() do
						local ptDisplay = ptItem:GetAttribute("DisplayName")
						if ptDisplay and (f1308(ptDisplay) == ptClean or ptDisplay == ptClean) then
							ptOwned = ptItem
							break
						end
					end
				end
				ptHasMantras = true
				local ptFrame = v4233.mark(v4245, ptMantra, v4304:Clone())
				local ptLocked = bdata3.ddata:possible(ptMantra, bdata3.pre) and
					not bdata3.ddata:possible(ptMantra, bdata3.post)
				ptFrame.Name = "Z" .. ptClean
				ptFrame.LayoutOrder = ptMantraOrder
				ptMantraOrder = ptMantraOrder + 1
				local ptIcon = ptFrame:FindFirstChild("Icon")
				if ptIcon then
					ptIcon:Destroy()
				end
				local ptTitle = ptFrame:FindFirstChild("Title")
				if ptTitle then
					ptTitle.Name = "Z" .. ptClean
					ptTitle.Text = ptClean
					ptTitle.TextColor3 = ptLocked and Color3.fromRGB(255, 4, 255) or
						Color3.fromRGB(255, 0, 2)
					ptTitle.TextTransparency = 0.4
					if ptOwned then
						ptTitle.TextColor3 = Color3.fromRGB(9, 255, 0)
					end
				end
				ptFrame.Parent = ptMantraGroup
				t4605["Z" .. ptClean] = ptData
			end
		end
		if ptHasMantras then
			ptMantraGroup.Parent = v4303
		end
		-- FIX: v4299-v4302 back the rebuild guard at the top of this function but were never
		-- assigned, so the guard could never trip and the sheet was rebuilt on every pass.
		v4299 = bdata3
		v4300 = v4303
		v4301 = ptTalentGroup
		v4302 = ptMantraGroup
	end

	local function f1322(p1213)
		if not (t4602.drinfo and t4602.bdata) then
			return
		end
		local v4309 = p1213:FindFirstChild("Panels")
		if v4309 then
			v4309 = v4309:FindFirstChild("AttributeFrame")
		end
		if v4309 then
			v4309 = v4309:FindFirstChild("Sheets")
		end
		if not v4309 then
			return
		end
		local drinfo4 = t4602.drinfo
		local v4310, t4625
		t4625, v4310 = f1310(t4602.bdata)
		local _ = next
		local v4311, v4312
		v4312, v4311 = v4309:GetDescendants()
		local v4313
		while true do
			local t4626
			v4311, t4626 = next(v4312, v4311)
			if v4311 == nil then
				break
			end
			if t4626:IsA("TextButton") then
				local v4314 = t4625[t4626.Name]
				if v4314 then
					local train = t4626:FindFirstChild("Train")
					if train and train.Visible then
						local value73 = t4626:FindFirstChild("Value")
						if value73 then
							local v4315 = tonumber(drinfo4["Stat" .. t4626.Name])
							if v4315 then
								v4313 = v4310 == 0
								if v4313 then
									v4313 = v4315 <= 0
								end
								v4313 = v4313 and v4315 or tonumber(value73.Text)
								if v4313 then
									mark9:add(train, "ImageColor3", f1312(v4313, v4314))
								end
							end
						end
					end
				end
			end
		end
	end

	local t4627 = {}

	local function f1323()
		local v4316 = os.clock()
		if v4316 - v4252 <= 0.05 then
			return
		end
		v4252 = v4316
		local v4317 = players52.LocalPlayer
		if v4317 then
			v4317 = v4317:FindFirstChild("PlayerGui")
		end
		local backpackGui
		if v4317 then
			backpackGui = v4317:FindFirstChild("BackpackGui")
		else
			backpackGui = v4317
		end
		if not backpackGui then
			return
		end
		local rightFrame = backpackGui:FindFirstChild("RightFrame")
		if not rightFrame then
			return
		end
		local talentSheet = rightFrame:FindFirstChild("TalentSheet")
		local v4318
		if talentSheet then
			v4318 = talentSheet:FindFirstChild("Container")
		else
			v4318 = talentSheet
		end
		if v4318 then
			v4318 = talentSheet.Container:FindFirstChild("TalentScroll")
		end
		if not v4318 then
			return
		end
		local talentDisplay = talentSheet:FindFirstChild("TalentDisplay")
		local cardFrame
		if talentDisplay then
			cardFrame = talentDisplay:FindFirstChild("CardFrame")
		else
			cardFrame = talentDisplay
		end
		if not cardFrame then
			return
		end
		local icon3 = cardFrame:FindFirstChild("Icon")
		local stats2 = cardFrame:FindFirstChild("Stats")
		local title3 = cardFrame:FindFirstChild("Title")
		local v4319 = cardFrame:FindFirstChild("Details")
		local desc
		if v4319 then
			desc = v4319:FindFirstChild("Desc")
		else
			desc = v4319
		end
		if v4319 then
			v4319 = v4319:FindFirstChild("Class")
		end
		if not (icon3 and stats2 and (v4319 and desc) and title3) then
			return
		end
		local t4628 = userInputService4:GetMouseLocation() - guiService:GetGuiInset()
		local GetGuiObjectsAtPosition = v4317:GetGuiObjectsAtPosition(t4628.X, t4628.Y)
		local v4320 = false
		local t4629 = nil
		local t4630 = {}
		local _ = next
		local v4321 = nil
		while true do
			local t4631
			v4321, t4631 = next(GetGuiObjectsAtPosition, v4321)
			if v4321 == nil then
				break
			end
			if not (v4320 or not t4631:IsDescendantOf(talentSheet)) then
				v4320 = true
			end
			if t4631:IsA("TextLabel") and t4605[t4631.Name] then
				t4630[t4631.Name] = t4631
			elseif t4631:IsA("Frame") then
				local title4 = t4631:FindFirstChild("Title")
				if title4 and title4:IsA("TextLabel") and t4605[title4.Name] then
					t4630[title4.Name] = title4
				end
			end
		end
		local _ = next
		local v4322 = t4627
		local v4323 = nil
		while true do
			local v4324
			v4323, v4324 = next(v4322, v4323)
			if v4323 == nil then
				break
			end
			if not t4630[v4323] then
				if v4324 and typeof(v4324) == "Instance" and v4324:IsA("TextLabel") then
					v4324.TextTransparency = 0.4
				end
				t4627[v4323] = nil
			end
		end
		local _ = next
		local v4325 = nil
		while true do
			local v4326
			v4325, v4326 = next(t4630, v4325)
			if v4325 == nil then
				break
			end
			local v4327 = t4605[v4325]
			if v4327 then
				v4326.TextTransparency = 0.1
				t4627[v4325] = v4326
				if not t4629 then
					t4629 = v4327
				end
			end
		end
		talentDisplay.Visible = v4320
		stats2.Text = ""
		if not t4629 then
			return
		end
		local desc2 = t4629.desc
		if not desc2 then
			desc2 = v194
		end
		desc.Text = desc2
		local name3 = t4629.name
		if not name3 then
			name3 = v194
		end
		title3.Text = name3
		local category = t4629.category
		if not category then
			category = "???"
		end
		v4319.Text = category
		icon3.ImageRectOffset = Vector2.new(0, 0)
		icon3.Image = "rbxassetid://94097748688985"
		local _ = string.lower
		local rarity = t4629.rarity
		if not rarity then
			rarity = v194
		end
		local v4328 = t4610[string.lower(rarity)]
		if v4328 then
			cardFrame.BackgroundColor3 = v4328
		end
		local reqs = t4629.reqs
		local t4632 = {}
		if reqs.power ~= "0" then
			t4632[#t4632 + 1] = string.format("PWR %s", reqs.power)
		end
		f1311(reqs.base, t4632)
		f1311(reqs.weapon, t4632)
		f1311(reqs.attunement, t4632)
		stats2.Text = table.concat(t4632, ", ")
	end

	local function f1324()
		local bdata4 = t4602.bdata
		if not bdata4 then
			return
		end
		local drinfo5 = t4602.drinfo
		if not drinfo5 then
			return
		end
		local requests12 = replicatedStorage19:FindFirstChild("Requests")
		if not requests12 then
			return
		end
		local cards = requests12:FindFirstChild("Cards")
		if not cards then
			return
		end
		local favourCard = cards:FindFirstChild("FavourCard")
		if not favourCard then
			return
		end
		local removeFavour = cards:FindFirstChild("RemoveFavour")
		if not removeFavour then
			return
		end
		local v4329 = 0
		local t4633 = {}
		local t4634 = {}
		local _ = next
		local talents = bdata4.talents
		local v4330 = nil
		while true do
			local v4331
			v4330, v4331 = next(talents, v4330)
			if v4330 == nil then
				break
			end
			local v4332 = f1309(f1308(v4331))
			v4329 = v4329 + 1
			t4633[v4329] = v4332
			t4634[v4332] = true
		end
		local _ = next
		local mantras = bdata4.mantras
		local v4333 = nil
		while true do
			local v4334
			v4333, v4334 = next(mantras, v4333)
			if v4333 == nil then
				break
			end
			local v4335 = f1309(f1308(v4334))
			local v4336 = t4617[v4335]
			if not v4336 then
				v4336 = v4335
			end
			v4329 = v4329 + 1
			t4633[v4329] = v4336
			t4634[v4336] = true
		end
		local CardsFavoured = drinfo5.CardsFavoured
		local CardsForetold = drinfo5.CardsForetold
		local v4337 = 0
		local t4635 = {}
		local _ = next
		local v4338 = nil
		while true do
			local v4339
			v4338, v4339 = next(t4633, v4338)
			if v4338 == nil then
				break
			end
			if not (CardsFavoured and CardsFavoured[v4339]) then
				v4337 = v4337 + 1
				t4635[v4337] = v4339
			end
		end
		local v4340 = 0
		local t4636 = {}
		if CardsFavoured then
			local _ = next
			local v4341 = nil
			while true do
				local _
				v4341, _ = next(CardsFavoured, v4341)
				if v4341 == nil then
					break
				end
				if not (t4634[v4341] or CardsForetold and CardsForetold[v4341]) then
					v4340 = v4340 + 1
					t4636[v4340] = v4341
				end
			end
		end
		t4608 = t4633
		v4248 = true
		v4249 = bdata4

		local function f1325()
			local _ = next
			local v4342 = t4635
			local v4343 = nil
			while true do
				local v4344
				v4343, v4344 = next(v4342, v4343)
				if v4343 == nil then
					break
				end
				pcall(favourCard.InvokeServer, favourCard, v4344)
				task.wait(0.1)
			end
			local _ = next
			local v4345 = t4636
			local v4346 = nil
			while true do
				local v4347
				v4346, v4347 = next(v4345, v4346)
				if v4346 == nil then
					break
				end
				pcall(removeFavour.InvokeServer, removeFavour, v4347)
				task.wait(0.1)
			end
			v4234.notify("Favoured %d cards, unfavoured %d non-build cards.", #t4635, #t4636)
		end

		TaskSpawner.spawn("Visuals_AutoFavourCards", f1325)
	end

	local function f1326()
		local t4637 = players52.LocalPlayer
		if t4637 then
			t4637 = t4637:FindFirstChild("PlayerGui")
		end
		if t4637 then
			t4637 = t4637:FindFirstChild("BackpackGui")
		end
		if not (t4637 and t4637.Enabled) then
			return
		end
		local rightFrame2 = t4637:FindFirstChild("RightFrame")
		if not (rightFrame2 and rightFrame2.Visible) then
			return
		end
		local journalFrame = rightFrame2:FindFirstChild("JournalFrame")
		if not (journalFrame and journalFrame.Visible) then
			return
		end
		f1317()
		f1319(journalFrame)
		f1320(journalFrame)
		f1318(journalFrame)
		f1321(rightFrame2)
		f1322(journalFrame)
		local bdata5 = v4230.expectToggleValue("AutoFavourCards")
		if bdata5 then
			bdata5 = t4602.bdata
		end
		if bdata5 and not (v4248 and t4602.bdata == v4249) then
			f1324()
		end
	end

	local function f1327()
		local drinfo6 = t4602.drinfo
		if not (drinfo6 and drinfo6.AvailableMantras) then
			return
		end
		local t4638 = {}
		local _ = next
		local AvailableMantras = drinfo6.AvailableMantras
		local v4348 = nil
		while true do
			local t4639
			v4348, t4639 = next(AvailableMantras, v4348)
			if v4348 == nil then
				break
			end
			if t4639.Name then
				t4638[t4639.Name] = t4639
			end
		end
		local _ = next
		local v4349 = t4604
		local t4640 = nil
		while true do
			local _
			t4640, _ = next(v4349, t4640)
			if t4640 == nil then
				break
			end
			local Parent10 = t4640.Parent
			if Parent10 then
				local Parent11 = Parent10.Parent
				if Parent11 and Parent11.Name == "ChoiceFrame" then
					local details = t4640:FindFirstChild("Details")
					if details then
						local class = details:FindFirstChild("Class")
						if class and class.Text == "Mystery" then
							local t4641 = t4638[Parent10.Name]
							if t4641 then
								local title5 = t4640:FindFirstChild("Title")
								if title5 and t4641.MantraName then
									v4251:add(title5, "Text", t4641.MantraName)
								end
								if t4641.Class then
									v4251:add(class, "Text", t4641.Class)
								end
								local desc3 = details:FindFirstChild("Desc")
								if desc3 and t4641.Desc then
									v4251:add(desc3, "Text", t4641.Desc)
								end
							end
						end
					end
				end
			end
		end
	end

	local function f1328()
		for _, value74 in ipairs(t4609) do
			pcall(value74)
		end
		t4609 = {}
		new9 = nil
	end

	local function f1329()
		local drinfo7 = t4602.drinfo
		if drinfo7 then
			local TalentChoice = drinfo7.TalentChoice
			if TalentChoice and TalentChoice.Selection then
				local _ = next
				local Selection = TalentChoice.Selection
				local v4350 = nil
				while true do
					local t4642
					v4350, t4642 = next(Selection, v4350)
					if v4350 == nil then
						break
					end
					if t4642.Type == "Roll2" and t4642.Selection then
						new9 = t4642.Selection
						break
					end
				end
			end
		end
		if new10 or not new9 then
			return
		end
		local v4351 = false
		local _ = next
		local v4352 = t4604
		local t4643 = nil
		while true do
			local _
			t4643, _ = next(v4352, t4643)
			if t4643 == nil then
				break
			end
			local Parent12 = t4643.Parent
			if Parent12 and Parent12.Name == "Roll 2" then
				local Parent13 = Parent12.Parent
				if Parent13 and Parent13.Name == "ChoiceFrame" then
					v4351 = true
					break
				end
			end
		end
		if not v4351 then
			return
		end
		new10 = true
		local v4353 = v4234.mnnotify("Available Roll 2 Talents:")
		if v4353 then
			table.insert(t4609, v4353)
		end
		local _ = next
		local v4354 = new9
		local v4355 = nil
		while true do
			local t4644
			v4355, t4644 = next(v4354, v4355)
			if v4355 == nil then
				break
			end
			local mnnotify = v4234.mnnotify
			local v4356 = t4644.Name
			if not v4356 then
				v4356 = "Unknown"
			end
			local v4357 = t4644.Class
			if not v4357 then
				v4357 = "Unknown"
			end
			local Desc = t4644.Desc
			if not Desc then
				Desc = ""
			end
			local v4358 = mnnotify("  %s (%s) - %s", v4356, v4357, Desc)
			if v4358 then
				table.insert(t4609, v4358)
			end
		end
	end

	local function f1330()
		if not players52.LocalPlayer then
			return
		end
		local _ = next
		local v4359 = t4607
		local v4360 = nil
		while true do
			local v4361
			v4360, v4361 = next(v4359, v4360)
			if v4360 == nil then
				break
			end
			local _ = next
			local v4362, v4363
			v4363, v4362 = v4361:data()
			while true do
				local t4645
				v4362, t4645 = next(v4363, v4362)
				if v4362 == nil then
					break
				end
				if t4645.__type == "PlayerESP" and t4645.entity and t4645.entity:IsA("Model") then
					mark8:add(
						t4645.entity,
						"ModelStreamingMode",
						Enum.ModelStreamingMode.Default
					)
				elseif t4645.__type == "ModelESP" and t4645.model then
					mark8:add(
						t4645.model,
						"ModelStreamingMode",
						Enum.ModelStreamingMode.Default
					)
				end
			end
		end
	end

	local function f1331()
		local LocalPlayer42 = players52.LocalPlayer
		if not (LocalPlayer42 and LocalPlayer42.PlayerGui) then
			return
		end
		local chatWindowConfiguration = textChatService3:FindFirstChild("ChatWindowConfiguration")
		if not chatWindowConfiguration then
			return
		end
		mark6:add(chatWindowConfiguration, "Enabled", true)

		function textChatService3.OnIncomingMessage(p1214)
			local TextSource = p1214.TextSource
			if not TextSource then
				return
			end
			local GetPlayerByUserId = players52:GetPlayerByUserId(TextSource.UserId)
			if not GetPlayerByUserId then
				return
			end
			if v4230.expectToggleValue("InfoSpoofing") then
				p1214.PrefixText = "[REDACTED]"
				return
			end
			p1214.PrefixText = string.gsub(
				p1214.PrefixText,
				GetPlayerByUserId.DisplayName,
				GetPlayerByUserId.Name
			)
			local _ = string.format
			local GetAttribute25 = GetPlayerByUserId:GetAttribute("CharacterName")
			if not GetAttribute25 then
				GetAttribute25 = "Unknown Character Name"
			end
			p1214.PrefixText = string.format("(%s) %s", GetAttribute25, GetPlayerByUserId.Name)
		end
	end

	local function f1332()
		local v4364 = players52.LocalPlayer
		if v4364 then
			v4364 = v4364:FindFirstChild("PlayerScripts")
		end
		if not v4364 then
			return
		end
		local seaClient = v4364:FindFirstChild("SeaClient")
		if not seaClient then
			return
		end
		if not (v4247 and v4247[1] == seaClient) then
			local t4646 = { seaClient }
			v4247 = t4646
			local _ = next
			local v4365, v4366
			v4366, v4365 = seaClient:GetDescendants()
			while true do
				local v4367
				v4365, v4367 = next(v4366, v4365)
				if v4365 == nil then
					break
				end
				if v4367:IsA("LocalScript") then
					v4247[#v4247 + 1] = v4367
				end
			end
		end
		local _ = next
		local v4368 = v4247
		local v4369 = nil
		while true do
			local v4370
			v4369, v4370 = next(v4368, v4369)
			if v4369 == nil then
				break
			end
			mark7:add(v4370, "Disabled", true)
		end
	end

	local function f1333()
		local v4371 = v4230.idOptionValue("JobBoard", "MaxDistance")
		if not v4371 then
			v4371 = 1000000000
		end
		local _ = next
		local v4372 = v4246
		local t4647 = nil
		while true do
			local _
			t4647, _ = next(v4372, t4647)
			if t4647 == nil then
				break
			end
			if t4647.Parent then
				local jobTrackerGui = t4647:FindFirstChild("JobTrackerGui")
				if jobTrackerGui then
					v4250:add(jobTrackerGui, "MaxDistance", v4371)
				end
			else
				v4246[t4647] = nil
			end
		end
	end

	local v4373 = (function(c0,c1,c2,c3,c4)
		return (function(h)
		local O = h[0]
		local S = h[2]
		local Z = h[1]
		local C = h[3]
		local s = h[4]
		local lastESPUpdate = 0
		local clock = os.clock
		return function()
			if O.expectToggleValue("ESPLimitUpdates") then
				local refreshRate = O.expectOptionValue("ESPRefreshRate") or 30
				local now = clock()
				if now - lastESPUpdate < 1 / refreshRate then
					return
				end
				lastESPUpdate = now
			end
			for h, h in next, S do
				h:update()
			end
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4})
	end)(0, 0.03333333333333333, t4607, v4230, 0)
	local v4374 = (function(c0,c1,c2,c3)
		return (function(h)
			local O = h[1]
			local S = h[0]
			local Z = h[2]
			local C = h[3]
			local clock = os.clock
			return function()
				local h = clock()
				local C = workspace.CurrentCamera
				if C then
					O = C.CFrame
				end
				Z = h
				for h, h in next, S do
					h:build()
				end
			end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3})
	end)(t4607, nil, 0, 0.03333333333333333)

	local function f1334(p1215, p1216)
		local clock = os.clock
		local function f1335(...)
			local v4375 = clock()
			p1216(...)
			local LarpantirX_Perf3 = shared.LarpantirX_Perf
			if LarpantirX_Perf3 then
				local v4376 = p1215
				local v4377 = LarpantirX_Perf3[p1215]
				if not v4377 then
					v4377 = 0
				end
				LarpantirX_Perf3[v4376] = v4377 + (clock() - v4375) * 1000
			end
			local LarpantirX_PerfCount3 = shared.LarpantirX_PerfCount
			if LarpantirX_PerfCount3 then
				local v4378 = p1215
				local v4379 = LarpantirX_PerfCount3[p1215]
				if not v4379 then
					v4379 = 0
				end
				LarpantirX_PerfCount3[v4378] = v4379 + 1
			end
		end

		return f1335
	end

	local v4380 = table.create(8)

	local function f1336()
		if v4230.idToggleValue("JobBoard", "Enable") then
			f1333()
		else
			v4250:restore()
		end
	end

	v4380[#v4380 + 1] = f1334("Visuals_Deferred_JobBoard", f1336)

	local function f1337()
		if v4230.expectToggleValue("ChainOfPerfectionTracker") then
			f1313()
		else
			t4603.StackTextLabel = nil
		end
	end

	v4380[#v4380 + 1] = f1334("Visuals_Deferred_ChainTracker", f1337)

	local function f1338()
		if v4230.expectToggleValue("SanityTracker") then
			f1314()
		else
			t4603.SanityTextLabel = nil
		end
	end

	v4380[#v4380 + 1] = f1334("Visuals_Deferred_SanityTracker", f1338)

	local function f1339(p1217)
		if p1217 then
			f1326()
		else
			mark9:restore()
			v4245:clean()
		end
	end

	v4380[#v4380 + 1] = f1334("Visuals_Deferred_BuildAssistance", f1339)

	local function f1340()
		if v4230.expectToggleValue("MysteryMantraRevealer") then
			f1327()
		else
			v4251:restore()
		end
	end

	v4380[#v4380 + 1] = f1334("Visuals_Deferred_MysteryReveal", f1340)

	local function f1341()
		if v4230.expectToggleValue("Roll2Revealer") then
			f1329()
		else
			f1328()
			new10 = false
		end
	end

	v4380[#v4380 + 1] = f1334("Visuals_Deferred_Roll2Reveal", f1341)

	local function f1342()
		if v4230.expectToggleValue("ForcePersistentESP") then
			mark8:restore()
		else
			f1330()
		end
	end

	v4380[#v4380 + 1] = f1334("Visuals_Deferred_NoPersistence", f1342)

	local function v4381()
		local t4648 = v4230.expectOptionValue("OptimizeGameOptions")
		local v4382 = v4230.expectToggleValue("OptimizeGame")
		if v4382 then
			v4382 = type(t4648) == "table"
		end
		if v4382 then
			v4382 = t4648["No Animated Sea"] == true
		end
		if v4382 then
			f1332()
		else
			v4247 = nil
			mark7:restore()
		end
	end

	v4380[#v4380 + 1] = f1334("Visuals_Deferred_NoAnimatedSea", v4381)
	v4381 = "Visuals_Deferred_FOVChat"

	local function f1343(...)
		if v4230.expectToggleValue("ModifyFieldOfView") then
			local GetAttribute26 = t4606
			if not GetAttribute26 then
				GetAttribute26 = players52.LocalPlayer:GetAttribute("FieldOfView")
			end
			t4606 = GetAttribute26
			players52.LocalPlayer:SetAttribute(
				"FieldOfView",
				v4230.expectOptionValue("FieldOfView")
			)
		elseif t4606 then
			players52.LocalPlayer:SetAttribute("FieldOfView", t4606)
			t4606 = nil
		end
		if v4230.expectToggleValue("ShowRobloxChat") then
			f1331()
		else
			mark6:restore()
		end
	end

	local function f1344(p1218, p1219)
		local v4383 = t4607[p1219.identifier]
		if not v4383 then
			v4383 = v4232.new(p1219.identifier)
		end
		v4383:insert(p1218, p1219)
		t4607[p1219.identifier] = v4383
	end

	local function f1345(p1220)
		if not p1220:IsA("Model") then
			return -- FIX: Live can contain non-model helpers; EntityESP's extents path requires a Model
		end
		if players52:GetPlayerFromCharacter(p1220) or players52:FindFirstChild(p1220.Name) then
			return
		end
		local f1346 = f1344
		local new11 = v4231.new
		local new12 = v4235.new
		local v4384 = p1220:GetAttribute("MOB_rich_name")
		if not v4384 then
			v4384 = p1220.Name
		end
		f1346(p1220, new11(new12("Mob", p1220, v4384))) -- FIX: arguments were dropped
	end

	local function f1347(p1221)
		if p1221.Name == "WindrunnerOrb" and p1221:IsA("BasePart") then
			return (f1344(p1221, v4238.new("WindrunnerOrb", p1221, "Windrunner Orb")))
		end
		f1344(p1221, v4236.new("NPC", p1221, p1221.Name))
	end

	local function f1348(p1222)
		local f1349 = f1344
		f1349(p1222, v4231.new(v4238.new("Ingredient", p1222, p1222.Name))) -- FIX: arguments were dropped
	end

	local function f1350(p1223)
		local Name11 = p1223.Name
		if Name11 == "MinistryCacheIndicator" then
			return (f1344(
				p1223,
				v4238.new("MinistryCacheIndicator", p1223, "Ministry Cache Indicator")
			))
		end
		if Name11 == "BigArtifact" and p1223:IsA("Model") then
			return (f1344(p1223, v4236.new("Artifact", p1223, "Artifact")))
		end
		if Name11 == "BellMeteor" then
			return (f1344(p1223, v4236.new("BellMeteor", p1223, "Bell Meteor")))
		end
		if Name11 == "ExplodeCrate" then
			return (f1344(p1223, v4238.new("ExplosiveBarrel", p1223, "Explosive Barrel")))
		end
		if Name11 == "BagDrop" then
			return (f1344(p1223, v4238.new("BagDrop", p1223, "Bag")))
		end
		if Name11 == "EventFeatherRef" then
			return (f1344(p1223, v4238.new("OwlFeathers", p1223, "Owl Feathers")))
		end
		if Name11 == "BoneSpear" then
			return (f1344(p1223, v4238.new("BoneSpear", p1223, "Bone Spear")))
		end

		local function f1351(...)
			if p1223.Name == "Chest" and p1223:GetAttribute("LootName") ~= nil then
				return (f1344(p1223, v4229.new("Chest", p1223, "Chest")))
			end
			if not (p1223:IsA("Model") or p1223:IsA("Part")) then
				return
			end
			if p1223:WaitForChild("LootUpdated", 0.1) then
				f1344(p1223, v4229.new("Chest", p1223, "Chest"))
			end
		end

		t4603:mark(TaskSpawner.spawn("Visuals_ChestCheck", f1351))
	end

	local function f1352(p1224)
		if not p1224:FindFirstChild("Cost") then
			return
		end
		if p1224:IsA("Model") then
			return (f1344(p1224, v4236.new("ShopESP", p1224, p1224.Name)))
		end
		f1344(p1224, v4238.new("ShopESP", p1224, p1224.Name))
	end

	local function f1353(p1225, p1226, p1227, p1228, p1229)
		local Descendant
		Descendant = p1229 and "Child" or p1229
		if not Descendant then
			Descendant = "Descendant"
		end
		local new13 = Signal.new
		local v4385
		if p1229 then
			v4385 = p1225.ChildAdded
		else
			v4385 = p1229
		end
		if not v4385 then
			v4385 = p1225.DescendantAdded
		end
		local v4386 = new13(v4385)
		local new14 = Signal.new
		local v4387
		if p1229 then
			v4387 = p1225.ChildRemoved
		else
			v4387 = p1229
		end
		if not v4387 then
			v4387 = p1225.DescendantRemoving
		end
		local v4388 = new14(v4387)
		t4603:add(v4386:connect(
			string.format("Visuals_%sOn%sAdded", p1226, Descendant),
			p1227
		))
		t4603:add(v4388:connect(
			string.format("Visuals_%sOn%sRemoved", p1226, Descendant),
			p1228
		))

		local function f1354()
			local _ = next
			local v4389 = p1229 and p1225:GetChildren() or p1225:GetDescendants()
			local v4390 = nil
			while true do
				local v4391
				v4390, v4391 = next(v4389, v4390)
				if v4390 == nil then
					break
				end
				p1227(v4391)
			end
		end

		v4240.run(string.format("Visuals_%sAddInitial", p1226), f1354)
	end

	v4381 = nil

	local function f1355(p1230)
		local _ = next
		local v4392 = t4607
		local v4393 = nil
		while true do
			local v4394
			v4393, v4394 = next(v4392, v4393)
			if v4393 == nil then
				break
			end
			local remove = v4394:remove(p1230)
			if remove then
				remove:detach()
			end
		end
	end

	local function f1356(p1231)
		if p1231.Name == "Altar" then
			f1344(p1231, v4228.new("BoneAltar", p1231, "Bone Altar"))
		end
	end

	v4381 = function(p1232)
		local Name12 = p1232.Name
		if Name12 == "Layer2Floor2" then
			return (f1353(p1232, "Layer2Floor2", v4381, f1355, true))
		end
		if Name12 == "TrueAvatarBossRoom" then
			return (f1353(p1232, "TrueAvatarBossRoom", f1356, f1355, false))
		end
		if Name12 == "BellKeys" then
			local _ = next
			local v4395, v4396
			v4396, v4395 = p1232:GetDescendants()
			while true do
				local t4649
				v4395, t4649 = next(v4396, v4395)
				if v4395 == nil then
					break
				end
				if t4649:IsA("BasePart") and t4649.Name == "BellKey" then
					return (f1344(t4649, v4238.new("BellKey", t4649, "Bell Key")))
				end
			end
			return
		end
		if Name12 == "JobBoard" then
			return (f1344(p1232, v4236.new("JobBoard", p1232, "Job Board")))
		end
		if Name12 == "BigArtifact" and p1232:IsA("Model") then
			return (f1344(p1232, v4236.new("Artifact", p1232, "Artifact")))
		end
		if Name12 == "WindrunnerOrb" and p1232:IsA("BasePart") then
			return (f1344(p1232, v4238.new("WindrunnerOrb", p1232, "Windrunner Orb")))
		end
		if Name12 == "DepthsWhirlpool" then
			return (f1344(p1232, v4236.new("Whirlpool", p1232, "Whirlpool")))
		end
		if Name12 == "Sack" then
			return (f1344(p1232, v4238.new("BagDrop", p1232, "Sack")))
		end
		if Name12 == "MinistryCacheIndicator" then
			return (f1344(
				p1232,
				v4238.new("MinistryCacheIndicator", p1232, "Ministry Cache Indicator")
			))
		end
		if Name12 == "GuildBanner" then
			return (f1344(p1232, v4236.new("GuildBanner", p1232, "Guild Banner")))
		end
		if Name12 == "Obelisk" then
			return (f1344(p1232, v4237.new("Obelisk", p1232, "Obelisk")))
		end
		if Name12 == "RareObelisk" then
			return (f1344(p1232, v4236.new("RareObelisk", p1232, "Rare Obelisk")))
		end
		if Name12 == "HealBrick" then
			return (f1344(p1232, v4238.new("HealBrick", p1232, "Heal Brick")))
		end
		if Name12 == "MantraObelisk" then
			return (f1344(p1232, v4236.new("MantraObelisk", p1232, "Mantra Obelisk")))
		end
		if Name12:match("GuildDoor") then
			local f1357 = f1344
			local new15 = v4238.new
			local GetAttribute27 = p1232:GetAttribute("GuildName")
			if not GetAttribute27 then
				GetAttribute27 = "Unidentified Guild Door"
			end
			return (f1357(p1232, new15("GuildDoor", p1232, GetAttribute27)))
		end
		if not Name12:match("ArmorBrick") then
			if Name12:match("Boundary") then
				return (f1344(p1232, v4238.new("VOIBoundaryESP", p1232, p1232.Name)))
			end
			if p1232:GetAttribute("Rarity") and p1232:IsA("MeshPart") then
				return (f1344(p1232, v4238.new("VOIWeaponESP", p1232, p1232.Name)))
			end

			local function f1358()
				if p1232:IsA("MeshPart") and p1232:WaitForChild("InteractPrompt", 0.1) and
					not Name12:match("Barrel") then
					f1344(p1232, v4238.new("BRWeapon", p1232, Name12))
				end
			end

			t4603:mark(TaskSpawner.spawn("Visuals_BRWeaponCheck", f1358))
			return
		end
		local t4650 = p1232:FindFirstChild("BillboardGui")
		if t4650 then
			t4650 = t4650:FindFirstChild("TextLabel")
		end
		local f1359 = f1344
		local new16 = v4238.new
		t4650 = t4650 and t4650.Text or "Unknown Armor Brick"
		return (f1359(p1232, new16("ArmorBrick", p1232, t4650)))
	end

	local function f1360(p1233)
		if p1233.Name == "Attachment" or p1233:IsA("Attachment") then
			v4246[p1233] = true
		end
	end

	local function f1361(p1234)
		local v4397, add2, add3
		if p1234 == players52.LocalPlayer then
			return
		end
		local v4398 = Signal.new(p1234.CharacterAdded)
		local v4399 = Signal.new(p1234.CharacterRemoving)
		local new17 = Signal.new
		v4397 = p1234.Destroying
		local v4400 = new17(v4397)
		v4397 = nil
		add2 = nil
		add3 = nil

		local function f1362(p1235)
			f1344(p1234, v4239.new("Player", p1234, p1235))
		end

		v4397 = t4603:add(v4398:connect("Visuals_OnCharacterAdded", f1362))

		local function f1363()
			f1355(p1234)
		end

		add2 = t4603:add(v4399:connect("Visuals_OnCharacterRemoving", f1363))

		local function f1364()
			t4603[v4397] = nil
			t4603[add2] = nil
			t4603[add3] = nil
		end

		add3 = t4603:add(v4400:connect("Visuals_OnPlayerDestroying", f1364))
		if p1234.Character then
			f1344(p1234, v4239.new("Player", p1234, p1234.Character))
		end
	end

	local v4401 = (function(c0,c1,c2,c3,c4,c5,c6,c7,c8)
		return (function(h)
		local O = h[8]
		local S = h[1]
		local Z = h[0]
		local C = h[4]
		local s = h[7]
		local V = h[5]
		local b = h[2]
		local Q = h[6]
		local d = h[3]
		return function()
			local h = os.clock()
			d()
			b()
			local Z = O.expectToggleValue("BuildAssistance")
			if Z then
				s()
			end
			local O = 2.5 / #S
			local s = os.clock()
			if s - Q < O then
				local O = (os.clock() - h) * 1000
				local V = shared.LarpantirX_Perf
				if not V then
					V = {}
					shared.LarpantirX_Perf = V
				end
				V.updateVisuals = O
				return
			end
			Q = s
			C = (C % #S) + 1
			S[C](Z)
			local O = (os.clock() - h) * 1000
			local h = shared.LarpantirX_Perf
			if not h then
				h = {}
				shared.LarpantirX_Perf = h
			end
			h.updateVisuals = O
		end
	end)({[0]=c0,[1]=c1,[2]=c2,[3]=c3,[4]=c4,[5]=c5,[6]=c6,[7]=c7,[8]=c8})
	end)(0, v4380, v4373, v4374, 0, 0, 0, f1323, v4230) -- FIX: ESP update/build is no longer frame-throttled

	function t4602.init(...)
		local live10 = workspace:WaitForChild("Live")
		local npCs = workspace:WaitForChild("NPCs")
		local ingredients = workspace:WaitForChild("Ingredients")
		local thrown13 = workspace:WaitForChild("Thrown")
		local terrain2 = workspace:WaitForChild("Terrain")
		local shops = workspace:WaitForChild("Shops")
		f1353(terrain2, "Terrain", f1360, f1355, true)
		f1353(workspace, "Workspace", v4381, f1355, true)
		f1353(thrown13, "Thrown", f1350, f1355, true)
		f1353(live10, "Live", f1345, f1355, true)
		f1353(npCs, "NPCs", f1347, f1355, true)
		f1353(ingredients, "Ingredients", f1348, f1355, true)
		f1353(players52, "Players", f1361, f1355, true)
		f1353(shops, "Shops", f1352, f1355, true)
		local _ = next
		local v4402, v4403
		v4403, v4402 = replicatedStorage19:WaitForChild("MarkerWorkspace"):GetDescendants()
		while true do
			local t4651
			v4402, t4651 = next(v4403, v4402)
			if v4402 == nil then
				break
			end
			if t4651.Name == "AreaMarker" then
				local f1365 = f1344
				local new18 = v4231.new
				local new19 = v4238.new
				local Name13 = t4651.Parent.Name
				if not Name13 then
					Name13 = "Unidentified Area Marker"
				end
				f1365(t4651, new18(new19("AreaMarker", t4651, Name13))) -- FIX: arguments were dropped
			end
		end
		local v4404 = t4603
		local playerGui15 = players52.LocalPlayer:WaitForChild("PlayerGui")

		local function f1366()
			playerGui15:WaitForChild("UIVanity", 10)
			t4603:add(v4243.subscribeAdded(f1315))
			t4603:add(v4243.subscribeRemoved(f1316))
			t4603:add(v4244:connect("Visuals_RenderStepped", v4401))
			v4243.replayAdded(f1315)
		end

		v4404:mark(TaskSpawner.spawn("Visuals_UIVanityWait", f1366))
		local f1367 = p1199
		local info2 = replicatedStorage19:WaitForChild("Info")
		local WaitForChild3 = info2.WaitForChild
		local v4405 = f1367(WaitForChild3(info2, "DataReplication"))

		local function f1368()
			return (v4405.GetData())
		end

		local v4406, v4407
		v4407, v4406 = pcall(f1368) -- FIX: WaitForChild3 slot reused; this is a pcall
		local FindFirstChildOfClass39
		if v4407 and type(v4406) == "table" then
			t4602.drinfo = v4406
		else
			v4234.warn("GetData() failed, reading stats directly from character...")
			local t4652 = players52.LocalPlayer
			if t4652 then
				t4652 = t4652.Character
			end
			if t4652 then
				FindFirstChildOfClass39 = t4652:FindFirstChildOfClass("Humanoid")
			else
				FindFirstChildOfClass39 = t4652
			end
			if FindFirstChildOfClass39 then
				local t4653 = {}
				local items26 = {
					"Agility",
					"Strength",
					"Fortitude",
					"Intelligence",
					"Willpower",
					"Charisma",
					"ElementBlood",
					"ElementFire",
					"ElementIce",
					"ElementLightning",
					"ElementWind",
					"ElementShadow",
					"ElementMetal",
					"WeaponHeavy",
					"WeaponMedium",
					"WeaponLight"
				}
				for _, value75 in ipairs(items26) do
					local v4408 = "Stat" .. value75
					local GetAttribute28 = FindFirstChildOfClass39:GetAttribute(v4408)
					if not GetAttribute28 then
						GetAttribute28 = t4652:GetAttribute(v4408)
					end
					if not GetAttribute28 then
						GetAttribute28 = 0
					end
					t4653[v4408] = GetAttribute28
				end
				local GetAttribute29 = FindFirstChildOfClass39:GetAttribute("TraitHealth")
				if not GetAttribute29 then
					GetAttribute29 = t4652:GetAttribute("TraitHealth")
				end
				if not GetAttribute29 then
					GetAttribute29 = 0
				end
				t4653.TraitHealth = GetAttribute29
				local GetAttribute30 = FindFirstChildOfClass39:GetAttribute("TraitEther")
				if not GetAttribute30 then
					GetAttribute30 = t4652:GetAttribute("TraitEther")
				end
				if not GetAttribute30 then
					GetAttribute30 = 0
				end
				t4653.TraitEther = GetAttribute30
				local GetAttribute31 = FindFirstChildOfClass39:GetAttribute("TraitWeaponDamage")
				if not GetAttribute31 then
					GetAttribute31 = t4652:GetAttribute("TraitWeaponDamage")
				end
				if not GetAttribute31 then
					GetAttribute31 = 0
				end
				t4653.TraitWeaponDamage = GetAttribute31
				local GetAttribute32 = FindFirstChildOfClass39:GetAttribute("TraitMantraDamage")
				if not GetAttribute32 then
					GetAttribute32 = t4652:GetAttribute("TraitMantraDamage")
				end
				if not GetAttribute32 then
					GetAttribute32 = 0
				end
				t4653.TraitMantraDamage = GetAttribute32
				t4602.drinfo = t4653
				v4234.warn("Successfully read stats from character attributes (fallback mode).")
			else
				t4602.drinfo = nil
				v4234.warn("Could not read character attributes - BuildAssistance disabled.")
			end
		end
		v4234.warn("Visuals initialized.")
	end

	function t4602.detach()
		local _ = next
		local v4409 = t4607
		local v4410 = nil
		while true do
			local v4411
			v4410, v4411 = next(v4409, v4410)
			if v4410 == nil then
				break
			end
			v4411:detach()
		end
		v4247 = nil
		v4248 = false
		v4249 = nil
		t4608 = {}
		t4603:clean()
		v4245:clean()
		v4234.warn("Visuals detached.")
	end

	-- FIX: results of every f1334(...) were discarded, leaving v4380 empty. With #v4380 == 0 the
	-- render callback computed 2.5/0 = inf and returned early on every single frame, so none of the
	-- deferred visual updates ever ran. v4381 is a reused register (sea fn -> this string -> nil ->
	-- workspace classifier); by this line it holds the classifier, so the literal name is restored.
	v4380[#v4380 + 1] = f1334("Visuals_Deferred_FOVChat", f1343)
	return t4602
