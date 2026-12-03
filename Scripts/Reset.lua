local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local function Reset()
    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.WalkSpeed = 16
        Humanoid.JumpPower = 50
        Humanoid.PlatformStand = false
    end

    local Camera = workspace.CurrentCamera

    if Camera then
        Camera.FieldOfView = 70
    end
end

Reset()
