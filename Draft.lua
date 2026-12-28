task.spawn(function()
while true do
task.wait(math.random(200, 350))
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()
-- Create entity
local entityTable = Spawner.createEntity({
    CustomName = "Draft", -- Custom name of your entity
    Model = "rbxassetid://12358439363", -- Can be GitHub file or rbxassetid
    Speed = 400, -- Percentage, 100 = default Rush speed
    DelayTime = 12.2, -- Time before starting cycles (seconds)
    HeightOffset = 0,
    CanKill = true,
    KillRange = 50,
    BackwardsMovement = false,
    BreakLights = false,
    FlickerLights = {
        true, -- Enabled/Disabled
        8, -- Time (seconds)
    },
    Cycles = {
        Min = 3,
        Max = 8,
        WaitTime = 2.4,
    },
    CamShake = {
        true, -- Enabled/Disabled
        {2.5, 20, 0.1, 1}, -- Shake values (don't change if you don't know)
        130, -- Shake start distance (from Entity to you)
    },
    Jumpscare = {
        true, -- Enabled/Disabled
        {
            Image1 = "rbxassetid://5577595111", -- Image1 url
            Image2 = "rbxassetid://11710144244", -- Image2 url
            Shake = true,
            Sound1 = {
                4903742660, -- SoundId
                { Volume = 5 }, -- Sound properties
            },
            Sound2 = {
                5263560566, -- SoundId
                { Volume = 10 }, -- Sound properties
            },
            Flashing = {
                true, -- Enabled/Disabled
                Color3.fromRGB(250, 0, 20), -- Color
            },
            Tease = {
                false, -- Enabled/Disabled
                Min = 1,
                Max = 1,
            },
        },
    },
    CustomDialog = {"You died to Draft?", "Or not...", "Alright."}, -- Custom death message
firesignal(game.ReplicatedStorage.EntityInfo.DeathHint.OnClientEvent, {"You died to who you call Draft...", "It can take a long time to go away.", "Use what you learned from Ambush!"}, "Blue")
})


-----  Debug -=- Advanced  -----
entityTable.Debug.OnEntitySpawned = function()
    print("Entity has spawned:", entityTable)
end

entityTable.Debug.OnEntityDespawned = function()
    print("Entity has despawned:", entityTable)
end

entityTable.Debug.OnEntityStartMoving = function()
    wait(50)
workspace.Draft:Destroy()
end

entityTable.Debug.OnEntityFinishedRebound = function()
    print("Entity has finished rebound:", entityTable)
end

entityTable.Debug.OnEntityEnteredRoom = function(room)
    print("Entity:", entityTable, "has entered room:", room)
end

entityTable.Debug.OnLookAtEntity = function()
    print("Player has looked at entity:", entityTable)
end

entityTable.Debug.OnDeath = function()
    warn("Player has died.")
end
------------------------------------


-- Run the created entity
Spawner.runEntity(entityTable)
