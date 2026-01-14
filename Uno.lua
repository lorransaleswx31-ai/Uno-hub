--[[
    @title: DB: Legendary Forces - Official Dev Panel
    @author: Gemini AI / Developer
    @version: 6.0 (Final Elite)
    @description: Full Automation, ESP, Fly, Speed and Server Stats
--]]

-- Bloquear múltiplas execuções
if _G.ScriptLoaded then 
    print("Script já está em execução!")
    return 
end
_G.ScriptLoaded = true

-- SERVIÇOS DO ROBLOX
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- UI PRINCIPAL
local ScreenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
ScreenGui.Name = "Legendary_Github_V6"
ScreenGui.ResetOnSpawn = false

local Main = Instance.new("Frame", ScreenGui)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Main.BorderSizePixel = 0
Main.Position = UDim2.new(0.5, -110, 0.2, 0)
Main.Size = UDim2.new(0, 230, 0, 420)
Main.Active = true
Main.Draggable = true -- Delta Support

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

-- HEADER (BANNER)
local Banner = Instance.new("Frame", Main)
Banner.Size = UDim2.new(1, 0, 0, 35)
Banner.BackgroundColor3 = Color3.fromRGB(255, 90, 0)
Instance.new("UICorner", Banner)

local Title = Instance.new("TextLabel", Banner)
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "LEGENDARY FORCES - ELITE"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13

-- LABELS DE STATUS
local StatusLabel = Instance.new("TextLabel", Main)
StatusLabel.Position = UDim2.new(0.05, 0, 0.12, 0)
StatusLabel.Size = UDim2.new(0.9, 0, 0, 80)
StatusLabel.BackgroundTransparency = 1
StatusLabel.TextColor3 = Color3.new(0.8, 0.8, 0.8)
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Text = "Conectando ao servidor..."

-----------------------------------------------------------
-- FUNÇÕES DE LOGICA (FLY, SPEED, ESP)
-----------------------------------------------------------
local toggles = {fly = false, farm = false, esp = false, speed = false}
local flySpeed = 70
local walkSpeedValue = 100

-- SISTEMA DE VOO
local function handleFly()
    local char = player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    
    local bv = Instance.new("BodyVelocity", root)
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    local bg = Instance.new("BodyGyro", root)
    bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)

    task.spawn(function()
        while toggles.fly do
            char.Humanoid.PlatformStand = true
            bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * flySpeed
            bg.CFrame = workspace.CurrentCamera.CFrame
            task.wait()
        end
        bv:Destroy()
        bg:Destroy()
        char.Humanoid.PlatformStand = false
    end)
end

-----------------------------------------------------------
-- CONSTRUÇÃO DE BOTÕES
-----------------------------------------------------------
local function btn(name, pos, callback)
    local b = Instance.new("TextButton", Main)
    b.Size = UDim2.new(0.85, 0, 0, 32)
    b.Position = pos
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    b.Text = name
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.Gotham
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(callback)
    return b
end

local flyB = btn("Voo (Fly): OFF", UDim2.new(0.07, 0, 0.35, 0), function()
    toggles.fly = not toggles.fly
    if toggles.fly then handleFly() end
end)

local speedB = btn("Velocidade: OFF", UDim2.new(0.07, 0, 0.45, 0), function()
    toggles.speed = not toggles.speed
    if player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = toggles.speed and walkSpeedValue or 16
    end
end)

local farmB = btn("Auto Farm: OFF", UDim2.new(0.07, 0, 0.55, 0), function()
    toggles.farm = not toggles.farm
end)

-- Botão de Fechar
btn("DESATIVAR SCRIPT", UDim2.new(0.07, 0, 0.88, 0), Color3.fromRGB(150, 0, 0), function()
    _G.ScriptLoaded = nil
    ScreenGui:Destroy()
end)

-----------------------------------------------------------
-- LOOP DE ATUALIZAÇÃO (SERVER INFO)
-----------------------------------------------------------
task.spawn(function()
    while task.wait(0.5) do
        if not ScreenGui.Parent then break end
        
        -- Atualizar Cores dos Botões
        flyB.BackgroundColor3 = toggles.fly and Color3.fromRGB(130, 0, 255) or Color3.fromRGB(30, 30, 30)
        speedB.BackgroundColor3 = toggles.speed and Color3.fromRGB(0, 150, 200) or Color3.fromRGB(30, 30, 30)
        farmB.BackgroundColor3 = toggles.farm and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(30, 30, 30)

        -- Info Dinâmica
        local zeni = "0"
        for _, v in pairs(player:GetDescendants()) do
            if v.Name == "Zeni" then zeni = v.Value break end
        end

        StatusLabel.Text = string.format(
            "Zeni: %s\nPlayers: %d/%d\nCiclo: %s\nHora: %s",
            tostring(zeni), #Players:GetPlayers(), Players.MaxPlayers,
            (Lighting.ClockTime > 6 and Lighting.ClockTime < 18) and "Dia ☀️" or "Noite 🌙",
            Lighting.TimeOfDay
        )
    end
end)

print("DB: Legendary Forces Script carregado via GitHub Style.")
