for _, func in pairs(getgc(true)) do
	if type(func) == "function" then
		local info = debug.getinfo(func)
		if info.name == "isInCombat" or (info.source and info.source:find("combatIndicator")) then
			hookfunction(func, function()
				return false
			end)
		end
	end
end
local pjyd
pjyd = hookmetamethod(game, "__namecall", function(self, ...)
	local args = { ... }
	local method = getnamecallmethod()
	if method == "InvokeServer" and args[2] == true then
		args[2] = false
		return pjyd(self, unpack(args))
	end
	return pjyd(self, ...)
end)
game:GetService("Players").LocalPlayer:SetAttribute("mobileDealer", true)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local mobileDealer = require(ReplicatedStorage.devv.shared.Indicies.mobileDealer)
for category, items in pairs(mobileDealer) do
	for _, item in ipairs(items) do
		item.stock = 999999
	end
end
table.insert(mobileDealer.Gun, { itemName = "Acid Gun", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Candy Bucket", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Golden Rose", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Black Rose", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Dollar Balloon", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Bat Balloon", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Bunny Balloon", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Clover Balloon", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Ghost Balloon", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Gold Clover Balloon", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Heart Balloon", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Skull Balloon", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Snowflake Balloon", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Admin AK-47", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Admin Nuke Launcher", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Admin RPG", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Void Gem", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Pulse Rifle", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Unusual Money Printer", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Money Printer", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "Trident", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "NextBot Grenade", stock = 9999 })
table.insert(mobileDealer.Gun, { itemName = "El Fuego", stock = 9999 })
if
	game:GetService("ReplicatedStorage")
		:FindFirstChild("devv")
		:FindFirstChild("remoteStorage")
		:FindFirstChild("makeExplosion")
then
	game:GetService("ReplicatedStorage")
		:FindFirstChild("devv")
		:FindFirstChild("remoteStorage")
		:FindFirstChild("makeExplosion")
		:Destroy()
	for _, v in pairs(game:GetService("Players").LocalPlayer.PlayerGui.Emotes.Frame.ScrollingFrame:GetDescendants()) do
		if v.Name == "Locked" then
			v.Visible = false
		end
	end
	game.TextChatService.ChatWindowConfiguration.Enabled = true
	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Workspace = game:GetService("Workspace")
	local TweenService = game:GetService("TweenService")
	local RunService = game:GetService("RunService")
	local Lighting = game:GetService("Lighting")
	local HttpService = game:GetService("HttpService")
	local TeleportService = game:GetService("TeleportService")
	local devv = require(ReplicatedStorage.devv)
	local Signal = devv.load("Signal")
	local v3item = devv.load("v3item")
	local GUID = require(ReplicatedStorage.devv.shared.Helpers.string.GUID)
	local LocalPlayer = Players.LocalPlayer
	local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
	local Humanoid = Character:WaitForChild("Humanoid")
	local settings = { color = Color3.fromRGB(252, 3, 90), antifog = true, fpsCap = 900 }
	if setfpscap then
		setfpscap(settings.fpsCap)
	end
	K = Tabs.gn:Tab({ Title = "主要功能", Icon = "house" })
	K:Section({ Title = "主要功能", Icon = "move" })
	K:Toggle({
		Title = "自动破坏车辆",
		Value = false,
		Callback = function(state)
			local destroyVehicles = state
			if destroyVehicles then
				task.spawn(function()
					while destroyVehicles do
						local equippedItem = v3item.inventory.getEquippedItem()
						local equippedName = equippedItem and equippedItem.name
						local friendIDs = {}
						for _, player in pairs(Players:GetPlayers()) do
							if player ~= LocalPlayer then
								local success, isFriend = pcall(function()
									return LocalPlayer:IsFriendsWith(player.UserId)
								end)
								if success and isFriend then
									table.insert(friendIDs, player.UserId)
								end
							end
						end
						for _, vehicle in pairs(Workspace.Game.Vehicles:GetChildren()) do
							if vehicle.PrimaryPart then
								local distance = (HumanoidRootPart.Position - vehicle.PrimaryPart.Position).magnitude
								local owner = vehicle:GetAttribute("owner")
								local isFriend = false
								for _, friendID in pairs(friendIDs) do
									if owner == friendID then
										isFriend = true
										break
									end
								end
								if
									equippedName == "Fists"
									and distance <= 50
									and owner ~= LocalPlayer.UserId
									and not isFriend
								then
									local vehicleGUID = vehicle.GUID.Value
									if vehicleGUID then
										require(game:GetService("ReplicatedStorage").devv).load("Signal").FireServer(
											"meleeAttackHit",
											"vehicle",
											{ meleeType = "meleemegapunch", guid = vehicleGUID }
										)
									end
								end
							end
						end
						task.wait(0.5)
					end
				end)
			end
		end,
	})
	K:Toggle({
		Title = "防雾",
		Value = true,
		Callback = function(state)
			settings.antifog = state
			if state then
				Lighting.Atmosphere.Density = 0
				Lighting.Atmosphere:GetPropertyChangedSignal("Density"):Connect(function()
					if Lighting.Atmosphere.Density > 0 then
						Lighting.Atmosphere.Density = 0
					end
				end)
			end
		end,
	})
	K:Section({ Title = "杀戮功能", Icon = "sword" })
	local Signal = require(game:GetService("ReplicatedStorage").devv).load("Signal")
	local Players = game:GetService("Players")
	local localPlayer = Players.LocalPlayer
	local b1 = require(game:GetService("ReplicatedStorage").devv).load("v3item").inventory.items
	local autokill = false
	local autostomp = false
	local grabplay = false
	local autoFists = false
	local function equipFists()
		for i, v in next, b1 do
			if v.name == "Fists" then
				Signal.FireServer("equip", v.guid)
				break
			end
		end
	end
	function killAura()
		local character = localPlayer.Character
		if not character then
			return
		end
		local humanoid = character:FindFirstChild("Humanoid")
		if not humanoid or humanoid.Health <= 0 then
			return
		end
		local rootPart = character:FindFirstChild("HumanoidRootPart")
		if not rootPart then
			return
		end
		local pos = rootPart.Position
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				local targetChar = player.Character
				local targetHum = targetChar:FindFirstChild("Humanoid")
				local targetHRP = targetChar:FindFirstChild("HumanoidRootPart")
				if targetHRP and targetHum and targetHum.Health > 0 then
					if (pos - targetHRP.Position).Magnitude <= 35 then
						Signal.FireServer("meleeAttackSwing", "meleemegapunch")
						Signal.FireServer(
							"meleeAttackHit",
							"player",
							{ meleeType = "meleemegapunch", hitPlayerId = player.UserId }
						)
					end
				end
			end
		end
	end
	function stompAura()
		local character = localPlayer.Character
		if not character then
			return
		end
		local humanoid = character:FindFirstChild("Humanoid")
		if not humanoid or humanoid.Health <= 0 then
			return
		end
		local rootPart = character:FindFirstChild("HumanoidRootPart")
		if not rootPart then
			return
		end
		local pos = rootPart.Position
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				local targetChar = player.Character
				local targetHumanoid = targetChar:FindFirstChild("Humanoid")
				if targetHumanoid and targetHumanoid.Health > 0 and targetHumanoid.Health < 20 then
					local targetHRP = targetChar:FindFirstChild("HumanoidRootPart")
					if targetHRP and (pos - targetHRP.Position).Magnitude <= 40 then
						Signal.FireServer("stompPlayer", player)
						Signal.FireServer("finish", player)
					end
				end
			end
		end
	end
	function grabAura()
		local character = localPlayer.Character
		if not character then
			return
		end
		local rootPart = character:FindFirstChild("HumanoidRootPart")
		if not rootPart then
			return
		end
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				local targetChar = player.Character
				local targetHRP = targetChar:FindFirstChild("HumanoidRootPart")
				local targetHumanoid = targetChar:FindFirstChild("Humanoid")
				if targetHRP and targetHumanoid and targetHumanoid.Health < 20 then
					local distance = (rootPart.Position - targetHRP.Position).Magnitude
					if distance <= 40 then
						Signal.FireServer("grabPlayer", player)
					end
				end
			end
		end
	end
	game:GetService("RunService").Heartbeat:Connect(function()
		if autokill then
			killAura()
		end
		if autostomp then
			stompAura()
		end
		if grabplay then
			grabAura()
		end
		if autoFists then
			equipFists()
		end
	end)
	K:Toggle({
		Title = "自动装备拳头",
		Value = false,
		Callback = function(state)
			autoFists = state
		end,
	})
	K:Toggle({
		Title = "杀戮光环",
		Value = false,
		Callback = function(state)
			autokill = state
		end,
	})
	K:Toggle({
		Title = "踩踏光环",
		Value = false,
		Callback = function(state)
			autostomp = state
		end,
	})
	K:Toggle({
		Title = "抓取光环",
		Value = false,
		Callback = function(state)
			grabplay = state
		end,
	})
	K:Section({ Title = "防护功能", Icon = "shield" })
	local amMap = {
		["轻甲"] = "Light Vest",
		["重甲"] = "Heavy Vest",
		["军用甲"] = "Military Vest",
		["排爆甲"] = "EOD Vest",
	}
	local selectedArmor = "Light Vest"
	local AutoArmor = false
	local dvv = require(game:GetService("ReplicatedStorage").devv)
	local sig = dvv.load("Signal")
	local inv = dvv.load("v3item").inventory.items
	K:Dropdown({
		Title = "选择护甲类型",
		Values = { "轻甲", "重甲", "军用甲", "排爆甲" },
		Value = "轻甲",
		Callback = function(opt)
			selectedArmor = amMap[opt] or "Light Vest"
		end,
	})
	K:Toggle({
		Title = "自动穿甲",
		Default = false,
		Callback = function(Value)
			AutoArmor = Value
			if not Value then
				return
			end
			task.spawn(function()
				local lp = game:GetService("Players").LocalPlayer
				while AutoArmor do
					pcall(function()
						local c = lp.Character
						local hm = c and c:FindFirstChildOfClass("Humanoid")
						if not hm or hm.Health <= 35 then
							return
						end
						local ar = lp:GetAttribute("armor")
						if ar and ar > 0 then
							return
						end
						local gd
						for _, v in next, inv do
							if v.name == selectedArmor then
								gd = v.guid
								break
							end
						end
						if gd then
							sig.FireServer("equip", gd)
							sig.FireServer("useConsumable", gd)
							sig.FireServer("removeItem", gd)
						else
							sig.InvokeServer("attemptPurchase", selectedArmor)
						end
					end)
					task.wait(0.15)
				end
			end)
		end,
	})
	healOptions = { "Bandage", "Cookie" }
	selectedHealItem = "Bandage"
	healThread = nil
	K:Dropdown({
		Title = "选择治疗物品",
		Values = { "绷带", "饼干" },
		Value = "绷带",
		Callback = function(option)
			if option == "绷带" then
				selectedHealItem = "Bandage"
			elseif option == "饼干" then
				selectedHealItem = "Cookie"
			end
		end,
	})
	K:Toggle({
		Title = "自动回血",
		Default = false,
		Callback = function(Value)
			if healThread then
				task.cancel(healThread)
				healThread = nil
			end
			if Value then
				healThread = task.spawn(function()
					while true do
						task.wait()
						Signal.InvokeServer("attemptPurchase", selectedHealItem)
						for _, v in next, item.inventory.items do
							if v.name == selectedHealItem then
								local healItemGuid = v.guid
								local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
								local Humanoid = Character:WaitForChild("Humanoid")
								if Humanoid.Health >= 38 and Humanoid.Health < Humanoid.MaxHealth then
									Signal.FireServer("equip", healItemGuid)
									Signal.FireServer("useConsumable", healItemGuid)
									Signal.FireServer("removeItem", healItemGuid)
								end
								break
							end
						end
					end
				end)
			end
		end,
	})
	maskOptions = { "Surgeon Mask", "Hockey Mask", "Blue Bandana", "Black Bandana", "Red Bandana" }
	selectedMask = "Surgeon Mask"
	autoMaskEnabled = false
	K:Dropdown({
		Title = "选择口罩类型",
		Values = { "口罩", "小丑面具", "蓝色头巾", "黑色头巾", "红色头巾" },
		Value = "口罩",
		Callback = function(option)
			if option == "口罩" then
				selectedMask = "Surgeon Mask"
			elseif option == "小丑面具" then
				selectedMask = "Hockey Mask"
			elseif option == "蓝色头巾" then
				selectedMask = "Blue Bandana"
			elseif option == "黑色头巾" then
				selectedMask = "Black Bandana"
			elseif option == "红色头巾" then
				selectedMask = "Red Bandana"
			end
		end,
	})
	K:Toggle({
		Title = "自动口罩",
		Default = false,
		Callback = function(Value)
			autoMaskEnabled = Value
			if not Value then
				return
			end
			task.spawn(function()
				local Players = game:GetService("Players")
				local LocalPlayer = Players.LocalPlayer
				local Signal = require(game:GetService("ReplicatedStorage").devv).load("Signal")
				local item = require(game:GetService("ReplicatedStorage").devv).load("v3item")
				local function purchaseAndEquipMask()
					if not autoMaskEnabled then
						return
					end
					local hasMask = false
					for _, v in pairs(item.inventory.items) do
						if v.name == selectedMask then
							hasMask = true
							break
						end
					end
					if not hasMask then
						Signal.InvokeServer("attemptPurchase", selectedMask)
						task.wait()
					end
					for _, v in pairs(item.inventory.items) do
						if v.name == selectedMask then
							Signal.FireServer("equip", v.guid)
							Signal.FireServer("wearMask", v.guid)
							break
						end
					end
				end
				purchaseAndEquipMask()
				local conn
				conn = LocalPlayer.CharacterAdded:Connect(function(char)
					char:WaitForChild("HumanoidRootPart")
					task.wait()
					purchaseAndEquipMask()
				end)
				while autoMaskEnabled do
					task.wait()
				end
				if conn then
					conn:Disconnect()
				end
			end)
		end,
	})
	K:Toggle({
		Title = "防虚空",
		Default = false,
		Callback = function(Value)
			task.spawn(function()
				while Value and task.wait(0.1) do
					local character = game:GetService("Players").LocalPlayer.Character
					if character and character:FindFirstChild("HumanoidRootPart") then
						local humanoidRootPart = character.HumanoidRootPart
						local position = humanoidRootPart.Position
						if position.Y < -200 then
							humanoidRootPart.CFrame =
								CFrame.new(1339.9090576171875, 6.044891357421875, -660.3264770507812)
						end
					end
				end
			end)
		end,
	})
	K:Toggle({
		Title = "防僵直",
		Default = false,
		Callback = function(Value)
			task.spawn(function()
				while Value and task.wait(0.1) do
					local character = game:GetService("Players").LocalPlayer.Character
					if character and character:FindFirstChild("Humanoid") then
						local humanoid = character.Humanoid
						if humanoid:GetState() == Enum.HumanoidStateType.Frozen then
							humanoid:ChangeState(Enum.HumanoidStateType.Running)
						end
					end
				end
			end)
		end,
	})
	local melee = require(game:GetService("ReplicatedStorage").devv).load("ClientReplicator")
	local lp = game:GetService("Players").LocalPlayer
	local AutoKnockReset = false
	K:Toggle({
		Title = "防倒地",
		Default = false,
		Callback = function(Value)
			AutoKnockReset = Value
			if Value then
				task.spawn(function()
					while AutoKnockReset do
						if lp.Character and lp.Character:FindFirstChild("Humanoid") then
							melee.Set(lp, "knocked", false)
							melee.Replicate("knocked")
						end
						wait()
					end
				end)
			end
		end,
	})
	K:Toggle({
		Title = "防坐下",
		Default = false,
		Callback = function(Value)
			task.spawn(function()
				while Value and task.wait(0.1) do
					local character = game:GetService("Players").LocalPlayer.Character
					if character and character:FindFirstChild("Humanoid") then
						local humanoid = character.Humanoid
						if humanoid:GetState() == Enum.HumanoidStateType.Seated then
							humanoid.Sit = false
							humanoid:ChangeState(Enum.HumanoidStateType.Running)
						end
					end
				end
			end)
		end,
	})
	K:Toggle({
		Title = "防抓取",
		Value = false,
		Callback = function(state)
			local antiGrab = state
			if antiGrab then
				task.spawn(function()
					local ClientReplicator = devv.load("ClientReplicator")
					while antiGrab do
						if ClientReplicator.Get(LocalPlayer, "carried") == true then
							ClientReplicator.Set(LocalPlayer, "carried", false)
						end
						task.wait(0.1)
					end
				end)
			end
		end,
	})
	K:Toggle({
		Title = "静默格挡",
		Value = false,
		Callback = function(state)
			local silentBlock = state
			if silentBlock then
				task.spawn(function()
					local ClientReplicator = devv.load("ClientReplicator")
					while silentBlock do
						if ClientReplicator.Get(LocalPlayer, "blocking") == false then
							ClientReplicator.Set(LocalPlayer, "blocking", true)
							ClientReplicator.Replicate("blocking")
						end
						task.wait(0.1)
					end
				end)
			end
		end,
	})
	local Main = Tabs.gn:Tab({ Title = "次要功能", Icon = "move" })
	Main:Section({ Title = "绕过飞行", Icon = "move" })
	local FlyingEnabled = false
	local SpinningEnabled = false
	local FlightSpeed = 50
	local SpinSpeed = 5
	local CurrentAO, CurrentLV, CurrentMoverAttachment
	local FlightConnection
	local Control = { F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 }
	local LastControl = { F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 }
	function getControlModule()
		local LocalPlayer = game:GetService("Players").LocalPlayer
		local PlayerModule = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")
		return require(PlayerModule:WaitForChild("ControlModule"))
	end
	local function setupBodyMovers(character)
		local hrp = character:WaitForChild("HumanoidRootPart")
		local humanoid = character:WaitForChild("Humanoid")
		local moverParent = workspace:FindFirstChildOfClass("Terrain") or workspace
		local moverAttachment = Instance.new("Attachment", hrp)
		moverAttachment.Name = "FlightAttachment"
		local alignOrientation = Instance.new("AlignOrientation")
		alignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
		alignOrientation.RigidityEnabled = true
		alignOrientation.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
		alignOrientation.CFrame = hrp.CFrame
		alignOrientation.Attachment0 = moverAttachment
		alignOrientation.Parent = moverParent
		local linearVelocity = Instance.new("LinearVelocity")
		linearVelocity.VectorVelocity = Vector3.new(0, 0, 0)
		linearVelocity.MaxForce = 9e9
		linearVelocity.Attachment0 = moverAttachment
		linearVelocity.Parent = moverParent
		return alignOrientation, linearVelocity, humanoid, moverAttachment
	end
	function getFlightVector(controlModule)
		local moveVector = controlModule:GetMoveVector()
		local camera = workspace.CurrentCamera
		Control.F = -moveVector.Z
		Control.B = moveVector.Z
		Control.L = -moveVector.X
		Control.R = moveVector.X
		Control.Q = moveVector.Y
		Control.E = -moveVector.Y
		local UserInputService = game:GetService("UserInputService")
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then
			Control.F = 1
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then
			Control.B = 1
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then
			Control.L = 1
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then
			Control.R = 1
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
			Control.Q = 1
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			Control.E = 1
		end
		local flightVector = (
			camera.CFrame.LookVector * (Control.F - Control.B)
			+ camera.CFrame.RightVector * (Control.R - Control.L)
			+ Vector3.new(0, 1, 0) * (Control.Q - Control.E)
		)
		return flightVector.Magnitude > 0 and flightVector.Unit or flightVector
	end
	function startFlying()
		if FlyingEnabled then
			return
		end
		local LocalPlayer = game:GetService("Players").LocalPlayer
		local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
		if not character then
			WindUI:Notify({ Title = "大司马脚本：", Content = "无法获取角色", Duration = 2, Icon = "x" })
			return
		end
		FlyingEnabled = true
		SpinningEnabled = false
		if CurrentAO then
			CurrentAO:Destroy()
		end
		if CurrentLV then
			CurrentLV:Destroy()
		end
		if CurrentMoverAttachment then
			CurrentMoverAttachment:Destroy()
		end
		CurrentAO, CurrentLV, humanoid, CurrentMoverAttachment = setupBodyMovers(character)
		WindUI:Notify({ Title = "大司马脚本：", Content = "速度: " .. FlightSpeed, Duration = 2, Icon = "check" })
		local controlModule = getControlModule()
		FlightConnection = game:GetService("RunService").Heartbeat:Connect(function()
			if not FlyingEnabled or not CurrentLV or not CurrentAO then
				if FlightConnection then
					FlightConnection:Disconnect()
					FlightConnection = nil
				end
				return
			end
			local flightVector = getFlightVector(controlModule)
			if flightVector.Magnitude > 0 then
				CurrentLV.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
				CurrentLV.VectorVelocity = flightVector * FlightSpeed
			else
				CurrentLV.VectorVelocity = Vector3.new(0, 0, 0)
			end
			if SpinningEnabled then
				local targetPart = character.Humanoid.SeatPart or character.HumanoidRootPart
				local spinCFrame = targetPart.CFrame * CFrame.Angles(0, math.rad(SpinSpeed), 0)
				CurrentAO.CFrame = spinCFrame
			else
				CurrentAO.CFrame = workspace.CurrentCamera.CFrame
			end
			if character.HumanoidRootPart then
				character.Humanoid.PlatformStand = true
			end
		end)
		character.AncestryChanged:Connect(function(_, parent)
			if not parent and FlyingEnabled then
				stopFlying()
			end
		end)
	end
	local function stopFlying()
		if not FlyingEnabled then
			return
		end
		FlyingEnabled = false
		SpinningEnabled = false
		Control = { F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 }
		LastControl = { F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 }
		if FlightConnection then
			FlightConnection:Disconnect()
			FlightConnection = nil
		end
		local LocalPlayer = game:GetService("Players").LocalPlayer
		local character = LocalPlayer.Character
		if character and character:FindFirstChild("Humanoid") then
			character.Humanoid.PlatformStand = false
		end
		if CurrentAO then
			CurrentAO:Destroy()
			CurrentAO = nil
		end
		if CurrentLV then
			CurrentLV:Destroy()
			CurrentLV = nil
		end
		if CurrentMoverAttachment then
			CurrentMoverAttachment:Destroy()
			CurrentMoverAttachment = nil
		end
		WindUI:Notify({ Title = "大司马脚本：", Content = "已关闭飞行", Duration = 2, Icon = "x" })
	end
	local function toggleSpinning()
		if not FlyingEnabled then
			WindUI:Notify({
				Title = "大司马脚本：",
				Content = "请先开启飞行功能",
				Duration = 2,
				Icon = "info",
			})
			return
		end
		SpinningEnabled = not SpinningEnabled
		if SpinningEnabled then
			WindUI:Notify({
				Title = "大司马脚本：",
				Content = "旋转速度: " .. SpinSpeed,
				Duration = 2,
				Icon = "refresh-cw",
			})
		else
			WindUI:Notify({ Title = "大司马脚本：", Content = "已关闭旋转功能", Duration = 2, Icon = "x" })
		end
	end
	Main:Toggle({
		Title = "开启飞行",
		Default = FlyingEnabled,
		Callback = function(v)
			if v then
				startFlying()
			else
				stopFlying()
			end
		end,
	})
	Main:Toggle({
		Title = "开启旋转",
		Default = SpinningEnabled,
		Callback = function(v)
			if v then
				SpinningEnabled = true
			else
				SpinningEnabled = false
			end
		end,
	})
	Main:Slider({
		Title = "设置飞行速度",
		Value = { Min = 1, Max = 200, Default = 50 },
		Callback = function(value)
			FlightSpeed = value
			if FlyingEnabled then
				WindUI:Notify({
					Title = "速度已更新",
					Content = "飞行速度: " .. value,
					Duration = 1,
					Icon = "zap",
				})
			end
		end,
	})
	Main:Slider({
		Title = "设置旋转速度",
		Value = { Min = 1, Max = 50, Default = 5 },
		Callback = function(value)
			SpinSpeed = value
			if SpinningEnabled then
				WindUI:Notify({
					Title = "旋转速度已更新",
					Content = "旋转速度: " .. value,
					Duration = 1,
					Icon = "refresh-cw",
				})
			end
		end,
	})
	local Players = game:GetService("Players")
	local LocalPlayer = Players.LocalPlayer
	LocalPlayer.CharacterAdded:Connect(function()
		if FlyingEnabled then
			task.wait(0.5)
			stopFlying()
			task.wait(0.1)
			startFlying()
		end
	end)
	game:GetService("CoreGui").ChildRemoved:Connect(function(child)
		if child.Name == "CloudHub" and FlyingEnabled then
			stopFlying()
		end
	end)
	Main:Divider()
	Main:Toggle({
		Title = "防雾",
		Value = settings.antifog,
		Callback = function(state)
			settings.antifog = state
			if state then
				Lighting.Atmosphere.Density = 0
				Lighting.Atmosphere:GetPropertyChangedSignal("Density"):Connect(function()
					if Lighting.Atmosphere.Density > 0 then
						Lighting.Atmosphere.Density = 0
					end
				end)
			end
		end,
	})
	Main:Toggle({
		Title = "隐身",
		Default = false,
		Callback = function(Value)
			if invisThread then
				task.cancel(invisThread)
				invisThread = nil
			end
			if Value then
				invisThread = task.spawn(function()
					local Player = game:GetService("Players").LocalPlayer
					RealCharacter = Player.Character or Player.CharacterAdded:Wait()
					RealCharacter.Archivable = true
					FakeCharacter = RealCharacter:Clone()
					Part = Instance.new("Part")
					Part.Anchored = true
					Part.Size = Vector3.new(200, 1, 200)
					Part.CFrame = CFrame.new(0, -500, 0)
					Part.CanCollide = true
					Part.Parent = workspace
					FakeCharacter.Parent = workspace
					FakeCharacter.HumanoidRootPart.CFrame = Part.CFrame * CFrame.new(0, 5, 0)
					for _, v in pairs(RealCharacter:GetChildren()) do
						if v:IsA("LocalScript") then
							local clone = v:Clone()
							clone.Disabled = true
							clone.Parent = FakeCharacter
						end
					end
					for _, v in pairs(FakeCharacter:GetDescendants()) do
						if v:IsA("BasePart") then
							v.Transparency = 0.7
						end
					end
					local function EnableInvisibility()
						StoredCF = RealCharacter.HumanoidRootPart.CFrame
						RealCharacter.HumanoidRootPart.CFrame = FakeCharacter.HumanoidRootPart.CFrame
						FakeCharacter.HumanoidRootPart.CFrame = StoredCF
						RealCharacter.Humanoid:UnequipTools()
						Player.Character = FakeCharacter
						workspace.CurrentCamera.CameraSubject = FakeCharacter.Humanoid
						RealCharacter.HumanoidRootPart.Anchored = true
						for _, v in pairs(FakeCharacter:GetChildren()) do
							if v:IsA("LocalScript") then
								v.Disabled = false
							end
						end
					end
					RealCharacter.Humanoid.Died:Connect(function()
						if Part then
							Part:Destroy()
						end
						if FakeCharacter then
							FakeCharacter:Destroy()
						end
						Player.Character = RealCharacter
					end)
					EnableInvisibility()
					game:GetService("RunService").RenderStepped:Connect(function()
						if RealCharacter and RealCharacter:FindFirstChild("HumanoidRootPart") and Part then
							RealCharacter.HumanoidRootPart.CFrame = Part.CFrame * CFrame.new(0, 5, 0)
						end
					end)
				end)
			else
				if Part then
					Part:Destroy()
					Part = nil
				end
				if FakeCharacter then
					FakeCharacter:Destroy()
					FakeCharacter = nil
				end
				if RealCharacter then
					RealCharacter.HumanoidRootPart.Anchored = false
					RealCharacter.HumanoidRootPart.CFrame = StoredCF
					game:GetService("Players").LocalPlayer.Character = RealCharacter
					workspace.CurrentCamera.CameraSubject = RealCharacter.Humanoid
				end
			end
		end,
	})
	Main:Divider()
	adminNames = adminNames
		or {
			"LightKorzo",
			"Kehcdc1",
			"kumamlkan1",
			"Realsigmadeeepseek",
			"Ping4HelP",
			"RedRubyyy611",
			"Recall612",
			"Davydevv",
		}
	adminCheckConn = adminCheckConn or nil
	checkPlayers = checkPlayers
		or function()
			local Players = game:GetService("Players")
			local localPlayer = Players.LocalPlayer
			for _, plr in ipairs(Players:GetPlayers()) do
				for _, name in ipairs(adminNames) do
					if plr.Name == name then
						pcall(function()
							if localPlayer and localPlayer.Kick then
								localPlayer:Kick(
									"大司马脚本：\n检测到管理员: "
										.. name
										.. "\n已自动为你退出服务器\n请换一个服务器继续游玩"
								)
							end
						end)
						return
					end
				end
			end
		end
	Main:Toggle({
		Title = "防管理员",
		Default = false,
		Callback = function(Value)
			if adminCheckConn then
				adminCheckConn:Disconnect()
				adminCheckConn = nil
			end
			if Value then
				adminCheckConn = game:GetService("RunService").Heartbeat:Connect(function()
					checkPlayers()
				end)
			end
		end,
	})
	CombatTab = Tabs.gn:Tab({ Title = "暴力功能", Icon = "swords" })
	local plrs = game:GetService("Players")
	local rs = game:GetService("ReplicatedStorage")
	local runService = game:GetService("RunService")
	local userInputService = game:GetService("UserInputService")
	local lp = plrs.LocalPlayer
	local dvv = require(rs.devv)
	local sig = dvv.load("Signal")
	local guid = dvv.load("GUID")
	local inv = dvv.load("v3item").inventory
	local Signal = sig
	hitPart = "Head"
	hitPartsList =
		{ "Head", "HumanoidRootPart", "UpperTorso", "LowerTorso", "LeftHand", "RightHand", "LeftFoot", "RightFoot" }
	hitPartDisplayNames = {
		["Head"] = "头部",
		["HumanoidRootPart"] = "躯干",
		["UpperTorso"] = "上半身",
		["LowerTorso"] = "下半身",
		["LeftHand"] = "左手",
		["RightHand"] = "右手",
		["LeftFoot"] = "左脚",
		["RightFoot"] = "右脚",
	}
	availableWeapons = {
		"AK-47",
		"Gold AK-47",
		"M4A1",
		"AS Val",
		"AUG",
		"P90",
		"RPK",
		"Scar L",
		"Tommy Gun",
		"MP7",
		"Barrett M107",
		"Deagle",
		"Gold Deagle",
		"Python",
		"Sawn Off",
		"Double Barrel",
		"Dragunov",
	}
	lselectedWeapon = "AK-47"
	selectedPlayers = {}
	local playerList = { "所有玩家" }
	throwWeapon = "飞镖"
	throwWeapons = { "飞镖", "战斧" }
	showHitNotifications = false
	isDraggingHitLog = false
	dragStart = nil
	hitLogStartPos = nil
	lastClearTime = 0
	teleportCooldown = 0
	lastTeleportTime = 0
	lastReturnTime = 0
	returnCooldown = 0
	isReturningHome = false
	bulletTrails = {}
	trackedBullets = {}
	throwTrails = {}
	hitLogGui = nil
	hitLogFrame = nil
	hitLogLayout = nil
	playerHealthCache = {}
	lastHitTimeCache = {}
	currentTarget = nil
	lastTargetCheck = 0
	isSearching = false
	homePosition = nil
	lastHomePosition = nil
	targetCache = {}
	function updatePlayerList()
		local currentPlayers = plrs:GetPlayers()
		local newPlayerList = { "所有玩家" }
		for _, player in ipairs(currentPlayers) do
			if player ~= lp then
				table.insert(newPlayerList, player.Name)
			end
		end
		playerList = newPlayerList
	end
	function hasShield(targetPlayer)
		if not targetPlayer or not targetPlayer.Character then
			return false
		end
		local char = targetPlayer.Character
		for _, desc in pairs(char:GetDescendants()) do
			if desc:IsA("ForceField") then
				return true
			end
		end
		return false
	end
	function saveHomePosition()
		local character = lp.Character
		if character and character:FindFirstChild("HumanoidRootPart") then
			lastHomePosition = homePosition
			homePosition = character.HumanoidRootPart.CFrame
		end
	end
	function returnToHome()
		if not homePosition or isReturningHome then
			return
		end
		isReturningHome = true
		local character = lp.Character
		if character and character:FindFirstChild("HumanoidRootPart") then
			character.HumanoidRootPart.CFrame = homePosition
			lastReturnTime = tick()
			returnCooldown = 0.1
		end
		isReturningHome = false
	end
	function createGoldenBulletTrail(bulletPart)
		if trackedBullets[bulletPart] then
			return
		end
		trackedBullets[bulletPart] = true
		local p1 = Instance.new("Part")
		p1.Anchored, p1.CanCollide, p1.Transparency = true, false, 1
		p1.Size = Vector3.new(0.1, 0.1, 0.1)
		p1.Parent = workspace
		local at1 = Instance.new("Attachment", p1)
		local at2 = bulletPart:FindFirstChildOfClass("Attachment")
		if not at2 then
			at2 = Instance.new("Attachment", bulletPart)
		end
		local bm1 = Instance.new("Beam")
		bm1.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(75, 0, 130)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(138, 43, 226)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 112)),
		})
		bm1.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.5, 0.1),
			NumberSequenceKeypoint.new(1, 0.3),
		})
		bm1.Width0, bm1.Width1, bm1.Texture, bm1.TextureSpeed = 0.6, 0.6, "rbxassetid://446111271", 1.5
		bm1.TextureMode, bm1.TextureLength, bm1.Brightness, bm1.LightEmission = Enum.TextureMode.Wrap, 2, 2, 0.4
		bm1.FaceCamera, bm1.Attachment0, bm1.Attachment1, bm1.Parent = true, at1, at2, p1
		local bm2 = Instance.new("Beam")
		bm2.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 130, 255)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 180, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 150, 255)),
		})
		bm2.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.2),
			NumberSequenceKeypoint.new(0.5, 0.4),
			NumberSequenceKeypoint.new(1, 0.7),
		})
		bm2.Width0, bm2.Width1, bm2.Texture, bm2.TextureSpeed = 0.25, 0.25, "rbxassetid://446111271", 2.2
		bm2.TextureMode, bm2.TextureLength, bm2.Brightness, bm2.LightEmission = Enum.TextureMode.Wrap, 1.5, 3, 1
		bm2.FaceCamera, bm2.Attachment0, bm2.Attachment1, bm2.Parent = true, at1, at2, p1
		bulletTrails[bulletPart] = { startPart = p1, beam1 = bm1, beam2 = bm2, attachment1 = at1, attachment2 = at2 }
		local connection
		connection = runService.Heartbeat:Connect(function()
			if not bulletPart.Parent or not p1.Parent then
				connection:Disconnect()
				if bulletTrails[bulletPart] then
					p1:Destroy()
					bulletTrails[bulletPart] = nil
					trackedBullets[bulletPart] = nil
				end
				return
			end
			p1.Position = bulletPart.Position
		end)
		bulletPart.AncestryChanged:Connect(function()
			if not bulletPart.Parent then
				task.wait(0.1)
				if bulletTrails[bulletPart] then
					local trail = bulletTrails[bulletPart]
					for i = 0, 1, 0.1 do
						if not trail.startPart.Parent then
							break
						end
						trail.beam1.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, i * 0.6),
							NumberSequenceKeypoint.new(0.5, 0.1 + i * 0.5),
							NumberSequenceKeypoint.new(1, 0.3 + i * 0.7),
						})
						trail.beam2.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0.2 + i * 0.6),
							NumberSequenceKeypoint.new(0.5, 0.4 + i * 0.5),
							NumberSequenceKeypoint.new(1, 0.7 + i * 0.3),
						})
						task.wait(0.01)
					end
					trail.startPart:Destroy()
					bulletTrails[bulletPart] = nil
					trackedBullets[bulletPart] = nil
				end
			end
		end)
	end
	function createThrowTrail(startPos, endPos)
		local p1 = Instance.new("Part")
		p1.Anchored, p1.CanCollide, p1.Transparency = true, false, 1
		p1.Size, p1.Position, p1.Parent = Vector3.new(0.1, 0.1, 0.1), startPos, workspace
		local p2 = Instance.new("Part")
		p2.Anchored, p2.CanCollide, p2.Transparency = true, false, 1
		p2.Size, p2.Position, p2.Parent = Vector3.new(0.1, 0.1, 0.1), endPos, workspace
		local at1, at2 = Instance.new("Attachment", p1), Instance.new("Attachment", p2)
		local bm1 = Instance.new("Beam")
		bm1.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 215, 0)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 165, 0)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(218, 165, 32)),
		})
		bm1.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.5, 0.1),
			NumberSequenceKeypoint.new(1, 0.3),
		})
		bm1.Width0, bm1.Width1, bm1.Texture, bm1.TextureSpeed = 0.8, 0.8, "rbxassetid://446111271", 1.8
		bm1.TextureMode, bm1.TextureLength, bm1.Brightness, bm1.LightEmission = Enum.TextureMode.Wrap, 2, 3, 0.6
		bm1.FaceCamera, bm1.Attachment0, bm1.Attachment1, bm1.Parent = true, at1, at2, p1
		local bm2 = Instance.new("Beam")
		bm2.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 0)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 150)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 200, 0)),
		})
		bm2.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.1),
			NumberSequenceKeypoint.new(0.5, 0.3),
			NumberSequenceKeypoint.new(1, 0.6),
		})
		bm2.Width0, bm2.Width1, bm2.Texture, bm2.TextureSpeed = 0.35, 0.35, "rbxassetid://446111271", 2.5
		bm2.TextureMode, bm2.TextureLength, bm2.Brightness, bm2.LightEmission = Enum.TextureMode.Wrap, 1.8, 4, 1.2
		bm2.FaceCamera, bm2.Attachment0, bm2.Attachment1, bm2.Parent = true, at1, at2, p1
		local trailId = tostring(math.random(10000, 99999))
		throwTrails[trailId] = { part1 = p1, part2 = p2, beam1 = bm1, beam2 = bm2 }
		task.delay(0.5, function()
			if throwTrails[trailId] then
				local trail = throwTrails[trailId]
				for i = 0, 1, 0.1 do
					if not trail.part1.Parent then
						break
					end
					trail.beam1.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, i * 0.5),
						NumberSequenceKeypoint.new(0.5, 0.1 + i * 0.4),
						NumberSequenceKeypoint.new(1, 0.3 + i * 0.5),
					})
					trail.beam2.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.1 + i * 0.5),
						NumberSequenceKeypoint.new(0.5, 0.3 + i * 0.4),
						NumberSequenceKeypoint.new(1, 0.6 + i * 0.3),
					})
					task.wait(0.02)
				end
				trail.part1:Destroy()
				trail.part2:Destroy()
				throwTrails[trailId] = nil
			end
		end)
	end
	function createGoldenTrail(startPos, endPos)
		local p1 = Instance.new("Part")
		p1.Anchored, p1.CanCollide, p1.Transparency = true, false, 1
		p1.Size, p1.Position, p1.Parent = Vector3.new(0.1, 0.1, 0.1), startPos, workspace
		local p2 = Instance.new("Part")
		p2.Anchored, p2.CanCollide, p2.Transparency = true, false, 1
		p2.Size, p2.Position, p2.Parent = Vector3.new(0.1, 0.1, 0.1), endPos, workspace
		local at1, at2 = Instance.new("Attachment", p1), Instance.new("Attachment", p2)
		local bm1 = Instance.new("Beam")
		bm1.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(75, 0, 130)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(138, 43, 226)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 112)),
		})
		bm1.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.5, 0.1),
			NumberSequenceKeypoint.new(1, 0.3),
		})
		bm1.Width0, bm1.Width1, bm1.Texture, bm1.TextureSpeed = 0.6, 0.6, "rbxassetid://446111271", 1.5
		bm1.TextureMode, bm1.TextureLength, bm1.Brightness, bm1.LightEmission = Enum.TextureMode.Wrap, 2, 2, 0.4
		bm1.FaceCamera, bm1.Attachment0, bm1.Attachment1, bm1.Parent = true, at1, at2, p1
		local bm2 = Instance.new("Beam")
		bm2.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 130, 255)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 180, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 150, 255)),
		})
		bm2.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.2),
			NumberSequenceKeypoint.new(0.5, 0.4),
			NumberSequenceKeypoint.new(1, 0.7),
		})
		bm2.Width0, bm2.Width1, bm2.Texture, bm2.TextureSpeed = 0.25, 0.25, "rbxassetid://446111271", 2.2
		bm2.TextureMode, bm2.TextureLength, bm2.Brightness, bm2.LightEmission = Enum.TextureMode.Wrap, 1.5, 3, 1
		bm2.FaceCamera, bm2.Attachment0, bm2.Attachment1, bm2.Parent = true, at1, at2, p1
		task.delay(0.3, function()
			p1:Destroy()
			p2:Destroy()
		end)
	end
	function detectBullet(part)
		if not part:IsA("BasePart") then
			return false
		end
		if trackedBullets[part] then
			return false
		end
		local size = part.Size
		local maxSize = math.max(size.X, size.Y, size.Z)
		if maxSize > 1 then
			return false
		end
		local bodyVelocity = part:FindFirstChildOfClass("BodyVelocity")
		local linearVelocity = part:GetAttribute("LinearVelocity")
		local hasVelocity = bodyVelocity or linearVelocity
		local name = part.Name:lower()
		local isBulletName = name:find("bullet") or name:find("projectile") or name:find("shot") or name:find("round")
		local isTransparent = part.Transparency > 0.5
		if (hasVelocity or isBulletName) and (isTransparent or maxSize < 0.5) then
			return true
		end
		if part:GetAttribute("IsProjectile") or part:GetAttribute("IsBullet") then
			return true
		end
		return false
	end
	function initHitLog()
		if hitLogGui then
			return
		end
		local playerGui = lp:WaitForChild("PlayerGui")
		hitLogGui = Instance.new("ScreenGui")
		hitLogGui.Name = "HitLogUI"
		hitLogGui.ResetOnSpawn = false
		hitLogGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		hitLogGui.DisplayOrder = 1000
		hitLogGui.Parent = playerGui
		hitLogFrame = Instance.new("ScrollingFrame")
		hitLogFrame.Name = "HitLogFrame"
		hitLogFrame.Size = UDim2.new(0, 400, 0, 250)
		hitLogFrame.Position = UDim2.new(0, 20, 0, 20)
		hitLogFrame.BackgroundTransparency = 1
		hitLogFrame.ScrollBarThickness = 0
		hitLogFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
		hitLogFrame.ScrollingDirection = Enum.ScrollingDirection.Y
		hitLogFrame.VerticalScrollBarInset = Enum.ScrollBarInset.Always
		hitLogFrame.Active = false
		hitLogFrame.Parent = hitLogGui
		hitLogLayout = Instance.new("UIListLayout")
		hitLogLayout.Padding = UDim.new(0, 2)
		hitLogLayout.SortOrder = Enum.SortOrder.LayoutOrder
		hitLogLayout.Parent = hitLogFrame
		local padding = Instance.new("UIPadding")
		padding.PaddingLeft = UDim.new(0, 0)
		padding.PaddingRight = UDim.new(0, 0)
		padding.PaddingTop = UDim.new(0, 0)
		padding.Parent = hitLogFrame
		task.spawn(function()
			while hitLogGui and hitLogGui.Parent do
				if hitLogFrame then
					local contentSize = hitLogLayout.AbsoluteContentSize
					hitLogFrame.CanvasSize = UDim2.new(0, 0, 0, contentSize.Y + 5)
				end
				task.wait(0.05)
			end
		end)
		task.spawn(function()
			while hitLogGui and hitLogGui.Parent do
				task.wait(5)
				local currentTime = tick()
				if currentTime - lastClearTime > 5 then
					lastClearTime = currentTime
					if hitLogFrame then
						for _, child in ipairs(hitLogFrame:GetChildren()) do
							if child:IsA("TextLabel") then
								child:Destroy()
							end
						end
					end
				end
			end
		end)
	end
	function showHitNotification(player, damage, distance, health)
		if not showHitNotifications or not hitLogFrame or not hitLogLayout then
			return
		end
		local currentTime = tick()
		local playerId = player.UserId
		if lastHitTimeCache[playerId] and currentTime - lastHitTimeCache[playerId] < 0.05 then
			return
		end
		lastHitTimeCache[playerId] = currentTime
		local previousHealth = playerHealthCache[playerId] or health
		local actualDamage = math.max(0, previousHealth - health)
		if actualDamage == 0 then
			actualDamage = 1
		end
		playerHealthCache[playerId] = health
		local textLabel = Instance.new("TextLabel")
		textLabel.Name = "HitText"
		textLabel.Size = UDim2.new(1, 0, 0, 24)
		textLabel.BackgroundTransparency = 1
		textLabel.Text = string.format(
			"[命中] %s | 伤害: %d | 血量: %d | 距离: %d米",
			player.Name,
			actualDamage,
			health,
			math.floor(distance)
		)
		textLabel.TextColor3 = Color3.fromRGB(85, 255, 255)
		textLabel.TextSize = 14
		textLabel.Font = Enum.Font.FredokaOne
		textLabel.TextStrokeTransparency = 0
		textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		textLabel.TextXAlignment = Enum.TextXAlignment.Left
		textLabel.TextYAlignment = Enum.TextYAlignment.Center
		textLabel.LayoutOrder = #hitLogFrame:GetChildren()
		textLabel.Parent = hitLogFrame
		task.delay(4, function()
			if textLabel.Parent then
				textLabel:Destroy()
			end
		end)
		while #hitLogFrame:GetChildren() > 20 do
			local firstChild = hitLogFrame:GetChildren()[1]
			if firstChild and firstChild:IsA("TextLabel") then
				firstChild:Destroy()
			end
			task.wait()
		end
	end
	CombatTab:Section({ Title = "暴力功能", Icon = "swords" })
	local playerDropdown = CombatTab:Dropdown({
		Title = "选择玩家",
		Values = playerList,
		Value = { "所有玩家" },
		Multi = true,
		SearchBarEnabled = true,
		Callback = function(option)
			selectedPlayers = option
			currentTarget = nil
			targetCache = {}
		end,
	})
	CombatTab:Dropdown({
		Title = "选择攻击部位",
		Values = { "头部", "躯干", "上半身", "下半身", "左手", "右手", "左脚", "右脚" },
		Value = "头部",
		Callback = function(value)
			local partMap = {
				["头部"] = "Head",
				["躯干"] = "HumanoidRootPart",
				["上半身"] = "UpperTorso",
				["下半身"] = "LowerTorso",
				["左手"] = "LeftHand",
				["右手"] = "RightHand",
				["左脚"] = "LeftFoot",
				["右脚"] = "RightFoot",
			}
			hitPart = partMap[value] or "Head"
		end,
	})
	CombatTab:Dropdown({
		Title = "选择武器",
		Values = availableWeapons,
		Value = "AK-47",
		Callback = function(value)
			selectedWeapon = value
		end,
	})
	CombatTab:Dropdown({
		Title = "选择投掷武器",
		Values = { "飞镖", "战斧" },
		Value = "飞镖",
		Callback = function(value)
			throwWeapon = value
		end,
	})
	CombatTab:Toggle({
		Title = "显示淘汰播报",
		Default = false,
		Callback = function(value)
			showHitNotifications = value
			if value then
				if not hitLogGui then
					initHitLog()
				end
			else
				if hitLogGui then
					hitLogGui:Destroy()
					hitLogGui = nil
					hitLogFrame = nil
					hitLogLayout = nil
				end
			end
		end,
	})
	local on = false
	local teleportTargets = false
	local cachedHitId = nil
	local heartConnections = {}
	local lastThrowTime = 0
	local throwCooldown = 0
	local ninjaStarBuyThread = nil
	local autoBuyNinjaStar = false
	local isSingleTarget = false
	local magicBulletEnabled = false
	local lastAttackTime = 0
	local lastAttackCount = 0
	local throwConnection = nil
	local shootConnection = nil
	local buyConnection = nil
	local function cleanupConnections()
		for _, conn in ipairs(heartConnections) do
			if conn then
				conn:Disconnect()
			end
		end
		heartConnections = {}
		if throwConnection then
			throwConnection:Disconnect()
			throwConnection = nil
		end
		if shootConnection then
			shootConnection:Disconnect()
			shootConnection = nil
		end
		if buyConnection then
			buyConnection:Disconnect()
			buyConnection = nil
		end
	end
	local function equipThrowable()
		local items = inv.items or {}
		local weaponName = (throwWeapon == "飞镖") and "Ninja Star" or "Tomahawk"
		for _, v in next, items do
			if v.name == weaponName then
				sig.FireServer("equip", v.guid)
				return v.guid
			end
		end
		return nil
	end
	local function findValidTargets()
		local targets = {}
		local myPos = lp.Character
			and lp.Character:FindFirstChild("HumanoidRootPart")
			and lp.Character.HumanoidRootPart.Position
		if not myPos then
			return targets
		end
		local currentTime = tick()
		for _, player in ipairs(plrs:GetPlayers()) do
			if player == lp then
				continue
			end
			local isAllPlayersSelected = false
			for _, selected in ipairs(selectedPlayers) do
				if selected == "所有玩家" then
					isAllPlayersSelected = true
					break
				end
			end
			if isAllPlayersSelected or table.find(selectedPlayers, player.Name) then
				local cached = targetCache[player.UserId]
				if cached and (currentTime - cached.time) < 0.1 then
					if not cached.hasShield and cached.health > 0 then
						table.insert(
							targets,
							{
								player = player,
								name = player.Name,
								head = cached.head,
								hrp = cached.hrp,
								humanoid = cached.humanoid,
								dist = cached.distance,
								lastUpdate = cached.time,
							}
						)
					end
					continue
				end
				local char = player.Character
				if not char then
					targetCache[player.UserId] = { time = currentTime, hasShield = false, health = 0 }
					continue
				end
				local humanoid = char:FindFirstChild("Humanoid")
				local head = char:FindFirstChild("Head")
				local hrp = char:FindFirstChild("HumanoidRootPart")
				if humanoid and head and hrp then
					local hasShield = hasShield(player)
					local health = humanoid.Health
					local distance = (hrp.Position - myPos).Magnitude
					targetCache[player.UserId] = {
						time = currentTime,
						hasShield = hasShield,
						health = health,
						head = head,
						hrp = hrp,
						humanoid = humanoid,
						distance = distance,
					}
					if health > 0 and not hasShield then
						table.insert(
							targets,
							{
								player = player,
								name = player.Name,
								head = head,
								hrp = hrp,
								humanoid = humanoid,
								dist = distance,
								lastUpdate = currentTime,
							}
						)
					end
				end
			end
		end
		table.sort(targets, function(a, b)
			return a.dist < b.dist
		end)
		return targets
	end
	local function rapidTeleportAndThrow()
		if not on then
			return
		end
		local character = lp.Character
		if not character or not character:FindFirstChild("Humanoid") or character.Humanoid.Health <= 0 then
			currentTarget = nil
			return
		end
		local currentTime = tick()
		if not currentTarget then
			saveHomePosition()
			local targets = findValidTargets()
			if #targets > 0 then
				currentTarget = targets[1].player
			else
				returnToHome()
				return
			end
		end
		local targetPlayer = currentTarget
		if not targetPlayer or not targetPlayer.Character then
			currentTarget = nil
			returnToHome()
			return
		end
		local targetChar = targetPlayer.Character
		local humanoid = targetChar:FindFirstChild("Humanoid")
		local head = targetChar:FindFirstChild("Head")
		local hrp = targetChar:FindFirstChild("HumanoidRootPart")
		if not humanoid or not head or not hrp or humanoid.Health <= 0 or hasShield(targetPlayer) then
			currentTarget = nil
			returnToHome()
			return
		end
		local myPos = character.HumanoidRootPart.Position
		local distance = (hrp.Position - myPos).Magnitude
		if currentTime - lastTeleportTime > teleportCooldown then
			local behindPosition = hrp.Position + hrp.CFrame.LookVector * -3
			character.HumanoidRootPart.CFrame = CFrame.new(behindPosition, hrp.Position)
			lastTeleportTime = currentTime
			teleportCooldown = 0.01
		end
		local throwGuid = equipThrowable()
		if not throwGuid then
			return
		end
		if currentTime - lastThrowTime > 0.001 then
			local throwStartPos = character.HumanoidRootPart.Position
			for i = 1, 10 do
				if not humanoid or humanoid.Health <= 0 then
					break
				end
				local tp = head.Position
				local wcf = CFrame.new(tp, tp + Vector3.new(1, 0, 0))
				local rcf = head.CFrame:ToObjectSpace(wcf)
				pcall(function()
					if not cachedHitId then
						local rh = character and character:FindFirstChild("RightHand")
						local mp = rh and rh.Position + Vector3.new(0, 0.5, 0) or Vector3.new(0, 0, 0)
						local tpPos = mp + Vector3.new(1000, 0, 0)
						local vel = (tpPos - mp).Unit * 500
						local weaponName = (throwWeapon == "飞镖") and "Ninja Star" or "Tomahawk"
						local ok, r1, hid = pcall(function()
							return sig.InvokeServer("throwSticky", guid(), weaponName, throwGuid, vel, tpPos)
						end)
						if ok and r1 and hid then
							cachedHitId = hid
						end
					end
					if cachedHitId then
						sig.InvokeServer("hitSticky", cachedHitId, head, rcf, wcf)
					end
				end)
				createThrowTrail(throwStartPos, head.Position)
			end
			lastThrowTime = currentTime
			showHitNotification(targetPlayer, 10, math.floor(distance), math.floor(humanoid.Health))
		end
	end
	local function rapidFireAll()
		if not magicBulletEnabled then
			return
		end
		local character = lp.Character
		if not character or not character:FindFirstChild("Humanoid") or character.Humanoid.Health <= 0 then
			currentTarget = nil
			return
		end
		local currentTime = tick()
		if not currentTarget then
			local targets = findValidTargets()
			if #targets > 0 then
				currentTarget = targets[1].player
			else
				return
			end
		end
		local targetPlayer = currentTarget
		if not targetPlayer or not targetPlayer.Character then
			currentTarget = nil
			return
		end
		local equippedItem = inv.getEquippedItem and inv.getEquippedItem()
		if not equippedItem then
			return
		end
		local equippedName = equippedItem.name
		local equippedGUID = equippedItem.guid
		if equippedName ~= selectedWeapon then
			Signal.FireServer("equip", selectedWeapon)
			return
		end
		local targetChar = targetPlayer.Character
		local humanoid = targetChar:FindFirstChild("Humanoid")
		local head = targetChar:FindFirstChild("Head")
		local hrp = targetChar:FindFirstChild("HumanoidRootPart")
		if not humanoid or not head or not hrp or humanoid.Health <= 0 or hasShield(targetPlayer) then
			currentTarget = nil
			return
		end
		local myPos = character.HumanoidRootPart.Position
		local distance = (head.Position - myPos).Magnitude
		for i = 1, 20 do
			if not humanoid or humanoid.Health <= 0 then
				break
			end
			local same = { GUID() }
			local replicateArgs = { equippedGUID }
			local projectileData = { { same[1], head.CFrame } }
			replicateArgs[2] = projectileData
			replicateArgs[3] = "auto"
			pcall(function()
				Signal.FireServer("replicateProjectiles", unpack(replicateArgs))
			end)
			createGoldenTrail(myPos, head.Position)
			local hitArgs = {
				same[1],
				"player",
				{
					["hitPart"] = head,
					["hitPlayerId"] = targetPlayer.UserId,
					["hitSize"] = head.Size,
					["pos"] = head.Position,
				},
			}
			pcall(function()
				Signal.FireServer("projectileHit", unpack(hitArgs))
			end)
		end
		Signal.InvokeServer("attemptPurchaseAmmo", equippedName)
		Signal.FireServer("reload", equippedGUID)
		showHitNotification(targetPlayer, 20, math.floor(distance), math.floor(humanoid.Health))
	end
	local function autoBuyWeapon()
		local weaponName = (throwWeapon == "飞镖") and "Ninja Star" or "Tomahawk"
		Signal.InvokeServer("attemptPurchase", weaponName)
	end
	CombatTab:Toggle({
		Title = "自动购买投掷武器",
		Default = false,
		Callback = function(Value)
			autoBuyNinjaStar = Value
			if buyConnection then
				buyConnection:Disconnect()
				buyConnection = nil
			end
			if Value then
				buyConnection = runService.Heartbeat:Connect(function()
					autoBuyWeapon()
				end)
				heartConnections[#heartConnections + 1] = buyConnection
			end
		end,
	})
	CombatTab:Toggle({
		Title = "自动全图飞镖",
		Default = false,
		Callback = function(state)
			on = state
			cleanupConnections()
			if state then
				cachedHitId = nil
				currentTarget = nil
				targetCache = {}
				lastTeleportTime = 0
				teleportCooldown = 0
				lastThrowTime = 0
				throwConnection = runService.Heartbeat:Connect(function()
					rapidTeleportAndThrow()
				end)
				heartConnections[#heartConnections + 1] = throwConnection
			else
				cachedHitId = nil
				currentTarget = nil
				targetCache = {}
				returnToHome()
			end
		end,
	})
	
	CombatTab:Toggle({
    Title = "香蕉皮光环",
    Desc = "确保你有香蕉皮",
    Default = false,
    Callback = function(state)
        bpOn = state
        if not state then
            bpChid = nil
            return
        end

        local gid = dvv.load("GUID")
        bpChid = nil

        pcall(function()
            for _, v in ipairs(getgc(true)) do
                if typeof(v) == "table" and rawget(v, "throwDebounce") then
                    rawset(v, "throwDebounce", 0)
                end
            end
        end)

        local function gBp()
            for _, v in next, inv do
                if v.name == "Banana Peel" then return v.guid end
            end
        end

        local function bpNrt()
            local c = lp.Character
            if not c or not c:FindFirstChild("HumanoidRootPart") then return end
            local p = c.HumanoidRootPart.Position
            local nr, md = nil, 500
            for _, v in ipairs(Players:GetPlayers()) do
                if v ~= lp and v.Character then
                    local h = v.Character:FindFirstChild("HumanoidRootPart")
                    local hm = v.Character:FindFirstChild("Humanoid")
                    local tor = v.Character:FindFirstChild("UpperTorso") or v.Character:FindFirstChild("Torso")
                    if h and hm and tor and hm.Health >= 5 then
                        local d = (h.Position - p).Magnitude
                        if d < md then md = d nr = tor end
                    end
                end
            end
            return nr
        end

        local function bpThrow()
            local sg = gBp()
            local c = lp.Character
            if not sg or not c then return end
            local rh = c:FindFirstChild("RightHand")
            local hrp = c:FindFirstChild("HumanoidRootPart")
            if not rh or not hrp then return end
            sig.FireServer("equip", sg)
            task.wait(0.1)
            local mp = rh.Position + Vector3.new(0, 0.5, 0)
            local tp = mp + Vector3.new(50, 0, 0)
            local vel = (tp - mp).Unit * 150
            local ok, r1, hid = pcall(function()
                return sig.InvokeServer("throwSticky", gid(), "Banana Peel", sg, vel, tp)
            end)
            if ok and r1 and hid then
                bpChid = hid
            end
        end

        bpThrow()

        task.spawn(function()
            while bpOn do
                pcall(function()
                    if not bpChid then return end
                    local c = lp.Character
                    if not c then return end
                    local hm = c:FindFirstChild("Humanoid")
                    if not hm or hm.Health <= 0 then return end
                    local hrp = c:FindFirstChild("HumanoidRootPart")
                    if not hrp then return end
                    local tor = bpNrt()
                    if not tor then return end
                    local tp = tor.Position
                    local dir = (tp - hrp.Position).Unit
                    local wcf = CFrame.new(tp, tp + dir)
                    local rcf = tor.CFrame:ToObjectSpace(wcf)
                    for i = 1, 10 do
                        sig.InvokeServer("hitSticky", bpChid, tor, rcf, wcf)
                    end
                end)
                task.wait(0.01)
            end
        end)
    end,
})
	
	CombatTab:Toggle({
		Title = "愤怒机器人",
		Value = false,
		Callback = function(state)
			magicBulletEnabled = state
			cleanupConnections()
			if state then
				currentTarget = nil
				targetCache = {}
				lastTeleportTime = 0
				teleportCooldown = 0
				shootConnection = runService.Heartbeat:Connect(function()
					rapidFireAll()
				end)
				heartConnections[#heartConnections + 1] = shootConnection
			else
				currentTarget = nil
				targetCache = {}
			end
		end,
	})
	updatePlayerList()
	playerDropdown:Refresh(playerList, true)
	plrs.PlayerAdded:Connect(function(player)
		task.wait(1)
		updatePlayerList()
		playerDropdown:Refresh(playerList, true)
	end)
	plrs.PlayerRemoving:Connect(function(player)
		task.wait(0.1)
		updatePlayerList()
		playerDropdown:Refresh(playerList, true)
		targetCache[player.UserId] = nil
	end)
	workspace.DescendantAdded:Connect(function(descendant)
		if detectBullet(descendant) then
			createGoldenBulletTrail(descendant)
		end
	end)
	local cleanupConnection = runService.Heartbeat:Connect(function()
		local currentTime = tick()
		for userId, cache in pairs(targetCache) do
			if currentTime - cache.time > 1 then
				targetCache[userId] = nil
			end
		end
		for userId, hitTime in pairs(lastHitTimeCache) do
			if currentTime - hitTime > 10 then
				lastHitTimeCache[userId] = nil
				playerHealthCache[userId] = nil
			end
		end
	end)
	heartConnections[#heartConnections + 1] = cleanupConnection
	CombatTab:Section({ Title = "全图杀戮", Icon = "flame" })
	local rangeAttackEnabled = false
	local rangeAttackDistance = 60
	local selectedAttackMode = "全图火焰喷射器"
	local attackModes = { "全图火焰喷射器", "全图硫酸", "全图RPG", "全图三叉戟", "全图喷雾" }
	local weaponSettings = {
		["全图火焰喷射器"] = {
			weaponNames = { "Flamethrower" },
			fireEvent = "flameHit",
			attackDistance = 60,
			fireType = "auto",
			extraArgs = nil,
		},
		["全图硫酸"] = {
			weaponNames = { "Acid Gun" },
			fireEvent = "acidHit",
			attackDistance = 60,
			fireType = "auto",
			extraArgs = nil,
		},
		["全图RPG"] = {
			weaponNames = { "RPG" },
			fireEvent = "rocketHit",
			attackDistance = 100,
			fireType = "semi",
			extraArgs = { repeatCount = 5 },
		},
		["全图三叉戟"] = {
			weaponNames = { "Trident" },
			fireEvent = "rocketHit",
			attackDistance = 100,
			fireType = "semi",
			extraArgs = { repeatCount = 5 },
		},
		["全图喷雾"] = {
			weaponNames = { "Pepper Spray", "Fire Extinguisher" },
			fireEvent = "pepperSprayHit",
			attackDistance = 80,
			fireType = "auto",
			extraArgs = nil,
		},
	}
	CombatTab:Dropdown({
		Title = "攻击模式",
		Values = attackModes,
		Value = "全图火焰喷射器",
		Callback = function(value)
			selectedAttackMode = value
			local settings = weaponSettings[value]
			if settings then
				rangeAttackDistance = settings.attackDistance
			end
		end,
	})
	CombatTab:Slider({
		Title = "攻击距离",
		Value = { Min = 1, Max = 5000, Default = 60 },
		Callback = function(value)
			rangeAttackDistance = value
		end,
	})
	local rangeAttackToggle = CombatTab:Toggle({
		Title = "全图火焰喷射器",
		Value = false,
		Callback = function(state)
			rangeAttackEnabled = state
			if state then
				task.spawn(function()
					local same = { GUID() }
					while rangeAttackEnabled do
						local equippedItem = v3item.inventory.getEquippedItem()
						if not equippedItem then
							task.wait(0.1)
							continue
						end
						local settings = weaponSettings[selectedAttackMode]
						if not settings then
							task.wait(0.1)
							continue
						end
						local isValidWeapon = false
						for _, weaponName in pairs(settings.weaponNames) do
							if equippedItem.name == weaponName then
								isValidWeapon = true
								break
							end
						end
						if not isValidWeapon then
							task.wait(0.1)
							continue
						end
						local equippedGUID = equippedItem.guid
						local friendIDs = {}
						for _, player in pairs(Players:GetPlayers()) do
							if player ~= LocalPlayer then
								local success, isFriend = pcall(function()
									return LocalPlayer:IsFriendsWith(player.UserId)
								end)
								if success and isFriend then
									table.insert(friendIDs, player.UserId)
								end
							end
						end
						for _, player in pairs(Players:GetPlayers()) do
							if not rangeAttackEnabled then
								break
							end
							if player ~= LocalPlayer and player.Character then
								local character = player.Character
								local humanoid = character:FindFirstChild("Humanoid")
								local targetPart = character:FindFirstChild(hitPart)
								if humanoid and targetPart and humanoid.Health > 0 then
									local distance = (HumanoidRootPart.Position - character:FindFirstChild(
										"HumanoidRootPart"
									).Position).magnitude
									local isFriend = false
									for _, friendID in pairs(friendIDs) do
										if player.UserId == friendID then
											isFriend = true
											break
										end
									end
									if not isFriend and distance <= rangeAttackDistance then
										local replicateArgs = { equippedGUID }
										local projectileData = { { same[1], targetPart.CFrame } }
										replicateArgs[2] = projectileData
										replicateArgs[3] = settings.fireType
										Signal.FireServer("replicateProjectiles", unpack(replicateArgs))
										local fireArgs = { same[1], GUID(), targetPart.Position }
										if
											settings.fireEvent == "flameHit"
											or settings.fireEvent == "acidHit"
											or settings.fireEvent == "rocketHit"
										then
											if settings.extraArgs and settings.extraArgs.repeatCount then
												for i = 1, settings.extraArgs.repeatCount do
													Signal.FireServer(settings.fireEvent, unpack(fireArgs))
												end
											else
												Signal.FireServer(settings.fireEvent, unpack(fireArgs))
											end
										end
										local hitArgs = {
											same[1],
											"player",
											{
												["hitPart"] = targetPart,
												["hitPlayerId"] = player.UserId,
												["hitSize"] = targetPart.Size,
												["pos"] = targetPart.Position,
											},
										}
										if settings.fireEvent == "pepperSprayHit" then
											Signal.FireServer(settings.fireEvent, unpack(hitArgs))
										else
											Signal.FireServer("projectileHit", unpack(hitArgs))
										end
										Signal.InvokeServer("attemptPurchaseAmmo", equippedItem.name)
										Signal.FireServer("reload", equippedGUID)
									end
								end
							end
						end
						task.wait(0.1)
					end
				end)
			end
		end,
	})
	local function updateToggleTitle()
		if rangeAttackToggle then
			rangeAttackToggle:SetTitle(selectedAttackMode)
		end
	end
	updateToggleTitle()
	task.spawn(function()
		while task.wait(1) do
			updateToggleTitle()
		end
	end)
	Mai = Tabs.gn:Tab({ Title = "子弹追踪", Icon = "skull" })
	Players = game:GetService("Players")
	Workspace = game:GetService("Workspace")
	RunService = game:GetService("RunService")
	UserInputService = game:GetService("UserInputService")
	TweenService = game:GetService("TweenService")
	SilentAim = {
		Enabled = false,
		TeamCheck = false,
		WallCheck = false,
		TargetPart = "Head",
		Method = "Raycast",
		FOV = 80,
		MaxDistance = 500,
		HitChance = 100,
		WallPenetration = false,
		SmoothAim = false,
		SmoothFactor = 0.5,
		Prediction = false,
		PredictionStrength = 1.2,
		VisibleCheck = true,
		AutoShoot = false,
		SilentAimKeybind = "Q",
		FOVCircle = true,
		ShowTargetIndicator = true,
		ShowAimLine = true,
		TargetIndicatorColor = Color3.new(1, 0, 0),
		AimLineColor = Color3.new(0.8, 0.2, 0.2),
		RainbowColors = false,
		TargetLock = false,
		AutoUpdateTarget = true,
		ShowDistance = true,
		ShowHealth = true,
		SilentAimSound = false,
		Notification = true,
		FriendCheck = false,
		EnableNPC = false,
	}
	local CurrentTarget = nil
	local OriginalNamecall
	local FOVCircle
	local TargetIndicator
	local AimLine
	local DistanceText
	local HealthText
	local QuickToggleGUI
	local IsDragging = false
	local DragStartPosition
	local GUIPosition = UDim2.new(0.3, 0, 0.5, 0)
	local ColorPresets = {
		{ "红色", Color3.new(1, 0, 0) },
		{ "绿色", Color3.new(0, 1, 0) },
		{ "蓝色", Color3.new(0, 0.5, 1) },
		{ "黄色", Color3.new(1, 1, 0) },
		{ "紫色", Color3.new(0.8, 0, 1) },
		{ "青色", Color3.new(0, 1, 1) },
		{ "橙色", Color3.new(1, 0.5, 0) },
		{ "粉色", Color3.new(1, 0.3, 0.8) },
	}
	local function CreateFOVCircle()
		if FOVCircle then
			FOVCircle:Remove()
		end
		FOVCircle = Drawing.new("Circle")
		FOVCircle.Visible = SilentAim.FOVCircle and SilentAim.Enabled
		FOVCircle.Thickness = 3
		FOVCircle.Transparency = 0.8
		FOVCircle.Filled = false
		FOVCircle.Color = SilentAim.TargetIndicatorColor
		FOVCircle.Position = Workspace.CurrentCamera.ViewportSize / 2
		FOVCircle.Radius = SilentAim.FOV
	end
	local function CreateTargetIndicator()
		if TargetIndicator then
			TargetIndicator:Remove()
		end
		if AimLine then
			AimLine:Remove()
		end
		if DistanceText then
			DistanceText:Remove()
		end
		if HealthText then
			HealthText:Remove()
		end
		TargetIndicator = Drawing.new("Circle")
		TargetIndicator.Visible = false
		TargetIndicator.Color = SilentAim.TargetIndicatorColor
		TargetIndicator.Thickness = 2
		TargetIndicator.Radius = 4
		TargetIndicator.Filled = true
		TargetIndicator.Transparency = 0.9
		AimLine = Drawing.new("Line")
		AimLine.Visible = false
		AimLine.Color = SilentAim.AimLineColor
		AimLine.Thickness = 2.5
		AimLine.Transparency = 0.7
		DistanceText = Drawing.new("Text")
		DistanceText.Visible = false
		DistanceText.Color = SilentAim.TargetIndicatorColor
		DistanceText.Size = 16
		DistanceText.Center = true
		DistanceText.Outline = true
		DistanceText.Font = 2
		HealthText = Drawing.new("Text")
		HealthText.Visible = false
		HealthText.Color = SilentAim.TargetIndicatorColor
		HealthText.Size = 14
		HealthText.Center = true
		HealthText.Outline = true
		HealthText.Font = 2
	end
	local function ShowNotification(message)
		if SilentAim.Notification then
			game:GetService("StarterGui")
				:SetCore("SendNotification", { Title = "子弹追踪", Text = message, Duration = 3 })
		end
	end
	local function PlaySound()
		if SilentAim.SilentAimSound then
			local sound = Instance.new("Sound")
			sound.SoundId = "rbxasset://sounds/electronicpingshort.wav"
			sound.Volume = 0.3
			sound.Parent = Workspace
			sound:Play()
			game:GetService("Debris"):AddItem(sound, 2)
		end
	end
	local function CalculateHitChance()
		return math.random() <= (SilentAim.HitChance / 100)
	end
	local function ValidateArguments(args, methodInfo)
		local count = 0
		if #args < methodInfo.RequiredArgs then
			return false
		end
		for i, expectedType in ipairs(methodInfo.ArgumentTypes) do
			if typeof(args[i]) == expectedType then
				count = count + 1
			end
		end
		return count >= methodInfo.RequiredArgs
	end
	local function GetDirection(from, to)
		return (to - from).Unit * 1000
	end
	local function IsInFOV(position)
		local screenPos, onScreen = Workspace.CurrentCamera:WorldToViewportPoint(position)
		if not onScreen then
			return false
		end
		local center = Workspace.CurrentCamera.ViewportSize / 2
		return (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude <= SilentAim.FOV
	end
	local function WallCheck(player)
		local localChar = Players.LocalPlayer.Character
		local targetChar = player.Character
		if not (localChar and targetChar) then
			return false
		end
		local targetPart = targetChar:FindFirstChild(SilentAim.TargetPart)
			or targetChar:FindFirstChild("HumanoidRootPart")
		if not targetPart then
			return false
		end
		local cameraPos = Workspace.CurrentCamera.CFrame.Position
		local direction = targetPart.Position - cameraPos
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { localChar }
		local raycastResult = Workspace:Raycast(cameraPos, direction.Unit * (direction.Magnitude + 5), raycastParams)
		if SilentAim.WallPenetration then
			return true
		end
		return not raycastResult or raycastResult.Instance:IsDescendantOf(targetChar)
	end
	local function GetClosestNPC()
		local closestHead
		local closestDistance = math.huge
		if not Players.LocalPlayer.Character then
			return
		end
		if not Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
			return
		end
		local localHrp = Players.LocalPlayer.Character.HumanoidRootPart
		for _, object in ipairs(Workspace:GetDescendants()) do
			if object:IsA("Model") then
				local humanoid = object:FindFirstChildOfClass("Humanoid")
				local hrp = object:FindFirstChild("HumanoidRootPart") or object.PrimaryPart
				local head = object:FindFirstChild("Head")
				if humanoid and hrp and humanoid.Health > 0 then
					local isPlayer = false
					for _, pl in ipairs(Players:GetPlayers()) do
						if pl.Character == object then
							isPlayer = true
							break
						end
					end
					if not isPlayer and head then
						local distance = (hrp.Position - localHrp.Position).Magnitude
						if distance < closestDistance then
							closestHead = head
							closestDistance = distance
						end
					end
				end
			end
		end
		return closestHead
	end
	local function GetBestTarget()
		if not SilentAim.Enabled and not SilentAim.EnableNPC then
			return nil
		end
		if SilentAim.TargetLock and CurrentTarget and CurrentTarget.Parent then
			local humanoid = CurrentTarget.Parent:FindFirstChildOfClass("Humanoid")
			if humanoid and humanoid.Health > 0 then
				return CurrentTarget
			else
				CurrentTarget = nil
			end
		end
		if not SilentAim.AutoUpdateTarget and CurrentTarget then
			return CurrentTarget
		end
		local localPlayer = Players.LocalPlayer
		local localChar = localPlayer.Character
		if not localChar then
			return nil
		end
		local localRoot = localChar:FindFirstChild("HumanoidRootPart")
		if not localRoot then
			return nil
		end
		local bestTarget, closestDistance = nil, SilentAim.MaxDistance
		if SilentAim.EnableNPC then
			local npcTarget = GetClosestNPC()
			if npcTarget then
				local distance = (localRoot.Position - npcTarget.Position).Magnitude
				if distance <= closestDistance then
					bestTarget, closestDistance = npcTarget, distance
				end
			end
		end
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and not (SilentAim.TeamCheck and player.Team == localPlayer.Team) then
				if SilentAim.FriendCheck and localPlayer:IsFriendsWith(player.UserId) then
					continue
				end
				local char = player.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				local humanoid = char and char:FindFirstChildOfClass("Humanoid")
				if char and root and humanoid and humanoid.Health > 0 then
					if SilentAim.WallCheck and not WallCheck(player) then
						continue
					end
					if SilentAim.VisibleCheck then
						local part = char:FindFirstChild(SilentAim.TargetPart)
						if part and IsInFOV(part.Position) then
							local distance = (localRoot.Position - root.Position).Magnitude
							if distance <= closestDistance then
								bestTarget, closestDistance = part, distance
							end
						end
					else
						local part = char:FindFirstChild(SilentAim.TargetPart)
						if part then
							local distance = (localRoot.Position - root.Position).Magnitude
							if distance <= closestDistance then
								bestTarget, closestDistance = part, distance
							end
						end
					end
				end
			end
		end
		if bestTarget and bestTarget ~= CurrentTarget then
			PlaySound()
			ShowNotification("锁定新目标: " .. (bestTarget.Parent and bestTarget.Parent.Name or "未知"))
		end
		return bestTarget
	end
	local RaycastMethods = {
		FindPartOnRay = { RequiredArgs = 2, ArgumentTypes = { "Instance", "Ray", "Instance", "boolean", "boolean" } },
		Raycast = { RequiredArgs = 3, ArgumentTypes = { "Instance", "Vector3", "Vector3", "RaycastParams" } },
	}
	local function SetupSilentAim()
		if not OriginalNamecall then
			OriginalNamecall = hookmetamethod(game, "__namecall", function(...)
				local args = { ... }
				local method = getnamecallmethod()
				if
					(SilentAim.Enabled or SilentAim.EnableNPC)
					and not checkcaller()
					and CalculateHitChance()
					and CurrentTarget
				then
					if method:lower() == "findpartonray" and SilentAim.Method:lower() == "findpartonray" then
						if ValidateArguments(args, RaycastMethods.FindPartOnRay) then
							local ray = args[2]
							args[2] = Ray.new(ray.Origin, GetDirection(ray.Origin, CurrentTarget.Position))
							return OriginalNamecall(unpack(args))
						end
					elseif method == "Raycast" and SilentAim.Method == "Raycast" then
						if ValidateArguments(args, RaycastMethods.Raycast) then
							args[3] = GetDirection(args[2], CurrentTarget.Position)
							return OriginalNamecall(unpack(args))
						end
					end
				end
				return OriginalNamecall(...)
			end)
		end
	end
	local function CreateQuickToggleGUI()
		if QuickToggleGUI then
			QuickToggleGUI:Destroy()
		end
		QuickToggleGUI = Instance.new("ScreenGui")
		QuickToggleGUI.Name = "SilentAimQuickToggle"
		QuickToggleGUI.ResetOnSpawn = false
		QuickToggleGUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		local MainFrame = Instance.new("Frame")
		MainFrame.Size = UDim2.new(0, 120, 0, 120)
		MainFrame.Position = GUIPosition
		MainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
		MainFrame.BackgroundTransparency = 0.3
		MainFrame.BorderSizePixel = 0
		MainFrame.Active = true
		MainFrame.Draggable = true
		local UICorner = Instance.new("UICorner")
		UICorner.CornerRadius = UDim.new(0, 12)
		UICorner.Parent = MainFrame
		local UIStroke = Instance.new("UIStroke")
		UIStroke.Thickness = 2
		UIStroke.Color = Color3.new(0.5, 0.5, 0.5)
		UIStroke.Parent = MainFrame
		local ToggleButton = Instance.new("TextButton")
		ToggleButton.Size = UDim2.new(0.8, 0, 0.8, 0)
		ToggleButton.Position = UDim2.new(0.1, 0, 0.1, 0)
		ToggleButton.BackgroundTransparency = 1
		ToggleButton.Text = "子弹追踪\n关闭"
		ToggleButton.TextColor3 = Color3.new(1, 1, 1)
		ToggleButton.TextScaled = true
		ToggleButton.Font = Enum.Font.GothamBold
		ToggleButton.Parent = MainFrame
		local StatusLabel = Instance.new("TextLabel")
		StatusLabel.Size = UDim2.new(0.9, 0, 0.2, 0)
		StatusLabel.Position = UDim2.new(0.05, 0, 0.75, 0)
		StatusLabel.BackgroundTransparency = 1
		StatusLabel.Text = "状态: 离线"
		StatusLabel.TextColor3 = Color3.new(1, 0, 0)
		StatusLabel.TextSize = 12
		StatusLabel.Font = Enum.Font.Gotham
		StatusLabel.Parent = MainFrame
		ToggleButton.MouseButton1Click:Connect(function()
			SilentAim.Enabled = not SilentAim.Enabled
			ToggleButton.Text = (SilentAim.Enabled or SilentAim.EnableNPC) and "子弹追踪\n开启"
				or "子弹追踪\n关闭"
			StatusLabel.Text = (SilentAim.Enabled or SilentAim.EnableNPC) and "状态: 在线" or "状态: 离线"
			StatusLabel.TextColor3 = (SilentAim.Enabled or SilentAim.EnableNPC) and Color3.new(0, 1, 0)
				or Color3.new(1, 0, 0)
			if FOVCircle then
				FOVCircle.Visible = (SilentAim.Enabled or SilentAim.EnableNPC) and SilentAim.FOVCircle
			end
			ShowNotification(
				(SilentAim.Enabled or SilentAim.EnableNPC) and "子弹追踪已开启" or "子弹追踪已关闭"
			)
		end)
		MainFrame.Parent = QuickToggleGUI
		QuickToggleGUI.Parent = game:GetService("CoreGui")
		local dragConnection
		dragConnection = UserInputService.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement and IsDragging then
				local delta = input.Position - DragStartPosition
				MainFrame.Position = UDim2.new(
					MainFrame.Position.X.Scale,
					MainFrame.Position.X.Offset + delta.X,
					MainFrame.Position.Y.Scale,
					MainFrame.Position.Y.Offset + delta.Y
				)
				DragStartPosition = input.Position
				GUIPosition = MainFrame.Position
			end
		end)
		MainFrame.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				IsDragging = true
				DragStartPosition = input.Position
			end
		end)
		MainFrame.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				IsDragging = false
			end
		end)
	end
	Mai:Section({ Title = "子追设置" })
	Mai:Toggle({
		Title = "开启子追",
		Value = false,
		Callback = function(value)
			SilentAim.Enabled = value
			if value or SilentAim.EnableNPC then
				SetupSilentAim()
				ShowNotification("子弹追踪已开启")
			else
				ShowNotification("子弹追踪已关闭")
			end
			if FOVCircle then
				FOVCircle.Visible = (value or SilentAim.EnableNPC) and SilentAim.FOVCircle
			end
			if QuickToggleGUI then
				QuickToggleGUI.Enabled = value or SilentAim.EnableNPC
			end
		end,
	})
	Mai:Toggle({
		Title = "NPC子追",
		Value = false,
		Callback = function(value)
			SilentAim.EnableNPC = value
			if value or SilentAim.Enabled then
				SetupSilentAim()
				ShowNotification("NPC子追已" .. (value and "开启" or "关闭"))
			end
			if FOVCircle then
				FOVCircle.Visible = (value or SilentAim.Enabled) and SilentAim.FOVCircle
			end
		end,
	})
	Mai:Toggle({
		Title = "队伍检查",
		Value = false,
		Callback = function(value)
			SilentAim.TeamCheck = value
		end,
	})
	Mai:Toggle({
		Title = "好友检查",
		Value = false,
		Callback = function(value)
			SilentAim.FriendCheck = value
		end,
	})
	Mai:Toggle({
		Title = "墙壁检查",
		Value = false,
		Callback = function(value)
			SilentAim.WallCheck = value
		end,
	})
	Mai:Toggle({
		Title = "子弹穿墙",
		Value = false,
		Callback = function(value)
			SilentAim.WallPenetration = value
		end,
	})
	Mai:Toggle({
		Title = "可见性检查",
		Value = true,
		Callback = function(value)
			SilentAim.VisibleCheck = value
		end,
	})
	Mai:Toggle({
		Title = "自动射击",
		Value = false,
		Callback = function(value)
			SilentAim.AutoShoot = value
		end,
	})
	Mai:Toggle({
		Title = "平滑瞄准",
		Value = false,
		Callback = function(value)
			SilentAim.SmoothAim = value
		end,
	})
	Mai:Toggle({
		Title = "预测目标",
		Value = false,
		Callback = function(value)
			SilentAim.Prediction = value
		end,
	})
	Mai:Toggle({
		Title = "目标锁定",
		Value = false,
		Callback = function(value)
			SilentAim.TargetLock = value
		end,
	})
	Mai:Toggle({
		Title = "自动更新目标",
		Value = true,
		Callback = function(value)
			SilentAim.AutoUpdateTarget = value
		end,
	})
	Mai:Toggle({
		Title = "显示FOV圆圈",
		Value = true,
		Callback = function(value)
			SilentAim.FOVCircle = value
			if FOVCircle then
				FOVCircle.Visible = value and (SilentAim.Enabled or SilentAim.EnableNPC)
			end
		end,
	})
	Mai:Toggle({
		Title = "显示目标指示器",
		Value = true,
		Callback = function(value)
			SilentAim.ShowTargetIndicator = value
		end,
	})
	Mai:Toggle({
		Title = "显示瞄准线",
		Value = true,
		Callback = function(value)
			SilentAim.ShowAimLine = value
		end,
	})
	Mai:Toggle({
		Title = "显示距离",
		Value = true,
		Callback = function(value)
			SilentAim.ShowDistance = value
		end,
	})
	Mai:Toggle({
		Title = "显示血量",
		Value = true,
		Callback = function(value)
			SilentAim.ShowHealth = value
		end,
	})
	Mai:Toggle({
		Title = "彩虹颜色",
		Value = true,
		Callback = function(value)
			SilentAim.RainbowColors = value
		end,
	})
	Mai:Toggle({
		Title = "提示音效",
		Value = true,
		Callback = function(value)
			SilentAim.SilentAimSound = value
		end,
	})
	Mai:Toggle({
		Title = "显示通知",
		Value = true,
		Callback = function(value)
			SilentAim.Notification = value
		end,
	})
	Mai:Toggle({
		Title = "显示快捷GUI",
		Value = false,
		Callback = function(value)
			if value then
				CreateQuickToggleGUI()
			else
				if QuickToggleGUI then
					QuickToggleGUI:Destroy()
					QuickToggleGUI = nil
				end
			end
		end,
	})
	Mai:Section({ Title = "视觉设置" })
	Mai:Dropdown({
		Title = "瞄准部位",
		Values = { "Head", "HumanoidRootPart", "Torso", "LeftHand", "RightHand", "LeftFoot", "RightFoot" },
		Value = "Head",
		Callback = function(value)
			SilentAim.TargetPart = value
		end,
	})
	Mai:Dropdown({
		Title = "检测方法",
		Values = { "Raycast", "FindPartOnRay" },
		Value = "Raycast",
		Callback = function(value)
			SilentAim.Method = value
		end,
	})
	local colorNames = {}
	for i, preset in ipairs(ColorPresets) do
		table.insert(colorNames, preset[1])
	end
	Mai:Dropdown({
		Title = "目标指示器颜色",
		Values = colorNames,
		Value = "红色",
		Callback = function(value)
			for _, preset in ipairs(ColorPresets) do
				if preset[1] == value then
					SilentAim.TargetIndicatorColor = preset[2]
					if TargetIndicator then
						TargetIndicator.Color = preset[2]
					end
					if DistanceText then
						DistanceText.Color = preset[2]
					end
					if HealthText then
						HealthText.Color = preset[2]
					end
					break
				end
			end
		end,
	})
	Mai:Dropdown({
		Title = "瞄准线颜色",
		Values = colorNames,
		Value = "红色",
		Callback = function(value)
			for _, preset in ipairs(ColorPresets) do
				if preset[1] == value then
					SilentAim.AimLineColor = preset[2]
					if AimLine then
						AimLine.Color = preset[2]
					end
					break
				end
			end
		end,
	})
	Mai:Section({ Title = "参数设置" })
	Mai:Slider({
		Title = "FOV大小",
		Desc = "调整瞄准范围",
		Value = { Min = 20, Max = 500, Default = 80 },
		Callback = function(value)
			SilentAim.FOV = value
			if FOVCircle then
				FOVCircle.Radius = value
			end
		end,
	})
	Mai:Slider({
		Title = "最大距离",
		Desc = "调整最大瞄准距离",
		Value = { Min = 50, Max = 2000, Default = 500 },
		Callback = function(value)
			SilentAim.MaxDistance = value
		end,
	})
	Mai:Slider({
		Title = "命中几率",
		Desc = "调整命中概率",
		Value = { Min = 1, Max = 100, Default = 100 },
		Callback = function(value)
			SilentAim.HitChance = value
		end,
	})
	Mai:Slider({
		Title = "平滑系数",
		Desc = "调整瞄准平滑度",
		Value = { Min = 0.1, Max = 1.0, Default = 0.5 },
		Callback = function(value)
			SilentAim.SmoothFactor = value
		end,
	})
	Mai:Slider({
		Title = "预测强度",
		Desc = "调整目标预测强度",
		Value = { Min = 1.0, Max = 2.0, Default = 1.2 },
		Callback = function(value)
			SilentAim.PredictionStrength = value
		end,
	})
	Mai:Keybind({
		Title = "快速开关按键",
		Value = "Q",
		Callback = function(key)
			SilentAim.SilentAimKeybind = key
		end,
	})
	CreateFOVCircle()
	CreateTargetIndicator()
	CreateQuickToggleGUI()
	local Time = 0
	RunService.RenderStepped:Connect(function()
		Time = Time + 0.02
		if FOVCircle and SilentAim.FOVCircle and (SilentAim.Enabled or SilentAim.EnableNPC) then
			if SilentAim.RainbowColors then
				local hue = (tick() % 5) / 5
				FOVCircle.Color = Color3.fromHSV(hue, 1, 1)
			else
				FOVCircle.Color = SilentAim.TargetIndicatorColor
			end
		end
		CurrentTarget = GetBestTarget()
		if TargetIndicator and AimLine and DistanceText and HealthText then
			if CurrentTarget and (SilentAim.Enabled or SilentAim.EnableNPC) then
				local screenPos, onScreen = Workspace.CurrentCamera:WorldToViewportPoint(CurrentTarget.Position)
				TargetIndicator.Visible = onScreen and SilentAim.ShowTargetIndicator
				AimLine.Visible = onScreen and SilentAim.ShowAimLine
				if onScreen then
					local currentColor = SilentAim.RainbowColors and Color3.fromHSV((tick() % 3) / 3, 1, 1)
						or SilentAim.TargetIndicatorColor
					TargetIndicator.Position = Vector2.new(screenPos.X, screenPos.Y)
					TargetIndicator.Color = currentColor
					AimLine.From = Workspace.CurrentCamera.ViewportSize / 2
					AimLine.To = Vector2.new(screenPos.X, screenPos.Y)
					AimLine.Color = SilentAim.RainbowColors and currentColor or SilentAim.AimLineColor
					if SilentAim.ShowDistance then
						local distance = (Workspace.CurrentCamera.CFrame.Position - CurrentTarget.Position).Magnitude
						DistanceText.Text = "距离: " .. math.floor(distance)
						DistanceText.Position = Vector2.new(screenPos.X, screenPos.Y + 20)
						DistanceText.Color = currentColor
						DistanceText.Visible = true
					else
						DistanceText.Visible = false
					end
					if SilentAim.ShowHealth then
						local humanoid = CurrentTarget.Parent:FindFirstChildOfClass("Humanoid")
						if humanoid then
							HealthText.Text = "血量: " .. math.floor(humanoid.Health)
							HealthText.Position = Vector2.new(screenPos.X, screenPos.Y + 40)
							HealthText.Color = currentColor
							HealthText.Visible = true
						else
							HealthText.Visible = false
						end
					else
						HealthText.Visible = false
					end
				else
					DistanceText.Visible = false
					HealthText.Visible = false
				end
			else
				TargetIndicator.Visible = false
				AimLine.Visible = false
				DistanceText.Visible = false
				HealthText.Visible = false
			end
		end
	end)
	UserInputService.InputBegan:Connect(function(input, processed)
		if processed then
			return
		end
		if input.KeyCode == Enum.KeyCode[SilentAim.SilentAimKeybind] then
			SilentAim.Enabled = not SilentAim.Enabled
			if FOVCircle then
				FOVCircle.Visible = (SilentAim.Enabled or SilentAim.EnableNPC) and SilentAim.FOVCircle
			end
			if QuickToggleGUI then
				local toggleButton = QuickToggleGUI:FindFirstChild("Frame")
					and QuickToggleGUI.Frame:FindFirstChild("TextButton")
				local statusLabel = QuickToggleGUI:FindFirstChild("Frame")
					and QuickToggleGUI.Frame:FindFirstChild("TextLabel")
				if toggleButton and statusLabel then
					toggleButton.Text = (SilentAim.Enabled or SilentAim.EnableNPC) and "子弹追踪\n开启"
						or "子弹追踪\n关闭"
					statusLabel.Text = (SilentAim.Enabled or SilentAim.EnableNPC) and "状态: 在线"
						or "状态: 离线"
					statusLabel.TextColor3 = (SilentAim.Enabled or SilentAim.EnableNPC) and Color3.new(0, 1, 0)
						or Color3.new(1, 0, 0)
				end
			end
			ShowNotification(
				(SilentAim.Enabled or SilentAim.EnableNPC) and "子弹追踪已开启" or "子弹追踪已关闭"
			)
		end
	end)
	game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function()
		if SilentAim.Enabled or SilentAim.EnableNPC then
			task.wait(2)
			SetupSilentAim()
			ShowNotification("已重生，子弹追踪重新初始化")
		end
	end)
	local Main = Tabs.gn:Tab({ Title = "赚钱功能", Icon = "dollar-sign" })
	Main:Section({ Title = "选择模式", Icon = "settings" })
	local currentMode = "Active"
	local originalPositions = {}
	local hidePosition = CFrame.new(539.68, -86.72, -713.00)
	local isAnyFunctionActive = false
	local currentActiveTask = nil
	Main:Dropdown({
		Title = "运行模式",
		Values = { "活跃模式", "隐藏模式" },
		Value = "活跃模式",
		Callback = function(option)
			currentMode = (option == "隐藏模式") and "Hidden" or "Active"
		end,
	})
	local function returnToSafePosition(funcName)
		if currentMode == "Hidden" and isAnyFunctionActive then
			local character = game:GetService("Players").LocalPlayer.Character
			if character and character:FindFirstChild("HumanoidRootPart") then
				character.HumanoidRootPart.CFrame = hidePosition
			end
		elseif originalPositions[funcName] then
			local character = game:GetService("Players").LocalPlayer.Character
			if character and character:FindFirstChild("HumanoidRootPart") then
				character.HumanoidRootPart.CFrame = originalPositions[funcName]
			end
		end
	end
	local function storeOriginalPosition(funcName)
		local character = game:GetService("Players").LocalPlayer.Character
		if character and character:FindFirstChild("HumanoidRootPart") then
			originalPositions[funcName] = character.HumanoidRootPart.CFrame
		end
	end
	local function fastTeleport(cframe)
		local character = game:GetService("Players").LocalPlayer.Character
		if character and character:FindFirstChild("HumanoidRootPart") then
			character.HumanoidRootPart.CFrame = cframe
		end
	end
	Main:Section({ Title = "刷钱功能", Icon = "settings" })
	local jewelryFarmEnabled = false
	local function getAllJewelryCases()
		local jewelryCases = {}
		local jewelryLoc = Workspace:FindFirstChild("GemRobbery")
		if not jewelryLoc then
			return jewelryCases
		end
		local jewelryCasesLoc = jewelryLoc:FindFirstChild("JewelryCases")
		if not jewelryCasesLoc then
			return jewelryCases
		end
		local lowYield = jewelryCasesLoc:FindFirstChild("LowYieldSpawns")
		local highYield = jewelryCasesLoc:FindFirstChild("HighYieldSpawns")
		if lowYield then
			for _, case in pairs(lowYield:GetChildren()) do
				table.insert(jewelryCases, case)
			end
		end
		if highYield then
			for _, case in pairs(highYield:GetChildren()) do
				table.insert(jewelryCases, case)
			end
		end
		return jewelryCases
	end
	local function hasJewelry(jewelCase)
		for _, child in pairs(jewelCase:GetChildren()) do
			if child:IsA("Model") or child:IsA("BasePart") then
				local name = child.Name:lower()
				if
					name:find("gem")
					or name:find("diamond")
					or name:find("ring")
					or name:find("gold")
					or name:find("ruby")
					or name:find("sapphire")
					or name:find("emerald")
					or name:find("amethyst")
					or name:find("topaz")
					or name == "watch"
					or name == "rollie"
					or name == "cup"
					or name == "crown"
					or name == "bar"
				then
					return true
				end
			end
		end
		return false
	end
	Main:Toggle({
		Title = "自动珠宝店",
		Value = false,
		Callback = function(state)
			jewelryFarmEnabled = state
			if state then
				storeOriginalPosition("JewelryFarm")
				isAnyFunctionActive = true
				currentActiveTask = task.spawn(function()
					local Signal = require(game:GetService("ReplicatedStorage").devv).load("Signal")
					local v3item = require(game:GetService("ReplicatedStorage").devv).load("v3item")
					local originalEquipped = nil
					while jewelryFarmEnabled do
						local jewelryCases = getAllJewelryCases()
						local foundActiveCase = false
						for _, jewelCase in pairs(jewelryCases) do
							if not jewelryFarmEnabled then
								break
							end
							if hasJewelry(jewelCase) then
								foundActiveCase = true
								local casePosition = jewelCase:IsA("Model") and jewelCase.PrimaryPart.Position
									or jewelCase:GetPivot().Position
								fastTeleport(CFrame.new(casePosition + Vector3.new(0, 2, 0)))
								if not originalEquipped then
									local inventory = v3item.inventory
									local equippedItem = inventory.getEquippedItem()
									originalEquipped = equippedItem and equippedItem.guid
									local fistsItem = inventory.getFromName("Fists")
									if fistsItem then
										inventory.setEquipped(fistsItem.guid)
									end
								end
								task.wait(0.1)
								local caseGUID = jewelCase:GetAttribute("guid")
								if caseGUID then
									Signal.FireServer(
										"meleeAttackHit",
										"jewelcase",
										{ meleeType = "meleepunch", guid = caseGUID }
									)
								end
								task.wait(0.2)
								for _ = 1, 5 do
									if not jewelryFarmEnabled then
										break
									end
									for _, descendant in pairs(jewelCase:GetDescendants()) do
										if descendant:IsA("ProximityPrompt") and descendant.ActionText == "Steal" then
											descendant.HoldDuration = 0
											fireproximityprompt(descendant)
											task.wait(0.05)
										end
									end
									task.wait(0.1)
								end
								task.wait(0.3)
							end
						end
						if not foundActiveCase then
							returnToSafePosition("JewelryFarm")
							while jewelryFarmEnabled do
								local hasMore = false
								local cases = getAllJewelryCases()
								for _, case in pairs(cases) do
									if hasJewelry(case) then
										hasMore = true
										break
									end
								end
								if hasMore then
									break
								end
								task.wait(1)
							end
						end
						task.wait(0.5)
					end
					if originalEquipped then
						v3item.inventory.setEquipped(originalEquipped)
					end
				end)
			else
				returnToSafePosition("JewelryFarm")
			end
		end,
	})
	local autoUnlockEnabled = false
	Main:Toggle({
		Title = "自动保险箱",
		Value = false,
		Callback = function(state)
			autoUnlockEnabled = state
			if state then
				storeOriginalPosition("AutoUnlock")
				isAnyFunctionActive = true
				currentActiveTask = task.spawn(function()
					local Signal = require(game:GetService("ReplicatedStorage").devv).load("Signal")
					local v3item = require(game:GetService("ReplicatedStorage").devv).load("v3item")
					while autoUnlockEnabled do
						Signal.InvokeServer("attemptPurchase", "Lockpick")
						task.wait(0.1)
						local foundSafe = false
						local safeTypes = { "LargeSafe", "MediumSafe", "SmallSafe", "JewelSafe", "GoldJewelSafe" }
						for _, safeType in pairs(safeTypes) do
							local safesFolder = Workspace.Game.Entities:FindFirstChild(safeType)
							if safesFolder then
								for _, safe in pairs(safesFolder:GetChildren()) do
									if not autoUnlockEnabled then
										break
									end
									local prompt = safe:FindFirstChild("ProximityPrompt", true)
									if prompt and prompt.Enabled then
										foundSafe = true
										local safePosition = safe:IsA("Model") and safe.PrimaryPart.Position
											or safe:GetPivot().Position
										fastTeleport(CFrame.new(safePosition))
										task.wait(0.1)
										fireproximityprompt(prompt)
										task.wait(1)
										for _ = 1, 10 do
											if not autoUnlockEnabled then
												break
											end
											for _, obj in pairs(Workspace.Game.Entities:GetDescendants()) do
												if obj:IsA("BasePart") and obj.Name == "Cash" then
													firetouchinterest(
														obj,
														game.Players.LocalPlayer.Character.HumanoidRootPart,
														0
													)
													firetouchinterest(
														obj,
														game.Players.LocalPlayer.Character.HumanoidRootPart,
														1
													)
													task.wait(0.05)
												elseif
													obj:IsA("Model")
													and (
														obj.Name:find("Gold")
														or obj.Name:find("Diamond")
														or obj.Name:find("Gem")
													)
												then
													if obj.PrimaryPart then
														firetouchinterest(
															obj.PrimaryPart,
															game.Players.LocalPlayer.Character.HumanoidRootPart,
															0
														)
														firetouchinterest(
															obj.PrimaryPart,
															game.Players.LocalPlayer.Character.HumanoidRootPart,
															1
														)
														task.wait(0.05)
													end
												end
											end
											task.wait(0.1)
										end
										task.wait(0.5)
									end
								end
							end
						end
						if not foundSafe then
							returnToSafePosition("AutoUnlock")
							while autoUnlockEnabled do
								local hasNewSafes = false
								for _, safeType in pairs(safeTypes) do
									local safesFolder = Workspace.Game.Entities:FindFirstChild(safeType)
									if safesFolder then
										for _, safe in pairs(safesFolder:GetChildren()) do
											local prompt = safe:FindFirstChild("ProximityPrompt", true)
											if prompt and prompt.Enabled then
												hasNewSafes = true
												break
											end
										end
									end
									if hasNewSafes then
										break
									end
								end
								if hasNewSafes then
									break
								end
								task.wait(1)
							end
						end
						task.wait(0.5)
					end
				end)
			else
				returnToSafePosition("AutoUnlock")
			end
		end,
	})
	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Workspace = game:GetService("Workspace")
	ProximityPromptService = game:GetService("ProximityPromptService")
	local player = Players.LocalPlayer
	originalPosition = nil
	isMonitoring = false
	monitorConnection = nil
	mode = "活跃"
	function getRootPart()
		local player = game:GetService("Players").LocalPlayer
		if player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
			return player.Character.HumanoidRootPart
		end
		return nil
	end
	function teleportToPosition(position)
		local root = getRootPart()
		if root then
			root.CFrame = position
		end
	end
	function teleportToHideSpot()
		if mode == "隐藏" then
			teleportToPosition(targetPosition)
		end
	end
	function checkAnyTargetExists()
		if workspace:FindFirstChild("ATMs") then
			for _, obj in ipairs(workspace.ATMs:GetChildren()) do
				if obj:IsA("Model") and obj:GetAttribute("health") and obj:GetAttribute("health") > 0 then
					return true
				end
			end
		end
		if workspace:FindFirstChild("Halloween") then
			for _, obj in ipairs(workspace.Halloween:GetChildren()) do
				if obj:IsA("Model") and obj:GetAttribute("health") and obj:GetAttribute("health") > 0 then
					return true
				end
			end
		end
		if workspace:FindFirstChild("BankRobbery") and workspace.BankRobbery:FindFirstChild("BankCash") then
			return true
		end
		for _, obj in ipairs(workspace.Game.Entities:GetDescendants()) do
			if
				obj:IsA("ProximityPrompt")
				and (obj.ActionText == "Crack Safe" or obj.ActionText == "Crack Chest")
				and obj.Enabled
			then
				return true
			end
		end
		if workspace.Game.Entities:FindFirstChild("SmallSafe") then
			for _, model in pairs(workspace.Game.Entities.SmallSafe:GetChildren()) do
				if model.ClassName == "Model" then
					return true
				end
			end
		end
		if workspace.Game.Local.Debris:FindFirstChild("TreasureMarker") then
			return true
		end
		return false
	end
	function pickupAll15m(centerPos)
		local root = getRootPart()
		if not root then
			return 0
		end
		local itemPickups = workspace.Game.Entities.ItemPickup:GetChildren()
		local collectedCount = 0
		for _, l in ipairs(itemPickups) do
			for _, v in ipairs(l:GetChildren()) do
				if v:IsA("MeshPart") or v:IsA("Part") then
					local prompt = v:FindFirstChildOfClass("ProximityPrompt")
					if prompt and prompt.Enabled then
						local distance = (v.Position - centerPos).Magnitude
						if distance <= 15 then
							prompt.RequiresLineOfSight = false
							prompt.HoldDuration = 0
							local itemCenter = v.Position
							root.CFrame = CFrame.new(itemCenter)
							local t0 = tick()
							while v and v.Parent and tick() - t0 < 3 do
								root.CFrame = CFrame.new(itemCenter)
								fireproximityprompt(prompt)
								task.wait(0.05)
							end
							collectedCount = collectedCount + 1
						end
					end
				end
			end
		end
		return collectedCount
	end
	function collectNearbyItems(radius)
		pcall(function()
			local Players = game:GetService("Players")
			local localPlayer = Players.LocalPlayer
			local character = localPlayer.Character
			if not character then
				return
			end
			local rootPart = character:FindFirstChild("HumanoidRootPart")
			if not rootPart then
				return
			end
			local currentPosition = rootPart.Position
			local originalPosition = rootPart.CFrame
			local itemPickups = workspace.Game.Entities.ItemPickup:GetChildren()
			for _, folder in pairs(itemPickups) do
				local items = folder:GetChildren()
				for _, item in pairs(items) do
					if item:IsA("MeshPart") or item:IsA("Part") then
						local prompt = item:FindFirstChildOfClass("ProximityPrompt")
						if prompt then
							local distance = (item.Position - currentPosition).Magnitude
							if distance <= radius then
								rootPart.CFrame = item.CFrame * CFrame.new(0, 2, 0)
								prompt.RequiresLineOfSight = false
								prompt.HoldDuration = 0
								for _ = 1, 3 do
									fireproximityprompt(prompt)
									task.wait(0.05)
								end
								wait(0.1)
							end
						end
					end
				end
			end
			rootPart.CFrame = originalPosition
		end)
	end
	function monitorBankCash()
		if monitorConnection then
			monitorConnection:Disconnect()
			monitorConnection = nil
		end
		monitorConnection = Workspace.ChildRemoved:Connect(function(child)
			if child.Name == "BankRobbery" then
				if mode == "活跃" then
					teleportToHideSpot()
				end
			elseif child.Name == "BankCash" and child.Parent and child.Parent.Name == "BankRobbery" then
				if mode == "活跃" then
					teleportToHideSpot()
				end
			end
		end)
	end
	function stopMonitoring()
		if monitorConnection then
			monitorConnection:Disconnect()
			monitorConnection = nil
		end
		isMonitoring = false
	end
	function teleportToBankCash()
		if Workspace:FindFirstChild("BankRobbery") then
			local bankRobbery = Workspace.BankRobbery
			if bankRobbery:FindFirstChild("BankCash") then
				local bankCash = bankRobbery.BankCash
				local character = player.Character
				if not character then
					character = player.CharacterAdded:Wait()
				end
				local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
				originalPosition = humanoidRootPart.Position
				monitorBankCash()
				isMonitoring = true
				if bankCash:IsA("BasePart") or bankCash:IsA("Model") then
					local targetPosition
					if bankCash:IsA("BasePart") then
						targetPosition = bankCash.Position
					else
						local primaryPart = bankCash.PrimaryPart or bankCash:FindFirstChildWhichIsA("BasePart")
						if primaryPart then
							targetPosition = primaryPart.Position
						else
							return false
						end
					end
					humanoidRootPart.CFrame = CFrame.new(targetPosition + Vector3.new(0, 3, 0))
					return true
				else
					return false
				end
			else
				return false
			end
		else
			return false
		end
	end
	function findTargetPrompt()
		if Workspace:FindFirstChild("BankRobbery") then
			local bankRobbery = Workspace.BankRobbery
			if bankRobbery:FindFirstChild("BankCash") then
				local bankCash = bankRobbery.BankCash
				if bankCash:FindFirstChild("Main") then
					local main = bankCash.Main
					if main:FindFirstChild("Attachment") then
						local attachment = main.Attachment
						if attachment:FindFirstChild("ProximityPrompt") then
							return attachment.ProximityPrompt
						end
					end
				end
			end
		end
		return nil
	end
	function autoInteractPrompt()
		if not Workspace:FindFirstChild("BankRobbery") or not Workspace.BankRobbery:FindFirstChild("BankCash") then
			if mode == "活跃" then
				teleportToHideSpot()
			end
			return false
		end
		local targetPrompt = findTargetPrompt()
		if targetPrompt then
			local character = player.Character
			if not character then
				character = player.CharacterAdded:Wait()
			end
			local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
			local promptPosition
			if targetPrompt.Parent:IsA("BasePart") then
				promptPosition = targetPrompt.Parent.Position
			elseif targetPrompt.Parent:IsA("Attachment") then
				promptPosition = targetPrompt.Parent.WorldPosition
			else
				local model = targetPrompt.Parent
				while model and not model:IsA("Model") do
					model = model.Parent
				end
				if model and model.PrimaryPart then
					promptPosition = model.PrimaryPart.Position
				else
					return false
				end
			end
			humanoidRootPart.CFrame = CFrame.new(promptPosition + Vector3.new(0, 3, 0))
			wait()
			local promptClicked = false
			local connection
			connection = ProximityPromptService.PromptTriggered:Connect(function(prompt, otherPlayer)
				if prompt == targetPrompt and otherPlayer == player then
					promptClicked = true
					if connection then
						connection:Disconnect()
					end
				end
			end)
			fireproximityprompt(targetPrompt)
			local startTime = tick()
			while not promptClicked and tick() - startTime < 1 do
				if
					not Workspace:FindFirstChild("BankRobbery") or not Workspace.BankRobbery:FindFirstChild("BankCash")
				then
					if connection then
						connection:Disconnect()
					end
					if mode == "活跃" then
						teleportToHideSpot()
					end
					return false
				end
				fireproximityprompt(targetPrompt)
				wait(0.1)
			end
			if connection then
				connection:Disconnect()
			end
			if promptClicked then
				return true
			else
				return false
			end
		else
			return false
		end
	end
	function teleportBack()
		stopMonitoring()
		if originalPosition then
			local character = player.Character
			if character then
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart then
					humanoidRootPart.CFrame = CFrame.new(originalPosition)
					return true
				end
			end
		else
			return false
		end
	end
	function executeBankRobbery()
		while true do
			if not checkAnyTargetExists() then
				teleportToHideSpot()
				task.wait(5)
			else
				if teleportToBankCash() then
					wait()
					for i = 1, 520 do
						if
							not Workspace:FindFirstChild("BankRobbery")
							or not Workspace.BankRobbery:FindFirstChild("BankCash")
						then
							if mode == "活跃" then
								teleportToHideSpot()
							end
							break
						end
						autoInteractPrompt()
						wait()
					end
					if mode == "活跃" then
						teleportToHideSpot()
					end
				else
					stopMonitoring()
				end
			end
			task.wait(1)
		end
	end
	Main:Toggle({
		Title = "自动抢银行",
		Default = false,
		Callback = function(Value)
			if Value then
				if not player.Character then
					player.CharacterAdded:Wait()
				end
				task.spawn(executeBankRobbery)
			else
				stopMonitoring()
			end
		end,
	})
	autoATMCashCombo = false
	Main:Toggle({
		Title = "自动ATM",
		Value = false,
		Callback = function(state)
			autoATMCashCombo = state
			if state then
				storeOriginalPosition("AutoATM")
				isAnyFunctionActive = true
				currentActiveTask = task.spawn(function()
					while autoATMCashCombo do
						local ATMsFolder = Workspace:FindFirstChild("ATMs")
						local hasActiveATM = false
						if ATMsFolder then
							for _, atm in pairs(ATMsFolder:GetChildren()) do
								if not autoATMCashCombo then
									break
								end
								if atm:IsA("Model") then
									local hp = atm:GetAttribute("health")
									if hp ~= 0 then
										hasActiveATM = true
										for _, part in pairs(atm:GetChildren()) do
											if part.Name == "Main" and part:IsA("BasePart") then
												fastTeleport(CFrame.new(part.Position))
												task.wait(0.1)
												atm:SetAttribute("health", 0)
												break
											end
										end
										task.wait(0.3)
									end
								end
							end
						end
						if hasActiveATM then
							task.wait(1)
							for _, part in pairs(workspace.Game.Entities.CashBundle:GetDescendants()) do
								if not autoATMCashCombo then
									break
								end
								if part:IsA("BasePart") and part.Size == Vector3.new(2, 0.2499999850988388, 1) then
									fastTeleport(CFrame.new(part.Position))
									task.wait(0.1)
								end
							end
						else
							returnToSafePosition("AutoATM")
							while autoATMCashCombo do
								local ATMsFolder = Workspace:FindFirstChild("ATMs")
								local foundNewATM = false
								if ATMsFolder then
									for _, atm in pairs(ATMsFolder:GetChildren()) do
										local hp = atm:GetAttribute("health")
										if hp ~= 0 then
											foundNewATM = true
											break
										end
									end
								end
								if foundNewATM then
									break
								end
								task.wait(1)
							end
						end
						task.wait(0.5)
					end
				end)
			else
				returnToSafePosition("AutoATM")
			end
		end,
	})
	local treasureFarmEnabled = false
	Main:Toggle({
		Title = "自动海盗宝藏",
		Value = false,
		Callback = function(state)
			treasureFarmEnabled = state
			if state then
				storeOriginalPosition("TreasureFarm")
				isAnyFunctionActive = true
				currentActiveTask = task.spawn(function()
					local v3item = require(game:GetService("ReplicatedStorage").devv).load("v3item")
					while treasureFarmEnabled do
						local equippedItem = v3item.inventory.getEquippedItem()
						if equippedItem and equippedItem.name == "Treasure Map" then
							local foundTreasure = false
							for _, treasure in pairs(Workspace.Game.Local.Debris:GetChildren()) do
								if not treasureFarmEnabled then
									break
								end
								if treasure.Name == "TreasureMarker" then
									foundTreasure = true
									fastTeleport(CFrame.new(treasure.Position))
									task.wait(0.1)
									local prompt = treasure:FindFirstChild("ProximityPrompt", true)
									if prompt then
										fireproximityprompt(prompt)
									end
									task.wait(0.5)
								end
							end
							if not foundTreasure then
								returnToSafePosition("TreasureFarm")
								while treasureFarmEnabled do
									local hasNewTreasure = false
									for _, treasure in pairs(Workspace.Game.Local.Debris:GetChildren()) do
										if treasure.Name == "TreasureMarker" then
											hasNewTreasure = true
											break
										end
									end
									if hasNewTreasure then
										break
									end
									task.wait(1)
								end
							end
						else
							returnToSafePosition("TreasureFarm")
						end
						task.wait(1)
					end
				end)
			else
				returnToSafePosition("TreasureFarm")
			end
		end,
	})
	local airdropAutoEnabled = false
	Main:Toggle({
		Title = "自动空投",
		Value = false,
		Callback = function(state)
			airdropAutoEnabled = state
			if state then
				storeOriginalPosition("Airdrop")
				isAnyFunctionActive = true
				currentActiveTask = task.spawn(function()
					while airdropAutoEnabled do
						local foundAirdrop = false
						local airdrops = Workspace.Game.Airdrops:GetChildren()
						for _, airdrop in pairs(airdrops) do
							if not airdropAutoEnabled then
								break
							end
							if
								airdrop:FindFirstChild("Airdrop") and airdrop.Airdrop:FindFirstChild("ProximityPrompt")
							then
								foundAirdrop = true
								local prompt = airdrop.Airdrop.ProximityPrompt
								prompt.RequiresLineOfSight = false
								prompt.HoldDuration = 0
								fastTeleport(CFrame.new(airdrop.Airdrop.Position))
								task.wait(0.1)
								for i = 1, 10 do
									fireproximityprompt(prompt)
									task.wait(0.02)
								end
								break
							end
						end
						if not foundAirdrop then
							returnToSafePosition("Airdrop")
							while airdropAutoEnabled do
								local hasNewAirdrop = false
								for _, airdrop in pairs(Workspace.Game.Airdrops:GetChildren()) do
									if
										airdrop:FindFirstChild("Airdrop")
										and airdrop.Airdrop:FindFirstChild("ProximityPrompt")
									then
										hasNewAirdrop = true
										break
									end
								end
								if hasNewAirdrop then
									break
								end
								task.wait(1)
							end
						else
							task.wait(0.5)
							returnToSafePosition("Airdrop")
						end
						task.wait(0.5)
					end
				end)
			else
				returnToSafePosition("Airdrop")
			end
		end,
	})
	setting = setting or {}
	setting.minMoney = 250
	setting.autoMoney = false
	Main:Section({ Title = "捡钱设置", Icon = "settings" })
	Main:Toggle({
		Title = "自动捡钱",
		Default = false,
		Callback = function(Value)
			setting.autoMoney = Value
			if Value then
				storeOriginalPosition("AutoMoney")
				isAnyFunctionActive = true
				currentActiveTask = task.spawn(function()
					while setting.autoMoney do
						local foundMoney = false
						local moneyEntities = workspace.Game.Entities.CashBundle:GetChildren()
						for _, moneyPart in pairs(moneyEntities) do
							if not setting.autoMoney then
								break
							end
							local moneyValue = moneyPart:FindFirstChildWhichIsA("IntValue")
							if moneyValue and moneyValue.Value >= setting.minMoney then
								foundMoney = true
								fastTeleport(CFrame.new(moneyPart.Position))
								task.wait(0.1)
							end
						end
						if not foundMoney then
							returnToSafePosition("AutoMoney")
							while setting.autoMoney do
								local hasNewMoney = false
								local moneyEntities = workspace.Game.Entities.CashBundle:GetChildren()
								for _, moneyPart in pairs(moneyEntities) do
									local moneyValue = moneyPart:FindFirstChildWhichIsA("IntValue")
									if moneyValue and moneyValue.Value >= setting.minMoney then
										hasNewMoney = true
										break
									end
								end
								if hasNewMoney then
									break
								end
								task.wait(1)
							end
						end
						task.wait(0.5)
					end
				end)
			else
				returnToSafePosition("AutoMoney")
			end
		end,
	})
	Main:Slider({
		Title = "最低钱数设置",
		Value = { Min = 250, Max = 1000, Default = 250 },
		Callback = function(Value)
			setting.minMoney = Value
		end,
	})
	Main:Section({ Title = "售卖功能", Icon = "settings" })
	local Signal = require(game:GetService("ReplicatedStorage").devv).load("Signal")
	local v3item = require(game:GetService("ReplicatedStorage").devv).load("v3item")
	autoSellEnabled = false
	autoSellConnection = nil
	Main:Toggle({
		Title = "自动售卖全部物品",
		Default = false,
		Callback = function(Value)
			autoSellEnabled = Value
			if Value then
				autoSellConnection = task.spawn(function()
					while autoSellEnabled do
						for _, itemData in pairs(v3item.inventory.items) do
							if not autoSellEnabled then
								break
							end
							Signal.FireServer("equip", itemData.guid)
							Signal.FireServer("sellItem", itemData.guid)
							task.wait(0.05)
						end
						task.wait(1)
					end
				end)
			elseif autoSellConnection then
				task.cancel(autoSellConnection)
				autoSellConnection = nil
			end
		end,
	})
	local bulkSellEnabled = false
	Main:Toggle({
		Title = "批量销售物品",
		Desc = "当物品超过20个时自动全部销售",
		Value = false,
		Callback = function(state)
			bulkSellEnabled = state
			if state then
				task.spawn(function()
					while bulkSellEnabled do
						if v3item.inventory.ordered and #v3item.inventory.ordered > 20 then
							for _, itemGuid in pairs(v3item.inventory.ordered) do
								Signal.FireServer("sellItem", itemGuid)
								task.wait(0.05)
							end
						end
						task.wait(1)
					end
				end)
			end
		end,
	})
	local blackMarketEnabled = false
	Main:Toggle({
		Title = "自动黑市销售",
		Desc = "自动在黑市销售装备的物品",
		Value = false,
		Callback = function(state)
			blackMarketEnabled = state
			if state then
				task.spawn(function()
					local sellableItems = {
						"Dark Matter Gem",
						"Void Gem",
						"Diamond Ring",
						"Diamond",
						"Rollie",
						"Watch",
						"Glock 18",
						"AR-15",
						"Amethyst",
						"Topaz",
						"Emerald",
						"Gold Bar",
						"Sapphire",
						"Ruby",
						"Emerald Ring",
						"Topaz Ring",
						"Amethyst Ring",
						"Sapphire Ring",
						"Ruby Ring",
						"AK-47",
						"Glock",
						"Raygun",
						"Gold AK-47",
						"Gold Deagle",
						"AS Val",
						"AUG",
						"Acid Gun",
						"P90",
						"RPK",
						"Sawn Off",
						"Scar L",
						"Saiga 12",
						"Tommy Gun",
						"Double Barrel",
						"Deagle",
						"Dragunov",
						"Flamethrower",
						"M249 SAW",
						"MP7",
						"Minigun",
						"M4A1",
						"Barrett M107",
						"Gravity Gun",
						"Seashell",
						"Blue Seashell",
						"Purple Seashell",
					}
					while blackMarketEnabled do
						local equippedItem = v3item.inventory.getEquippedItem()
						if equippedItem then
							for _, itemName in pairs(sellableItems) do
								if equippedItem.name == itemName then
									local dealer = Workspace.BlackMarket.Dealer.Dealer
									if dealer and dealer:FindFirstChild("ProximityPrompt") then
										fireproximityprompt(dealer.ProximityPrompt)
									end
									break
								end
							end
						end
						task.wait(0.5)
					end
				end)
			end
		end,
	})
	Main:Section({ Title = "打开功能", Icon = "settings" })
	local autoOpenLuckyBlocks = false
	local luckyBlockItems = { "Green Lucky Block", "Orange Lucky Block", "Purple Lucky Block" }
	Main:Toggle({
		Title = "自动开幸运方块",
		Default = false,
		Callback = function(Value)
			autoOpenLuckyBlocks = Value
			if Value then
				task.spawn(function()
					while autoOpenLuckyBlocks do
						for _, itemData in pairs(v3item.inventory.items) do
							if not autoOpenLuckyBlocks then
								break
							end
							if table.find(luckyBlockItems, itemData.name) then
								Signal.FireServer("equip", itemData.guid)
								task.wait(0.1)
								Signal.FireServer("useConsumable", itemData.guid)
								Signal.FireServer("removeItem", itemData.guid)
								break
							end
						end
						task.wait(0.5)
					end
				end)
			end
		end,
	})
	local autoOpenMaterialBoxes = false
	local materialBoxItems = { "Electronics", "Weapon Parts" }
	Main:Toggle({
		Title = "自动开材料盒",
		Default = false,
		Callback = function(Value)
			autoOpenMaterialBoxes = Value
			if Value then
				task.spawn(function()
					while autoOpenMaterialBoxes do
						for _, itemData in pairs(v3item.inventory.items) do
							if not autoOpenMaterialBoxes then
								break
							end
							if table.find(materialBoxItems, itemData.name) then
								Signal.FireServer("equip", itemData.guid)
								task.wait(0.1)
								Signal.FireServer("useConsumable", itemData.guid)
								Signal.FireServer("removeItem", itemData.guid)
								break
							end
						end
						task.wait(0.5)
					end
				end)
			end
		end,
	})
	CasePurchase = Tabs.gn:Tab({ Title = "皮肤箱子", Icon = "shopping-bag" })
	CasePurchase:Section({ Title = "箱子功能", Icon = "shopping-bag" })
	pcall(function()
		casesList = {}
		local skins = require(game:GetService("ReplicatedStorage").devv).load("skins")
		for caseName, caseData in pairs(skins.cases) do
			if caseData.cashPrice or caseData.candyPrice or caseData.gingerbreadPrice then
				table.insert(casesList, caseName)
			end
		end
		selectedCase = casesList[1]
		selectedOpenCase = casesList[1]
		autoOpenSelected = false
		autoBuySelected = false
		autoOpenAll = false
		CasePurchase:Dropdown({
			Title = "选择要购买的箱子",
			Values = casesList,
			Callback = function(Value)
				selectedCase = Value
			end,
		})
		CasePurchase:Button({
			Title = "购买一次选中箱子",
			Callback = function()
				local Signal = require(game:GetService("ReplicatedStorage").devv).load("Signal")
				Signal.InvokeServer("buyCases", selectedCase, 1)
			end,
		})
		CasePurchase:Toggle({
			Title = "自动购买选中箱子",
			Value = false,
			Callback = function(state)
				autoBuySelected = state
				if state then
					task.spawn(function()
						local Signal = require(game:GetService("ReplicatedStorage").devv).load("Signal")
						while autoBuySelected do
							Signal.InvokeServer("buyCases", selectedCase, 1)
							task.wait(0.5)
						end
					end)
				end
			end,
		})
		CasePurchase:Dropdown({
			Title = "选择要开启的箱子",
			Values = casesList,
			Callback = function(Value)
				selectedOpenCase = Value
			end,
		})
		CasePurchase:Toggle({
			Title = "自动开启选中箱子",
			Value = false,
			Callback = function(state)
				autoOpenSelected = state
				if state then
					task.spawn(function()
						local Signal = require(game:GetService("ReplicatedStorage").devv).load("Signal")
						local state = require(game:GetService("ReplicatedStorage").devv).load("state")
						while autoOpenSelected do
							local ownedCount = state.data.ownedCases[selectedOpenCase] or 0
							if ownedCount > 0 then
								Signal.InvokeServer("openCase", selectedOpenCase)
								task.wait(0.5)
							else
								task.wait(1)
							end
						end
					end)
				end
			end,
		})
		CasePurchase:Toggle({
			Title = "自动开全部箱子",
			Value = false,
			Callback = function(state)
				autoOpenAll = state
				if state then
					task.spawn(function()
						local Signal = require(game:GetService("ReplicatedStorage").devv).load("Signal")
						local state = require(game:GetService("ReplicatedStorage").devv).load("state")
						while autoOpenAll do
							for caseName, ownedCount in pairs(state.data.ownedCases or {}) do
								if ownedCount > 0 and not autoOpenSelected then
									Signal.InvokeServer("openCase", caseName)
									task.wait(0.3)
								end
							end
							task.wait(1)
						end
					end)
				end
			end,
		})
	end)
	RiskyTab = Tabs.gn:Tab({ Title = "数据修改", Icon = "users" })
	pcall(function()
		RiskyTab:Section({ Title = "自定义动画", Icon = "activity" })
		animationList = {}
		for _, anim in pairs(ReplicatedStorage.Anims:GetChildren()) do
			table.insert(animationList, anim.Name)
		end
		table.sort(animationList)
		local selectedAnimation = ""
		RiskyTab:Dropdown({
			Title = "选择动画",
			Desc = "选择要应用的动画",
			Values = animationList,
			Value = "",
			Callback = function(value)
				selectedAnimation = value
				if value and value ~= "" then
					local animateScript = LocalPlayer.Character:WaitForChild("Animate")
					local animation = ReplicatedStorage.Anims[value]
					if animateScript and animation then
						animateScript.idle.Animation1.AnimationId = animation.AnimationId
						animateScript.idle.Animation2.AnimationId = animation.AnimationId
						local walkAnim = animateScript.walk:FindFirstChildWhichIsA("Animation")
						if walkAnim then
							walkAnim.AnimationId = animation.AnimationId
						end
						local runAnim = animateScript.run:FindFirstChildWhichIsA("Animation")
						if runAnim then
							runAnim.AnimationId = animation.AnimationId
						end
						local jumpAnim = animateScript.jump:FindFirstChildWhichIsA("Animation")
						if jumpAnim then
							jumpAnim.AnimationId = animation.AnimationId
						end
						local swimAnim = animateScript.swim:FindFirstChildWhichIsA("Animation")
						if swimAnim then
							swimAnim.AnimationId = animation.AnimationId
						end
						local climbAnim = animateScript.climb:FindFirstChildWhichIsA("Animation")
						if climbAnim then
							climbAnim.AnimationId = animation.AnimationId
						end
						local swimIdleAnim = animateScript.swimidle:FindFirstChildWhichIsA("Animation")
						if swimIdleAnim then
							swimIdleAnim.AnimationId = animation.AnimationId
						end
						local fallAnim = animateScript.fall:FindFirstChildWhichIsA("Animation")
						if fallAnim then
							fallAnim.AnimationId = animation.AnimationId
						end
						WindUI:Notify({
							Title = "动画设置",
							Content = "已应用 " .. value .. " 动画",
							Duration = 3,
							Icon = "check",
						})
					end
				end
			end,
		})
		RiskyTab:Section({ Title = "服装获取", Icon = "user" })
		RiskyTab:Button({
			Title = "警察制服",
			Desc = "自动获取警察制服和帽子",
			Callback = function()
				local originalCFrame = HumanoidRootPart.CFrame
				for _, furniture in pairs(Workspace.ServerFurniture:GetDescendants()) do
					if furniture:IsA("Model") and furniture:GetAttribute("furnitureName") == "PoliceUniform" then
						HumanoidRootPart.CFrame = furniture.PrimaryPart.CFrame
						task.wait(0.6)
						if furniture.Handle and furniture.Handle:FindFirstChild("ProximityPrompt") then
							fireproximityprompt(furniture.Handle.ProximityPrompt)
						end
						break
					end
				end
				task.wait(0.2)
				HumanoidRootPart.CFrame = originalCFrame
				for _, furniture in pairs(Workspace.ServerFurniture:GetDescendants()) do
					if furniture:IsA("Model") and furniture:GetAttribute("furnitureName") == "PoliceHat" then
						HumanoidRootPart.CFrame = furniture.PrimaryPart.CFrame
						task.wait(0.6)
						if furniture.Hitbox and furniture.Hitbox:FindFirstChild("ProximityPrompt") then
							fireproximityprompt(furniture.Hitbox.ProximityPrompt)
						end
						break
					end
				end
				HumanoidRootPart.CFrame = originalCFrame
				WindUI:Notify({
					Title = "服装获取",
					Content = "已获取警察制服",
					Duration = 3,
					Icon = "check",
				})
			end,
		})
		RiskyTab:Button({
			Title = "小丑帽子",
			Desc = "自动获取小丑帽子",
			Callback = function()
				local originalCFrame = HumanoidRootPart.CFrame
				for _, furniture in pairs(Workspace.ServerFurniture:GetDescendants()) do
					if furniture:GetAttribute("furnitureName") == "Clown" then
						HumanoidRootPart.CFrame = furniture.WorldPivot * CFrame.new(0, 0, 3)
						task.wait(0.7)
						if furniture.Hitbox and furniture.Hitbox:FindFirstChild("ProximityPrompt") then
							fireproximityprompt(furniture.Hitbox.ProximityPrompt)
						end
						break
					end
				end
				HumanoidRootPart.CFrame = originalCFrame
				WindUI:Notify({
					Title = "服装获取",
					Content = "已获取小丑帽子",
					Duration = 3,
					Icon = "check",
				})
			end,
		})
	end)
	Main:Section({ Title = "物品功能", Icon = "settings" })
	local autoCraftEnabled = false
	Main:Toggle({
		Title = "自动制作萝莉",
		Default = false,
		Callback = function(Value)
			autoCraftEnabled = Value
			if Value then
				task.spawn(function()
					while autoCraftEnabled do
						Signal.InvokeServer("beginCraft", "RollieCraft")
						task.wait(1)
					end
				end)
			end
		end,
	})
	local autoClaimEnabled = false
	Main:Toggle({
		Title = "自动领取萝莉",
		Default = false,
		Callback = function(Value)
			autoClaimEnabled = Value
			if Value then
				task.spawn(function()
					while autoClaimEnabled do
						Signal.InvokeServer("claimCraft", "RollieCraft")
						task.wait(1)
					end
				end)
			end
		end,
	})
	local autoStoreGems = false
	Main:Toggle({
		Title = "自动存放珠宝到家用珠宝柜",
		Desc = "需要有房子和珠宝柜",
		Default = false,
		Callback = function(Value)
			autoStoreGems = Value
			if Value then
				task.spawn(function()
					while autoStoreGems do
						for _, v in pairs(workspace.HousingPlots:GetDescendants()) do
							if not autoStoreGems then
								break
							end
							if
								v:IsA("ProximityPrompt")
								and (v.ActionText == "Add Gem" or v.ActionText == "Equip a Gem")
							then
								local houseid = v.Parent.Parent.Name
								local hitid = v.Parent.Name
								for _, item in pairs(v3item.inventory.items) do
									if
										item.name == "Diamond"
										or item.name == "Rollie"
										or item.name == "Dark Matter Gem"
										or item.name == "Diamond Ring"
										or item.name == "Void Gem"
									then
										Signal.FireServer("equip", item.guid)
										Signal.FireServer("updateGemDisplay", houseid, hitid, item.guid)
										task.wait(0.1)
									end
								end
							end
						end
						task.wait(2)
					end
				end)
			end
		end,
	})
	local autoRentHouse = false
	Main:Toggle({
		Title = "自动租用房屋",
		Default = false,
		Callback = function(Value)
			autoRentHouse = Value
			if Value then
				task.spawn(function()
					while autoRentHouse do
						for _, v in pairs(workspace.HousingPlots:GetChildren()) do
							if not autoRentHouse then
								break
							end
							if not v:GetAttribute("Owner") then
								Signal.InvokeServer("rentHouse", v)
								break
							end
						end
						task.wait(2)
					end
				end)
			end
		end,
	})
	local autoClaimRewardsEnabled = false
	Main:Toggle({
		Title = "自动领取奖励",
		Default = false,
		Callback = function(Value)
			autoClaimRewardsEnabled = Value
			if Value then
				task.spawn(function()
					while autoClaimRewardsEnabled do
						for day = 1, 12 do
							Signal.InvokeServer("claimDailyReward", day)
							task.wait(0.05)
						end
						for tier = 1, 3 do
							for level = 1, 6 do
								Signal.InvokeServer("claimPlaytimeReward", tier, level)
								task.wait(0.05)
							end
						end
						task.wait(60)
					end
				end)
			end
		end,
	})
	local function priorityManager()
		task.spawn(function()
			while true do
				if autoATMCashCombo and Workspace:FindFirstChild("ATMs") then
					for _, atm in pairs(Workspace.ATMs:GetChildren()) do
						if atm:GetAttribute("health") ~= 0 then
							local funcName = currentActiveTask and "PriorityATM" or "ATM"
							storeOriginalPosition(funcName)
							break
						end
					end
				end
				task.wait(1)
			end
		end)
	end
	priorityManager()
	local CollectTab = Tabs.gn:Tab({ Title = "物品功能", Icon = "package" })
	setting = {
		collect = {
			autocl = false,
			autobs = false,
			autohk = false,
			automn = false,
			autodj = false,
			autojt = false,
			autoqq = false,
			autoluck = false,
			autoprecious = false,
			autobluekey = false,
			autovehicle = false,
			autoweapon = false,
		},
	}
	itemCategories = {
		materials = { "Electronics", "Weapon Parts" },
		gems = {
			"Amethyst",
			"Sapphire",
			"Emerald",
			"Topaz",
			"Ruby",
			"Diamond Ring",
			"Rollie",
			"Gold Bar",
			"Golden Rose",
			"Diamond",
			"Dark Matter Gem",
			"Void Gem",
			"Requirements",
		},
		keycards = { "Military Armory Keycard", "Blue Keycard" },
		printers = { "Money Printer" },
		nukes = { "Suitcase Nuke", "Nuke Launcher", "Easter Basket" },
		balloons = {
			"Bunny Balloon",
			"Ghost Balloon",
			"Clover Balloon",
			"Bat Balloon",
			"Gold Clover Balloon",
			"Black Rose",
			"Heart Balloon",
		},
		candy = { "Blue Candy Cane", "Candy Cane" },
		luckyBlocks = { "Green Lucky Block", "Orange Lucky Block", "Purple Lucky Block" },
		vehicles = { "Car", "Helicopter" },
		weapons = { "RPG", "Scar L", "AS Val", "FN FAL", "P90", "Barrett M107", "AWP", "M249 SAW" },
	}
	local activeCollections = {}
	local heartbeats = {}
	local originalPosition = nil
	local isCollecting = false
	local lastCollectionTime = 0
	local collectionCooldown = 0.2
	function stopAllHeartbeats()
		for name, connection in pairs(heartbeats) do
			if connection then
				connection:Disconnect()
			end
		end
		heartbeats = {}
		isCollecting = false
		originalPosition = nil
	end
	function collectItemCategory(categoryName, itemList)
		if not setting.collect[categoryName] then
			return false
		end
		local Players = game:GetService("Players")
		local localPlayer = Players.LocalPlayer
		local character = localPlayer.Character
		if not character then
			return false
		end
		local rootPart = character:FindFirstChild("HumanoidRootPart")
		if not rootPart then
			return false
		end
		local foundItem = false
		for _, l in pairs(game:GetService("Workspace").Game.Entities.ItemPickup:GetChildren()) do
			for _, v in pairs(l:GetChildren()) do
				if v:IsA("MeshPart") or v:IsA("Part") then
					for _, e in pairs(v:GetChildren()) do
						if e:IsA("ProximityPrompt") then
							for _, itemName in ipairs(itemList) do
								if e.ObjectText == itemName then
									if not originalPosition then
										originalPosition = rootPart.CFrame
									end
									local itemCFrame = v.CFrame
									rootPart.CFrame = itemCFrame * CFrame.new(0, 2, 0)
									e.RequiresLineOfSight = false
									e.HoldDuration = 0
									for i = 1, 5 do
										fireproximityprompt(e)
										task.wait(0.01)
									end
									foundItem = true
									break
								end
							end
							if foundItem then
								break
							end
						end
					end
					if foundItem then
						break
					end
				end
			end
			if foundItem then
				break
			end
		end
		return foundItem
	end
	function collectAllEnabledItems()
		if tick() - lastCollectionTime < collectionCooldown then
			return
		end
		lastCollectionTime = tick()
		local anyItemFound = false
		if setting.collect.autocl then
			anyItemFound = collectItemCategory("autocl", itemCategories.materials) or anyItemFound
		end
		if setting.collect.autobs then
			anyItemFound = collectItemCategory("autobs", itemCategories.gems) or anyItemFound
		end
		if setting.collect.autohk then
			anyItemFound = collectItemCategory("autohk", itemCategories.keycards) or anyItemFound
		end
		if setting.collect.automn then
			anyItemFound = collectItemCategory("automn", itemCategories.printers) or anyItemFound
		end
		if setting.collect.autodj then
			anyItemFound = collectItemCategory("autodj", itemCategories.nukes) or anyItemFound
		end
		if setting.collect.autoqq then
			anyItemFound = collectItemCategory("autoqq", itemCategories.balloons) or anyItemFound
		end
		if setting.collect.autocc or setting.collect.autoblue then
			local candyItems = {}
			if setting.collect.autocc then
				table.insert(candyItems, "Candy Cane")
			end
			if setting.collect.autoblue then
				table.insert(candyItems, "Blue Candy Cane")
			end
			anyItemFound = collectItemCategory("autoblue", candyItems) or anyItemFound
		end
		if setting.collect.autoluck then
			anyItemFound = collectItemCategory("autoluck", itemCategories.luckyBlocks) or anyItemFound
		end
		if setting.collect.autoprecious then
			anyItemFound = collectItemCategory("autoprecious", itemCategories.gems) or anyItemFound
		end
		if setting.collect.autobluekey then
			anyItemFound = collectItemCategory("autobluekey", itemCategories.keycards) or anyItemFound
		end
		if setting.collect.autovehicle then
			anyItemFound = collectItemCategory("autovehicle", itemCategories.vehicles) or anyItemFound
		end
		if setting.collect.autoweapon then
			anyItemFound = collectItemCategory("autoweapon", itemCategories.weapons) or anyItemFound
		end
		if not anyItemFound and originalPosition then
			local character = game:GetService("Players").LocalPlayer.Character
			if character and character:FindFirstChild("HumanoidRootPart") then
				character.HumanoidRootPart.CFrame = originalPosition
				originalPosition = nil
			end
		end
	end
	function setupHeartbeat(collectionName, enabled)
		if enabled then
			if not heartbeats[collectionName] then
				heartbeats[collectionName] = game:GetService("RunService").Heartbeat:Connect(collectAllEnabledItems)
			end
		else
			if heartbeats[collectionName] then
				heartbeats[collectionName]:Disconnect()
				heartbeats[collectionName] = nil
			end
			local anyActive = false
			for _, v in pairs(setting.collect) do
				if v then
					anyActive = true
					break
				end
			end
			if not anyActive then
				stopAllHeartbeats()
			end
		end
	end
	CollectTab:Section({ Title = "拾取物品", Icon = "box" })
	CollectTab:Toggle({
		Title = "自动捡材料",
		Default = false,
		Callback = function(Value)
			setting.collect.autocl = Value
			setupHeartbeat("autocl", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡珠宝",
		Default = false,
		Callback = function(Value)
			setting.collect.autobs = Value
			setupHeartbeat("autobs", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡钥匙卡",
		Default = false,
		Callback = function(Value)
			setting.collect.autohk = Value
			setting.collect.autobluekey = Value
			setupHeartbeat("autohk", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡钞票打印机",
		Default = false,
		Callback = function(Value)
			setting.collect.automn = Value
			setupHeartbeat("automn", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡核弹类物品",
		Default = false,
		Callback = function(Value)
			setting.collect.autodj = Value
			setupHeartbeat("autodj", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡气球玫瑰",
		Default = false,
		Callback = function(Value)
			setting.collect.autoqq = Value
			setupHeartbeat("autoqq", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡糖果棒",
		Default = false,
		Callback = function(Value)
			setting.collect.autocc = Value
			setting.collect.autoblue = Value
			setupHeartbeat("autocc", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡幸运方块",
		Default = false,
		Callback = function(Value)
			setting.collect.autoluck = Value
			setupHeartbeat("autoluck", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡贵重物品",
		Default = false,
		Callback = function(Value)
			setting.collect.autoprecious = Value
			setupHeartbeat("autoprecious", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡载具",
		Default = false,
		Callback = function(Value)
			setting.collect.autovehicle = Value
			setupHeartbeat("autovehicle", Value)
		end,
	})
	CollectTab:Toggle({
		Title = "自动捡贵重枪支",
		Default = false,
		Callback = function(Value)
			setting.collect.autoweapon = Value
			setupHeartbeat("autoweapon", Value)
		end,
	})
	local Main = Tabs.gn:Tab({Title = "透视功能", Icon = "eye"})

Main:Section({Title = "透视功能"})

Main:Toggle({
    Title = "显示名字血量",
    Value = false,
    Callback = function(enableESP)
    if enableESP then local function ApplyESP(v)if v.Character and v.Character:FindFirstChildOfClass'Humanoid' then v.Character.Humanoid.NameDisplayDistance=9e9 v.Character.Humanoid.NameOcclusion="NoOcclusion" v.Character.Humanoid.HealthDisplayDistance=9e9 v.Character.Humanoid.HealthDisplayType="AlwaysOn" v.Character.Humanoid.Health=v.Character.Humanoid.Health end end local Players=game:GetService("Players")local RunService=game:GetService("RunService")for i,v in pairs(Players:GetPlayers())do ApplyESP(v)v.CharacterAdded:Connect(function()task.wait(0.33)ApplyESP(v)end)end Players.PlayerAdded:Connect(function(v)ApplyESP(v)v.CharacterAdded:Connect(function()task.wait(0.33)ApplyESP(v)end)end)local espConnection=RunService.Heartbeat:Connect(function()for i,v in pairs(Players:GetPlayers())do if v.Character and v.Character:FindFirstChildOfClass'Humanoid' then v.Character.Humanoid.NameDisplayDistance=9e9 v.Character.Humanoid.NameOcclusion="NoOcclusion" v.Character.Humanoid.HealthDisplayDistance=9e9 v.Character.Humanoid.HealthDisplayType="AlwaysOn" end end end)_G.ESPConnection=espConnection else if _G.ESPConnection then _G.ESPConnection:Disconnect()_G.ESPConnection=nil end local Players=game:GetService("Players")for i,v in pairs(Players:GetPlayers())do if v.Character and v.Character:FindFirstChildOfClass'Humanoid' then v.Character.Humanoid.NameDisplayDistance=100 v.Character.Humanoid.NameOcclusion="OccludeAll" v.Character.Humanoid.HealthDisplayDistance=100 v.Character.Humanoid.HealthDisplayType="DisplayWhenDamaged" end end end
    end
})
	local Main = Tabs.gn:Tab({ Title = "美化功能", Icon = "box" })
	Main:Section({ Title = "免费枪皮", Icon = "swords" })
	Main:Dropdown({
		Title = "选择一个皮肤",
		Values = {
			"烟火",
			"虚空",
			"纯金",
			"暗物质",
			"反物质",
			"神秘",
			"虚空神秘",
			"战术",
			"纯金战术",
			"白未来",
			"黑未来",
			"圣诞未来",
			"礼物包装",
			"猩红",
			"收割者",
			"虚空收割者",
			"圣诞玩具",
			"荒地",
			"隐形",
			"像素",
			"钻石像素",
			"黄金零下",
			"绿水晶",
			"生物",
			"樱花",
			"精英",
			"黑樱花",
			"彩虹激光",
			"蓝水晶",
			"紫水晶",
			"红水晶",
			"零下",
			"虚空射线",
			"冰冻钻石",
			"虚空梦魇",
			"金雪",
			"爱国者",
			"MM2",
			"声望",
			"酷化",
			"蒸汽",
			"海盗",
			"玫瑰",
			"黑玫瑰",
			"激光",
			"烟花",
			"诅咒背瓜",
			"大炮",
			"财富",
			"黄金大炮",
			"四叶草",
			"自由",
			"黑曜石",
			"赛博朋克",
		},
		Value = "烟火",
		Callback = function(Value)
			if Value == "烟火" then
				skinsec = "Sparkler"
			elseif Value == "虚空" then
				skinsec = "Void"
			elseif Value == "纯金" then
				skinsec = "Solid Gold"
			elseif Value == "暗物质" then
				skinsec = "Dark Matter"
			elseif Value == "反物质" then
				skinsec = "Anti Matter"
			elseif Value == "神秘" then
				skinsec = "Hystic"
			elseif Value == "虚空神秘" then
				skinsec = "Void Mystic"
			elseif Value == "战术" then
				skinsec = "Tactical"
			elseif Value == "纯金战术" then
				skinsec = "Solid Gold Tactical"
			elseif Value == "白未来" then
				skinsec = "Future White"
			elseif Value == "黑未来" then
				skinsec = "Future Black"
			elseif Value == "圣诞未来" then
				skinsec = "Christmas Future"
			elseif Value == "礼物包装" then
				skinsec = "Gift Wrapped"
			elseif Value == "猩红" then
				skinsec = "Crimson Blood"
			elseif Value == "收割者" then
				skinsec = "Reaper"
			elseif Value == "虚空收割者" then
				skinsec = "Void Reaper"
			elseif Value == "圣诞玩具" then
				skinsec = "Christmas Toy"
			elseif Value == "荒地" then
				skinsec = "Wasteland"
			elseif Value == "隐形" then
				skinsec = "Invisible"
			elseif Value == "像素" then
				skinsec = "Pixel"
			elseif Value == "钻石像素" then
				skinsec = "Diamond Pixel"
			elseif Value == "黄金零下" then
				skinsec = "Frozen-Gold"
			elseif Value == "绿水晶" then
				skinsec = "Atomic Nature"
			elseif Value == "生物" then
				skinsec = "Biohazard"
			elseif Value == "樱花" then
				skinsec = "Sakura"
			elseif Value == "精英" then
				skinsec = "Elite"
			elseif Value == "黑樱花" then
				skinsec = "Death Blossom-Gold"
			elseif Value == "彩虹激光" then
				skinsec = "Rainbowlaser"
			elseif Value == "蓝水晶" then
				skinsec = "Atomic Water"
			elseif Value == "紫水晶" then
				skinsec = "Atomic Amethyst"
			elseif Value == "红水晶" then
				skinsec = "Atomic Flame"
			elseif Value == "零下" then
				skinsec = "Sub-Zero"
			elseif Value == "虚空射线" then
				skinsec = "Void-Ray"
			elseif Value == "冰冻钻石" then
				skinsec = "Frozen Diamond"
			elseif Value == "虚空梦魇" then
				skinsec = "Void Nightmare"
			elseif Value == "金雪" then
				skinsec = "Golden Snow"
			elseif Value == "爱国者" then
				skinsec = "Patriot"
			elseif Value == "MM2" then
				skinsec = "MM2 Barrett"
			elseif Value == "声望" then
				skinsec = "Prestige Barnett"
			elseif Value == "酷化" then
				skinsec = "Skin Walter"
			elseif Value == "蒸汽" then
				skinsec = "Steampunk"
			elseif Value == "海盗" then
				skinsec = "Pirate"
			elseif Value == "玫瑰" then
				skinsec = "Rose"
			elseif Value == "黑玫瑰" then
				skinsec = "Black Rose"
			elseif Value == "激光" then
				skinsec = "Hyperlaser"
			elseif Value == "烟花" then
				skinsec = "Firework"
			elseif Value == "诅咒背瓜" then
				skinsec = "Cursed Pumpkin"
			elseif Value == "大炮" then
				skinsec = "Cannon"
			elseif Value == "财富" then
				skinsec = "Firework"
			elseif Value == "黄金大炮" then
				skinsec = "Gold Cannon"
			elseif Value == "四叶草" then
				skinsec = "Lucky Clover"
			elseif Value == "自由" then
				skinsec = "Freedom"
			elseif Value == "黑曜石" then
				skinsec = "Obsidian"
			elseif Value == "赛博朋克" then
				skinsec = "Cyberpunk"
			end
		end,
	})
	Main:Toggle({
		Title = "开启美化",
		Value = false,
		Callback = function(start)
			autoskin = start
			if autoskin then
				local it = require(game:GetService("ReplicatedStorage").devv).load("v3item").inventory
				local b1 = require(game:GetService("ReplicatedStorage").devv).load("v3item").inventory.items
				for i, item in next, b1 do
					if item.type == "Gun" then
						it.skinUpdate(item.name, skinsec)
					end
				end
			end
		end,
	})
	Main:Section({ Title = "免费物品", Icon = "swords" })
	local items = {
		"Golden Rose",
		"Black Rose",
		"Dollar Balloon",
		"Bat Balloon",
		"Bunny Balloon",
		"Clover Balloon",
		"Ghost Balloon",
		"Gold Clover Balloon",
		"Heart Balloon",
		"Skull Balloon",
		"Snowflake Balloon",
		"Admin AK-47",
		"Admin Nuke Launcher",
		"Admin RPG",
		"Void Gem",
		"Pulse Rifle",
		"Unusual Money Printer",
		"Money Printer",
		"Trident",
		"NextBot Grenade",
		"El Fuego",
	}
	local itemDisplayNames = {
		["Golden Rose"] = "金玫瑰",
		["Black Rose"] = "黑玫瑰",
		["Dollar Balloon"] = "美元气球",
		["Bat Balloon"] = "蝙蝠气球",
		["Bunny Balloon"] = "兔子气球",
		["Clover Balloon"] = "三叶草气球",
		["Ghost Balloon"] = "幽灵气球",
		["Gold Clover Balloon"] = "金三叶草气球",
		["Heart Balloon"] = "爱心气球",
		["Skull Balloon"] = "骷髅气球",
		["Snowflake Balloon"] = "雪花气球",
		["Admin AK-47"] = "管理员黄金AK-47",
		["Admin Nuke Launcher"] = "管理员核弹发射器",
		["Admin RPG"] = "管理员RPG",
		["Void Gem"] = "虚空宝石",
		["Pulse Rifle"] = "脉冲步枪",
		["Unusual Money Printer"] = "异常印钞机",
		["Money Printer"] = "印钞机",
		["Trident"] = "三叉戟",
		["NextBot Grenade"] = "NextBot手榴弹",
		["El Fuego"] = "烈焰喷射器",
	}
	local itemData = {
		["Bat Balloon"] = {
			name = "Bat Balloon",
			cost = 0,
			unpurchasable = true,
			multiplier = 0.625,
			holdableType = "Balloon",
			canDrop = true,
			dropCooldown = 120,
			permanent = true,
			TPSOffsets = { hold = CFrame.new(0, 0, 0) },
			viewportOffsets = {
				hotbar = { dist = 5.5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, math.pi, 0) },
				ammoHUD = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
			},
		},
		["Bunny Balloon"] = {
			name = "Bunny Balloon",
			cost = 0,
			unpurchasable = true,
			multiplier = 0.61,
			holdableType = "Balloon",
			canDrop = true,
			dropCooldown = 120,
			permanent = true,
			TPSOffsets = { hold = CFrame.new(0, 0, 0) },
			viewportOffsets = {
				hotbar = {
					dist = 4.75,
					offset = CFrame.new(0, -0.25, 0),
					rotoffset = CFrame.Angles(0, 4.71238898038469, 0),
				},
				ammoHUD = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
			},
		},
		["Clover Balloon"] = {
			name = "Clover Balloon",
			cost = 200,
			unpurchasable = true,
			multiplier = 0.625,
			holdableType = "Balloon",
			canDrop = true,
			dropCooldown = 120,
			permanent = true,
			TPSOffsets = { hold = CFrame.new(0, 0, 0) },
			viewportOffsets = {
				hotbar = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
				ammoHUD = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
			},
		},
		["Ghost Balloon"] = {
			name = "Ghost Balloon",
			cost = 0,
			unpurchasable = true,
			multiplier = 0.625,
			holdableType = "Balloon",
			canDrop = true,
			dropCooldown = 120,
			permanent = true,
			TPSOffsets = { hold = CFrame.new(0, 0, 0) },
			viewportOffsets = {
				hotbar = { dist = 3.5, offset = CFrame.new(0, 0.5, 0), rotoffset = CFrame.Angles(0, math.pi, 0) },
				ammoHUD = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
			},
		},
		["Gold Clover Balloon"] = {
			name = "Gold Clover Balloon",
			cost = 250000,
			unpurchasable = true,
			multiplier = 0.6,
			holdableType = "Balloon",
			canDrop = true,
			dropCooldown = 120,
			permanent = true,
			TPSOffsets = { hold = CFrame.new(0, 0, 0) },
			viewportOffsets = {
				hotbar = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
				ammoHUD = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
			},
		},
		["Heart Balloon"] = {
			name = "Heart Balloon",
			cost = 200,
			multiplier = 0.6,
			holdableType = "Balloon",
			unpurchasable = true,
			canDrop = true,
			dropCooldown = 120,
			permanent = true,
			TPSOffsets = { hold = CFrame.new(0, 0, 0) },
			viewportOffsets = {
				hotbar = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
				ammoHUD = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
			},
		},
		["Skull Balloon"] = {
			name = "Skull Balloon",
			cost = 0,
			unpurchasable = true,
			multiplier = 0.625,
			holdableType = "Balloon",
			canDrop = true,
			dropCooldown = 120,
			permanent = true,
			TPSOffsets = { hold = CFrame.new(0, 0, 0) },
			viewportOffsets = {
				hotbar = { dist = 5.5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, -270, 0) },
				ammoHUD = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
			},
		},
		["Snowflake Balloon"] = {
			name = "Snowflake Balloon",
			cost = 0,
			unpurchasable = true,
			multiplier = 0.625,
			holdableType = "Balloon",
			canDrop = true,
			dropCooldown = 120,
			permanent = true,
			TPSOffsets = { hold = CFrame.new(0, 0, 0) },
			viewportOffsets = {
				hotbar = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, (math.pi / 2), 0) },
				ammoHUD = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
			},
		},
		["Golden Rose"] = {
			name = "Golden Rose",
			guid = "golden_rose_" .. tostring(tick()),
			permanent = true,
			canDrop = true,
			dropCooldown = 120,
			multiplier = 0.625,
			holdableType = "Balloon",
			movespeedAdd = 5,
			TPSOffsets = { hold = CFrame.new(0, 0.5, 0) },
			viewportOffsets = {
				hotbar = { dist = 3, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, (math.pi / 2), 0) },
				ammoHUD = {
					dist = 2,
					offset = CFrame.new(-0.1, -0.2, 0),
					rotoffset = CFrame.Angles(0, -1.3744467859455345, 0),
				},
				slotButton = {
					dist = 1,
					offset = CFrame.new(-0.1, -0.2, 0),
					rotoffset = CFrame.Angles(0, (-math.pi / 2), 0),
				},
			},
		},
		["Black Rose"] = {
			name = "Black Rose",
			guid = "black_rose_" .. tostring(tick()),
			permanent = true,
			canDrop = true,
			dropCooldown = 120,
			multiplier = 0.75,
			holdableType = "Balloon",
			movespeedAdd = 12,
			TPSOffsets = { hold = CFrame.new(0, 0.5, 0) },
			viewportOffsets = {
				hotbar = { dist = 3, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, (math.pi / 2), 0) },
				ammoHUD = {
					dist = 2,
					offset = CFrame.new(-0.1, -0.2, 0),
					rotoffset = CFrame.Angles(0, -1.3744467859455345, 0),
				},
				slotButton = {
					dist = 1,
					offset = CFrame.new(-0.1, -0.2, 0),
					rotoffset = CFrame.Angles(0, (-math.pi / 2), 0),
				},
			},
		},
		["Dollar Balloon"] = {
			name = "Dollar Balloon",
			cost = 100000000000,
			unpurchasable = true,
			multiplier = 0.8,
			holdableType = "Balloon",
			movespeedAdd = 8,
			cannotDiscard = true,
			TPSOffsets = { hold = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.pi, 0) },
			viewportOffsets = {
				hotbar = { dist = 4, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
				ammoHUD = { dist = 5, offset = CFrame.new(0, 0, 0), rotoffset = CFrame.Angles(0, 0, 0) },
			},
		},
		["Admin AK-47"] = {
			name = "Admin AK-47",
			modelName = "Gold AK-47",
			subtype = "AK-47",
			adminOnly = true,
			canDrop = false,
			unpurchasable = true,
			damage = 10,
			ammo = 999999999,
			startAmmo = -1,
			maxAmmo = -1,
			firemode = "auto",
			numProjectiles = 8,
			fireDebounce = 0.01,
		},
		["Admin Nuke Launcher"] = {
			name = "Admin Nuke Launcher",
			modelName = "Nuke Launcher",
			subtype = "Nuke Launcher",
			adminOnly = true,
			canDrop = false,
			unpurchasable = true,
			ammo = 99999999,
			startAmmo = -1,
			maxAmmo = -1,
			overrideProjectileProperties = { disableNukeFlash = true },
			reloadTime = 0,
			reloadType = "mag",
			firemode = "auto",
			numProjectiles = 1,
			fireDebounce = 0.2,
		},
		["Admin RPG"] = {
			canDrop = false,
			unpurchasable = true,
			name = "Admin RPG",
			modelName = "RPG",
			subtype = "RPG",
			adminOnly = true,
			ammo = 99999999,
			startAmmo = -1,
			maxAmmo = -1,
			reloadTime = 0,
			reloadType = "mag",
			firemode = "auto",
			numProjectiles = 1,
			fireDebounce = 0.02,
			recoilAdd = 0,
			maxRecoil = 0,
			recoilDiminishFactor = 0,
			recoilFastDiminishFactor = 0,
		},
		["Void Gem"] = {
			name = "Void Gem",
			subtype = "gem",
			maxAmmo = 3,
			adminLimit = 1,
			sellPrice = 25000,
			canDrop = true,
			dropCooldown = 300,
		},
		["Pulse Rifle"] = {
			name = "Pulse Rifle",
			subtype = "Raygun",
			unpurchasable = true,
			damage = 22,
			headshotMultiplier = 1.5,
			ammo = 50,
			startAmmo = -1,
			maxAmmo = -1,
			reloadTime = 3.5,
			reloadType = "mag",
			firemode = "auto",
			numProjectiles = 1,
			fireDebounce = 0.04,
			projectileLength = 20,
			projectileLifetime = 200,
			speedDropoff = 0.04,
			speedMax = 5,
			baseSpread = 3,
			baseAimSpread = 0.8,
			spread = 11,
			aimSpread = 2.4,
			recoilAdd = 0.05,
			maxRecoil = 0.4,
			recoilDiminishFactor = 0.95,
			recoilFastDiminishFactor = 0.85,
		},
		["Unusual Money Printer"] = {
			name = "Unusual Money Printer",
			cost = 500,
			ammo = 1,
			startAmmo = -1,
			maxAmmo = 1,
			hint = { computer = "Click to Place", console = "Click to Place" },
			canDrop = true,
			dropCooldown = 600,
			isConsumable = true,
			TPSOffsets = { hold = CFrame.new(-0.1, 0, -0.75) * CFrame.Angles(0, 0, 0) },
			viewportOffsets = {
				hotbar = { dist = 5, offset = CFrame.new(0, 0.15, 0), rotoffset = CFrame.Angles(0, (-math.pi / 2), 0) },
				ammoHUD = { dist = 3.25, offset = CFrame.new(0, 1, 0), rotoffset = CFrame.Angles(0, (math.pi / 2), 0) },
			},
		},
		["Money Printer"] = {
			name = "Money Printer",
			ammo = 1,
			startAmmo = -1,
			maxAmmo = 1,
			adminLimit = 10,
			hint = { computer = "Click to Place", console = "Click to Place" },
			canDrop = true,
			dropCooldown = 600,
			isConsumable = true,
			permanent = true,
			TPSOffsets = { hold = CFrame.new(-0.1, 0, -0.75) * CFrame.Angles(0, 0, 0) },
			viewportOffsets = {
				hotbar = { dist = 5, offset = CFrame.new(0, 0.15, 0), rotoffset = CFrame.Angles(0, (-math.pi / 2), 0) },
				ammoHUD = { dist = 3.25, offset = CFrame.new(0, 1, 0), rotoffset = CFrame.Angles(0, (-math.pi / 2), 0) },
			},
		},
		["Trident"] = {
			name = "Trident",
			subtype = "RPG",
			unpurchasable = true,
			ammo = 1,
			startAmmo = 12,
			maxAmmo = 12,
			firemode = "semi",
			numProjectiles = 3,
			fireDebounce = 0.5,
			projectileLength = 4,
			projectileLifetime = 1000,
			speedDropoff = 0.04,
			speedMax = 5,
			baseSpread = 5,
			baseAimSpread = 1,
			spread = 10,
			aimSpread = 6,
			recoilAdd = 1,
			maxRecoil = 1.25,
			recoilDiminishFactor = 0.9,
			recoilFastDiminishFactor = 0.66,
		},
		["NextBot Grenade"] = {
			name = "NextBot Grenade",
			isNade = true,
			bounceSFX = "nadeBounce",
			canDrop = true,
			dropCooldown = 600,
			thrownOffset = CFrame.Angles(0, (math.pi / 2), 0),
			ammo = 1,
			startAmmo = -1,
			maxAmmo = 1,
			permanent = true,
			throwDist = 50,
			TPSOffsets = { hold = CFrame.new(-0.1, 0.25, -0.125) },
			viewportOffsets = {
				hotbar = {
					dist = 2.75,
					offset = CFrame.new(0, -0.125, 0),
					rotoffset = CFrame.Angles(0, 1.8849555921538759, 0),
				},
				ammoHUD = { dist = 2, offset = CFrame.new(0, 0.1, 0), rotoffset = CFrame.Angles(0, (math.pi / 2), 0) },
			},
		},
		["El Fuego"] = {
			name = "El Fuego",
			modelName = "El Fuego",
			subtype = "Flamethrower",
			unpurchasable = true,
			ammo = 600,
			startAmmo = 0,
			maxAmmo = 600,
			reloadTime = 6,
			reloadType = "mag",
			firemode = "auto",
			damage = 6,
			numProjectiles = 3,
			fireDebounce = 0.05,
			projectileLength = 4,
			projectileLifetime = 60,
			speedDropoff = 0.04,
			speedMax = 5,
			baseSpread = 4,
			baseAimSpread = 2,
			spread = 12,
			aimSpread = 6,
			recoilAdd = 0.1,
			maxRecoil = 1,
			recoilDiminishFactor = 0.95,
			recoilFastDiminishFactor = 0.8,
		},
	}
	local function getItemList()
		local itemList = {}
		for _, itemName in ipairs(items) do
			local displayName = itemDisplayNames[itemName] or itemName
			table.insert(itemList, displayName)
		end
		return itemList
	end
	local selectedItem = ""
	local itemDropdown = Main:Dropdown({
		Title = "选择物品",
		Desc = "从列表中选择要获得的物品",
		Values = getItemList(),
		Value = "",
		Callback = function(value)
			if value and value ~= "" then
				selectedItem = value
			else
				selectedItem = ""
			end
		end,
	})
	local function getItemNameByDisplayName(displayName)
		for itemName, dispName in pairs(itemDisplayNames) do
			if dispName == displayName then
				return itemName
			end
		end
		return displayName
	end
	local function addItem(itemName)
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local Players = game:GetService("Players")
		local LocalPlayer = Players.LocalPlayer
		pcall(function()
			local itemSystem = require(ReplicatedStorage.devv).load("v3item")
			local inventory = itemSystem.inventory
			if not itemData[itemName] then
				warn("物品数据不存在: " .. itemName)
				return
			end
			local itemConfig = itemData[itemName]
			local itemToAdd = {
				name = itemConfig.name,
				guid = itemName:lower():gsub(" ", "_") .. "_" .. tostring(tick()),
				permanent = itemConfig.permanent or true,
				canDrop = itemConfig.canDrop or true,
				dropCooldown = itemConfig.dropCooldown or 120,
				multiplier = itemConfig.multiplier or 0.625,
				holdableType = itemConfig.holdableType or "Balloon",
				movespeedAdd = itemConfig.movespeedAdd or 0,
				cannotDiscard = itemConfig.cannotDiscard or false,
				TPSOffsets = itemConfig.TPSOffsets or { hold = CFrame.new(0, 0.5, 0) },
				viewportOffsets = itemConfig.viewportOffsets
					or {
						hotbar = {
							dist = 3,
							offset = CFrame.new(0, 0, 0),
							rotoffset = CFrame.Angles(0, (math.pi / 2), 0),
						},
						ammoHUD = {
							dist = 2,
							offset = CFrame.new(-0.1, -0.2, 0),
							rotoffset = CFrame.Angles(0, -1.3744467859455345, 0),
						},
						slotButton = {
							dist = 1,
							offset = CFrame.new(-0.1, -0.2, 0),
							rotoffset = CFrame.Angles(0, (-math.pi / 2), 0),
						},
					},
			}
			if itemConfig.subtype then
				itemToAdd.subtype = itemConfig.subtype
			end
			if itemConfig.modelName then
				itemToAdd.modelName = itemConfig.modelName
			end
			if itemConfig.adminOnly then
				itemToAdd.adminOnly = itemConfig.adminOnly
			end
			if itemConfig.damage then
				itemToAdd.damage = itemConfig.damage
			end
			if itemConfig.ammo then
				itemToAdd.ammo = itemConfig.ammo
			end
			if itemConfig.startAmmo then
				itemToAdd.startAmmo = itemConfig.startAmmo
			end
			if itemConfig.maxAmmo then
				itemToAdd.maxAmmo = itemConfig.maxAmmo
			end
			if itemConfig.reloadTime then
				itemToAdd.reloadTime = itemConfig.reloadTime
			end
			if itemConfig.reloadType then
				itemToAdd.reloadType = itemConfig.reloadType
			end
			if itemConfig.firemode then
				itemToAdd.firemode = itemConfig.firemode
			end
			if itemConfig.numProjectiles then
				itemToAdd.numProjectiles = itemConfig.numProjectiles
			end
			if itemConfig.fireDebounce then
				itemToAdd.fireDebounce = itemConfig.fireDebounce
			end
			if itemConfig.projectileLength then
				itemToAdd.projectileLength = itemConfig.projectileLength
			end
			if itemConfig.projectileLifetime then
				itemToAdd.projectileLifetime = itemConfig.projectileLifetime
			end
			if itemConfig.headshotMultiplier then
				itemToAdd.headshotMultiplier = itemConfig.headshotMultiplier
			end
			if itemConfig.hint then
				itemToAdd.hint = itemConfig.hint
			end
			if itemConfig.isConsumable then
				itemToAdd.isConsumable = itemConfig.isConsumable
			end
			if itemConfig.isNade then
				itemToAdd.isNade = itemConfig.isNade
			end
			if itemConfig.throwDist then
				itemToAdd.throwDist = itemConfig.throwDist
			end
			if itemConfig.sellPrice then
				itemToAdd.sellPrice = itemConfig.sellPrice
			end
			if itemConfig.adminLimit then
				itemToAdd.adminLimit = itemConfig.adminLimit
			end
			if itemConfig.overrideProjectileProperties then
				itemToAdd.overrideProjectileProperties = itemConfig.overrideProjectileProperties
			end
			if itemConfig.recoilAdd then
				itemToAdd.recoilAdd = itemConfig.recoilAdd
			end
			if itemConfig.maxRecoil then
				itemToAdd.maxRecoil = itemConfig.maxRecoil
			end
			if itemConfig.recoilDiminishFactor then
				itemToAdd.recoilDiminishFactor = itemConfig.recoilDiminishFactor
			end
			if itemConfig.recoilFastDiminishFactor then
				itemToAdd.recoilFastDiminishFactor = itemConfig.recoilFastDiminishFactor
			end
			if inventory.add then
				inventory.add(itemToAdd, false)
				if inventory.currentItemsData then
					table.insert(inventory.currentItemsData, itemToAdd)
				end
			end
			if inventory.rerender then
				inventory:rerender()
			end
		end)
	end
	Main:Button({
		Title = "免费获得选择的物品",
		Callback = function()
			if selectedItem and selectedItem ~= "" then
				local itemName = getItemNameByDisplayName(selectedItem)
				if itemName then
					addItem(itemName)
				end
			end
		end,
	})
	Main:Section({ Title = "免费箱子", Icon = "swords" })
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local load = require(ReplicatedStorage.devv).load
	local var4_result1_upvr_5 = load("skins")
	local var4_result1_upvr_9 = load("state")
	local var4_result1_upvr_10 = load("Signal")
	local caseList = {}
	local selectedCase = "Series3Heavy"
	local function getAvailableCases()
		local cases = {}
		for caseName, caseData in pairs(var4_result1_upvr_5.cases) do
			table.insert(cases, caseName)
		end
		table.sort(cases)
		return cases
	end
	caseList = getAvailableCases()
	Main:Dropdown({
		Title = "选择箱子类型",
		Values = caseList,
		Value = selectedCase,
		Callback = function(value)
			selectedCase = value
		end,
	})
	Main:Button({
		Title = "获得999个选中箱子",
		Callback = function()
			if not var4_result1_upvr_9.data.ownedCases then
				var4_result1_upvr_9.data.ownedCases = {}
			end
			var4_result1_upvr_9.data.ownedCases[selectedCase] = 999
			if var4_result1_upvr_9.data.ownedCases[selectedCase] then
			else
			end
		end,
	})
	Main:Button({
		Title = "获得所有箱子999个",
		Callback = function()
			if not var4_result1_upvr_9.data.ownedCases then
				var4_result1_upvr_9.data.ownedCases = {}
			end
			local count = 0
			for _, caseName in ipairs(caseList) do
				var4_result1_upvr_9.data.ownedCases[caseName] = 999
				count = count + 1
			end
		end,
	})
	Main:Section({ Title = "皮肤功能", Icon = "swords" })
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local load = require(ReplicatedStorage.devv).load
	local var6_result1_upvr_5 = load("skins")
	local var6_result1_upvr_4 = load("state")
	local var6_result1_upvr_2 = load("Signal")
	local skinList = {}
	local selectedWeapon = "AK-47"
	local function getWeaponList()
		local weapons = {}
		for _, weapon in ipairs(var6_result1_upvr_5.compatabilities.Generic or {}) do
			table.insert(weapons, weapon)
		end
		table.sort(weapons)
		return weapons
	end
	local function getSkinListForWeapon(weapon)
		local skins = {}
		for skinName, skinData in pairs(var6_result1_upvr_5.skinData or {}) do
			local compatTable = var6_result1_upvr_5.GetCompatabilityTable(skinName, weapon)
			if compatTable and #compatTable > 0 then
				table.insert(skins, skinName)
			end
		end
		table.sort(skins)
		return skins
	end
	local weaponList = getWeaponList()
	Main:Dropdown({
		Title = "选择武器类型",
		Values = weaponList,
		Value = selectedWeapon,
		Callback = function(value)
			selectedWeapon = value
		end,
	})
	Main:Button({
		Title = "解锁选中武器全部皮肤",
		Callback = function()
			if not var6_result1_upvr_4.data.ownedSkins then
				var6_result1_upvr_4.data.ownedSkins = {}
			end
			if not var6_result1_upvr_4.data.ownedSkins[selectedWeapon] then
				var6_result1_upvr_4.data.ownedSkins[selectedWeapon] = {}
			end
			local skinCount = 0
			for skinName, skinData in pairs(var6_result1_upvr_5.skinData or {}) do
				local compatTable = var6_result1_upvr_5.GetCompatabilityTable(skinName, selectedWeapon)
				if compatTable and #compatTable > 0 then
					var6_result1_upvr_4.data.ownedSkins[selectedWeapon][skinName] = 99
					skinCount = skinCount + 1
				end
			end
			WindUI:Notify({
				Title = "皮肤",
				Content = "成功解锁" .. selectedWeapon .. "的" .. skinCount .. "个皮肤",
				Duration = 3,
				Icon = "check",
			})
		end,
	})
	Main:Button({
		Title = "解锁所有武器全部皮肤",
		Callback = function()
			if not var6_result1_upvr_4.data.ownedSkins then
				var6_result1_upvr_4.data.ownedSkins = {}
			end
			local totalSkins = 0
			for _, weapon in ipairs(weaponList) do
				if not var6_result1_upvr_4.data.ownedSkins[weapon] then
					var6_result1_upvr_4.data.ownedSkins[weapon] = {}
				end
				for skinName, skinData in pairs(var6_result1_upvr_5.skinData or {}) do
					local compatTable = var6_result1_upvr_5.GetCompatabilityTable(skinName, weapon)
					if compatTable and #compatTable > 0 then
						var6_result1_upvr_4.data.ownedSkins[weapon][skinName] = 99
						totalSkins = totalSkins + 1
					end
				end
			end
			WindUI:Notify({
				Title = "皮肤",
				Content = "成功解锁所有" .. #weaponList .. "种武器的" .. totalSkins .. "个皮肤",
				Duration = 3,
				Icon = "check",
			})
		end,
	})
	local function setupCurrencyCheats()
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local load = require(ReplicatedStorage.devv).load
		local Signal = load("Signal")
		local Players = game:GetService("Players")
		local LocalPlayer = Players.LocalPlayer
		local moneyDisplay = load("moneyDisplay")
		local v3item = load("v3item")
		local gingerbreadAmount = 99999
		local moneyAmount = 999999999
		Main:Section({ Title = "姜饼功能", Icon = "cookie" })
		Main:Input({
			Title = "姜饼人数量",
			Value = "99999",
			Placeholder = "输入姜饼人数量",
			Callback = function(value)
				local num = tonumber(value)
				if num and num > 0 then
					gingerbreadAmount = num
				end
			end,
		})
		Main:Button({
			Title = "获得姜饼人",
			Icon = "cookie",
			Callback = function()
				pcall(function()
					LocalPlayer:SetAttribute("gingerbread", gingerbreadAmount)
				end)
				WindUI:Notify({
					Title = "姜饼人",
					Content = string.format("获得 %d 个姜饼人", gingerbreadAmount),
					Duration = 3,
					Icon = "check",
				})
			end,
		})
		Main:Section({ Title = "金钱功能", Icon = "dollar-sign" })
		Main:Input({
			Title = "金钱数量",
			Value = "999999999",
			Placeholder = "输入金钱数量",
			Callback = function(value)
				local num = tonumber(value)
				if num and num > 0 then
					moneyAmount = num
				end
			end,
		})
		Main:Button({
			Title = "获得金钱",
			Icon = "dollar-sign",
			Callback = function()
				pcall(function()
					local moneydata = tostring(moneyAmount)
					moneyDisplay.current = moneydata
					moneyDisplay.tweenTo = moneydata
					moneyDisplay.caChing()
				end)
				WindUI:Notify({
					Title = "金钱",
					Content = string.format("获得 $%s", tostring(moneyAmount)),
					Duration = 3,
					Icon = "check",
				})
			end,
		})
		Main:Button({
			Title = "更新钱包显示",
			Icon = "refresh-cw",
			Callback = function()
				pcall(function()
					local equippedItem = v3item.inventory.getEquipped()
					if equippedItem and equippedItem.name == "Wallet" then
						local moneydata = tostring(moneyAmount)
						equippedItem.controller:updateMoney(moneydata)
						WindUI:Notify({
							Title = "钱包更新",
							Content = "已更新钱包显示",
							Duration = 2,
							Icon = "check",
						})
					else
						WindUI:Notify({ Title = "错误", Content = "请先装备钱包", Duration = 3, Icon = "x" })
					end
				end)
			end,
		})
	end
	setupCurrencyCheats()
	local Main = Tabs.gn:Tab({ Title = "骚扰功能", Icon = "phone" })
	Main:Section({ Title = "骚扰别人", Icon = "phone" })
	local Signal = require(ReplicatedStorage.devv).load("Signal")
	harassSettings = {
		targetPlayer = nil,
		messageText = "我是神",
		isSpamming = false,
		spamInterval = 0.01,
		autoMessages = { "孩子干啥呢啊", "有什么实力", "活着干啥呢", "Phoenix" },
		autoMessageIndex = 1,
		isAutoCalling = false,
		callInterval = 0.01,
		currentCallId = nil,
		playerList = {},
		lastPlayerRefresh = 0,
		playerRefreshInterval = 5,
		spamAllEnabled = false,
		blockAllEnabled = false,
		spamConnection = nil,
		callConnection = nil,
		blockConnection = nil,
		spamAllConnection = nil,
		autoMessageConnection = nil,
	}
	function startAutoCall()
		if harassSettings.callConnection then
			harassSettings.callConnection:Disconnect()
		end
		harassSettings.callConnection = game:GetService("RunService").Heartbeat:Connect(function()
			if not harassSettings.targetPlayer then
				return
			end
			if not harassSettings.isAutoCalling then
				return
			end
			pcall(function()
				Signal.InvokeServer("attemptCall", harassSettings.targetPlayer.UserId)
			end)
		end)
	end
	function stopAutoCall()
		harassSettings.isAutoCalling = false
		if harassSettings.callConnection then
			harassSettings.callConnection:Disconnect()
			harassSettings.callConnection = nil
		end
	end
	function startSpam()
		if harassSettings.spamConnection then
			harassSettings.spamConnection:Disconnect()
		end
		harassSettings.spamConnection = game:GetService("RunService").Heartbeat:Connect(function()
			if not harassSettings.targetPlayer then
				return
			end
			if not harassSettings.isSpamming then
				return
			end
			pcall(function()
				Signal.FireServer("sendMessage", harassSettings.targetPlayer.UserId, harassSettings.messageText)
			end)
		end)
	end
	function startAutoMessages()
		if harassSettings.autoMessageConnection then
			harassSettings.autoMessageConnection:Disconnect()
		end
		harassSettings.autoMessageConnection = game:GetService("RunService").Heartbeat:Connect(function()
			if not harassSettings.targetPlayer then
				return
			end
			if not harassSettings.isSpamming then
				return
			end
			pcall(function()
				Signal.FireServer(
					"sendMessage",
					harassSettings.targetPlayer.UserId,
					harassSettings.autoMessages[harassSettings.autoMessageIndex]
				)
				harassSettings.autoMessageIndex = harassSettings.autoMessageIndex + 1
				if harassSettings.autoMessageIndex > #harassSettings.autoMessages then
					harassSettings.autoMessageIndex = 1
				end
			end)
		end)
	end
	function startSpamAll()
		if harassSettings.spamAllConnection then
			harassSettings.spamAllConnection:Disconnect()
		end
		harassSettings.spamAllConnection = game:GetService("RunService").Heartbeat:Connect(function()
			if not harassSettings.spamAllEnabled then
				return
			end
			pcall(function()
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= Players.LocalPlayer then
						Signal.FireServer("sendMessage", player.UserId, harassSettings.messageText)
					end
				end
			end)
		end)
	end
	function stopSpamAll()
		harassSettings.spamAllEnabled = false
		if harassSettings.spamAllConnection then
			harassSettings.spamAllConnection:Disconnect()
			harassSettings.spamAllConnection = nil
		end
	end
	function blockAllMessages()
		if not harassSettings.blockAllEnabled then
			return
		end
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= Players.LocalPlayer then
				Signal.FireServer("blockPlayer", player.UserId)
			end
		end
	end
	function refreshPlayerList()
		local currentTime = os.time()
		if currentTime - harassSettings.lastPlayerRefresh < harassSettings.playerRefreshInterval then
			return harassSettings.playerList
		end
		harassSettings.lastPlayerRefresh = currentTime
		harassSettings.playerList = {}
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= Players.LocalPlayer then
				table.insert(
					harassSettings.playerList,
					{ text = player.Name .. " (@" .. player.DisplayName .. ")", value = player.Name }
				)
			end
		end
		table.sort(harassSettings.playerList, function(a, b)
			return a.text:lower() < b.text:lower()
		end)
		return harassSettings.playerList
	end
	function getPlayerListValues()
		refreshPlayerList()
		local values = {}
		for _, player in ipairs(harassSettings.playerList) do
			table.insert(values, player.text)
		end
		return values
	end
	local playerDropdown = Main:Dropdown({
		Title = "选择目标玩家",
		Desc = "自动刷新玩家列表",
		Values = getPlayerListValues(),
		Value = "",
		Callback = function(value)
			if value and value ~= "" then
				local playerName = value:match("^([^%s]+)")
				if playerName then
					harassSettings.targetPlayer = Players:FindFirstChild(playerName)
				end
			else
				harassSettings.targetPlayer = nil
			end
		end,
	})
	Main:Button({
		Title = "刷新玩家列表",
		Icon = "refresh-cw",
		Callback = function()
			local newValues = getPlayerListValues()
			playerDropdown:Refresh(newValues)
		end,
	})
	Main:Toggle({
		Title = "自动打电话",
		Value = false,
		Callback = function(isEnabled)
			if isEnabled then
				harassSettings.isAutoCalling = true
				startAutoCall()
			else
				stopAutoCall()
			end
		end,
	})
	Main:Slider({
		Title = "呼叫间隔",
		Desc = "设置每次呼叫的时间间隔（秒）",
		Value = { Min = 0.001, Max = 1, Default = 0.01 },
		Callback = function(value)
			harassSettings.callInterval = value
		end,
	})
	Main:Input({
		Title = "自定义消息",
		Value = "我是神",
		Placeholder = "输入要发送的消息内容",
		Callback = function(value)
			harassSettings.messageText = value
		end,
	})
	Main:Toggle({
		Title = "消息轰炸[自定义]",
		Value = false,
		Callback = function(isEnabled)
			harassSettings.isSpamming = isEnabled
			if isEnabled then
				startSpam()
			else
				if harassSettings.spamConnection then
					harassSettings.spamConnection:Disconnect()
					harassSettings.spamConnection = nil
				end
			end
		end,
	})
	Main:Toggle({
		Title = "自动发送预设消息",
		Value = false,
		Callback = function(isEnabled)
			harassSettings.isSpamming = isEnabled
			if isEnabled then
				startAutoMessages()
			else
				if harassSettings.autoMessageConnection then
					harassSettings.autoMessageConnection:Disconnect()
					harassSettings.autoMessageConnection = nil
				end
			end
		end,
	})
	Main:Slider({
		Title = "消息间隔",
		Desc = "设置发送消息的时间间隔（秒）",
		Value = { Min = 0.001, Max = 1, Default = 0.01 },
		Callback = function(value)
			harassSettings.spamInterval = value
		end,
	})
	Main:Toggle({
		Title = "群发消息",
		Value = false,
		Callback = function(isEnabled)
			if isEnabled then
				harassSettings.spamAllEnabled = true
				startSpamAll()
			else
				stopSpamAll()
			end
		end,
	})
	Main:Section({ Title = "防止骚扰", Icon = "shield" })
	Main:Toggle({
		Title = "屏蔽所有人消息和电话",
		Value = false,
		Callback = function(isEnabled)
			harassSettings.blockAllEnabled = isEnabled
			if isEnabled then
				blockAllMessages()
				if harassSettings.blockConnection then
					harassSettings.blockConnection:Disconnect()
				end
				harassSettings.blockConnection = game:GetService("RunService").Heartbeat:Connect(function()
					if not harassSettings.blockAllEnabled then
						return
					end
					blockAllMessages()
				end)
			else
				if harassSettings.blockConnection then
					harassSettings.blockConnection:Disconnect()
					harassSettings.blockConnection = nil
				end
			end
		end,
	})
	TeleportTab = Tabs.gn:Tab({ Title = "传送功能", Icon = "navigation" })
	pcall(function()
		local HumanoidRootPart = game:GetService("Players").LocalPlayer.Character:WaitForChild("HumanoidRootPart")
		TeleportTab:Section({ Title = "预设位置", Icon = "map-pin" })
		local teleportLocations = {
			["银行"] = CFrame.new(1089.2777099609375, 8.169798851013184, -344.85955810546875),
			["珠宝店"] = CFrame.new(1598.3031005859375, 8.369791030883789, -691.4287719726562),
			["警察局"] = CFrame.new(647.1284790039062, 9.037802696228027, -862.6290283203125),
			["黑市"] = CFrame.new(726.1677856445312, -27.880531311035156, -112.65306854248047),
			["军事基地"] = CFrame.new(796.650390625, 25.2656192779541, -1368.020751953125),
			["隐藏区域"] = CFrame.new(1653.3216552734375, -16.953155517578125, -529.6856079101562),
			["地图外"] = CFrame.new(1884.9793701171875, 4.352350234985352, -967.9786376953125),
			["水下"] = CFrame.new(369.20672607421875, -127.81851196289062, -423.2080993652344),
			["塔楼"] = CFrame.new(823.8939208984375, 83.43997192382812, -146.0994110107422),
			["医院"] = CFrame.new(1153.28955078125, 6.276763916015625, -975.0587158203125),
		}
		local locationList = {}
		for locationName, _ in pairs(teleportLocations) do
			table.insert(locationList, locationName)
		end
		table.sort(locationList)
		TeleportTab:Dropdown({
			Title = "传送位置",
			Desc = "选择要传送到的位置",
			Values = locationList,
			Value = "",
			Callback = function(value)
				if value and teleportLocations[value] then
					HumanoidRootPart.CFrame = teleportLocations[value]
					WindUI:Notify({
						Title = "传送成功",
						Content = "已传送到 " .. value,
						Duration = 3,
						Icon = "navigation",
					})
				end
			end,
		})
		TeleportTab:Section({ Title = "防踩踏", Icon = "shield" })
		local antiStompEnabled = false
		local antiStompSpeed = 0.08
		TeleportTab:Toggle({
			Title = "防踩踏传送",
			Desc = "被踩时自动传送避免",
			Value = false,
			Callback = function(state)
				antiStompEnabled = state
				if state then
					task.spawn(function()
						while antiStompEnabled do
							local originalCFrame = HumanoidRootPart.CFrame
							if not Humanoid.Sit then
								local tweenInfo = TweenInfo.new(antiStompSpeed, Enum.EasingStyle.Exponential)
								local tween =
									TweenService:Create(HumanoidRootPart, tweenInfo, { CFrame = CFrame.new(0, 0, 0) })
								tween:Play()
								tween.Completed:Wait()
								tween = TweenService:Create(HumanoidRootPart, tweenInfo, { CFrame = originalCFrame })
								tween:Play()
								tween.Completed:Wait()
							else
								Humanoid.Jump = true
							end
							task.wait(0.1)
						end
						local tweenInfo = TweenInfo.new(antiStompSpeed, Enum.EasingStyle.Linear)
						TweenService:Create(HumanoidRootPart, tweenInfo, { CFrame = HumanoidRootPart.CFrame }):Play()
					end)
				end
			end,
		})
		TeleportTab:Slider({
			Title = "设置传送速度",
			Desc = "设置防踩踏传送的速度",
			Value = { Min = 0.01, Max = 1, Default = 0.08 },
			Callback = function(value)
				antiStompSpeed = value
			end,
		})
		TeleportTab:Section({ Title = "快速传送", Icon = "zap" })
		TeleportTab:Button({
			Title = "传送到银行",
			Callback = function()
				HumanoidRootPart.CFrame = CFrame.new(1089.2777099609375, 8.169798851013184, -344.85955810546875)
			end,
		})
		TeleportTab:Button({
			Title = "传送到珠宝店",
			Desc = "快速传送到珠宝店位置",
			Callback = function()
				HumanoidRootPart.CFrame = CFrame.new(1598.3031005859375, 8.369791030883789, -691.4287719726562)
			end,
		})
		TeleportTab:Button({
			Title = "传送到隐藏区域",
			Desc = "快速传送到安全隐藏区域",
			Callback = function()
				HumanoidRootPart.CFrame = CFrame.new(1653.3216552734375, -16.953155517578125, -529.6856079101562)
			end,
		})
		TeleportTab:Button({
			Title = "传送到地图外",
			Desc = "快速传送到地图外安全区域",
			Callback = function()
				HumanoidRootPart.CFrame = CFrame.new(1884.9793701171875, 4.352350234985352, -967.9786376953125)
			end,
		})
	end)
end
