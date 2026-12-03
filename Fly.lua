-- By @XyfenProductions

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer

local Flying = false
local Speed = 50

local Character
local Humanoid
local RootPart

local BodyVelocity
local BodyGyro
local FlyConnection

local function SetupCharacter()
    Character = Player.Character
    if not Character then return end

    Humanoid = Character:FindFirstChildOfClass("Humanoid")
    RootPart = Character:FindFirstChild("HumanoidRootPart")
end

local function StopFlying()
    Flying = false

    if FlyConnection then
        FlyConnection:Disconnect()
        FlyConnection = nil
    end

    if BodyVelocity then
        BodyVelocity:Destroy()
        BodyVelocity = nil
    end

    if BodyGyro then
        BodyGyro:Destroy()
        BodyGyro = nil
    end

    if Humanoid then
        Humanoid.PlatformStand = false
        Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

local function StartFlying()
    SetupCharacter()

    if not RootPart or not Humanoid then
        return
    end

    Flying = true

    BodyVelocity = Instance.new("BodyVelocity")
    BodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    BodyVelocity.Velocity = Vector3.zero
    BodyVelocity.Parent = RootPart

    BodyGyro = Instance.new("BodyGyro")
    BodyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    BodyGyro.P = 1e4
    BodyGyro.Parent = RootPart

    Humanoid.PlatformStand = true

    FlyConnection = RunService.RenderStepped:Connect(function()
        if not Flying or not RootPart then
            StopFlying()
            return
        end

        local Camera = workspace.CurrentCamera
        if not Camera then return end

        local Direction = Vector3.zero

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            Direction += Camera.CFrame.LookVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            Direction -= Camera.CFrame.LookVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            Direction -= Camera.CFrame.RightVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            Direction += Camera.CFrame.RightVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            Direction += Vector3.new(0, 1, 0)
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            Direction -= Vector3.new(0, 1, 0)
        end

        if Direction.Magnitude > 0 then
            Direction = Direction.Unit
        end

        BodyVelocity.Velocity = Direction * Speed
        BodyGyro.CFrame = Camera.CFrame
    end)
end

local function ToggleFly()
    if Flying then
        StopFlying()
    else
        StartFlying()
    end
end

Player.CharacterAdded:Connect(function()
    if Flying then
        StopFlying()
    end

    SetupCharacter()
end)

-- By @XyfenProductions
