local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local Enabled = false
local Connection

local function SetNoclip(State)
    Enabled = State

    if Connection then
        Connection:Disconnect()
        Connection = nil
    end

    if not Enabled then
        return
    end

    Connection = RunService.Stepped:Connect(function()
        local Character = Player.Character
        if not Character then return end

        for _, Part in ipairs(Character:GetDescendants()) do
            if Part:IsA("BasePart") then
                Part.CanCollide = false
            end
        end
    end)
end

SetNoclip(true)
