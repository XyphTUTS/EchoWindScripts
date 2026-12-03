local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

local Window = WindUI:CreateWindow({
    Title = "EchoWind",
    Icon = "door-open",
    Author = "by @XyfenProductions",
    Folder = "Com.EchoMods.Roblox.EchoWind",

    Size = UDim2.fromOffset(580, 460),
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(850, 560),

    ToggleKey = Enum.KeyCode.LeftShift,
    Transparent = true,
    Theme = "Dark",
    Resizable = true,

    SideBarWidth = 200,
    BackgroundImageTransparency = 0.42,
    HideSearchBar = true,
    ScrollBarEnabled = false,

    User = {
        Enabled = false,
        Anonymous = false,

        Callback = function()
            print("User button clicked")
        end,
    },
})

local Settings = Window:Tab({
    Title = "Settings",
    Icon = "settings",
    Locked = false,
})

local Universal = Window:Tab({
    Title = "Universal",
    Locked = false,
})

local mm2 = Window:Tab({
    Title = "Murder Mystery 2",
    Icon = "bird",
    Locked = false,
})

 -- mm2 scripts
local RoleEsp = mm2:Toggle({
    Title = "ROLE ESP",
    Desc = "wall hacks with roles",
    Icon = "bird",
    Type = "Checkbox",
    Value = false, -- default value
    Callback = function(state) 
        loadstring(game:HttpGet("https://raw.githubusercontent.com/XyphTUTS/EchoWindScripts/refs/heads/main/Scripts/EspMM2.lua?token=GHSAT0AAAAAAESD3BYENZE7FYJVXDQMY6562YR26OQ")(state))
    end
})

-- Universal Scripts

local Toggle = Universal:Toggle({
    Title = "Fly",
    Icon = "bird",
    Type = "Checkbox",
    Value = false, -- default value
    Callback = function(state) 
        loadstring(game:HttpGet("https://raw.githubusercontent.com/XyphTUTS/EchoWindScripts/refs/heads/main/Scripts/Fly.lua?token=GHSAT0AAAAAAESD3BYEQH75Z7UONMYGZVYQ2YR3GEQ")(state))
    end
})

local Toggle = Universal:Toggle({
    Title = "Infinite Jump",
    Icon = "bird",
    Type = "Checkbox",
    Value = false, -- default value
    Callback = function(state) 
        loadstring(game:HttpGet("https://raw.githubusercontent.com/XyphTUTS/EchoWindScripts/refs/heads/main/Scripts/InfiniteJump.lua?token=GHSAT0AAAAAAESD3BYFPTTOYHOMZ5NJ4G362YR3H4A")(state))
    end
})

local Toggle = Universal:Toggle({
    Title = "SetSpeed",
    Icon = "bird",
    Type = "Checkbox",
    Value = false, -- default value
    Callback = function(state) 
        loadstring(game:HttpGet("https://raw.githubusercontent.com/XyphTUTS/EchoWindScripts/refs/heads/main/Scripts/SetSpeed.lua?token=GHSAT0AAAAAAESD3BYEVC34R4QUOHDEIY3Y2YR3HVQ")(state))
    end
})

local Toggle = Universal:Toggle({
    Title = "Noclip",
    Icon = "bird",
    Type = "Checkbox",
    Value = false, -- default value
    Callback = function(state) 
        loadstring(game:HttpGet("https://raw.githubusercontent.com/XyphTUTS/EchoWindScripts/refs/heads/main/Scripts/Noclip.lua?token=GHSAT0AAAAAAESD3BYFG55PASW7HJ22W2IS2YR3IHQ")(state))
    end
})

local Toggle = Universal:Toggle({
    Title = "Reset",
    Icon = "bird",
    Type = "Checkbox",
    Value = false, -- default value
    Callback = function(state) 
        loadstring(game:HttpGet("https://raw.githubusercontent.com/XyphTUTS/EchoWindScripts/refs/heads/main/Scripts/Reset.lua?token=GHSAT0AAAAAAESD3BYEE2AP35UM6EFSH27Y2YR3IMA")(state))
    end
})

-- Settings Scripts

