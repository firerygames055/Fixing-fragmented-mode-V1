---====== Prevent from spawning at door 50 or door 100 ======---
local LatestRoom = game:GetService("ReplicatedStorage").GameData.LatestRoom
if LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100 then

---====== Spawn sound and light colour change ======---
local ok, err = pcall(function()
local TweenService = game:GetService("TweenService")
local mcc = game.Lighting:FindFirstChild("MainColorCorrection")
if not mcc then
warn("MainColorCorrection not found")
return
end
mcc.TintColor = Color3.fromRGB(230, 0, 2)
mcc.Contrast = 0.0
TweenService:Create(mcc, TweenInfo.new(5), { Contrast = 0 }):Play()
TweenService:Create(mcc, TweenInfo.new(5), { Saturation = 0 }):Play()
TweenService:Create(mcc, TweenInfo.new(35), { TintColor = Color3.fromRGB(255, 255, 255) }):Play()
local piano = Instance.new("Sound")
piano.SoundId = "rbxassetid://1546975842"
piano.Pitch = 0.8
piano.Parent = workspace
piano:Play()
piano.Ended:Connect(function()
piano:Destroy()
end)
end)

    if not ok then
        warn("Color correction / piano script failed:", err)
    end

---====== load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()

---====== Create entity ======---
local EntityConfig = {
Model = "rbxassetid://12812414270",
CustomName = "Struggle",
Speed = 160,
DelayTime = 8,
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
CamShake = { true, { 3.5, 20, 0.1, 1 }, 100 },
CanKill = true,
KillRange = 50,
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
"",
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
local shadow=game:GetObjects("rbxassetid://11503625408")[1]
			local gui = Instance.new("ScreenGui",game.Players.LocalPlayer.PlayerGui)
			shadow.Parent = gui
			shadow.Visible = true
			local l__ImageLabel__1 = shadow.ImageLabel;
			local v2 = Random.new();
			local l__SizeValue__3 = shadow.SizeValue;
			local v4 = math.random(1, 6);
			if v4 == 1 then
				l__ImageLabel__1.Image = "rbxassetid://11278229132";
			end;
			if v4 == 2 then
				l__ImageLabel__1.Image = "rbxassetid://11278229132";
			end;
			if v4 == 3 then
				l__ImageLabel__1.Image = "rbxassetid://11278229132";
			end;
			if v4 == 4 then
				l__ImageLabel__1.Image = "rbxassetid://11278229132";
			end;
			if v4 == 5 then
				l__ImageLabel__1.Image = "rbxassetid://11278229132";
			end;
			if v4 == 6 then
				l__ImageLabel__1.Image = "rbxassetid://11278229132";
			end;
			shadow.Jumpscare:Play();
			for v5 = 1, 25 do
				local v6 = math.random(1, 3);
				if v6 == 1 then
					shadow.BackgroundColor3 = Color3.new(0, 0, 0);
					l__ImageLabel__1.ImageColor3 = Color3.new(1, 1, 1);
				end;
				if v6 == 2 then
					shadow.BackgroundColor3 = Color3.new(1, 0, 0);
					l__ImageLabel__1.ImageColor3 = Color3.new(0, 0, 0);
				end;
				if v6 == 3 then
					shadow.BackgroundColor3 = Color3.new(0, 0, 255);
					l__ImageLabel__1.ImageColor3 = Color3.new(1, 0, 0);
				end;
				l__ImageLabel__1.Position = UDim2.new(v2:NextNumber(0.4, 0.6), 0, v2:NextNumber(0.45, 0.55), 0);
				l__ImageLabel__1.Size = l__ImageLabel__1.Size + UDim2.new(l__SizeValue__3.Value, 0, l__SizeValue__3.Value, 0);
				l__ImageLabel__1.Rotation = math.random(-10, 10);
				l__SizeValue__3.Value = l__SizeValue__3.Value - 0.01;
				wait(0);
			end;
			l__ImageLabel__1.ImageColor3 = Color3.new(1, 1, 1);
			shadow.BackgroundColor3 = Color3.new(0, 0, 0);
			shadow.Visible = false;
			shadow.Jumpscare:Stop()
end
entity.Debug.OnEntityDespawned = function()
-- one time lock
if workspace:GetAttribute("StruggleAchievementExecuted") then
    return
end

workspace:SetAttribute("StruggleAchievementExecuted", true)
-- load giver
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
-- display achievement
achievementGiver({
Title = "Unexpected Disaster",
Desc = "Hide or you will suffer",
Reason = "Encounter struggle",
Image = "rbxassetid://113559751472257"
})

-- play despawn sound
local stop = Instance.new("Sound", workspace)
stop.SoundId = "rbxassetid://1837829565"
stop.Pitch = 0.5
stop:Play()
		
end
---====== Run entity ======---
Spawner.runEntity(entity)
end
