local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local Enabled = true

local Connection

local function SetInfiniteJump(State)
    Enabled = State

    if Connection then
        Connection:Disconnect()
        Connection = nil
    end

    if not Enabled then
        return
    end

    Connection = UserInputService.JumpRequest:Connect(function()
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
end

SetInfiniteJump(true)
