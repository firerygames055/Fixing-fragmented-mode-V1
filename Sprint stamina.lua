local players = game:GetService("Players")
local runService = game:GetService("RunService")

local localPlayer = players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("SprintUI") then
  playerGui.SprintUI:Destroy()
end

local humanoid = (localPlayer.Character or localPlayer.CharacterAdded:Wait()):WaitForChild("Humanoid")
local stamina = 100
local exhausted = false
local sprinting = false
local lastSprintEnd = 0

local sprintUI = Instance.new("ScreenGui")
sprintUI.Name = "SprintUI"
sprintUI.ResetOnSpawn = false
sprintUI.Parent = playerGui

local sprintButton = Instance.new("TextButton", sprintUI)
sprintButton.Size = UDim2.new(0.1, 0, 0.2, 0)
sprintButton.Position = UDim2.new(0.8, 0, 0.8, 0)
sprintButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
sprintButton.BorderSizePixel = 4
sprintButton.Text = ""

local barContainer = Instance.new("Frame", sprintUI)
barContainer.Size = UDim2.new(0.25, 0, 0.035, 0)
barContainer.Position = UDim2.new(0.4, 0, 0.9, 0)
barContainer.BorderSizePixel = 0

local barFill = Instance.new("Frame", barContainer)
barFill.BorderSizePixel = 0
barFill.Size = UDim2.new(1, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(100, 210, 100)

local function stopSprint()
  if sprinting then
    sprinting = false
    if humanoid and humanoid.Parent then
      humanoid.WalkSpeed = 16
    end
    lastSprintEnd = tick()
  end
end

localPlayer.CharacterAdded:Connect(function(character)
  humanoid = character:WaitForChild("Humanoid")
  stamina = 100
  exhausted = false
  sprinting = false
end)

sprintButton.MouseButton1Down:Connect(function()
  if not exhausted and humanoid and humanoid.Parent then
    sprinting = true
    humanoid.WalkSpeed = 24
  end
end)

sprintButton.MouseButton1Up:Connect(stopSprint)
sprintButton.MouseLeave:Connect(stopSprint)

runService.RenderStepped:Connect(function(delta)
  if not humanoid or not humanoid.Parent then
    return
  end

  if sprinting and not exhausted then
    humanoid.WalkSpeed = 24
    stamina = stamina - 20 * delta

    if stamina <= 0 then
      stamina = 0
      exhausted = true
      pcall(function()
        require(localPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption(
          "You're Tired.", true
        )
      end)
      sprinting = false
      humanoid.WalkSpeed = 16
      lastSprintEnd = tick()
    end
  elseif tick() - lastSprintEnd >= 1 and stamina < 100 then
    stamina = stamina + 15 * delta

    if stamina >= 100 then
      stamina = 100
      exhausted = false
    end
  end

  barFill.Size = UDim2.new(stamina / 100, 0, 1, 0)
end)
