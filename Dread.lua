local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")

local LatestRoom = ReplicatedStorage:WaitForChild("GameData"):WaitForChild("LatestRoom")
LatestRoom.Changed:Wait()

local LocalPlayer = Players.LocalPlayer
local currentRoom = workspace.CurrentRooms:FindFirstChild(tostring(LatestRoom.Value))
if not currentRoom then return end

local spawnCFrame
local basePart = currentRoom:FindFirstChild("Base") 
	or (currentRoom:FindFirstChild("Parts") and currentRoom.Parts:FindFirstChild("Floor"))
	or currentRoom:FindFirstChild("RoomStart")

if basePart and basePart:IsA("BasePart") then
	spawnCFrame = basePart.CFrame + Vector3.new(0, 5.4, 0)
else
	local boxCFrame = currentRoom:GetBoundingBox()
	spawnCFrame = boxCFrame
end

local anchor = Instance.new("Part")
anchor.Name = "ClockAnchor"
anchor.Anchored = true
anchor.CanCollide = false
anchor.Transparency = 1
anchor.CFrame = spawnCFrame
anchor.Parent = currentRoom

local okObj, clockObjects = pcall(function()
	return game:GetObjects("rbxassetid://12087595926")
end)

local clockModel = okObj and clockObjects and clockObjects[1]
if clockModel then
	for _, desc in ipairs(clockModel:GetDescendants()) do
		if desc:IsA("BasePart") then
			desc.Anchored = true
			desc.CanCollide = false
		end
	end
	if clockModel:IsA("BasePart") then
		clockModel.Anchored = true
		clockModel.CanCollide = false
	end
	clockModel.Parent = currentRoom
	clockModel:PivotTo(anchor.CFrame)
end

task.wait(3.5)

local function ReplaceAudGit(GithubSnd, SoundName)
	local fileName = SoundName .. ".mp3"
	local getAsset = getcustomasset or getsynasset

	if writefile and getAsset then
		if isfile and isfile(fileName) then
			local existing = readfile and readfile(fileName)
			if not existing or #existing < 1000 or existing:sub(1, 1) == "<" then
				if delfile then delfile(fileName) end
			end
		end

		if not isfile(fileName) then
			local ok, data = pcall(function()
				return game:HttpGet(GithubSnd)
			end)
			if ok and data and #data > 1000 and data:sub(1, 1) ~= "<" then
				writefile(fileName, data)
			else
				warn("Failed to download valid audio from GitHub.")
				return ""
			end
		end

		return getAsset(fileName)
	else
		warn("Your executor does not support getcustomasset/writefile.")
		return ""
	end
end

local clockSound = Instance.new("Sound")
clockSound.Name = "ClockSounds"
clockSound.SoundId = ReplaceAudGit("https://github.com/thelostw3r/ScriptsForMyModes/raw/refs/heads/main/DreadClockSound.mp3", "DreadClock_v2")
clockSound.Volume = 7
clockSound.Parent = SoundService

if clockSound.SoundId ~= "" then
	if not clockSound.IsLoaded then
		clockSound.Loaded:Wait()
	end
	clockSound:Play()
end

local slowConnection = RunService.RenderStepped:Connect(function()
	local character = LocalPlayer.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid.WalkSpeed = 9
	end
end)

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

if slowConnection then slowConnection:Disconnect() end
if clockSound then clockSound:Destroy() end
if clockModel then clockModel:Destroy() end
if anchor then anchor:Destroy() end

TweenService:Create(vignette, TweenInfo.new(1), { ImageTransparency = 1 }):Play()
task.wait(1)
screenGui:Destroy()

pcall(function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Fixing-fragmented-mode-V1/refs/heads/main/Dread%20main.lua"))()
end)
