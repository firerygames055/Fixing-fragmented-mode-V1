task.spawn(function()
local ok, err = pcall(function()
local TweenService = game:GetService("TweenService")
local mcc = game.Lighting:FindFirstChild("MainColorCorrection")
if not mcc then
warn("MainColorCorrection not found")
return
end
mcc.TintColor = Color3.fromRGB(93, 19, 83)
mcc.Contrast = 0.2
mcc.Saturation = -0.7
TweenService:Create(mcc, TweenInfo.new(5), { Contrast = 0 }):Play()
TweenService:Create(mcc, TweenInfo.new(5), { Saturation = 0 }):Play()
TweenService:Create(mcc, TweenInfo.new(5), { TintColor = Color3.fromRGB(255, 255, 255) }):Play()
end)
if not ok then
warn("Color correction script failed:", err)
end
end)

---====== Prevent from spawning at door 50 or 100 ======---
local LatestRoom = game:GetService("ReplicatedStorage").GameData.LatestRoom
if LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100 then

---====== load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()

---====== Create entity ======---
local EntityConfig = {
Model = "rbxassetid://0",
CustomName = "Delusion",
Speed = 120,
DelayTime = 2.2,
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
CamShake = { true, { 2.5, 33, 0.1, 1 }, 120 },
CanKill = true,
KillRange = 35,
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
"You died to Delusion...", "Its presence is defined by the distortion.", "Hide when it comes and be careful with his tricks.",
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
    local ok, err = pcall(function()
        local player = game.Players.LocalPlayer
        local char = player.Character
        if not char then
            warn("No character")
            return
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then
            warn("No humanoid")
            return
        end

        local blur = Instance.new("BlurEffect")
        blur.Size = 25
        blur.Enabled = true
        blur.Parent = workspace.CurrentCamera

        hum.WalkSpeed = 11
        task.wait(10)
        hum.WalkSpeed = 15

        blur.Enabled = false
        task.wait(7)

        local delusion = workspace:FindFirstChild("Delusion")
        if delusion then
            delusion:Destroy()
        end
    end)

    if not ok then
        warn("Blur script failed:", err)
    end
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
warn("Player has died.")
local ok, err = pcall(function()
local kill = game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Kill
kill:Play()
end)
if not ok then warn("Kill sound failed:", err) end
end

entity.Debug.OnEntityDespawned = function()
-- load giver
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
-- display achievement
achievementGiver({
Title = "Illusion",
Desc = "Now I need glasses",
Reason = "Encounter Delusion",
Image = "rbxassetid://12812986785"
})
end
---====== Run entity ======---
Spawner.runEntity(entity)
end
