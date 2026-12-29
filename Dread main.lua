---====== load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()
---====== Create entity ======---
local EntityConfig = {
Model = "rbxassetid://12329981842",
CustomName = "Dread",
Speed = 600,
DelayTime = 5.1,
HeightOffset = 0,
BackwardsMovement = true,
Rebounding = {
Enabled = false,
Min = 1,
Max = 1,
Delay = 0,
},
FlickerLights = { true, 6 },
BreakLights = true,
CamShake = { false, { 0.1, 20, 0, 0 }, 80 },
CanKill = true,
KillRange = 90,
Jumpscare = {
true,
{
Image1 = "rbxassetid://0",
Image2 = "rbxassetid://10657365561",
Sound1 = { "0", { Volume = 1 } },
Sound2 = { "5263560896", { Volume = 2 } },
Tease = { false, Min = 0, Max = 0 },
Flashing = { false, Color3.fromRGB(255, 255, 255) },
Shake = true,
},
},
CustomDialog = {
"You died to who you call Dread...", "It will manifest itself through The Clock.", "The time is your friend, but, dont play with it.",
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
-- load giver
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
-- display achievement
achievementGiver({
Title = "Death Of Night",
Desc = "The Time has Come",
Reason = "Encounter Dread",
Image = "rbxassetid://130171881523423"
})
end
---====== Run entity ======---
Spawner.runEntity(entity)
