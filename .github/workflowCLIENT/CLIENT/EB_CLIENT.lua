
--==================================================
-- EB BRASIL CLIENT HUB V4
-- Criador: EB BRASIL
-- Linguagem: Luau
--==================================================

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local Rayfield = loadstring(game:HttpGet(
    "https://sirius.menu/rayfield"
))()

local Settings = {
    WalkSpeed = 16,
    JumpPower = 50,
    FlySpeed = 50
}

local Window = Rayfield:CreateWindow({
    Name = "EB BRASIL | CLIENT HUB",
    LoadingTitle = "EB BRASIL",
    LoadingSubtitle = "Ultra Edition V4",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "EBBrasil",
        FileName = "ClientConfig"
    },
    KeySystem = false
})

local function Notify(title, message)
    Rayfield:Notify({
        Title = title,
        Content = message,
        Duration = 4
    })
end

local function GetHumanoid()
    local character = Player.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end

-- PRINCIPAL
local Main = Window:CreateTab("Principal", 4483362458)

Main:CreateParagraph({
    Title = "EB BRASIL HUB",
    Content = "Bem-vindo ao Client Hub V4!"
})

Main:CreateButton({
    Name = "Reaparecer",
    Callback = function()
        local humanoid = GetHumanoid()
        if humanoid then
            humanoid.Health = 0
        end
    end
})

-- MOVIMENTAÇÃO
local Movement = Window:CreateTab("Movimentação", 4483362458)

Movement:CreateSlider({
    Name = "WalkSpeed",
    Range = {16, 100},
    Increment = 1,
    CurrentValue = 16,
    Callback = function(value)
        Settings.WalkSpeed = value
        local humanoid = GetHumanoid()
        if humanoid then
            humanoid.WalkSpeed = value
        end
    end
})

Movement:CreateSlider({
    Name = "JumpPower",
    Range = {50, 150},
    Increment = 5,
    CurrentValue = 50,
    Callback = function(value)
        Settings.JumpPower = value
        local humanoid = GetHumanoid()
        if humanoid then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = value
        end
    end
})

Movement:CreateButton({
    Name = "Restaurar configurações",
    Callback = function()
        local humanoid = GetHumanoid()
        if humanoid then
            humanoid.WalkSpeed = 16
            humanoid.JumpPower = 50
        end
        Notify("Movimentação", "Configurações restauradas!")
    end
})

-- FLY
local Fly = Window:CreateTab("Fly", 4483362458)

Fly:CreateParagraph({
    Title = "Sistema Fly",
    Content = "Configurações de voo. A movimentação precisa de um controlador autorizado."
})

Fly:CreateSlider({
    Name = "Velocidade Fly",
    Range = {10, 100},
    Increment = 5,
    CurrentValue = 50,
    Callback = function(value)
        Settings.FlySpeed = value
        Notify("Fly", "Velocidade: " .. value)
    end
})

-- JOGADOR
local User = Window:CreateTab("Jogador", 4483362458)

User:CreateParagraph({
    Title = "Perfil",
    Content = "Nome: " .. Player.Name ..
        "\nApelido: " .. Player.DisplayName ..
        "\nUserId: " .. Player.UserId
})

User:CreateButton({
    Name = "Atualizar perfil",
    Callback = function()
        Notify("Perfil", "Informações atualizadas!")
    end
})

-- CONFIGURAÇÕES
local Config = Window:CreateTab("Configurações", 4483362458)

Config:CreateButton({
    Name = "Testar notificação",
    Callback = function()
        Notify("EB BRASIL", "Sistema funcionando!")
    end
})

Config:CreateButton({
    Name = "Fechar HUB",
    Callback = function()
        Rayfield:Destroy()
    end
})

-- RESPAWN
Player.CharacterAdded:Connect(function()
    task.wait(1)
    Notify("EB BRASIL", "Personagem carregado!")
end)

Notify("EB BRASIL HUB", "CLIENT V4 iniciado!")

