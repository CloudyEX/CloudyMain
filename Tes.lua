local Fluent = loadstring(game:HttpGet("https://raw.githubusercontent.com/CloudyEX/CloudyMain/refs/heads/main/UI.lua"))()

local Window = Fluent:CreateWindow({
    Title = "Quantum | ID",
    TitleIcon = "rbxthumb://type=Asset&id=126397329085771&w=420&h=420",
    SubTitle = "UI Test Only",
    MinWindowSize = Vector2.new(440, 250),
    Size = UDim2.fromOffset(525, 290),
    Acrylic = false,
    Theme = "Quantum",
    MinimizeKey = Enum.KeyCode.LeftControl,
    MinimizeIcon = "rbxthumb://type=Asset&id=126397329085771&w=420&h=420"
})

pcall(function()
    if Window.SetMinimizeIcon then
        Window:SetMinimizeIcon("rbxthumb://type=Asset&id=126397329085771&w=420&h=420")
    end
end)

local InfoTab      = Window:AddTab({ Title = "Info", Icon = "rbxassetid://10723415903" })
local PlayersTab   = Window:AddTab({ Title = "Players", Icon = "rbxassetid://10747373176" })
local KaitunTab    = Window:AddTab({ Title = "Kaitun", Icon = "rbxassetid://10709818626" })
local MainTab      = Window:AddTab({ Title = "Automation", Icon = "rbxassetid://10723376114" })
local ExclusiveTab = Window:AddTab({ Title = "QH Fishing", Icon = "rbxassetid://10747376931" })
local FlyTab       = Window:AddTab({ Title = "Teleport", Icon = "rbxassetid://10734886004" })
local ShopTab      = Window:AddTab({ Title = "Shop", Icon = "rbxassetid://10734952273" })
local MiscTab      = Window:AddTab({ Title = "Misc", Icon = "rbxassetid://10734963400" })
local QuestTab     = Window:AddTab({ Title = "Quest", Icon = "rbxassetid://10723367380" })
local VisualTab    = Window:AddTab({ Title = "Visual", Icon = "rbxassetid://10723346959" })
local ConfigTab    = Window:AddTab({ Title = "Configuration", Icon = "rbxassetid://10734950309" })
