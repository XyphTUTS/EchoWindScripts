local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local function SetSpeed(Speed)
    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.WalkSpeed = math.clamp(Speed, 0, 200)
    end
end

local function ResetSpeed()
    SetSpeed(16)
end

SetSpeed(32)
