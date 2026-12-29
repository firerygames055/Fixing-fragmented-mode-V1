---====== Turn room lights red ======---
task.spawn(function()
local redtweeninfo = TweenInfo.new(3)
local redinfo = {Color = Color3.new(255, 0, 0)}
for i,v in pairs(workspace.CurrentRooms:GetDescendants()) do
if v.Name == "Neon" or v.Name == "PointLight" or v.Name == "SpotLight" then
game.TweenService:Create(v,redtweeninfo,redinfo):Play()
if v.Parent.Name == "LightStand" or v.Parent.Name == "Chandelier" then
game.TweenService:Create(v.Parent,redtweeninfo,redinfo):Play()
end
end
end
end)
---====== Prevent entity from spawning at door 50 or 100 =======---
local LatestRoom = game:GetService("ReplicatedStorage").GameData.LatestRoom
if LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100 then

---====== load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()
---====== Create entity ======---
local EntityConfig = {
Model = "rbxassetid://131209583147049",
CustomName = "HUNGERED",
Speed = 500,
DelayTime = 16,
HeightOffset = 0,
BackwardsMovement = false,
Rebounding = {
Enabled = true,
Min = 3,
Max = 7,
Delay = 0.2,
},
FlickerLights = { false, 0 },
BreakLights = false,
CamShake = { true, { 1.5, 20, 0.1, 1 }, 100 },
CanKill = true,
KillRange = 40,
Jumpscare = {
true,
{
Image1 = "rbxassetid://0",
Image2 = "rbxassetid://12644525520",
Sound1 = { "0", { Volume = 1 } },
Sound2 = { "9125713501", { Volume = 3 } },
Tease = { false, Min = 0, Max = 0 },
Flashing = { false, Color3.fromRGB(255, 0, 0) },
Shake = true,
},
},
CustomDialog = {
"You died to a entity designated as Hungered",
"It hunts, and will kill anyone in it's path",
"Try and avoid it as much as you can",
"Good luck"
},
}

---====== Safe check ======---
local entity = Spawner.createEntity(EntityConfig)
if not entity then
warn("Failed to create entity")
return
end
---====== Debug ======---
-- play his first sound
entity.Debug.OnEntitySpawned = function()
task.spawn(function()
task.wait(1)
local HUNGERED = Instance.new("Sound")
HUNGERED.Parent = workspace
HUNGERED.Name = "Hungered spawn"
HUNGERED.SoundId = "rbxassetid://9125712561"
HUNGERED.Volume = 6
HUNGERED.PlaybackSpeed = 1
HUNGERED.Looped = false
HUNGERED:Play()
end)
-- play his secons background sound to set the scene
task.spawn(function()
local HUNGEREDBACKGROUND = Instance.new("Sound")
HUNGEREDBACKGROUND.Parent = workspace
HUNGEREDBACKGROUND.Name = "Hungered background spawn ambience"
HUNGEREDBACKGROUND.SoundId = "rbxassetid://9125713295"
HUNGEREDBACKGROUND.Volume = 3
HUNGEREDBACKGROUND.PlaybackSpeed = 1
HUNGEREDBACKGROUND.Looped = false
HUNGEREDBACKGROUND:Play()
end)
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
-- one time lock]
if workspace:GetAttribute("HungerAchievementExecuted") then
    return
end

workspace:SetAttribute("HungerAchievementExecuted", true)
-- load giver
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
-- display achievement
achievementGiver({
Title = "Give me your soul",
Desc = "I am hungry",
Reason = "Encounter and survive a rare entity known as Hungered",
Image = "rbxassetid://12644525520"
})

-- play his despawn sound effect
local TweenService = game:GetService("TweenService")
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://9125712561"
sound.Volume = 10
sound.PlaybackSpeed = 0.4
sound.Looped = false
sound.Parent = workspace
sound.Loaded:Wait()
sound:Play()
task.delay(2.5, function()
local tween = TweenService:Create(sound, TweenInfo.new(5), {Volume = 0})
tween:Play()
tween.Completed:Connect(function()
sound:Destroy()
end)
end)
end

---====== Run entity ======---
Spawner.runEntity(entity)
end
