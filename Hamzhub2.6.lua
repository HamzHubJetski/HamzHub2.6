-- HamzHub Blox Fruits v2.6 | UI + Full Auto | Mobile Safe

if not game:IsLoaded() then game.Loaded:Wait() end

-- SERVICES
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local VIM = game:GetService("VirtualInputManager")
local RunS = game:GetService("RunService")

local LP = Players.LocalPlayer
repeat task.wait() until LP.Character
local Char = LP.Character
local HRP = Char:WaitForChild("HumanoidRootPart")
local Hum = Char:WaitForChild("Humanoid")

local CommF = RS:WaitForChild("Remotes"):WaitForChild("CommF_")
local function Safe(f) pcall(f) end

-- UI
local Library = loadstring(game:HttpGet(
"https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("HamzHub BF v2.6", "DarkTheme")

-- FLAGS
local Flags = {
	AutoQuest=false, AutoFarm=false, AutoBoss=false,
	AutoSpin=false, AutoStore=false, AutoTPFruit=false,
	AutoBuyStyle=false, AutoBuySword=false,
	AutoBuso=false, AutoStats=false
}

-- HELPERS
local function EquipWeapon()
	for _,t in pairs(LP.Backpack:GetChildren()) do
		if t:IsA("Tool") then
			Hum:EquipTool(t); return
		end
	end
end

local function Attack()
	VIM:SendMouseButtonEvent(0,0,0,true,game,1)
	VIM:SendMouseButtonEvent(0,0,0,false,game,1)
end

-- AUTO QUEST
task.spawn(function()
	while true do task.wait(5)
		if Flags.AutoQuest then
			Safe(function()
				CommF:InvokeServer("StartQuest","BanditQuest1",1)
			end)
		end
	end
end)

-- AUTO FARM (FIX ATTACK)
task.spawn(function()
	while true do task.wait(0.25)
		if Flags.AutoFarm then
			Safe(function()
				EquipWeapon()
				for _,mob in pairs(workspace.Enemies:GetChildren()) do
					if mob:FindFirstChild("HumanoidRootPart")
					and mob:FindFirstChild("Humanoid")
					and mob.Humanoid.Health > 0 then
						repeat
							RunS.Heartbeat:Wait()
							HRP.CFrame = mob.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
							Attack()
						until mob.Humanoid.Health <= 0 or not Flags.AutoFarm
					end
				end
			end)
		end
	end
end)

-- AUTO BOSS
local BossList = {"Vice Admiral","Warden","Chief Warden","Saber Expert","Thunder God","Magma Admiral","Tide Keeper"}
task.spawn(function()
	while true do task.wait(1)
		if Flags.AutoBoss then
			Safe(function()
				for _,e in pairs(workspace.Enemies:GetChildren()) do
					if table.find(BossList,e.Name)
					and e:FindFirstChild("HumanoidRootPart")
					and e.Humanoid.Health > 0 then
						EquipWeapon()
						repeat
							RunS.Heartbeat:Wait()
							HRP.CFrame = e.HumanoidRootPart.CFrame * CFrame.new(0,0,4)
							Attack()
						until e.Humanoid.Health <= 0 or not Flags.AutoBoss
					end
				end
			end)
		end
	end
end)

-- AUTO SPIN FRUIT
task.spawn(function()
	while true do task.wait(75)
		if Flags.AutoSpin then
			Safe(function() CommF:InvokeServer("Cousin","Buy") end)
		end
	end
end)

-- AUTO STORE FRUIT
task.spawn(function()
	while true do task.wait(5)
		if Flags.AutoStore then
			Safe(function()
				for _,t in pairs(LP.Backpack:GetChildren()) do
					if t:IsA("Tool") and string.find(t.Name,"Fruit") then
						CommF:InvokeServer("StoreFruit", t.Name)
					end
				end
			end)
		end
	end
end)

-- AUTO TP FRUIT
task.spawn(function()
	while true do task.wait(2)
		if Flags.AutoTPFruit then
			Safe(function()
				for _,v in pairs(workspace:GetChildren()) do
					if v.Name=="Fruit" and v:FindFirstChild("Handle") then
						HRP.CFrame = v.Handle.CFrame
					end
				end
			end)
		end
	end
end)

-- AUTO BUY STYLE & SWORD
task.spawn(function()
	while true do task.wait(20)
		if Flags.AutoBuyStyle then
			Safe(function()
				CommF:InvokeServer("BuyBlackLeg")
				CommF:InvokeServer("BuyElectro")
				CommF:InvokeServer("BuyFishmanKarate")
			end)
		end
		if Flags.AutoBuySword then
			Safe(function()
				CommF:InvokeServer("BuyKatana")
				CommF:InvokeServer("BuyCutlass")
			end)
		end
	end
end)

-- AUTO BUSO
task.spawn(function()
	while true do task.wait(10)
		if Flags.AutoBuso then Safe(function() CommF:InvokeServer("Buso") end) end
	end
end)

-- AUTO STATS
task.spawn(function()
	while true do task.wait(0.3)
		if Flags.AutoStats then
			Safe(function()
				CommF:InvokeServer("AddPoint","Melee",1)
				CommF:InvokeServer("AddPoint","Defense",1)
			end)
		end
	end
end)

-- UI TABS
local FarmTab = Window:NewTab("Farm")
local FarmSec = FarmTab:NewSection("Main")
FarmSec:NewToggle("Auto Quest","",function(v) Flags.AutoQuest=v end)
FarmSec:NewToggle("Auto Farm","",function(v) Flags.AutoFarm=v end)
FarmSec:NewToggle("Auto Boss","",function(v) Flags.AutoBoss=v end)

local FruitTab = Window:NewTab("Fruit")
local FruitSec = FruitTab:NewSection("Fruit")
FruitSec:NewToggle("Auto Spin","",function(v) Flags.AutoSpin=v end)
FruitSec:NewToggle("Auto Store","",function(v) Flags.AutoStore=v end)
FruitSec:NewToggle("Auto TP Fruit","",function(v) Flags.AutoTPFruit=v end)

local PlayerTab = Window:NewTab("Player")
local PlayerSec = PlayerTab:NewSection("Player")
PlayerSec:NewToggle("Auto Buy Melee","",function(v) Flags.AutoBuyStyle=v end)
PlayerSec:NewToggle("Auto Buy Sword","",function(v) Flags.AutoBuySword=v end)
PlayerSec:NewToggle("Auto Buso","",function(v) Flags.AutoBuso=v end)
PlayerSec:NewToggle("Auto Stats","",function(v) Flags.AutoStats=v end)

print("HamzHub v2.6 Loaded")
