
-- EB BRASIL HUB | EB ADMIN
-- Identificação visual do administrador

local ADMIN_USER_ID = 8971706801

local Players = game:GetService("Players")
local player = Players.LocalPlayer

if not player then
    return
end

local isAdmin = player.UserId == ADMIN_USER_ID

if not isAdmin then
    warn("Acesso ao painel EB ADMIN não autorizado.")
    return
end

local gui = Instance.new("ScreenGui")
gui.Name = "EB_ADMIN_TAG"
gui.ResetOnSpawn = false

local tag = Instance.new("TextLabel")
tag.Name = "AdminTag"
tag.Size = UDim2.fromOffset(170, 36)
tag.Position = UDim2.new(0, 15, 0, 15)
tag.BackgroundColor3 = Color3.fromRGB(25, 20, 45)
tag.TextColor3 = Color3.fromRGB(255, 220, 80)
tag.Text = "👑 EB ADMIN"
tag.TextScaled = true
tag.Font = Enum.Font.GothamBold
tag.Parent = gui

gui.Parent = player:WaitForChild("PlayerGui")

print("EB ADMIN carregado.")
