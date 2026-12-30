---====== light tint and spawn sound ======---
task.spawn(function()
	local success, err = pcall(function()
		local cavewaa = Instance.new("Sound")
		cavewaa.SoundId = "rbxassetid://3231980820"
		cavewaa.Volume = 1.7
		cavewaa.PlaybackSpeed = 0.5
		cavewaa.Parent = workspace
		cavewaa:Play()

		local lighting = game:GetService("Lighting")
		local colorCorrection = lighting:WaitForChild("MainColorCorrection")
		colorCorrection.TintColor = Color3.fromRGB(10, 5, 150)
		colorCorrection.Contrast = 0.1

		local tweenService = game:GetService("TweenService")
		tweenService:Create(colorCorrection, TweenInfo.new(2.5), {Contrast = 0}):Play()
		
		local tw = tweenService:Create(colorCorrection, TweenInfo.new(40), {TintColor = Color3.fromRGB(255, 255, 255)})
		tw:Play()
	end)

	if not success then
		warn("Audio/Lighting effect failed:", err)
	end
end)

---====== Prevent from spawning at door 50 or 100 ======---
local LatestRoom = game:GetService("ReplicatedStorage").GameData.LatestRoom
if LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100 then

---====== load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()

---====== Create entity ======---
local EntityConfig = {
Model = "https://github.com/firerygames055/Fixing-fragmented-mode-V1/raw/refs/heads/main/Depth%20fragmented%20V1.rbxm",
CustomName = "Depth",
Speed = 150,
DelayTime = 6.2,
HeightOffset = 0,
BackwardsMovement = false,
Rebounding = {
Enabled = true,
Min = 2,
Max = 2,
Delay = 2,
},
FlickerLights = { false, 0 },
BreakLights = true,
CamShake = { true, { 3.5, 20, 0.1, 1 }, 100 },
CanKill = true,
KillRange = 40,
Jumpscare = {
true,
{
Image1 = "rbxassetid://11278229112",
Image2 = "rbxassetid://12644549337",
Sound1 = { "0", { Volume = 1 } },
Sound2 = { "5263560566", { Volume = 2 } },
Tease = { true, Min = 2, Max = 3 },
Flashing = { false, Color3.fromRGB(0, 0, 255) },
Shake = true,
},
},
CustomDialog = {
"You died to who you call Depth...", "Hes similar to Ambush.", "Try hiding!",
},
}
---====== Safe check ======---
local entity = Spawner.createEntity(EntityConfig)
if not entity then
warn("Failed to create entity")
return
end
---====== Debug ======---
entity.Debug.OnEntitySpawned = function()
print("Entity has spawned!")
end
entity.Debug.OnEntityStartMoving = function()
print("Entity has started moving!")
end
entity.Debug.OnEntityEnteredRoom = function(room)
print("Entity has entered room!")
end
entity.Debug.OnEntityFinishedRebound = function()
print("Entity has finished rebound!")
end
entity.Debug.OnLookAtEntity = function()
print("Player has looked at entity!")
end
entity.Debug.OnDeath = function()
print("Player has died to entity!")
end
entity.Debug.OnEntityDespawned = function()
-- one time lock
if workspace:GetAttribute("DepthAchievementExecuted") then
    return
end

workspace:SetAttribute("DepthAchievementExecuted", true)
-- load giver
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
-- display achievement
achievementGiver({
Title = "Too Deep",
Desc = "At the end of the Depths",
Reason = "Encounter Depth",
Image = "rbxassetid://12644549337"
})
end
---====== Run entity ======---
Spawner.runEntity(entity)
end
