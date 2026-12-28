task.wait(20)
---====== load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()
---====== Create entity ======---
local EntityConfig = {
Model = "rbxassetid://11956173551",
CustomName = "Muddle",
Speed = 28,
DelayTime = 1.3,
HeightOffset = 0,
BackwardsMovement = false,
Rebounding = {
Enabled = true,
Min = 5,
Max = 5,
Delay = 1.7,
},
FlickerLights = { false, 0 },
BreakLights = false,
CamShake = { true, { 2.5, 20, 0.1, 1 }, 100 },
CanKill = true,
KillRange = 7,
Jumpscare = {
true,
{
Image1 = "rbxassetid://0",
Image2 = "rbxassetid://11710144244",
Sound1 = { "0", { Volume = 1 } },
Sound2 = { "3619734707", { Volume = 10 } },
Tease = { false, Min = 0, Max = 0 },
Flashing = { true, Color3.fromRGB(0, 50, 50) },
Shake = true,
},
},
CustomDialog = {
"You died to who you call Muddle...", "Try to stay away from it.", "It is slow, but, treat it like Figure!", "Good luck!"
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
Title = "Hard situation",
Desc = "I'm just trying to read a book",
Reason = "Encounter Muddle in the library",
Image = "rbxassetid://0"
})
end
---====== Run entity ======---
Spawner.runEntity(entity)
end
