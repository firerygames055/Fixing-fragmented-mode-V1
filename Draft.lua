---====== Prevent from spawning at door 50 or 100 ======---
local LatestRoom = game:GetService("ReplicatedStorage").GameData.LatestRoom
if LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100 then
    
---====== load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()
---====== Create entity ======---
local EntityConfig = {
Model = "rbxassetid://12358439363",
CustomName = "Draft",
Speed = 400,
DelayTime = 12.2,
HeightOffset = 0,
BackwardsMovement = false,
Rebounding = {
Enabled = false,
Min = 1,
Max = 1,
Delay = 0,
},
FlickerLights = { true, 8 },
BreakLights = false,
CamShake = { true, { 2.5, 20, 0.1, 1 }, 130 },
CanKill = true,
KillRange = 50,
Jumpscare = {
true,
{
Image1 = "rbxassetid://5577595111",
Image2 = "rbxassetid://11710144244",
Sound1 = { "4903742660", { Volume = 5 } },
Sound2 = { "5263560566", { Volume = 10 } },
Tease = { false, Min = 0, Max = 0 },
Flashing = { true, Color3.fromRGB(250, 0, 20) },
Shake = true,
},
},
CustomDialog = {
"You died to who you call Draft...", "It can take a long time to go away.", "Use what you learned from Ambush!",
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
if workspace:GetAttribute("DraftAchievementExecuted") then
    return
end

workspace:SetAttribute("DraftAchievementExecuted", true)
-- load giver
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
-- display achievement
achievementGiver({
Title = "All Drafted",
Desc = "Let's speed this up!",
Reason = "Encounter Draft",
Image = "rbxassetid://10969362017"
})
end
---====== Run entity ======---
Spawner.runEntity(entity)
end
end
end)
