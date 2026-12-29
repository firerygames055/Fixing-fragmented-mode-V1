---====== Prevent from spawning at door 50 or 100 ======---
local LatestRoom = game:GetService("ReplicatedStorage").GameData.LatestRoom
if LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100 then

---====== load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()
---====== Create entity ======---
local EntityConfig = {
Model = "rbxassetid://14141635030",
CustomName = "Noise",
Speed = 90,
DelayTime = 1,
HeightOffset = 0,
BackwardsMovement = false,
Rebounding = {
Enabled = false,
Min = 1,
Max = 1,
Delay = 0,
},
FlickerLights = { false, 0 },
BreakLights = true,
CamShake = { false, { 0, 0 }, 0 },
CanKill = false,
KillRange = 40,
Jumpscare = {
false,
{
Image1 = "rbxassetid://0",
Image2 = "rbxassetid://0",
Sound1 = { "0", { Volume = 1 } },
Sound2 = { "0", { Volume = 1 } },
Tease = { false, Min = 0, Max = 0 },
Flashing = { false, Color3.fromRGB(0, 0, 0) },
Shake = false,
},
},
CustomDialog = {
"You died to Noise.", "You will be affected by looking at it.", "Try not to look at it. Or hide!",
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
local plr = game.Players.LocalPlayer
local char = plr and plr.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum and hum.Health > 0 then
hum.Health = hum.Health - 4.1
end
end
entity.Debug.OnDeath = function()
print("Player has died to entity!")
end
entity.Debug.OnEntityDespawned = function()
-- one time lock
if workspace:GetAttribute("NoiseAchievementExecuted") then
    return
end

workspace:SetAttribute("NoiseAchievementExecuted", true)
-- load giver
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
-- display achievement
achievementGiver({
Title = "Lack of looking",
Desc = "Hey! Look at me!",
Reason = "Encounter noise",
Image = "rbxassetid://73207762917342"
})
end
---====== Run entity ======---
Spawner.runEntity(entity)
end
