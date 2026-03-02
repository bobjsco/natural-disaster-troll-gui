--[[
	WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk!
]]
--[[
__________                __                                   
\______   \_____ ________/  |_                                 
 |     ___/\__  \\_  __ \   __\                                
 |    |     / __ \|  | \/|  |                                  
 |____|    (____  /__|   |__|                                  
                \/                                             
                     __                .__  .__                
  ____  ____   _____/  |________  ____ |  | |  |   ___________ 
_/ ___\/  _ \ /    \   __\_  __ \/  _ \|  | |  | _/ __ \_  __ \
\  \__(  <_> )   |  \  |  |  | \(  <_> )  |_|  |_\  ___/|  | \/
 \___  >____/|___|  /__|  |__|   \____/|____/____/\___  >__|   
     \/           \/                                  \/       
]]

-- Multi-Script Hub with Executor and Hacks
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Hack states
local hackStates = {
    infiniteJump = false,
    godMode = false,
    noclip = false,
    fly = false,
    speed = false,
    jumpPower = false,
    esp = false,
    fullbright = false,
    walkOnWater = false,
    autoFarm = false,
    teleportToSpawn = false,
    freezeCharacter = false,
    invisibility = false,
    clickTeleport = false,
    autoRespawn = false,
    removeGravity = false,
    platformStand = false,
    autoJump = false,
    speedHack = false,
    jumpHack = false,
    wallClimb = false,
    swimInAir = false,
    noFall = false,
    autoWalk = false,
    spinBot = false,
    headSpin = false,
    ragdoll = false,
    fling = false,
    antiKick = false,
    chatSpam = false,
    autoClick = false
}

-- Create main GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MultiScriptHub"
screenGui.Parent = playerGui

-- Main frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 500, 0, 400)
mainFrame.Position = UDim2.new(0.5, -250, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

-- Add corner radius
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Title bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 40)
titleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

-- Title text
local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -80, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "Multi-Script Hub & Executor"
titleText.TextColor3 = Color3.new(1, 1, 1)
titleText.TextScaled = true
titleText.Font = Enum.Font.GothamBold
titleText.Parent = titleBar

-- Close button
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0, 5)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
closeButton.Text = "×"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.GothamBold
closeButton.BorderSizePixel = 0
closeButton.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeButton

-- Tab buttons
local tabFrame = Instance.new("Frame")
tabFrame.Size = UDim2.new(1, 0, 0, 30)
tabFrame.Position = UDim2.new(0, 0, 0, 40)
tabFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
tabFrame.BorderSizePixel = 0
tabFrame.Parent = mainFrame

local scriptsTab = Instance.new("TextButton")
scriptsTab.Size = UDim2.new(0.33, 0, 1, 0)
scriptsTab.Position = UDim2.new(0, 0, 0, 0)
scriptsTab.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
scriptsTab.Text = "Scripts"
scriptsTab.TextColor3 = Color3.new(1, 1, 1)
scriptsTab.TextScaled = true
scriptsTab.Font = Enum.Font.Gotham
scriptsTab.BorderSizePixel = 0
scriptsTab.Parent = tabFrame

local executorTab = Instance.new("TextButton")
executorTab.Size = UDim2.new(0.33, 0, 1, 0)
executorTab.Position = UDim2.new(0.33, 0, 0, 0)
executorTab.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
executorTab.Text = "Executor"
executorTab.TextColor3 = Color3.new(1, 1, 1)
executorTab.TextScaled = true
executorTab.Font = Enum.Font.Gotham
executorTab.BorderSizePixel = 0
executorTab.Parent = tabFrame

local hacksTab = Instance.new("TextButton")
hacksTab.Size = UDim2.new(0.34, 0, 1, 0)
hacksTab.Position = UDim2.new(0.66, 0, 0, 0)
hacksTab.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
hacksTab.Text = "Hacks"
hacksTab.TextColor3 = Color3.new(1, 1, 1)
hacksTab.TextScaled = true
hacksTab.Font = Enum.Font.Gotham
hacksTab.BorderSizePixel = 0
hacksTab.Parent = tabFrame

-- Content frames
local scriptsFrame = Instance.new("ScrollingFrame")
scriptsFrame.Size = UDim2.new(1, -20, 1, -90)
scriptsFrame.Position = UDim2.new(0, 10, 0, 80)
scriptsFrame.BackgroundTransparency = 1
scriptsFrame.ScrollBarThickness = 6
scriptsFrame.Parent = mainFrame

local executorFrame = Instance.new("Frame")
executorFrame.Size = UDim2.new(1, -20, 1, -90)
executorFrame.Position = UDim2.new(0, 10, 0, 80)
executorFrame.BackgroundTransparency = 1
executorFrame.Visible = false
executorFrame.Parent = mainFrame

local hacksFrame = Instance.new("ScrollingFrame")
hacksFrame.Size = UDim2.new(1, -20, 1, -90)
hacksFrame.Position = UDim2.new(0, 10, 0, 80)
hacksFrame.BackgroundTransparency = 1
hacksFrame.ScrollBarThickness = 6
hacksFrame.Visible = false
hacksFrame.Parent = mainFrame

-- Script buttons data
local scripts = {
    {name = "Super Ring Parts v6", url = "https://raw.githubusercontent.com/chesslovers69/Super-ring-parts-v6/refs/heads/main/Bylukaslol"},
    {name = "Part Controller", url = "https://raw.githubusercontent.com/hm5650/PartController/refs/heads/main/PartController.lua"},
    {name = "YunusLo1545 HUB", url = "https://raw.githubusercontent.com/yunus154524/YunusLo1545-HUB/refs/heads/main/YunusLo1545%20HUB"},
    {name = "Axe Hub", url = "https://raw.githubusercontent.com/zeroidxx/axe-hub/refs/heads/main/axehub%20nds.txt"}
}

-- Create script buttons
for i, script in ipairs(scripts) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 50)
    button.Position = UDim2.new(0, 0, 0, (i-1) * 60)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    button.Text = script.name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextScaled = true
    button.Font = Enum.Font.Gotham
    button.BorderSizePixel = 0
    button.Parent = scriptsFrame
    
    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = button
    
    -- Hover animation
    button.MouseEnter:Connect(function()
        local tween = TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(65, 65, 85)})
        tween:Play()
    end)
    
    button.MouseLeave:Connect(function()
        local tween = TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 45, 65)})
        tween:Play()
    end)
    
    -- Click animation and script execution
    button.MouseButton1Click:Connect(function()
        pcall(function()
            loadstring(game:HttpGet(script.url, true))()
        end)
    end)
end

scriptsFrame.CanvasSize = UDim2.new(0, 0, 0, #scripts * 60)

-- Executor components
local codeBox = Instance.new("TextBox")
codeBox.Size = UDim2.new(1, 0, 1, -50)
codeBox.Position = UDim2.new(0, 0, 0, 0)
codeBox.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
codeBox.TextColor3 = Color3.new(1, 1, 1)
codeBox.Text = "-- Enter your Lua code here\nprint('Hello World!')"
codeBox.TextXAlignment = Enum.TextXAlignment.Left
codeBox.TextYAlignment = Enum.TextYAlignment.Top
codeBox.Font = Enum.Font.Code
codeBox.TextSize = 14
codeBox.MultiLine = true
codeBox.ClearTextOnFocus = false
codeBox.Parent = executorFrame
local codeCorner = Instance.new("UICorner")
codeCorner.CornerRadius = UDim.new(0, 8)
codeCorner.Parent = codeBox

local executeButton = Instance.new("TextButton")
executeButton.Size = UDim2.new(0.48, 0, 0, 40)
executeButton.Position = UDim2.new(0, 0, 1, -40)
executeButton.BackgroundColor3 = Color3.fromRGB(85, 170, 85)
executeButton.Text = "Execute"
executeButton.TextColor3 = Color3.new(1, 1, 1)
executeButton.TextScaled = true
executeButton.Font = Enum.Font.GothamBold
executeButton.BorderSizePixel = 0
executeButton.Parent = executorFrame

local executeCorner = Instance.new("UICorner")
executeCorner.CornerRadius = UDim.new(0, 8)
executeCorner.Parent = executeButton

local clearButton = Instance.new("TextButton")
clearButton.Size = UDim2.new(0.48, 0, 0, 40)
clearButton.Position = UDim2.new(0.52, 0, 1, -40)
clearButton.BackgroundColor3 = Color3.fromRGB(170, 85, 85)
clearButton.Text = "Clear"
clearButton.TextColor3 = Color3.new(1, 1, 1)
clearButton.TextScaled = true
clearButton.Font = Enum.Font.GothamBold
clearButton.BorderSizePixel = 0
clearButton.Parent = executorFrame

local clearCorner = Instance.new("UICorner")
clearCorner.CornerRadius = UDim.new(0, 8)
clearCorner.Parent = clearButton

-- Hack buttons data
local hacks = {
    {name = "Infinite Jump", key = "infiniteJump"},
    {name = "God Mode", key = "godMode"},
    {name = "Noclip", key = "noclip"},
    {name = "Fly", key = "fly"},
    {name = "Speed Hack", key = "speedHack"},
    {name = "Jump Power", key = "jumpHack"},
    {name = "ESP", key = "esp"},
    {name = "Fullbright", key = "fullbright"},
    {name = "Walk on Water", key = "walkOnWater"},
    {name = "Auto Farm", key = "autoFarm"},
    {name = "Teleport to Spawn", key = "teleportToSpawn"},
    {name = "Freeze Character", key = "freezeCharacter"},
    {name = "Invisibility", key = "invisibility"},
    {name = "Click Teleport", key = "clickTeleport"},
    {name = "Auto Respawn", key = "autoRespawn"},
    {name = "Remove Gravity", key = "removeGravity"},
    {name = "Platform Stand", key = "platformStand"},
    {name = "Auto Jump", key = "autoJump"},
    {name = "Wall Climb", key = "wallClimb"},
    {name = "Swim in Air", key = "swimInAir"},
    {name = "No Fall Damage", key = "noFall"},
    {name = "Auto Walk", key = "autoWalk"},
    {name = "Spin Bot", key = "spinBot"},
    {name = "Head Spin", key = "headSpin"},
    {name = "Ragdoll", key = "ragdoll"},
    {name = "Fling", key = "fling"},
    {name = "Anti Kick", key = "antiKick"},
    {name = "Chat Spam", key = "chatSpam"},
    {name = "Auto Click", key = "autoClick"}
}

-- Create hack buttons
for i, hack in ipairs(hacks) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.48, 0, 0, 35)
    button.Position = UDim2.new((i-1) % 2 * 0.52, 0, 0, math.floor((i-1) / 2) * 45)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    button.Text = hack.name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextScaled = true
    button.Font = Enum.Font.Gotham
    button.BorderSizePixel = 0
    button.Parent = hacksFrame
    
    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 6)
    buttonCorner.Parent = button
    button.MouseButton1Click:Connect(function()
        hackStates[hack.key] = not hackStates[hack.key]
        if hackStates[hack.key] then
            button.BackgroundColor3 = Color3.fromRGB(85, 170, 85)
        else
            button.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    end
end)
    end

hacksFrame.CanvasSize = UDim2.new(0, 0, 0, math.ceil(#hacks / 2) * 45)

-- Tab switching
local function switchTab(activeTab)
    scriptsFrame.Visible = activeTab == "scripts"
    executorFrame.Visible = activeTab == "executor"
    hacksFrame.Visible = activeTab == "hacks"
    
    scriptsTab.BackgroundColor3 = activeTab == "scripts" and Color3.fromRGB(45, 45, 65) or Color3.fromRGB(35, 35, 50)
    executorTab.BackgroundColor3 = activeTab == "executor" and Color3.fromRGB(45, 45, 65) or Color3.fromRGB(35, 35, 50)
    hacksTab.BackgroundColor3 = activeTab == "hacks" and Color3.fromRGB(45, 45, 65) or Color3.fromRGB(35, 35, 50)
end

scriptsTab.MouseButton1Click:Connect(function() switchTab("scripts") end)
executorTab.MouseButton1Click:Connect(function() switchTab("executor") end)
hacksTab.MouseButton1Click:Connect(function() switchTab("hacks") end)

-- Executor functionality
executeButton.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(codeBox.Text)()
    end)
end)

clearButton.MouseButton1Click:Connect(function()
    codeBox.Text = "-- Enter your Lua code here\nprint('Hello World!')"
end)
-- Hack implementations
local connections = {}

-- Infinite Jump
local function toggleInfiniteJump()
    if hackStates.infiniteJump then
        connections.infiniteJump = UserInputService.JumpRequest:Connect(function()
            if character and character:FindFirstChild("Humanoid") then
                character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    else
        if connections.infiniteJump then
            connections.infiniteJump:Disconnect()
        end
    end
end

-- God Mode
local function toggleGodMode()
    if hackStates.godMode then
        connections.godMode = character.Humanoid.HealthChanged:Connect(function(health)
            if health < character.Humanoid.MaxHealth then
                character.Humanoid.Health = character.Humanoid.MaxHealth
            end
        end)
    else
        if connections.godMode then
            connections.godMode:Disconnect()
        end
    end
end

-- Noclip
local function toggleNoclip()
    if hackStates.noclip then
        connections.noclip = RunService.Stepped:Connect(function()
            if character then
                for _, part in pairs(character:GetChildren()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if connections.noclip then
            connections.noclip:Disconnect()
        end
        if character then
            for _, part in pairs(character:GetChildren()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- Fly
local function toggleFly()
    if hackStates.fly then
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = character.HumanoidRootPart
        
        connections.fly = RunService.Heartbeat:Connect(function()
            local moveVector = character.Humanoid.MoveDirection
            bodyVelocity.Velocity = Vector3.new(moveVector.X * 50, 0, moveVector.Z * 50)
            
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                bodyVelocity.Velocity = bodyVelocity.Velocity + Vector3.new(0, 50, 0)
            elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                bodyVelocity.Velocity = bodyVelocity.Velocity + Vector3.new(0, -50, 0)
            end
        end)
    else
        if connections.fly then
            connections.fly:Disconnect()
        end
        if character.HumanoidRootPart:FindFirstChild("BodyVelocity") then
            character.HumanoidRootPart.BodyVelocity:Destroy()
        end
    end
end

-- Speed Hack
local function toggleSpeedHack()
    if hackStates.speedHack then
        character.Humanoid.WalkSpeed = 100
    else
        character.Humanoid.WalkSpeed = 16
    end
end

-- Jump Hack
local function toggleJumpHack()
    if hackStates.jumpHack then
        character.Humanoid.JumpPower = 200
    else
        character.Humanoid.JumpPower = 50
    end
end

-- Monitor hack states
RunService.Heartbeat:Connect(function()
    if hackStates.infiniteJump ~= (connections.infiniteJump ~= nil) then
        toggleInfiniteJump()
    end
    if hackStates.godMode ~= (connections.godMode ~= nil) then
        toggleGodMode()
    end
    if hackStates.noclip ~= (connections.noclip ~= nil) then
        toggleNoclip()
    end
    if hackStates.fly ~= (connections.fly ~= nil) then
        toggleFly()
    end
    
    -- Simple toggles
    if hackStates.speedHack and character.Humanoid.WalkSpeed ~= 100 then
        toggleSpeedHack()
    elseif not hackStates.speedHack and character.Humanoid.WalkSpeed ~= 16 then
        toggleSpeedHack()
    end
    
    if hackStates.jumpHack and character.Humanoid.JumpPower ~= 200 then
        toggleJumpHack()
    elseif not hackStates.jumpHack and character.Humanoid.JumpPower ~= 50 then
        toggleJumpHack()
    end
end)

-- Close button functionality
closeButton.MouseButton1Click:Connect(function()
    -- Disconnect all hack connections
    for _, connection in pairs(connections) do
        if connection then
            connection:Disconnect()
        end
    end
    
    local closeTween = TweenService:Create(mainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 0, 0, 0)})
    closeTween:Play()
    closeTween.Completed:Connect(function()
        screenGui:Destroy()
    end)
end)

-- Entrance animation
mainFrame.Size = UDim2.new(0, 0, 0, 0)
local entranceTween = TweenService:Create(mainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back), {Size = UDim2.new(0, 500, 0, 400)})
entranceTween:Play()

-- Make draggable
local dragging = false
local dragStart = nil
local startPos = nil

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
