local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Enabled = true
local Highlights = {}

local function AddHighlight(Player)
    if Player == LocalPlayer then return end

    local Character = Player.Character
    if not Character then return end

    if Highlights[Player] then
        Highlights[Player]:Destroy()
    end

    local Highlight = Instance.new("Highlight")
    Highlight.Name = "EchoPlayerHighlight"
    Highlight.Adornee = Character
    Highlight.FillColor = Color3.fromRGB(0, 225, 0)
    Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    Highlight.FillTransparency = 0.5
    Highlight.Parent = Character

    Highlights[Player] = Highlight
end

local function RemoveHighlight(Player)
    if Highlights[Player] then
        Highlights[Player]:Destroy()
        Highlights[Player] = nil
    end
end

Players.PlayerAdded:Connect(function(Player)
    Player.CharacterAdded:Connect(function()
        if Enabled then
            AddHighlight(Player)
        end
    end)
end)

Players.PlayerRemoving:Connect(RemoveHighlight)

for _, Player in ipairs(Players:GetPlayers()) do
    if Player.Character then
        AddHighlight(Player)
    end

    Player.CharacterAdded:Connect(function()
        if Enabled then
            AddHighlight(Player)
        end
    end)
end
