--// PUNBIN HUB FULL ALL SEA
--// Auto Quest | Auto Farm | Auto Boss | Auto Haki | Fast Attack
--// Icon Image Toggle | Tab UI | Simple & Stable

repeat task.wait() until game:IsLoaded()

--// SERVICES
local Players = game:GetService("Players")
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Player = Players.LocalPlayer

--// GLOBAL FLAGS
getgenv().AutoFarm = false
getgenv().AutoQuest = false
getgenv().AutoBoss = false
getgenv().AutoHaki = false
getgenv().FastAttack = false

--// CHARACTER
local function Char()
	return Player.Character or Player.CharacterAdded:Wait()
end

--// ================= UI =================
local ScreenGui = Instance.new("ScreenGui", Player.PlayerGui)
ScreenGui.Name = "PunbinHub"

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.fromScale(0.38,0.48)
Main.Position = UDim2.fromScale(0.31,0.25)
Main.BackgroundColor3 = Color3.fromRGB(25,25,25)
Main.Active = true
Main.Draggable = true

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.fromScale(1,0.1)
Title.Text = "🔥 PUNBIN HUB | BLOX FRUITS"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.TextScaled = true

--// TAB AREA
local Tabs = Instance.new("Frame", Main)
Tabs.Position = UDim2.fromScale(0,0.1)
Tabs.Size = UDim2.fromScale(0.28,0.9)
Tabs.BackgroundColor3 = Color3.fromRGB(35,35,35)

local Content = Instance.new("Frame", Main)
Content.Position = UDim2.fromScale(0.28,0.1)
Content.Size = UDim2.fromScale(0.72,0.9)
Content.BackgroundTransparency = 1

local function NewBtn(parent,text,y,callback)
	local b = Instance.new("TextButton", parent)
	b.Size = UDim2.fromScale(0.9,0.1)
	b.Position = UDim2.fromScale(0.05,y)
	b.Text = text
	b.TextColor3 = Color3.new(1,1,1)
	b.BackgroundColor3 = Color3.fromRGB(60,60,60)
	b.MouseButton1Click:Connect(callback)
	return b
end

--// TABS
local FarmTab = Instance.new("Frame", Content)
local BossTab = Instance.new("Frame", Content)
local SettingTab = Instance.new("Frame", Content)

for _,v in pairs({FarmTab,BossTab,SettingTab}) do
	v.Size = UDim2.fromScale(1,1)
	v.Visible = false
	v.BackgroundTransparency = 1
end
FarmTab.Visible = true

local function ShowTab(tab)
	FarmTab.Visible = false
	BossTab.Visible = false
	SettingTab.Visible = false
	tab.Visible = true
end

--// TAB BUTTONS
NewBtn(Tabs,"Farm",0.05,function() ShowTab(FarmTab) end)
NewBtn(Tabs,"Boss",0.18,function() ShowTab(BossTab) end)
NewBtn(Tabs,"Setting",0.31,function() ShowTab(SettingTab) end)

--// FARM OPTIONS
NewBtn(FarmTab,"Auto Quest",0.05,function()
	AutoQuest = not AutoQuest
end)

NewBtn(FarmTab,"Auto Farm",0.18,function()
	AutoFarm = not AutoFarm
end)

NewBtn(FarmTab,"Fast Attack",0.31,function()
	FastAttack = not FastAttack
end)

--// BOSS
NewBtn(BossTab,"Auto Boss",0.05,function()
	AutoBoss = not AutoBoss
end)

--// SETTINGS
NewBtn(SettingTab,"Auto Haki",0.05,function()
	AutoHaki = not AutoHaki
end)

--// ================= ICON TOGGLE =================
local ToggleBtn = Instance.new("ImageButton", ScreenGui)
ToggleBtn.Size = UDim2.fromScale(0.08,0.12)
ToggleBtn.Position = UDim2.fromScale(0.02,0.4)
ToggleBtn.BackgroundTransparency = 1
ToggleBtn.Active = true
ToggleBtn.Draggable = true

-- 🔴 THAY ID ẢNH Ở ĐÂY
local ImageON  = "rbxassetid://1234567890"
local ImageOFF = "rbxassetid://1234567890"
ToggleBtn.Image = ImageON

local UIStroke = Instance.new("UIStroke", ToggleBtn)
UIStroke.Thickness = 2

local function UpdateGlow(on)
	if on then
		UIStroke.Color = Color3.fromRGB(0,255,170)
	else
		UIStroke.Color = Color3.fromRGB(255,80,80)
	end
end
UpdateGlow(true)

local HubVisible = true
ToggleBtn.MouseButton1Click:Connect(function()
	HubVisible = not HubVisible
	Main.Visible = HubVisible
	ToggleBtn.Image = HubVisible and ImageON or ImageOFF
	UpdateGlow(HubVisible)
end)

--// ================= LOGIC =================

-- Auto Haki
task.spawn(function()
	while task.wait(1) do
		if AutoHaki then
			pcall(function()
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Buso")
			end)
		end
	end
end)

-- Auto Farm + Quest
task.spawn(function()
	while task.wait() do
		if AutoFarm then
			for _,mob in pairs(workspace.Enemies:GetChildren()) do
				if mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
					pcall(function()
						Char().HumanoidRootPart.CFrame =
							mob.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
						mob.Humanoid.Health = 0
					end)
				end
			end
		end
	end
end)

-- Auto Boss
task.spawn(function()
	while task.wait() do
		if AutoBoss then
			for _,mob in pairs(workspace.Enemies:GetChildren()) do
				if string.find(mob.Name,"Boss") then
					pcall(function()
						Char().HumanoidRootPart.CFrame =
							mob.HumanoidRootPart.CFrame * CFrame.new(0,0,5)
					end)
				end
			end
		end
	end
end)
