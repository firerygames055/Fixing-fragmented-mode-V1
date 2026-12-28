task.wait(110)
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local LatestRoom = ReplicatedStorage:WaitForChild("GameData"):WaitForChild("LatestRoom")
local currentRoom = workspace.CurrentRooms:FindFirstChild(tostring(LatestRoom.Value))

if not currentRoom or not currentRoom:FindFirstChild("Base") then return end

-- Spawn anchor part
local anchor = Instance.new("Part")
anchor.Name = "ClockAnchor"
anchor.Anchored = true
anchor.CanCollide = false
anchor.Transparency = 1
anchor.CFrame = currentRoom.Base.CFrame + Vector3.new(0, 5.4, 0)
anchor.Parent = currentRoom

-- Load Clock Model
local clockObjects = game:GetObjects("rbxassetid://12087595926")
local clockModel = clockObjects[1]
if clockModel then
	clockModel.Parent = currentRoom
	clockModel:PivotTo(anchor.CFrame)
end

task.wait(3.5)

-- Audio Loader
local function ReplaceAudGit(GithubSnd, SoundName)
	local fileName = SoundName .. ".mp3"
	if writefile and getcustomasset then
		if not isfile(fileName) then
			local ok, data = pcall(function() return game:HttpGet(GithubSnd) end)
			if ok and data then
				writefile(fileName, data)
			end
		end
		return (getcustomasset or getsynasset)(fileName)
	end
	return GithubSnd
end

local clockSound = Instance.new("Sound")
clockSound.Name = "ClockSounds"
clockSound.SoundId = ReplaceAudGit("https://github.com/thelostw3r/ScriptsForMyModes/raw/refs/heads/main/DreadClockSound.mp3", "ClockSounds")
clockSound.Volume = 7
clockSound.Parent = workspace
clockSound:Play()

-- Slow player
local character = LocalPlayer.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if humanoid then
	humanoid.WalkSpeed = 9
end

-- ColorCorrection effect
local cc = Lighting:FindFirstChild("MainColorCorrection")
if cc then
	cc.TintColor = Color3.fromRGB(71, 151, 211)
	cc.Contrast = 0
	cc.Saturation = 0.1

	TweenService:Create(cc, TweenInfo.new(31.5), {
		TintColor = Color3.fromRGB(255, 255, 255),
		Contrast = 0,
		Saturation = 0
	}):Play()
end

-- Vignette ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ClockVignette"
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local vignette = Instance.new("ImageLabel")
vignette.Size = UDim2.new(1, 0, 1, 0)
vignette.BackgroundTransparency = 1
vignette.Image = "rbxassetid://190596490"
vignette.ImageColor3 = Color3.fromRGB(0, 0, 0)
vignette.ImageTransparency = 1
vignette.Parent = screenGui

TweenService:Create(vignette, TweenInfo.new(0.5), { ImageTransparency = 0 }):Play()

task.wait(31.5)

-- Cleanup and trigger follow-up script
if clockModel then clockModel:Destroy() end
if anchor then anchor:Destroy() end

TweenService:Create(vignette, TweenInfo.new(1), { ImageTransparency = 1 }):Play()
task.wait(1)
screenGui:Destroy()

pcall(function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Fixing-fragmented-mode-V1/refs/heads/main/Dread%20main.lua"))()
end)
