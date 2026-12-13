local Fluent = loadstring(game:HttpGet("https://raw.githubusercontent.com/CloudyEX/CloudyMain/refs/heads/main/UI.lua"))()

local MarketplaceService = game:GetService("MarketplaceService")
local TeleportService = game:GetService("TeleportService")
local supportedMaps = {["121864768012064"] = "Fish it"}
local success, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
local mapName = success and info.Name or "Unknown"
local isSupported = supportedMaps[tostring(game.PlaceId)] ~= nil

local Window = Fluent:CreateWindow({
    Title = "Quantum | ID",
    TitleIcon = "rbxthumb://type=Asset&id=126397329085771&w=420&h=420",
    SubTitle = "versi 1.0.4.0 Fish it",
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
local CraftAbilityTab = nil
local AquariumTab  = nil
local FlyTab       = Window:AddTab({ Title = "Teleport", Icon = "rbxassetid://10734886004" })
local ShopTab      = Window:AddTab({ Title = "Shop", Icon = "rbxassetid://10734952273" })
local EventTab     = Window:AddTab({ Title = "Event", Icon = "rbxassetid://10723367380" })
local MiscTab      = Window:AddTab({ Title = "Misc", Icon = "rbxassetid://10734963400" })
local QuestTab     = Window:AddTab({ Title = "Quest", Icon = "rbxassetid://10723367380" })
local VisualTab    = Window:AddTab({ Title = "Visual", Icon = "rbxassetid://10723346959" })
local ConfigTab    = Window:AddTab({ Title = "Configuration", Icon = "rbxassetid://10734950309" })

pcall(function()
    if Fluent.SaveManager then
        Fluent.SaveManager:SetLibrary(Fluent)
        Fluent.SaveManager:SetFolder("QuantumID/FishIt")
        Fluent.SaveManager:BuildConfigSection(ConfigTab)
    end
    if Fluent.InterfaceManager then
        Fluent.InterfaceManager:SetLibrary(Fluent)
        Fluent.InterfaceManager:SetFolder("QuantumID/FishIt")
        Fluent.InterfaceManager:BuildInterfaceSection(ConfigTab)
    end
end)

local cloneref = (cloneref or clonereference or function(i) return i end)
local Players = cloneref(game:GetService("Players"))
local ReplicatedStorage = cloneref(game:GetService("ReplicatedStorage"))
local RunService = cloneref(game:GetService("RunService"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local HttpService = cloneref(game:GetService("HttpService"))
local Stats = cloneref(game:GetService("Stats"))
local Lighting = cloneref(game:GetService("Lighting"))
local Workspace = cloneref(game:GetService("Workspace"))
local CoreGui = cloneref(game:GetService("CoreGui"))
local TweenService = cloneref(game:GetService("TweenService"))

local LocalPlayer
repeat task.wait() until Players.LocalPlayer
LocalPlayer = Players.LocalPlayer

_G.S = _G.S or {}
_G.S.Players = Players
_G.S.ReplicatedStorage = ReplicatedStorage
_G.S.RunService = RunService
_G.S.UserInputService = UserInputService
_G.S.HttpService = HttpService
_G.S.Stats = Stats
_G.S.Lighting = Lighting
_G.S.Workspace = Workspace
_G.S.CoreGui = CoreGui
_G.S.TweenService = TweenService
_G.S.LocalPlayer = LocalPlayer
_G.S.isMobile = UserInputService.TouchEnabled

local _scriptInitialized = false
local _uiReady = false
local function NotifySuccess(title, text)
    if not _scriptInitialized then return end
    pcall(function() if Fluent and Fluent.Notify then Fluent:Notify({ Title = "[OK] "   .. title, Content = text, Duration = 3, Icon = "rbxassetid://10709790387" }) end end)
end

local function NotifyWarning(title, text)
    if not _scriptInitialized then return end
    pcall(function() if Fluent and Fluent.Notify then Fluent:Notify({ Title = "[WARN] " .. title, Content = text, Duration = 3, Icon = "rbxassetid://10709753149" }) end end)
end

local function NotifyError(title, text)
    if not _scriptInitialized then return end
    pcall(function() if Fluent and Fluent.Notify then Fluent:Notify({ Title = "[ERR] "  .. title, Content = text, Duration = 3, Icon = "rbxassetid://10747383819" }) end end)
end

local function NotifyInfo(title, text)
    if not _scriptInitialized then return end
    pcall(function() if Fluent and Fluent.Notify then Fluent:Notify({ Title = "[INFO] " .. title, Content = text, Duration = 3, Icon = "rbxassetid://10723415903" }) end end)
end
local net
pcall(function()
    net = ReplicatedStorage:WaitForChild("Packages", 10)
        :WaitForChild("_Index", 10)
        :WaitForChild("sleitnick_net@0.2.0", 10)
        :WaitForChild("net", 10)
end)

local function GetServerRemote(targetName)
    if not net then return nil end
    local allRemotes = net:GetChildren()
    for i, remote in ipairs(allRemotes) do
        if remote.Name == targetName then
            if allRemotes[i + 1] then return allRemotes[i + 1] end
        end
    end
    return nil
end

local function GetServerRemoteReverse(targetName)
    if not net then return nil end
    local allRemotes = net:GetChildren()
    for i, remote in ipairs(allRemotes) do
        if remote.Name == targetName then
            if allRemotes[i - 1] then return allRemotes[i - 1] end
        end
    end
    return nil
end

local function CallRemote(remote, ...)
    if not remote then return false end
    local ok = false
    if remote:IsA("RemoteFunction") then
        ok = pcall(function(...) remote:InvokeServer(...) end, ...)
    elseif remote:IsA("RemoteEvent") then
        ok = pcall(function(...) remote:FireServer(...) end, ...)
    end
    return ok
end

local PingMonitor = {History={}, MaxSamples=10, CurrentPing=50, AveragePing=50, Jitter=0, LastSample=tick()}
function PingMonitor:GetPing()
    local networkStats = Stats:FindFirstChild("Network")
    if networkStats and networkStats:FindFirstChild("ServerStatsItem") then
        local pingData = networkStats.ServerStatsItem:FindFirstChild("Data Ping")
        if pingData then local val = pingData:GetValue(); if val then return math.floor(val) end end
    end
    return 50
end

function PingMonitor:Update()
    local now = tick()
    if now - self.LastSample < 0.5 then return end
    self.LastSample = now
    local currentPing = self:GetPing()
    self.CurrentPing = currentPing
    table.insert(self.History, currentPing)
    if #self.History > self.MaxSamples then table.remove(self.History, 1) end
    local total, minP, maxP = 0, math.huge, 0
    for _, p in ipairs(self.History) do
        total = total + p
        if p < minP then minP = p end
        if p > maxP then maxP = p end
    end
    self.AveragePing = math.floor(total / #self.History)
    self.Jitter = maxP - minP
end

function PingMonitor:IsStable() return self.Jitter < 30 and self.AveragePing < 150 end

local Replion, PlayerData, ItemUtility, TierUtility
local Controllers = {}

local function FindReplionModule()
    local packages = ReplicatedStorage:FindFirstChild("Packages")
    if not packages then return nil end
    local direct = packages:FindFirstChild("Replion")
    if direct then return direct end
    local idx = packages:FindFirstChild("_Index")
    if idx then
        for _, child in ipairs(idx:GetChildren()) do
            if child.Name:find("ytrev_replion") or child.Name:find("replion") then
                local mod = child:FindFirstChild("replion")
                if mod then return mod end
            end
        end
    end
    return nil
end

pcall(function()
    local replionModule = FindReplionModule()
    if replionModule then
        Replion = require(replionModule)
        PlayerData = Replion.Client:WaitReplion("Data")
    end
    ItemUtility = require(ReplicatedStorage.Shared.ItemUtility)
    TierUtility = require(ReplicatedStorage:WaitForChild("Shared", 5):WaitForChild("TierUtility", 5))
end)

local function GetPlayerDataReplion()
    local result = nil
    pcall(function()
        if PlayerData then
            result = PlayerData
        else
            local replionModule = FindReplionModule()
            if replionModule then
                result = require(replionModule).Client:WaitReplion("Data", 5)
            end
        end
    end)
    return result or PlayerData or nil
end

pcall(function()
    local ctrl = ReplicatedStorage:FindFirstChild("Controllers") or ReplicatedStorage:WaitForChild("Controllers", 5)
    if ctrl then
        local notifCtrl = ctrl:FindFirstChild("NotificationController")
        if notifCtrl then Controllers.Notification = require(notifCtrl) end
        local vfxCtrl = ctrl:FindFirstChild("VFXController")
        if vfxCtrl then Controllers.VFX = require(vfxCtrl) end
        local fishCtrl = ctrl:FindFirstChild("FishingController")
        if fishCtrl then Controllers.Fishing = require(fishCtrl) end
        local autoFishCtrl = ctrl:FindFirstChild("AutoFishingController")
        if autoFishCtrl then Controllers.AutoFishing = require(autoFishCtrl) end
        local backCtrl = ctrl:FindFirstChild("BackpackController")
        if backCtrl then Controllers.Backpack = require(backCtrl) end
    end
end)

local origPlaySmallItemObtained
pcall(function()
    if isMobile and Controllers.Notification and Controllers.Notification.PlaySmallItemObtained then
        origPlaySmallItemObtained = Controllers.Notification.PlaySmallItemObtained
    end
end)

local Events = {}
local function loadRemotes()
    local loaded, failed = 0, 0
    local remoteList = {
    cancel_fishing_input    = "CancelFishingInputs",
    cancel_fishing_input    = "CancelFishingInputs",
    minigame_remote         = "RequestFishingMinigameStarted",
    finish_remote           = "CatchFishCompleted",
    equip_tool_remote       = "EquipToolFromHotbar",
    equip_item              = "EquipItem",
    charge_rod_remote       = "ChargeFishingRod",
    sell_all_items          = "SellAllItems",
    un_equip_tool           = "UnequipToolFromHotbar",
    favorite_item           = "FavoriteItem",
    purchase_weather        = "PurchaseWeatherEvent",
    activate_enchant        = "ActivateEnchantingAltar",
    second_active_enchant   = "ActivateSecondEnchantingAltar",
    spawn_totem             = "SpawnTotem",
    get_drops               = "GetDrops",
    claim_relic             = "ClaimRelic",
    search_pickup           = "SearchPickup",
    gain_access_to_maze     = "GainAccessToMaze",
    pirate_chest            = "ClaimPirateChest",
    unequip_item            = "UnequipItem",
    consume_potion          = "ConsumePotion",
    consume_cave_crystal    = "ConsumeCaveCrystal",
    purchase_bait_remote    = "PurchaseBait",
    purchase_rod_remote     = "PurchaseFishingRod",
    purchase_charm          = "PurchaseCharm",
    equip_charm             = "EquipCharm",
    unequip_charm           = "UnequipCharm",
    purchase_merchant_item  = "PurchaseMarketItem",
    fishing_radar           = "UpdateFishingRadar",
    diving_gear             = "EquipOxygenTank",
    update_auto_fishing     = "UpdateAutoFishingState",
    fishing_stopped         = "FishingStopped",
    bait_cast_visual        = "BaitCastVisual",
    bait_destroyed          = "BaitDestroyed",
    ability_roll_remote     = "RequestAbilityRoll",
    rod_crafting_click      = "RodCraftingMinigameClick",
    start_rod_crafting      = "StartRodCraftingMinigame",
    finish_rod_crafting     = "FinishRodCraftingMinigame",
    play_rod_crafting       = "PlayRodCraftingMinigame",
    equip_pet               = "Pets/Equip",
    unequip_pet             = "Pets/Unequip",
    caught_pet_fish_visual  = "Pets/CaughtFishVisual",
    instant_craft           = "InstantCraft",
    sell_item               = "SellItem",
    start_crafting          = "StartCrafting",
    confirm_crafting        = "ConfirmCrafting",
    fishNotif               = "ObtainedNewFishNotification",
    fish_caught             = "FishCaught",
    }
    for key, remoteName in pairs(remoteList) do
        local remote = GetServerRemote(remoteName) or GetServerRemote("RF/" .. remoteName) or GetServerRemote("RE/" .. remoteName)
        Events[key] = remote
        if remote then loaded = loaded + 1
        else failed = failed + 1 end
    end
    Events.UpdateAutoFishing = Events.update_auto_fishing or GetServerRemote("RF/UpdateAutoFishingState") or (net and net:FindFirstChild("RF/UpdateAutoFishingState"))
    Events.equip = Events.equip_tool_remote or GetServerRemote("RE/EquipToolFromHotbar") or GetServerRemote("RF/EquipToolFromHotbar") or (net and net:FindFirstChild("RE/EquipToolFromHotbar"))
    Events.equipToolRemote = Events.equip_tool_remote or GetServerRemote("RE/EquipToolFromHotbar") or GetServerRemote("RF/EquipToolFromHotbar") or (net and net:FindFirstChild("RE/EquipToolFromHotbar"))
    Events.equipItemRemote = Events.equip_item or GetServerRemote("RE/EquipItem") or GetServerRemote("RF/EquipItem") or (net and net:FindFirstChild("RE/EquipItem"))
    Events.cancel_fishing_input = Events.cancel_fishing_input or GetServerRemote("RF/CancelFishingInputs") or (net and net:FindFirstChild("RF/CancelFishingInputs"))
    return loaded, failed
end
local loadedCount, failedCount = loadRemotes()

local Config = {
    AutoCatch = false, CatchDelay = 0.7,
    UB = {Active = false, UseCastMode = true, CastMode = "Perfect", Settings = {CastDelay = 0.3, HookDelay = 0.3}, Remotes = {}, Stats = {castCount = 0, startTime = 0.0}},
    amblatant = false, antiOKOK = false, autoFishing = false, PerfectionEnchant = false,
    AutoSellState = false, AutoSellMethod = "Timer", AutoSellValue = 50,
    AutoFavoriteState = false, AutoUnfavoriteState = false,
    SelectedRarities = {}, SelectedMutations = {},
    AutoTotem = false, SelectedTotemID = 0,
    CustomWebhook = false, CustomWebhookUrl = "", CustomWebhookRarities = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Secret", "Forgotten"},
    WebhookDiscordId = "", WebhookMentionTiers = {},
    DisableAnimations = false, HookNotif = false,
    DisableObtained = false, DisablePopUp = false,
    WalkOnWater = false,
    AutoEvent = false, NotifDelay = 0.1,
    NotifCount = 1, UBNotifDurationMult = 2.0,
    CastMode = "Perfect",
    CatchQuality = "Perfect",

    AutoSpin = false,
    AutoConsumePotion = false,
    AutoClaimBounty = false,
    FishingRadar = false,

    DropCollectRadius = 50,

    autoForgotten = false,
    autoSecret = false,

    YTTA = {Active = false, Settings = {QHDelay = 2.8671, CancelDelay = 0.3}, NotifCount = 3, NotifDelay = 0.1},
}

_G.QHBetaAnimSpeed = false

local _instanceId = math.random(1, 999999)
local _logPrefix = "[QH_" .. _instanceId .. "]"

_hookedRemotes = _hookedRemotes or {}
_prevInventoryUUIDs = _prevInventoryUUIDs or {}
_lastCatchTimestamps = _lastCatchTimestamps or {}
_fishNotifHistory = _fishNotifHistory or {}
_maxFishHistory = _maxFishHistory or 15
lastValidFishCaught = lastValidFishCaught or {}
lastValidCaughtVisual = lastValidCaughtVisual or {}
lastValidFishNotif = lastValidFishNotif or {}
_lastRealFishNotifTime = _lastRealFishNotifTime or 0
saveCount = saveCount or 0
_sessionCatchCount = _sessionCatchCount or 0

local Tasks = {}
local needCast = true
local skip = false
local isCaught = false
local lastTimeFishCaught = nil
local blatantFishCycleCount = 1

local function GetCatchQuality(castMode)
    if castMode == "Perfect" then
        return "Perfect"
    end
    return "Good"
end

local function GetCastingQualityParam(useCastMode, castMode)
    if not useCastMode then return 0 end
    if castMode == "Perfect" then return 1 end
    return 0
end

local function GetCastingWait(castDelay)
    return math.max(castDelay or 0.2, 0.001)
end

local function GetNewestFishFromInventory()
    local newest = nil
    pcall(function()
        local replion = PlayerData
        if not replion then return end
        local invData
        pcall(function() invData = replion:GetExpect("Inventory") end)
        if not invData or not invData.Items then return end
        local newUUIDs = {}
        for _, item in ipairs(invData.Items) do
            local key = tostring(item.UUID or item.Id or "")
            newUUIDs[key] = true
            if item.Id and not _prevInventoryUUIDs[key] then
                newest = item
            end
        end
        _prevInventoryUUIDs = newUUIDs
    end)
    return newest
end

local function ExtractFishNotifArgs(raw)
    if not raw or #raw == 0 then return nil end
    local id, meta, inv = nil, nil, nil
    if type(raw[1]) == "string" then
        if type(raw[2]) == "table" then
            inv = raw[2]
            id = inv.Id or inv.id or inv.ItemId
            meta = inv.Metadata or inv.metadata
        elseif type(raw[2]) == "number" or type(raw[2]) == "string" then
            id = raw[2]
            if type(raw[3]) == "table" then meta = raw[3] end
            if type(raw[4]) == "table" then inv = raw[4] end
        end
    elseif type(raw[1]) == "number" or type(raw[1]) == "string" then
        id = raw[1]
        if type(raw[2]) == "table" then meta = raw[2] end
        if type(raw[3]) == "table" then inv = raw[3] end
    elseif type(raw[1]) == "table" then
        inv = raw[1]
        id = inv.Id or inv.id or inv.ItemId
        meta = inv.Metadata or inv.metadata
    end
    if not id then return nil end
    return {id, meta or {}, inv or {Id = id, Metadata = meta or {}}}
end

local TextNotificationController = nil
pcall(function()
    TextNotificationController = require(ReplicatedStorage.Controllers.TextNotificationController)
end)

local _animSpeedHooked = false
local function EnsureAnimSpeedHook()
    if _animSpeedHooked then return end
    _animSpeedHooked = true
    pcall(function()
        local AnimationController = require(ReplicatedStorage.Controllers.AnimationController)
        if not AnimationController or not AnimationController.PlayAnimation then return end
        local oldPlay = AnimationController.PlayAnimation
        AnimationController.PlayAnimation = function(self, animName, ...)
            local track, info = oldPlay(self, animName, ...)
            local speedUp = (not (Config.YTTA and Config.YTTA.Active))
                and (not Config.amblatant)
                and (_G.QHBetaAnimSpeed or (Config.UB and Config.UB.Active) or (Config.InstantV2 and Config.InstantV2.Active))
            if speedUp and animName == "FishCaught" and track then
                pcall(function() track:AdjustSpeed(7) end)
            end
            return track, info
        end
    end)
end

local function DisconnectFishCaughtNotifHook()
    if _G.FishCaughtConn then
        pcall(function() _G.FishCaughtConn:Disconnect() end)
        _G.FishCaughtConn = nil
    end
end

local function EnsureFishCaughtNotifHook()
    if _G.FishCaughtConn then return end
    local FishCaughtRemote = Events.fish_caught or GetServerRemote("RE/FishCaught")
    if FishCaughtRemote and FishCaughtRemote:IsA("RemoteEvent") then
        _G.FishCaughtConn = FishCaughtRemote.OnClientEvent:Connect(function(fishId, _, _, fishData)
            task.spawn(function()
                task.wait(0.1)

                local quantity = 1
                if type(fishData) == "table" and fishData.Quantity then
                    quantity = fishData.Quantity
                end

                local notifTable = {
                    Type = "Item",
                    ItemType = "Fish",
                    ItemId = fishId,
                    Quantity = quantity,
                }

                pcall(function()
                    if TextNotificationController and TextNotificationController.DeliverNotification then
                        TextNotificationController:DeliverNotification(notifTable)
                    end
                end)
            end)
        end)
    end
end

DisconnectFishCaughtNotifHook()

_G.QHInstances = _G.QHInstances or {}
_G.QHInstances[_instanceId] = _G.QHInstances[_instanceId] or {
    SavedData = {FishCaught = {}, CaughtVisual = {}, FishNotif = {}},
    NotifQueue = {},
    NotifActive = 0
}

_G.SavedData = _G.SavedData or {FishCaught = {}, CaughtVisual = {}, FishNotif = {}}
_G.NotifQueue = _G.NotifQueue or {}
_G.NotifActive = _G.NotifActive or 0

local FreeCam = {}
do
    local Camera = workspace.CurrentCamera
    local isActive = false
    local savedState = {}
    local cameraPos = Vector3.zero
    local yaw = 0
    local pitch = 0
    local deltaYaw = 0
    local deltaPitch = 0

    local inputState = {
        W = 0, A = 0, S = 0, D = 0,
        E = 0, Q = 0, Space = 0, Ctrl = 0,
        Shift = 0
    }
    local rotating = false
    local activeTouches = {}

    local renderConn = nil
    local inputBeganConn = nil
    local inputEndedConn = nil
    local inputChangedConn = nil
    local charAddedConn = nil

    _G.FreeCamSpeed = _G.FreeCamSpeed or 5
    _G.FreeCamSensitivity = _G.FreeCamSensitivity or 5

    local function resetInput()
        inputState.W = 0
        inputState.A = 0
        inputState.S = 0
        inputState.D = 0
        inputState.E = 0
        inputState.Q = 0
        inputState.Space = 0
        inputState.Ctrl = 0
        inputState.Shift = 0
        rotating = false
        activeTouches = {}
        deltaYaw = 0
        deltaPitch = 0
    end

    local function onInputBegan(input, gameProcessed)
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode == Enum.KeyCode.W then inputState.W = 1
            elseif input.KeyCode == Enum.KeyCode.S then inputState.S = 1
            elseif input.KeyCode == Enum.KeyCode.A then inputState.A = 1
            elseif input.KeyCode == Enum.KeyCode.D then inputState.D = 1
            elseif input.KeyCode == Enum.KeyCode.E or input.KeyCode == Enum.KeyCode.Space then inputState.E = 1
            elseif input.KeyCode == Enum.KeyCode.Q or input.KeyCode == Enum.KeyCode.LeftControl then inputState.Q = 1
            elseif input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then inputState.Shift = 1
            end
        elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
            rotating = true
        elseif input.UserInputType == Enum.UserInputType.Touch then
            local vp = Camera.ViewportSize
            local pos = Vector2.new(input.Position.X, input.Position.Y)
            if pos.X < vp.X * 0.45 then
                activeTouches[input] = { Type = "Move", StartPos = pos }
            else
                activeTouches[input] = { Type = "Look", StartPos = pos }
            end
        end
    end

    local function onInputEnded(input, gameProcessed)
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode == Enum.KeyCode.W then inputState.W = 0
            elseif input.KeyCode == Enum.KeyCode.S then inputState.S = 0
            elseif input.KeyCode == Enum.KeyCode.A then inputState.A = 0
            elseif input.KeyCode == Enum.KeyCode.D then inputState.D = 0
            elseif input.KeyCode == Enum.KeyCode.E or input.KeyCode == Enum.KeyCode.Space then inputState.E = 0
            elseif input.KeyCode == Enum.KeyCode.Q or input.KeyCode == Enum.KeyCode.LeftControl then inputState.Q = 0
            elseif input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then inputState.Shift = 0
            end
        elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
            rotating = false
        elseif input.UserInputType == Enum.UserInputType.Touch then
            local data = activeTouches[input]
            if data and data.Type == "Move" then
                inputState.W = 0
                inputState.S = 0
                inputState.A = 0
                inputState.D = 0
            end
            activeTouches[input] = nil
        end
    end

    local function onInputChanged(input, gameProcessed)
        local sensFactor = (_G.FreeCamSensitivity or 5) / 5
        if rotating and input.UserInputType == Enum.UserInputType.MouseMovement then
            local sens = 0.003 * sensFactor
            deltaYaw = deltaYaw - input.Delta.X * sens
            deltaPitch = deltaPitch - input.Delta.Y * sens
        elseif input.UserInputType == Enum.UserInputType.Touch then
            local data = activeTouches[input]
            if data then
                if data.Type == "Look" then
                    local sens = 0.004 * sensFactor
                    deltaYaw = deltaYaw - input.Delta.X * sens
                    deltaPitch = deltaPitch - input.Delta.Y * sens
                elseif data.Type == "Move" and data.StartPos then
                    local curr = Vector2.new(input.Position.X, input.Position.Y)
                    local diff = curr - data.StartPos
                    local deadzone = 8
                    local maxDist = 50

                    if math.abs(diff.Y) > deadzone then
                        inputState.W = math.clamp(-diff.Y / maxDist, 0, 1)
                        inputState.S = math.clamp(diff.Y / maxDist, 0, 1)
                    else
                        inputState.W = 0
                        inputState.S = 0
                    end

                    if math.abs(diff.X) > deadzone then
                        inputState.D = math.clamp(diff.X / maxDist, 0, 1)
                        inputState.A = math.clamp(-diff.X / maxDist, 0, 1)
                    else
                        inputState.D = 0
                        inputState.A = 0
                    end
                end
            end
        elseif input.UserInputType == Enum.UserInputType.MouseWheel then
            local change = input.Position.Z > 0 and 1 or -1
            _G.FreeCamSpeed = math.clamp((_G.FreeCamSpeed or 5) + change, 1, 20)
        end
    end

    local function StepFreecam(dt)
        if not isActive then return end

        pitch = math.clamp(pitch + deltaPitch, -math.rad(89.5), math.rad(89.5))
        yaw = (yaw + deltaYaw) % (2 * math.pi)
        deltaPitch = 0
        deltaYaw = 0

        local rotCF = CFrame.fromEulerAnglesYXZ(pitch, yaw, 0)
        local forwardVec = rotCF.LookVector
        local rightVec = rotCF.RightVector
        local upVec = Vector3.new(0, 1, 0)

        local moveDir = Vector3.zero
        if inputState.W > 0 then moveDir = moveDir + forwardVec * inputState.W end
        if inputState.S > 0 then moveDir = moveDir - forwardVec * inputState.S end
        if inputState.D > 0 then moveDir = moveDir + rightVec * inputState.D end
        if inputState.A > 0 then moveDir = moveDir - rightVec * inputState.A end
        if inputState.E > 0 or inputState.Space > 0 then moveDir = moveDir + upVec end
        if inputState.Q > 0 or inputState.Ctrl > 0 then moveDir = moveDir - upVec end

        if moveDir.Magnitude > 0 then
            moveDir = moveDir.Unit
        end

        local baseSpeed = (_G.FreeCamSpeed or 5) * 16
        local boostMult = (inputState.Shift > 0) and 3 or 1
        cameraPos = cameraPos + moveDir * (baseSpeed * boostMult * dt)

        Camera.CFrame = CFrame.new(cameraPos) * rotCF
        Camera.FieldOfView = savedState.Fov or 70
    end

    function FreeCam.Enable()
        if isActive then return end
        isActive = true

        Camera = workspace.CurrentCamera
        savedState.CameraType = Camera.CameraType
        savedState.CameraCFrame = Camera.CFrame
        savedState.Fov = Camera.FieldOfView
        savedState.MouseBehavior = UserInputService.MouseBehavior
        savedState.MouseIconEnabled = UserInputService.MouseIconEnabled
        savedState.Subject = Camera.CameraSubject

        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            savedState.HrpAnchored = hrp.Anchored
            hrp.Anchored = true
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
        end

        pcall(function()
            local PlayerModule = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"))
            PlayerModule:GetControls():Disable()
        end)

        Camera.CameraType = Enum.CameraType.Scriptable
        cameraPos = savedState.CameraCFrame.Position

        local rx, ry, rz = savedState.CameraCFrame:ToEulerAnglesYXZ()
        pitch = rx
        yaw = ry
        deltaPitch = 0
        deltaYaw = 0

        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
        resetInput()

        inputBeganConn = UserInputService.InputBegan:Connect(onInputBegan)
        inputEndedConn = UserInputService.InputEnded:Connect(onInputEnded)
        inputChangedConn = UserInputService.InputChanged:Connect(onInputChanged)
        renderConn = RunService.RenderStepped:Connect(StepFreecam)
        if not charAddedConn then
            charAddedConn = LocalPlayer.CharacterAdded:Connect(function()
                if isActive then
                    FreeCam.Disable()
                end
            end)
        end

        NotifySuccess("FreeCam", "FreeCam aktif!")
    end

    function FreeCam.Disable()
        if not isActive then return end
        isActive = false

        if renderConn then renderConn:Disconnect(); renderConn = nil end
        if inputBeganConn then inputBeganConn:Disconnect(); inputBeganConn = nil end
        if inputEndedConn then inputEndedConn:Disconnect(); inputEndedConn = nil end
        if inputChangedConn then inputChangedConn:Disconnect(); inputChangedConn = nil end
        if charAddedConn then charAddedConn:Disconnect(); charAddedConn = nil end

        resetInput()

        pcall(function()
            local PlayerModule = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"))
            PlayerModule:GetControls():Enable()
        end)

        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")

        if hrp then
            hrp.Anchored = savedState.HrpAnchored or false
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
        end

        Camera = workspace.CurrentCamera
        if Camera then
            Camera.CameraType = Enum.CameraType.Custom
            if hum then
                Camera.CameraSubject = hum
            elseif hrp then
                Camera.CameraSubject = hrp
            end
            Camera.FieldOfView = savedState.Fov or 70

            if hrp then
                local targetPos = hrp.Position + Vector3.new(0, 2, 0)
                local camPos = targetPos - (hrp.CFrame.LookVector * 12) + Vector3.new(0, 3, 0)
                Camera.CFrame = CFrame.new(camPos, targetPos)
            end
        end

        task.defer(function()
            local currentCam = workspace.CurrentCamera
            if currentCam and not isActive then
                currentCam.CameraType = Enum.CameraType.Custom
                local c = LocalPlayer.Character
                local h = c and c:FindFirstChildOfClass("Humanoid")
                if h then
                    currentCam.CameraSubject = h
                end
            end
        end)

        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
        NotifyInfo("FreeCam", "FreeCam dinonaktifkan.")
    end

    function FreeCam.Toggle()
        if isActive then FreeCam.Disable() else FreeCam.Enable() end
        return isActive
    end

    function FreeCam.IsActive()
        return isActive
    end

    function FreeCam.SetSpeed(speed)
        _G.FreeCamSpeed = math.clamp(speed, 1, 20)
    end

    function FreeCam.SetSensitivity(sens)
        _G.FreeCamSensitivity = math.clamp(sens, 1, 20)
    end
end
_G.FreeCam = FreeCam

local function getHRP()
    local char = LocalPlayer.Character
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart")
end

local function findPirateChestPart(chest)
    if not chest then return nil end
    if chest:IsA("BasePart") then
        return chest
    end
    if chest.PrimaryPart and chest.PrimaryPart:IsA("BasePart") then
        return chest.PrimaryPart
    end
    for _, descendant in ipairs(chest:GetDescendants()) do
        if descendant:IsA("BasePart") then
            return descendant
        end
    end
    return nil
end

local function findPirateChestInteraction(chest)
    if not chest then return nil, nil end
    local prompt, click = nil, nil
    for _, descendant in ipairs(chest:GetDescendants()) do
        if descendant:IsA("ProximityPrompt") and descendant.Enabled then
            prompt = descendant
            break
        end
        if not click and descendant:IsA("ClickDetector") then
            click = descendant
        end
    end
    return prompt, click
end

local function interactPirateChest(chest, savedCFrame)
    local hrp = getHRP()
    if not hrp or not chest then return false end

    local chestPart = findPirateChestPart(chest)
    if not chestPart then return false end

    local originalPos = savedCFrame or hrp.CFrame
    local targetPos = chestPart.Position + Vector3.new(0, 1.5, 2.5)
    local targetCFrame = CFrame.lookAt(targetPos, chestPart.Position)

    local teleported = TeleportTo(targetCFrame)
    if not teleported then
        pcall(function() hrp.CFrame = targetCFrame end)
    end
    task.wait(0.35)

    local claimRemote = Events.pirate_chest or GetServerRemote("RE/ClaimPirateChest") or GetServerRemote("ClaimPirateChest") or GetServerRemote("RF/ClaimPirateChest")
    if claimRemote then
        pcall(function()
            if claimRemote:IsA("RemoteEvent") then
                claimRemote:FireServer(chest)
                claimRemote:FireServer()
            elseif claimRemote:IsA("RemoteFunction") then
                claimRemote:InvokeServer(chest)
                claimRemote:InvokeServer()
            end
        end)
    end

    local prompt, click = findPirateChestInteraction(chest)
    if prompt then
        pcall(function()
            prompt.RequiresLineOfSight = false
            prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance or 10, 35)
        end)
        local hold = (prompt.HoldDuration and prompt.HoldDuration > 0) and prompt.HoldDuration or 0.7
        if typeof(fireproximityprompt) == "function" then
            pcall(function() fireproximityprompt(prompt, 0) end)
            pcall(function() fireproximityprompt(prompt, hold) end)
            pcall(function() fireproximityprompt(prompt) end)
        end
        pcall(function() prompt:InputHoldBegin() end)
        local startTime = tick()
        while tick() - startTime < (hold + 0.25) do
            if not prompt or not prompt.Parent or not prompt.Enabled then break end
            task.wait(0.1)
        end
        pcall(function() prompt:InputHoldEnd() end)
        if typeof(fireproximityprompt) == "function" and prompt and prompt.Parent and prompt.Enabled then
            pcall(function() fireproximityprompt(prompt) end)
        end
    elseif click then
        pcall(function()
            if typeof(fireclickdetector) == "function" then
                fireclickdetector(click)
            else
                click:MouseClick()
            end
        end)
    end

    task.wait(0.6)
    return true
end

local function isHoldingFishingRod(char)
    if not char then
        local lp = Players.LocalPlayer
        char = lp and lp.Character
    end
    if not char then return false end

    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then return false end

    local itemType = tool:GetAttribute("ItemType")
    if itemType == "Fishing Rods" or itemType == "FishingRod" then
        return true
    end

    local name = tool.Name:lower()
    if name:find("rod") then
        return true
    end

    local replion = GetPlayerDataReplion()
    if replion then
        local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
        if ok and inv and inv["Fishing Rods"] then
            for _, r in ipairs(inv["Fishing Rods"]) do
                local id = tonumber(r.Id)
                local rName = (r.Name or r.ItemName or ""):lower()
                if tool:GetAttribute("ItemId") == id or tool:GetAttribute("UUID") == r.UUID or (rName ~= "" and name:find(rName, 1, true)) then
                    return true
                end
            end
        end
    end

    if not tool:GetAttribute("Weight") and not name:find("fish") and not name:find("potion") and not name:find("totem") and not name:find("axe") and not name:find("pickaxe") and not name:find("crystal") and not name:find("relic") then
        return true
    end

    return false
end

local _lastEquipTime = 0
local _lastBoundRodUUID = nil

local function getPlayerEquippedRodData()
    local result = nil
    pcall(function()
        local replion = GetPlayerDataReplion()
        if not replion then return end
        local ok1, equipped = pcall(function() return replion:Get("EquippedItems") end)
        if not ok1 or not equipped then return end
        local ok2, inv = pcall(function() return replion:GetExpect("Inventory") end)
        if not ok2 or not inv or not inv["Fishing Rods"] then return end

        for _, uuid in pairs(equipped) do
            for _, rod in ipairs(inv["Fishing Rods"]) do
                if rod.UUID == uuid then
                    result = rod
                    return
                end
            end
        end
    end)
    return result
end

local function ensureRodEquipped(force)
    local lp = Players.LocalPlayer
    local char = lp and lp.Character
    if not char then return false end

    if not force and isHoldingFishingRod(char) then
        return true
    end

    local now = os.clock()
    if not force and (now - _lastEquipTime < 1.5) then
        return isHoldingFishingRod(char)
    end
    _lastEquipTime = now

    local RE_EquipItem = Events.equipItemRemote or Events.equip_item or GetServerRemote("RE/EquipItem") or (net and net:FindFirstChild("RE/EquipItem"))
    local RE_EquipTool = Events.equipToolRemote or Events.equip_tool_remote or Events.equip or (Config.UB and Config.UB.Remotes and Config.UB.Remotes.equip) or GetServerRemote("RE/EquipToolFromHotbar") or (net and net:FindFirstChild("RE/EquipToolFromHotbar"))

    local targetRod = getPlayerEquippedRodData()

    if not targetRod then
        pcall(function()
            local replion = GetPlayerDataReplion()
            if not replion then return end
            local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
            if ok and inv and inv["Fishing Rods"] and #inv["Fishing Rods"] > 0 then

                local priority = {257, 169, 126, 5, 7, 6, 80, 4, 78, 77, 85, 76, 79, 1}
                for _, id in ipairs(priority) do
                    for _, r in ipairs(inv["Fishing Rods"]) do
                        if tonumber(r.Id) == id then targetRod = r; break end
                    end
                    if targetRod then break end
                end
                if not targetRod then targetRod = inv["Fishing Rods"][1] end
            end
        end)
    end

    if targetRod and targetRod.UUID and RE_EquipItem then
        if _lastBoundRodUUID ~= targetRod.UUID or force then
            _lastBoundRodUUID = targetRod.UUID
            pcall(function()
                if RE_EquipItem:IsA("RemoteEvent") then
                    RE_EquipItem:FireServer(targetRod.UUID, "Fishing Rods")
                elseif RE_EquipItem:IsA("RemoteFunction") then
                    RE_EquipItem:InvokeServer(targetRod.UUID, "Fishing Rods")
                end
            end)
        end
    end

    if not isHoldingFishingRod(char) then
        if RE_EquipTool then
            pcall(function()
                if RE_EquipTool:IsA("RemoteEvent") then
                    RE_EquipTool:FireServer(1)
                elseif RE_EquipTool:IsA("RemoteFunction") then
                    RE_EquipTool:InvokeServer(1)
                end
            end)
        else
            local bp = lp:FindFirstChild("Backpack")
            if bp and char:FindFirstChild("Humanoid") then
                for _, t in ipairs(bp:GetChildren()) do
                    if t:IsA("Tool") then
                        local tName = t.Name:lower()
                        if t:GetAttribute("ItemType") == "Fishing Rods" or tName:find("rod") then
                            pcall(function() char.Humanoid:EquipTool(t) end)
                            break
                        end
                    end
                end
            end
        end
    end

    return isHoldingFishingRod(char)
end

local function equipRod()
    ensureRodEquipped(true)
end

local _fishingCharConn = nil
local function IsAnyFishingModeActive()
    return Config.AutoCatch
        or (Config.UB and Config.UB.Active)
        or (Config.InstantV2 and Config.InstantV2.Active)
        or (Config.YTTA and Config.YTTA.Active)
        or (_G.Kaitun and _G.Kaitun.Active)
end

local function EnsureFishingCharHook()
    if _fishingCharConn then return end
    pcall(function()
        _fishingCharConn = LocalPlayer.CharacterAdded:Connect(function()
            task.wait(0.5)
            if IsAnyFishingModeActive() then
                equipRod()
            end
        end)
    end)
end

local function CleanupFishingCharHookIfIdle()
    if not IsAnyFishingModeActive() and _fishingCharConn then
        pcall(function() _fishingCharConn:Disconnect() end)
        _fishingCharConn = nil
    end
end

local function safeFire(func)
    task.spawn(function()
        local ok, err = pcall(func)
        if not ok then warn("[QH] safeFire error: " .. tostring(err)) end
    end)
end

local function FireLocalEvent(remote, ...)
    if not remote then return end
    local args = {...}
    pcall(function()
        local signal = remote.OnClientEvent
        if not signal then return end
        local conns = {}
        pcall(function() conns = getconnections(signal) end)
        for _, connection in ipairs(conns) do
            if connection and connection.Function then
                task.spawn(function() pcall(function() connection.Function(unpack(args)) end) end)
            end
        end
    end)
end

local function deepCopyArr(t)
    local out = {}
    for i, v in ipairs(t) do
        if type(v) == "table" then local c = {}; for k, val in pairs(v) do c[k] = val end; out[i] = c
        else out[i] = v end
    end
    return out
end

local function SafeUpdateParagraph(paragraphObj, newText)
    if not paragraphObj then return false end
    local success = pcall(function()
        if paragraphObj.SetDesc and typeof(paragraphObj.SetDesc) == "function" then
            paragraphObj:SetDesc(newText)
        elseif paragraphObj.SetContent and typeof(paragraphObj.SetContent) == "function" then
            paragraphObj:SetContent(newText)
        elseif paragraphObj.SetText and typeof(paragraphObj.SetText) == "function" then
            paragraphObj:SetText(newText)
        elseif paragraphObj.Update and typeof(paragraphObj.Update) == "function" then
            paragraphObj:Update(newText)
        elseif paragraphObj.Content ~= nil then
            paragraphObj.Content = newText
        elseif paragraphObj.Desc ~= nil then
            paragraphObj.Desc = newText
        elseif paragraphObj.Text ~= nil then
            paragraphObj.Text = newText
        end
    end)
    return success
end

local function IsLocalPlayerCatch(arg1)
    if arg1 == nil then return true end
    if arg1 == LocalPlayer or arg1 == LocalPlayer.UserId or arg1 == LocalPlayer.Name or arg1 == LocalPlayer.DisplayName then return true end
    if type(arg1) == "string" then
        if arg1 == LocalPlayer.Name or arg1 == LocalPlayer.DisplayName or arg1 == tostring(LocalPlayer.UserId) then
            return true
        end
        local otherPlayer = Players:FindFirstChild(arg1)
        if otherPlayer and otherPlayer ~= LocalPlayer then
            return false
        end
        return true
    end
    if type(arg1) == "number" then
        if arg1 == LocalPlayer.UserId then return true end
        local otherPlayer = Players:GetPlayerByUserId(arg1)
        if otherPlayer and otherPlayer ~= LocalPlayer then
            return false
        end
        return true
    end
    return true
end

local _catchHookConns = {}
local _catchTrackingActive = false
local _yttaFishCaughtSignal = false

local function HookRemote(humanName, storageKey)
    _hookedRemotes = _hookedRemotes or {}
    if _hookedRemotes[humanName] and _hookedRemotes[humanName].Connected then return true end
    _hookedRemotes[humanName] = nil
    local remote = GetServerRemote(humanName)
    if remote then
        pcall(function()
            local conn = remote.OnClientEvent:Connect(function(...)
                _G.SavedData[storageKey] = {...}
                local args = {...}
                if storageKey == "FishCaught" then
                    lastValidFishCaught = deepCopyArr(args)
                    if IsLocalPlayerCatch(args[1]) then
                        _yttaFishCaughtSignal = true
                        isCaught = true
                        lastTimeFishCaught = os.clock()
                        saveCount = (saveCount or 0) + 1
                        _sessionCatchCount = (_sessionCatchCount or 0) + 1
                        table.insert(_lastCatchTimestamps, tick())
                        if #_lastCatchTimestamps > 60 then table.remove(_lastCatchTimestamps, 1) end
                    end
                elseif storageKey == "CaughtVisual" then
                    lastValidCaughtVisual = deepCopyArr(args)
                    if IsLocalPlayerCatch(args[1]) then
                        _yttaFishCaughtSignal = true
                    end
                elseif storageKey == "FishNotif" then
                    lastValidFishNotif = deepCopyArr(args)
                    _lastRealFishNotifTime = tick()
                    isCaught = true
                    lastTimeFishCaught = os.clock()
                    table.insert(_fishNotifHistory, deepCopyArr(args))
                    if #_fishNotifHistory > (_maxFishHistory or 15) then table.remove(_fishNotifHistory, 1) end
                end
            end)
            _hookedRemotes[humanName] = conn
            table.insert(_catchHookConns, conn)
        end)
        return _hookedRemotes[humanName] ~= nil
    end
    return false
end

local function EnsureCatchTrackingHooks()
    _hookedRemotes = _hookedRemotes or {}
    local existingConn = _hookedRemotes["RE/FishCaught"]
    if _catchTrackingActive and existingConn and existingConn.Connected then return end
    pcall(function()
        if PlayerData then
            local invData
            pcall(function() invData = PlayerData:GetExpect("Inventory") end)
            if invData and invData.Items then
                for _, item in ipairs(invData.Items) do
                    local key = tostring(item.UUID or item.Id or "")
                    _prevInventoryUUIDs[key] = true
                end
            end
        end
    end)
    local fishHooked = false
    pcall(function()
        fishHooked = HookRemote("RE/FishCaught", "FishCaught")
        HookRemote("RE/CaughtFishVisual", "CaughtVisual")
    end)
    _catchTrackingActive = fishHooked
end

local function CleanupCatchTrackingHooksIfIdle()
    if IsAnyFishingModeActive() or Config.AutoSellState then return end
    _catchTrackingActive = false
    for _, conn in ipairs(_catchHookConns) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(_catchHookConns)
    if _hookedRemotes then
        table.clear(_hookedRemotes)
    end
end

local function CalculateCPM()
    local now = tick()
    local recentCatches = 0
    for _, timestamp in ipairs(_lastCatchTimestamps) do
        if now - timestamp < 60 then recentCatches = recentCatches + 1 end
    end
    return recentCatches
end

local InstantBobberState = {
    instantOverrideActive = false, instantOverrideSetupDone = false,
    activeBaitsByUserId = nil, cosmeticFolder = nil,
    baitCastConn = nil, baitDestroyedConn = nil, renderConn = nil,
}

local function patchInstantBaitOverrideToCastPosition(enabled)
    if not enabled then
        InstantBobberState.instantOverrideActive = false
        InstantBobberState.instantOverrideSetupDone = false
        if InstantBobberState.baitCastConn then pcall(function() InstantBobberState.baitCastConn:Disconnect() end); InstantBobberState.baitCastConn = nil end
        if InstantBobberState.baitDestroyedConn then pcall(function() InstantBobberState.baitDestroyedConn:Disconnect() end); InstantBobberState.baitDestroyedConn = nil end
        if InstantBobberState.renderConn then pcall(function() InstantBobberState.renderConn:Disconnect() end); InstantBobberState.renderConn = nil end
        if InstantBobberState.activeBaitsByUserId then table.clear(InstantBobberState.activeBaitsByUserId) end
        return
    end
    InstantBobberState.instantOverrideActive = true
    InstantBobberState.activeBaitsByUserId = InstantBobberState.activeBaitsByUserId or {}
    table.clear(InstantBobberState.activeBaitsByUserId)
    if InstantBobberState.instantOverrideSetupDone then return end
    InstantBobberState.instantOverrideSetupDone = true
    local okCosmetic, cosmeticFolder = pcall(function() return workspace:WaitForChild("CosmeticFolder", 5) end)
    if not okCosmetic or not cosmeticFolder then InstantBobberState.instantOverrideSetupDone = false; InstantBobberState.instantOverrideActive = false; return end
    InstantBobberState.cosmeticFolder = cosmeticFolder
    local baitCastVisual = GetServerRemote("RE/BaitCastVisual") or GetServerRemote("BaitCastVisual")
    local baitDestroyed = GetServerRemote("RE/BaitDestroyed") or GetServerRemote("BaitDestroyed")
    if not baitCastVisual or not baitCastVisual:IsA("RemoteEvent") then InstantBobberState.instantOverrideSetupDone = false; InstantBobberState.instantOverrideActive = false; return end
    if not baitDestroyed or not baitDestroyed:IsA("RemoteEvent") then InstantBobberState.instantOverrideSetupDone = false; InstantBobberState.instantOverrideActive = false; return end
    local function safeConnect(signal, callback)
        if not signal then return nil end
        local ok, conn = pcall(function() return signal:Connect(callback) end)
        if not ok then return nil end
        return conn
    end
    InstantBobberState.baitCastConn = safeConnect(baitCastVisual.OnClientEvent, function(player, data)
        if not InstantBobberState.instantOverrideActive then return end
        if not player or not player.UserId then return end
        if not data or not data.CastPosition or typeof(data.CastPosition) ~= "Vector3" then return end
        InstantBobberState.activeBaitsByUserId[player.UserId] = {pivot = CFrame.new(data.CastPosition), expiresAt = tick() + 0.8}
    end)
    InstantBobberState.baitDestroyedConn = safeConnect(baitDestroyed.OnClientEvent, function(player)
        if not InstantBobberState.instantOverrideActive then return end
        if not player or not player.UserId then return end
        InstantBobberState.activeBaitsByUserId[player.UserId] = nil
    end)
    InstantBobberState.renderConn = RunService.RenderStepped:Connect(function()
        if not InstantBobberState.instantOverrideActive then return end
        local now = tick()
        local cf = InstantBobberState.cosmeticFolder
        if not cf then return end
        for userId, entry in pairs(InstantBobberState.activeBaitsByUserId) do
            if now > entry.expiresAt then InstantBobberState.activeBaitsByUserId[userId] = nil
            else
                local model = cf:FindFirstChild(tostring(userId))
                if model and model.PivotTo then
                    model:PivotTo(entry.pivot)
                    if model:IsA("Model") and model.PrimaryPart then model.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, -75, 0)
                    elseif model:IsA("BasePart") then model.AssemblyLinearVelocity = Vector3.new(0, -75, 0) end
                end
            end
        end
    end)
end

local SkinAnimation = (function()
    local SkinDatabase = {
        ["Eclipse"]="rbxassetid://107940819382815", ["HolyTrident"]="rbxassetid://128167068291703",
        ["SoulScythe"]="rbxassetid://82259219343456", ["OceanicHarpoon"]="rbxassetid://76325124055693",
        ["BinaryEdge"]="rbxassetid://109653945741202", ["Vanquisher"]="rbxassetid://93884986836266",
        ["KrampusScythe"]="rbxassetid://134934781977605", ["BanHammer"]="rbxassetid://96285280763544",
        ["CorruptionEdge"]="rbxassetid://126613975718573", ["PrincessParasol"]="rbxassetid://99143072029495"
    }
    local CurrentSkin, AnimationPool, IsEnabled = nil, {}, false
    local Animator = nil
    local animPlayedConn = nil
    local charAddedConn = nil

    local function IsFishCaughtAnimation(track)
        local name = string.lower(track.Name or "")
        return name:find("fishcaught") or name:find("caught")
    end

    local function InstantReplace(originalTrack)
        local nextTrack = AnimationPool[math.random(1, #AnimationPool)]
        if nextTrack then pcall(function() originalTrack:Stop(0); nextTrack:Play(0, 1, 1) end) end
    end

    local function AttachToCharacter(char)
        if animPlayedConn then pcall(function() animPlayedConn:Disconnect() end); animPlayedConn = nil end
        if not char then return false end
        local humanoid = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
        if not humanoid then return false end
        Animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)
        pcall(function()
            animPlayedConn = humanoid.AnimationPlayed:Connect(function(track)
                local animName = string.lower(track.Name or "")
                if animName:find("fishcaught") or animName:find("caught") or animName:find("reel") then
                    if IsEnabled and IsFishCaughtAnimation(track) then InstantReplace(track) end
                end
            end)
        end)
        return true
    end

    local function LoadAnimationPool(skinId)
        local animId = SkinDatabase[skinId]
        if not animId or not Animator then return false end
        for _, track in ipairs(AnimationPool) do pcall(function() track:Destroy() end) end
        AnimationPool = {}
        local anim = Instance.new("Animation"); anim.AnimationId = animId
        for i = 1, 4 do
            local track = Animator:LoadAnimation(anim)
            if track then track.Priority = Enum.AnimationPriority.Action4; track.Name = "SKIN_POOL_" .. i; table.insert(AnimationPool, track) end
        end
        return #AnimationPool > 0
    end

    local API = {}
    function API.SwitchSkin(id)
        CurrentSkin = id
        return IsEnabled and LoadAnimationPool(id) or true
    end

    function API.Enable()
        if not CurrentSkin then return false end
        local player = Players.LocalPlayer
        local char = player.Character or player.CharacterAdded:Wait()
        if not AttachToCharacter(char) then return false end
        if not charAddedConn then
            charAddedConn = player.CharacterAdded:Connect(function(newChar)
                if IsEnabled then
                    AttachToCharacter(newChar)
                    LoadAnimationPool(CurrentSkin)
                end
            end)
        end
        IsEnabled = LoadAnimationPool(CurrentSkin)
        return IsEnabled
    end

    function API.Disable()
        IsEnabled = false
        if animPlayedConn then pcall(function() animPlayedConn:Disconnect() end); animPlayedConn = nil end
        if charAddedConn then pcall(function() charAddedConn:Disconnect() end); charAddedConn = nil end
        for _, track in ipairs(AnimationPool) do pcall(function() track:Destroy() end) end
        table.clear(AnimationPool)
        Animator = nil
        return true
    end

    return API
end)()

local LOCATIONS = {
    ["Elemental Volcano"]=CFrame.new(-729.789978, 107.056473, 5347.83008, -0.639170587, 9.75507248e-08, 0.769065022, 8.95694043e-08, 1, -5.24020685e-08, -0.769065022, 3.53908334e-08, -0.639170587),
    ["Elemental Storm"]=CFrame.new(-936.080017, 54.3766861, 5238.54004, -0.82114917, 7.46646656e-09, -0.57071358, 4.19588417e-08, 1, -4.7288168e-08, 0.57071358, -6.27771186e-08, -0.82114917),
    ["Elemental Blizzard"]=CFrame.new(-981.890015, 45.8336372, 5302.85986, -0.855183363, 5.27788089e-08, 0.518325567, 3.18231095e-08, 1, -4.93207679e-08, -0.518325567, -2.5683569e-08, -0.855183363),
    ["Fisherman"]=CFrame.new(-64.5500031, 3.26205373, 2851.48999, 0.0899373069, -2.41764408e-09, 0.995947421, -4.68269228e-08, 1, 6.65610589e-09, -0.995947421, -4.72357868e-08, 0.0899373069),
    ["Sisyphus Statue"]=CFrame.new(-3751.08008, -135.073944, -1006.51001, -0.893841445, -2.6164253e-09, -0.448383212, -3.06272674e-09, 1, 2.70230366e-10, 0.448383212, 1.61481828e-09, -0.893841445),
    ["Coral Reefs"]=Vector3.new(-3299.224853515625,123.38948059082031,2223.6123046875),
    ["Esoteric Depths"]=Vector3.new(3271.66064453125,-1301.5306396484375,1381.4456787109375),
    ["Crater Island 1"]=Vector3.new(1060.8260498046875,2.5815768241882324,5131.58740234375),
    ["Crater Island 2"]=Vector3.new(1040.036,55.714,5131.443),
    ["Lost Isle"]=Vector3.new(-3618.157,240.837,-1317.458),
    ["Weather Machine"]=Vector3.new(-1488.512,83.173,1876.303),
    ["Tropical Grove"]=Vector3.new(-2152.160888671875,53.48600769042969,3619.32861328125),
    ["Treasure Room"]=Vector3.new(-3648.86328125,-268.6123352050781,-1662.415283203125),
    ["Kohana 1"]=CFrame.new(-603.369995, 3.09488416, 557.099976, 0.267742842, -7.86244527e-08, 0.963490427, -2.35978455e-08, 1, 8.8161336e-08, -0.963490427, -4.63408654e-08, 0.267742842),
    ["Kohana 2"]=CFrame.new(-835.256653, 18.6894932, 401.163788, -0.879029095, 4.39071286e-08, 0.476768106, 5.09194464e-08, 1, 1.78817849e-09, -0.476768106, 2.58486281e-08, -0.879029095),
    ["Kohana Volcano"]=Vector3.new(-424.0745544433594,7.2453107833862305,124.14938354492188),
    ["Underground Cellar"]=Vector3.new(2139.544677734375,-91.19776916503906,-766.829833984375),
    ["Ancient Jungle"]=Vector3.new(1484.5361328125,11.14309024810791,-300.48779296875),
    ["Sacred Temple"]=Vector3.new(1421.6331787109375,4.8749680519104,-659.717041015625),
    ["Ancient Ruins"]=Vector3.new(6096.15966796875,-585.9248046875,4664.01611328125),
    ["Pirate Cove"]=Vector3.new(3399.018798828125,4.191970348358154,3475.293701171875),
    ["Pirate Treasure Room"]=Vector3.new(3324.074,-306.476,3087.999),
    ["Crystal Depth"]=Vector3.new(5504.767578125,-904.9680786132812,15290.484375),
    ["Lava Basin"]=Vector3.new(950.876,85.282,-10199.427),
    ["Planetary Observatory"]=Vector3.new(460.5227966308594,24.145477294921875,2204.85546875),
    ["Underwater City"]=Vector3.new(-3100.5361328125,-644.4927978515625,-10585.369140625),
    ["sewer"]=Vector3.new(-1387.8677978515625,-1041.593994140625,-10436.0390625),
    ["Copper Canyon"]=CFrame.new(-4147.4873046875, 6.7726263999938965, 614.3461303710938, 0.3586901128292084, 0.030515363439917564, 0.9329577684402466, -1.9739960777087617e-09, 0.9994655251502991, -0.032690711319446564, -0.9334567189216614, 0.011725833639502525, 0.3584984242916107),
    ["Copper Canyon Cave"]=CFrame.new(-4074.307, -546.936, 525.506, -0.156717, 0, -0.987644, 0, 1, 0, 0.987644, 0, -0.156717),
    ["Enchanting Altar"]=CFrame.new(3244.42138671875, -1301.1806640625, 1395.0330810546875, -0.4685245156288147, -3.482493937667641e-08, 0.8834505081176758, -5.064358532536062e-08, 1, 1.2561176987446743e-08, -0.8834505081176758, -3.885588384378025e-08, -0.4685245156288147),
    ["Stingray Shores"]=CFrame.new(-2139.04541015625, 16.6846866607666, -908.5401000976562, -0.992554247379303, 5.33271737879204e-09, -0.12180322408676147, -7.216977238044819e-09, 1, 1.0259136473678154e-07, 0.12180322408676147, 1.0270655081967561e-07, -0.992554247379303),
    ["Mariana Trench"]=CFrame.new(-9273.7177734375, -245.5157470703125, -2.428925037384033, 0.9994439482688904, 1.0629108704307555e-09, 0.03334302082657814, -1.8924104505657624e-09, 1, 2.4846197987926644e-08, -0.03334302082657814, -2.4895481232078964e-08, 0.9994439482688904),
    ["Deeper Mariana Trench"]=CFrame.new(-9124.98046875, -269.54022216796875, 813.3509521484375, 0.9547055959701538, -1.5112282980567215e-08, -0.29755207896232605, 2.008871291536707e-08, 1, 1.3666594966821322e-08, 0.29755207896232605, -1.9025012676365805e-08, 0.9547055959701538),
    ["Black Market"]=CFrame.new(-9029.9609375, -269.54022216796875, 786.406494140625, 0.46099039912223816, 1.19627179273607e-08, -0.8874050974845886, -1.4245764567988317e-08, 1, 6.080151049303595e-09, 0.8874050974845886, 9.838872827572231e-09, 0.46099039912223816),
    ["Starfall Garden"]=CFrame.new(-22193.46875, -251.7716064453125, -7988.5947265625, -0.9948872923851013, -3.658737668388312e-08, 0.10099118947982788, -3.739847542760799e-08, 1, -6.138063390892512e-09, -0.10099118947982788, -9.883597940074651e-09, -0.9948872923851013),
    ["Gloomcap Grotto"]=CFrame.new(5921.02832, -864.522766, 12339.3037, -0.981406987, 7.42360342e-08, 0.19193837, 6.78514027e-08, 1, -3.98367028e-08, -0.19193837, -2.60727315e-08, -0.981406987),
    ["Elemental Island (Storm Area)"]=CFrame.new(-853.494629, 93.8661575, 5541.74609, 0.68788904, -3.32617915e-08, 0.725815892, 2.66287898e-08, 1, 2.05894359e-08, -0.725815892, 5.1643525e-09, 0.68788904),
    ["Elemental Island (Volcano Area)"]=CFrame.new(-619.441223, 107.02948, 5522.54736, -0.351876795, 4.22376578e-09, 0.936046302, 3.75576299e-08, 1, 9.60624735e-09, -0.936046302, 3.85358945e-08, -0.351876795),
    ["Elemental Island (Blizzard Area)"]=CFrame.new(-1082.68604, 124.093239, 5538.86182, -0.394805819, 5.95509704e-08, -0.918764591, -6.92057398e-08, 1, 9.45550127e-08, 0.918764591, 1.00914647e-07, -0.394805819),
    ["Hydra Throne - Lava Area"]=CFrame.new(-1275.4125, -855.4992, 5544.4956, -0.958041, 0.000000, 0.286631, 0.000000, 1.000000, -0.000000, -0.286631, -0.000000, -0.958041),
    ["Hydra Throne - Ice Area"]=CFrame.new(-1238.0322, -855.2133, 5585.0435, -0.181977, -0.000000, 0.983303, -0.000000, 1.000000, 0.000000, -0.983303, -0.000000, -0.181977),
    ["Hydra Throne - Storm Area"]=CFrame.new(-1318.4458, -855.8404, 5642.5874, 0.873372, 0.000000, -0.487054, -0.000000, 1.000000, 0.000000, 0.487054, 0.000000, 0.873372),
    ["Highwind Lighthouse"]=CFrame.new(-1028.5485, 85.9526, 3997.8562, 0.283421, -0.000000, 0.958996, 0.000000, 1.000000, 0.000000, -0.958996, -0.000000, 0.283421),
    ["Highwind Isles"]=CFrame.new(774.3691, 1887.6031, -5801.5801, 0.469253, -0.000000, -0.883064, 0.000000, 1.000000, -0.000000, 0.883064, -0.000000, 0.469253),
    ["Air Ship Dock"]=CFrame.new(794.0125, 1887.6383, -5839.6484, 0.469639, -0.000000, -0.882859, 0.000000, 1.000000, -0.000000, 0.882859, -0.000000, 0.469639),
    ["Air Ship"]=CFrame.new(-5767.9912, 2203.9575, 10209.7578, -0.015632, 0.000000, 0.999878, 0.000000, 1.000000, -0.000000, -0.999878, 0.000000, -0.015632),
    ["Cloudstone Depths"]=CFrame.new(1195.67, 662.4, -5995.68),
    ["Esoteric Grove"]=CFrame.new(2481.4988, -1143.1490, 1420.2092, 0.999849, -0.000000, 0.017351, 0.000000, 1.000000, 0.000000, -0.017351, -0.000000, 0.999849),
    ["The Singularity"]=CFrame.new(5363.8623, -1066.2504, 3.3601, -0.320841, 0.000000, -0.947133, 0.000000, 1.000000, 0.000000, 0.947133, -0.000000, -0.320841),
    ["Christmas Island"]=CFrame.new(1179.3925, 17.9768, 3047.1116, 0.707157, 0.000000, -0.707056, -0.000000, 1.000000, 0.000000, 0.707056, 0.000000, 0.707157),
}

local function NormalizeTargetCFrame(targetCFrame)
    if typeof(targetCFrame) == "CFrame" then
        return targetCFrame
    end

    if typeof(targetCFrame) == "Vector3" then
        return CFrame.new(targetCFrame)
    end

    local ok, result = pcall(function()
        return CFrame.new(targetCFrame)
    end)

    if ok and typeof(result) == "CFrame" then
        return result
    end

    return nil
end

local function SafeSetCharacterCFrame(char, hrp, targetCF)
    if hrp then
        local ok = pcall(function()
            hrp.CFrame = targetCF
        end)
        if ok then
            return true
        end
    end

    if char and char.PivotTo then
        local ok = pcall(function()
            char:PivotTo(targetCF)
        end)
        if ok then
            return true
        end
    end

    return false
end

local function RestoreCharacterCollision(char)
    if not char then
        char = LocalPlayer.Character
    end
    if not char then return end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local isR15 = humanoid and (humanoid.RigType == Enum.HumanoidRigType.R15 or char:FindFirstChild("UpperTorso") ~= nil)

    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            pcall(function()
                if part.Name == "HumanoidRootPart" then
                    part.CanCollide = false
                elseif part.Parent and part.Parent:IsA("Accessory") then
                    part.CanCollide = false
                elseif isR15 then
                    if part.Name == "UpperTorso" or part.Name == "LowerTorso" or part.Name == "Head" then
                        part.CanCollide = true
                    else
                        part.CanCollide = false
                    end
                else
                    if part.Name == "Torso" or part.Name == "Head" then
                        part.CanCollide = true
                    else
                        part.CanCollide = false
                    end
                end
            end)
        end
    end

    if humanoid then
        pcall(function()
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Running, true)
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        end)
    end
end

local function TeleportTo(targetCFrame, speed, options)
    local char = LocalPlayer.Character
    if not char then return false end
    local hrp = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    if not hrp then return false end
    local targetCF = NormalizeTargetCFrame(targetCFrame)
    if not targetCF then return false end

    pcall(function()
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end)

    local ok = pcall(function()
        hrp.CFrame = targetCF
        char:PivotTo(targetCF)
    end)

    pcall(function()
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end)

    return ok
end

local function SmoothFlyTo(targetCFrame, duration, easingStyle)
    return TeleportTo(targetCFrame)
end

local function FlyTo(targetCFrame, speed, options)
    return TeleportTo(targetCFrame)
end

local function FlySlowlyTo(targetCFrame, speed, options)
    return TeleportTo(targetCFrame)
end

local function teleportTo(locationName)
    local pos = LOCATIONS[locationName]
    local hrp = getHRP()
    if not hrp or not pos then return end

    local targetCFrame
    if typeof(pos) == "CFrame" then
        targetCFrame = pos
    else
        targetCFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
    end

    local success = TeleportTo(targetCFrame)
    if success then
        task.wait(0.2)
        NotifySuccess("Teleport", "Teleported to " .. locationName .. "!")
    else
        NotifyError("Teleport", "Failed to teleport to " .. locationName)
    end
end

local function UB_init()
    Config.UB.Remotes.ChargeFishingRod = GetServerRemote("RF/ChargeFishingRod") or (net and net:FindFirstChild("RF/ChargeFishingRod"))
    Config.UB.Remotes.RequestMinigame = GetServerRemote("RF/RequestFishingMinigameStarted") or (net and net:FindFirstChild("RF/RequestFishingMinigameStarted"))
    Config.UB.Remotes.CancelFishingInputs = GetServerRemote("RF/CancelFishingInputs") or (net and net:FindFirstChild("RF/CancelFishingInputs"))
    Config.UB.Remotes.UpdateAutoFishing = GetServerRemote("RF/UpdateAutoFishingState") or (net and net:FindFirstChild("RF/UpdateAutoFishingState"))
    Config.UB.Remotes.FishingCompleted = GetServerRemote("RF/CatchFishCompleted") or (net and net:FindFirstChild("RF/CatchFishCompleted"))
    Config.UB.Remotes.FishingCompletedRE = GetServerRemote("RE/CatchFishCompleted") or (net and net:FindFirstChild("RE/CatchFishCompleted"))
    Config.UB.Remotes.equip = GetServerRemote("RE/EquipToolFromHotbar") or GetServerRemote("RF/EquipToolFromHotbar") or (net and net:FindFirstChild("RE/EquipToolFromHotbar"))
    return true
end

local NOTIF_DELAY_DURATION        = 8
local NOTIF_DELAY_DURATION_YTTA   = 18
local NOTIF_DELAY_DURATION_INSTV2 = 8
local _currentNotifDelayDuration  = 8
local _notifDelayActive = false
local _notifHooksApplied = false

local function setupNotifDelayHooks()
    if _notifHooksApplied then return end
    _notifHooksApplied = true
    pcall(function()
        local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
        if not ctrlFolder then return end
        local TextNotifCtrl = require(ctrlFolder:WaitForChild("TextNotificationController", 5))
        if TextNotifCtrl and TextNotifCtrl.DeliverNotification then
            local oldDeliver = TextNotifCtrl.DeliverNotification
            TextNotifCtrl.DeliverNotification = function(self, data, ...)
                if _G.QH_EnableFishNotif == false and data and type(data) == "table" and (data.Type == "Item" or data.Type == "Fish") then
                    return
                end
                if _notifDelayActive and data and type(data) == "table" then
                    data.Duration = _currentNotifDelayDuration
                    data.CustomDuration = _currentNotifDelayDuration
                end
                return oldDeliver(self, data, ...)
            end
        end
    end)
end

local function enableNotifDelay() if not _notifHooksApplied then setupNotifDelayHooks() end; _notifDelayActive = true end
local function disableNotifDelay() _notifDelayActive = false end

_G._QHBetaBlockNotif = false
local function enableBlockNotif() _G._QHBetaBlockNotif = false end
local function disableBlockNotif() _G._QHBetaBlockNotif = false end

local function updateReplionInventory(notifData)
    pcall(function()
        if PlayerData and notifData and #notifData > 0 then
            local data = PlayerData:GetValue()
            if data and data.Inventory then
                if not data.Inventory[notifData[1]] then
                    data.Inventory[notifData[1]] = 0
                end
                data.Inventory[notifData[1]] = data.Inventory[notifData[1]] + 1
            end
        end
    end)
end

local function triggerRainbowGoldenUpdate(notifData)
    if not notifData or #notifData == 0 then return end

    local isRainbow = false
    local isGolden = false
    local fishName = ""

    for idx = 1, math.min(5, #notifData) do
        local val = tostring(notifData[idx]):lower()
        if val:find("palette") then isRainbow = true end
        if val:find("golden") or val:find("gold") then isGolden = true end

        if idx <= 3 then fishName = val end
    end

    local replionSetEvent = nil
    pcall(function()
        local replionFolder = ReplicatedStorage:FindFirstChild("Packages")
        if replionFolder then
            local idx = replionFolder:FindFirstChild("_Index")
            if idx then
                for _, child in ipairs(idx:GetChildren()) do
                    if child.Name:find("ytrev_replion") then
                        local replionMod = child:FindFirstChild("replion")
                        if replionMod then
                            local remotes = replionMod:FindFirstChild("Remotes")
                            if remotes then
                                replionSetEvent = remotes:FindFirstChild("Set")
                                break
                            end
                        end
                    end
                end
            end
        end
    end)

    if isRainbow and replionSetEvent and LocalPlayer then
        pcall(function()
            FireLocalEvent(replionSetEvent, LocalPlayer, {"Modifiers", "Rainbow"})
        end)
    end

    if isGolden and replionSetEvent and LocalPlayer then
        pcall(function()
            FireLocalEvent(replionSetEvent, LocalPlayer, {"Modifiers", "Golden"})
        end)
    end

    if replionSetEvent and LocalPlayer then
        pcall(function()
            FireLocalEvent(replionSetEvent, LocalPlayer, {"InventoryNotifications", "Fish"})
        end)
    end
end

local function PlayCatchMotion()
    pcall(function()
        local char = LocalPlayer and LocalPlayer.Character
        if not char then return end
        local animCtrl = AnimationController
        if not animCtrl then
            local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
            if ctrlFolder and ctrlFolder:FindFirstChild("AnimationController") then
                animCtrl = require(ctrlFolder.AnimationController)
            end
        end
        if animCtrl and animCtrl.PlayAnimation then
            local track = animCtrl:PlayAnimation("FishCaught")
            if (Config.YTTA and Config.YTTA.Active) or Config.amblatant then
                if track and track.AdjustSpeed then
                    pcall(function() track:AdjustSpeed(1) end)
                end
            end
        else
            local hum = char:FindFirstChildOfClass("Humanoid")
            local animator = hum and (hum:FindFirstChildOfClass("Animator") or hum:FindFirstChild("Animator"))
            if animator then
                for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
                    local name = string.lower(track.Name or "")
                    if name:find("fishcaught") or name:find("caught") then
                        track:Play()
                        return
                    end
                end
            end
        end
    end)
end

local function PlayCatchSound()
    pcall(function()
        local played = false
        local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
        if ctrlFolder then
            local soundCtrlMod = ctrlFolder:FindFirstChild("SoundController") or ctrlFolder:FindFirstChild("AudioController")
            if soundCtrlMod then
                local sc = require(soundCtrlMod)
                if sc then
                    if sc.PlaySound then
                        pcall(function() sc:PlaySound("FishCaught") end)
                        pcall(function() sc:PlaySound("Caught") end)
                        pcall(function() sc:PlaySound("Catch") end)
                        played = true
                    elseif sc.Play then
                        pcall(function() sc:Play("FishCaught") end)
                        played = true
                    end
                end
            end
        end
        if not played then
            local soundNames = {"FishCaught", "Caught", "Catch", "Success", "Obtain", "Splash"}
            for _, name in ipairs(soundNames) do
                local snd = game:GetService("SoundService"):FindFirstChild(name, true) or ReplicatedStorage:FindFirstChild(name, true)
                if snd and snd:IsA("Sound") then
                    local clone = snd:Clone()
                    clone.Parent = game:GetService("SoundService")
                    clone.Volume = math.clamp(snd.Volume, 0.5, 1)
                    clone:Play()
                    game:GetService("Debris"):AddItem(clone, clone.TimeLength + 0.5)
                    played = true
                    break
                end
            end
        end
        if not played then
            local s = Instance.new("Sound")
            s.SoundId = "rbxassetid://9069609200"
            s.Volume = 0.8
            s.Parent = game:GetService("SoundService")
            s:Play()
            game:GetService("Debris"):AddItem(s, 2)
        end
    end)
end

local function replayAmblatantNotif()
    if _G.QH_EnableFishNotif == false then return end
    local isYTTA = (Config.amblatant == true)
    if not isYTTA then return end

    task.spawn(function()
        if _G.QH_EnableFishNotif == false then return end
        if not isYTTA then return end

        local xr_visual = GetServerRemote("RE/CaughtFishVisual")

        if #lastValidFishCaught == 0 and #(_G.SavedData.FishCaught or {}) > 0 then
            lastValidFishCaught = deepCopyArr(_G.SavedData.FishCaught)
        end
        if #lastValidCaughtVisual == 0 and #(_G.SavedData.CaughtVisual or {}) > 0 then
            lastValidCaughtVisual = deepCopyArr(_G.SavedData.CaughtVisual)
        end
        if #lastValidFishNotif == 0 and #(_G.SavedData.FishNotif or {}) > 0 then
            lastValidFishNotif = deepCopyArr(_G.SavedData.FishNotif)
        end

        local notifData = #lastValidFishNotif > 0 and lastValidFishNotif or nil
        if not notifData and #lastValidFishCaught > 0 then
            notifData = ExtractFishNotifArgs(lastValidFishCaught)
        end

        if notifData then
            pcall(function() triggerRainbowGoldenUpdate(notifData) end)

            local repeatCount = math.clamp(tonumber(Config.YTTA.NotifCount) or 3, 1, 100)
            local repeatDelay = math.clamp(tonumber(Config.YTTA.NotifDelay) or 0.1, 0, 10)
            local notifDur = _currentNotifDelayDuration or 3.5

            for i = 1, repeatCount do
                if not isYTTA then break end
                local nd = notifData
                if #_fishNotifHistory > 0 then
                    nd = _fishNotifHistory[((i - 1) % #_fishNotifHistory) + 1]
                end

                PlayCatchMotion()
                PlayCatchSound()

                if xr_visual and #lastValidCaughtVisual > 0 then
                    pcall(function() FireLocalEvent(xr_visual, unpack(lastValidCaughtVisual)) end)
                end

                pcall(function()
                    if TextNotificationController and TextNotificationController.DeliverNotification then
                        local id = nd[1]
                        local meta = type(nd[2]) == "table" and nd[2] or {}
                        TextNotificationController:DeliverNotification({
                            Type = "Item",
                            ItemType = "Fish",
                            ItemId = id,
                            Metadata = meta,
                            Duration = notifDur,
                            CustomDuration = notifDur
                        })
                    end
                end)

                updateReplionInventory(nd)
                if i < repeatCount and repeatDelay > 0 then
                    task.wait(repeatDelay)
                end
            end
        end
    end)
end

local function CompleteFishing(quality)
    local q = quality or Config.CatchQuality or "Perfect"
    if Config.UB.Remotes.FishingCompletedRE and Config.UB.Remotes.FishingCompletedRE.Parent then
        pcall(function() Config.UB.Remotes.FishingCompletedRE:FireServer(q) end)
    elseif Config.UB.Remotes.FishingCompleted and Config.UB.Remotes.FishingCompleted.Parent then
        pcall(function() Config.UB.Remotes.FishingCompleted:InvokeServer(q) end)
    end
end

local function legit_fishing_loop()
    local charge = (Config.UB and Config.UB.Remotes and Config.UB.Remotes.ChargeFishingRod) or GetServerRemote("RF/ChargeFishingRod")
    local reqMinigame = (Config.UB and Config.UB.Remotes and Config.UB.Remotes.RequestMinigame) or GetServerRemote("RF/RequestFishingMinigameStarted")
    local completedRE = (Config.UB and Config.UB.Remotes and Config.UB.Remotes.FishingCompletedRE) or GetServerRemote("RE/CatchFishCompleted")
    local completedRF = (Config.UB and Config.UB.Remotes and Config.UB.Remotes.FishingCompleted) or GetServerRemote("RF/CatchFishCompleted")

    while Config.AutoCatch do
        local ok, err = pcall(function()
            local currentTime = tick()

            if charge and charge.Parent then
                pcall(function() charge:InvokeServer({[1] = currentTime}) end)
            end

            local qualityParam = 1
            if reqMinigame and reqMinigame.Parent then
                pcall(function() reqMinigame:InvokeServer(1, qualityParam, currentTime) end)
            end

            local pullDelay = math.clamp(tonumber(Config.CatchDelay) or 0.7, 0.01, 10)
            task.wait(pullDelay)

            if not Config.AutoCatch then return end

            local q = Config.CatchQuality or "Perfect"
            if completedRE and completedRE.Parent then
                pcall(completedRE.FireServer, completedRE, q)
            elseif completedRF and completedRF.Parent then
                pcall(completedRF.InvokeServer, completedRF, q)
            end

            task.wait(0.35)
        end)
        if not ok then task.wait(0.1) end
    end
end

local function CleanupFishingSystemsIfIdle()
    if not IsAnyFishingModeActive() then
        DisconnectFishCaughtNotifHook()
    end
    CleanupFishingCharHookIfIdle()
    CleanupCatchTrackingHooksIfIdle()
end

local function onToggleLegitFishing(val)
    if val then
        if Config.AutoCatch then return end
        if Config.UB.Active then onToggleUB(false) end
        if Config.amblatant then onToggleYTTA(false) end
        if Config.InstantV2 and Config.InstantV2.Active then stopInstantV2() end

        Config.AutoCatch = true
        Config.autoFishing = true
        EnsureCatchTrackingHooks()
        EnsureFishingCharHook()
        EnsureFishCaughtNotifHook()

        ensureRodEquipped(false)
        task.wait(0.1)

        pcall(function()
            local r = Events.UpdateAutoFishing or Events.update_auto_fishing or (Config.UB and Config.UB.Remotes and Config.UB.Remotes.UpdateAutoFishing) or GetServerRemote("RF/UpdateAutoFishingState")
            if r then
                if r:IsA("RemoteFunction") then
                    pcall(r.InvokeServer, r, false)
                elseif r:IsA("RemoteEvent") then
                    r:FireServer({ Active = false })
                end
            end
        end)

        pcall(function()
            local m = GetServerRemote("RF/MarkAutoFishingUsed") or GetServerRemote("RE/MarkAutoFishingUsed")
            if m then
                if m:IsA("RemoteFunction") then
                    task.spawn(function() pcall(m.InvokeServer, m) end)
                elseif m:IsA("RemoteEvent") then
                    m:FireServer()
                end
            end
        end)

        if Tasks.legitFishingTask then
            pcall(task.cancel, Tasks.legitFishingTask)
            Tasks.legitFishingTask = nil
        end
        Tasks.legitFishingTask = task.spawn(legit_fishing_loop)
        NotifySuccess("Legit Fishing", "Legit Fishing Aktif! Kecepatan Tarik: " .. tostring(Config.CatchDelay or 0.7) .. "s")
    else
        local wasActive = Config.AutoCatch or Tasks.legitFishingTask ~= nil
        Config.AutoCatch = false
        Config.autoFishing = false
        if Tasks.legitFishingTask then
            pcall(task.cancel, Tasks.legitFishingTask)
            Tasks.legitFishingTask = nil
        end
        if not wasActive then return end

        pcall(function()
            local r = Events.UpdateAutoFishing or Events.update_auto_fishing or (Config.UB and Config.UB.Remotes and Config.UB.Remotes.UpdateAutoFishing) or GetServerRemote("RF/UpdateAutoFishingState")
            if r then
                if r:IsA("RemoteFunction") then
                    task.spawn(function() pcall(r.InvokeServer, r, false) end)
                elseif r:IsA("RemoteEvent") then
                    r:FireServer({ Active = false })
                end
            end
        end)

        safeFire(function()
            local cancel = Events.cancel_fishing_input or (Config.UB and Config.UB.Remotes and Config.UB.Remotes.CancelFishingInputs) or GetServerRemote("RF/CancelFishingInputs")
            if cancel then CallRemote(cancel) end
        end)
        CleanupFishingSystemsIfIdle()
        NotifyWarning("Legit Fishing", "Legit Fishing dimatikan.")
    end
end

local function ub_loop()
    while Config.UB.Active do
        local ok, err = pcall(function()
            local currentTime = tick()
            task.wait(GetCastingWait(Config.UB.Settings.CastDelay))
            needCast = false
            pcall(function() if Config.UB.Remotes.ChargeFishingRod and Config.UB.Remotes.ChargeFishingRod.Parent then Config.UB.Remotes.ChargeFishingRod:InvokeServer({[1] = currentTime}) end end)
            local qualityParam = GetCastingQualityParam(Config.UB.UseCastMode, Config.UB.CastMode)
            pcall(function() if Config.UB.Remotes.RequestMinigame and Config.UB.Remotes.RequestMinigame.Parent then Config.UB.Remotes.RequestMinigame:InvokeServer(1, qualityParam, currentTime) end end)
            local hookDelay = Config.amblatant and Config.YTTA.Settings.QHDelay or (Config.UB.Settings.HookDelay or 0.3)
            task.wait(math.max(hookDelay, 0.001))
            Config.CatchQuality = GetCatchQuality(Config.UB.CastMode or Config.CastMode)
            CompleteFishing(Config.CatchQuality)
            if Config.amblatant then
                replayAmblatantNotif()
            end
            blatantFishCycleCount = blatantFishCycleCount + 1
            local postDelay = Config.amblatant and math.max(0.15, (tonumber(Config.YTTA.NotifDelay) or 0.1) * (tonumber(Config.YTTA.NotifCount) or 3)) or 0.2
            task.wait(postDelay)
        end)
        if not ok then warn("[QH] UB error: " .. tostring(err)); task.wait(0.05) end
    end
end

local _ubWatchdogThread = nil

local function StartUBWatchdog()
    if _ubWatchdogThread then return end
    _ubWatchdogThread = task.spawn(function()
        while Config.UB.Active do
            task.wait(5)
            if Config.UB.Active and lastTimeFishCaught ~= nil and os.clock() - lastTimeFishCaught >= 20 and blatantFishCycleCount > 1 then
                needCast = true; saveCount = 0; blatantFishCycleCount = 1; lastTimeFishCaught = os.clock()
                safeFire(function() if Config.UB.Remotes.CancelFishingInputs then CallRemote(Config.UB.Remotes.CancelFishingInputs) end end)
                task.wait(0.3)
                equipRod()
            end
        end
        _ubWatchdogThread = nil
    end)
end

local function StopUBWatchdogIfIdle()
    if not Config.UB.Active and _ubWatchdogThread then
        pcall(function() task.cancel(_ubWatchdogThread) end)
        _ubWatchdogThread = nil
    end
end

local function UB_start()
    if Config.UB.Active then return end
    Config.UB.Settings.HookDelay = Config.UB.Settings.HookDelay or 0.3
    _G.QHBetaAnimSpeed = true
    EnsureAnimSpeedHook()
    EnsureCatchTrackingHooks()
    EnsureFishingCharHook()
    EnsureFishCaughtNotifHook()
    UB_init(); Config.UB.Active = true; needCast = true
    _G.NotifQueue = {}; _G.NotifActive = 0; isCaught = false
    Config.UB.Stats.startTime = tick()
    Tasks.ubtask = task.spawn(ub_loop)
    StartUBWatchdog()
    NotifySuccess("Quantum Fishing", "Aktif!")
end

local function UB_stop()
    if not Config.UB.Active then return end
    _G.QHBetaAnimSpeed = false
    Config.UB.Active = false; _G.NotifQueue = {}; _G.NotifActive = 0

    if Tasks.ubtask then pcall(function() task.cancel(Tasks.ubtask) end); Tasks.ubtask = nil end
    StopUBWatchdogIfIdle()
    safeFire(function() if Config.UB.Remotes.CancelFishingInputs then CallRemote(Config.UB.Remotes.CancelFishingInputs) end end)
    CleanupFishingSystemsIfIdle()
    NotifyWarning("Quantum Fishing", "Dimatikan.")
end

local function onToggleUB(value)
    if value then
        if Config.AutoCatch then onToggleLegitFishing(false) end
        if Config.amblatant then onToggleYTTA(false) end
        if Config.InstantV2 and Config.InstantV2.Active then stopInstantV2() end

        _currentNotifDelayDuration = NOTIF_DELAY_DURATION
        enableNotifDelay()
        patchInstantBaitOverrideToCastPosition(true); equipRod(); task.wait(0.3); UB_start()
    else
        UB_stop(); patchInstantBaitOverrideToCastPosition(false); disableNotifDelay()
    end
end

local _yttaWatchdogThread = nil

local function ytta_loop()
    while Config.YTTA.Active do
        local ok, err = pcall(function()
            local currentTime = tick()
            if Config.autoFishing then
                pcall(function() if Events.UpdateAutoFishing then CallRemote(Events.UpdateAutoFishing, true) end end)
            end
            local baseWait = needCast and 0.7 or (Config.YTTA.Settings.CancelDelay or 0.3)
            if Config.antiOKOK then baseWait = baseWait + math.random(3, 12) / 100 end
            task.wait(baseWait)
            needCast = false
            safeFire(function()
                if Config.UB.Remotes.ChargeFishingRod and Config.UB.Remotes.ChargeFishingRod.Parent then
                    pcall(function() Config.UB.Remotes.ChargeFishingRod:InvokeServer({[1] = currentTime}) end)
                end
            end)
            if Config.antiOKOK then task.wait(math.random(5, 12) / 100) else task.wait(0.05) end
            safeFire(function()
                if Config.UB.Remotes.RequestMinigame and Config.UB.Remotes.RequestMinigame.Parent then
                    pcall(function() Config.UB.Remotes.RequestMinigame:InvokeServer(1, 0, currentTime) end)
                end
            end)
            local completeDelay = Config.YTTA.Settings.QHDelay or 2.8671
            if Config.antiOKOK then completeDelay = completeDelay + math.random(-10, 10) / 100 end
            task.wait(math.max(completeDelay, 1))
            if not skip then
                isCaught = false
                _yttaFishCaughtSignal = false
                GetNewestFishFromInventory()

                local compOk, compRes = false, nil
                pcall(function()
                    if Config.UB.Remotes.FishingCompleted and Config.UB.Remotes.FishingCompleted.Parent then
                        compOk, compRes = pcall(function()
                            return Config.UB.Remotes.FishingCompleted:InvokeServer()
                        end)
                    end
                end)
                pcall(function()
                    if Config.UB.Remotes.FishingCompletedRE and Config.UB.Remotes.FishingCompletedRE.Parent then
                        Config.UB.Remotes.FishingCompletedRE:FireServer()
                    end
                end)

                local newFishItem = nil
                local waited = 0
                while not _yttaFishCaughtSignal and not newFishItem and waited < 0.35 do
                    newFishItem = GetNewestFishFromInventory()
                    if newFishItem then break end
                    task.wait(0.01)
                    waited = waited + 0.01
                end
                if not newFishItem then
                    newFishItem = GetNewestFishFromInventory()
                end

                local caughtConfirmed = _yttaFishCaughtSignal or (newFishItem ~= nil) or (compOk and compRes ~= nil and compRes ~= false)
                if caughtConfirmed then
                    _yttaFishCaughtSignal = false
                    isCaught = false
                    lastTimeFishCaught = os.clock()

                    if #(_G.SavedData.FishCaught or {}) > 0 then lastValidFishCaught = deepCopyArr(_G.SavedData.FishCaught) end
                    if #(_G.SavedData.CaughtVisual or {}) > 0 then lastValidCaughtVisual = deepCopyArr(_G.SavedData.CaughtVisual) end

                    local baseNotifData = nil
                    if newFishItem and newFishItem.Id then
                        baseNotifData = {newFishItem.Id, newFishItem.Metadata or {}, newFishItem}
                        table.insert(_fishNotifHistory, deepCopyArr(baseNotifData))
                        if #_fishNotifHistory > _maxFishHistory then table.remove(_fishNotifHistory, 1) end
                    elseif #lastValidFishCaught > 0 then
                        baseNotifData = ExtractFishNotifArgs(lastValidFishCaught)
                    elseif #lastValidFishNotif > 0 then
                        baseNotifData = lastValidFishNotif
                    end

                    local repeatCount = math.clamp(tonumber(Config.YTTA.NotifCount) or 3, 1, 100)
                    local repeatDelay = math.clamp(tonumber(Config.YTTA.NotifDelay) or 0.1, 0, 10)
                    local notifDur = _currentNotifDelayDuration or 18

                    task.spawn(function()
                        local xr_caught = GetServerRemote("RE/FishCaught")
                        local xr_visual = GetServerRemote("RE/CaughtFishVisual")
                        local xr_notif = Events.fishNotif or GetServerRemote("RE/ObtainedNewFishNotification")
                        local hasNotifConns = false
                        if xr_notif and typeof(getconnections) == "function" then
                            pcall(function()
                                local conns = getconnections(xr_notif.OnClientEvent)
                                hasNotifConns = (conns and #conns > 0)
                            end)
                        end

                        for i = 1, repeatCount do
                            if not Config.YTTA.Active then break end

                            local notifData = baseNotifData
                            if #_fishNotifHistory > 0 then
                                local historyIdx = ((i - 1) % #_fishNotifHistory) + 1
                                notifData = _fishNotifHistory[historyIdx]
                            end

                            PlayCatchMotion()
                            PlayCatchSound()

                            if notifData and _G.QH_EnableFishNotif ~= false then
                                if xr_notif and hasNotifConns then
                                    pcall(function() FireLocalEvent(xr_notif, unpack(notifData)) end)
                                else
                                    pcall(function()
                                        if TextNotificationController and TextNotificationController.DeliverNotification then
                                            local id = notifData[1]
                                            local meta = type(notifData[2]) == "table" and notifData[2] or {}
                                            TextNotificationController:DeliverNotification({
                                                Type = "Item",
                                                ItemType = "Fish",
                                                ItemId = id,
                                                Metadata = meta,
                                                Duration = notifDur,
                                                CustomDuration = notifDur
                                            })
                                        end
                                    end)
                                end
                                updateReplionInventory(notifData)
                            end

                            if xr_visual and #lastValidCaughtVisual > 0 then
                                pcall(function() FireLocalEvent(xr_visual, unpack(lastValidCaughtVisual)) end)
                                if notifData then
                                    pcall(function() triggerRainbowGoldenUpdate(notifData) end)
                                end
                            end

                            task.wait(0.005)
                            if xr_caught and #lastValidFishCaught > 0 then
                                pcall(function() FireLocalEvent(xr_caught, unpack(lastValidFishCaught)) end)
                            end

                            if i < repeatCount and repeatDelay > 0 then
                                task.wait(repeatDelay)
                            end
                        end
                    end)
                end
            end
            blatantFishCycleCount = blatantFishCycleCount + 1
        end)
        if not ok then warn("[QH] YTTA error: " .. tostring(err)); task.wait(0.02) end
    end
end

local function onToggleYTTA(value)
    if value then
        if Config.AutoCatch then onToggleLegitFishing(false) end
        if Config.UB.Active then onToggleUB(false) end
        if Config.InstantV2 and Config.InstantV2.Active then stopInstantV2() end

        _G.QHBetaAnimSpeed = false
        Config.amblatant = true
        Config.YTTA.Active = true
        _yttaFishCaughtSignal = false
        EnsureCatchTrackingHooks()
        EnsureFishingCharHook()
        EnsureFishCaughtNotifHook()

        _currentNotifDelayDuration = NOTIF_DELAY_DURATION_YTTA
        enableNotifDelay()
        pcall(function() if isMobile and Controllers.Notification and origPlaySmallItemObtained then Controllers.Notification.PlaySmallItemObtained = function() return end end end)
        patchInstantBaitOverrideToCastPosition(true); equipRod(); task.wait(0.5)
        saveCount = 0; needCast = true
        UB_init()
        _G.NotifQueue = {}; _G.NotifActive = 0; isCaught = false
        Config.UB.Stats.startTime = tick()
        Tasks.yttatask = task.spawn(ytta_loop)
        if _yttaWatchdogThread then pcall(function() task.cancel(_yttaWatchdogThread) end); _yttaWatchdogThread = nil end
        _yttaWatchdogThread = task.spawn(function()
            while Config.YTTA.Active do
                task.wait(5)
                if Config.YTTA.Active and lastTimeFishCaught ~= nil and os.clock() - lastTimeFishCaught >= 20 and blatantFishCycleCount > 1 then
                    needCast = true; saveCount = 0; blatantFishCycleCount = 1; lastTimeFishCaught = os.clock()
                    safeFire(function() if Config.UB.Remotes.CancelFishingInputs then CallRemote(Config.UB.Remotes.CancelFishingInputs) end end)
                end
            end
            _yttaWatchdogThread = nil
        end)
        NotifySuccess("Quantum Max", "Aktif!")
    else
        local wasActive = Config.amblatant or Config.YTTA.Active or Tasks.yttatask ~= nil
        Config.amblatant = false
        Config.YTTA.Active = false
        _G.NotifQueue = {}; _G.NotifActive = 0
        patchInstantBaitOverrideToCastPosition(false); disableNotifDelay()
        pcall(function() if isMobile and Controllers.Notification and origPlaySmallItemObtained then Controllers.Notification.PlaySmallItemObtained = origPlaySmallItemObtained end end)
        if _yttaWatchdogThread then pcall(function() task.cancel(_yttaWatchdogThread) end); _yttaWatchdogThread = nil end
        if Tasks.yttatask then pcall(function() task.cancel(Tasks.yttatask) end); Tasks.yttatask = nil end
        if not wasActive then return end
        safeFire(function() if Config.UB.Remotes.CancelFishingInputs then CallRemote(Config.UB.Remotes.CancelFishingInputs) end end)
        CleanupFishingSystemsIfIdle()
        NotifyWarning("Quantum Max", "Dimatikan.")
    end
end

local function RunAutoSellLoop()
    EnsureCatchTrackingHooks()
    if Tasks.AutoSellThread then pcall(function() task.cancel(Tasks.AutoSellThread) end); Tasks.AutoSellThread = nil end
    Tasks.AutoSellThread = task.spawn(function()
        while Config.AutoSellState do
            if not Events.sell or not Events.sell.Parent then
                Events.sell = GetServerRemote("RF/SellAllItems")
                if not Events.sell then NotifyError("Auto Sell", "Remote tidak ditemukan!"); task.wait(3); continue end
            end

            local method = Config.AutoSellMethod
            if method == "Timer" then
                local startTime = tick()
                while Config.AutoSellState and Config.AutoSellMethod == "Timer" do
                    local delaySeconds = math.clamp(tonumber(Config.AutoSellValue) or 50, 1, 9999)
                    if (tick() - startTime) >= delaySeconds then break end
                    task.wait(0.1)
                end
                if Config.AutoSellState and Config.AutoSellMethod == "Timer" then
                    local ok = pcall(function()
                        if Events.sell:IsA("RemoteFunction") then Events.sell:InvokeServer()
                        elseif Events.sell:IsA("RemoteEvent") then Events.sell:FireServer() end
                    end)
                    if ok then NotifySuccess("Auto Sell", "Sold all items") end
                end
            elseif method == "Catch" then
                EnsureCatchTrackingHooks()
                local startCount = _sessionCatchCount or 0
                while Config.AutoSellState and Config.AutoSellMethod == "Catch" do
                    local targetCount = math.clamp(tonumber(Config.AutoSellValue) or 50, 1, 9999)
                    if ((_sessionCatchCount or 0) - startCount) >= targetCount then break end
                    task.wait(0.15)
                end
                if Config.AutoSellState and Config.AutoSellMethod == "Catch" then
                    local soldTarget = math.clamp(tonumber(Config.AutoSellValue) or 50, 1, 9999)
                    local ok = pcall(function()
                        if Events.sell:IsA("RemoteFunction") then Events.sell:InvokeServer()
                        elseif Events.sell:IsA("RemoteEvent") then Events.sell:FireServer() end
                    end)
                    if ok then NotifySuccess("Auto Sell", "Sold after " .. tostring(soldTarget) .. " catches") end
                end
            else
                task.wait(0.5)
            end
        end
    end)
end

local function GetPlayerDataReplion()
    local result = nil
    pcall(function()
        local replionModule = FindReplionModule()
        if replionModule then
            result = require(replionModule).Client:WaitReplion("Data", 5)
        end
    end)
    return result or PlayerData or nil
end

local function IsFishItem(item)
    local isFish = false
    pcall(function()

        if item.Metadata and item.Metadata.Weight then isFish = true end

        if ItemUtility then
            local data = ItemUtility:GetItemData(item.Id)
            if data and data.Probability then isFish = true end
            if data and data.Data and data.Data.Type and string.lower(tostring(data.Data.Type)) == "fish" then isFish = true end
        end
    end)
    return isFish
end

local function GetFishNameAndRarity(item)
    local name = item.Identifier or "Unknown"
    local rarity = item.Metadata and item.Metadata.Rarity or "COMMON"
    local itemID = item.Id
    local itemData = nil
    pcall(function()
        if ItemUtility then
            itemData = ItemUtility:GetItemData(itemID)
            if not itemData then local numericID = tonumber(item.Id) or tonumber(item.Identifier); if numericID then itemData = ItemUtility:GetItemData(numericID) end end
        end
    end)
    if itemData and itemData.Data and itemData.Data.Name then name = itemData.Data.Name end
    if item.Metadata and item.Metadata.Rarity then rarity = item.Metadata.Rarity
    elseif itemData and itemData.Probability and itemData.Probability.Chance and TierUtility then
        local tierObj = nil
        pcall(function() tierObj = TierUtility:GetTierFromRarity(itemData.Probability.Chance) end)
        if tierObj and tierObj.Name then rarity = tierObj.Name end
    end
    return name, rarity
end

local function GetItemMutationString(item)
    if item.Metadata and item.Metadata.Shiny == true then return "Shiny" end
    return item.Metadata and item.Metadata.VariantId or ""
end

local function RunAutoFavLoop(isUnfavorite)
    local replion = GetPlayerDataReplion()
    if not replion then return end
    if not Events.favorite then Events.favorite = GetServerRemote("RE/FavoriteItem"); if not Events.favorite then NotifyError("Auto Fav", "Remote tidak ditemukan!"); return end end
    local ok, invData = pcall(function() return replion:GetExpect("Inventory") end)
    if not ok or not invData or not invData.Items then return end
    local targets = {}
    for _, item in ipairs(invData.Items) do
        local isAlreadyFav = (item.IsFavorite or item.Favorited)
        local shouldProcess = isUnfavorite and isAlreadyFav or (not isUnfavorite and not isAlreadyFav)
        if shouldProcess then
            local _, rarity = GetFishNameAndRarity(item)
            local mutation = GetItemMutationString(item)
            local match = false
            if #Config.SelectedRarities > 0 then for _, r in ipairs(Config.SelectedRarities) do if string.lower(rarity) == string.lower(r) then match = true; break end end end
            if not match and #Config.SelectedMutations > 0 then if table.find(Config.SelectedMutations, mutation) then match = true end end
            if match and item.UUID then table.insert(targets, item.UUID) end
        end
    end
    if #targets > 0 then
        NotifyInfo(isUnfavorite and "Unfavoriting" or "Favoriting", "Memproses " .. #targets .. " ikan...")
        for _, uuid in ipairs(targets) do
            if (isUnfavorite and not Config.AutoUnfavoriteState) or (not isUnfavorite and not Config.AutoFavoriteState) then break end
            pcall(function() if Events.favorite then Events.favorite:FireServer(uuid) end end)
            task.wait(0.3)
        end
    else NotifyInfo(isUnfavorite and "Unfavoriting" or "Favoriting", "Tidak ada ikan yang cocok.") end
end

local STONE_IDS = {["Enchant Stones"]=10, ["Evolved Enchant Stone"]=558}
local enchantIdMap = {
    ["Big Hunter 1"]=3,["Cursed 1"]=12,["Empowered 1"]=9,["Glistening 1"]=1,["Gold Digger 1"]=4,
    ["Leprechaun 1"]=5,["Leprechaun 2"]=6,["Mutation Hunter 1"]=7,["Mutation Hunter 2"]=14,
    ["Prismatic 1"]=13,["Reeler 1"]=2,["Stargazer 1"]=8,["Stormhunter 1"]=11,["XPerienced 1"]=10,
    ["SECRET Hunter"]=16,["Shark Hunter"]=20,["Stargazer II"]=17,["Stormhunter II"]=19,
    ["Leprechaun II"]=6,["Reeler II"]=21,["Mutation Hunter III"]=22,["Fairy Hunter 1"]=15
}

_G.SelectedStoneType = _G.SelectedStoneType or "Enchant Stones"
_G.TargetEnchantBasic = _G.TargetEnchantBasic or "Big Hunter 1"
_G.TargetEnchantEvolved = _G.TargetEnchantEvolved or "Prismatic 1"
_G.AutoEnchant = false

local function findEnchantStones()
    local stones = {}
    pcall(function()
        local replion = GetPlayerDataReplion()
        local inv = replion and replion:GetExpect("Inventory")
        if not inv or not inv.Items then return end
        local targetId = STONE_IDS[_G.SelectedStoneType]
        for _, item in ipairs(inv.Items) do if item.Id == targetId then table.insert(stones, {UUID=item.UUID, Id=item.Id}) end end
    end)
    return stones
end

local function countHotbarSlots()
    local count = 5
    pcall(function()
        local backpackGui = LocalPlayer.PlayerGui:FindFirstChild("Backpack")
        if not backpackGui then return end
        local display = backpackGui:FindFirstChild("Display"); if not display then return end
        local c = 0
        for _, child in ipairs(display:GetChildren()) do if child:IsA("ImageButton") then c = c + 1 end end
        count = c
    end)
    return count
end

local function getCurrentRodEnchant()
    local enchantId = nil
    pcall(function()
        local replion = GetPlayerDataReplion()
        if not replion then return end
        local equipped = replion:Get("EquippedItems"); if not equipped then return end
        local rods = replion:GetExpect("Inventory")
        if not rods or not rods["Fishing Rods"] then return end
        for _, uuid in pairs(equipped) do
            for _, rod in ipairs(rods["Fishing Rods"]) do
                if rod.UUID == uuid and rod.Metadata and rod.Metadata.EnchantId then enchantId = rod.Metadata.EnchantId end
            end
        end
    end)
    return enchantId
end

local megCheckRadius = 150
local autoEventTPEnabled = false
local autoEventThread = nil
local selectedEvents = {}
local createdEventPlatform = nil

local eventData = {
    ["Worm Hunt"]          = {TargetName="Model",             Locations={Vector3.new(2190.85,-1.4,97.575),Vector3.new(-2450.679,-1.4,139.731),Vector3.new(-267.479,-1.4,5188.531),Vector3.new(-327,-1.4,2422)}, PlatformY=5, Priority=1},
    ["Megalodon Hunt"]     = {TargetName="Megalodon Hunt",    Locations={Vector3.new(-1076.3,-1.4,1676.2),Vector3.new(-1191.8,-1.4,3597.3),Vector3.new(412.7,-1.4,4134.4)}, PlatformY=5, Priority=2},
    ["Dark Megalodon Hunt"]= {TargetName="Dark Megalodon Hunt",Locations={Vector3.new(-1076.3,-1.4,1676.2),Vector3.new(-1191.8,-1.4,3597.3),Vector3.new(412.7,-1.4,4134.4)}, PlatformY=5, Priority=3, ScanChildren=32},
    ["Ghost Shark Hunt"]   = {TargetName="Ghost Shark Hunt",  Locations={Vector3.new(489.559,-1.35,25.406),Vector3.new(-1358.216,-1.35,4100.556),Vector3.new(627.859,-1.35,3798.081)}, PlatformY=5, Priority=4},
    ["Shark Hunt"]         = {TargetName="Shark Hunt",         Locations={Vector3.new(1.65,-1.35,2095.725),Vector3.new(1369.95,-1.35,930.125),Vector3.new(-1585.5,-1.35,1242.875),Vector3.new(-1896.8,-1.35,2634.375)}, PlatformY=5, Priority=5},
    ["Glacial Serpent Hunt"]= {TargetName="Glacial Serpent Hunt",Locations={Vector3.new(-1076.3,-1.4,1676.2),Vector3.new(-1191.8,-1.4,3597.3),Vector3.new(412.7,-1.4,4134.4),Vector3.new(2190.85,-1.4,97.575),Vector3.new(-2450.679,-1.4,139.731),Vector3.new(-267.479,-1.4,5188.531),Vector3.new(-327,-1.4,2422),Vector3.new(1.65,-1.35,2095.725),Vector3.new(1369.95,-1.35,930.125),Vector3.new(-1585.5,-1.35,1242.875),Vector3.new(-1896.8,-1.35,2634.375)}, PlatformY=5, Priority=6, WideSearch=true},
    ["Thunderzilla Hunt"]  = {TargetName="Shocked",            Locations={Vector3.new(2071.847,-2.673,15.144)}, PlatformY=5, Priority=7},
}

local function destroyEventPlatform()
    if createdEventPlatform then pcall(function() createdEventPlatform:Destroy() end); createdEventPlatform = nil end
end

local function createAndTeleportToPlatform(targetPos, y)
    local character = game.Players.LocalPlayer.Character
    local hrp = character and character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local desiredPos = Vector3.new(targetPos.X, y or 5, targetPos.Z)
    if createdEventPlatform and createdEventPlatform.Parent then
        createdEventPlatform.Position = desiredPos
    else
        destroyEventPlatform()
        local platform = Instance.new("Part")
        platform.Size = Vector3.new(8, 0.5, 8)
        platform.Position = desiredPos
        platform.Anchored = true
        platform.Transparency = 0.8
        platform.CanCollide = true
        platform.Color = Color3.fromRGB(0, 170, 255)
        platform.Name = "EventPlatform"
        platform.Parent = Workspace
        createdEventPlatform = platform
    end

    pcall(function() SetWalkOnWater(true) end)

    TeleportTo(CFrame.new(createdEventPlatform.Position + Vector3.new(0, 2, 0)))
end

local function runMultiEventTP()
    while autoEventTPEnabled do
        local sorted = {}
        for _, e in ipairs(selectedEvents) do if eventData[e] then table.insert(sorted, eventData[e]) end end
        table.sort(sorted, function(a, b) return a.Priority < b.Priority end)
        local didTP = false
        for _, config in ipairs(sorted) do
            if not autoEventTPEnabled then break end
            local foundTarget, foundPos = nil, nil

            if config.TargetName == "Model" then
                local menuRings = Workspace:FindFirstChild("!!! MENU RINGS")
                if menuRings then
                    for _, props in ipairs(menuRings:GetChildren()) do
                        if props.Name == "Props" then
                            local model = props:FindFirstChild("Model")
                            if model and model.PrimaryPart then
                                local modelPos = model.PrimaryPart.Position
                                for _, loc in ipairs(config.Locations) do
                                    if (modelPos - loc).Magnitude <= megCheckRadius then
                                        foundTarget, foundPos = model, modelPos; break
                                    end
                                end
                            end
                        end
                        if foundTarget then break end
                    end
                end
            elseif config.ScanChildren then
                local wsChildren = Workspace:GetChildren()
                local targetChild = wsChildren[config.ScanChildren]
                if targetChild then
                    local function checkObj(obj)
                        if not obj then return end
                        local pos = nil
                        if obj:IsA("BasePart") then pos = obj.Position
                        elseif obj.PrimaryPart then pos = obj.PrimaryPart.Position end
                        if pos then
                            foundTarget, foundPos = obj, pos
                        end
                    end
                    if targetChild.Name == config.TargetName then
                        checkObj(targetChild)
                    else
                        for _, child in ipairs(targetChild:GetChildren()) do
                            if child.Name == config.TargetName then checkObj(child); break end
                        end
                    end
                end

                if not foundTarget then
                    for _, d in ipairs(Workspace:GetDescendants()) do
                        if d.Name == config.TargetName then
                            local pos = nil
                            if d:IsA("BasePart") then pos = d.Position
                            elseif d.PrimaryPart then pos = d.PrimaryPart.Position end
                            if pos then foundTarget, foundPos = d, pos; break end
                        end
                    end
                end
            elseif config.WideSearch then
                for _, d in ipairs(Workspace:GetDescendants()) do
                    if d.Name == config.TargetName then
                        local pos = nil
                        if d:IsA("BasePart") then pos = d.Position
                        elseif d.PrimaryPart then pos = d.PrimaryPart.Position end
                        if pos then foundTarget, foundPos = d, pos; break end
                    end
                end

                if not foundTarget then
                    for _, child in ipairs(Workspace:GetChildren()) do
                        if child.Name == config.TargetName then
                            local pos = nil
                            if child:IsA("BasePart") then pos = child.Position
                            elseif child.PrimaryPart then pos = child.PrimaryPart.Position end
                            if pos then foundTarget, foundPos = child, pos; break end
                        end
                    end
                end
            else

                for _, d in ipairs(Workspace:GetDescendants()) do
                    if d.Name == config.TargetName then
                        local pos = nil
                        if d:IsA("BasePart") then pos = d.Position
                        elseif d.PrimaryPart then pos = d.PrimaryPart.Position end
                        if pos then
                            for _, loc in ipairs(config.Locations) do
                                if (pos - loc).Magnitude <= megCheckRadius then
                                    foundTarget, foundPos = d, pos; break
                                end
                            end
                        end
                    end
                    if foundTarget then break end
                end

                if not foundTarget then
                    for _, child in ipairs(Workspace:GetChildren()) do
                        if child.Name == config.TargetName then
                            local pos = nil
                            if child:IsA("BasePart") then pos = child.Position
                            elseif child.PrimaryPart then pos = child.PrimaryPart.Position end
                            if pos then
                                for _, loc in ipairs(config.Locations) do
                                    if (pos - loc).Magnitude <= megCheckRadius then
                                        foundTarget, foundPos = child, pos; break
                                    end
                                end
                            end
                        end
                        if foundTarget then break end
                    end
                end
            end

            if foundTarget and foundPos then
                createAndTeleportToPlatform(foundPos, config.PlatformY)
                didTP = true
                break
            end
        end
        task.wait(0.5)
    end
    destroyEventPlatform()
end

local function CreateQuantumPanel()
    pcall(function()
        local old = (gethui and gethui():FindFirstChild("QuantumPanelV4")) or CoreGui:FindFirstChild("QuantumPanelV4") or (LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("QuantumPanelV4"))
        if old then old:Destroy() end
    end)

    local gui = Instance.new("ScreenGui")
    gui.Name = "QuantumPanelV4"
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.Enabled = true
    pcall(function()
        if gethui then
            gui.Parent = gethui()
        elseif CoreGui then
            gui.Parent = CoreGui
        else
            gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
        end
    end)

    local main = Instance.new("Frame")
    main.Name = "Main"
    main.Size = UDim2.new(0, 230, 0, 58)
    main.Position = UDim2.new(0.5, -115, 0, 14)
    main.BackgroundColor3 = Color3.fromRGB(20, 24, 32)
    main.BackgroundTransparency = 0.25
    main.BorderSizePixel = 0
    main.Active = true
    main.ClipsDescendants = true
    main.Parent = gui

    local corner = Instance.new("UICorner", main)
    corner.CornerRadius = UDim.new(0, 10)

    local stroke = Instance.new("UIStroke", main)
    stroke.Color = Color3.fromRGB(80, 100, 130)
    stroke.Transparency = 0.6
    stroke.Thickness = 1

    local bgGradient = Instance.new("UIGradient", main)
    bgGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 34, 46)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 20, 28))
    })
    bgGradient.Rotation = 90

    local topHeader = Instance.new("Frame")
    topHeader.Name = "TopHeader"
    topHeader.Size = UDim2.new(1, -16, 0, 20)
    topHeader.Position = UDim2.new(0, 8, 0, 6)
    topHeader.BackgroundTransparency = 1
    topHeader.Parent = main

    local headerLayout = Instance.new("UIListLayout")
    headerLayout.FillDirection = Enum.FillDirection.Horizontal
    headerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    headerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    headerLayout.Padding = UDim.new(0, 6)
    headerLayout.Parent = topHeader

    local logo = Instance.new("ImageLabel")
    logo.Name = "Logo"
    logo.Size = UDim2.new(0, 16, 0, 16)
    logo.BackgroundTransparency = 1
    logo.Image = "rbxthumb://type=Asset&id=126397329085771&w=420&h=420"
    logo.ScaleType = Enum.ScaleType.Fit
    logo.Parent = topHeader

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "TitleLabel"
    titleLabel.Size = UDim2.new(0, 0, 1, 0)
    titleLabel.AutomaticSize = Enum.AutomaticSize.X
    titleLabel.BackgroundTransparency = 1
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 11
    titleLabel.Text = "Quantum Project Panel"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Parent = topHeader

    local titleGradient = Instance.new("UIGradient", titleLabel)
    titleGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(170, 178, 192))
    })

    local divider = Instance.new("Frame")
    divider.Name = "Divider"
    divider.Size = UDim2.new(1, -16, 0, 1)
    divider.Position = UDim2.new(0, 8, 0, 28)
    divider.BackgroundColor3 = Color3.fromRGB(80, 100, 130)
    divider.BackgroundTransparency = 0.7
    divider.BorderSizePixel = 0
    divider.Parent = main

    local bottomStats = Instance.new("Frame")
    bottomStats.Name = "BottomStats"
    bottomStats.Size = UDim2.new(1, -16, 0, 22)
    bottomStats.Position = UDim2.new(0, 8, 0, 31)
    bottomStats.BackgroundTransparency = 1
    bottomStats.Parent = main

    local statsLayout = Instance.new("UIListLayout")
    statsLayout.FillDirection = Enum.FillDirection.Horizontal
    statsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    statsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    statsLayout.Padding = UDim.new(0, 16)
    statsLayout.Parent = bottomStats

    local function makeStatItem(tag)
        local lbl = Instance.new("TextLabel")
        lbl.Name = tag
        lbl.Size = UDim2.new(0, 0, 1, 0)
        lbl.AutomaticSize = Enum.AutomaticSize.X
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamMedium
        lbl.TextSize = 10
        lbl.RichText = true
        lbl.Text = string.format("<font color='#8A96A8'>%s</font> <font color='#D0E0FF'>--</font>", tag)
        lbl.Parent = bottomStats
        return lbl
    end

    local pingLabel = makeStatItem("PING")
    local notifLabel = makeStatItem("NOTIF")
    local fpsLabel = makeStatItem("FPS")

    local dragging = false
    local dragStart, startPos
    main.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    local dragInputChangedConn = UserInputService.InputChanged:Connect(function(input)
        pcall(function()
            if dragging and startPos and dragStart and
               (input.UserInputType == Enum.UserInputType.MouseMovement or
                input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - dragStart
                main.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + delta.X,
                    startPos.Y.Scale, startPos.Y.Offset + delta.Y
                )
            end
        end)
    end)

    local frames = 0
    local fps = 0
    local last = tick()

    local fpsConn = RunService.RenderStepped:Connect(function()
        pcall(function()
            frames = (frames or 0) + 1
            if tick() - last >= 1 then
                fps = frames
                frames = 0
                last = tick()
            end
        end)
    end)

    local function getPing()
        local networkStats = Stats:FindFirstChild("Network")
        if networkStats and networkStats:FindFirstChild("ServerStatsItem") then
            local pingData = networkStats.ServerStatsItem:FindFirstChild("Data Ping")
            if pingData then
                local val = pingData:GetValue()
                if val then return math.floor(val) end
            end
        end
        return 0
    end

    local function getTotalNotifications()
        local count = 0
        pcall(function()
            local playerGui = LocalPlayer:WaitForChild("PlayerGui", 2)
            local textNotifications = playerGui and playerGui:FindFirstChild("Text Notifications")
            if textNotifications then
                local frame = textNotifications:FindFirstChild("Frame")
                if frame then
                    for _, child in ipairs(frame:GetChildren()) do
                        if child.Name == "Tile" then
                            count = count + 1
                        end
                    end
                end
            end
        end)
        return count
    end

    local updateThread = task.spawn(function()
        while gui and gui.Parent do
            pcall(function()
                if PingMonitor and PingMonitor.Update then PingMonitor:Update() end
                local ping = getPing()
                local notifCount = getTotalNotifications()

                local pingColor
                if ping < 80 then
                    pingColor = "#A0E0A0"
                elseif ping < 150 then
                    pingColor = "#FFD166"
                else
                    pingColor = "#FF8080"
                end

                local fpsColor
                if fps >= 50 then
                    fpsColor = "#D0E0FF"
                elseif fps >= 30 then
                    fpsColor = "#FFD166"
                else
                    fpsColor = "#FF8080"
                end

                local notifColor = notifCount > 0 and "#FFD166" or "#A0C4FF"

                pingLabel.Text = string.format("<font color='#8A96A8'>PING</font> <font color='%s'>%dms</font>", pingColor, ping)
                notifLabel.Text = string.format("<font color='#8A96A8'>NOTIF</font> <font color='%s'>%d</font>", notifColor, notifCount)
                fpsLabel.Text = string.format("<font color='#8A96A8'>FPS</font> <font color='%s'>%d</font>", fpsColor, fps)
            end)
            task.wait(0.5)
        end
    end)

    gui.Destroying:Connect(function()
        pcall(function() fpsConn:Disconnect() end)
        pcall(function() dragInputChangedConn:Disconnect() end)
        pcall(function() task.cancel(updateThread) end)
    end)

    return gui
end
local statsPanelGui = nil

_G.AntiAFKEnabled = false

local STONE_IDS = {
    ["Enchant Stones"]        = 10,
    ["Evolved Enchant Stone"] = 558
}

local enchantIdMap = {
    ["Big Hunter 1"] = 3, ["Cursed 1"] = 12, ["Empowered 1"] = 9,
    ["Glistening 1"] = 1, ["Gold Digger 1"] = 4, ["Leprechaun 1"] = 5,
    ["Leprechaun 2"] = 6, ["Mutation Hunter 1"] = 7, ["Mutation Hunter 2"] = 14,
    ["Prismatic 1"] = 13, ["Reeler 1"] = 2, ["Stargazer 1"] = 8,
    ["Stormhunter 1"] = 11, ["XPerienced 1"] = 10,
    ["SECRET Hunter"] = 16, ["Shark Hunter"] = 20, ["Stargazer II"] = 17,
    ["Stormhunter II"] = 19, ["Mutation Hunter II"] = 14, ["Leprechaun II"] = 6,
    ["Reeler II"] = 21, ["Mutation Hunter III"] = 22, ["Fairy Hunter 1"] = 15
}

_G.SelectedStoneType     = _G.SelectedStoneType or "Enchant Stones"
_G.TargetEnchantBasic    = _G.TargetEnchantBasic or "Big Hunter 1"
_G.TargetEnchantEvolved  = _G.TargetEnchantEvolved or "Prismatic 1"
_G.AutoEnchant           = false

local basicEnchantNames = {
    "Big Hunter 1", "Cursed 1", "Empowered 1", "Glistening 1",
    "Gold Digger 1", "Leprechaun 1", "Leprechaun 2",
    "Mutation Hunter 1", "Mutation Hunter 2", "Prismatic 1",
    "Reeler 1", "Stargazer 1", "Stormhunter 1", "XPerienced 1"
}

local evolvedEnchantNames = {
    "Prismatic 1", "Cursed 1", "Gold Digger 1", "Empowered 1",
    "SECRET Hunter", "Shark Hunter", "Stargazer II", "Stormhunter II",
    "Mutation Hunter II", "Leprechaun II", "Reeler II", "Mutation Hunter III",
    "Fairy Hunter 1"
}

local function gStone()
    local replion = GetPlayerDataReplion()
    local it = replion and replion:GetExpect("Inventory")
    if not it or not it.Items then return 0 end
    local targetId = STONE_IDS[_G.SelectedStoneType]
    local total = 0
    for _, v in ipairs(it.Items) do
        if v.Id == targetId then
            total = total + (v.Quantity or 1)
        end
    end
    return total
end

local function countDisplayImageButtons()
    local backpackGui = LocalPlayer.PlayerGui:FindFirstChild("Backpack")
    if not backpackGui then return 0 end
    local display = backpackGui:FindFirstChild("Display")
    if not display then return 0 end
    local count = 0
    for _, child in ipairs(display:GetChildren()) do
        if child:IsA("ImageButton") then
            count += 1
        end
    end
    return count
end

local function findEnchantStones()
    local replion = GetPlayerDataReplion()
    local inv = replion and replion:GetExpect("Inventory")
    if not inv or not inv.Items then return {} end
    local targetId = STONE_IDS[_G.SelectedStoneType]
    local stones = {}
    for _, item in ipairs(inv.Items) do
        if item.Id == targetId then
            table.insert(stones, {
                UUID = item.UUID,
                Quantity = item.Quantity or 1,
                Id = item.Id
            })
        end
    end
    return stones
end

local function getEquippedRodName()
    local replion = GetPlayerDataReplion()
    local equipped = replion and replion:Get("EquippedItems")
    if not equipped then return "None" end
    local rods = replion:GetExpect("Inventory")
    if not rods or not rods["Fishing Rods"] then return "None" end
    for _, uuid in pairs(equipped) do
        for _, rod in ipairs(rods["Fishing Rods"]) do
            if rod.UUID == uuid then
                local itemData = ItemUtility and ItemUtility:GetItemData(rod.Id)
                return (itemData and itemData.Data and itemData.Data.Name) or rod.ItemName or "None"
            end
        end
    end
    return "None"
end

local function getCurrentRodEnchant()
    local replion = GetPlayerDataReplion()
    local equipped = replion and replion:Get("EquippedItems")
    if not equipped then return nil end
    local rods = replion:GetExpect("Inventory")
    if not rods or not rods["Fishing Rods"] then return nil end
    for _, uuid in pairs(equipped) do
        for _, rod in ipairs(rods["Fishing Rods"]) do
            if rod.UUID == uuid and rod.Metadata and rod.Metadata.EnchantId then
                return rod.Metadata.EnchantId
            end
        end
    end
    return nil
end

local function gEvolvedStone()
    local replion = GetPlayerDataReplion()
    local it = replion and replion:GetExpect("Inventory")
    if not it or not it.Items then return 0 end
    local total = 0
    for _, v in ipairs(it.Items) do
        if v.Id == 558 then
            total = total + (v.Quantity or 1)
        end
    end
    return total
end

local AtlantisConfig = {
    AutoAtlantisMachine = false,
    IsRunning = false,
    MachineThread = nil,
    LastFishingPosition = nil
}

local ATLANTIS_MACHINE_CF = CFrame.new(-3173.55419921875, -640.4428100585938, -10449.6025390625, 0.044499535113573074, -6.89831125555429e-08, -0.9990094304084778, 5.832494665014565e-08, 1, -6.645350936196337e-08, 0.9990094304084778, -5.5310017899046215e-08, 0.044499535113573074)

local ATLANTIS_UI_REMOTE_NAME = "RF/a97637c7fad3ffe5a38c68ae066f2812042e83694e259976a4f3b39d0ff82bd1"

local function OpenAtlantisUI()
    local remote = GetServerRemote(ATLANTIS_UI_REMOTE_NAME)
    if remote then
        pcall(function() remote:InvokeServer() end)
        return true
    end
    return false
end

local function GetAtlantisFishCount()
    local count = 0
    pcall(function()
        local replion = GetPlayerDataReplion()
        if not replion then return end
        local inv = replion:GetExpect("Inventory")
        if not inv or not inv.Items then return end
        for _, item in ipairs(inv.Items) do
            local _, rarity = GetFishNameAndRarity(item)
            if rarity and (
                rarity == "Rare" or rarity == "Epic" or
                rarity == "Legendary" or rarity == "Mythic" or
                rarity == "SECRET"
            ) then count = count + 1 end
        end
    end)
    return count
end

local function SacrificeAllFishToAtlantis()
    local hrp = getHRP()
    if not hrp then return false end

    AtlantisConfig.LastFishingPosition = hrp.CFrame

    NotifyInfo("Atlantis", "Teleport langsung ke Atlantis Machine...")
    local hrp2 = getHRP()
    if hrp2 then
        TeleportTo(CFrame.new(ATLANTIS_MACHINE_CF + Vector3.new(0, 5, 0)))
    end
    task.wait(0.5)

    local uiOpened = OpenAtlantisUI()
    if uiOpened then
        NotifyInfo("Atlantis", "UI Atlantis terbuka!")
        task.wait(0.3)
    else
        NotifyWarning("Atlantis", "UI remote gagal, lanjut sacrifice...")
    end

    local sacrificeRemote = GetServerRemote("RF/SacrificeAtlantisFish")
    local sellAllRemote   = GetServerRemote("RF/SacrificeAtlantisSellAll")
    local effectRemote    = GetServerRemote("RE/AtlantisMachineEffect")

    if not sacrificeRemote then
        NotifyError("Atlantis", "Remote Sacrifice tidak ditemukan!")
        local h = getHRP()
        if h and AtlantisConfig.LastFishingPosition then
            h.CFrame = AtlantisConfig.LastFishingPosition
        end
        return false
    end

    local fishToSacrifice = {}
    pcall(function()
        local replion = GetPlayerDataReplion()
        if not replion then return end
        local inv = replion:GetExpect("Inventory")
        if not inv or not inv.Items then return end
        for _, item in ipairs(inv.Items) do
            local _, rarity = GetFishNameAndRarity(item)
            if rarity and (
                rarity == "Rare" or rarity == "Epic" or
                rarity == "Legendary" or rarity == "Mythic" or
                rarity == "SECRET"
            ) then
                if item.UUID then table.insert(fishToSacrifice, item.UUID) end
            end
        end
    end)

    if #fishToSacrifice == 0 then
        NotifyWarning("Atlantis", "Tidak ada ikan (Rare+) untuk di-sacrifice!")
        local h = getHRP()
        if h and AtlantisConfig.LastFishingPosition then
            h.CFrame = AtlantisConfig.LastFishingPosition
        end
        return false
    end

    NotifyInfo("Atlantis", "Sacrifice " .. #fishToSacrifice .. " ikan...")

    local sacrificedCount = 0
    for _, uuid in ipairs(fishToSacrifice) do
        if not AtlantisConfig.IsRunning then break end
        local ok = pcall(function() sacrificeRemote:InvokeServer(uuid) end)
        if ok then sacrificedCount = sacrificedCount + 1 end
        task.wait(0.25)
    end

    task.wait(1)

    if sellAllRemote then
        pcall(function() sellAllRemote:InvokeServer() end)
        NotifyInfo("Atlantis", "Sell all dikirim!")
        task.wait(0.5)
    end

    if effectRemote then
        pcall(function() FireLocalEvent(effectRemote) end)
    end

    NotifySuccess("Atlantis", "Sacrifice " .. sacrificedCount .. " ikan berhasil!")
    task.wait(1.5)

    return sacrificedCount > 0
end

local function RunAutoAtlantisMachine()
    if AtlantisConfig.MachineThread then
        pcall(function() task.cancel(AtlantisConfig.MachineThread) end)
        AtlantisConfig.MachineThread = nil
    end
    AtlantisConfig.IsRunning = true

    local originalPos = nil
    local hrp = getHRP()
    if hrp then originalPos = hrp.CFrame end

    AtlantisConfig.MachineThread = task.spawn(function()
        while AtlantisConfig.AutoAtlantisMachine and AtlantisConfig.IsRunning do
            local ok, err = pcall(function()
                local fishCount = GetAtlantisFishCount()
                if fishCount < 5 then
                    NotifyInfo("Atlantis", "Fish kurang (" .. fishCount .. "/5). Menunggu...")
                    task.wait(5)
                    return
                end
                NotifyInfo("Atlantis", "Fish cukup! (" .. fishCount .. ") Mulai sacrifice...")
                SacrificeAllFishToAtlantis()
            end)
            if not ok then
                warn("[QH] Atlantis error: " .. tostring(err))
            end
            if not AtlantisConfig.AutoAtlantisMachine then break end
            task.wait(5)
        end

        if originalPos then
            local h = getHRP()
            if h then
                TeleportTo(originalPos)
                NotifySuccess("Atlantis", "Kembali ke posisi semula!")
            end
        end
        AtlantisConfig.IsRunning = false
        NotifyInfo("Atlantis", "Auto Atlantis Machine berhenti.")
    end)
end

local function StopAutoAtlantisMachine()
    AtlantisConfig.AutoAtlantisMachine = false
    AtlantisConfig.IsRunning = false
    if AtlantisConfig.MachineThread then
        pcall(function() task.cancel(AtlantisConfig.MachineThread) end)
        AtlantisConfig.MachineThread = nil
    end
    NotifyWarning("Atlantis", "Dimatikan.")
end

local function GetFishList()
    local list = {}
    local groups = {}
    pcall(function()
        local replion = GetPlayerDataReplion()
        if not replion then return end
        local inv = replion:GetExpect("Inventory")
        if not inv or not inv.Items then return end
        for _, item in ipairs(inv.Items) do
            if item.UUID and IsFishItem(item) then
                local name, rarity = GetFishNameAndRarity(item)

                local allowed = {SECRET=true, FORGOTTEN=true, MYTHIC=true, Mythic=true}
                if not allowed[rarity] then continue end
                local key = name .. "|" .. rarity
                if not groups[key] then
                    groups[key] = {
                        UUID    = item.UUID,
                        Name    = name,
                        Rarity  = rarity,
                        Count   = 0,
                        Items   = {},
                    }
                end
                groups[key].Count = groups[key].Count + 1
                table.insert(groups[key].Items, item.UUID)
            end
        end
    end)
    for key, group in pairs(groups) do
        group.Display = group.Name .. " [" .. group.Rarity .. "] x" .. group.Count
        table.insert(list, group)
    end

    local rarityOrder = {FORGOTTEN=8,SECRET=7,MYTHIC=6,Mythic=6,Legendary=5,Epic=4,Rare=3,Uncommon=2,Common=1}
    table.sort(list, function(a,b)
        local ra = rarityOrder[a.Rarity] or 0
        local rb = rarityOrder[b.Rarity] or 0
        if ra ~= rb then return ra > rb end
        return a.Name < b.Name
    end)
    return list
end

local walkOnWaterConn, waterPlatform = nil, nil
local function SetWalkOnWater(val)
    Config.WalkOnWater = val
    if walkOnWaterConn then walkOnWaterConn:Disconnect(); walkOnWaterConn = nil end
    if waterPlatform then pcall(function() waterPlatform:Destroy() end); waterPlatform = nil end
    if val then
        waterPlatform = Instance.new("Part")
        waterPlatform.Name = "QH_WaterWalkPlatform"; waterPlatform.Size = Vector3.new(12, 0.5, 12)
        waterPlatform.Transparency = 1; waterPlatform.CanCollide = true; waterPlatform.Anchored = true
        waterPlatform.Parent = Workspace
        local rayParams = RaycastParams.new()
        rayParams.FilterType = Enum.RaycastFilterType.Blacklist
        rayParams.IgnoreWater = false
        walkOnWaterConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character; if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
            rayParams.FilterDescendantsInstances = {char, waterPlatform}

            local result = Workspace:Raycast(hrp.Position + Vector3.new(0, 5, 0), Vector3.new(0, -25, 0), rayParams)
            local isOnWater, waterY = false, nil
            if result then
                local hit = result.Instance
                if hit then
                    local hitName = hit.Name:lower()

                    if hitName:find("water") or hitName:find("ocean") or hitName:find("sea") or hitName:find("lake") then
                        isOnWater = true; waterY = result.Position.Y
                    elseif result.Material == Enum.Material.Water then
                        isOnWater = true; waterY = result.Position.Y
                    elseif hit.Transparency > 0.7 and hit.CanCollide == false then
                        isOnWater = true; waterY = result.Position.Y
                    end
                end
            end

            if not isOnWater and hrp.Position.Y <= 5 then
                isOnWater = true; waterY = 0
            end
            if isOnWater and waterY then
                waterPlatform.Position = Vector3.new(hrp.Position.X, waterY + 0.3, hrp.Position.Z)
                waterPlatform.CanCollide = true
            else
                waterPlatform.CanCollide = false
                waterPlatform.Position = Vector3.new(0, -500, 0)
            end
        end)
        NotifySuccess("Walk on Water", "Aktif! Platform akan muncul di atas air.")
    else
        NotifyInfo("Walk on Water", "Nonaktif.")
    end
end

local _hiddenTag = false
_G.NoAnimationEnabled = false
local noAnimConnection, noAnimCharConnection = nil, nil
local function StopAllAnimations(char)
    local hum = char:FindFirstChildOfClass("Humanoid"); if not hum then return end
    local anim = hum:FindFirstChildOfClass("Animator")
    if anim then for _, track in ipairs(anim:GetPlayingAnimationTracks()) do pcall(function() track:Stop(0) end) end end
end

local function SetupNoAnimation(char)
    if not _G.NoAnimationEnabled then return end
    local hum = char:WaitForChild("Humanoid", 5); if not hum then return end
    StopAllAnimations(char)
    if noAnimConnection then pcall(function() noAnimConnection:Disconnect() end) end
    pcall(function()
        noAnimConnection = hum.AnimationPlayed:Connect(function(track)
            if _G.NoAnimationEnabled then pcall(function() track:Stop(0) end) end
        end)
    end)
end

local function RunAutoEvent()
    Tasks.AutoEventThread = task.spawn(function()
        while Config.AutoEvent do
            pcall(function()
                local hrp = getHRP(); if not hrp then return end
                local zones = workspace:FindFirstChild("Zones"); if not zones then return end
                local lev = zones:FindFirstChild("Leviathan's Den")
                if lev then TeleportTo(CFrame.new(3474.053, -287.775, 3472.634)); task.wait(1) end
                local thunder = zones:FindFirstChild("Ancient Jungle")
                if thunder then TeleportTo(CFrame.new(2067.866, 2.028, 10.831)); task.wait(1) end
            end)
            task.wait(5)
        end
    end)
end

local function SetDisableObtained(val)
    Config.DisableObtained = val
    if val then
        pcall(function() if origPlaySmallItemObtained and Controllers.Notification then Controllers.Notification.PlaySmallItemObtained = function() return end end end)
        NotifySuccess("Disable Obtained", "Notif obtained diblokir!")
    else
        pcall(function() if origPlaySmallItemObtained and Controllers.Notification then Controllers.Notification.PlaySmallItemObtained = origPlaySmallItemObtained end end)
        NotifyInfo("Disable Obtained", "Notif obtained normal.")
    end
end

if InfoTab then
    pcall(function()
        local Section_InfoTab_1 = InfoTab:AddSection("Script Info", "rbxassetid://10723415903")
        Section_InfoTab_1:AddButton({
            Title = "Discord Server", Description = "Klik untuk copy link",
            Callback = function()
                pcall(function() if typeof(setclipboard) == "function" then setclipboard("https://discord.gg/CZVDHgHR"); NotifySuccess("Discord", "Link dicopy!") end end)
            end
        })

        local Section_InfoTab_2 = InfoTab:AddSection("Map Info", "rbxassetid://10723415903")
        Section_InfoTab_2:AddParagraph({ Title = "Map: " .. (isSupported and supportedMaps["121864768012064"] or mapName) , Content = "" })
        Section_InfoTab_2:AddParagraph({ Title = "Press RightShift to Toggle UI" , Content = "" })
        Section_InfoTab_2:AddParagraph({ Title = "Free Script - Not For Sale" , Content = "" })
    end)
end

if PlayersTab then
    pcall(function()

_G.AutoReconnect = false
_G.AutoReconnectThread = nil

function ServerHop(reason, forcePublic)
    reason = reason or "Server hopping..."
    forcePublic = forcePublic or false

    local isPrivateServer = game.PrivateServerId ~= "" and game.PrivateServerOwnerId ~= 0

    pcall(function()
        Fluent:Notify({
            Title = "Server Hop",
            Content = reason .. (isPrivateServer and " (Private)" or ""),
            Duration = 2,
            Icon = "rbxassetid://10734933222"
        })
    end)

    task.wait(0.5)

    local HttpService = game:GetService("HttpService")
    local TeleportService = game:GetService("TeleportService")
    local LocalPlayer = game:GetService("Players").LocalPlayer

    local success, result = pcall(function()
        local url = "https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Desc&limit=100"
        local response = game:HttpGet(url)
        local serverList = HttpService:JSONDecode(response)

        if serverList and serverList.data then
            for _, server in ipairs(serverList.data) do
                if server.id ~= game.JobId and server.playing < server.maxPlayers then
                    print("[ServerHop] Found public server:", server.id)
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, LocalPlayer)
                    return true
                end
            end
        end
        return false
    end)

    if not success or not result then
        print("[ServerHop] Primary method failed, using fallback...")

        if forcePublic then
            local paginationSuccess = pcall(function()
                local servers = {}
                local cursor = ""
                local pageCount = 0
                local maxPages = 5

                repeat
                    pageCount = pageCount + 1
                    local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
                    if cursor ~= "" then url = url .. "&cursor=" .. cursor end

                    local response = game:HttpGet(url)
                    local serverData = HttpService:JSONDecode(response)

                    for _, server in pairs(serverData.data) do
                        if server.id ~= game.JobId and server.playing < server.maxPlayers then
                            table.insert(servers, server.id)
                        end
                    end
                    cursor = serverData.nextPageCursor or ""
                until #servers > 0 or cursor == "" or pageCount >= maxPages

                if #servers > 0 then
                    local selectedServer = servers[math.random(1, #servers)]
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, selectedServer, LocalPlayer)
                    return true
                end
                return false
            end)

            if paginationSuccess then
                print("[ServerHop] Hopped to public server.")
                return
            else
                print("[ServerHop] CRITICAL: No public server found.")
                return
            end
        end

        print("[ServerHop] Attempting rejoin fallback...")
        local rejoinSuccess = pcall(function()
            if isPrivateServer then
                local teleportOptions = Instance.new("TeleportOptions")
                teleportOptions.ServerInstanceId = game.JobId
                teleportOptions.ReservedServerAccessCode = game.PrivateServerId
                TeleportService:TeleportAsync(game.PlaceId, {LocalPlayer}, teleportOptions)
            else
                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
            end
        end)

        if not rejoinSuccess then
            print("[ServerHop] Rejoin failed, using random teleport.")
            task.wait(0.5)
            pcall(function()
                TeleportService:Teleport(game.PlaceId, LocalPlayer)
            end)
        end
    end
end

function RejoinServer()
    local isPrivate = game.PrivateServerId ~= "" and game.PrivateServerOwnerId ~= 0
    local TeleportService = game:GetService("TeleportService")
    local LocalPlayer = game:GetService("Players").LocalPlayer

    pcall(function()
        Fluent:Notify({
            Title = "Rejoin",
            Content = "Rejoining server...",
            Duration = 2,
            Icon = "rbxassetid://10734933222"
        })
    end)

    local success = pcall(function()
        if isPrivate then
            local teleportOptions = Instance.new("TeleportOptions")
            teleportOptions.ServerInstanceId = game.JobId
            teleportOptions.ReservedServerAccessCode = game.PrivateServerId
            TeleportService:TeleportAsync(game.PlaceId, {LocalPlayer}, teleportOptions)
        else
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        end
    end)

    if not success then
        task.wait(0.5)
        pcall(function()
            TeleportService:Teleport(game.PlaceId, LocalPlayer)
        end)
    end
end

        local Section_PlayersTab_Server = PlayersTab:AddSection("Server", "rbxassetid://10747373176")

        Section_PlayersTab_Server:AddButton({
            Title = "Server Hop",
            Description = "Pindah ke server publik lain",
            Callback = function()
                ServerHop("Switching to another server...", false)
            end
        })

        Section_PlayersTab_Server:AddButton({
            Title = "Rejoin Server",
            Description = "Kembali ke server yang sama",
            Callback = function()
                RejoinServer()
            end
        })

        Section_PlayersTab_Server:AddToggle("Toggle_AutoReconnect", {
            Title = "Auto Reconnect",
            Description = "Otomatis klik tombol reconnect jika terputus",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.AutoReconnect = val
                if val then
                    if _G.AutoReconnectThread then
                        task.cancel(_G.AutoReconnectThread)
                        _G.AutoReconnectThread = nil
                    end
                    _G.AutoReconnectThread = task.spawn(function()
                        while _G.AutoReconnect do
                            task.wait(2)
                            local reconnectUI = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
                            if reconnectUI then
                                local prompt = reconnectUI:FindFirstChild("promptOverlay")
                                if prompt then
                                    local button = prompt:FindFirstChild("ButtonPrimary")
                                    if button and button.Visible then
                                        pcall(function()

                                            if typeof(firesignal) == "function" then
                                                firesignal(button.MouseButton1Click)
                                            elseif button.MouseButton1Click and typeof(button.MouseButton1Click.Fire) == "function" then
                                                button.MouseButton1Click:Fire()
                                            elseif button.Click then
                                                button:Click()
                                            end
                                        end)
                                    end
                                end
                            end
                        end
                    end)
                else
                    if _G.AutoReconnectThread then
                        task.cancel(_G.AutoReconnectThread)
                        _G.AutoReconnectThread = nil
                    end
                end
            end
        })

        local Section_PlayersTab_1 = PlayersTab:AddSection("Character Controls", "rbxassetid://10747373176")
        Section_PlayersTab_1:AddSlider("Slider_WalkSpeed", { Title = "Walk Speed", Min = 16, Max = 200, Default = 16 , Rounding = 0, Callback = function(val) if not _uiReady then return end; local char = LocalPlayer.Character; if char then local hum = char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed = val end end end })
        Section_PlayersTab_1:AddSlider("Slider_JumpPower", { Title = "Jump Power", Min = 50, Max = 500, Default = 50 , Rounding = 0, Callback = function(val) if not _uiReady then return end; local char = LocalPlayer.Character; if char then local hum = char:FindFirstChildOfClass("Humanoid"); if hum then hum.UseJumpPower = true; hum.JumpPower = val end end end })
        Section_PlayersTab_1:AddButton({ Title = "Reset Speed & Jump", Callback = function() local char = LocalPlayer.Character; if char then local hum = char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed = 16; hum.UseJumpPower = true; hum.JumpPower = 50 end end; NotifySuccess("Reset", "Speed & Jump normal!") end })

        local Section_PlayersTab_2 = PlayersTab:AddSection("Special Abilities", "rbxassetid://10747373176")
        local infJumpConn = nil
        Section_PlayersTab_2:AddToggle("Toggle_InfiniteJump", {
            Title = "Infinite Jump", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.InfiniteJump = val
                if infJumpConn then
                    pcall(function() infJumpConn:Disconnect() end)
                    infJumpConn = nil
                end
                if val then
                    infJumpConn = UserInputService.JumpRequest:Connect(function()
                        if _G.InfiniteJump then
                            local char = LocalPlayer.Character
                            if char then local hum = char:FindFirstChildOfClass("Humanoid"); if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end
                        end
                    end)
                end
            end
        })
        Section_PlayersTab_2:AddToggle("Toggle_Noclip", {
            Title = "Noclip", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.Noclip = val
                if val then
                    task.spawn(function()
                        while _G.Noclip do
                            task.wait(0.05)
                            local char = LocalPlayer.Character
                            if char then for _, part in pairs(char:GetDescendants()) do if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end end end
                        end
                    end)
                else
                    RestoreCharacterCollision(LocalPlayer.Character)
                end
            end
        })
        local freezeConnP, frozenCFrameP
        Section_PlayersTab_2:AddToggle("Toggle_FreezeCharacter", {
            Title = "Freeze Character", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                if val then
                    local hrp = getHRP()
                    if hrp then
                        frozenCFrameP = hrp.CFrame; _G.FreezeCharacter = true
                        freezeConnP = RunService.Heartbeat:Connect(function() if _G.FreezeCharacter and hrp then hrp.CFrame = frozenCFrameP end end)
                    end
                else
                    _G.FreezeCharacter = false
                    if freezeConnP then pcall(function() freezeConnP:Disconnect() end); freezeConnP = nil end
                end
            end
        })
        Section_PlayersTab_2:AddToggle("Toggle_WalkonWater", { Title = "Walk on Water", Default = false, Callback = function(val) if not _uiReady then return end; SetWalkOnWater(val) end })

        local Section_PlayersTab_Fly = PlayersTab:AddSection("Fly Controls", "rbxassetid://10747373176")

        local FlyConfig = {
            Enabled = false,
            Speed = 50,
            Noclip = false,
        }

        local flyBodyVelocity = nil
        local flyBodyGyro = nil
        local flyRenderConn = nil
        local flyNoclipConn = nil
        local flyCharConn = nil

        local function StopFly(keepCharConn)
            if not keepCharConn and flyCharConn then
                pcall(function() flyCharConn:Disconnect() end)
                flyCharConn = nil
            end
            if flyRenderConn then
                pcall(function() flyRenderConn:Disconnect() end)
                flyRenderConn = nil
            end
            if flyNoclipConn then
                pcall(function() flyNoclipConn:Disconnect() end)
                flyNoclipConn = nil
            end
            if flyBodyVelocity then
                pcall(function() flyBodyVelocity:Destroy() end)
                flyBodyVelocity = nil
            end
            if flyBodyGyro then
                pcall(function() flyBodyGyro:Destroy() end)
                flyBodyGyro = nil
            end

            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                local hrp = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
                if hum then
                    hum.PlatformStand = false
                    pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
                end
                if hrp then
                    pcall(function()
                        hrp.AssemblyLinearVelocity = Vector3.zero
                        hrp.AssemblyAngularVelocity = Vector3.zero
                    end)
                end
                if FlyConfig.Noclip then
                    RestoreCharacterCollision(char)
                end
            end
        end

        local function StartFly()
            StopFly(true)

            if not flyCharConn then
                flyCharConn = LocalPlayer.CharacterAdded:Connect(function()
                    if FlyConfig.Enabled then
                        task.wait(0.5)
                        StartFly()
                    end
                end)
            end

            local char = LocalPlayer.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then return end

            local camera = workspace.CurrentCamera

            flyBodyVelocity = Instance.new("BodyVelocity")
            flyBodyVelocity.Name = "QuantumFlyVelocity"
            flyBodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            flyBodyVelocity.Velocity = Vector3.zero
            flyBodyVelocity.Parent = hrp

            flyBodyGyro = Instance.new("BodyGyro")
            flyBodyGyro.Name = "QuantumFlyGyro"
            flyBodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            flyBodyGyro.P = 9e4
            flyBodyGyro.CFrame = hrp.CFrame
            flyBodyGyro.Parent = hrp

            hum.PlatformStand = true

            if FlyConfig.Noclip then
                flyNoclipConn = RunService.Stepped:Connect(function()
                    if not FlyConfig.Enabled then return end
                    local c = LocalPlayer.Character
                    if c then
                        for _, part in ipairs(c:GetDescendants()) do
                            if part:IsA("BasePart") and part.CanCollide then
                                part.CanCollide = false
                            end
                        end
                    end
                end)
            end

            flyRenderConn = RunService.RenderStepped:Connect(function()
                if not FlyConfig.Enabled then
                    StopFly()
                    return
                end

                local curChar = LocalPlayer.Character
                if not curChar then return end
                local curHRP = curChar:FindFirstChild("HumanoidRootPart") or curChar.PrimaryPart
                local curHum = curChar:FindFirstChildOfClass("Humanoid")
                if not curHRP or not curHum then return end

                curHum.PlatformStand = true
                camera = workspace.CurrentCamera or camera
                local camCF = camera.CFrame

                local moveDir = curHum.MoveDirection
                local targetVelocity = Vector3.zero

                local isAscending = false
                local isDescending = false

                if UserInputService:IsKeyDown(Enum.KeyCode.Space) or curHum.Jump then
                    isAscending = true
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.Q) then
                    isDescending = true
                end

                if moveDir.Magnitude > 0 then
                    local camLook = camCF.LookVector
                    local camRight = camCF.RightVector

                    local camLookFlat = Vector3.new(camLook.X, 0, camLook.Z).Unit
                    local camRightFlat = Vector3.new(camRight.X, 0, camRight.Z).Unit

                    local forwardInput = moveDir:Dot(camLookFlat)
                    local strafeInput = moveDir:Dot(camRightFlat)

                    local dir3D = (camLook * forwardInput) + (camRight * strafeInput)
                    if dir3D.Magnitude > 0 then
                        targetVelocity = dir3D.Unit * FlyConfig.Speed
                    else
                        targetVelocity = moveDir * FlyConfig.Speed
                    end
                end

                if isAscending then
                    targetVelocity = targetVelocity + Vector3.new(0, FlyConfig.Speed * 0.8, 0)
                end
                if isDescending then
                    targetVelocity = targetVelocity - Vector3.new(0, FlyConfig.Speed * 0.8, 0)
                end

                if flyBodyVelocity and flyBodyVelocity.Parent then
                    flyBodyVelocity.Velocity = targetVelocity
                end

                if flyBodyGyro and flyBodyGyro.Parent then
                    flyBodyGyro.CFrame = CFrame.new(curHRP.Position, curHRP.Position + camCF.LookVector)
                end
            end)
        end

        Section_PlayersTab_Fly:AddToggle("Toggle_EnableFly", {
            Title = "Fly",
            Description = "Terbang bebas dengan kontrol native Roblox via Joystick HP atau WASD dan arah kamera",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                FlyConfig.Enabled = val
                if val then
                    StartFly()
                    NotifySuccess("Fly", "Fly Mode Aktif! (Speed: " .. FlyConfig.Speed .. ")")
                else
                    StopFly()
                    NotifyInfo("Fly", "Fly Mode Dimatikan.")
                end
            end
        })

        Section_PlayersTab_Fly:AddSlider("Slider_FlySpeed", {
            Title = "Fly Speed",
            Min = 10,
            Max = 300,
            Default = 50,
            Rounding = 0,
            Callback = function(val)
                FlyConfig.Speed = val
            end
        })

        Section_PlayersTab_Fly:AddToggle("Toggle_FlyNoclip", {
            Title = "Fly Noclip",
            Description = "Menembus objek / dinding saat sedang terbang",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                FlyConfig.Noclip = val
                if FlyConfig.Enabled and val then
                    if not flyNoclipConn then
                        flyNoclipConn = RunService.Stepped:Connect(function()
                            if not FlyConfig.Enabled or not FlyConfig.Noclip then return end
                            local c = LocalPlayer.Character
                            if c then
                                for _, part in ipairs(c:GetDescendants()) do
                                    if part:IsA("BasePart") and part.CanCollide then
                                        part.CanCollide = false
                                    end
                                end
                            end
                        end)
                    end
                elseif not val and LocalPlayer.Character then
                    if flyNoclipConn then pcall(function() flyNoclipConn:Disconnect() end); flyNoclipConn = nil end
                    RestoreCharacterCollision(LocalPlayer.Character)
                end
            end
        })

        local Section_PlayersTab_3 = PlayersTab:AddSection("Custom Name", "rbxassetid://10747373176")

local FakeName = "discord.gg/quantum"
local FakeLevel = "MAX"
local ScriptName = "Quantum | ID"
local HideStatsEnabled = false

local OriginalTexts = {}
local ActiveGradientThreads = {}

local function getLocalOverhead()
    local character = LocalPlayer.Character
    if not character then return nil end
    local head = character:FindFirstChild("Head")
    local overhead = (head and head:FindFirstChild("Overhead"))
        or (character:FindFirstChild("HumanoidRootPart") and character.HumanoidRootPart:FindFirstChild("Overhead"))
        or character:FindFirstChild("Overhead", true)
    if overhead and overhead:IsA("BillboardGui") then
        return overhead
    end
    return nil
end

local function createMovingGradient(label)
    if not label or not label:IsA("TextLabel") then return end
    local oldGradient = label:FindFirstChild("ShimmerGradient")
    if oldGradient then oldGradient:Destroy() end
    local gradient = Instance.new("UIGradient")
    gradient.Name = "ShimmerGradient"
    gradient.Parent = label
    local colorKeypoints = {}
    local basePattern = {
        {0.00, Color3.fromRGB(35, 40, 55)},
        {0.10, Color3.fromRGB(95, 110, 135)},
        {0.20, Color3.fromRGB(185, 200, 220)},
        {0.30, Color3.fromRGB(255, 255, 255)},
        {0.40, Color3.fromRGB(185, 200, 220)},
        {0.50, Color3.fromRGB(95, 110, 135)},
        {0.60, Color3.fromRGB(35, 40, 55)},
        {0.70, Color3.fromRGB(95, 110, 135)},
        {0.80, Color3.fromRGB(185, 200, 220)},
        {0.90, Color3.fromRGB(255, 255, 255)},
        {1.00, Color3.fromRGB(35, 40, 55)},
    }
    for _, data in ipairs(basePattern) do
        table.insert(colorKeypoints, ColorSequenceKeypoint.new(data[1], data[2]))
    end
    gradient.Color = ColorSequence.new(colorKeypoints)
    local threadId = tostring(label)
    ActiveGradientThreads[threadId] = true
    task.spawn(function()
        local offset = 0
        while label and label.Parent and ActiveGradientThreads[threadId] do
            offset = offset + 0.015
            if offset >= 1 then offset = 0 end
            gradient.Offset = Vector2.new(offset, 0)
            task.wait(0.02)
        end
        ActiveGradientThreads[threadId] = nil
    end)
    return gradient
end

local function createScriptNameLabel(nameLabel, billboard)
    if not nameLabel or not billboard then return end
    local existingFrame = billboard:FindFirstChild("NodeXFrame")
    if existingFrame then return existingFrame end
    local nameFrame = nameLabel.Parent
    if not nameFrame or not nameFrame:IsA("Frame") then return end

    local tagFrame = Instance.new("Frame")
    tagFrame.Name = "NodeXFrame"
    tagFrame.Size = nameFrame.Size
    tagFrame.BackgroundTransparency = 1
    if billboard:FindFirstChildWhichIsA("UIListLayout") then
        tagFrame.LayoutOrder = -10
    else
        local origPos = nameFrame.Position
        tagFrame.Position = UDim2.new(origPos.X.Scale, origPos.X.Offset, origPos.Y.Scale - 0.25, origPos.Y.Offset)
    end
    tagFrame.Parent = billboard

    local scriptLabel = nameLabel:Clone()
    scriptLabel.Name = "NodeXLabel"
    for _, child in ipairs(scriptLabel:GetChildren()) do
        if child.Name == "Badges" or child:IsA("TextLabel") then
            child:Destroy()
        end
    end
    scriptLabel.RichText = false
    scriptLabel.Text = ScriptName
    scriptLabel.TextScaled = true
    scriptLabel.Font = Enum.Font.GothamBold
    scriptLabel.TextStrokeTransparency = 0.5
    scriptLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    scriptLabel.Parent = tagFrame
    createMovingGradient(scriptLabel)
    return tagFrame
end

local function removeAllScriptNames()
    for threadId, _ in pairs(ActiveGradientThreads) do
        ActiveGradientThreads[threadId] = nil
    end
    local overhead = getLocalOverhead()
    if not overhead then return end
    local tagFrame = overhead:FindFirstChild("NodeXFrame")
    if tagFrame then
        tagFrame:Destroy()
    end
end

local function updateStats()
    if not HideStatsEnabled then
        removeAllScriptNames()
        return
    end
    local overhead = getLocalOverhead()
    if not overhead then return end

    for _, obj in ipairs(overhead:GetDescendants()) do
        if obj:IsA("TextLabel") and obj.Name ~= "NodeXLabel" then
            local fullPath = obj:GetFullName()
            if not OriginalTexts[fullPath] then
                OriginalTexts[fullPath] = obj.Text
            end
            local originalText = OriginalTexts[fullPath]
            if originalText and originalText ~= "" then
                if obj.Name == "Header" then
                    if not overhead:FindFirstChild("NodeXFrame") then
                        createScriptNameLabel(obj, overhead)
                    end
                    obj.Text = FakeName
                    local badges = obj:FindFirstChild("Badges")
                    if badges and badges:IsA("TextLabel") then
                        local bPath = badges:GetFullName()
                        if not OriginalTexts[bPath] then
                            OriginalTexts[bPath] = badges.Text
                        end
                        local origBadge = OriginalTexts[bPath]
                        if origBadge and origBadge ~= "" then
                            badges.Text = string.gsub(origBadge, "(<font[^>]*>)(.-)(</font>)", "%1" .. FakeName .. "%3")
                        end
                    end
                elseif obj.Name == "Badges" and obj.Parent and obj.Parent.Name == "Header" then
                    obj.Text = string.gsub(originalText, "(<font[^>]*>)(.-)(</font>)", "%1" .. FakeName .. "%3")
                elseif string.find(string.lower(originalText), "lvl")
                    or (obj.Parent and obj.Parent.Name == "LevelContainer") then
                    if string.find(string.lower(FakeLevel), "lvl") then
                        obj.Text = FakeLevel
                    elseif string.find(originalText, "[%d,]+") then
                        obj.Text = string.gsub(originalText, "[%d,]+", FakeLevel, 1)
                    else
                        obj.Text = "Lvl: " .. FakeLevel
                    end
                end
            end
        end
    end
end

local updateLoopActive = false
local hideIdentityCharConn = nil
local function startUpdateLoop()
    if updateLoopActive then return end
    updateLoopActive = true
    task.spawn(function()
        while updateLoopActive and HideStatsEnabled and task.wait(0.2) do
            updateStats()
        end
        updateLoopActive = false
    end)
end

local function stopUpdateLoop()
    updateLoopActive = false
    if hideIdentityCharConn then
        pcall(function() hideIdentityCharConn:Disconnect() end)
        hideIdentityCharConn = nil
    end
end

local function onCharacterAdded(char)
    task.wait(0.5)
    if HideStatsEnabled then updateStats() end
end

Section_PlayersTab_3:AddInput("HideNameInput", {
    Title = "Hide Name",
    Description = "Nama samaran yang akan muncul di atas kepala.",
    Placeholder = "Input Name",
    Default = FakeName,
    Callback = function(value)
        FakeName = value
        if HideStatsEnabled then updateStats() end
    end,
    Finished = true
})

Section_PlayersTab_3:AddInput("HideLevelInput", {
    Title = "Hide Level",
    Description = "Level samaran seperti 100 atau Max",
    Placeholder = "Input Level",
    Default = FakeLevel,
    Callback = function(value)
        FakeLevel = value
        if HideStatsEnabled then updateStats() end
    end,
    Finished = true
})

Section_PlayersTab_3:AddToggle("HideIdentityToggle", {
    Title = "Hide Identity",
    Description = "Aktifkan untuk mengganti nama & level, serta menambahkan label script.",
    Default = false,
    Callback = function(state)
        if not _uiReady then return end
        HideStatsEnabled = state
        if state then
            OriginalTexts = {}
            if not hideIdentityCharConn then
                hideIdentityCharConn = LocalPlayer.CharacterAdded:Connect(onCharacterAdded)
            end
            startUpdateLoop()
            updateStats()
        else
            stopUpdateLoop()
            local overhead = getLocalOverhead()
            if overhead then
                for _, obj in ipairs(overhead:GetDescendants()) do
                    if obj:IsA("TextLabel") then
                        local orig = OriginalTexts[obj:GetFullName()]
                        if orig then
                            obj.Text = orig
                        end
                    end
                end
            end
            OriginalTexts = {}
            removeAllScriptNames()
        end
    end
})

local Section_FakeAvatar = PlayersTab:AddSection("Fake Avatar", "rbxassetid://10747373176")

Section_FakeAvatar:AddParagraph({
    Title = "Status",
    Content = "Pilih avatar, lalu aktifkan toggle."
})

local FakeAvatarEnabled = false
local SelectedFakeAva = nil

local function LoadAsetKeKarakter(appearance, character, head)
    local items = appearance:GetChildren()

    local function ApplyMesh(obj)
        if obj:IsA("CharacterMesh") or obj:IsA("BodyColors") or obj:IsA("Shirt") or obj:IsA("Pants") then
            local existing = character:FindFirstChild(obj.Name)
            if existing and existing.ClassName == obj.ClassName then existing:Destroy() end
            obj:Clone().Parent = character
        end
    end

    for _, item in pairs(items) do
        if item:IsA("Folder") or item:IsA("Model") then
            for _, subItem in pairs(item:GetChildren()) do
                ApplyMesh(subItem)
            end
        else
            ApplyMesh(item)
        end
    end

    for _, item in pairs(items) do
        if item:IsA("SpecialMesh") and head then
            local targetMesh = head:FindFirstChildOfClass("SpecialMesh") or Instance.new("SpecialMesh", head)
            targetMesh.MeshType = Enum.MeshType.FileMesh
            targetMesh.MeshId = item.MeshId
            targetMesh.TextureId = item.TextureId
        elseif item:IsA("Decal") and item.Name == "face" and head then
            if head:FindFirstChild("face") then head.face:Destroy() end
            item:Clone().Parent = head
        end
    end

    for _, item in pairs(items) do
        if item:IsA("Accessory") then
            local clone = item:Clone()
            local handle = clone:FindFirstChild("Handle")
            if handle then
                local att = handle:FindFirstChildOfClass("Attachment")
                if att then
                    local targetAtt = character:FindFirstChild(att.Name, true)
                    if targetAtt then
                        local weld = Instance.new("Weld")
                        weld.Part0 = handle
                        weld.Part1 = targetAtt.Parent
                        weld.C0 = att.CFrame
                        weld.C1 = targetAtt.CFrame
                        weld.Parent = handle
                    end
                end
                handle.CanCollide = false
                handle.Massless = true
                clone.Parent = character
            end
        end
    end
end

local function ApplyFakeAvaAppearance()
    print("[FakeAvatar] ApplyFakeAvaAppearance called")
    local character = LocalPlayer.Character
    if not character then
        Fluent:Notify({ Title = "Fake Avatar", Content = "Karakter tidak ditemukan!", Duration = 3 })
        return
    end
    if not SelectedFakeAva then
        Fluent:Notify({ Title = "Fake Avatar", Content = "Pilih avatar dulu dari dropdown!", Duration = 3 })
        return
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        Fluent:Notify({ Title = "Fake Avatar", Content = "Humanoid tidak ditemukan!", Duration = 3 })
        return
    end

    print("[FakeAvatar] Selected UserId:", SelectedFakeAva)

    task.spawn(function()
        local success, appearance = pcall(function()
            return game:GetService("Players"):GetCharacterAppearanceAsync(SelectedFakeAva)
        end)

        if not success or not appearance then
            Fluent:Notify({ Title = "Fake Avatar", Content = "Gagal load avatar (ID: " .. tostring(SelectedFakeAva) .. ")", Duration = 3 })
            print("[FakeAvatar] Error loading appearance")
            return
        end

        print("[FakeAvatar] Appearance loaded successfully")

        for _, obj in pairs(character:GetChildren()) do
            if obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants")
            or obj:IsA("BodyColors") or obj:IsA("CharacterMesh") or obj:IsA("ShirtGraphic") then
                obj:Destroy()
            end
        end

        local head = character:FindFirstChild("Head")
        if head then
            for _, hObj in pairs(head:GetChildren()) do
                if hObj:IsA("SpecialMesh") or hObj:IsA("Decal") then hObj:Destroy() end
            end
            local m = Instance.new("SpecialMesh", head)
            m.MeshType = Enum.MeshType.Head
            m.Scale = Vector3.new(1, 1, 1)
        end

        local scaleDefaults = {
            BodyDepthScale = 1, BodyHeightScale = 1, BodyWidthScale = 1,
            HeadScale = 1, BodyTypeScale = 0, BodyProportionScale = 0,
        }
        for scaleName, val in pairs(scaleDefaults) do
            local s = humanoid:FindFirstChild(scaleName)
            if s then s.Value = val end
        end

        task.wait(0.1)
        LoadAsetKeKarakter(appearance, character, head)

        pcall(function()
            local info = game:GetService("Players"):GetCharacterAppearanceInfoAsync(SelectedFakeAva)
            if head and info.assets then
                for _, asset in pairs(info.assets) do
                    if asset.assetType.name == "Face" then
                        if head:FindFirstChild("face") then head.face:Destroy() end
                        local f = Instance.new("Decal", head)
                        f.Name = "face"
                        f.Texture = "rbxassetid://"..asset.id
                        break
                    end
                end
            end
        end)

        pcall(function()
            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            task.wait(0.1)
            humanoid:ChangeState(Enum.HumanoidStateType.Running)
        end)

        Fluent:Notify({ Title = "Fake Avatar", Content = "Avatar berhasil diganti!", Duration = 3 })
        print("[FakeAvatar] Appearance applied successfully")
    end)
end

local avatarOptions = {
    "Self Avatar", "Random 1", "Random 2", "Random 3", "Random 4", "Random 5",
    "Random 6", "Random 7", "WoozyNate", "Nicholas", "yvlyf", "traevp", "J0LLY",
    "LucashDev", "CEOofIsaac", "Stealthy", "Wildes", "Talon", "Relukt",
    "Sammy", "Diesel", "S4ans03", "Aura", "iJava", "White Guy",
    "Purple King", "Kachaaaa Gay", "Mpruyyy"
}
local avatarIds = {
    ["Self Avatar"] = LocalPlayer.UserId,
    ["Random 1"] = 2888298851,
    ["Random 2"] = 10074747755,
    ["Random 3"] = 5209567453,
    ["Random 4"] = 8991982843,
    ["Random 5"] = 5796319029,
    ["Random 6"] = 9744452117,
    ["Random 7"] = 8476755006,
    ["WoozyNate"] = 146089324,
    ["Nicholas"] = 909635,
    ["yvlyf"] = 181751703,
    ["traevp"] = 471607078,
    ["J0LLY"] = 1073847038,
    ["LucashDev"] = 2525651744,
    ["CEOofIsaac"] = 63238912,
    ["Stealthy"] = 56602747,
    ["Wildes"] = 40397833,
    ["Talon"] = 75974130,
    ["Relukt"] = 65042011,
    ["Sammy"] = 2678001507,
    ["Diesel"] = 9123921576,
    ["S4ans03"] = 35439794,
    ["Aura"] = 2275806428,
    ["iJava"] = 276557820,
    ["White Guy"] = 8843268357,
    ["Purple King"] = 9070758608,
    ["Kachaaaa Gay"] = 8956318334,
    ["Mpruyyy"] = 8340163775
}

Section_FakeAvatar:AddDropdown("FakeAvatar_Dropdown", {
    Title = "Select Avatar",
    Values = avatarOptions,
    Default = "Self Avatar",
    Callback = function(option)
        SelectedFakeAva = avatarIds[option]
        Fluent:Notify({ Title = "Fake Avatar", Content = "Avatar dipilih: " .. option, Duration = 2 })
        print("[FakeAvatar] Selected:", option, "ID:", SelectedFakeAva)
        if FakeAvatarEnabled then
            ApplyFakeAvaAppearance()
        end
    end
})

Section_FakeAvatar:AddToggle("FakeAvatar_Toggle", {
    Title = "Fake Avatar",
    Default = false,
    Callback = function(state)
        if not _uiReady then return end
        FakeAvatarEnabled = state
        print("[FakeAvatar] Toggle state:", state)
        if state then
            if not SelectedFakeAva then
                Fluent:Notify({ Title = "Fake Avatar", Content = "Pilih avatar dulu dari dropdown!", Duration = 3 })
                FakeAvatarEnabled = false
                return
            end
            ApplyFakeAvaAppearance()
        else
            Fluent:Notify({ Title = "Fake Avatar", Content = "Fake Avatar dinonaktifkan.", Duration = 2 })
        end
    end
})

        local Section_PlayersTab_6 = PlayersTab:AddSection("Skin Animation", "rbxassetid://10747373176")
        local customSkinNames = {"Eclipse","HolyTrident","SoulScythe","OceanicHarpoon","BinaryEdge","Vanquisher","KrampusScythe","BanHammer","CorruptionEdge","PrincessParasol"}
        local skinDropdownValues = customSkinNames
        Section_PlayersTab_6:AddDropdown("Dropdown_PilihCustomSkin", { Title = "Select Skin", Values = skinDropdownValues, Default = skinDropdownValues[1],  Callback = function(val) SkinAnimation.SwitchSkin(val) end, Multi = false })
        Section_PlayersTab_6:AddToggle("Toggle_EnableCustomSkinAnimation", { Title = "Custom Skin", Default = false, Callback = function(val) if not _uiReady then return end; if val then SkinAnimation.Enable() else SkinAnimation.Disable() end end })

        local Section_PlayersTab_7 = PlayersTab:AddSection("Aura Visual", "rbxassetid://10747373176")

        local localAura = nil
        local localAuraName = nil
        local auraCharConn = nil
        local availableAuras = {}
        local auraDropdownRef = nil

        local function scanAuras()
            availableAuras = {}
            local aurasFolder = ReplicatedStorage:FindFirstChild("Assets")
            aurasFolder = aurasFolder and aurasFolder:FindFirstChild("Auras")
            if aurasFolder then
                for _, aura in ipairs(aurasFolder:GetChildren()) do
                    table.insert(availableAuras, aura.Name)
                end
            end
            table.sort(availableAuras)
            return availableAuras
        end

        local function applyLocalAura(auraName)
            if localAura then
                if type(localAura) == "table" then
                    for _, inst in ipairs(localAura) do pcall(function() inst:Destroy() end) end
                else
                    pcall(function() localAura:Destroy() end)
                end
                localAura = nil
            end
            if not auraName or auraName == "" then return end
            pcall(function()
                local aurasFolder = ReplicatedStorage:FindFirstChild("Assets")
                aurasFolder = aurasFolder and aurasFolder:FindFirstChild("Auras")
                if not aurasFolder then warn("[Aura] ReplicatedStorage.Assets.Auras not found") return end
                local template = aurasFolder:FindFirstChild(auraName)
                if not template then warn("[Aura] Aura not found: " .. tostring(auraName)) return end
                local char = LocalPlayer.Character
                if not char then return end
                local instances = {}
                for _, child in ipairs(template:GetChildren()) do
                    if child.Name == "AttachTo" then
                        local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
                        if torso then
                            local clone = child:Clone()
                            if clone:IsA("BasePart") then
                                clone.Transparency = 1
                                clone.CanCollide = false
                                clone.CanTouch = false
                                clone.CastShadow = false
                                clone.Massless = true
                            end
                            local weld = Instance.new("Weld")
                            weld.Part0 = clone
                            weld.Part1 = torso
                            weld.Parent = clone
                            clone.Parent = char
                            table.insert(instances, clone)
                        end
                    else
                        local charPart = char:FindFirstChild(child.Name)
                        if charPart then
                            for _, fx in ipairs(child:GetChildren()) do
                                local clone = fx:Clone()
                                clone.Parent = charPart
                                table.insert(instances, clone)
                            end
                        end
                    end
                end
                if #instances > 0 then
                    localAura = instances
                    NotifySuccess("Aura", "Applied: " .. auraName)
                else
                    NotifyWarning("Aura", "Template had no applicable children: " .. auraName)
                end
            end)
        end

        local function removeLocalAura()
            if auraCharConn then
                pcall(function() auraCharConn:Disconnect() end)
                auraCharConn = nil
            end
            if localAura then
                if type(localAura) == "table" then
                    for _, inst in ipairs(localAura) do pcall(function() inst:Destroy() end) end
                else
                    pcall(function() localAura:Destroy() end)
                end
                localAura = nil
                localAuraName = nil
                NotifyInfo("Aura", "Aura removed!")
            else
                NotifyWarning("Aura", "No aura is currently active.")
            end
        end

        local function ensureAuraCharConn()
            if auraCharConn then return end
            auraCharConn = LocalPlayer.CharacterAdded:Connect(function()
                task.delay(1, function()
                    if localAuraName then applyLocalAura(localAuraName) end
                end)
            end)
        end

        local auraDropdownValues = {"-- Refresh dulu --"}
        auraDropdownRef = Section_PlayersTab_7:AddDropdown("Dropdown_PilihAura", {
            Title = "Select Aura",
            Description = "Klik Refresh untuk scan aura dari game",
            Values = auraDropdownValues,
            Default = auraDropdownValues[1],

            Callback = function(val)
                if val ~= "-- Refresh dulu --" and val ~= "Tidak ada aura" then
                    _G.SelectedAuraName = val
                    NotifyInfo("Aura", "Selected: " .. val)
                end
            end, Multi = false
        })

        Section_PlayersTab_7:AddButton({
            Title = "Refresh Auras",
            Description = "Scan semua aura di ReplicatedStorage.Assets.Auras",
            Callback = function()
                local auras = scanAuras()
                if #auras == 0 then
                    NotifyWarning("Aura", "Tidak ada aura ditemukan! Pastikan di game yang benar.")
                    local emptyValues = {{ Title = "Tidak ada aura", Icon = "rbxassetid://10747383819" }}
                    pcall(function() if auraDropdownRef and auraDropdownRef.SetValues then auraDropdownRef:SetValues({"Tidak ada aura"}); auraDropdownRef:SetValue("Tidak ada aura") end end)
                    return
                end
                local newValues = {}
                for _, name in ipairs(auras) do
                    table.insert(newValues, { Title = name, Icon = "rbxassetid://10734966248" })
                end
                pcall(function() if auraDropdownRef and auraDropdownRef.SetValues then auraDropdownRef:SetValues(auras); auraDropdownRef:SetValue(auras[1]) end end)
                NotifySuccess("Aura", "Ditemukan " .. #auras .. " aura! Pilih dari dropdown.")
            end
        })

        Section_PlayersTab_7:AddButton({
            Title = "Apply Aura",
            Description = "Pasang aura yang dipilih ke karakter, Client-Side Only",
            Callback = function()
                if not _G.SelectedAuraName or _G.SelectedAuraName == "" then
                    NotifyError("Aura", "Pilih aura dulu dari dropdown!")
                    return
                end
                localAuraName = _G.SelectedAuraName
                ensureAuraCharConn()
                applyLocalAura(localAuraName)
            end
        })

        Section_PlayersTab_7:AddButton({
            Title = "Remove Aura",
            Description = "Hapus aura yang sedang aktif",
            Callback = function()
                removeLocalAura()
            end
        })

        local Section_PlayersTab_8 = PlayersTab:AddSection("Player Teleport", "rbxassetid://10747373176")
        local selectedPlayerInPlayersTab = nil
        local playersTabDropdownRef = nil
        local pMapPlayersTab = {}

        local function getPlayerListPlayersTab()
            local list = {}
            local map = {}
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer then
                    local label = p.DisplayName .. " (@" .. p.Name .. ")"
                    table.insert(list, label)
                    map[label] = p
                    map[p.Name] = p
                    map[p.DisplayName] = p
                end
            end
            table.sort(list)
            if #list == 0 then
                table.insert(list, "Tidak ada player lain")
            end
            return list, map
        end

        local pListPlayersTab
        pListPlayersTab, pMapPlayersTab = getPlayerListPlayersTab()
        selectedPlayerInPlayersTab = pListPlayersTab[1]

        local function refreshPlayersTabDropdown()
            local newList, newMap = getPlayerListPlayersTab()
            pListPlayersTab = newList
            pMapPlayersTab = newMap
            if playersTabDropdownRef and playersTabDropdownRef.SetValues then
                pcall(function()
                    playersTabDropdownRef:SetValues(pListPlayersTab)
                    if not pMapPlayersTab[selectedPlayerInPlayersTab] then
                        selectedPlayerInPlayersTab = pListPlayersTab[1]
                        playersTabDropdownRef:SetValue(selectedPlayerInPlayersTab)
                    end
                end)
            end
        end

        playersTabDropdownRef = Section_PlayersTab_8:AddDropdown("Dropdown_PilihPlayer_PlayersTab", {
            Title = "Select Player",
            Values = pListPlayersTab,
            Default = pListPlayersTab[1],
            Callback = function(val)
                selectedPlayerInPlayersTab = val
            end,
            Multi = false
        })

        Section_PlayersTab_8:AddButton({
            Title = "Teleport to Player",
            Description = "Teleport langsung ke samping player yang dipilih",
            Callback = function()
                if not selectedPlayerInPlayersTab or selectedPlayerInPlayersTab == "Tidak ada player lain" then
                    NotifyError("Teleport", "Pilih player yang valid!")
                    return
                end

                local targetPlayer = pMapPlayersTab[selectedPlayerInPlayersTab]
                if not targetPlayer then
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer and (p.Name == selectedPlayerInPlayersTab or p.DisplayName == selectedPlayerInPlayersTab or selectedPlayerInPlayersTab:find(p.Name, 1, true)) then
                            targetPlayer = p
                            break
                        end
                    end
                end

                if not targetPlayer then
                    NotifyError("Teleport", "Player tidak ditemukan di server!")
                    refreshPlayersTabDropdown()
                    return
                end

                local targetChar = targetPlayer.Character
                if not targetChar then
                    NotifyError("Teleport", "Character " .. targetPlayer.DisplayName .. " belum spawn!")
                    return
                end

                local targetPart = targetChar:FindFirstChild("HumanoidRootPart") or targetChar.PrimaryPart or targetChar:FindFirstChild("Head") or targetChar:FindFirstChild("UpperTorso") or targetChar:FindFirstChild("Torso") or targetChar:FindFirstChildWhichIsA("BasePart")

                if not targetPart then
                    NotifyError("Teleport", "Target part tidak ditemukan!")
                    return
                end

                local hrp = getHRP()
                if not hrp then
                    NotifyError("Teleport", "HumanoidRootPart kamu tidak ditemukan!")
                    return
                end

                local targetCF = targetPart.CFrame * CFrame.new(0, 2, 3)
                local ok = TeleportTo(targetCF)
                if not ok then
                    pcall(function()
                        hrp.CFrame = targetCF
                    end)
                end

                NotifySuccess("Teleport", "Teleported to " .. targetPlayer.DisplayName .. " (@" .. targetPlayer.Name .. ")!")
            end
        })

        Section_PlayersTab_8:AddButton({
            Title = "Refresh Players",
            Description = "Update daftar player di dalam server",
            Callback = function()
                refreshPlayersTabDropdown()
                NotifyInfo("Teleport", "Daftar player diperbarui!")
            end
        })

        Players.PlayerAdded:Connect(function()
            task.wait(0.5)
            refreshPlayersTabDropdown()
        end)

        Players.PlayerRemoving:Connect(function()
            task.wait(0.5)
            refreshPlayersTabDropdown()
        end)
    end)
end

if PlayersTab then
    pcall(function()
        local Section_PlayersTab_RodSkin = PlayersTab:AddSection("Visual Rod Skin", "rbxassetid://10747373176")

        local PAID_SKIN_LIST = {
            "Celestial Scythe",
            "Voidspire Rod",
            "Withering Rod",
            "Element Rod",
            "Diamond Rod",
            "Ghostfin Rod",
            "Eclipse Katana",
            "Dark Matter Scythe",
            "Divine Judgement",
            "Voidborn Keris",
            "Scarlet Executioner",
            "Riftthorn Reaper",
            "Solar Flare",
            "Spellbound Cauldron",
        }

        local RodSkinState = {
            Enabled = false,
            SelectedSkin = PAID_SKIN_LIST[1],
            MatchSkinAnim = true,
            AnimStyle = "Auto",
            Status = "Idle",
            Clone = nil,
            HiddenParts = {},
            HiddenFX = {},
            LoopThread = nil,
            CharConn = nil,
            CollConn = nil,
            LastInHand = nil,
            LastAppliedSkin = nil,
            LastVM = nil,
            AnimModule = nil,
            IdleTrack = nil,
            IdleStyle = nil,
            AnimConn = nil,
            AnimHumanoid = nil,
            ActionById = nil,
            HookGuard = false,
        }

        local RodSkinParagraph = Section_PlayersTab_RodSkin:AddParagraph({
            Title = "Visual Skin Status",
            Content = "Selected Skin : " .. RodSkinState.SelectedSkin .. "\nActive        : OFF\nStatus        : Idle"
        })

        local function updateRodSkinUI(statusText)
            if statusText then RodSkinState.Status = statusText end
            pcall(function()
                SafeUpdateParagraph(RodSkinParagraph, string.format(
                    "Selected Skin : %s\nActive        : %s\nStatus        : %s",
                    tostring(RodSkinState.SelectedSkin),
                    RodSkinState.Enabled and "ON" or "OFF",
                    tostring(RodSkinState.Status)
                ))
            end)
        end

        local function collectAvailableRodSkins()
            local seen, list = {}, {}
            local function addName(n)
                if type(n) == "string" and n ~= "" and not seen[n] then
                    seen[n] = true
                    table.insert(list, n)
                end
            end

            local mdMod = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("ModelDownloader")
            local coll = mdMod and mdMod:FindFirstChild("Collection")
            local rodsColl = coll and coll:FindFirstChild("Fishing Rods")
            if rodsColl then
                for _, ch in ipairs(rodsColl:GetChildren()) do
                    addName(ch.Name)
                end
            end

            local assets = ReplicatedStorage:FindFirstChild("Assets")
            local fr1 = assets and assets:FindFirstChild("FakeRig1")
            if fr1 and fr1:FindFirstChild("Celestial Scythe") then
                addName("Celestial Scythe")
            end

            for _, n in ipairs(PAID_SKIN_LIST) do addName(n) end
            return list
        end

        local function getSkinItemData(skinName)
            local found = nil
            if ItemUtility and type(ItemUtility.GetItemDataFromItemType) == "function" then
                pcall(function()
                    found = ItemUtility.GetItemDataFromItemType("Fishing Rods", skinName)
                end)
            end
            return type(found) == "table" and found or nil
        end

        local function fetchSkinModelTemplate(skinName, itemData)
            if skinName == "Celestial Scythe" then
                local assets = ReplicatedStorage:FindFirstChild("Assets")
                local fr1 = assets and assets:FindFirstChild("FakeRig1")
                local cs = fr1 and fr1:FindFirstChild("Celestial Scythe")
                if cs then return cs end
            end

            local modelKey = (itemData and itemData.Data and itemData.Data.OverrideModelName) or skinName
            local mdMod = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("ModelDownloader")
            local coll = mdMod and mdMod:FindFirstChild("Collection")
            local rodsColl = coll and coll:FindFirstChild("Fishing Rods")
            if rodsColl then
                local existing = rodsColl:FindFirstChild(modelKey) or rodsColl:FindFirstChild(skinName)
                if existing then return existing end
            end

            if mdMod and mdMod:IsA("ModuleScript") then
                local mdl = nil
                pcall(function()
                    local ok, MD = pcall(require, mdMod)
                    if ok and type(MD) == "table" and type(MD.GetModel) == "function" then
                        mdl = MD:GetModel("Fishing Rods", skinName, false)
                    end
                end)
                if mdl then return mdl end
            end

            if itemData and itemData.Downloadable then
                local rem = GetServerRemote("RE/ModelDownload") or (net and net:FindFirstChild("RE/ModelDownload"))
                if rem and rem:IsA("RemoteEvent") then
                    pcall(function() rem:FireServer("Fishing Rods", modelKey) end)
                    if rodsColl then
                        local okW, waited = pcall(function() return rodsColl:WaitForChild(modelKey, 2.5) end)
                        if okW and waited then return waited end
                    end
                end
            end
            return nil
        end

        local function restoreRealViewModel()
            for part, origT in pairs(RodSkinState.HiddenParts) do
                if part and part.Parent then
                    pcall(function()
                        part.Transparency = origT
                        part.LocalTransparencyModifier = 0
                    end)
                end
            end
            table.clear(RodSkinState.HiddenParts)

            for fx, origE in pairs(RodSkinState.HiddenFX) do
                if fx and fx.Parent then
                    pcall(function() fx.Enabled = origE end)
                end
            end
            table.clear(RodSkinState.HiddenFX)
        end

        local function clearVisualRodClone()
            if RodSkinState.Clone then
                pcall(function() RodSkinState.Clone:Destroy() end)
                RodSkinState.Clone = nil
            end
            RodSkinState.LastInHand = nil
            RodSkinState.LastAppliedSkin = nil
        end

        local function hideRealViewModel(vm)
            if not vm or not vm.Parent then return end
            for _, d in ipairs(vm:GetDescendants()) do
                if d:IsA("BasePart") then
                    if RodSkinState.HiddenParts[d] == nil then
                        RodSkinState.HiddenParts[d] = d.Transparency
                    end
                    d.Transparency = 1
                    d.LocalTransparencyModifier = 1
                elseif d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") or d:IsA("Light") then
                    if RodSkinState.HiddenFX[d] == nil then
                        RodSkinState.HiddenFX[d] = d.Enabled
                    end
                    d.Enabled = false
                end
            end
        end

        local function detectEquippedRodModel(char)
            if not char then return nil, false end
            local vm = char:FindFirstChild("!!!FISHING_VIEW_MODEL!!!")
            if vm then
                local rightArm = char:FindFirstChild("Right Arm") or char:FindFirstChild("RightHand")
                if rightArm then
                    for _, d in ipairs(rightArm:GetChildren()) do
                        if (d:IsA("Weld") or d:IsA("Motor6D")) and (d.Part0 and d.Part0:IsDescendantOf(vm) or d.Part1 and d.Part1:IsDescendantOf(vm)) then
                            return vm, true
                        end
                    end
                end
                return vm, false
            end

            local eqTool = char:FindFirstChild("!!!EQUIPPED_TOOL!!!")
            if eqTool then
                local eqType = nil
                pcall(function()
                    local rep = GetPlayerDataReplion()
                    if rep then eqType = rep:Get("EquippedType") end
                end)
                if eqType == nil or eqType == "Fishing Rods" or eqType == "Fishing Rod" then
                    return eqTool, true
                end
            end

            local tool = char:FindFirstChildOfClass("Tool")
            if tool then
                return tool, true
            end
            return nil, false
        end

        local function resolveLimb(char, attachName)
            if not char then return nil end
            if attachName == "Torso" then
                return char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
            elseif attachName == "Right Arm" or attachName == "RightHand" then
                return char:FindFirstChild("Right Arm") or char:FindFirstChild("RightHand")
            elseif attachName == "Left Arm" or attachName == "LeftHand" then
                return char:FindFirstChild("Left Arm") or char:FindFirstChild("LeftHand")
            end
            return char:FindFirstChild(tostring(attachName)) or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
        end

        local function weldInternalParts(clone, fallbackHandle)
            local alreadyWelded = {}
            for _, d in ipairs(clone:GetDescendants()) do
                if d:IsA("Weld") or d:IsA("WeldConstraint") or d:IsA("Motor6D") then
                    if d.Part0 then alreadyWelded[d.Part0] = true end
                    if d.Part1 then alreadyWelded[d.Part1] = true end
                end
            end
            for _, d in ipairs(clone:GetDescendants()) do
                if d:IsA("LuaSourceContainer") or d:IsA("ProximityPrompt") then
                    d:Destroy()
                elseif d:IsA("BasePart") then
                    d.Anchored = false
                    d.CanCollide = false
                    d.CanTouch = false
                    d.CanQuery = false
                    d.Massless = true
                    if fallbackHandle and d ~= fallbackHandle and not alreadyWelded[d] then
                        local wc = Instance.new("WeldConstraint")
                        wc.Part0 = fallbackHandle
                        wc.Part1 = d
                        wc.Parent = fallbackHandle
                    end
                end
            end
        end

        local function attachVisualRodSkin(skinName, inHand)
            local char = LocalPlayer and LocalPlayer.Character
            if not char then return false end

            local itemData = getSkinItemData(skinName)
            updateRodSkinUI("Loading " .. skinName .. "...")
            local template = fetchSkinModelTemplate(skinName, itemData)
            if not template then
                RodSkinState.LastAppliedSkin = skinName
                RodSkinState.LastInHand = inHand
                updateRodSkinUI("Locked on Server - Only cached or Downloadable rods work")
                NotifyWarning("Visual Rod Skin", skinName .. " dikunci di ServerStorage (pakai Celestial Scythe / Voidspire / skin yang ter-cache di server).")
                return false
            end

            clearVisualRodClone()

            local clone = template:Clone()
            clone.Name = "QH_VisualRodSkin"
            local primaryHandle = clone:FindFirstChild("Handle") or clone.PrimaryPart or clone:FindFirstChildWhichIsA("BasePart", true)
            if not primaryHandle then
                clone:Destroy()
                updateRodSkinUI("Invalid model")
                return false
            end

            weldInternalParts(clone, primaryHandle)

            if itemData and type(itemData.DualWield) == "table" and #itemData.DualWield > 0 then
                for _, dw in ipairs(itemData.DualWield) do
                    local handle = (dw.HandleName and clone:FindFirstChild(dw.HandleName, true)) or primaryHandle
                    local limb = resolveLimb(char, dw.AttachTo or "Torso")
                    if handle and handle:IsA("BasePart") and limb then
                        local w = Instance.new("Weld")
                        w.Name = "QH_SkinWeld"
                        if dw.AttachTo == "Torso" then
                            w.Part0 = handle
                            w.Part1 = limb
                            if inHand and typeof(dw.GripC0) == "CFrame" then
                                w.C0 = dw.GripC0
                                w.C1 = typeof(dw.GripC1) == "CFrame" and dw.GripC1 or CFrame.identity
                            else
                                local oc0 = typeof(dw.OverrideC0) == "Vector3" and CFrame.new(dw.OverrideC0) or CFrame.new(0, 0, -0.65)
                                local orot = typeof(dw.OverrideROT) == "CFrame" and dw.OverrideROT or CFrame.identity
                                w.C0 = oc0 * orot
                                w.C1 = CFrame.identity
                            end
                        else
                            if inHand then
                                w.Part0 = limb
                                w.Part1 = handle
                                w.C0 = typeof(dw.GripC0) == "CFrame" and dw.GripC0 or CFrame.new(0, -1, 0)
                                w.C1 = typeof(dw.GripC1) == "CFrame" and dw.GripC1 or CFrame.identity
                            else
                                local torso = resolveLimb(char, "Torso")
                                if torso then
                                    w.Part0 = handle
                                    w.Part1 = torso
                                    w.C0 = CFrame.new(0, 2.5, 0.7) * CFrame.fromOrientation(0, math.pi, -math.pi / 4)
                                    w.C1 = CFrame.identity
                                end
                            end
                        end
                        w.Parent = handle
                    end
                end
            else
                if inHand then
                    local rightLimb = resolveLimb(char, "Right Arm")
                    if rightLimb then
                        local w = Instance.new("Weld")
                        w.Name = "QH_SkinWeld"
                        w.Part0 = rightLimb
                        w.Part1 = primaryHandle
                        w.C0 = (itemData and typeof(itemData.GripC0) == "CFrame")
                            and itemData.GripC0
                            or (CFrame.new(0, -1, 0) * CFrame.fromOrientation(0, math.pi / 2, -math.pi / 2))
                        w.C1 = (itemData and typeof(itemData.GripC1) == "CFrame") and itemData.GripC1 or CFrame.identity
                        w.Parent = primaryHandle
                    end
                else
                    local torso = resolveLimb(char, "Torso")
                    if torso then
                        local w = Instance.new("Weld")
                        w.Name = "QH_SkinWeld"
                        w.Part0 = primaryHandle
                        w.Part1 = torso
                        local oc0 = (itemData and typeof(itemData.OverrideC0) == "Vector3") and CFrame.new(itemData.OverrideC0) or CFrame.new(0, 2.5, 0.7)
                        local orot = (itemData and typeof(itemData.OverrideROT) == "CFrame") and itemData.OverrideROT or CFrame.fromOrientation(0, math.pi, -math.pi / 4)
                        w.C0 = oc0 * orot
                        w.C1 = CFrame.identity
                        w.Parent = primaryHandle
                    end
                end
            end

            clone.Parent = char
            RodSkinState.Clone = clone
            RodSkinState.LastInHand = inHand
            RodSkinState.LastAppliedSkin = skinName
            updateRodSkinUI("Applied " .. skinName .. (inHand and " - Hand" or " - Back"))
            return true
        end

        local ANIM_ACTIONS = {
            "EquipIdle",
            "StartRodCharge",
            "LoopedRodCharge",
            "RodThrow",
            "ReelStart",
            "ReelingIdle",
            "ReelIntermission",
            "FishCaught",
        }

        local function getAnimationsTable()
            if RodSkinState.AnimModule then return RodSkinState.AnimModule end
            pcall(function()
                local mods = ReplicatedStorage:FindFirstChild("Modules")
                local mod = mods and mods:FindFirstChild("Animations")
                if mod and mod:IsA("ModuleScript") then
                    local ok, tbl = pcall(require, mod)
                    if ok and type(tbl) == "table" then
                        RodSkinState.AnimModule = tbl
                    end
                end
            end)
            return RodSkinState.AnimModule
        end

        local function collectAnimStyles()
            local list = { "Auto" }
            local seen = { Auto = true }
            local tbl = getAnimationsTable()
            if type(tbl) == "table" then
                local names = {}
                for k, v in pairs(tbl) do
                    if type(k) == "string" and type(v) == "table" and not v.Disabled then
                        local prefix = k:match("^(.+) %- EquipIdle$")
                        if prefix and not seen[prefix] then
                            seen[prefix] = true
                            table.insert(names, prefix)
                        end
                    end
                end
                table.sort(names)
                for _, n in ipairs(names) do
                    table.insert(list, n)
                end
            end
            return list
        end

        local function ensureActionByIdMap(tbl)
            if RodSkinState.ActionById or type(tbl) ~= "table" then return RodSkinState.ActionById end
            local map = {}
            for k, v in pairs(tbl) do
                if type(k) == "string" and type(v) == "table" then
                    local id = v.AnimationId or (v.Animation and v.Animation.AnimationId)
                    if type(id) == "string" and id ~= "" then
                        for _, act in ipairs(ANIM_ACTIONS) do
                            if k == act or k:sub(-(#act + 3)) == (" - " .. act) then
                                map[id] = act
                                break
                            end
                        end
                    end
                end
            end
            RodSkinState.ActionById = map
            return map
        end

        local function getSkinAnimEntry(tbl, styleName, actionName)
            if type(tbl) ~= "table" or type(styleName) ~= "string" then return nil end
            local key = styleName .. " - " .. actionName
            local e = tbl[key]
            if type(e) == "table" and not e.Disabled then
                local id = e.AnimationId or (e.Animation and e.Animation.AnimationId)
                if type(id) == "string" and id ~= "" then
                    return e, id
                end
            end
            return nil
        end

        local function stopSkinAnimations()
            if RodSkinState.IdleTrack then
                pcall(function() RodSkinState.IdleTrack:Stop(0.1) end)
                pcall(function() RodSkinState.IdleTrack:Destroy() end)
                RodSkinState.IdleTrack = nil
            end
            RodSkinState.IdleStyle = nil
            if RodSkinState.AnimConn then
                pcall(function() RodSkinState.AnimConn:Disconnect() end)
                RodSkinState.AnimConn = nil
            end
            RodSkinState.AnimHumanoid = nil
        end

        local function syncSkinAnimations(char, inHand)
            if not RodSkinState.Enabled or not RodSkinState.MatchSkinAnim or not char then
                stopSkinAnimations()
                return
            end
            local hum = char:FindFirstChildOfClass("Humanoid")
            local animator = hum and (hum:FindFirstChildOfClass("Animator") or hum)
            if not hum or not animator then return end

            local tbl = getAnimationsTable()
            if not tbl then return end
            local idMap = ensureActionByIdMap(tbl)
            local style = (RodSkinState.AnimStyle ~= "Auto" and RodSkinState.AnimStyle) or RodSkinState.SelectedSkin

            if RodSkinState.AnimHumanoid ~= hum then
                if RodSkinState.AnimConn then
                    pcall(function() RodSkinState.AnimConn:Disconnect() end)
                    RodSkinState.AnimConn = nil
                end
                RodSkinState.AnimHumanoid = hum
                RodSkinState.AnimConn = hum.AnimationPlayed:Connect(function(track)
                    if RodSkinState.HookGuard or not RodSkinState.Enabled or not RodSkinState.MatchSkinAnim then return end
                    local animObj = track and track.Animation
                    local tid = animObj and animObj.AnimationId or ""
                    local act = idMap and idMap[tid]
                    if not act then return end
                    local curStyle = (RodSkinState.AnimStyle ~= "Auto" and RodSkinState.AnimStyle) or RodSkinState.SelectedSkin
                    local entry, targetId = getSkinAnimEntry(tbl, curStyle, act)
                    if not entry or targetId == tid then return end
                    pcall(function() track:Stop(0) end)
                    if act == "EquipIdle" then return end
                    pcall(function()
                        RodSkinState.HookGuard = true
                        local animInst = entry.Animation
                        if not animInst then
                            animInst = Instance.new("Animation")
                            animInst.AnimationId = targetId
                        end
                        local repTrack = animator:LoadAnimation(animInst)
                        if repTrack then
                            repTrack.Priority = (act == "RodThrow" or act == "FishCaught") and Enum.AnimationPriority.Action4 or Enum.AnimationPriority.Action3
                            repTrack.Looped = entry.Looped == true
                            repTrack:Play(0.05, 1, tonumber(entry.PlaybackSpeed) or 1)
                        end
                    end)
                    RodSkinState.HookGuard = false
                end)
            end

            if inHand then
                local entry, targetId = getSkinAnimEntry(tbl, style, "EquipIdle")
                if entry and targetId then
                    for _, tr in ipairs(hum:GetPlayingAnimationTracks()) do
                        local tid = tr.Animation and tr.Animation.AnimationId or ""
                        if tid ~= targetId and idMap and idMap[tid] == "EquipIdle" then
                            pcall(function() tr:Stop(0.08) end)
                        end
                    end
                    if not RodSkinState.IdleTrack or not RodSkinState.IdleTrack.IsPlaying or RodSkinState.IdleStyle ~= style then
                        if RodSkinState.IdleTrack then
                            pcall(function() RodSkinState.IdleTrack:Stop(0.08) end)
                            pcall(function() RodSkinState.IdleTrack:Destroy() end)
                            RodSkinState.IdleTrack = nil
                        end
                        pcall(function()
                            RodSkinState.HookGuard = true
                            local animInst = entry.Animation
                            if not animInst then
                                animInst = Instance.new("Animation")
                                animInst.AnimationId = targetId
                            end
                            local tr = animator:LoadAnimation(animInst)
                            if tr then
                                tr.Priority = Enum.AnimationPriority.Action2
                                tr.Looped = true
                                tr:Play(0.12, 1, tonumber(entry.PlaybackSpeed) or 1)
                                RodSkinState.IdleTrack = tr
                                RodSkinState.IdleStyle = style
                            end
                        end)
                        RodSkinState.HookGuard = false
                    end
                elseif RodSkinState.IdleTrack then
                    pcall(function() RodSkinState.IdleTrack:Stop(0.1) end)
                    RodSkinState.IdleTrack = nil
                    RodSkinState.IdleStyle = nil
                end
            else
                if RodSkinState.IdleTrack then
                    pcall(function() RodSkinState.IdleTrack:Stop(0.1) end)
                    pcall(function() RodSkinState.IdleTrack:Destroy() end)
                    RodSkinState.IdleTrack = nil
                    RodSkinState.IdleStyle = nil
                end
            end
        end

        local function stopVisualRodSkin()
            RodSkinState.Enabled = false
            if RodSkinState.LoopThread then
                pcall(task.cancel, RodSkinState.LoopThread)
                RodSkinState.LoopThread = nil
            end
            if RodSkinState.CharConn then
                pcall(function() RodSkinState.CharConn:Disconnect() end)
                RodSkinState.CharConn = nil
            end
            stopSkinAnimations()
            clearVisualRodClone()
            restoreRealViewModel()
            RodSkinState.LastVM = nil
            updateRodSkinUI("Idle")
        end

        local function startVisualRodSkin()
            if RodSkinState.LoopThread then
                pcall(task.cancel, RodSkinState.LoopThread)
                RodSkinState.LoopThread = nil
            end
            RodSkinState.Enabled = true
            RodSkinState.LastVM = nil
            RodSkinState.LastInHand = nil
            RodSkinState.LastAppliedSkin = nil

            RodSkinState.LoopThread = task.spawn(function()
                while RodSkinState.Enabled do
                    local char = LocalPlayer and LocalPlayer.Character
                    local targetModel, inHand = detectEquippedRodModel(char)
                    syncSkinAnimations(char, inHand)
                    if char and targetModel then
                        if targetModel ~= RodSkinState.LastVM then
                            restoreRealViewModel()
                            RodSkinState.LastVM = targetModel
                        end
                        if not RodSkinState.Clone or not RodSkinState.Clone.Parent or RodSkinState.LastInHand ~= inHand or RodSkinState.LastAppliedSkin ~= RodSkinState.SelectedSkin then
                            if RodSkinState.LastAppliedSkin ~= RodSkinState.SelectedSkin or RodSkinState.Clone then
                                if attachVisualRodSkin(RodSkinState.SelectedSkin, inHand) then
                                    hideRealViewModel(targetModel)
                                end
                            elseif RodSkinState.Clone and RodSkinState.Clone.Parent then
                                hideRealViewModel(targetModel)
                            end
                        else
                            hideRealViewModel(targetModel)
                        end
                    elseif char then
                        if (not RodSkinState.Clone or not RodSkinState.Clone.Parent) and RodSkinState.LastAppliedSkin ~= RodSkinState.SelectedSkin then
                            attachVisualRodSkin(RodSkinState.SelectedSkin, false)
                        end
                    end
                    task.wait(0.1)
                end
            end)
        end

        local skinValues = collectAvailableRodSkins()
        local rodSkinDropdown = Section_PlayersTab_RodSkin:AddDropdown("Dropdown_VisualRodSkin", {
            Title = "Select Rod Skin",
            Description = "Choose a cached or downloadable rod skin to preview",
            Values = skinValues,
            Default = skinValues[1],
            Callback = function(val)
                if type(val) == "string" and val ~= "" then
                    RodSkinState.SelectedSkin = val
                    RodSkinState.IdleStyle = nil
                    updateRodSkinUI()
                end
            end,
            Multi = false
        })

        local animStyleValues = collectAnimStyles()
        local animStyleDropdown = Section_PlayersTab_RodSkin:AddDropdown("Dropdown_RodSkinAnimStyle", {
            Title = "Idle & Anim Style",
            Description = "Auto matches selected skin or choose any custom rod stance",
            Values = animStyleValues,
            Default = animStyleValues[1],
            Callback = function(val)
                if type(val) == "string" and val ~= "" then
                    RodSkinState.AnimStyle = val
                    RodSkinState.IdleStyle = nil
                end
            end,
            Multi = false
        })

        Section_PlayersTab_RodSkin:AddToggle("Toggle_MatchSkinIdleAnim", {
            Title = "Match Skin Idle & Anim",
            Description = "Replaces hold idle and cast animations to match chosen skin",
            Default = true,
            Callback = function(val)
                RodSkinState.MatchSkinAnim = val
                if not val then
                    stopSkinAnimations()
                end
            end
        })

        Section_PlayersTab_RodSkin:AddToggle("Toggle_VisualRodSkin", {
            Title = "Enable Visual Rod Skin",
            Description = "Replaces your equipped rod appearance client-side only",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                if val then
                    startVisualRodSkin()
                else
                    stopVisualRodSkin()
                    NotifyInfo("Visual Rod Skin", "Restored original rod appearance.")
                end
            end
        })

        Section_PlayersTab_RodSkin:AddButton({
            Title = "Refresh Skin List",
            Description = "Scan server cache and animation styles for rod skins",
            Callback = function()
                local fresh = collectAvailableRodSkins()
                local freshAnims = collectAnimStyles()
                pcall(function()
                    if rodSkinDropdown and rodSkinDropdown.SetValues then
                        rodSkinDropdown:SetValues(fresh)
                    end
                    if animStyleDropdown and animStyleDropdown.SetValues then
                        animStyleDropdown:SetValues(freshAnims)
                    end
                end)
                NotifySuccess("Visual Rod Skin", "Found " .. tostring(#fresh) .. " models and " .. tostring(#freshAnims - 1) .. " anim styles!")
            end
        })

        task.defer(function()
            pcall(function()
                local mdMod = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("ModelDownloader")
                local coll = mdMod and mdMod:FindFirstChild("Collection")
                local rodsColl = coll and coll:FindFirstChild("Fishing Rods")
                if rodsColl then
                    RodSkinState.CollConn = rodsColl.ChildAdded:Connect(function()
                        task.defer(function()
                            local fresh = collectAvailableRodSkins()
                            pcall(function()
                                if rodSkinDropdown and rodSkinDropdown.SetValues then
                                    rodSkinDropdown:SetValues(fresh)
                                end
                            end)
                        end)
                    end)
                end
            end)
        end)
    end)
end

if KaitunTab then
    pcall(function()
        local Kaitun = {
            Active = false,
            Thread = nil,
            MonitorThread = nil,
            Conns = {},
            Stage = 1,
            StageName = "IDLE",
            Status = "IDLE",
            SubStatus = "Ready",
            ProgressPct = 0,
            TargetGoal = "Element Rod",
            StarterRod = "Carbon Rod",
            AutoEnchant = true,
            AFKAfterComplete = true,
            AFKSpot = "Crystal Depth",
            Stage1Loc = "Fisherman",
            Stage2Loc = "Coral Reefs",
            AutoSell = true,
            SellMethod = "Fish Count",
            SellThreshold = 15,
            SellInterval = 60,
            LastSellTime = 0,
            StartTime = 0,
            DarkOverlay = true,
            SelectedEnchants = {"Leprechaun 2", "Mutation Hunter 2", "Perfection", "Cursed 1"},
            Ghostfin = { Secret = 0, Mythic = 0, RareEpic = 0 },
            Element = { JungleSecret = 0, TempleSecret = 0 },
            SavedUB = nil,
            ActiveRodName = "None",
            ActiveTuningText = "-",
        }
        _G.Kaitun = Kaitun

        local KaitunOverlay = {
            Gui = nil,
            Bg = nil,
            StageBadge = nil,
            GoalLabel = nil,
            ProgressFill = nil,
            CoinsVal = nil,
            RodVal = nil,
            FishVal = nil,
            TimerVal = nil,
            LogLabel = nil,
            Logs = {},
            IsDimmed = true,
        }

        local ROD_RANK_BY_ID = {
            [79] = 10,  -- Luck Rod
            [76] = 15,  -- Carbon Rod
            [85] = 20,  -- Grass Rod
            [77] = 25,  -- Demascus Rod
            [78] = 30,  -- Ice Rod
            [4]  = 40,  -- Lucky Rod
            [80] = 50,  -- Midnight Rod
            [6]  = 55,  -- Steampunk Rod
            [7]  = 60,  -- Chrome Rod
            [255] = 65, -- Flourescent Rod
            [5]  = 70,  -- Astral Rod
            [126] = 75, -- Ares Rod
            [168] = 80, -- Angler Rod
            [256] = 85, -- Hazmat Rod
            [169] = 90, -- Ghostfin Rod
            [258] = 92, -- Bamboo Rod
            [257] = 96, -- Element Rod
        }

        local function Kaitun_AddLog(msg)
            local entry = string.format("<font color='#DCE1E8'>[%s]</font> %s", os.date("%X"), tostring(msg))
            table.insert(KaitunOverlay.Logs, entry)
            if #KaitunOverlay.Logs > 3 then table.remove(KaitunOverlay.Logs, 1) end
            if KaitunOverlay.LogLabel then
                KaitunOverlay.LogLabel.Text = table.concat(KaitunOverlay.Logs, "\n")
            end
        end

        local function InitKaitunOverlay()
            if KaitunOverlay.Gui then return KaitunOverlay.Gui end
            local lp = Players.LocalPlayer
            local pGui = (lp and lp:FindFirstChildOfClass("PlayerGui")) or CoreGui

            local sg = Instance.new("ScreenGui")
            sg.Name = "QH_KaitunOverlay"
            sg.ResetOnSpawn = false
            sg.DisplayOrder = 999999
            sg.IgnoreGuiInset = true
            sg.Enabled = false
            pcall(function() sg.Parent = pGui end)

            local bg = Instance.new("Frame")
            bg.Name = "Backdrop"
            bg.Size = UDim2.fromScale(1, 1)
            bg.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
            bg.BackgroundTransparency = 0.06
            bg.BorderSizePixel = 0
            bg.Parent = sg

            local card = Instance.new("Frame")
            card.Name = "Panel"
            card.Size = UDim2.fromOffset(480, 256)
            card.AnchorPoint = Vector2.new(0.5, 0.5)
            card.Position = UDim2.fromScale(0.5, 0.5)
            card.BackgroundColor3 = Color3.fromRGB(22, 24, 28)
            card.BorderSizePixel = 0
            card.Parent = bg

            local cCorn = Instance.new("UICorner")
            cCorn.CornerRadius = UDim.new(0, 8)
            cCorn.Parent = card

            local cStroke = Instance.new("UIStroke")
            cStroke.Color = Color3.fromRGB(80, 85, 95)
            cStroke.Thickness = 1
            cStroke.Parent = card

            local header = Instance.new("Frame")
            header.Size = UDim2.new(1, -28, 0, 28)
            header.Position = UDim2.fromOffset(14, 12)
            header.BackgroundTransparency = 1
            header.Parent = card

            local logo = Instance.new("ImageLabel")
            logo.Size = UDim2.fromOffset(22, 22)
            logo.Position = UDim2.fromOffset(0, 3)
            logo.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
            logo.BorderSizePixel = 0
            logo.Image = "rbxthumb://type=Asset&id=126397329085771&w=420&h=420"
            logo.Parent = header
            local lCorn = Instance.new("UICorner")
            lCorn.CornerRadius = UDim.new(0, 4)
            lCorn.Parent = logo

            local title = Instance.new("TextLabel")
            title.Size = UDim2.new(0.52, -30, 1, 0)
            title.Position = UDim2.fromOffset(30, 0)
            title.BackgroundTransparency = 1
            title.Text = "QUANTUM KAITUN"
            title.TextColor3 = Color3.fromRGB(245, 245, 250)
            title.Font = Enum.Font.GothamBold
            title.TextSize = 13
            title.TextXAlignment = Enum.TextXAlignment.Left
            title.Parent = header

            local badgeBox = Instance.new("Frame")
            badgeBox.Size = UDim2.new(0.45, 0, 0, 22)
            badgeBox.Position = UDim2.new(0.55, 0, 0, 3)
            badgeBox.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
            badgeBox.BorderSizePixel = 0
            badgeBox.Parent = header
            local bCorn = Instance.new("UICorner")
            bCorn.CornerRadius = UDim.new(0, 4)
            bCorn.Parent = badgeBox
            local bStroke = Instance.new("UIStroke")
            bStroke.Color = Color3.fromRGB(75, 80, 90)
            bStroke.Thickness = 1
            bStroke.Parent = badgeBox

            local stageBadge = Instance.new("TextLabel")
            stageBadge.Size = UDim2.new(1, -12, 1, 0)
            stageBadge.Position = UDim2.fromOffset(6, 0)
            stageBadge.BackgroundTransparency = 1
            stageBadge.Text = "STAGE 1 / 5"
            stageBadge.TextColor3 = Color3.fromRGB(220, 225, 232)
            stageBadge.Font = Enum.Font.GothamBold
            stageBadge.TextSize = 10
            stageBadge.TextXAlignment = Enum.TextXAlignment.Center
            stageBadge.Parent = badgeBox
            KaitunOverlay.StageBadge = stageBadge

            local divider = Instance.new("Frame")
            divider.Size = UDim2.new(1, -28, 0, 1)
            divider.Position = UDim2.fromOffset(14, 44)
            divider.BackgroundColor3 = Color3.fromRGB(60, 65, 75)
            divider.BorderSizePixel = 0
            divider.Parent = card

            local goalLbl = Instance.new("TextLabel")
            goalLbl.Size = UDim2.new(1, -28, 0, 18)
            goalLbl.Position = UDim2.fromOffset(14, 52)
            goalLbl.BackgroundTransparency = 1
            goalLbl.Text = "Objective: Initializing..."
            goalLbl.TextColor3 = Color3.fromRGB(175, 180, 190)
            goalLbl.Font = Enum.Font.GothamMedium
            goalLbl.TextSize = 11
            goalLbl.TextXAlignment = Enum.TextXAlignment.Left
            goalLbl.RichText = true
            goalLbl.Parent = card
            KaitunOverlay.GoalLabel = goalLbl

            local progBg = Instance.new("Frame")
            progBg.Size = UDim2.new(1, -28, 0, 4)
            progBg.Position = UDim2.fromOffset(14, 74)
            progBg.BackgroundColor3 = Color3.fromRGB(12, 14, 18)
            progBg.BorderSizePixel = 0
            progBg.Parent = card
            local pCorn = Instance.new("UICorner")
            pCorn.CornerRadius = UDim.new(1, 0)
            pCorn.Parent = progBg

            local progFill = Instance.new("Frame")
            progFill.Size = UDim2.new(0, 0, 1, 0)
            progFill.BackgroundColor3 = Color3.fromRGB(220, 225, 232)
            progFill.BorderSizePixel = 0
            progFill.Parent = progBg
            local pfCorn = Instance.new("UICorner")
            pfCorn.CornerRadius = UDim.new(1, 0)
            pfCorn.Parent = progFill
            KaitunOverlay.ProgressFill = progFill

            local statHolder = Instance.new("Frame")
            statHolder.Size = UDim2.new(1, -28, 0, 48)
            statHolder.Position = UDim2.fromOffset(14, 88)
            statHolder.BackgroundTransparency = 1
            statHolder.Parent = card

            local statLayout = Instance.new("UIGridLayout")
            statLayout.CellSize = UDim2.new(0.238, 0, 1, 0)
            statLayout.CellPadding = UDim2.new(0.016, 0, 0, 0)
            statLayout.Parent = statHolder

            local function CreateStatBox(titleText, defaultVal)
                local box = Instance.new("Frame")
                box.BackgroundColor3 = Color3.fromRGB(20, 22, 26)
                box.BorderSizePixel = 0
                box.Parent = statHolder
                local bxCorn = Instance.new("UICorner")
                bxCorn.CornerRadius = UDim.new(0, 6)
                bxCorn.Parent = box
                local bxStroke = Instance.new("UIStroke")
                bxStroke.Color = Color3.fromRGB(58, 63, 72)
                bxStroke.Thickness = 1
                bxStroke.Parent = box

                local tLbl = Instance.new("TextLabel")
                tLbl.Size = UDim2.new(1, -12, 0, 14)
                tLbl.Position = UDim2.fromOffset(6, 5)
                tLbl.BackgroundTransparency = 1
                tLbl.Text = string.upper(titleText)
                tLbl.TextColor3 = Color3.fromRGB(130, 135, 145)
                tLbl.Font = Enum.Font.GothamBold
                tLbl.TextSize = 9
                tLbl.TextXAlignment = Enum.TextXAlignment.Left
                tLbl.Parent = box

                local vLbl = Instance.new("TextLabel")
                vLbl.Size = UDim2.new(1, -12, 0, 20)
                vLbl.Position = UDim2.fromOffset(6, 22)
                vLbl.BackgroundTransparency = 1
                vLbl.Text = defaultVal
                vLbl.TextColor3 = Color3.fromRGB(245, 245, 250)
                vLbl.Font = Enum.Font.RobotoMono
                vLbl.TextSize = 12
                vLbl.TextTruncate = Enum.TextTruncate.AtEnd
                vLbl.TextXAlignment = Enum.TextXAlignment.Left
                vLbl.Parent = box
                return vLbl
            end

            KaitunOverlay.CoinsVal = CreateStatBox("Coins", "0")
            KaitunOverlay.RodVal = CreateStatBox("Best Rod", "Starter")
            KaitunOverlay.FishVal = CreateStatBox("Bag Fish", "0")
            KaitunOverlay.TimerVal = CreateStatBox("Runtime", "00:00:00")

            local logBox = Instance.new("Frame")
            logBox.Size = UDim2.new(1, -28, 0, 56)
            logBox.Position = UDim2.fromOffset(14, 146)
            logBox.BackgroundColor3 = Color3.fromRGB(12, 14, 18)
            logBox.BorderSizePixel = 0
            logBox.Parent = card
            local lgCorn = Instance.new("UICorner")
            lgCorn.CornerRadius = UDim.new(0, 6)
            lgCorn.Parent = logBox
            local lgStroke = Instance.new("UIStroke")
            lgStroke.Color = Color3.fromRGB(52, 56, 65)
            lgStroke.Thickness = 1
            lgStroke.Parent = logBox

            local logLbl = Instance.new("TextLabel")
            logLbl.Size = UDim2.new(1, -14, 1, -10)
            logLbl.Position = UDim2.fromOffset(7, 5)
            logLbl.BackgroundTransparency = 1
            logLbl.Text = "Kaitun Engine Ready"
            logLbl.TextColor3 = Color3.fromRGB(175, 180, 190)
            logLbl.Font = Enum.Font.RobotoMono
            logLbl.TextSize = 10
            logLbl.TextXAlignment = Enum.TextXAlignment.Left
            logLbl.TextYAlignment = Enum.TextYAlignment.Top
            logLbl.RichText = true
            logLbl.TextWrapped = true
            logLbl.Parent = logBox
            KaitunOverlay.LogLabel = logLbl

            local btnRow = Instance.new("Frame")
            btnRow.Size = UDim2.new(1, -28, 0, 30)
            btnRow.Position = UDim2.fromOffset(14, 212)
            btnRow.BackgroundTransparency = 1
            btnRow.Parent = card

            local toggleDimBtn = Instance.new("TextButton")
            toggleDimBtn.Size = UDim2.new(0.485, 0, 1, 0)
            toggleDimBtn.Position = UDim2.new(0, 0, 0, 0)
            toggleDimBtn.BackgroundColor3 = Color3.fromRGB(26, 28, 34)
            toggleDimBtn.Text = "Transparent View"
            toggleDimBtn.TextColor3 = Color3.fromRGB(220, 225, 232)
            toggleDimBtn.Font = Enum.Font.GothamMedium
            toggleDimBtn.TextSize = 11
            toggleDimBtn.Parent = btnRow
            local tbCorn = Instance.new("UICorner")
            tbCorn.CornerRadius = UDim.new(0, 6)
            tbCorn.Parent = toggleDimBtn
            local tbStroke = Instance.new("UIStroke")
            tbStroke.Color = Color3.fromRGB(80, 85, 95)
            tbStroke.Thickness = 1
            tbStroke.Parent = toggleDimBtn

            toggleDimBtn.MouseButton1Click:Connect(function()
                KaitunOverlay.IsDimmed = not KaitunOverlay.IsDimmed
                if KaitunOverlay.IsDimmed then
                    bg.BackgroundTransparency = 0.06
                    toggleDimBtn.Text = "Transparent View"
                else
                    bg.BackgroundTransparency = 0.92
                    toggleDimBtn.Text = "Dark Overlay"
                end
            end)

            local stopBtn = Instance.new("TextButton")
            stopBtn.Size = UDim2.new(0.485, 0, 1, 0)
            stopBtn.Position = UDim2.new(0.515, 0, 0, 0)
            stopBtn.BackgroundColor3 = Color3.fromRGB(48, 22, 26)
            stopBtn.Text = "Stop Kaitun"
            stopBtn.TextColor3 = Color3.fromRGB(245, 195, 195)
            stopBtn.Font = Enum.Font.GothamBold
            stopBtn.TextSize = 11
            stopBtn.Parent = btnRow
            local sbCorn = Instance.new("UICorner")
            sbCorn.CornerRadius = UDim.new(0, 6)
            sbCorn.Parent = stopBtn
            local sbStroke = Instance.new("UIStroke")
            sbStroke.Color = Color3.fromRGB(160, 65, 70)
            sbStroke.Thickness = 1
            sbStroke.Parent = stopBtn

            stopBtn.MouseButton1Click:Connect(function()
                Kaitun.Stop()
            end)

            KaitunOverlay.Gui = sg
            KaitunOverlay.Bg = bg
            return sg
        end

        local function Kaitun_GetCoins()
            local replion = GetPlayerDataReplion()
            if replion then
                local ok, c = pcall(function() return replion:Get("Coins") end)
                if ok and type(c) == "number" then return c end
            end
            return 0
        end

        local function Kaitun_GetFishCount()
            local replion = GetPlayerDataReplion()
            if not replion then return 0 end
            local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
            if not ok or not inv or type(inv.Items) ~= "table" then return 0 end
            local count = 0
            for _, item in ipairs(inv.Items) do
                if type(item) == "table" and not (item.IsFavorite or item.Favorited) then
                    local isFish = (item.Metadata and item.Metadata.Weight ~= nil) or item.Type == "Fish"
                    if not isFish and ItemUtility and item.Id then
                        pcall(function()
                            local d = ItemUtility:GetItemData(item.Id)
                            if d and d.Data and d.Data.Type == "Fish" then isFish = true end
                        end)
                    end
                    if isFish then count = count + 1 end
                end
            end
            return count
        end

        local function Kaitun_HasRod(rodId)
            local replion = GetPlayerDataReplion()
            if not replion then return false end
            local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
            if not ok or not inv then return false end
            for _, bucketName in ipairs({"Fishing Rods", "Items"}) do
                local bucket = inv[bucketName]
                if type(bucket) == "table" then
                    for _, rod in ipairs(bucket) do
                        if type(rod) == "table" and (tonumber(rod.Id) == tonumber(rodId) or rod.Name == rodId or rod.Identifier == rodId) then
                            return true
                        end
                    end
                end
            end
            return false
        end

        local function Kaitun_GetBestRod()
            local replion = GetPlayerDataReplion()
            if not replion then return nil end
            local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
            if not ok or not inv or type(inv["Fishing Rods"]) ~= "table" then return nil end

            local best, bestScore = nil, -1
            for _, rod in ipairs(inv["Fishing Rods"]) do
                if type(rod) == "table" and rod.UUID then
                    local rid = tonumber(rod.Id) or 0
                    local rName = rod.Name or rod.Identifier or ("Rod #" .. tostring(rid))
                    local rTier = 1
                    local rPrice = 0
                    local rSpeed = 0
                    local rLuck = 0
                    local rankOverride = ROD_RANK_BY_ID[rid] or 0

                    if ItemUtility and rid > 0 then
                        pcall(function()
                            local d = ItemUtility:GetItemData(rid)
                            if d then
                                if d.Data then
                                    if d.Data.Name then rName = tostring(d.Data.Name) end
                                    if d.Data.Tier then rTier = tonumber(d.Data.Tier) or rTier end
                                end
                                rPrice = tonumber(d.Price) or 0
                                rSpeed = tonumber(d.ClickPower or d.Speed) or 0
                                if type(d.RollData) == "table" then
                                    rLuck = tonumber(d.RollData.BaseLuck) or 0
                                end
                            end
                        end)
                    end

                    local nLow = rName:lower()
                    if rankOverride == 0 then
                        if nLow:find("withering") then rankOverride = 120
                        elseif nLow:find("voidspire") then rankOverride = 115
                        elseif nLow:find("diamond") then rankOverride = 94
                        elseif nLow:find("element") then rankOverride = 96
                        elseif nLow:find("ghostfin") then rankOverride = 90
                        end
                    end

                    local enchId = rod.Metadata and tonumber(rod.Metadata.EnchantId) or nil
                    local score = (rankOverride * 1e9) + (rTier * 1e7) + (rLuck * 1e4) + (rSpeed * 1e3) + rPrice
                    if score > bestScore then
                        bestScore = score
                        best = {
                            Entry = rod,
                            UUID = rod.UUID,
                            Id = rid,
                            Name = rName,
                            Tier = rTier,
                            Rank = rankOverride,
                            EnchantId = enchId,
                            Score = score,
                        }
                    end
                end
            end
            return best
        end

        local function Kaitun_TuneQuantumBeta(bestRod)
            local tier = bestRod and bestRod.Tier or 1
            local rank = bestRod and bestRod.Rank or 0
            local enchId = bestRod and bestRod.EnchantId or nil

            local pingMs = 70
            pcall(function()
                pingMs = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
            end)
            local pingBuf = math.clamp((pingMs / 1000) * 0.25, 0, 0.14)

            local baseCast, baseHook
            if rank >= 94 or tier >= 7 then
                baseCast, baseHook = 0.06, 0.09
            elseif rank >= 70 or tier >= 5 then
                baseCast, baseHook = 0.10, 0.15
            elseif rank >= 40 or tier >= 3 then
                baseCast, baseHook = 0.15, 0.23
            else
                baseCast, baseHook = 0.22, 0.32
            end

            if enchId == 2 or enchId == 21 then
                baseHook = math.max(0.07, baseHook - 0.02)
            end

            Config.UB.UseCastMode = true
            Config.UB.CastMode = "Perfect"
            Config.CastMode = "Perfect"
            Config.CatchQuality = "Perfect"
            Config.UB.Settings.CastDelay = math.floor((baseCast + pingBuf) * 100 + 0.5) / 100
            Config.UB.Settings.HookDelay = math.floor((baseHook + pingBuf) * 100 + 0.5) / 100
            Kaitun.ActiveTuningText = string.format("%.2fs / %.2fs", Config.UB.Settings.CastDelay, Config.UB.Settings.HookDelay)
        end

        local function Kaitun_EquipBestRod(forceHold)
            local best = Kaitun_GetBestRod()
            if not best then
                UB_init()
                ensureRodEquipped(true)
                Kaitun.ActiveRodName = getEquippedRodName()
                Kaitun_TuneQuantumBeta(nil)
                return nil
            end

            Kaitun.ActiveRodName = best.Name
            local replion = GetPlayerDataReplion()
            local alreadyEquipped = false
            if replion then
                pcall(function()
                    if replion:Get("EquippedId") == best.UUID then
                        alreadyEquipped = true
                    end
                end)
            end

            if not alreadyEquipped or forceHold then
                local RE_EquipItem = Events.equipItemRemote or GetServerRemote("RE/EquipItem")
                local RE_EquipTool = Events.equipToolRemote or Events.equip or GetServerRemote("RE/EquipToolFromHotbar")
                if RE_EquipItem and best.UUID then
                    pcall(function() RE_EquipItem:FireServer(best.UUID, "Fishing Rods") end)
                    task.wait(0.25)
                end
                if RE_EquipTool then
                    pcall(function() RE_EquipTool:FireServer(1) end)
                    task.wait(0.15)
                end
            end

            Kaitun_TuneQuantumBeta(best)
            return best
        end

        local function Kaitun_StartFishing()
            Kaitun_EquipBestRod(false)
            if not Config.UB.Active then
                needCast = true
                onToggleUB(true)
            end
        end

        local function Kaitun_StopFishing()
            if Config.UB.Active then
                onToggleUB(false)
            end
        end

        local function Kaitun_BuyRod(rodId)
            local r = GetServerRemote("RF/PurchaseFishingRod")
            if not r then return false end
            pcall(function() r:InvokeServer(rodId) end)
            for _ = 1, 10 do
                task.wait(0.15)
                if Kaitun_HasRod(rodId) then
                    return true
                end
            end
            return false
        end

        local function Kaitun_EnsureLocation(locationName)
            local targetPos = LOCATIONS[locationName]
            if not targetPos then return end
            local targetVector = typeof(targetPos) == "CFrame" and targetPos.Position or targetPos
            local hrp = getHRP()
            if not hrp then return end
            if (hrp.Position - targetVector).Magnitude > 22 then
                local wasFishing = Config.UB.Active
                if wasFishing then Kaitun_StopFishing() end
                teleportTo(locationName)
                task.wait(0.5)
                if wasFishing and Kaitun.Active then Kaitun_StartFishing() end
            end
        end

        local function Kaitun_SellAll()
            local wasFishing = Config.UB.Active
            if wasFishing then
                Kaitun_StopFishing()
                task.wait(0.15)
            end
            local r = GetServerRemote("RF/SellAllItems")
            local ok = false
            if r then
                ok = pcall(function()
                    if r:IsA("RemoteFunction") then
                        r:InvokeServer()
                    elseif r:IsA("RemoteEvent") then
                        r:FireServer()
                    end
                end)
                task.wait(0.35)
                Kaitun.LastSellTime = tick()
            end
            return ok
        end

        local function Kaitun_ShouldSell()
            if not Kaitun.AutoSell then return false end
            local count = Kaitun_GetFishCount()
            if count <= 0 then return false end
            if Kaitun.SellMethod == "Timer Interval" then
                return (tick() - (Kaitun.LastSellTime or 0)) >= math.max(Kaitun.SellInterval or 60, 5)
            end
            return count >= math.max(Kaitun.SellThreshold or 15, 1)
        end

        local function Kaitun_CountStones(stoneId)
            local total = 0
            pcall(function()
                local replion = GetPlayerDataReplion()
                local inv = replion and replion:GetExpect("Inventory")
                if inv and type(inv.Items) == "table" then
                    for _, item in ipairs(inv.Items) do
                        if type(item) == "table" and tonumber(item.Id) == tonumber(stoneId) then
                            total = total + (tonumber(item.Quantity) or 1)
                        end
                    end
                end
            end)
            return total
        end

        local function Kaitun_FindAnyStone()
            local replion = GetPlayerDataReplion()
            local inv = replion and replion:GetExpect("Inventory")
            if not inv or type(inv.Items) ~= "table" then return nil end
            for _, item in ipairs(inv.Items) do
                if type(item) == "table" and tonumber(item.Id) == 10 and item.UUID then
                    return item.UUID
                end
            end
            return nil
        end

        local function Kaitun_FindUnusedSecretFishUUID()
            local replion = GetPlayerDataReplion()
            local inv = replion and replion:GetExpect("Inventory")
            if not inv or type(inv.Items) ~= "table" then return nil end
            for _, item in ipairs(inv.Items) do
                if type(item) == "table" and item.UUID and not (item.IsFavorite or item.Favorited) then
                    local _, rarity = GetFishNameAndRarity(item)
                    if rarity and tostring(rarity):upper() == "SECRET" then
                        return item.UUID
                    end
                end
            end
            return nil
        end

        local function Kaitun_GetZoneNow()
            local hrp = getHRP()
            if not hrp then return "Other" end
            local pos = hrp.Position
            local function vPos(locName, fallback)
                local v = LOCATIONS[locName] or fallback
                return typeof(v) == "CFrame" and v.Position or v
            end
            if (pos - vPos("Sisyphus Statue", Vector3.new(-3751, -135, -1006))).Magnitude < 200 then return "Sisyphus" end
            if (pos - vPos("Treasure Room", Vector3.new(-3648, -268, -1662))).Magnitude < 160 then return "TreasureRoom" end
            if (pos - vPos("Ancient Jungle", Vector3.new(1484, 11, -300))).Magnitude < 300 then return "AncientJungle" end
            if (pos - vPos("Sacred Temple", Vector3.new(1421, 5, -659))).Magnitude < 200 then return "SacredTemple" end
            return "Other"
        end

        local function Kaitun_CleanupHooks()
            for _, conn in ipairs(Kaitun.Conns) do
                pcall(function() conn:Disconnect() end)
            end
            table.clear(Kaitun.Conns)
            CleanupCatchTrackingHooksIfIdle()
        end

        local function Kaitun_SetupHooks()
            Kaitun_CleanupHooks()
            EnsureCatchTrackingHooks()
            local function onCatch(args)
                if not Kaitun.Active or type(args) ~= "table" or #args == 0 then return end
                local id, meta = nil, nil
                if type(args[1]) == "number" or type(args[1]) == "string" then
                    id = args[1]
                    if type(args[2]) == "table" then meta = args[2] end
                elseif #args >= 3 and (type(args[2]) == "number" or type(args[2]) == "string") and type(args[3]) == "table" then
                    id = args[2]; meta = args[3]
                elseif type(args[1]) == "table" then
                    id = args[1].Id or args[1].id
                    meta = args[1].Metadata or args[1].metadata
                end
                if not id then return end
                local rarity = "COMMON"
                if meta and meta.Rarity then
                    rarity = tostring(meta.Rarity):upper()
                elseif ItemUtility and TierUtility then
                    pcall(function()
                        local d = ItemUtility:GetItemData(id)
                        if d and d.Probability and d.Probability.Chance then
                            local t = TierUtility:GetTierFromRarity(d.Probability.Chance)
                            if t and t.Name then rarity = tostring(t.Name):upper() end
                        end
                    end)
                end
                local zone = Kaitun_GetZoneNow()
                if zone == "Sisyphus" then
                    if rarity == "SECRET" then Kaitun.Ghostfin.Secret = Kaitun.Ghostfin.Secret + 1
                    elseif rarity == "MYTHIC" then Kaitun.Ghostfin.Mythic = Kaitun.Ghostfin.Mythic + 1 end
                elseif zone == "TreasureRoom" then
                    if rarity == "RARE" or rarity == "EPIC" then Kaitun.Ghostfin.RareEpic = Kaitun.Ghostfin.RareEpic + 1 end
                elseif zone == "AncientJungle" and rarity == "SECRET" then
                    Kaitun.Element.JungleSecret = Kaitun.Element.JungleSecret + 1
                elseif zone == "SacredTemple" and rarity == "SECRET" then
                    Kaitun.Element.TempleSecret = Kaitun.Element.TempleSecret + 1
                end
            end
            for _, remoteName in ipairs({"RE/ObtainedNewFishNotification", "RE/FishCaught", "RE/CaughtFishVisual"}) do
                local r = GetServerRemote(remoteName)
                if r and r:IsA("RemoteEvent") then
                    pcall(function()
                        table.insert(Kaitun.Conns, r.OnClientEvent:Connect(function(...)
                            onCatch({...})
                        end))
                    end)
                end
            end
        end

        local function Kaitun_FormatCoins(n)
            if n >= 1e9 then return string.format("%.2fB", n / 1e9)
            elseif n >= 1e6 then return string.format("%.2fM", n / 1e6)
            elseif n >= 1e3 then return string.format("%.1fK", n / 1e3) end
            return tostring(math.floor(n))
        end

        local function UpdateKaitunUI()
            local elapsed = Kaitun.StartTime > 0 and math.floor(tick() - Kaitun.StartTime) or 0
            local timeStr = string.format("%02d:%02d:%02d", math.floor(elapsed / 3600), math.floor((elapsed % 3600) / 60), elapsed % 60)
            local coins = Kaitun_GetCoins()
            local fish = Kaitun_GetFishCount()

            if KaitunOverlay.CoinsVal then KaitunOverlay.CoinsVal.Text = Kaitun_FormatCoins(coins) end
            if KaitunOverlay.RodVal then KaitunOverlay.RodVal.Text = Kaitun.ActiveRodName or "Starter" end
            if KaitunOverlay.FishVal then KaitunOverlay.FishVal.Text = tostring(fish) end
            if KaitunOverlay.TimerVal then KaitunOverlay.TimerVal.Text = timeStr end
            if KaitunOverlay.StageBadge then KaitunOverlay.StageBadge.Text = Kaitun.StageName or ("STAGE " .. tostring(Kaitun.Stage)) end
            if KaitunOverlay.GoalLabel then KaitunOverlay.GoalLabel.Text = "Objective: " .. tostring(Kaitun.SubStatus) end
            if KaitunOverlay.ProgressFill then
                KaitunOverlay.ProgressFill.Size = UDim2.new(math.clamp(Kaitun.ProgressPct or 0, 0, 100) / 100, 0, 1, 0)
            end
        end

        local function Kaitun_FarmSlice(locationName, checkDoneFn)
            Kaitun_EnsureLocation(locationName)
            Kaitun_StartFishing()

            local sliceCatchBefore = _sessionCatchCount
            for sec = 1, 8 do
                if not Kaitun.Active then break end
                if checkDoneFn and checkDoneFn() then break end
                if Kaitun_ShouldSell() then break end
                task.wait(1)
            end

            if Kaitun.Active and Config.UB.Active then
                local gained = _sessionCatchCount - sliceCatchBefore
                if gained == 0 then
                    Config.UB.Settings.CastDelay = math.min((Config.UB.Settings.CastDelay or 0.15) + 0.05, 0.45)
                    Config.UB.Settings.HookDelay = math.min((Config.UB.Settings.HookDelay or 0.2) + 0.06, 0.60)
                    Kaitun_EquipBestRod(true)
                elseif gained >= 4 then
                    Kaitun_TuneQuantumBeta(Kaitun_GetBestRod())
                end
            end

            if Kaitun.Active and Kaitun_ShouldSell() then
                Kaitun_AddLog("Selling fish...")
                Kaitun_SellAll()
                task.wait(0.25)
                if Kaitun.Active and (not checkDoneFn or not checkDoneFn()) then
                    Kaitun_EnsureLocation(locationName)
                    Kaitun_StartFishing()
                end
            end
        end

        local function Kaitun_RunAutoEnchant()
            local best = Kaitun_EquipBestRod(false)
            if best and best.EnchantId then
                for _, name in ipairs(Kaitun.SelectedEnchants) do
                    if enchantIdMap[name] == best.EnchantId then
                        Kaitun_AddLog("Best rod already enchanted: " .. name)
                        return true
                    end
                end
            end

            if Kaitun_CountStones(10) <= 0 then
                Kaitun_AddLog("No Enchant Stones in bag, skipping enchant.")
                return false
            end

            Kaitun_StopFishing()
            Kaitun.StageName = "STAGE 5: ENCHANT"
            Kaitun.SubStatus = "Enchanting " .. (best and best.Name or "Rod") .. " at Altar"
            Kaitun.ProgressPct = 90
            UpdateKaitunUI()
            Kaitun_AddLog("Teleporting to Enchanting Altar...")
            teleportTo("Enchanting Altar")
            task.wait(0.6)

            while Kaitun.Active and Kaitun.AutoEnchant do
                best = Kaitun_EquipBestRod(false)
                if best and best.EnchantId then
                    for _, name in ipairs(Kaitun.SelectedEnchants) do
                        if enchantIdMap[name] == best.EnchantId then
                            Kaitun_AddLog("Target enchant hit: " .. name)
                            return true
                        end
                    end
                end

                local stoneUUID = Kaitun_FindAnyStone()
                if not stoneUUID then
                    Kaitun_AddLog("Out of Enchant Stones.")
                    return false
                end

                if Events.equipItemRemote and Events.equipToolRemote and Events.activateAltar then
                    pcall(function() Events.equipItemRemote:FireServer(stoneUUID, "Enchant Stones") end)
                    task.wait(0.5)
                    local slot = countDisplayImageButtons() - 2
                    if slot < 1 then slot = 1 end
                    pcall(function() Events.equipToolRemote:FireServer(slot) end)
                    task.wait(0.5)
                    pcall(function() Events.activateAltar:FireServer() end)
                else
                    break
                end
                task.wait(3.2)
                UpdateKaitunUI()
            end
            return false
        end

        local function RunAutoKaitunLoop()
            UB_init()
            Kaitun.LastSellTime = tick()
            Kaitun_SetupHooks()
            Kaitun_EquipBestRod(true)
            Kaitun_AddLog("Quantum Kaitun started with " .. Kaitun.ActiveRodName)

            while Kaitun.Active do
                local coins = Kaitun_GetCoins()
                local goal = Kaitun.TargetGoal

                if goal == "AFK Farm Only" then
                    Kaitun.Stage = 6
                    Kaitun.StageName = "AFK FARMING"
                    Kaitun.Status = "AFK FARM"
                    Kaitun.SubStatus = "Fishing at " .. tostring(Kaitun.AFKSpot)
                    Kaitun.ProgressPct = 100
                    UpdateKaitunUI()
                    Kaitun_FarmSlice(Kaitun.AFKSpot, nil)
                elseif not (Kaitun_HasRod(76) or Kaitun_HasRod(79) or Kaitun_HasRod(77) or Kaitun_HasRod(4) or Kaitun_HasRod(80) or Kaitun_HasRod(169) or Kaitun_HasRod(257)) then
                    Kaitun.Stage = 1
                    Kaitun.StageName = "STAGE 1: STARTER"
                    Kaitun.Status = "STARTER"
                    Kaitun.SubStatus = string.format("Farming Coins: %s / 5.0K", Kaitun_FormatCoins(coins))
                    Kaitun.ProgressPct = math.clamp((coins / 5000) * 100, 0, 100)
                    UpdateKaitunUI()

                    if coins >= 5000 then
                        Kaitun_StopFishing()
                        local chosenId = Kaitun.StarterRod == "Luck Rod" and 79 or 76
                        if Kaitun_BuyRod(chosenId) then
                            Kaitun_EquipBestRod(true)
                            Kaitun_AddLog("Purchased & equipped " .. Kaitun.StarterRod)
                        end
                    else
                        Kaitun_FarmSlice(Kaitun.Stage1Loc or "Fisherman", function() return Kaitun_GetCoins() >= 5000 end)
                    end
                elseif not Kaitun_HasRod(80) and not Kaitun_HasRod(169) and not Kaitun_HasRod(257) then
                    Kaitun.Stage = 2
                    Kaitun.StageName = "STAGE 2: MID RODS"
                    Kaitun.Status = "MID PROGRESSION"
                    Kaitun.SubStatus = string.format("Farming Coins for Mid Rods: %s / 50.0K", Kaitun_FormatCoins(coins))
                    Kaitun.ProgressPct = math.clamp((coins / 50000) * 100, 0, 100)
                    UpdateKaitunUI()

                    if coins >= 50000 and not Kaitun_HasRod(80) then
                        Kaitun_StopFishing()
                        if Kaitun_BuyRod(80) then Kaitun_EquipBestRod(true); Kaitun_AddLog("Upgraded to Midnight Rod") end
                    elseif coins >= 15000 and not Kaitun_HasRod(4) then
                        Kaitun_StopFishing()
                        if Kaitun_BuyRod(4) then Kaitun_EquipBestRod(true); Kaitun_AddLog("Upgraded to Lucky Rod") end
                    elseif coins >= 3000 and not Kaitun_HasRod(77) then
                        Kaitun_StopFishing()
                        if Kaitun_BuyRod(77) then Kaitun_EquipBestRod(true); Kaitun_AddLog("Upgraded to Demascus Rod") end
                    else
                        Kaitun_FarmSlice(Kaitun.Stage2Loc or "Coral Reefs", function()
                            local c = Kaitun_GetCoins()
                            return (c >= 3000 and not Kaitun_HasRod(77)) or (c >= 15000 and not Kaitun_HasRod(4)) or (c >= 50000 and not Kaitun_HasRod(80))
                        end)
                    end
                elseif goal == "Midnight Rod" and Kaitun_HasRod(80) then
                    Kaitun.Stage = 5
                    if Kaitun.AutoEnchant then Kaitun_RunAutoEnchant() end
                    if Kaitun.AFKAfterComplete then
                        Kaitun.TargetGoal = "AFK Farm Only"
                    else
                        Kaitun.Status = "COMPLETED"
                        Kaitun.SubStatus = "Target Midnight Rod reached"
                        Kaitun.ProgressPct = 100
                        UpdateKaitunUI()
                        break
                    end
                elseif not Kaitun_HasRod(169) and not Kaitun_HasRod(257) then
                    Kaitun.Stage = 3
                    Kaitun.StageName = "STAGE 3: GHOSTFIN"
                    Kaitun.Status = "GHOSTFIN QUEST"
                    local sisyDone = Kaitun.Ghostfin.Secret >= 1 and Kaitun.Ghostfin.Mythic >= 3
                    local trDone = Kaitun.Ghostfin.RareEpic >= 300

                    if not sisyDone then
                        Kaitun.SubStatus = string.format("Sisyphus: %d/1 Secret | %d/3 Mythic", Kaitun.Ghostfin.Secret, Kaitun.Ghostfin.Mythic)
                        Kaitun.ProgressPct = math.clamp(((Kaitun.Ghostfin.Secret + Kaitun.Ghostfin.Mythic) / 4) * 45, 0, 45)
                        UpdateKaitunUI()
                        Kaitun_FarmSlice("Sisyphus Statue", function() return (Kaitun.Ghostfin.Secret >= 1 and Kaitun.Ghostfin.Mythic >= 3) or Kaitun_HasRod(169) end)
                    elseif not trDone then
                        Kaitun.SubStatus = string.format("Treasure Room: %d/300 Rare/Epic", Kaitun.Ghostfin.RareEpic)
                        Kaitun.ProgressPct = 45 + math.clamp((Kaitun.Ghostfin.RareEpic / 300) * 40, 0, 40)
                        UpdateKaitunUI()
                        Kaitun_FarmSlice("Treasure Room", function() return Kaitun.Ghostfin.RareEpic >= 300 or Kaitun_HasRod(169) end)
                    elseif coins < 1000000 then
                        Kaitun.SubStatus = string.format("Ghostfin Coins: %s / 1.00M", Kaitun_FormatCoins(coins))
                        Kaitun.ProgressPct = 85 + math.clamp((coins / 1000000) * 14, 0, 14)
                        UpdateKaitunUI()
                        Kaitun_FarmSlice("Treasure Room", function() return Kaitun_GetCoins() >= 1000000 or Kaitun_HasRod(169) end)
                    else
                        Kaitun_StopFishing()
                        Kaitun_AddLog("Buying Ghostfin Rod...")
                        if Kaitun_BuyRod(169) then
                            Kaitun_EquipBestRod(true)
                            Kaitun_AddLog("Ghostfin Rod equipped")
                        else
                            Kaitun_EnsureLocation("Treasure Room")
                            task.wait(2)
                        end
                    end
                elseif goal == "Ghostfin Rod" and Kaitun_HasRod(169) then
                    Kaitun.Stage = 5
                    if Kaitun.AutoEnchant then Kaitun_RunAutoEnchant() end
                    if Kaitun.AFKAfterComplete then
                        Kaitun.TargetGoal = "AFK Farm Only"
                    else
                        Kaitun.Status = "COMPLETED"
                        Kaitun.SubStatus = "Target Ghostfin Rod reached"
                        Kaitun.ProgressPct = 100
                        UpdateKaitunUI()
                        break
                    end
                elseif not Kaitun_HasRod(257) then
                    Kaitun.Stage = 4
                    Kaitun.StageName = "STAGE 4: ELEMENT"
                    Kaitun.Status = "ELEMENT QUEST"
                    local stones = Kaitun_CountStones(246)
                    if Kaitun.Element.JungleSecret < 1 then
                        Kaitun.SubStatus = string.format("Ancient Jungle Secret: %d/1", Kaitun.Element.JungleSecret)
                        Kaitun.ProgressPct = 25
                        UpdateKaitunUI()
                        Kaitun_FarmSlice("Ancient Jungle", function() return Kaitun.Element.JungleSecret >= 1 or Kaitun_HasRod(257) end)
                    elseif Kaitun.Element.TempleSecret < 1 then
                        Kaitun.SubStatus = string.format("Sacred Temple Secret: %d/1", Kaitun.Element.TempleSecret)
                        Kaitun.ProgressPct = 50
                        UpdateKaitunUI()
                        Kaitun_FarmSlice("Sacred Temple", function() return Kaitun.Element.TempleSecret >= 1 or Kaitun_HasRod(257) end)
                    elseif stones < 3 then
                        local secretUUID = Kaitun_FindUnusedSecretFishUUID()
                        if secretUUID then
                            Kaitun_StopFishing()
                            Kaitun.SubStatus = string.format("Crafting Transcended Stone %d/3", stones)
                            Kaitun.ProgressPct = 75
                            UpdateKaitunUI()
                            TeleportTo(CFrame.new(1479.587, 128.295, -604.224))
                            task.wait(0.8)
                            local rfCreate = GetServerRemote("RF/CreateTranscendedStone")
                            if Events.equipItemRemote and Events.equipToolRemote and rfCreate then
                                pcall(function() Events.equipItemRemote:FireServer(secretUUID, "Fish") end)
                                task.wait(0.4)
                                pcall(function() Events.equipToolRemote:FireServer(2) end)
                                task.wait(0.5)
                                pcall(function() rfCreate:InvokeServer() end)
                                task.wait(0.8)
                                Kaitun_EquipBestRod(true)
                            else
                                task.wait(2)
                            end
                        else
                            Kaitun.SubStatus = string.format("Farming Secret Fish for Stones %d/3", stones)
                            Kaitun.ProgressPct = 70
                            UpdateKaitunUI()
                            Kaitun_FarmSlice("Sacred Temple", function() return Kaitun_FindUnusedSecretFishUUID() ~= nil or Kaitun_CountStones(246) >= 3 or Kaitun_HasRod(257) end)
                        end
                    else
                        Kaitun_StopFishing()
                        Kaitun.SubStatus = "Claiming Element Rod at Underground Cellar"
                        Kaitun.ProgressPct = 95
                        UpdateKaitunUI()
                        teleportTo("Underground Cellar")
                        Kaitun_BuyRod(257)
                        task.wait(3)
                        if Kaitun_HasRod(257) then
                            Kaitun_EquipBestRod(true)
                            Kaitun_AddLog("Element Rod obtained & equipped")
                        end
                    end
                else
                    Kaitun.Stage = 5
                    if Kaitun.AutoEnchant then Kaitun_RunAutoEnchant() end
                    if Kaitun.AFKAfterComplete then
                        Kaitun.TargetGoal = "AFK Farm Only"
                    else
                        Kaitun.Stage = 6
                        Kaitun.StageName = "COMPLETED"
                        Kaitun.Status = "COMPLETED"
                        Kaitun.SubStatus = "Element Rod & Enchant Complete"
                        Kaitun.ProgressPct = 100
                        UpdateKaitunUI()
                        break
                    end
                end
                task.wait(0.25)
            end

            Kaitun.Stop()
        end

        local KaitunParagraph = nil
        local KaitunToggleRef = nil

        local function UpdateKaitunParagraphOnce()
            pcall(function()
                if Kaitun.Active then UpdateKaitunUI() end
                if not KaitunParagraph then return end
                local elapsed = Kaitun.StartTime > 0 and math.floor(tick() - Kaitun.StartTime) or 0
                local timeStr = string.format("%02d:%02d:%02d", math.floor(elapsed / 3600), math.floor((elapsed % 3600) / 60), elapsed % 60)
                local statusColor = Kaitun.Active and "#A3E635" or "#B4B4B4"
                local statusText = Kaitun.Active and "RUNNING" or "IDLE"
                local content = string.format(
                    "Status: <font color='%s'>%s</font> | Goal: <font color='#DCE1E8'>%s</font>\nStage: %s\nObjective: %s\nRod: <font color='#00BFFF'>%s</font> | Tune: %s\nCoins: <font color='#A3E635'>%s</font> | Bag Fish: %d | Runtime: %s",
                    statusColor, statusText, tostring(Kaitun.TargetGoal),
                    tostring(Kaitun.StageName), tostring(Kaitun.SubStatus),
                    tostring(Kaitun.ActiveRodName), tostring(Kaitun.ActiveTuningText),
                    Kaitun_FormatCoins(Kaitun_GetCoins()), Kaitun_GetFishCount(), timeStr
                )
                SafeUpdateParagraph(KaitunParagraph, content)
            end)
        end

        function Kaitun.Stop()
            local wasRunning = Kaitun.Active
            Kaitun.Active = false
            if Kaitun.Thread then pcall(function() task.cancel(Kaitun.Thread) end); Kaitun.Thread = nil end
            if Kaitun.MonitorThread then pcall(function() task.cancel(Kaitun.MonitorThread) end); Kaitun.MonitorThread = nil end
            Kaitun_StopFishing()
            Kaitun_CleanupHooks()
            if Kaitun.SavedUB then
                Config.UB.Settings.CastDelay = Kaitun.SavedUB.CastDelay
                Config.UB.Settings.HookDelay = Kaitun.SavedUB.HookDelay
                Config.UB.UseCastMode = Kaitun.SavedUB.UseCastMode
                Config.UB.CastMode = Kaitun.SavedUB.CastMode
                Kaitun.SavedUB = nil
            end
            if KaitunOverlay.Gui then KaitunOverlay.Gui.Enabled = false end
            Kaitun.Status = "IDLE"
            Kaitun.StageName = "IDLE"
            Kaitun.SubStatus = "Ready"
            UpdateKaitunParagraphOnce()
            if wasRunning then
                pcall(function() if KaitunToggleRef and KaitunToggleRef.SetValue then KaitunToggleRef:SetValue(false) end end)
                NotifyWarning("Auto Kaitun", "Kaitun stopped.")
            end
        end

        function Kaitun.Start()
            if Kaitun.Active then return end
            Kaitun.SavedUB = {
                CastDelay = Config.UB.Settings.CastDelay,
                HookDelay = Config.UB.Settings.HookDelay,
                UseCastMode = Config.UB.UseCastMode,
                CastMode = Config.UB.CastMode,
            }
            Kaitun.Active = true
            Kaitun.StartTime = tick()
            InitKaitunOverlay()
            if Kaitun.DarkOverlay and KaitunOverlay.Gui then
                KaitunOverlay.Gui.Enabled = true
            end
            Kaitun.Thread = task.spawn(RunAutoKaitunLoop)
            Kaitun.MonitorThread = task.spawn(function()
                while Kaitun.Active do
                    UpdateKaitunParagraphOnce()
                    task.wait(0.5)
                end
            end)
            NotifySuccess("Auto Kaitun", "Quantum Kaitun active with Quantum Beta.")
        end

        local Section_KaitunMain = KaitunTab:AddSection("Auto Kaitun", "rbxassetid://10709818626")

        KaitunParagraph = Section_KaitunMain:AddParagraph({
            Title = "Kaitun Status",
            Content = "Loading status..."
        })

        KaitunToggleRef = Section_KaitunMain:AddToggle("Toggle_EnableAutoKaitun", {
            Title = "Auto Kaitun",
            Description = "Automatically equips best rod, tunes Quantum Beta, and progresses quests",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                if val then
                    Kaitun.Start()
                else
                    Kaitun.Stop()
                end
            end
        })

        Section_KaitunMain:AddDropdown("Dropdown_KaitunTargetRod", {
            Title = "Target Goal",
            Description = "Select final target before stopping or switching to AFK farm",
            Values = {"Element Rod", "Ghostfin Rod", "Midnight Rod", "AFK Farm Only"},
            Default = "Element Rod",
            Callback = function(val)
                Kaitun.TargetGoal = val
                UpdateKaitunParagraphOnce()
            end,
            Multi = false
        })

        Section_KaitunMain:AddToggle("Toggle_KaitunDarkOverlay", {
            Title = "AFK Overlay",
            Description = "Show low-power Quantum overlay while Kaitun runs",
            Default = true,
            Callback = function(val)
                Kaitun.DarkOverlay = val
                if KaitunOverlay.Gui and Kaitun.Active then
                    KaitunOverlay.Gui.Enabled = val
                end
            end
        })

        Section_KaitunMain:AddButton({
            Title = "Toggle Overlay",
            Callback = function()
                InitKaitunOverlay()
                if KaitunOverlay.Gui then
                    KaitunOverlay.Gui.Enabled = not KaitunOverlay.Gui.Enabled
                end
            end
        })

        Section_KaitunMain:AddButton({
            Title = "Equip Best Rod",
            Callback = function()
                task.spawn(function()
                    local best = Kaitun_EquipBestRod(true)
                    UpdateKaitunParagraphOnce()
                    if best then
                        NotifySuccess("Auto Kaitun", "Equipped best rod: " .. best.Name)
                    else
                        NotifyWarning("Auto Kaitun", "No rod found in inventory.")
                    end
                end)
            end
        })

        local Section_KaitunSettings = KaitunTab:AddSection("Kaitun Settings", "rbxassetid://10709818626")

        Section_KaitunSettings:AddDropdown("Dropdown_StarterRodChoice", {
            Title = "Starter Rod",
            Values = {"Carbon Rod", "Luck Rod"},
            Default = "Carbon Rod",
            Callback = function(val)
                Kaitun.StarterRod = val
            end,
            Multi = false
        })

        Section_KaitunSettings:AddToggle("Toggle_KaitunAutoEnchant", {
            Title = "Auto Enchant",
            Description = "Roll Enchant Stones at Altar after reaching target rod",
            Default = true,
            Callback = function(val)
                Kaitun.AutoEnchant = val
            end
        })

        Section_KaitunSettings:AddDropdown("MultiDropdown_TargetEnchantsKaitun", {
            Title = "Target Enchants",
            Values = {"Leprechaun 2", "Mutation Hunter 2", "Perfection", "Prismatic 1", "Cursed 1", "Empowered 1", "Reeler 1"},
            Default = {"Leprechaun 2", "Mutation Hunter 2", "Perfection"},
            Callback = function(vals)
                Kaitun.SelectedEnchants = vals or {}
            end,
            Multi = true
        })

        Section_KaitunSettings:AddToggle("Toggle_KaitunAFKAfter", {
            Title = "AFK After Complete",
            Description = "Keep farming at AFK spot after finishing target goal",
            Default = true,
            Callback = function(val)
                Kaitun.AFKAfterComplete = val
            end
        })

        Section_KaitunSettings:AddDropdown("Dropdown_KaitunAFKSpot", {
            Title = "AFK Spot",
            Values = {"Crystal Depth", "Ancient Ruins", "Ancient Jungle", "Sacred Temple", "Coral Reefs", "Sisyphus Statue", "Treasure Room", "Pirate Cove", "Highwind Isles", "Fisherman"},
            Default = "Crystal Depth",
            Callback = function(val)
                Kaitun.AFKSpot = val
            end,
            Multi = false
        })

        local Section_KaitunAutoSell = KaitunTab:AddSection("Kaitun Auto Sell", "rbxassetid://10709818626")

        Section_KaitunAutoSell:AddToggle("Toggle_KaitunAutoSell", {
            Title = "Auto Sell",
            Description = "Automatically sell non-favorited fish during Kaitun loop",
            Default = true,
            Callback = function(val)
                Kaitun.AutoSell = val
            end
        })

        Section_KaitunAutoSell:AddDropdown("Dropdown_KaitunSellMethod", {
            Title = "Sell Method",
            Values = {"Fish Count", "Timer Interval"},
            Default = "Fish Count",
            Callback = function(val)
                Kaitun.SellMethod = val
            end,
            Multi = false
        })

        Section_KaitunAutoSell:AddInput("Input_KaitunCustomSellThreshold", {
            Title = "Sell Limit",
            Description = "Fish count or interval seconds depending on Sell Method",
            Placeholder = "15",
            Default = "15",
            Callback = function(text)
                local num = tonumber(text)
                if num and num > 0 then
                    Kaitun.SellThreshold = math.clamp(num, 1, 500)
                    Kaitun.SellInterval = math.clamp(num, 5, 3600)
                end
            end,
            Finished = true
        })

        Section_KaitunAutoSell:AddButton({
            Title = "Sell All Now",
            Callback = function()
                task.spawn(function()
                    if Kaitun_SellAll() then
                        UpdateKaitunParagraphOnce()
                        NotifySuccess("Auto Sell", "Sold all non-favorited fish!")
                    else
                        NotifyWarning("Auto Sell", "Sell failed or bag empty.")
                    end
                end)
            end
        })

        task.defer(function()
            local best = Kaitun_GetBestRod()
            if best then
                Kaitun.ActiveRodName = best.Name
                Kaitun_TuneQuantumBeta(best)
            end
            UpdateKaitunParagraphOnce()
        end)
    end)
end

if MainTab then
    pcall(function()
        local Section_MainTab_2 = MainTab:AddSection("Auto Enchant", "rbxassetid://10723376114")

        local enchantParagraph = Section_MainTab_2:AddParagraph({
            Title = "Enchant Status",
            Content = "Rod Active = <font color='#FFB6C1'>None</font>\nEnchant Now = <font color='#87CEEB'>None</font>\nBasic Stone = <font color='#FFD700'>0</font>\nEvolved Stone = <font color='#00FF7F'>0</font>\nStone Type = <font color='#DDA0DD'>" .. _G.SelectedStoneType .. "</font>"
        })

        local lastRod, lastEnchant, lastBasicStones, lastEvolvedStones, lastType = "", "", -1, -1, ""
        local function UpdateEnchantStatus(force)
            pcall(function()
                local basicStones = gStone()
                local evolvedStones = gEvolvedStone()
                local rod = getEquippedRodName()
                local enchantId = getCurrentRodEnchant()
                local enchantName = "None"

                if enchantId then
                    for name, id in pairs(enchantIdMap) do
                        if id == enchantId then
                            enchantName = name
                            break
                        end
                    end
                end

                if force or rod ~= lastRod or enchantName ~= lastEnchant or basicStones ~= lastBasicStones or evolvedStones ~= lastEvolvedStones or _G.SelectedStoneType ~= lastType then
                    SafeUpdateParagraph(enchantParagraph, string.format(
                        "Rod Active = <font color='#FFB6C1'>%s</font>\n" ..
                        "Enchant Now = <font color='#87CEEB'>%s</font>\n" ..
                        "Basic Stone = <font color='#FFD700'>%d</font>\n" ..
                        "Evolved Stone = <font color='#00FF7F'>%d</font>\n" ..
                        "Stone Type = <font color='#DDA0DD'>%s</font>",
                        rod, enchantName, basicStones, evolvedStones, _G.SelectedStoneType
                    ))
                    lastRod, lastEnchant, lastBasicStones, lastEvolvedStones, lastType = rod, enchantName, basicStones, evolvedStones, _G.SelectedStoneType
                end
            end)
        end

        local stoneTypeValues = {"Enchant Stones", "Evolved Enchant Stone"}
        Section_MainTab_2:AddDropdown("Dropdown_EnchantStoneType", { Title = "Enchant Stone Type", Values = stoneTypeValues, Default = stoneTypeValues[1],  Callback = function(val) _G.SelectedStoneType = val end, Multi = false })

        local basicEnchantValues = {"Big Hunter 1", "Cursed 1", "Empowered 1", "Glistening 1", "Gold Digger 1", "Leprechaun 1", "Leprechaun 2", "Mutation Hunter 1", "Mutation Hunter 2", "Prismatic 1", "Reeler 1", "Stargazer 1", "Stormhunter 1", "XPerienced 1"}
        Section_MainTab_2:AddDropdown("Dropdown_TargetEnchantBasicStones", { Title = "Target Enchant (Basic Stones)", Values = basicEnchantValues, Default = basicEnchantValues[1],  Callback = function(val) _G.TargetEnchantBasic = val end, Multi = false })

        local evolvedEnchantValues = {"Prismatic 1", "Cursed 1", "Gold Digger 1", "Empowered 1", "SECRET Hunter", "Shark Hunter", "Stargazer II", "Stormhunter II", "Mutation Hunter II", "Leprechaun II", "Reeler II", "Mutation Hunter III", "Fairy Hunter 1"}
        Section_MainTab_2:AddDropdown("Dropdown_TargetEnchantEvolvedStones", { Title = "Target Enchant (Evolved Stones)", Values = evolvedEnchantValues, Default = evolvedEnchantValues[1],  Callback = function(val) _G.TargetEnchantEvolved = val end, Multi = false })

        Section_MainTab_2:AddButton({
            Title = "Refresh Enchant Status",
            Callback = function()
                UpdateEnchantStatus(true)
            end
        })

        Section_MainTab_2:AddToggle("Toggle_AutoEnchant", {
            Title = "Auto Enchant", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.AutoEnchant = val
                if val then
                    task.spawn(function()
                        while _G.AutoEnchant do
                            UpdateEnchantStatus()
                            pcall(function()
                                local targetEnchant = (_G.SelectedStoneType == "Evolved Enchant Stone")
                                    and _G.TargetEnchantEvolved
                                    or _G.TargetEnchantBasic

                                local currentId = getCurrentRodEnchant()
                                local targetId = enchantIdMap[targetEnchant]

                                if currentId == targetId then
                                    _G.AutoEnchant = false
                                    UpdateEnchantStatus(true)
                                    Fluent:Notify({
                                        Title = "Auto Enchant",
                                        Content = "Target Tercapai: " .. targetEnchant,
                                        Duration = 5
                                    })
                                    return
                                end

                                local stones = findEnchantStones()
                                if #stones > 0 then
                                    Events.equipItemRemote:FireServer(stones[1].UUID, "Enchant Stones")
                                    task.wait(0.8)

                                    local slot = countDisplayImageButtons() - 2
                                    if slot < 1 then slot = 1 end

                                    Events.equipToolRemote:FireServer(slot)
                                    task.wait(0.8)
                                    Events.activateAltar:FireServer()
                                end
                            end)
                            task.wait(4)
                        end
                    end)
                end
            end
        })

        Section_MainTab_2:AddButton({ Title = "Teleport to Altar", Callback = function() teleportTo("Enchanting Altar"); NotifySuccess("Teleport", "Teleported to Enchanting Altar!") end })

        local Section_MainTab_3 = MainTab:AddSection("Second Enchant", "rbxassetid://10723376114")

        local TRANSCENDED_STONE_ID = 246
        local SECOND_ALTAR_POS = Vector3.new(1479.587, 128.295, -604.224)
        local SECOND_ALTAR_LOOK = Vector3.new(-0.298, 0.000, -0.955)

        local ENCHANT_ROD_LIST = {
            {Name = "Luck Rod", ID = 79}, {Name = "Carbon Rod", ID = 76}, {Name = "Grass Rod", ID = 85},
            {Name = "Demascus Rod", ID = 77}, {Name = "Ice Rod", ID = 78}, {Name = "Lucky Rod", ID = 4},
            {Name = "Midnight Rod", ID = 80}, {Name = "Steampunk Rod", ID = 6}, {Name = "Chrome Rod", ID = 7},
            {Name = "Flourescent Rod", ID = 255}, {Name = "Astral Rod", ID = 5}, {Name = "Ares Rod", ID = 126},
            {Name = "Angler Rod", ID = 168}, {Name = "Ghostfin Rod", ID = 169}, {Name = "Element Rod", ID = 257},
            {Name = "Hazmat Rod", ID = 256}, {Name = "Bamboo Rod", ID = 258}
        }

        local ENCHANT2_MAPPING = {
            ["Cursed I"] = 12, ["Big Hunter I"] = 3, ["Empowered I"] = 9, ["Glistening I"] = 1,
            ["Gold Digger I"] = 4, ["Leprechaun I"] = 5, ["Leprechaun II"] = 6,
            ["Mutation Hunter I"] = 7, ["Mutation Hunter II"] = 14, ["Perfection"] = 15,
            ["Prismatic I"] = 13, ["Reeler I"] = 2, ["Stargazer I"] = 8,
            ["Stormhunter I"] = 11, ["Experienced I"] = 10,
        }
        local ENCHANT2_NAMES = {}
        for name, _ in pairs(ENCHANT2_MAPPING) do table.insert(ENCHANT2_NAMES, name) end

        local _G_SecondEnchant = {
            selectedRodUUID = nil,
            selectedEnchantNames = {},
            selectedSecretFish = {},
            targetStoneAmount = 1,
            makeStoneState = false,
            secondEnchantState = false,
            makeStoneThread = nil,
            secondEnchantThread = nil,
            tradeDelay = 1.0,
            secretFishUUIDMap = {},
        }

        local function GetUUIDByRodID(targetID)
            local replion = GetPlayerDataReplion()
            if not replion then return nil end
            local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
            if not ok or not inv or not inv["Fishing Rods"] then return nil end
            for _, rod in ipairs(inv["Fishing Rods"]) do
                if tonumber(rod.Id) == targetID then return rod.UUID end
            end
            return nil
        end

        local function GetSecretFishOptions()
            local options = {}
            local uuidMap = {}
            local replion = GetPlayerDataReplion()
            if not replion then return options, uuidMap end
            local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
            if not ok or not inv or not inv.Items then return options, uuidMap end
            for _, item in ipairs(inv.Items) do
                local hasWeight = item.Metadata and item.Metadata.Weight
                local isFishType = item.Type == "Fish" or (item.Identifier and tostring(item.Identifier):lower():find("fish"))
                if not hasWeight and not isFishType then continue end
                local _, rarity = GetFishNameAndRarity(item)
                if not rarity or rarity:upper() ~= "SECRET" then continue end
                local name = item.Identifier or "Unknown"
                if ItemUtility then
                    local itemData = ItemUtility:GetItemData(item.Id)
                    if itemData and itemData.Data and itemData.Data.Name then name = itemData.Data.Name end
                end
                if item.Metadata and item.Metadata.Weight then
                    name = string.format("%s (%.1fkg)", name, item.Metadata.Weight)
                end
                if item.IsFavorite or item.Favorited then name = name .. " [FAV]" end
                table.insert(options, name)
                uuidMap[name] = item.UUID
            end
            table.sort(options)
            return options, uuidMap
        end

        local function CheckIfSecondEnchantReached(rodUUID)
            local replion = GetPlayerDataReplion()
            if not replion then return true end
            local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
            if not ok or not inv or not inv["Fishing Rods"] then return true end
            local targetRod = nil
            for _, rod in ipairs(inv["Fishing Rods"]) do
                if rod.UUID == rodUUID then targetRod = rod; break end
            end
            if not targetRod then return true end
            local metadata = targetRod.Metadata or {}
            local currentEnchant2 = metadata.EnchantId2
            if not currentEnchant2 then return false end
            for _, targetName in ipairs(_G_SecondEnchant.selectedEnchantNames) do
                local targetID = ENCHANT2_MAPPING[targetName]
                if targetID and currentEnchant2 == targetID then return true end
            end
            return false
        end

        local function GetTranscendedStoneUUID()
            local replion = GetPlayerDataReplion()
            if not replion then return nil end
            local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
            if not ok or not inv or not inv.Items then return nil end
            for _, item in ipairs(inv.Items) do
                if tonumber(item.Id) == TRANSCENDED_STONE_ID and item.UUID then return item.UUID end
            end
            return nil
        end

        local function UnequipAllEquippedItems()
            local RE_UnequipItem = GetServerRemote("RE/UnequipItem")
            if not RE_UnequipItem then
                warn("[QH] RE/UnequipItem tidak ditemukan!")
                return
            end
            local replion = GetPlayerDataReplion()
            if not replion then return end
            local ok, equipped = pcall(function() return replion:GetExpect("EquippedItems") end)
            if ok and equipped then
                for _, uuid in ipairs(equipped) do
                    pcall(function() RE_UnequipItem:FireServer(uuid) end)
                    task.wait(0.05)
                end
            end
            local equippedSkin = replion:Get("EquippedSkinUUID")
            if equippedSkin and equippedSkin ~= "" then
                pcall(function() RE_UnequipItem:FireServer(equippedSkin) end)
                task.wait(0.1)
            end
        end

        local RF_CreateTranscendedStone = GetServerRemote("RF/CreateTranscendedStone")
        local RE_ActivateSecondEnchantingAltar = GetServerRemote("RE/ActivateSecondEnchantingAltar")

        local function RunMakeStoneLoop()
            if _G_SecondEnchant.makeStoneThread then
                pcall(function() task.cancel(_G_SecondEnchant.makeStoneThread) end)
            end
            _G_SecondEnchant.makeStoneThread = task.spawn(function()
                local createdCount = 0

                local hrp = getHRP()
                if hrp then
                    TeleportTo(CFrame.new(SECOND_ALTAR_POS, SECOND_ALTAR_POS + SECOND_ALTAR_LOOK) * CFrame.new(0, 0.5, 0))
                end
                task.wait(1)
                while _G_SecondEnchant.makeStoneState and createdCount < _G_SecondEnchant.targetStoneAmount do
                    local _, currentMap = GetSecretFishOptions()
                    local fishToSacrifice = nil
                    for name, uuid in pairs(currentMap) do
                        if table.find(_G_SecondEnchant.selectedSecretFish, name) then
                            fishToSacrifice = uuid
                            break
                        end
                    end
                    if not fishToSacrifice then
                        NotifyInfo("Make Stone", "Ikan target habis!")
                        break
                    end
                    NotifyInfo("Make Stone", "Sacrificing ikan...")
                    UnequipAllEquippedItems()
                    task.wait(0.3)
                    if Events.equipItemRemote then
                        pcall(function() Events.equipItemRemote:FireServer(fishToSacrifice, "Fish") end)
                    end
                    task.wait(0.5)
                    if Events.equipToolRemote then
                        pcall(function() Events.equipToolRemote:FireServer(2) end)
                    end
                    task.wait(0.8)
                    if RF_CreateTranscendedStone then
                        local ok = pcall(function() RF_CreateTranscendedStone:InvokeServer() end)
                        if ok then
                            createdCount = createdCount + 1
                            NotifySuccess("Make Stone", string.format("Stone %d/%d dibuat!", createdCount, _G_SecondEnchant.targetStoneAmount))
                        else
                            NotifyError("Make Stone", "Gagal buat stone!")
                        end
                    else
                        NotifyError("Make Stone", "Remote CreateTranscendedStone tidak ditemukan!")
                        break
                    end
                    task.wait(1.5)
                end
                _G_SecondEnchant.makeStoneState = false
                if Events.equipToolRemote then
                    pcall(function() Events.equipToolRemote:FireServer(0) end)
                end
            end)
        end

        local function RunSecondEnchantLoop(rodUUID)
            if _G_SecondEnchant.secondEnchantThread then
                pcall(function() task.cancel(_G_SecondEnchant.secondEnchantThread) end)
            end
            _G_SecondEnchant.secondEnchantThread = task.spawn(function()
                UnequipAllEquippedItems()
                task.wait(0.5)
                local hrp = getHRP()
                if hrp then
                    TeleportTo(CFrame.new(SECOND_ALTAR_POS, SECOND_ALTAR_POS + SECOND_ALTAR_LOOK) * CFrame.new(0, 0.5, 0))
                end
                task.wait(1.5)
                NotifySuccess("2nd Enchant", "Rolling slot ke-2...")
                while _G_SecondEnchant.secondEnchantState do
                    if CheckIfSecondEnchantReached(rodUUID) then
                        NotifySuccess("2nd Enchant", "Target enchant didapatkan!")
                        break
                    end
                    local stoneUUID = GetTranscendedStoneUUID()
                    if not stoneUUID then
                        NotifyError("2nd Enchant", "Transcended Stone habis!")
                        break
                    end
                    if Events.equipItemRemote then
                        pcall(function() Events.equipItemRemote:FireServer(rodUUID, "Fishing Rods") end)
                    end
                    task.wait(0.2)
                    if Events.equipItemRemote then
                        pcall(function() Events.equipItemRemote:FireServer(stoneUUID, "Enchant Stones") end)
                    end
                    task.wait(0.2)
                    if Events.equipToolRemote then
                        pcall(function() Events.equipToolRemote:FireServer(2) end)
                    end
                    task.wait(0.3)
                    if RE_ActivateSecondEnchantingAltar then
                        pcall(function() RE_ActivateSecondEnchantingAltar:FireServer() end)
                    else
                        NotifyError("2nd Enchant", "Remote ActivateSecondEnchantingAltar tidak ditemukan!")
                        break
                    end
                    task.wait(_G_SecondEnchant.tradeDelay)
                    if Events.equipToolRemote then
                        pcall(function() Events.equipToolRemote:FireServer(0) end)
                    end
                    task.wait(0.5)
                end
                _G_SecondEnchant.secondEnchantState = false
            end)
        end

        local secretFishOptions, secretFishUUIDMap = GetSecretFishOptions()
        if #secretFishOptions == 0 then
            secretFishOptions = {"(Tidak ada ikan Secret di inventory)"}
        end
        _G_SecondEnchant.secretFishUUIDMap = secretFishUUIDMap

        local secretFishDropdown = nil
        pcall(function()
            secretFishDropdown = Section_MainTab_3:AddDropdown("MultiDropdown_SelectSecretFishSacrifice", {
                Title = "Select Secret Fish",
                Description = "Pilih ikan SECRET untuk dijadikan Transcended Stone",
                Values = secretFishOptions,
                Default = {},
                Callback = function(values)
                    local cleanVals = {}
                    for _, v in pairs(values or {}) do
                        if typeof(v) == "string" and not v:find("Tidak ada") then
                            table.insert(cleanVals, v)
                        end
                    end
                    _G_SecondEnchant.selectedSecretFish = cleanVals
                end, Multi = true
            })
        end)

        pcall(function()
            Section_MainTab_3:AddButton({
                Title = "Refresh Secret Fish",
                Icon = "rbxassetid://10734933222",
                Callback = function()
                    local newOptions, newMap = GetSecretFishOptions()
                    _G_SecondEnchant.secretFishUUIDMap = newMap
                    local opts = #newOptions > 0 and newOptions or {"(Tidak ada ikan Secret di inventory)"}
                    pcall(function()
                        if secretFishDropdown and secretFishDropdown.SetValues then
                            secretFishDropdown:SetValues(opts)
                        end
                    end)
                    _G_SecondEnchant.selectedSecretFish = {}
                    NotifySuccess("Secret Fish", #newOptions .. " ikan SECRET ditemukan!")
                end
            })
        end)

        pcall(function()
            Section_MainTab_3:AddInput("Input_AmounttoMake", {
                Title = "Stone Amount",
                Description = "Berapa banyak Transcended Stone yang ingin dibuat?",
                Default = "1",
                Placeholder = "1",
                Callback = function(input)
                    local num = tonumber(input)
                    if num and num > 0 then
                        _G_SecondEnchant.targetStoneAmount = num
                    end
                end, Finished = true
            })
        end)

        pcall(function()
            Section_MainTab_3:AddToggle("Toggle_AutoMakeTranscendedStones", {
                Title = "Auto Craft Stones",
                Description = "Otomatis ubah ikan SECRET terpilih jadi Transcended Stone",
                Default = false,
                Callback = function(state)
                    if not _uiReady then return end
                    _G_SecondEnchant.makeStoneState = state
                    if state then
                        if #_G_SecondEnchant.selectedSecretFish == 0 then
                            NotifyError("Make Stone", "Pilih minimal 1 ikan SECRET!")
                            return
                        end
                        RunMakeStoneLoop()
                    else
                        if _G_SecondEnchant.makeStoneThread then
                            pcall(function() task.cancel(_G_SecondEnchant.makeStoneThread) end)
                        end
                        NotifyInfo("Make Stone", "Dihentikan.")
                    end
                end
            })
        end)

        local rodNameList = {}
        for _, v in ipairs(ENCHANT_ROD_LIST) do table.insert(rodNameList, v.Name) end
        if #rodNameList == 0 then rodNameList = {"Luck Rod"} end

        local rodDropdown = nil
        pcall(function()
            rodDropdown = Section_MainTab_3:AddDropdown("Dropdown_SelectRodfor2ndEnchant", {
                Title = "Select Rod",
                Description = "Pilih rod target yang ada di inventory",
                Values = rodNameList,
                Default = rodNameList[1],
                Callback = function(name)
                    _G_SecondEnchant.selectedRodUUID = nil
                    for _, v in ipairs(ENCHANT_ROD_LIST) do
                        if v.Name == name or v.Title == name then
                            local foundUUID = GetUUIDByRodID(v.ID)
                            if foundUUID then
                                _G_SecondEnchant.selectedRodUUID = foundUUID
                                NotifySuccess("Rod", "Target: " .. name)
                            else
                                NotifyError("Rod", name .. " tidak ditemukan di inventory!")
                            end
                            break
                        end
                    end
                end, Multi = false
            })
        end)

        pcall(function()
            Section_MainTab_3:AddButton({
                Title = "Check Rod",
                Icon = "rbxassetid://10734933222",
                Callback = function()
                    NotifyInfo("Rod", "Verifikasi ulang...")
                    if _G_SecondEnchant.selectedRodUUID then
                        NotifySuccess("Rod", "UUID terverifikasi!")
                    else
                        NotifyWarning("Rod", "Belum ada rod yang dipilih atau belum di inventory.")
                    end
                end
            })
        end)

        pcall(function()
            Section_MainTab_3:AddDropdown("MultiDropdown_Target2ndEnchant", {
                Title = "Target Enchant",
                Description = "Pilih enchant yang diinginkan di slot ke-2",
                Values = ENCHANT2_NAMES,
                Default = {},
                Callback = function(names)
                    local cleanNames = {}
                    for _, n in pairs(names or {}) do
                        if typeof(n) == "string" then
                            table.insert(cleanNames, n)
                        end
                    end
                    _G_SecondEnchant.selectedEnchantNames = cleanNames
                end, Multi = true
            })
        end)

        pcall(function()
            Section_MainTab_3:AddInput("Input_SecondEnchantDelay", {
                Title = "Roll Delay",
                Description = "Jeda waktu per roll enchant ke-2",
                Default = "1.0",
                Placeholder = "1.0",
                Callback = function(input)
                    local num = tonumber(input)
                    if num and num >= 0.1 then
                        _G_SecondEnchant.tradeDelay = num
                    end
                end, Finished = true
            })
        end)

        pcall(function()
            Section_MainTab_3:AddToggle("Toggle_AutoSecondEnchant", {
                Title = "Auto 2nd Enchant",
                Description = "Auto roll slot ke-2 pakai Transcended Stone",
                Default = false,
                Callback = function(state)
                    if not _uiReady then return end
                    _G_SecondEnchant.secondEnchantState = state
                    if state then
                        if not _G_SecondEnchant.selectedRodUUID then
                            NotifyError("2nd Enchant", "Pilih Rod dulu!")
                            return
                        end
                        if #_G_SecondEnchant.selectedEnchantNames == 0 then
                            NotifyError("2nd Enchant", "Pilih target enchant!")
                            return
                        end
                        RunSecondEnchantLoop(_G_SecondEnchant.selectedRodUUID)
                    else
                        if _G_SecondEnchant.secondEnchantThread then
                            pcall(function() task.cancel(_G_SecondEnchant.secondEnchantThread) end)
                        end
                        NotifyInfo("2nd Enchant", "Dihentikan.")
                    end
                end
            })
        end)

        pcall(function()
            Section_MainTab_3:AddButton({
                Title = "Teleport 2nd Altar",
                Description = "TP ke Temple Guardian di Ancient Jungle",
                Callback = function()
                    local hrp = getHRP()
                    if hrp then
                        TeleportTo(CFrame.new(SECOND_ALTAR_POS, SECOND_ALTAR_POS + SECOND_ALTAR_LOOK) * CFrame.new(0, 0.5, 0))
                        NotifySuccess("TP", "Berhasil ke Second Altar!")
                    end
                end
            })
        end)

        local Section_MainTab_4 = MainTab:AddSection("Cave & Pirates", "rbxassetid://10723376114")
        Section_MainTab_4:AddButton({
            Title = "Open Cave Wall",
            Callback = function()
                task.spawn(function()
                    if not Events.searchItemPickedUp then Events.searchItemPickedUp = GetServerRemote("RF/SearchItemPickedUp") end
                    if not Events.gainAccessToMaze then Events.gainAccessToMaze = GetServerRemote("RE/GainAccessToMaze") end
                    if not Events.searchItemPickedUp or not Events.gainAccessToMaze then NotifyError("Cave", "Remote tidak ditemukan!"); return end
                    for i = 1, 4 do pcall(function() Events.searchItemPickedUp:FireServer("TNT") end); task.wait(0.7) end
                    task.wait(1.5); pcall(function() Events.gainAccessToMaze:FireServer() end)
                    NotifySuccess("Cave Wall", "Berhasil dibuka!")
                end)
            end
        })

        local function getAvailablePirateChests()
            local chests = {}
            local seen = {}
            local storage = workspace:FindFirstChild("PirateChestStorage")
            if storage then
                for _, chest in ipairs(storage:GetChildren()) do
                    if not seen[chest] then
                        local part = findPirateChestPart(chest)
                        if part then
                            seen[chest] = true
                            table.insert(chests, chest)
                        end
                    end
                end
            end
            local treasureFolder = workspace:FindFirstChild("Treasure") or workspace:FindFirstChild("Chests")
            if treasureFolder then
                for _, chest in ipairs(treasureFolder:GetChildren()) do
                    if not seen[chest] then
                        local part = findPirateChestPart(chest)
                        if part then
                            seen[chest] = true
                            table.insert(chests, chest)
                        end
                    end
                end
            end
            return chests
        end

        local function openAllPirateChestsOnce()
            local hrp = getHRP()
            if not hrp then return end
            local savedPos = hrp.CFrame
            local chests = getAvailablePirateChests()
            if #chests == 0 then
                NotifyWarning("Pirate Chest", "Tidak ada pirate chest yang tersedia saat ini.")
                return
            end
            NotifyInfo("Pirate Chest", "Ditemukan " .. #chests .. " chest. Membuka...")
            local claimed = 0
            for i, chest in ipairs(chests) do
                if interactPirateChest(chest, savedPos) then
                    claimed = claimed + 1
                end
                task.wait(0.3)
            end
            TeleportTo(savedPos * CFrame.new(0, 15, 0))
            task.wait(0.2)
            TeleportTo(savedPos)
            NotifySuccess("Pirate Chest", "Selesai! Claim " .. claimed .. " chest & kembali ke posisi semula.")
        end

        Section_MainTab_4:AddButton({
            Title = "Open Pirate Chests",
            Description = "Teleport ke semua pirate chest yang ada, claim, lalu kembali ke posisi semula",
            Callback = function()
                task.spawn(openAllPirateChestsOnce)
            end
        })

        Section_MainTab_4:AddToggle("Toggle_AutoOpenPirateChest", {
            Title = "Auto Pirate Chest",
            Description = "Auto scan berkala, teleport ke chest, claim, dan kembali ke posisi semula",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.AutoOpenPirateChest = val
                if val then
                    task.spawn(function()
                        while _G.AutoOpenPirateChest do
                            local hrp = getHRP()
                            if hrp then
                                local savedPos = hrp.CFrame
                                local chests = getAvailablePirateChests()
                                if #chests > 0 then
                                    local claimed = 0
                                    for _, chest in ipairs(chests) do
                                        if not _G.AutoOpenPirateChest then break end
                                        if interactPirateChest(chest, savedPos) then
                                            claimed = claimed + 1
                                        end
                                        task.wait(0.3)
                                    end
                                    TeleportTo(savedPos * CFrame.new(0, 15, 0))
                                    task.wait(0.2)
                                    TeleportTo(savedPos)
                                    if claimed > 0 then
                                        NotifySuccess("Pirate Chest", "Claim " .. claimed .. " chest & kembali ke posisi awal!")
                                    end
                                end
                            end
                            task.wait(4)
                        end
                    end)
                end
            end
        })

        local Section_MainTab_5 = MainTab:AddSection("Crystal & Cave", "rbxassetid://10723376114")
        Section_MainTab_5:AddButton({
            Title = "Consume Cave Crystal",
            Callback = function()
                if not Events.ConsumeCaveCrystal then Events.ConsumeCaveCrystal = GetServerRemote("RF/ConsumeCaveCrystal") end
                if Events.ConsumeCaveCrystal then
                    pcall(function() Events.ConsumeCaveCrystal:InvokeServer() end)
                    task.wait(1.5); equipRod(); NotifySuccess("Cave Crystal", "Berhasil!")
                else NotifyError("Cave Crystal", "Remote tidak ditemukan!") end
            end
        })
        Section_MainTab_5:AddToggle("Toggle_AutoConsumeCaveCrystal", {
            Title = "Auto Consume Cave Crystal", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.autoConsumeCaveCrystal = val
                if val then
                    if not Events.ConsumeCaveCrystal then Events.ConsumeCaveCrystal = GetServerRemote("RF/ConsumeCaveCrystal") end
                    _G.caveCrystalTask = task.spawn(function()
                        while _G.autoConsumeCaveCrystal do
                            pcall(function() if Events.ConsumeCaveCrystal then Events.ConsumeCaveCrystal:InvokeServer() end end)
                            task.wait(1.5); equipRod(); task.wait(1800)
                        end
                    end)
                    NotifySuccess("Auto Crystal", "Aktif - setiap 30 menit!")
                else
                    if _G.caveCrystalTask then pcall(function() task.cancel(_G.caveCrystalTask) end) end
                end
            end
        })

        local Section_MainTab_Potion = MainTab:AddSection("Potion Automation", "rbxassetid://10723376114")

        local potionMap = {
            ["Aurora Borealis Potion"] = 32,
            ["Bloxy Cola"] = 23,
            ["Carrot 1 Potion"] = 19,
            ["Coin Potion"] = 2,
            ["Dark Megalodon Hunt Potion"] = 36,
            ["Easter 1 Potion"] = 20,
            ["Glacial Serpent Hunt Potion"] = 38,
            ["Halloween Forgotten Potion"] = 50,
            ["Halloween Luck Potion"] = 52,
            ["Halloween Secret Potion"] = 51,
            ["Hot Cocoa"] = 61,
            ["Love 1 Potion"] = 15,
            ["Luck 1 Potion"] = 1,
            ["Luck 2 Potion"] = 6,
            ["Luck 3 Potion"] = 18,
            ["Luck 4 Potion"] = 29,
            ["Megalodon Hunt Potion"] = 33,
            ["Meteor Shower Potion"] = 34,
            ["Mutation 1 Potion"] = 4,
            ["Mutation 2 Potion"] = 26,
            ["Mutation 3 Potion"] = 27,
            ["Mutation 4 Potion"] = 28,
            ["Peppermint Mocha"] = 62,
            ["Reel 3 Potion"] = 30,
            ["Reel 4 Potion"] = 31,
            ["Thunderzilla Hunt Potion"] = 41,
            ["Volcano Eruption Potion"] = 35,
        }

        local potionNames = {}
        for name in pairs(potionMap) do
            table.insert(potionNames, name)
        end
        table.sort(potionNames)

        local selectedPotions = {}

        local function getPotionRemote()
            local r = nil
            if net then
                pcall(function()
                    r = net:FindFirstChild("RF/ConsumePotion")
                end)
            end
            if not r then
                pcall(function()
                    local packages = ReplicatedStorage:FindFirstChild("Packages")
                    local index = packages and packages:FindFirstChild("_Index")
                    if index then
                        for _, folder in ipairs(index:GetChildren()) do
                            if folder.Name:find("sleitnick_net") then
                                local netF = folder:FindFirstChild("net")
                                if netF then
                                    r = netF:FindFirstChild("RF/ConsumePotion")
                                    if r then break end
                                end
                            end
                        end
                    end
                end)
            end
            if not r then
                pcall(function()
                    r = ReplicatedStorage:FindFirstChild("RF/ConsumePotion", true)
                end)
            end
            return r
        end

        local function findPotionUUID(potionId, potionName)
            local uuid = nil
            local totalCount = 0
            local sourceBucket = nil
            pcall(function()
                local replion = GetPlayerDataReplion()
                local inv = replion and replion:GetExpect("Inventory")
                if not inv then return end

                local function searchIn(list, bucketName)
                    if list and type(list) == "table" then
                        for _, item in pairs(list) do
                            if type(item) == "table" then
                                local qty = tonumber(item.Quantity) or tonumber(item.Count) or 1
                                if qty > 0 then
                                    local match = false
                                    if tonumber(item.Id) == potionId then
                                        match = true
                                    elseif item.Identifier and tostring(item.Identifier):lower() == potionName:lower() then
                                        match = true
                                    elseif item.Name and tostring(item.Name):lower() == potionName:lower() then
                                        match = true
                                    end
                                    if match then
                                        if not uuid and item.UUID then
                                            uuid = item.UUID
                                            sourceBucket = bucketName
                                        end
                                        totalCount = totalCount + qty
                                    end
                                end
                            end
                        end
                    end
                end

                searchIn(inv.Potions, "Potions")
                searchIn(inv.Items, "Items")
                searchIn(inv.Consumables, "Consumables")
                searchIn(inv.Gears, "Gears")
                searchIn(inv.Drinks, "Drinks")
            end)
            return uuid, totalCount, sourceBucket
        end

        local function getActivePotionIds()
            local active = {}
            local hasTable = false
            pcall(function()
                local replion = GetPlayerDataReplion()
                local eq = replion and replion:Get("EquippedPotions")
                if type(eq) == "table" then
                    hasTable = true
                    local now = workspace:GetServerTimeNow()
                    for _, entry in pairs(eq) do
                        if type(entry) == "table" and entry.Id then
                            local exp = tonumber(entry.Expires)
                            if not exp or exp == 0 or exp > now then
                                active[tonumber(entry.Id)] = true
                            end
                        end
                    end
                end
            end)
            return active, hasTable
        end

        local function doConsumePotions(skipActive)
            local r = getPotionRemote()
            local rDrink = GetServerRemote("RF/ConsumeDrink") or (net and net:FindFirstChild("RF/ConsumeDrink"))
            if not r and not rDrink then
                NotifyError("Consume Potion", "Remote RF/ConsumePotion tidak ditemukan!")
                return false
            end
            if #selectedPotions == 0 then
                NotifyWarning("Consume Potion", "Pilih potion terlebih dahulu di dropdown!")
                return false
            end

            Tasks.potionCooldowns = Tasks.potionCooldowns or {}
            local nowClock = os.clock()
            local activeIds, hasActiveTable = getActivePotionIds()
            local successCount = 0
            for _, name in ipairs(selectedPotions) do
                local pId = potionMap[name]
                local cdUntil = pId and (Tasks.potionCooldowns[pId] or 0) or 0
                if pId and not (skipActive and ((hasActiveTable and activeIds[pId]) or nowClock < cdUntil)) then
                    local uuid, count, bucket = findPotionUUID(pId, name)
                    local consumed = false
                    local errMsg = nil

                    if uuid and count > 0 then
                        if r and bucket ~= "Gears" and bucket ~= "Drinks" then
                            local ok, res, resErr = pcall(function()
                                return r:InvokeServer(uuid, 1)
                            end)
                            if ok and res then
                                consumed = true
                            elseif ok and type(resErr) == "string" then
                                errMsg = resErr
                            elseif not ok then
                                errMsg = tostring(res)
                            end
                        end

                        if not consumed and rDrink then
                            local okD, resD, errD = pcall(function()
                                return rDrink:InvokeServer(uuid)
                            end)
                            if okD and resD then
                                consumed = true
                            elseif okD and type(errD) == "string" and not errMsg then
                                errMsg = errD
                            end
                        end

                        if not consumed and r and (bucket == "Gears" or bucket == "Drinks") then
                            local ok, res, resErr = pcall(function()
                                return r:InvokeServer(uuid, 1)
                            end)
                            if ok and res then
                                consumed = true
                            elseif ok and type(resErr) == "string" and not errMsg then
                                errMsg = resErr
                            end
                        end
                    end

                    if consumed then
                        Tasks.potionCooldowns[pId] = os.clock() + 30
                        successCount = successCount + 1
                        NotifySuccess("Potion", "Berhasil consume: " .. name .. (count > 1 and (" (Sisa: " .. (count - 1) .. ")") or ""))
                    else
                        if skipActive then
                            Tasks.potionCooldowns[pId] = os.clock() + (count > 0 and 45 or 60)
                        end
                        if not skipActive then
                            if count == 0 then
                                NotifyWarning("Potion", name .. " tidak ada di inventory kamu!")
                            else
                                NotifyError("Potion", "Gagal consume " .. name .. (errMsg and (": " .. errMsg) or ""))
                            end
                        end
                    end
                    task.wait(0.35)
                end
            end

            if successCount > 0 then
                task.wait(0.4)
                pcall(equipRod)
            end
            return successCount > 0
        end

        Section_MainTab_Potion:AddDropdown("MultiDropdown_SelectPotion", {
            Title = "Select Potion",
            Description = "Pilih satu atau beberapa potion yang ingin digunakan",
            Values = potionNames,
            Default = {},
            Callback = function(val)
                selectedPotions = {}
                local seen = {}
                if type(val) == "table" then
                    for k, v in pairs(val) do
                        local pName = nil
                        if typeof(v) == "string" and v ~= "" then
                            pName = v
                        elseif typeof(k) == "string" and v == true then
                            pName = k
                        end
                        if pName and not seen[pName] then
                            seen[pName] = true
                            table.insert(selectedPotions, pName)
                        end
                    end
                elseif type(val) == "string" and val ~= "" then
                    table.insert(selectedPotions, val)
                end
            end,
            Multi = true
        })

        Section_MainTab_Potion:AddButton({
            Title = "Consume Potion",
            Description = "Langsung consume potion yang dipilih sekarang",
            Callback = function()
                task.spawn(function()
                    doConsumePotions(false)
                end)
            end
        })

        Section_MainTab_Potion:AddToggle("Toggle_AutoConsumePotion", {
            Title = "Auto Potion",
            Description = "Otomatis consume potion pilihan saat efek habis",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                Config.AutoConsumePotion = val
                _G.autoConsumePotion = val
                if val then
                    if #selectedPotions == 0 then
                        NotifyWarning("Auto Potion", "Pilih potion terlebih dahulu di dropdown!")
                    end
                    if Tasks.potionTask then
                        pcall(function() task.cancel(Tasks.potionTask) end)
                    end
                    Tasks.potionTask = task.spawn(function()
                        local lastFallbackRun = 0
                        while _G.autoConsumePotion and Config.AutoConsumePotion do
                            if #selectedPotions > 0 then
                                local _, hasActiveTable = getActivePotionIds()
                                if hasActiveTable then
                                    doConsumePotions(true)
                                elseif (os.clock() - lastFallbackRun) >= 1800 then
                                    lastFallbackRun = os.clock()
                                    doConsumePotions(false)
                                end
                            end
                            task.wait(10)
                        end
                    end)
                    NotifySuccess("Auto Potion", "Aktif - otomatis cek dan consume saat efek habis!")
                else
                    if Tasks.potionTask then
                        pcall(function() task.cancel(Tasks.potionTask) end)
                        Tasks.potionTask = nil
                    end
                    NotifyInfo("Auto Potion", "Nonaktif.")
                end
            end
        })

        local function ClickTopDialogButton()
            local candidates = {}
            for _, gui in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
                if gui:IsA("ScreenGui") or gui:IsA("BillboardGui") or gui:IsA("SurfaceGui") then
                    for _, obj in ipairs(gui:GetDescendants()) do
                        if (obj:IsA("TextButton") or obj:IsA("ImageButton")) and obj.Visible and obj.Active and obj.Enabled then
                            local text = ""
                            pcall(function() text = obj.Text or "" end)
                            local priority = 2
                            if text:lower():find("claim") or text:lower():find("divine") then
                                priority = 1
                            end
                            table.insert(candidates, { Btn = obj, Priority = priority, Text = text })
                        end
                    end
                end
            end
            table.sort(candidates, function(a, b)
                if a.Priority ~= b.Priority then return a.Priority < b.Priority end
                return a.Text < b.Text
            end)
            if #candidates > 0 then
                pcall(function() candidates[1].Btn:Activate() end)
                return true
            end
            return false
        end

        local function ClaimDivinePower()
            local hrp = getHRP()
            if not hrp then NotifyError("Divine Power", "Character tidak ditemukan!"); return false end
            local savedCFrame = hrp.CFrame
            local lucid = nil
            pcall(function()
                local npcFolder = Workspace:FindFirstChild("NPC")
                if npcFolder then lucid = npcFolder:FindFirstChild("Lucid") end
                if not lucid then
                    for _, obj in ipairs(Workspace:GetDescendants()) do
                        if obj:IsA("Model") and obj.Name == "Lucid" then lucid = obj; break end
                    end
                end
            end)
            if not lucid then NotifyError("Divine Power", "NPC Lucid tidak ditemukan!"); return false end
            local targetPart = lucid.PrimaryPart or lucid:FindFirstChildWhichIsA("BasePart")
            if not targetPart then NotifyError("Divine Power", "NPC Lucid tidak punya primary part!"); return false end
            NotifyInfo("Divine Power", "Teleport ke Lucid...")
            TeleportTo(targetPart.CFrame * CFrame.new(0, 3, 0))
            task.wait(0.6)
            pcall(function()
                local prompt, click = findPirateChestInteraction(lucid)
                if prompt then
                    local hold = prompt.HoldDuration or 0.7
                    if typeof(fireproximityprompt) == "function" then
                        fireproximityprompt(prompt, 1, hold)
                    else
                        prompt:InputHoldBegin()
                        task.wait(hold + 0.2)
                        prompt:InputHoldEnd()
                    end
                elseif click and typeof(fireclickdetector) == "function" then
                    fireclickdetector(click)
                end
            end)
            task.wait(1)
            local claimed = false
            for i = 1, 5 do
                if ClickTopDialogButton() then claimed = true; break end
                task.wait(0.6)
            end
            task.wait(1)
            if savedCFrame then TeleportTo(savedCFrame) end
            if claimed then
                NotifySuccess("Divine Power", "Berhasil claim divine power! Kembali ke posisi semula.")
                return true
            end
            NotifyWarning("Divine Power", "Gagal claim divine power.")
            return false
        end

        local Section_MainTab_Divine = MainTab:AddSection("Divine Power", "rbxassetid://10723376114")
        Section_MainTab_Divine:AddButton({
            Title = "Claim Divine Power",
            Description = "Teleport ke NPC Lucid, interaksi, pilih claim, lalu kembali",
            Callback = function()
                ClaimDivinePower()
            end
        })

        Section_MainTab_Divine:AddToggle("Toggle_AutoClaimDivinePower", {
            Title = "Auto Claim Divine Power",
            Description = "Auto claim divine power setiap 5 menit",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.autoClaimDivinePower = val
                if val then
                    if _G.autoClaimDivinePowerThread then pcall(function() task.cancel(_G.autoClaimDivinePowerThread) end) end
                    _G.autoClaimDivinePowerThread = task.spawn(function()
                        while _G.autoClaimDivinePower do
                            ClaimDivinePower()
                            task.wait(300)
                        end
                    end)
                    NotifySuccess("Divine Power", "Auto claim aktif")
                else
                    if _G.autoClaimDivinePowerThread then pcall(function() task.cancel(_G.autoClaimDivinePowerThread) end) end
                    NotifyWarning("Divine Power", "Auto claim dimatikan")
                end
            end
        })

        local Section_MainTab_6 = MainTab:AddSection("Fishing Radar", "rbxassetid://10723376114")
        Section_MainTab_6:AddToggle("Toggle_EnableFishingRadar", {
            Title = "Fishing Radar", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                Config.FishingRadar = val
                if not Events.UpdateFishingRadar then Events.UpdateFishingRadar = GetServerRemote("RF/UpdateFishingRadar") end
                if Events.UpdateFishingRadar then
                    pcall(function() Events.UpdateFishingRadar:InvokeServer(val) end)
                    NotifyInfo("Fishing Radar", val and "Radar aktif!" or "Radar nonaktif.")
                else NotifyError("Fishing Radar", "Remote tidak ditemukan!") end
            end
        })

        local Section_MainTab_7 = MainTab:AddSection("Auto Atlantis Machine", "rbxassetid://10723376114")
        Section_MainTab_7:AddToggle("Toggle_AutoAtlantisMachine", {
            Title = "Auto Atlantis Machine",
            Description = "Auto: Cek ikan -> TP -> Buka UI -> Sacrifice -> Sell -> Balik fishing",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                AtlantisConfig.AutoAtlantisMachine = val
                if val then
                    local hrp = getHRP()
                    if hrp then AtlantisConfig.LastFishingPosition = hrp.CFrame end
                    RunAutoAtlantisMachine()
                    NotifySuccess("Atlantis", "Auto Atlantis Machine aktif!")
                else
                    StopAutoAtlantisMachine()
                end
            end
        })
        Section_MainTab_7:AddButton({
            Title = "Sacrifice Now",
            Description = "Sacrifice semua ikan Rare+ sekarang",
            Callback = function()
                local hrp = getHRP()
                if hrp then AtlantisConfig.LastFishingPosition = hrp.CFrame end
                task.spawn(function()
                    local success = SacrificeAllFishToAtlantis()
                    if not success then
                        NotifyError("Atlantis", "Gagal / tidak ada ikan Rare+!")
                    end
                end)
            end
        })

        local Section_MainTab_8 = MainTab:AddSection("Event Teleport", "rbxassetid://10723376114")
        Section_MainTab_8:AddButton({ Title = "TP Leviathan", Callback = function() local hrp = getHRP(); if hrp then TeleportTo(CFrame.new(3474.053,-287.775,3472.634)) end end })
        Section_MainTab_8:AddButton({ Title = "TP Thunderzilla", Callback = function() local hrp = getHRP(); if hrp then TeleportTo(CFrame.new(2067.866,2.028,10.831)) end end })

        local Section_MainTab_Elemental = MainTab:AddSection("Elemental Event", "rbxassetid://10723376114")

        local ElementalEventState = {
            ["Storm Elemental Event"] = {
                Active = false,
                StartTime = 0,
                Duration = 3600,
                Keywords = {
                    "a massive storm is occurring",
                    "a massive storm is accurring",
                    "a storm is occurring",
                    "a storm is accurring",
                    "storm is occurring",
                    "storm is accurring",
                    "massive storm",
                    "storm elemental event",
                    "storm elemental",
                    "storm event",
                    "a storm has started",
                    "storm has started",
                    "storm started",
                    "a storm has arrived",
                    "a storm is brewing",
                    "stormshell brute"
                },
                EndKeywords = {
                    "storm has ended",
                    "storm has passed",
                    "storm has cleared",
                    "storm is over",
                    "storm cleared",
                    "storm ended"
                },
                CFrame = LOCATIONS["Elemental Island (Storm Area)"] or CFrame.new(-853.494629, 93.8661575, 5541.74609, 0.68788904, -3.32617915e-08, 0.725815892, 2.66287898e-08, 1, 2.05894359e-08, -0.725815892, 5.1643525e-09, 0.68788904)
            },
            ["Blizzard Elemental Event"] = {
                Active = false,
                StartTime = 0,
                Duration = 3600,
                Keywords = {
                    "a blizzard has started",
                    "blizzard has started",
                    "a blizzard is occurring",
                    "blizzard is occurring",
                    "blizzard is accurring",
                    "blizzard elemental event",
                    "blizzard elemental",
                    "blizzard event",
                    "blizzard started",
                    "a blizzard has arrived",
                    "wintertusk mammofin"
                },
                EndKeywords = {
                    "blizzard has ended",
                    "blizzard has passed",
                    "blizzard has cleared",
                    "blizzard is over",
                    "blizzard cleared",
                    "blizzard ended"
                },
                CFrame = LOCATIONS["Elemental Island (Blizzard Area)"] or CFrame.new(-1082.68604, 124.093239, 5538.86182, -0.394805819, 5.95509704e-08, -0.918764591, -6.92057398e-08, 1, 9.45550127e-08, 0.918764591, 1.00914647e-07, -0.394805819)
            },
            ["Volcano Elemental Event"] = {
                Active = false,
                StartTime = 0,
                Duration = 3600,
                Keywords = {
                    "the volcano has erupted",
                    "volcano has erupted",
                    "volcano is erupting",
                    "volcano eruption",
                    "volcano elemental event",
                    "volcano elemental",
                    "volcano event",
                    "volcanic event",
                    "volcanic elemental",
                    "volcano erupted",
                    "pyrocoil"
                },
                EndKeywords = {
                    "volcano has stopped",
                    "volcano has calmed",
                    "volcano is over",
                    "volcano cleared",
                    "volcano eruption ended",
                    "volcano ended",
                    "eruption has ended"
                },
                CFrame = LOCATIONS["Elemental Island (Volcano Area)"] or CFrame.new(-619.441223, 107.02948, 5522.54736, -0.351876795, 4.22376578e-09, 0.936046302, 3.75576299e-08, 1, 9.60624735e-09, -0.936046302, 3.85358945e-08, -0.351876795)
            }
        }

        local selectedElementalEvents = {
            ["Storm Elemental Event"] = true
        }

        local function resolveCanonicalEventKey(query)
            if not query then return nil end
            local q = tostring(query):lower():gsub("^%s*(.-)%s*$", "%1")
            if q == "" then return nil end

            if q == "storm elemental event" or q == "storm event" or q == "storm" or q == "stormy" or q == "heavy storm" or q == "massive storm" or q:find("storm elemental") or q:find("storm started") or q:find("storm has started") or q:find("storm is occurring") or q:find("storm is accurring") or q:find("massive storm") or q:find("a storm has") then
                return "Storm Elemental Event"
            elseif q == "blizzard elemental event" or q == "blizzard event" or q == "blizzard" or q:find("blizzard elemental") or q:find("blizzard started") or q:find("blizzard has started") or q:find("blizzard is occurring") or q:find("blizzard is accurring") or q:find("a blizzard has") or q:find("wintertusk") then
                return "Blizzard Elemental Event"
            elseif q == "volcano elemental event" or q == "volcano event" or q == "volcano eruption" or q == "volcanic event" or q:find("volcano elemental") or q:find("volcanic elemental") or q:find("volcano is erupting") or q:find("volcano has erupted") or q:find("volcano erupted") or q:find("pyrocoil") then
                return "Volcano Elemental Event"
            end
            return nil
        end

        local function processEventText(text)
            if type(text) ~= "string" or text == "" then return end
            local lower = text:lower()

            for eventKey, info in pairs(ElementalEventState) do
                for _, ekw in ipairs(info.EndKeywords) do
                    if lower:find(ekw, 1, true) then
                        if info.Active then
                            info.Active = false
                            info.StartTime = 0
                            NotifyInfo("Elemental Event", "Event Selesai: " .. eventKey)
                        end
                        return
                    end
                end
            end

            for eventKey, info in pairs(ElementalEventState) do
                for _, kw in ipairs(info.Keywords) do
                    if lower:find(kw, 1, true) then
                        if not info.Active then
                            info.Active = true
                            info.StartTime = tick()
                            NotifySuccess("Elemental Event", "Event Terdeteksi: " .. eventKey .. "!")
                        end
                        return
                    end
                end
            end
        end

        local function extractAndProcessAnyData(...)
            local args = {...}
            for _, val in ipairs(args) do
                if type(val) == "string" then
                    processEventText(val)
                elseif type(val) == "table" then
                    for _, k in ipairs({"Text", "Message", "Content", "Title", "Description", "Header", "Body", "EventName", "Name", "Desc", "Weather", "Event"}) do
                        if val[k] and type(val[k]) == "string" then
                            processEventText(val[k])
                        end
                    end
                    for _, sub in pairs(val) do
                        if type(sub) == "string" then
                            processEventText(sub)
                        elseif type(sub) == "table" then
                            for _, sub2 in pairs(sub) do
                                if type(sub2) == "string" then
                                    processEventText(sub2)
                                end
                            end
                        end
                    end
                end
            end
        end

        local elementalHooksActive = false
        local elementalHookConns = {}
        local elementalPatchedControllers = false

        local function StartElementalEventHooks()
            if elementalHooksActive then return end
            elementalHooksActive = true

            pcall(function()
                if net then
                    for _, rem in ipairs(net:GetChildren()) do
                        if rem:IsA("RemoteEvent") then
                            table.insert(elementalHookConns, rem.OnClientEvent:Connect(function(...)
                                if not elementalHooksActive then return end
                                extractAndProcessAnyData(...)
                            end))
                        end
                    end
                end
            end)

            if not elementalPatchedControllers then
                elementalPatchedControllers = true
                pcall(function()
                    local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
                    if ctrlFolder then
                        for _, mod in ipairs(ctrlFolder:GetChildren()) do
                            if mod:IsA("ModuleScript") then
                                pcall(function()
                                    local req = require(mod)
                                    if type(req) == "table" then
                                        for _, fnName in ipairs({"DeliverNotification", "Notify", "ShowNotification", "DeliverTextNotification", "SendNotification", "OnNotification"}) do
                                            if type(req[fnName]) == "function" then
                                                local orig = req[fnName]
                                                req[fnName] = function(...)
                                                    if elementalHooksActive then
                                                        extractAndProcessAnyData(...)
                                                    end
                                                    return orig(...)
                                                end
                                            end
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end)
            end

            pcall(function()
                local playerGui = LocalPlayer:WaitForChild("PlayerGui", 5)
                if playerGui then
                    local function monitorGui(gui)
                        if not elementalHooksActive then return end
                        if gui:IsA("ScreenGui") and (gui.Name == "Text Notifications" or gui.Name:lower():find("notif") or gui.Name:lower():find("announc") or gui.Name:lower():find("message")) then
                            local function checkDesc(d)
                                if not elementalHooksActive then return end
                                if d:IsA("TextLabel") or d:IsA("TextBox") then
                                    processEventText(d.Text)
                                    table.insert(elementalHookConns, d:GetPropertyChangedSignal("Text"):Connect(function()
                                        if elementalHooksActive then
                                            processEventText(d.Text)
                                        end
                                    end))
                                end
                            end
                            for _, d in ipairs(gui:GetDescendants()) do checkDesc(d) end
                            table.insert(elementalHookConns, gui.DescendantAdded:Connect(checkDesc))
                        end
                    end

                    for _, g in ipairs(playerGui:GetChildren()) do monitorGui(g) end
                    table.insert(elementalHookConns, playerGui.ChildAdded:Connect(monitorGui))
                end
            end)

            pcall(function()
                local TextChatService = game:GetService("TextChatService")
                if TextChatService then
                    table.insert(elementalHookConns, TextChatService.MessageReceived:Connect(function(msg)
                        if elementalHooksActive and msg and msg.Text then
                            processEventText(msg.Text)
                        end
                    end))
                end
                table.insert(elementalHookConns, LocalPlayer.Chatted:Connect(function(msg)
                    if elementalHooksActive and msg then processEventText(msg) end
                end))
            end)
        end

        local function StopElementalEventHooks()
            elementalHooksActive = false
            for _, conn in ipairs(elementalHookConns) do
                pcall(function() conn:Disconnect() end)
            end
            table.clear(elementalHookConns)
        end

        local function checkControllersForEvents()
            local activeList = {}
            pcall(function()
                local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
                if not ctrlFolder then return end
                for _, ctrlName in ipairs({"WeatherController", "EventController", "EnvironmentController", "WorldController", "NotificationController", "ZoneController"}) do
                    local ctrl = Controllers[ctrlName]
                    if not ctrl and ctrlFolder:FindFirstChild(ctrlName) then
                        local ok, req = pcall(require, ctrlFolder[ctrlName])
                        if ok and req then
                            Controllers[ctrlName] = req
                            ctrl = req
                        end
                    end
                    if ctrl and type(ctrl) == "table" then
                        for _, methodName in ipairs({"GetCurrentWeather", "GetWeather", "GetActiveEvents", "GetEvents", "GetCurrentEvent", "GetActiveWeather"}) do
                            if type(ctrl[methodName]) == "function" then
                                local ok, res = pcall(ctrl[methodName], ctrl)
                                if ok and res then
                                    if type(res) == "string" then
                                        local key = resolveCanonicalEventKey(res)
                                        if key then activeList[key] = true end
                                    elseif type(res) == "table" then
                                        for k, v in pairs(res) do
                                            local itemStr = type(v) == "string" and v or (type(v) == "table" and (v.Name or v.Weather or v.Event or v.Id or "")) or tostring(k)
                                            local key = resolveCanonicalEventKey(tostring(itemStr))
                                            if key then activeList[key] = true end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)
            return activeList
        end

        local function checkReplionForEvents()
            local activeList = {}
            pcall(function()
                if Replion and Replion.Client then
                    local replions = nil
                    if type(Replion.Client.GetReplions) == "function" then
                        replions = Replion.Client:GetReplions()
                    elseif type(Replion.Client.Replions) == "table" then
                        replions = Replion.Client.Replions
                    end
                    if replions then
                        for _, rep in pairs(replions) do
                            pcall(function()
                                if type(rep) == "table" and type(rep.GetExpect) == "function" then
                                    local name = tostring(rep.Name or ""):lower()
                                    if name:find("weather") or name:find("event") or name:find("world") or name:find("environment") then
                                        for _, field in ipairs({"ActiveEvents", "Events", "Weather", "CurrentWeather", "CurrentEvent", "ActiveWeather"}) do
                                            local ok, val = pcall(function() return rep:GetExpect(field) end)
                                            if ok and val then
                                                if type(val) == "string" then
                                                    local key = resolveCanonicalEventKey(val)
                                                    if key then activeList[key] = true end
                                                elseif type(val) == "table" then
                                                    for k, v in pairs(val) do
                                                        local s = tostring(type(k) == "string" and k or v)
                                                        local key = resolveCanonicalEventKey(s)
                                                        if key then activeList[key] = true end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end)
                        end
                    end
                end
            end)
            return activeList
        end

        local function checkDynamicFolders()
            local activeList = {}
            pcall(function()
                for _, folderName in ipairs({"ActiveEvents", "ActiveWeather", "CurrentEvents"}) do
                    local folder = Workspace:FindFirstChild(folderName) or ReplicatedStorage:FindFirstChild(folderName)
                    if folder then
                        for _, child in ipairs(folder:GetChildren()) do
                            local key = resolveCanonicalEventKey(child.Name)
                            if key then activeList[key] = true end
                            if child:IsA("StringValue") and child.Value ~= "" then
                                local k2 = resolveCanonicalEventKey(child.Value)
                                if k2 then activeList[k2] = true end
                            end
                        end
                    end
                end
            end)
            return activeList
        end

        local function isElementalEventActive(eventQuery)
            local eventKey = resolveCanonicalEventKey(eventQuery)
            if not eventKey then return false end
            local info = ElementalEventState[eventKey]
            if not info then return false end

            if info.Active then
                local elapsed = tick() - info.StartTime
                if elapsed <= (info.Duration or 3600) then
                    return true
                else
                    info.Active = false
                    info.StartTime = 0
                end
            end

            if checkControllersForEvents()[eventKey] then
                info.Active = true
                info.StartTime = tick()
                return true
            end
            if checkReplionForEvents()[eventKey] then
                info.Active = true
                info.StartTime = tick()
                return true
            end
            if checkDynamicFolders()[eventKey] then
                info.Active = true
                info.StartTime = tick()
                return true
            end

            return false
        end

        local elementalAutoTPState = false
        local elementalAutoTPThread = nil
        local elementalSavedCFrame = nil
        local elementalCurrentEvent = nil

        local function runElementalEventLoop()
            while elementalAutoTPState do
                pcall(function()
                    if elementalCurrentEvent then
                        local stillActive = isElementalEventActive(elementalCurrentEvent)
                        if not stillActive then
                            NotifyInfo("Elemental Event", "Event " .. tostring(elementalCurrentEvent) .. " selesai! Kembali ke posisi semula...")
                            if elementalSavedCFrame then
                                task.wait(0.5)
                                TeleportTo(elementalSavedCFrame)
                            end
                            elementalCurrentEvent = nil
                            elementalSavedCFrame = nil
                        end
                    else
                        for evName, isSelected in pairs(selectedElementalEvents) do
                            if isSelected then
                                local canonicalKey = resolveCanonicalEventKey(evName)
                                if canonicalKey and isElementalEventActive(canonicalKey) then
                                    local targetData = ElementalEventState[canonicalKey]
                                    if targetData and targetData.CFrame then
                                        local hrp = getHRP()
                                        if hrp then
                                            elementalSavedCFrame = hrp.CFrame
                                            elementalCurrentEvent = canonicalKey
                                            NotifySuccess("Elemental Event", "Event " .. tostring(canonicalKey) .. " aktif! Teleporting ke lokasi...")
                                            TeleportTo(targetData.CFrame)
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)
                task.wait(1)
            end
        end

        Section_MainTab_Elemental:AddDropdown("MultiDropdown_SelectElementalEvent", {
            Title = "Select Event",
            Values = {"Storm Elemental Event", "Blizzard Elemental Event", "Volcano Elemental Event"},
            Default = {"Storm Elemental Event"},
            Multi = true,
            Callback = function(val)
                selectedElementalEvents = {}
                if typeof(val) == "table" then
                    for k, v in pairs(val) do
                        if v == true then
                            selectedElementalEvents[k] = true
                        elseif typeof(v) == "string" then
                            selectedElementalEvents[v] = true
                        end
                    end
                elseif typeof(val) == "string" then
                    selectedElementalEvents[val] = true
                end
            end
        })

        local function CleanupElementalHooksIfIdle()
            if not elementalAutoTPState and not regulatorState then
                StopElementalEventHooks()
            end
        end

        Section_MainTab_Elemental:AddToggle("Toggle_AutoElementalEvent", {
            Title = "Auto TP Event",
            Description = "Scan event aktif -> Teleport -> Balik ke posisi awal saat selesai",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                elementalAutoTPState = state
                if state then
                    local hasSelected = false
                    for _, v in pairs(selectedElementalEvents) do
                        if v then hasSelected = true; break end
                    end
                    if not hasSelected then
                        NotifyWarning("Elemental Event", "Pilih minimal 1 event di dropdown!")
                        elementalAutoTPState = false
                        return
                    end

                    StartElementalEventHooks()
                    if elementalAutoTPThread then
                        pcall(function() task.cancel(elementalAutoTPThread) end)
                    end
                    elementalAutoTPThread = task.spawn(runElementalEventLoop)
                    NotifySuccess("Elemental Event", "Auto Event Aktif! Memindai event...")
                else
                    CleanupElementalHooksIfIdle()
                    if elementalAutoTPThread then
                        pcall(function() task.cancel(elementalAutoTPThread) end)
                        elementalAutoTPThread = nil
                    end
                    if elementalCurrentEvent and elementalSavedCFrame then
                        NotifyInfo("Elemental Event", "Auto Event dimatikan. Kembali ke posisi awal...")
                        TeleportTo(elementalSavedCFrame)
                    end
                    elementalCurrentEvent = nil
                    elementalSavedCFrame = nil
                    NotifyInfo("Elemental Event", "Auto Event Dimatikan.")
                end
            end
        })

        local Section_MainTab_Regulator = MainTab:AddSection("Repair Regulator", "rbxassetid://10723376114")

        Section_MainTab_Regulator:AddParagraph({
            Title = "Regulator Guide",
            Content = "1. Pilih Regulator yang ingin diperbaiki di dropdown.\n2. Aktifkan toggle 'Auto Repair Regulator'.\n3. Saat Event terkait aktif, script otomatis teleport ke Area Event & equip rod.\n4. Silakan aktifkan fitur Auto Fishing manual yang ingin kamu gunakan.\n5. Setelah item khusus didapatkan, script otomatis unequip rod, teleport ke mesin regulator, dan berinteraksi dengan ProximityPrompt untuk memperbaiki mesin.\n6. Karakter akan otomatis kembali ke posisi semula setelah selesai atau saat event berakhir."
        })

        local REGULATOR_CONFIG = {
            ["Atmospheric Regulator"] = {
                EventName = "Storm Elemental Event",
                AreaCFrame = LOCATIONS["Elemental Island (Storm Area)"] or CFrame.new(-853.494629, 93.8661575, 5541.74609, 0.68788904, -3.32617915e-08, 0.725815892, 2.66287898e-08, 1, 2.05894359e-08, -0.725815892, 5.1643525e-09, 0.68788904),
                MachineCFrame = CFrame.new(-929.786743, 85.3661575, 5554.45117, -0.996223509, -2.47479495e-08, -0.0868259594, -2.45438905e-08, 1, -3.41774364e-09, 0.0868259594, -1.27378985e-09, -0.996223509),
                ItemName = "Stormshell Brute",
                ItemId = 1198
            },
            ["Glacial Regulator"] = {
                EventName = "Blizzard Elemental Event",
                AreaCFrame = LOCATIONS["Elemental Island (Blizzard Area)"] or CFrame.new(-1082.68604, 124.093239, 5538.86182, -0.394805819, 5.95509704e-08, -0.918764591, -6.92057398e-08, 1, 9.45550127e-08, 0.918764591, 1.00914647e-07, -0.394805819),
                MachineCFrame = CFrame.new(-1081.87744, 124.093239, 5547.81152, -0.666997313, -8.72993127e-08, 0.745060146, -5.40679324e-08, 1, 6.87677968e-08, -0.745060146, 5.58407409e-09, -0.666997313),
                ItemName = "Wintertusk Mammofin",
                ItemId = nil
            },
            ["Magma Regulator"] = {
                EventName = "Volcano Elemental Event",
                AreaCFrame = LOCATIONS["Elemental Island (Volcano Area)"] or CFrame.new(-619.441223, 107.02948, 5522.54736, -0.351876795, 4.22376578e-09, 0.936046302, 3.75576299e-08, 1, 9.60624735e-09, -0.936046302, 3.85358945e-08, -0.351876795),
                MachineCFrame = LOCATIONS["Elemental Volcano"] or CFrame.new(-729.789978, 107.056473, 5347.83008, -0.639170587, 9.75507248e-08, 0.769065022, 8.95694043e-08, 1, -5.24020685e-08, -0.769065022, 3.53908334e-08, -0.639170587),
                ItemName = "Pyrocoil",
                ItemId = 1197
            }
        }

        local selectedRegulators = {
            ["Atmospheric Regulator"] = true
        }

        local regulatorState = false
        local regulatorThread = nil
        local regulatorSavedPos = nil

        local function hasRequiredItemInInventory(targetItemName, targetItemId)
            local count = 0
            local targetNameLower = targetItemName and targetItemName:lower() or nil
            local targetIdNum = tonumber(targetItemId) or nil

            pcall(function()
                local replion = GetPlayerDataReplion and GetPlayerDataReplion()
                if replion then
                    local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
                    if ok and inv then
                        for categoryName, catItems in pairs(inv) do
                            if type(catItems) == "table" then
                                for _, item in pairs(catItems) do
                                    if type(item) == "table" then
                                        local iId = tonumber(item.Id)
                                        local iName = tostring(item.Name or item.Id or ""):lower()
                                        if (targetIdNum and iId == targetIdNum) or (targetNameLower and iName:find(targetNameLower, 1, true)) then
                                            local q = tonumber(item.Quantity or item.Count or 1) or 1
                                            count = count + q
                                        end
                                    elseif type(item) == "string" or type(item) == "number" then
                                        local iId = tonumber(item)
                                        local iName = tostring(item):lower()
                                        if (targetIdNum and iId == targetIdNum) or (targetNameLower and iName:find(targetNameLower, 1, true)) then
                                            count = count + 1
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)

            pcall(function()
                local lp = Players.LocalPlayer
                local bp = lp and lp:FindFirstChild("Backpack")
                if bp then
                    for _, tool in ipairs(bp:GetChildren()) do
                        local tName = tool.Name:lower()
                        local tId = tonumber(tool:GetAttribute("ItemId"))
                        if (targetIdNum and tId == targetIdNum) or (targetNameLower and tName:find(targetNameLower, 1, true)) then
                            count = count + 1
                        end
                    end
                end
                local char = lp and lp.Character
                if char then
                    for _, tool in ipairs(char:GetChildren()) do
                        if tool:IsA("Tool") then
                            local tName = tool.Name:lower()
                            local tId = tonumber(tool:GetAttribute("ItemId"))
                            if (targetIdNum and tId == targetIdNum) or (targetNameLower and tName:find(targetNameLower, 1, true)) then
                                count = count + 1
                            end
                        end
                    end
                end
            end)

            return count > 0, count
        end

        local function unequipAllTools()
            pcall(function()
                local char = LocalPlayer.Character
                if char and char:FindFirstChildOfClass("Humanoid") then
                    char.Humanoid:UnequipTools()
                end
                local RE_Unequip = GetServerRemote("RE/UnequipToolFromHotbar") or GetServerRemote("RF/UnequipToolFromHotbar")
                if RE_Unequip then
                    pcall(function()
                        if RE_Unequip:IsA("RemoteEvent") then
                            RE_Unequip:FireServer()
                        elseif RE_Unequip:IsA("RemoteFunction") then
                            RE_Unequip:InvokeServer()
                        end
                    end)
                end
                if Events.unequip then
                    pcall(function() Events.unequip:FireServer() end)
                end
            end)
        end

        local function triggerNearestProximityPrompt(maxDist)
            maxDist = maxDist or 35
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return false end

            local targetPrompt = nil
            local closestDist = maxDist

            for _, desc in ipairs(Workspace:GetDescendants()) do
                if desc:IsA("ProximityPrompt") and desc.Enabled then
                    local pPos = nil
                    if desc.Parent:IsA("BasePart") then
                        pPos = desc.Parent.Position
                    elseif desc.Parent:IsA("Model") and desc.Parent.PrimaryPart then
                        pPos = desc.Parent.PrimaryPart.Position
                    elseif desc.Parent:IsA("Attachment") then
                        pPos = desc.Parent.WorldPosition
                    end

                    if pPos then
                        local d = (hrp.Position - pPos).Magnitude
                        if d < closestDist then
                            closestDist = d
                            targetPrompt = desc
                        end
                    end
                end
            end

            if targetPrompt then
                targetPrompt.RequiresLineOfSight = false
                targetPrompt.MaxActivationDistance = math.max(targetPrompt.MaxActivationDistance or 10, 35)
                local holdTime = (targetPrompt.HoldDuration and targetPrompt.HoldDuration > 0) and targetPrompt.HoldDuration or 0.5

                if typeof(fireproximityprompt) == "function" then
                    pcall(function() fireproximityprompt(targetPrompt, 0) end)
                    pcall(function() fireproximityprompt(targetPrompt, holdTime) end)
                    pcall(function() fireproximityprompt(targetPrompt) end)
                end

                pcall(function() targetPrompt:InputHoldBegin() end)
                task.wait(holdTime + 0.1)
                pcall(function() targetPrompt:InputHoldEnd() end)

                if typeof(fireproximityprompt) == "function" then
                    pcall(function() fireproximityprompt(targetPrompt) end)
                end
                return true
            end
            return false
        end

        local function runAutoRegulatorLoop()
            local activeRegName = nil
            local activePhase = "SCANNING"

            while regulatorState do
                pcall(function()
                    for regName, isSelected in pairs(selectedRegulators) do
                        if isSelected and REGULATOR_CONFIG[regName] then
                            local config = REGULATOR_CONFIG[regName]
                            local hasItem, count = hasRequiredItemInInventory(config.ItemName, config.ItemId)

                            if hasItem and config.MachineCFrame and activePhase ~= "REPAIRING" and activePhase ~= "DONE" then
                                local hrp = getHRP()
                                if hrp and not regulatorSavedPos then
                                    regulatorSavedPos = hrp.CFrame
                                end
                                activePhase = "REPAIRING"
                                NotifySuccess("Auto Regulator", config.ItemName .. " terdeteksi di Inventory! Mempersiapkan perbaikan " .. regName .. "...")
                                unequipAllTools()
                                task.wait(0.5)
                                TeleportTo(config.MachineCFrame)
                                task.wait(1)
                                local interacted = triggerNearestProximityPrompt(35)
                                if interacted then
                                    NotifySuccess("Auto Regulator", "Berhasil berinteraksi dengan Mesin " .. regName .. "!")
                                else
                                    task.wait(1)
                                    triggerNearestProximityPrompt(35)
                                end
                                activePhase = "DONE"
                                NotifySuccess("Auto Regulator", "Proses perbaikan " .. regName .. " selesai!")
                                task.wait(1.5)
                                if regulatorSavedPos then
                                    TeleportTo(regulatorSavedPos)
                                    regulatorSavedPos = nil
                                end
                                activePhase = "SCANNING"
                                activeRegName = nil
                                break
                            elseif not hasItem then
                                local isEventActive = isElementalEventActive(config.EventName)
                                if isEventActive then
                                    if activePhase ~= "FISHING" or activeRegName ~= regName then
                                        local hrp = getHRP()
                                        if hrp and not regulatorSavedPos then
                                            regulatorSavedPos = hrp.CFrame
                                        end
                                        activeRegName = regName
                                        activePhase = "FISHING"
                                        NotifySuccess("Auto Regulator", config.EventName .. " aktif! Teleport ke Area " .. regName .. "...")
                                        TeleportTo(config.AreaCFrame)
                                        task.wait(0.5)
                                        ensureRodEquipped(true)
                                        NotifyInfo("Auto Regulator", "Rod ter-equip! Silakan nyalakan fitur Auto Fishing pilihan Anda untuk mendapatkan " .. config.ItemName .. ".")
                                    else
                                        local gotItem = hasRequiredItemInInventory(config.ItemName, config.ItemId)
                                        if gotItem then
                                            activePhase = "REPAIRING"
                                            NotifySuccess("Auto Regulator", config.ItemName .. " berhasil didapatkan! Memperbaiki mesin " .. regName .. "...")
                                            unequipAllTools()
                                            task.wait(0.5)
                                            if config.MachineCFrame then
                                                TeleportTo(config.MachineCFrame)
                                                task.wait(1)
                                                local interacted = triggerNearestProximityPrompt(35)
                                                if interacted then
                                                    NotifySuccess("Auto Regulator", "Berhasil berinteraksi dengan Mesin " .. regName .. "!")
                                                else
                                                    task.wait(1)
                                                    triggerNearestProximityPrompt(35)
                                                end
                                                activePhase = "DONE"
                                                NotifySuccess("Auto Regulator", "Perbaikan " .. regName .. " selesai!")
                                                task.wait(1.5)
                                                if regulatorSavedPos then
                                                    TeleportTo(regulatorSavedPos)
                                                    regulatorSavedPos = nil
                                                end
                                                activePhase = "SCANNING"
                                                activeRegName = nil
                                            else
                                                NotifyInfo("Auto Regulator", "Item " .. config.ItemName .. " berhasil didapatkan! Mesin " .. regName .. " belum memiliki CFrame lokasi mesin.")
                                                activePhase = "DONE"
                                            end
                                        end
                                    end
                                    break
                                else
                                    if activePhase == "FISHING" and activeRegName == regName then
                                        NotifyWarning("Auto Regulator", config.EventName .. " telah selesai sebelum mendapatkan " .. config.ItemName .. ". Menunggu event berikutnya...")
                                        activePhase = "SCANNING"
                                        activeRegName = nil
                                        if regulatorSavedPos then
                                            TeleportTo(regulatorSavedPos)
                                            regulatorSavedPos = nil
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)
                task.wait(1)
            end
        end

        Section_MainTab_Regulator:AddDropdown("MultiDropdown_SelectRegulator", {
            Title = "Select Regulator",
            Values = {"Atmospheric Regulator", "Glacial Regulator", "Magma Regulator"},
            Default = {"Atmospheric Regulator"},
            Multi = true,
            Callback = function(val)
                selectedRegulators = {}
                if typeof(val) == "table" then
                    for k, v in pairs(val) do
                        if v == true then
                            selectedRegulators[k] = true
                        elseif typeof(v) == "string" then
                            selectedRegulators[v] = true
                        end
                    end
                elseif typeof(val) == "string" then
                    selectedRegulators[val] = true
                end
            end
        })

        Section_MainTab_Regulator:AddToggle("Toggle_AutoRepairRegulator", {
            Title = "Auto Repair Regulator",
            Description = "Auto teleport saat event -> Equip rod -> Deteksi item -> Teleport mesin & klik prompt",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                regulatorState = state
                if state then
                    local hasSelected = false
                    for _, v in pairs(selectedRegulators) do
                        if v then hasSelected = true; break end
                    end
                    if not hasSelected then
                        NotifyWarning("Auto Regulator", "Pilih minimal 1 regulator di dropdown!")
                        regulatorState = false
                        return
                    end

                    StartElementalEventHooks()
                    if regulatorThread then
                        pcall(function() task.cancel(regulatorThread) end)
                    end
                    regulatorThread = task.spawn(runAutoRegulatorLoop)
                    NotifySuccess("Auto Regulator", "Auto Repair Regulator Aktif! Memindai event...")
                else
                    CleanupElementalHooksIfIdle()
                    if regulatorThread then
                        pcall(function() task.cancel(regulatorThread) end)
                        regulatorThread = nil
                    end
                    if regulatorSavedPos then
                        NotifyInfo("Auto Regulator", "Auto Repair Regulator dimatikan. Kembali ke posisi awal...")
                        TeleportTo(regulatorSavedPos)
                        regulatorSavedPos = nil
                    end
                    NotifyInfo("Auto Regulator", "Auto Repair Regulator Dimatikan.")
                end
            end
        })

        local Section_MainTab_ElementalPuzzle = MainTab:AddSection("Elemental Puzzle", "rbxassetid://10723376114")

        Section_MainTab_ElementalPuzzle:AddParagraph({
            Title = "Puzzle Guide",
            Content = "1. Pilih Phase puzzle pada dropdown di bawah.\n2. Aktifkan toggle Auto Solve Puzzle.\n3. Karakter otomatis teleport ke spot mancing phase tersebut dan equip rod.\n4. Aktifkan fitur mancing otomatis pilihan Anda di tab Fishing.\n5. Saat ikan tertangkap, script otomatis unequip rod, teleport ke Altar, memegang ikan, dan melakukan sacrifice.\n6. Script otomatis teleport dan memutar semua cermin sesuai urutan hingga gerbang terbuka."
        })

        local ELEMENTAL_PHASES = {
            ["Phase 1 (Lava)"] = {
                Name = "Phase 1 (Lava)",
                FishName = "Magma Pufferfish",
                FishId = 1187,
                FishAliases = {"magma pufferfish", "magma puffer", "pufferfish magma"},
                FishingSpot = CFrame.new(-756.100159, 7.19089746, 5196.68555, 0.944879889, -6.31763797e-08, 0.327417105, 8.49154063e-08, 1, -5.21001589e-08, -0.327417105, 7.7031153e-08, 0.944879889),
                SacrificeAltar = CFrame.new(-721.80188, 7.28811407, 5195.4292, -0.994552195, 4.42164634e-08, -0.104239859, 7.03306497e-08, 1, -2.46844508e-07, 0.104239859, -2.52831001e-07, -0.994552195),
                Mirrors = {
                    { Name = "Cermin 1", Rotations = 1, CFrame = CFrame.new(-779.189819, 7.28811502, 5125.5708, -0.511352599, -3.8752006e-09, 0.859371006, -7.89878953e-08, 1, -4.2490921e-08, -0.859371006, -8.96077523e-08, -0.511352599) },
                    { Name = "Cermin 2", Rotations = 2, CFrame = CFrame.new(-736.490173, 7.28811502, 5207.13818, -0.999990463, -4.2442001e-09, 0.00437263818, -4.20631352e-09, 1, 8.67364669e-09, -0.00437263818, 8.6551708e-09, -0.999990463) },
                    { Name = "Cermin 3", Rotations = 3, CFrame = CFrame.new(-759.379578, 7.28811502, 5083.60693, 0.972271025, -7.37087049e-08, 0.233856902, 5.42628378e-08, 1, 8.95869121e-08, -0.233856902, -7.44130162e-08, 0.972271025) }
                }
            },
            ["Phase 2 (Ice)"] = {
                Name = "Phase 2 (Ice)",
                FishName = "Tide Crest Dolphin",
                FishId = 1189,
                FishAliases = {"tide crest dolphin", "tidecrest dolphin", "crest dolphin", "tide dolphin"},
                FishingSpot = CFrame.new(-820.321411, 16.9663963, 5086.92334, 0.787774205, -5.13356042e-08, 0.615964115, 9.39224662e-08, 1, -3.67782675e-08, -0.615964115, 8.68258425e-08, 0.787774205),
                SacrificeAltar = CFrame.new(-809.819824, 18.5663929, 5079.64746, 0.786199272, -6.41513722e-08, -0.617973089, 7.11916215e-08, 1, -1.32377531e-08, 0.617973089, -3.35869927e-08, 0.786199272),
                Mirrors = {
                    { Name = "Cermin 1", Rotations = 2, CFrame = CFrame.new(-825.543213, 18.9663944, 5114.33154, -0.905835032, 4.24475033e-08, 0.423630595, -1.46211381e-08, 1, -1.3146321e-07, -0.423630595, -1.2527795e-07, -0.905835032) },
                    { Name = "Cermin 2", Rotations = 3, CFrame = CFrame.new(-804.111267, 18.9663944, 5092.79736, 0.745718658, 5.36010063e-08, -0.666260958, -9.85756472e-08, 1, -2.98812211e-08, 0.666260958, 8.7960089e-08, 0.745718658) }
                }
            },
            ["Phase 3 (Storm)"] = {
                Name = "Phase 3 (Storm)",
                FishName = "Thunderstorm Jelly",
                FishId = 1201,
                FishAliases = {"thunderstorm jelly", "thunderstorm jellyfish", "storm jelly", "thunder jelly"},
                FishingSpot = CFrame.new(-913.693726, 30.0566025, 5119.1626, -0.650854886, 3.75727645e-08, 0.759202182, 1.15351133e-08, 1, -3.96008879e-08, -0.759202182, -1.70169496e-08, -0.650854886),
                SacrificeAltar = CFrame.new(-898.454773, 30.0566025, 5096.11572, 0.855076611, 5.34130162e-09, -0.518501699, 4.79077364e-08, 1, 8.93074912e-08, 0.518501699, -1.01204989e-07, 0.855076611),
                Mirrors = {
                    { Name = "Cermin 1", Rotations = 1, CFrame = CFrame.new(-910.090271, 30.0566044, 5141.2749, -0.979036391, 7.86764858e-08, 0.203685403, 7.98179371e-08, 1, -2.61099387e-09, -0.203685403, 1.37014906e-08, -0.979036391) },
                    { Name = "Cermin 2", Rotations = 2, CFrame = CFrame.new(-964.99054, 30.0566635, 5143.43604, 0.955473065, 9.48174375e-08, 0.295078307, -9.46234877e-08, 1, -1.49358588e-08, -0.295078307, -1.36505269e-08, 0.955473065) },
                    { Name = "Cermin 3", Rotations = 3, CFrame = CFrame.new(-921.886108, 30.0566044, 5101.30762, 0.236201584, 6.64319799e-08, -0.971704066, -1.99023731e-09, 1, 6.78826879e-08, 0.971704066, -1.41000767e-08, 0.236201584) }
                }
            }
        }

        local selectedPuzzlePhase = "Phase 1 (Lava)"

        local function checkItemMatchesPhaseFish(item, phaseConfig)
            if not item or type(item) ~= "table" or not phaseConfig then return false end
            local targetId = tonumber(phaseConfig.FishId)
            local iId = tonumber(item.Id)

            if targetId and iId and iId == targetId then
                return true
            end

            local rawName = tostring(item.Identifier or item.Name or ""):lower()
            if rawName:find("rod") or rawName:find("bait") or rawName:find("potion") or rawName:find("stone") or rawName:find("totem") or rawName:find("boat") then
                return false
            end

            local resolvedName = nil
            if typeof(GetFishNameAndRarity) == "function" then
                pcall(function()
                    local n = GetFishNameAndRarity(item)
                    if n and n ~= "Unknown" then resolvedName = tostring(n):lower() end
                end)
            end
            if not resolvedName and ItemUtility and item.Id then
                pcall(function()
                    local d = ItemUtility:GetItemData(item.Id)
                    if d and d.Data and d.Data.Name then resolvedName = tostring(d.Data.Name):lower() end
                end)
            end

            local testName = resolvedName or rawName
            if testName == "" then return false end

            if testName:find("rod") or testName:find("bait") or testName:find("potion") or testName:find("stone") or testName:find("totem") or testName:find("boat") then
                return false
            end

            if phaseConfig.FishAliases and type(phaseConfig.FishAliases) == "table" then
                for _, alias in ipairs(phaseConfig.FishAliases) do
                    if alias ~= "" and testName:find(alias:lower(), 1, true) then
                        return true
                    end
                end
            end

            if phaseConfig.FishName and phaseConfig.FishName ~= "" then
                local fn = tostring(phaseConfig.FishName):lower()
                if testName:find(fn, 1, true) then
                    return true
                end
            end

            return false
        end

        local function checkToolMatchesPhaseFish(tool, phaseConfig)
            if not tool or not tool:IsA("Tool") or not phaseConfig then return false end
            local tName = tool.Name:lower()

            if tName:find("rod") or tName:find("bait") or tName:find("potion") or tName:find("stone") or tName:find("totem") or tName:find("boat") then
                return false
            end
            if typeof(isRodTool) == "function" and isRodTool(tool) then
                return false
            end

            local targetId = tonumber(phaseConfig.FishId)
            local tId = tonumber(tool:GetAttribute("ItemId")) or tonumber(tool:GetAttribute("Id"))

            if targetId and tId and tId == targetId then
                return true
            end

            if phaseConfig.FishAliases and type(phaseConfig.FishAliases) == "table" then
                for _, alias in ipairs(phaseConfig.FishAliases) do
                    if alias ~= "" and tName:find(alias:lower(), 1, true) then
                        return true
                    end
                end
            end

            if phaseConfig.FishName and phaseConfig.FishName ~= "" then
                local fn = tostring(phaseConfig.FishName):lower()
                if tName:find(fn, 1, true) then
                    return true
                end
            end

            return false
        end

        local function getPhaseFishInfo(phaseConfig)
            if not phaseConfig then return false, 0, nil, nil end
            local count = 0
            local targetUUID = nil
            local targetTool = nil

            pcall(function()
                local replion = GetPlayerDataReplion and GetPlayerDataReplion()
                if replion then
                    local ok, inv = pcall(function()
                        return (replion.GetExpect and replion:GetExpect("Inventory")) or (replion.Get and replion:Get("Inventory"))
                    end)
                    if ok and inv and inv.Items and type(inv.Items) == "table" then
                        for _, item in ipairs(inv.Items) do
                            if type(item) == "table" and item.UUID and checkItemMatchesPhaseFish(item, phaseConfig) then
                                local q = tonumber(item.Count or item.Quantity or 1) or 1
                                count = count + q
                                if not targetUUID then
                                    targetUUID = item.UUID
                                end
                            end
                        end
                    end
                end
            end)

            pcall(function()
                local lp = Players.LocalPlayer
                local containers = {
                    lp and lp.Character,
                    lp and lp:FindFirstChild("Backpack")
                }

                for _, container in ipairs(containers) do
                    if container then
                        for _, tool in ipairs(container:GetChildren()) do
                            if checkToolMatchesPhaseFish(tool, phaseConfig) then
                                if not targetTool then
                                    targetTool = tool
                                end
                                if count == 0 then
                                    count = count + 1
                                end
                            end
                        end
                    end
                end
            end)

            return count > 0, count, targetUUID, targetTool
        end

        local function unequipAllToolsLocal()
            pcall(function()
                local char = LocalPlayer.Character
                if char and char:FindFirstChildOfClass("Humanoid") then
                    char.Humanoid:UnequipTools()
                end
                local RE_Unequip = GetServerRemote("RE/UnequipToolFromHotbar") or GetServerRemote("RF/UnequipToolFromHotbar")
                if RE_Unequip then
                    pcall(function()
                        if RE_Unequip:IsA("RemoteEvent") then
                            RE_Unequip:FireServer()
                        elseif RE_Unequip:IsA("RemoteFunction") then
                            RE_Unequip:InvokeServer()
                        end
                    end)
                end
                if Events.unequip then
                    pcall(function() Events.unequip:FireServer() end)
                end
            end)
        end

        local function equipPhaseFish(phaseConfig)
            local hasFish, count, uuid, tool = getPhaseFishInfo(phaseConfig)
            if not hasFish then return false end

            local lp = Players.LocalPlayer
            local char = lp and lp.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")

            if hum then
                hum:UnequipTools()
                task.wait(0.2)
            end

            if tool and tool.Parent and hum then
                pcall(function() hum:EquipTool(tool) end)
                task.wait(0.3)
            end

            if uuid then
                local RE_Equip = GetServerRemote("RE/EquipItem") or (net and net:FindFirstChild("RE/EquipItem"))
                if RE_Equip then
                    pcall(function()
                        if RE_Equip:IsA("RemoteEvent") then
                            RE_Equip:FireServer(uuid)
                        elseif RE_Equip:IsA("RemoteFunction") then
                            RE_Equip:InvokeServer(uuid)
                        end
                    end)
                    task.wait(0.3)
                end
            end

            return true
        end

        local function triggerPuzzleProximityPrompt(maxDist, holdTimeOverride)
            maxDist = maxDist or 35
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return false end

            local targetPrompt = nil
            local closestDist = maxDist

            for _, desc in ipairs(Workspace:GetDescendants()) do
                if desc:IsA("ProximityPrompt") and desc.Enabled then
                    local pPos = nil
                    if desc.Parent:IsA("BasePart") then
                        pPos = desc.Parent.Position
                    elseif desc.Parent:IsA("Model") and desc.Parent.PrimaryPart then
                        pPos = desc.Parent.PrimaryPart.Position
                    elseif desc.Parent:IsA("Attachment") then
                        pPos = desc.Parent.WorldPosition
                    end

                    if pPos then
                        local d = (hrp.Position - pPos).Magnitude
                        if d < closestDist then
                            closestDist = d
                            targetPrompt = desc
                        end
                    end
                end
            end

            if targetPrompt then
                targetPrompt.RequiresLineOfSight = false
                targetPrompt.MaxActivationDistance = math.max(targetPrompt.MaxActivationDistance or 10, 35)
                local holdTime = holdTimeOverride or ((targetPrompt.HoldDuration and targetPrompt.HoldDuration > 0) and targetPrompt.HoldDuration or 0.3)

                if typeof(fireproximityprompt) == "function" then
                    pcall(function() fireproximityprompt(targetPrompt, 0) end)
                    pcall(function() fireproximityprompt(targetPrompt, holdTime) end)
                    pcall(function() fireproximityprompt(targetPrompt) end)
                end

                pcall(function() targetPrompt:InputHoldBegin() end)
                task.wait(holdTime + 0.1)
                pcall(function() targetPrompt:InputHoldEnd() end)

                if typeof(fireproximityprompt) == "function" then
                    pcall(function() fireproximityprompt(targetPrompt) end)
                end
                return true
            end
            return false
        end

        local function rotateMirrorAt(mirrorCFrame, rotations, mirrorName)
            mirrorName = mirrorName or "Cermin"
            local hrp = getHRP()
            if not hrp then return false end

            TeleportTo(mirrorCFrame)
            task.wait(0.7)

            for i = 1, rotations do
                NotifyInfo("Elemental Puzzle", string.format("Memutar %s (%d/%d)...", mirrorName, i, rotations))
                local ok = triggerPuzzleProximityPrompt(35, 0.2)
                if not ok then
                    task.wait(0.3)
                    triggerPuzzleProximityPrompt(35, 0.2)
                end
                task.wait(0.6)
            end

            NotifySuccess("Elemental Puzzle", string.format("%s berhasil diputar %dx.", mirrorName, rotations))
            return true
        end

        local function sacrificeFishAtAltar(phaseConfig)
            if not phaseConfig or not phaseConfig.SacrificeAltar then
                NotifyWarning("Elemental Puzzle", "Lokasi altar untuk phase ini belum tersedia.")
                return false
            end

            local hasFish = getPhaseFishInfo(phaseConfig)
            if not hasFish then
                NotifyWarning("Elemental Puzzle", "Belum memiliki " .. (phaseConfig.FishName or "ikan yang dibutuhkan") .. ".")
                return false
            end

            NotifyInfo("Elemental Puzzle", "Unequip rod & Teleport ke Altar...")
            unequipAllToolsLocal()
            task.wait(0.4)

            TeleportTo(phaseConfig.SacrificeAltar)
            task.wait(0.8)

            NotifyInfo("Elemental Puzzle", "Memegang " .. (phaseConfig.FishName or "ikan") .. "...")
            equipPhaseFish(phaseConfig)
            task.wait(0.6)

            NotifyInfo("Elemental Puzzle", "Berinteraksi dengan Altar...")
            local interacted = triggerPuzzleProximityPrompt(35, 0.5)
            if not interacted then
                task.wait(0.5)
                triggerPuzzleProximityPrompt(35, 0.5)
            end

            local _, _, uuid = getPhaseFishInfo(phaseConfig)
            if uuid then
                local placeRemote = GetServerRemote("RE/PlacedItem") or GetServerRemote("RE/PlacePressureItem")
                if placeRemote then
                    pcall(function() placeRemote:FireServer(uuid) end)
                end
            end

            task.wait(1)
            NotifySuccess("Elemental Puzzle", "Berhasil sacrifice di Altar.")
            return true
        end

        local function rotateAllPhaseMirrors(phaseConfig)
            if not phaseConfig or not phaseConfig.Mirrors or #phaseConfig.Mirrors == 0 then
                NotifyWarning("Elemental Puzzle", "Data cermin untuk phase ini belum tersedia.")
                return false
            end

            for idx, mirror in ipairs(phaseConfig.Mirrors) do
                rotateMirrorAt(mirror.CFrame, mirror.Rotations, mirror.Name)
                task.wait(0.5)
            end
            NotifySuccess("Elemental Puzzle", "Semua cermin berhasil diputar.")
            return true
        end

        local function formatElementalPuzzleStatus(phaseConfig, statusStep)
            local lines = {}
            local pName = phaseConfig and phaseConfig.Name or selectedPuzzlePhase
            local fName = phaseConfig and phaseConfig.FishName or "Ikan Khusus"
            local hasFish, fCount = getPhaseFishInfo(phaseConfig)

            table.insert(lines, "Phase: " .. pName)
            table.insert(lines, string.format("Status Ikan (%s): %s", fName, hasFish and string.format("Ada (x%d)", fCount) or "Belum Ada"))
            table.insert(lines, "Status Alur: " .. (statusStep or "Menunggu"))
            return table.concat(lines, "\n")
        end

        local elementalPuzzleStatusParagraph = Section_MainTab_ElementalPuzzle:AddParagraph({
            Title = "Status Puzzle",
            Content = formatElementalPuzzleStatus(ELEMENTAL_PHASES[selectedPuzzlePhase], "Menunggu")
        })

        local autoElementalPuzzleState = false
        local autoElementalPuzzleThread = nil
        local puzzleSavedPos = nil

        local function runAutoElementalPuzzleLoop()
            local phaseConfig = ELEMENTAL_PHASES[selectedPuzzlePhase]
            if not phaseConfig or not phaseConfig.FishingSpot or not phaseConfig.SacrificeAltar then
                NotifyWarning("Elemental Puzzle", "Data untuk " .. selectedPuzzlePhase .. " belum tersedia.")
                autoElementalPuzzleState = false
                return
            end

            while autoElementalPuzzleState do
                pcall(function()
                    local hasFish, count = getPhaseFishInfo(phaseConfig)

                    if not hasFish then
                        SafeUpdateParagraph(elementalPuzzleStatusParagraph, formatElementalPuzzleStatus(phaseConfig, "Teleport ke spot mancing & equip rod"))
                        NotifyInfo("Elemental Puzzle", "Teleport ke spot mancing " .. phaseConfig.Name .. "...")
                        TeleportTo(phaseConfig.FishingSpot)
                        task.wait(0.6)
                        ensureRodEquipped(true)
                        NotifySuccess("Elemental Puzzle", "Tiba di spot mancing. Silakan aktifkan auto fishing.")

                        while autoElementalPuzzleState do
                            local gotFish, fishCount = getPhaseFishInfo(phaseConfig)
                            if gotFish then
                                hasFish = true
                                count = fishCount
                                break
                            end
                            SafeUpdateParagraph(elementalPuzzleStatusParagraph, formatElementalPuzzleStatus(phaseConfig, "Menunggu ikan terpancing"))
                            task.wait(1.5)
                        end
                    end

                    if autoElementalPuzzleState and hasFish then
                        SafeUpdateParagraph(elementalPuzzleStatusParagraph, formatElementalPuzzleStatus(phaseConfig, "Teleport ke Altar & sacrifice ikan"))
                        NotifySuccess("Elemental Puzzle", phaseConfig.FishName .. " ditemukan! Memulai sacrifice...")

                        sacrificeFishAtAltar(phaseConfig)
                        task.wait(1)

                        SafeUpdateParagraph(elementalPuzzleStatusParagraph, formatElementalPuzzleStatus(phaseConfig, "Memutar cermin"))
                        NotifyInfo("Elemental Puzzle", "Memulai rotasi cermin...")

                        rotateAllPhaseMirrors(phaseConfig)
                        task.wait(1)

                        SafeUpdateParagraph(elementalPuzzleStatusParagraph, formatElementalPuzzleStatus(phaseConfig, "Selesai"))
                        NotifySuccess("Elemental Puzzle", phaseConfig.Name .. " berhasil diselesaikan!")

                        if puzzleSavedPos then
                            task.wait(1.5)
                            TeleportTo(puzzleSavedPos)
                            puzzleSavedPos = nil
                        end

                        autoElementalPuzzleState = false
                    end
                end)
                task.wait(2)
            end
        end

        Section_MainTab_ElementalPuzzle:AddDropdown("Dropdown_SelectPuzzlePhase", {
            Title = "Puzzle Phase",
            Values = {"Phase 1 (Lava)", "Phase 2 (Ice)", "Phase 3 (Storm)"},
            Default = "Phase 1 (Lava)",
            Multi = false,
            Callback = function(val)
                if val then
                    selectedPuzzlePhase = val
                    local cfg = ELEMENTAL_PHASES[val]
                    SafeUpdateParagraph(elementalPuzzleStatusParagraph, formatElementalPuzzleStatus(cfg, "Menunggu"))
                end
            end
        })

        Section_MainTab_ElementalPuzzle:AddToggle("Toggle_AutoSolveElementalPuzzle", {
            Title = "Auto Solve Puzzle",
            Description = "Otomatis mancing, sacrifice di altar, dan putar semua cermin",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                autoElementalPuzzleState = state
                if state then
                    local hrp = getHRP()
                    if hrp and not puzzleSavedPos then
                        puzzleSavedPos = hrp.CFrame
                    end
                    if autoElementalPuzzleThread then
                        pcall(function() task.cancel(autoElementalPuzzleThread) end)
                    end
                    autoElementalPuzzleThread = task.spawn(runAutoElementalPuzzleLoop)
                    NotifySuccess("Elemental Puzzle", "Auto Solve Puzzle aktif.")
                else
                    if autoElementalPuzzleThread then
                        pcall(function() task.cancel(autoElementalPuzzleThread) end)
                        autoElementalPuzzleThread = nil
                    end
                    if puzzleSavedPos then
                        TeleportTo(puzzleSavedPos)
                        puzzleSavedPos = nil
                    end
                    local cfg = ELEMENTAL_PHASES[selectedPuzzlePhase]
                    SafeUpdateParagraph(elementalPuzzleStatusParagraph, formatElementalPuzzleStatus(cfg, "Dimatikan"))
                    NotifyInfo("Elemental Puzzle", "Auto Solve Puzzle dimatikan.")
                end
            end
        })

        Section_MainTab_ElementalPuzzle:AddButton({
            Title = "Refresh Puzzle",
            Description = "Pindai ulang ikan di tas dan perbarui status",
            Callback = function()
                local cfg = ELEMENTAL_PHASES[selectedPuzzlePhase]
                SafeUpdateParagraph(elementalPuzzleStatusParagraph, formatElementalPuzzleStatus(cfg, "Status Diperbarui"))
                local hasFish, count = getPhaseFishInfo(cfg)
                NotifyInfo("Elemental Puzzle", string.format("Status ikan (%s): %s", cfg.FishName or "Ikan", hasFish and ("Ada (x" .. count .. ")") or "Belum Ada"))
            end
        })

        Section_MainTab_ElementalPuzzle:AddButton({
            Title = "Sacrifice Fish",
            Description = "Unequip rod, TP ke Altar, pegang ikan & klik altar",
            Callback = function()
                task.spawn(function()
                    local cfg = ELEMENTAL_PHASES[selectedPuzzlePhase]
                    sacrificeFishAtAltar(cfg)
                end)
            end
        })

        Section_MainTab_ElementalPuzzle:AddButton({
            Title = "Rotate Mirrors",
            Description = "Teleport & putar semua cermin pada phase terpilih",
            Callback = function()
                task.spawn(function()
                    local cfg = ELEMENTAL_PHASES[selectedPuzzlePhase]
                    rotateAllPhaseMirrors(cfg)
                end)
            end
        })

        local puzzleLocationsList = {
            "Spot Mancing",
            "Altar Sacrifice",
            "Cermin 1",
            "Cermin 2",
            "Cermin 3"
        }
        local selectedPuzzleLocation = puzzleLocationsList[1]

        Section_MainTab_ElementalPuzzle:AddDropdown("Dropdown_ElementalPuzzleLocations", {
            Title = "Select Location",
            Values = puzzleLocationsList,
            Default = puzzleLocationsList[1],
            Multi = false,
            Callback = function(val)
                if val then selectedPuzzleLocation = val end
            end
        })

        Section_MainTab_ElementalPuzzle:AddButton({
            Title = "Teleport",
            Description = "Teleport ke lokasi yang dipilih pada dropdown di atas",
            Callback = function()
                local cfg = ELEMENTAL_PHASES[selectedPuzzlePhase]
                if not cfg then return end

                if selectedPuzzleLocation == "Spot Mancing" then
                    if cfg.FishingSpot then
                        TeleportTo(cfg.FishingSpot)
                        ensureRodEquipped(true)
                        NotifySuccess("Teleport", "Tiba di spot mancing.")
                    else
                        NotifyWarning("Teleport", "Spot mancing belum tersedia.")
                    end
                elseif selectedPuzzleLocation == "Altar Sacrifice" then
                    if cfg.SacrificeAltar then
                        TeleportTo(cfg.SacrificeAltar)
                        NotifySuccess("Teleport", "Tiba di altar sacrifice.")
                    else
                        NotifyWarning("Teleport", "Altar sacrifice belum tersedia.")
                    end
                elseif selectedPuzzleLocation == "Cermin 1" then
                    if cfg.Mirrors and cfg.Mirrors[1] and cfg.Mirrors[1].CFrame then
                        TeleportTo(cfg.Mirrors[1].CFrame)
                        NotifySuccess("Teleport", "Tiba di Cermin 1.")
                    else
                        NotifyWarning("Teleport", "Cermin 1 belum tersedia.")
                    end
                elseif selectedPuzzleLocation == "Cermin 2" then
                    if cfg.Mirrors and cfg.Mirrors[2] and cfg.Mirrors[2].CFrame then
                        TeleportTo(cfg.Mirrors[2].CFrame)
                        NotifySuccess("Teleport", "Tiba di Cermin 2.")
                    else
                        NotifyWarning("Teleport", "Cermin 2 belum tersedia.")
                    end
                elseif selectedPuzzleLocation == "Cermin 3" then
                    if cfg.Mirrors and cfg.Mirrors[3] and cfg.Mirrors[3].CFrame then
                        TeleportTo(cfg.Mirrors[3].CFrame)
                        NotifySuccess("Teleport", "Tiba di Cermin 3.")
                    else
                        NotifyWarning("Teleport", "Cermin 3 belum tersedia.")
                    end
                end
            end
        })

        local Section_MainTab_ThroneDoor = MainTab:AddSection("Auto Open Door", "rbxassetid://10723376114")

        local THRONE_CRYSTALS = {
            {
                Name = "Lava Crystal",
                Id = 1174,
                Aliases = {"lava crystal", "fire crystal", "red crystal", "fire elemental crystal"},
                PodiumCF = CFrame.new(-836.2416, 115.3662, 5721.3950, 0.382179, 0.000000, -0.924088, -0.000000, 1.000000, 0.000000, 0.924088, 0.000000, 0.382179)
            },
            {
                Name = "Ice Crystal",
                Id = 1175,
                Aliases = {"ice crystal", "ice elemental crystal"},
                PodiumCF = CFrame.new(-834.9659, 115.3662, 5736.0283, 0.171499, -0.000000, -0.985184, -0.000000, 1.000000, -0.000000, 0.985184, 0.000000, 0.171499)
            },
            {
                Name = "Storm Crystal",
                Id = 1176,
                Aliases = {"storm crystal", "storm elemental crystal"},
                PodiumCF = CFrame.new(-832.5912, 115.3662, 5727.1133, 0.070932, 0.000000, -0.997481, -0.000000, 1.000000, -0.000000, 0.997481, 0.000000, 0.070932)
            }
        }

        local THRONE_AREAS = {
            ["Lava Area"]  = LOCATIONS["Hydra Throne - Lava Area"],
            ["Ice Area"]   = LOCATIONS["Hydra Throne - Ice Area"],
            ["Storm Area"] = LOCATIONS["Hydra Throne - Storm Area"]
        }

        local selectedThroneCrystals = {
            ["Lava Crystal"] = true,
            ["Ice Crystal"] = true,
            ["Storm Crystal"] = true
        }
        local selectedThroneArea = "Lava Area"
        local autoOpenDoorState = false
        local autoOpenDoorThread = nil

        local function matchesCrystalTool(tool, crystalCfg)
            if not tool or not tool:IsA("Tool") or not crystalCfg then return false end
            local tId = tonumber(tool:GetAttribute("ItemId")) or tonumber(tool:GetAttribute("Id"))
            if tId and tId == crystalCfg.Id then
                return true
            end
            local tName = tostring(tool.Name or ""):lower()
            for _, alias in ipairs(crystalCfg.Aliases) do
                if tName:find(alias, 1, true) then
                    return true
                end
            end
            return false
        end

        local function matchesCrystalInvItem(item, crystalCfg)
            if type(item) ~= "table" or not crystalCfg then return false end
            local iId = tonumber(item.Id)
            if iId and iId == crystalCfg.Id then
                return true
            end
            local rawName = tostring(item.Identifier or item.Name or ""):lower()
            if rawName ~= "" then
                for _, alias in ipairs(crystalCfg.Aliases) do
                    if rawName:find(alias, 1, true) then
                        return true
                    end
                end
            end
            return false
        end

        local function getCrystalInventoryInfo(crystalCfg)
            local count = 0
            local targetUUID = nil
            local targetCategory = "Items"
            local physicalTool = nil

            pcall(function()
                local replion = GetPlayerDataReplion and GetPlayerDataReplion()
                if replion then
                    local ok, inv = pcall(function()
                        return (replion.GetExpect and replion:GetExpect("Inventory")) or (replion.Get and replion:Get("Inventory"))
                    end)
                    if ok and inv and type(inv) == "table" then
                        for categoryName, catItems in pairs(inv) do
                            if type(catItems) == "table" then
                                for _, item in pairs(catItems) do
                                    if matchesCrystalInvItem(item, crystalCfg) then
                                        local q = tonumber(item.Quantity or item.Count or 1) or 1
                                        count = count + q
                                        if not targetUUID and item.UUID then
                                            targetUUID = item.UUID
                                            targetCategory = tostring(categoryName)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)

            pcall(function()
                local lp = Players.LocalPlayer
                local char = lp and lp.Character
                local bp = lp and lp:FindFirstChild("Backpack")
                for _, container in ipairs({char, bp}) do
                    if container then
                        for _, child in ipairs(container:GetChildren()) do
                            if matchesCrystalTool(child, crystalCfg) then
                                if not physicalTool then
                                    physicalTool = child
                                end
                                if count == 0 then
                                    count = count + 1
                                end
                            end
                        end
                    end
                end
            end)

            return count > 0, count, targetUUID, targetCategory, physicalTool
        end

        local function formatThroneDoorStatus(stepText)
            local lines = {}
            local ownedCount = 0
            for _, crystalCfg in ipairs(THRONE_CRYSTALS) do
                local hasItem, count = getCrystalInventoryInfo(crystalCfg)
                if hasItem then
                    ownedCount = ownedCount + 1
                end
                table.insert(lines, string.format("%s: %s", crystalCfg.Name, hasItem and ("Ada (x" .. tostring(count) .. ")") or "Belum Ada"))
            end
            table.insert(lines, string.format("Total Crystal: %d/%d", ownedCount, #THRONE_CRYSTALS))
            table.insert(lines, "Status: " .. (stepText or "Menunggu"))
            return table.concat(lines, "\n")
        end

        local throneDoorStatusParagraph = Section_MainTab_ThroneDoor:AddParagraph({
            Title = "Status Crystal & Door",
            Content = formatThroneDoorStatus("Menunggu")
        })

        local function equipCrystalToHotbarAndHold(crystalCfg)
            local lp = Players.LocalPlayer
            local char = lp and lp.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not char or not hum then return false end

            local _, _, uuid, category, tool = getCrystalInventoryInfo(crystalCfg)

            if tool and tool.Parent == char then
                return true
            end

            unequipAllToolsLocal()
            task.wait(0.25)

            if uuid then
                local RE_EquipItem = Events.equipItemRemote or Events.equip_item or GetServerRemote("RE/EquipItem") or (net and net:FindFirstChild("RE/EquipItem"))
                if RE_EquipItem then
                    pcall(function()
                        if RE_EquipItem:IsA("RemoteEvent") then
                            RE_EquipItem:FireServer(uuid, category)
                        elseif RE_EquipItem:IsA("RemoteFunction") then
                            RE_EquipItem:InvokeServer(uuid, category)
                        end
                    end)
                    task.wait(0.35)
                end
            end

            local deadline = tick() + 1.5
            while tick() < deadline do
                _, _, _, _, tool = getCrystalInventoryInfo(crystalCfg)
                if tool then break end
                task.wait(0.15)
            end

            if tool and tool.Parent then
                if tool.Parent ~= char then
                    pcall(function() hum:EquipTool(tool) end)
                    task.wait(0.25)
                end
                if tool.Parent == char then
                    return true
                end
            end

            local RE_EquipTool = Events.equipToolRemote or Events.equip_tool_remote or Events.equip or GetServerRemote("RE/EquipToolFromHotbar") or (net and net:FindFirstChild("RE/EquipToolFromHotbar"))
            if RE_EquipTool then
                for slot = 2, 9 do
                    pcall(function()
                        if RE_EquipTool:IsA("RemoteEvent") then
                            RE_EquipTool:FireServer(slot)
                        elseif RE_EquipTool:IsA("RemoteFunction") then
                            RE_EquipTool:InvokeServer(slot)
                        end
                    end)
                    task.wait(0.15)
                    local held = char:FindFirstChildOfClass("Tool")
                    if held and matchesCrystalTool(held, crystalCfg) then
                        return true
                    end
                end
            end

            local heldFinal = char:FindFirstChildOfClass("Tool")
            return heldFinal ~= nil and matchesCrystalTool(heldFinal, crystalCfg)
        end

        local function pressEToPlaceCrystal(maxDist)
            maxDist = maxDist or 25
            local hrp = getHRP()
            local nearestPrompt = nil
            local closestDist = maxDist

            if hrp then
                for _, desc in ipairs(Workspace:GetDescendants()) do
                    if desc:IsA("ProximityPrompt") and desc.Enabled then
                        local pPos = nil
                        if desc.Parent and desc.Parent:IsA("BasePart") then
                            pPos = desc.Parent.Position
                        elseif desc.Parent and desc.Parent:IsA("Model") and desc.Parent.PrimaryPart then
                            pPos = desc.Parent.PrimaryPart.Position
                        elseif desc.Parent and desc.Parent:IsA("Attachment") then
                            pPos = desc.Parent.WorldPosition
                        end
                        if pPos then
                            local d = (hrp.Position - pPos).Magnitude
                            if d < closestDist then
                                closestDist = d
                                nearestPrompt = desc
                            end
                        end
                    end
                end
            end

            local holdDur = 0.65
            if nearestPrompt and nearestPrompt.HoldDuration and nearestPrompt.HoldDuration > 0 then
                holdDur = nearestPrompt.HoldDuration + 0.15
            end

            if nearestPrompt then
                nearestPrompt.RequiresLineOfSight = false
                nearestPrompt.MaxActivationDistance = math.max(nearestPrompt.MaxActivationDistance or 10, maxDist)
                if typeof(fireproximityprompt) == "function" then
                    pcall(function() fireproximityprompt(nearestPrompt) end)
                end
                pcall(function() nearestPrompt:InputHoldBegin() end)
                task.wait(holdDur)
                pcall(function() nearestPrompt:InputHoldEnd() end)
            end

            return true
        end

        local function getThroneRoomTeleportRemote()
            local directNet = ReplicatedStorage:FindFirstChild("Packages")
                and ReplicatedStorage.Packages:FindFirstChild("_Index")
                and ReplicatedStorage.Packages._Index:FindFirstChild("sleitnick_net@0.2.0")
                and ReplicatedStorage.Packages._Index["sleitnick_net@0.2.0"]:FindFirstChild("net")
            if directNet then
                local direct = directNet:FindFirstChild("RE/ThroneRoomTeleport")
                if direct and (direct:IsA("RemoteEvent") or direct:IsA("RemoteFunction")) then
                    return direct
                end
            end
            local serverRemote = GetServerRemote("RE/ThroneRoomTeleport") or GetServerRemote("ThroneRoomTeleport")
            if serverRemote and (serverRemote:IsA("RemoteEvent") or serverRemote:IsA("RemoteFunction")) then
                return serverRemote
            end
            return nil
        end

        local function enterThroneRoom()
            local remote = getThroneRoomTeleportRemote()
            if not remote then
                NotifyError("Auto Open Door", "Remote ThroneRoomTeleport tidak ditemukan!")
                return false
            end
            local ok = pcall(function()
                if remote:IsA("RemoteEvent") then
                    remote:FireServer()
                elseif remote:IsA("RemoteFunction") then
                    remote:InvokeServer()
                end
            end)
            if ok then
                NotifySuccess("Auto Open Door", "Masuk ke Hydra's Throne Room!")
                task.wait(1.5)
                if selectedThroneArea ~= "Entrance (Tidak Teleport)" and THRONE_AREAS[selectedThroneArea] then
                    TeleportTo(THRONE_AREAS[selectedThroneArea])
                    NotifySuccess("Auto Open Door", "Teleport ke " .. selectedThroneArea .. "!")
                end
                return true
            end
            NotifyError("Auto Open Door", "Gagal memanggil remote masuk Throne Room.")
            return false
        end

        local function runOpenThroneDoorSequence()
            local placedAny = false
            for _, crystalCfg in ipairs(THRONE_CRYSTALS) do
                if selectedThroneCrystals[crystalCfg.Name] then
                    local hasItem = getCrystalInventoryInfo(crystalCfg)
                    if hasItem then
                        SafeUpdateParagraph(throneDoorStatusParagraph, formatThroneDoorStatus("Menuju podium " .. crystalCfg.Name))
                        NotifyInfo("Auto Open Door", crystalCfg.Name .. " terdeteksi! Menuju podium...")
                        TeleportTo(crystalCfg.PodiumCF)
                        task.wait(0.7)

                        SafeUpdateParagraph(throneDoorStatusParagraph, formatThroneDoorStatus("Memegang " .. crystalCfg.Name))
                        equipCrystalToHotbarAndHold(crystalCfg)
                        task.wait(0.4)

                        SafeUpdateParagraph(throneDoorStatusParagraph, formatThroneDoorStatus("Memasang " .. crystalCfg.Name))
                        pressEToPlaceCrystal(25)
                        placedAny = true
                        task.wait(0.8)
                    else
                        NotifyWarning("Auto Open Door", crystalCfg.Name .. " belum ada di inventory.")
                    end
                end
            end

            SafeUpdateParagraph(throneDoorStatusParagraph, formatThroneDoorStatus("Masuk Throne Room..."))
            enterThroneRoom()
            SafeUpdateParagraph(throneDoorStatusParagraph, formatThroneDoorStatus(placedAny and "Selesai pasang & masuk" or "Masuk Throne Room selesai"))
        end

        Section_MainTab_ThroneDoor:AddDropdown("MultiDropdown_SelectThroneCrystals", {
            Title = "Select Crystal",
            Values = {"Lava Crystal", "Ice Crystal", "Storm Crystal"},
            Default = {"Lava Crystal", "Ice Crystal", "Storm Crystal"},
            Multi = true,
            Callback = function(val)
                selectedThroneCrystals = {}
                if typeof(val) == "table" then
                    for k, v in pairs(val) do
                        if v == true then
                            selectedThroneCrystals[k] = true
                        elseif typeof(v) == "string" then
                            selectedThroneCrystals[v] = true
                        end
                    end
                elseif typeof(val) == "string" then
                    selectedThroneCrystals[val] = true
                end
            end
        })

        Section_MainTab_ThroneDoor:AddDropdown("Dropdown_ThroneTargetArea", {
            Title = "Target Area",
            Values = {"Lava Area", "Ice Area", "Storm Area", "Entrance (Tidak Teleport)"},
            Default = "Lava Area",
            Multi = false,
            Callback = function(val)
                if val then
                    selectedThroneArea = val
                end
            end
        })

        local autoOpenDoorToggle = nil
        autoOpenDoorToggle = Section_MainTab_ThroneDoor:AddToggle("Toggle_AutoOpenDoor", {
            Title = "Auto Open Door",
            Description = "Deteksi crystal di tas, taruh ke hotbar, pegang, tekan E di podium, lalu masuk Throne Room",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                autoOpenDoorState = state
                if state then
                    if autoOpenDoorThread then
                        pcall(function() task.cancel(autoOpenDoorThread) end)
                    end
                    autoOpenDoorThread = task.spawn(function()
                        while autoOpenDoorState do
                            local anyAvailable = false
                            for _, crystalCfg in ipairs(THRONE_CRYSTALS) do
                                if selectedThroneCrystals[crystalCfg.Name] and getCrystalInventoryInfo(crystalCfg) then
                                    anyAvailable = true
                                    break
                                end
                            end

                            if anyAvailable then
                                pcall(runOpenThroneDoorSequence)
                                autoOpenDoorState = false
                                if autoOpenDoorToggle and autoOpenDoorToggle.SetValue then
                                    pcall(function() autoOpenDoorToggle:SetValue(false) end)
                                end
                                break
                            else
                                SafeUpdateParagraph(throneDoorStatusParagraph, formatThroneDoorStatus("Menunggu crystal di inventory..."))
                            end
                            task.wait(1.5)
                        end
                    end)
                    NotifySuccess("Auto Open Door", "Auto Open Door aktif!")
                else
                    if autoOpenDoorThread then
                        pcall(function() task.cancel(autoOpenDoorThread) end)
                        autoOpenDoorThread = nil
                    end
                    SafeUpdateParagraph(throneDoorStatusParagraph, formatThroneDoorStatus("Dimatikan"))
                    NotifyInfo("Auto Open Door", "Auto Open Door dimatikan.")
                end
            end
        })

        Section_MainTab_ThroneDoor:AddButton({
            Title = "Open & Enter Door",
            Description = "Pasang crystal yang ada di tas lalu langsung masuk Throne Room",
            Callback = function()
                task.spawn(function()
                    pcall(runOpenThroneDoorSequence)
                end)
            end
        })

        Section_MainTab_ThroneDoor:AddButton({
            Title = "Enter Throne Room",
            Description = "Teleport masuk ke dalam Hydra's Throne Room",
            Callback = function()
                task.spawn(function()
                    pcall(enterThroneRoom)
                end)
            end
        })

        Section_MainTab_ThroneDoor:AddButton({
            Title = "Teleport to Area",
            Description = "Teleport ke Lava/Ice/Storm Area di dalam Throne Room",
            Callback = function()
                local targetCF = THRONE_AREAS[selectedThroneArea]
                if targetCF then
                    TeleportTo(targetCF)
                    NotifySuccess("Throne Room", "Tiba di " .. selectedThroneArea .. "!")
                else
                    NotifyWarning("Throne Room", "Pilih Lava Area, Ice Area, atau Storm Area di dropdown.")
                end
            end
        })

        Section_MainTab_ThroneDoor:AddButton({
            Title = "Refresh Crystals",
            Description = "Scan ulang crystal di inventory",
            Callback = function()
                SafeUpdateParagraph(throneDoorStatusParagraph, formatThroneDoorStatus("Status Diperbarui"))
                NotifyInfo("Auto Open Door", "Status crystal diperbarui.")
            end
        })

        local Section_MainTab_Artifact = MainTab:AddSection("Artifact Quest", "rbxassetid://10723376114")

        local ARTIFACT_DATA = {
            ["Diamond Artifact"] = {
                Id = 267,
                FishCF = CFrame.new(1830.89062, 6.62499952, -318.583954, 0.210125715, 6.01540435e-08, -0.977674365, -7.80481457e-08, 1, 4.47532678e-08, 0.977674365, 6.69018547e-08, 0.210125715),
                LeverCF = CFrame.new(1822.6333, 7.62499857, -287.22287, -0.922478795, -2.37723281e-08, 0.386047751, 6.27265351e-09, 1, 7.65675168e-08, -0.386047751, 7.30534566e-08, -0.922478795)
            },
            ["Crescent Artifact"] = {
                Id = 266,
                FishCF = CFrame.new(1405.80164, 6.5850091, 117.956322, -0.894793928, -7.91023282e-08, 0.446479321, -9.44120657e-08, 1, -1.20431469e-08, -0.446479321, -5.29291704e-08, -0.894793928),
                LeverCF = CFrame.new(1416.04443, 30.3749943, 79.3558807, -0.16176784, 1.06205214e-08, -0.986828864, 5.36473053e-08, 1, 1.96803418e-09, 0.986828864, -5.26223438e-08, -0.16176784)
            },
            ["Arrow Artifact"] = {
                Id = 265,
                FishCF = CFrame.new(885.653564, 6.62499857, -334.422882, -0.281357497, 6.11953732e-09, 0.959603012, 1.1393773e-08, 1, -3.0364784e-09, -0.959603012, 1.00791633e-08, -0.281357497),
                LeverCF = CFrame.new(894.176575, 7.62499857, -361.110962, 0.18843244, -5.4785108e-08, -0.982086182, 6.02529866e-08, 1, -4.42237109e-08, 0.982086182, -5.08404412e-08, 0.18843244)
            },
            ["Hourglass Artifact"] = {
                Id = 271,
                FishCF = CFrame.new(1474.5802, 6.59433651, -850.140198, -0.955496132, -4.85804108e-08, 0.295003653, -5.27604911e-08, 1, -6.21021012e-09, -0.295003653, -2.14983693e-08, -0.955496132),
                LeverCF = CFrame.new(1485.67529, 7.58990526, -858.379211, 0.934665918, 3.00795797e-08, 0.355527252, -5.52280746e-08, 1, 6.05866859e-08, -0.355527252, -7.62633974e-08, 0.934665918)
            }
        }

        local ARTIFACT_ORDER = {
            "Diamond Artifact",
            "Crescent Artifact",
            "Arrow Artifact",
            "Hourglass Artifact"
        }

        local function scanArtifactsInInventory()
            local counts = {
                ["Diamond Artifact"] = 0,
                ["Crescent Artifact"] = 0,
                ["Arrow Artifact"] = 0,
                ["Hourglass Artifact"] = 0
            }
            local uuids = {
                ["Diamond Artifact"] = {},
                ["Crescent Artifact"] = {},
                ["Arrow Artifact"] = {},
                ["Hourglass Artifact"] = {}
            }
            pcall(function()
                local replion = GetPlayerDataReplion and GetPlayerDataReplion()
                if replion then
                    local ok, inv = pcall(function() return replion:GetExpect("Inventory") end)
                    if ok and inv and inv.Items and type(inv.Items) == "table" then
                        for _, item in ipairs(inv.Items) do
                            for name, data in pairs(ARTIFACT_DATA) do
                                if item.Id == data.Id then
                                    counts[name] = counts[name] + 1
                                    if item.UUID then
                                        table.insert(uuids[name], item.UUID)
                                    end
                                end
                            end
                        end
                    end
                end
            end)
            return counts, uuids
        end

        local function getArtifactUUID(artifactName)
            local _, uuids = scanArtifactsInInventory()
            if uuids[artifactName] and #uuids[artifactName] > 0 then
                return uuids[artifactName][1]
            end
            return nil
        end

        local function formatArtifactStatusText(counts)
            local lines = {}
            table.insert(lines, "Status Artifact Tas:")
            local totalHave = 0
            for _, name in ipairs(ARTIFACT_ORDER) do
                local c = counts[name] or 0
                if c > 0 then
                    totalHave = totalHave + 1
                    table.insert(lines, string.format("- %s: Ada (x%d)", name, c))
                else
                    table.insert(lines, string.format("- %s: Belum ada (x0)", name))
                end
            end
            table.insert(lines, string.format("Total: %d/4 Tersedia", totalHave))
            return table.concat(lines, "\n")
        end

        local initialArtifactCounts, _ = scanArtifactsInInventory()
        local artifactStatusParagraph = Section_MainTab_Artifact:AddParagraph({
            Title = "Status Artifact",
            Content = formatArtifactStatusText(initialArtifactCounts)
        })

        local function updateArtifactParagraphUI()
            local counts, _ = scanArtifactsInInventory()
            local formatted = formatArtifactStatusText(counts)
            SafeUpdateParagraph(artifactStatusParagraph, formatted)
            return counts
        end

        Section_MainTab_Artifact:AddButton({
            Title = "Refresh Artifacts",
            Description = "Pindai ulang jumlah 4 jenis artifact di dalam tas",
            Callback = function()
                updateArtifactParagraphUI()
                NotifyInfo("Artifact", "Status artifact tas diperbarui.")
            end
        })

        local selectedArtifactName = "Diamond Artifact"
        Section_MainTab_Artifact:AddDropdown("Dropdown_SelectArtifactSpot", {
            Title = "Artifact Spot",
            Values = ARTIFACT_ORDER,
            Default = ARTIFACT_ORDER[1],
            Multi = false,
            Callback = function(val)
                if val then selectedArtifactName = val end
            end
        })

        Section_MainTab_Artifact:AddButton({
            Title = "TP Fishing Spot",
            Description = "Teleport ke spot mancing artifact yang dipilih di dropdown",
            Callback = function()
                local data = ARTIFACT_DATA[selectedArtifactName]
                if data then
                    TeleportTo(data.FishCF)
                    NotifySuccess("Teleport", "Teleport ke spot mancing: " .. selectedArtifactName)
                end
            end
        })

        Section_MainTab_Artifact:AddButton({
            Title = "TP Lever Spot",
            Description = "Teleport ke posisi tuas lever artifact yang dipilih di dropdown",
            Callback = function()
                local data = ARTIFACT_DATA[selectedArtifactName]
                if data then
                    TeleportTo(data.LeverCF)
                    NotifySuccess("Teleport", "Teleport ke tuas: " .. selectedArtifactName)
                end
            end
        })

        local function activateLeverAtLocation(leverCF, artifactName)
            local hrp = getHRP()
            if not hrp then return false end
            TeleportTo(leverCF)
            task.wait(0.5)

            local itemUUID = getArtifactUUID(artifactName)
            local placeRemote = GetServerRemote("RE/PlaceLeverItem") or (net and net:FindFirstChild("RE/PlaceLeverItem")) or GetServerRemoteReverse("RE/PlaceLeverItem")
            if placeRemote and itemUUID then
                pcall(function()
                    placeRemote:FireServer(itemUUID)
                end)
            end

            for _ = 1, 3 do
                pcall(function()
                    for _, desc in ipairs(workspace:GetDescendants()) do
                        if desc:IsA("ProximityPrompt") and desc.Enabled then
                            local parentPart = desc.Parent
                            if parentPart and parentPart:IsA("BasePart") then
                                if (parentPart.Position - hrp.Position).Magnitude <= 18 then
                                    fireproximityprompt(desc)
                                end
                            end
                        end
                    end
                end)
                task.wait(0.3)
            end
            return true
        end

        Section_MainTab_Artifact:AddButton({
            Title = "Activate Lever",
            Description = "Pasang item artifact & klik tuas lever di lokasi saat ini",
            Callback = function()
                local data = ARTIFACT_DATA[selectedArtifactName]
                if data then
                    activateLeverAtLocation(data.LeverCF, selectedArtifactName)
                    NotifySuccess("Artifact", "Mencoba memasang & mengaktifkan tuas: " .. selectedArtifactName)
                    updateArtifactParagraphUI()
                end
            end
        })

        local autoCompleteArtifactActive = false
        local autoCompleteArtifactThread = nil

        local function runAutoCompleteArtifactLoop()
            while autoCompleteArtifactActive do
                local counts, _ = scanArtifactsInInventory()
                local allDone = true

                for _, artName in ipairs(ARTIFACT_ORDER) do
                    if not autoCompleteArtifactActive then break end
                    local data = ARTIFACT_DATA[artName]
                    local currentCount = counts[artName] or 0

                    if currentCount == 0 then
                        allDone = false
                        NotifyInfo("Auto Artifact", "Mancing untuk: " .. artName)
                        TeleportTo(data.FishCF)
                        task.wait(0.6)
                        equipBestFishingRod()
                        task.wait(0.4)

                        local maxFishWait = 180
                        local startWait = tick()
                        while autoCompleteArtifactActive and (tick() - startWait < maxFishWait) do
                            local cCheck, _ = scanArtifactsInInventory()
                            if (cCheck[artName] or 0) > 0 then
                                NotifySuccess("Auto Artifact", "Mendapatkan " .. artName .. "! Teleport ke tuas...")
                                break
                            end
                            task.wait(1)
                        end
                    end

                    local cNow, _ = scanArtifactsInInventory()
                    if (cNow[artName] or 0) > 0 then
                        task.wait(0.3)
                        NotifyInfo("Auto Artifact", "Memasang " .. artName .. " ke tuas...")
                        activateLeverAtLocation(data.LeverCF, artName)
                        task.wait(1.5)
                        updateArtifactParagraphUI()
                    end
                end

                if allDone then
                    NotifySuccess("Auto Artifact", "Semua 4 Artifact telah selesai dipasang!")
                    autoCompleteArtifactActive = false
                    break
                end
                task.wait(2)
            end
        end

        Section_MainTab_Artifact:AddToggle("Toggle_AutoCompleteArtifact", {
            Title = "Auto Artifact",
            Description = "Otomatis mancing 4 jenis artifact bergantian lalu teleport & pasang ke tuas",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                autoCompleteArtifactActive = state
                if state then
                    if autoCompleteArtifactThread then
                        pcall(function() task.cancel(autoCompleteArtifactThread) end)
                    end
                    autoCompleteArtifactThread = task.spawn(runAutoCompleteArtifactLoop)
                    NotifySuccess("Auto Artifact", "Auto Complete Artifact Aktif!")
                else
                    if autoCompleteArtifactThread then
                        pcall(function() task.cancel(autoCompleteArtifactThread) end)
                        autoCompleteArtifactThread = nil
                    end
                    NotifyInfo("Auto Artifact", "Auto Complete Artifact Dimatikan.")
                end
            end
        })

        local Section_MainTab_Lochness = MainTab:AddSection("Lochness Event", "rbxassetid://10723376114")

        local lastPositionBeforeLochness = nil
        local autoJoinLochnessActive = false
        local LOCHNESS_POS = Vector3.new(6063.347, -585.925, 4713.696)
        local LOCHNESS_LOOK = Vector3.new(-0.376, -0.000, -0.927)
        local LOCHNESS_BOARD_CF = CFrame.new(6095.56, -585.92, 4656.59)
        local LochnessSyncThread = nil
        local lochnessCache = {
            StartAt = nil,
            EndAt = nil,
            Quantity = "N/A",
            Odds = "N/A",
            LastSyncTick = 0,
        }

        local LochnessMonitorParagraph = Section_MainTab_Lochness:AddParagraph({
            Title = "Lochness Status",
            Content = "Status: Mencoba sinkronisasi event...\nStart In: N/A\nTimer: N/A | Caught: N/A | Chance: N/A\nAuto Join: OFF"
        })

        local function GetEventGUI()
            local result = nil
            pcall(function()

                local function deepFind(parent, name, maxDepth)
                    if not parent or maxDepth <= 0 then return nil end
                    local found = parent:FindFirstChild(name)
                    if found then return found end
                    for _, child in ipairs(parent:GetChildren()) do
                        local r = deepFind(child, name, maxDepth - 1)
                        if r then return r end
                    end
                    return nil
                end

                local function getAllTextLabels(parent, results, depth)
                    results = results or {}
                    depth = depth or 0
                    if not parent or depth > 6 then return results end
                    if parent:IsA("TextLabel") or parent:IsA("TextBox") or parent:IsA("TextButton") then
                        table.insert(results, parent)
                    end
                    for _, child in ipairs(parent:GetChildren()) do
                        getAllTextLabels(child, results, depth + 1)
                    end
                    return results
                end

                local eventTracker = nil
                local deps = workspace:FindFirstChild("!!! DEPENDENCIES")
                if deps then
                    for _, ch in ipairs(deps:GetChildren()) do
                        if ch.Name == "Event Tracker" then
                            local infoLbl = ch:FindFirstChild("Label", true)
                            local topInfo = ch:FindFirstChild("Top", true)
                            local topLbl = topInfo and topInfo:FindFirstChild("Label")
                            local topTxt = topLbl and ((topLbl.ContentText ~= "" and topLbl.ContentText) or topLbl.Text or "") or ""
                            if topTxt:lower():find("lochness", 1, true) or topTxt == "" then
                                eventTracker = ch
                                break
                            end
                        end
                    end
                    if not eventTracker then
                        eventTracker = deps:FindFirstChild("Event Tracker")
                    end
                end
                if not eventTracker then
                    local searchRoots = {
                        workspace:FindFirstChild("!!! MENU RINGS"),
                        workspace:FindFirstChild("MENU RINGS"),
                        workspace:FindFirstChild("Menu Rings"),
                        workspace,
                    }
                    for _, root in ipairs(searchRoots) do
                        if root then
                            eventTracker = root:FindFirstChild("Event Tracker")
                                or root:FindFirstChild("EventTracker")
                                or root:FindFirstChild("event tracker")
                                or deepFind(root, "Event Tracker", 3)
                                or deepFind(root, "EventTracker", 3)
                            if eventTracker then break end
                        end
                    end
                end
                if not eventTracker then return end

                local container = eventTracker:FindFirstChild("Main")
                    or eventTracker:FindFirstChild("Board")
                    or eventTracker:FindFirstChild("Frame")
                    or eventTracker:FindFirstChild("Container")
                    or eventTracker

                local guiObj = container:FindFirstChild("Gui")
                    or container:FindFirstChild("GUI")
                    or container:FindFirstChildOfClass("SurfaceGui")
                    or container:FindFirstChildOfClass("BillboardGui")
                    or deepFind(container, "Gui", 3)
                if not guiObj then

                    guiObj = container
                end

                local content = guiObj:FindFirstChild("Content")
                    or guiObj:FindFirstChild("Frame")
                    or guiObj

                local contentItems = content:FindFirstChild("Items") or content

                local countdownObj = contentItems:FindFirstChild("Countdown")
                    or contentItems:FindFirstChild("StartIn")
                    or contentItems:FindFirstChild("CountDown")
                    or contentItems:FindFirstChild("Start")
                    or deepFind(contentItems, "Countdown", 3)
                    or deepFind(guiObj, "Countdown", 4)
                local countdown = nil
                if countdownObj then
                    countdown = countdownObj:FindFirstChild("Label")
                        or countdownObj:FindFirstChildOfClass("TextLabel")
                        or (countdownObj:IsA("TextLabel") and countdownObj)
                        or countdownObj
                end

                local statsContainer = contentItems:FindFirstChild("Stats")
                    or contentItems:FindFirstChild("Info")
                    or deepFind(contentItems, "Stats", 3)
                    or deepFind(guiObj, "Stats", 4)

                local function findStat(parent, ...)
                    for _, name in ipairs({...}) do
                        local obj = parent and (parent:FindFirstChild(name) or deepFind(parent, name, 3))
                        if obj then
                            local lbl = obj:FindFirstChild("Label")
                                or obj:FindFirstChildOfClass("TextLabel")
                                or (obj:IsA("TextLabel") and obj)
                                or obj
                            return lbl
                        end
                    end
                    return nil
                end

                local timer = statsContainer and findStat(statsContainer, "Timer", "EventTimer", "Remaining", "Time")
                local quantity = statsContainer and findStat(statsContainer, "Quantity", "Count", "Caught", "Fish")
                local odds = statsContainer and findStat(statsContainer, "Odds", "Chance", "Rate", "Luck")

                if not countdown then
                    local allLabels = getAllTextLabels(eventTracker)
                    for _, lbl in ipairs(allLabels) do
                        local txt = ((lbl.ContentText ~= "" and lbl.ContentText) or lbl.Text or ""):upper()

                        if txt:match("%d+%s*H") or txt:match("%d+%s*M") or txt:match("%d+:%d+") then
                            countdown = lbl
                            break
                        end
                    end
                end

                if not timer then
                    local allLabels = getAllTextLabels(eventTracker)
                    for _, lbl in ipairs(allLabels) do
                        if lbl == countdown then continue end
                        local txt = ((lbl.ContentText ~= "" and lbl.ContentText) or lbl.Text or ""):upper()
                        if txt:match("%d+%s*M%s*%d+%s*S") or txt:match("%d+:%d+") then
                            timer = lbl
                            break
                        end
                    end
                end

                if not countdown and not timer then return end

                result = {
                    Countdown = countdown,
                    Timer = timer,
                    Quantity = quantity,
                    Odds = odds,
                }
            end)
            return result
        end

        local function ReadText(obj)
            if not obj then return "N/A" end
            if typeof(obj) == "Instance" then
                if obj:IsA("TextLabel") or obj:IsA("TextBox") or obj:IsA("TextButton") then
                    local t = (obj.ContentText ~= "" and obj.ContentText) or obj.Text
                    if t and t ~= "" then return t end
                end
                local lbl = obj:FindFirstChild("Label") or obj:FindFirstChildOfClass("TextLabel")
                if lbl then
                    local t = (lbl.ContentText ~= "" and lbl.ContentText) or lbl.Text
                    if t and t ~= "" then return t end
                end
            end
            return "N/A"
        end

        local function FormatEventTime(rawStr)
            if not rawStr or rawStr == "N/A" or rawStr == "" then
                return "N/A", 0
            end

            local clean = rawStr:upper():gsub(",", ""):gsub("%s+", " "):match("^%s*(.-)%s*$")

            local hours = tonumber(clean:match("(%d+)%s*H")) or 0
            local mins = tonumber(clean:match("(%d+)%s*M")) or 0
            local secs = tonumber(clean:match("(%d+)%s*S")) or 0

            if hours == 0 and mins == 0 and secs == 0 then
                local h, m, s = clean:match("(%d+):(%d+):(%d+)")
                if h and m and s then
                    hours, mins, secs = tonumber(h) or 0, tonumber(m) or 0, tonumber(s) or 0
                else
                    local m2, s2 = clean:match("(%d+):(%d+)")
                    if m2 and s2 then
                        mins, secs = tonumber(m2) or 0, tonumber(s2) or 0
                    end
                end
            end

            local totalSecs = (hours * 3600) + (mins * 60) + secs
            local formatted = ""
            if hours > 0 then
                formatted = string.format("%d Jam %d Menit %d Detik (%s)", hours, mins, secs, rawStr)
            elseif mins > 0 then
                formatted = string.format("%d Menit %d Detik (%s)", mins, secs, rawStr)
            elseif secs > 0 then
                formatted = string.format("%d Detik (%s)", secs, rawStr)
            else
                formatted = rawStr
            end

            return formatted, totalSecs, hours, mins, secs
        end

        local function UpdateLochnessStatsUI(fromPeek)
            local gui = GetEventGUI()
            local nowSec = os.time()

            if not gui then
                if lochnessCache.StartAt or lochnessCache.EndAt then
                    local isCachedActive = lochnessCache.EndAt and nowSec < lochnessCache.EndAt
                    local cdLeft = lochnessCache.StartAt and math.max(0, lochnessCache.StartAt - nowSec) or nil
                    local endLeft = lochnessCache.EndAt and math.max(0, lochnessCache.EndAt - nowSec) or 0

                    local function fmtSec(sec)
                        local h = math.floor(sec / 3600)
                        local m = math.floor((sec % 3600) / 60)
                        local s = sec % 60
                        if h > 0 then return string.format("%d Jam %d Menit %d Detik", h, m, s) end
                        if m > 0 then return string.format("%d Menit %d Detik", m, s) end
                        return string.format("%d Detik", s)
                    end

                    local statusStr = isCachedActive
                        and "<font color='#39FF14'><b>EVENT SEDANG BERLANGSUNG</b></font>"
                        or "<font color='#00BFFF'><b>MENUNGGU EVENT - Synced</b></font>"
                    local countdownDisplay = isCachedActive
                        and "<font color='#39FF14'><b>EVENT AKTIF SEKARANG</b></font>"
                        or (cdLeft and string.format("<font color='#FFD700'><b>%s lagi</b></font>", fmtSec(cdLeft)) or "N/A")
                    local timerDisplay = isCachedActive
                        and string.format("<font color='#00FFFF'><b>Sisa: %s</b></font>", fmtSec(endLeft))
                        or "<font color='#84B4B4'>Menunggu Event</font>"

                    local content = string.format(
                        "Status Event: %s\n" ..
                        "- <b>Mulai Dalam (Countdown):</b> %s\n" ..
                        "- <b>Sisa Waktu Event:</b> %s\n" ..
                        "- <b>Total Ikan Tertangkap:</b> <font color='#39FF14'>%s</font>\n" ..
                        "- <b>Peluang (Odds):</b> <font color='#FFA500'>%s</font>\n" ..
                        "- <b>Auto Join:</b> %s",
                        statusStr,
                        countdownDisplay,
                        timerDisplay,
                        lochnessCache.Quantity or "N/A",
                        lochnessCache.Odds or "N/A",
                        autoJoinLochnessActive and "<font color='#39FF14'>AKTIF (Auto TP & Balik 15s)</font>" or "<font color='#B4B4B4'>NONAKTIF</font>"
                    )
                    SafeUpdateParagraph(LochnessMonitorParagraph, content)
                    return isCachedActive == true, cdLeft, endLeft, false
                end

                local content = string.format(
                    "Status: <font color='#FFA500'>Board Belum Terbaca</font>\n" ..
                    "- Tekan 'Check Timer' untuk sinkronisasi timer Ancient Lochness.\n" ..
                    "- Auto Join: %s",
                    autoJoinLochnessActive and "<font color='#39FF14'>AKTIF (Auto Sync & TP)</font>" or "<font color='#B4B4B4'>NONAKTIF</font>"
                )
                SafeUpdateParagraph(LochnessMonitorParagraph, content)
                return false, nil, 0, false
            end

            local countdownText = ReadText(gui.Countdown)
            local timerText     = ReadText(gui.Timer)
            local quantityText  = ReadText(gui.Quantity)
            local oddsText      = ReadText(gui.Odds)

            local countdownFormatted, cdSecs = FormatEventTime(countdownText)
            local timerFormatted, timerSecs = FormatEventTime(timerText)

            local isEventActive = (timerSecs ~= nil and timerSecs > 0)
            if not isEventActive and cdSecs == 0 and countdownText ~= "N/A" then
                local lowCd = countdownText:lower()
                if lowCd:find("active", 1, true) or lowCd:find("now", 1, true) or lowCd:find("ongoing", 1, true) then
                    isEventActive = true
                end
            end

            lochnessCache.Quantity = quantityText
            lochnessCache.Odds = oddsText
            lochnessCache.LastSyncTick = tick()
            if isEventActive and timerSecs and timerSecs > 0 then
                lochnessCache.EndAt = nowSec + timerSecs
                lochnessCache.StartAt = nil
            elseif cdSecs and cdSecs > 0 then
                lochnessCache.StartAt = nowSec + cdSecs
                lochnessCache.EndAt = nil
            end

            local statusStr, countdownDisplay, timerDisplay

            if isEventActive then
                statusStr       = "<font color='#39FF14'><b>EVENT SEDANG BERLANGSUNG</b></font>"
                countdownDisplay = "<font color='#39FF14'><b>EVENT AKTIF SEKARANG</b></font>"
                timerDisplay    = string.format("<font color='#00FFFF'><b>Sisa: %s</b></font>", timerFormatted)
            else
                statusStr       = "<font color='#00BFFF'><b>MENUNGGU EVENT</b></font>"

                if cdSecs and cdSecs > 0 then
                    local displayH = math.floor(cdSecs / 3600)
                    local displayM = math.floor((cdSecs % 3600) / 60)
                    local displayS = cdSecs % 60
                    if displayH > 0 then
                        countdownDisplay = string.format(
                            "<font color='#FFD700'><b>%d Jam %d Menit %d Detik lagi</b></font>",
                            displayH, displayM, displayS
                        )
                    elseif displayM > 0 then
                        countdownDisplay = string.format(
                            "<font color='#FFD700'><b>%d Menit %d Detik lagi</b></font>",
                            displayM, displayS
                        )
                    else
                        countdownDisplay = string.format(
                            "<font color='#FF6B6B'><b>%d Detik lagi!</b></font>",
                            displayS
                        )
                    end
                elseif countdownText ~= "N/A" and countdownText ~= "" then
                    countdownDisplay = string.format("<font color='#FFD700'>%s</font>", countdownText)
                else
                    countdownDisplay = "<font color='#B4B4B4'>Tidak terdeteksi</font>"
                end

                timerDisplay = string.format("<font color='#84B4B4'>Menunggu Event (%s)</font>", timerText)
            end

            local content = string.format(
                "Status Event: %s\n" ..
                "- <b>Mulai Dalam (Countdown):</b> %s\n" ..
                "- <b>Sisa Waktu Event:</b> %s\n" ..
                "- <b>Total Ikan Tertangkap:</b> <font color='#39FF14'>%s</font>\n" ..
                "- <b>Peluang (Odds):</b> <font color='#FFA500'>%s</font>\n" ..
                "- <b>Auto Join:</b> %s",
                statusStr,
                countdownDisplay,
                timerDisplay,
                quantityText,
                oddsText,
                autoJoinLochnessActive and "<font color='#39FF14'>AKTIF (Auto TP & Balik 15s)</font>" or "<font color='#B4B4B4'>NONAKTIF</font>"
            )

            SafeUpdateParagraph(LochnessMonitorParagraph, content)
            return isEventActive, cdSecs, timerSecs or 0, true
        end

        local function peekLochnessBoardAndSync()
            if GetEventGUI() then
                return UpdateLochnessStatsUI(false)
            end
            local hrp = getHRP()
            local savedCF = hrp and hrp.CFrame or nil
            TeleportTo(LOCHNESS_BOARD_CF)
            for _ = 1, 25 do
                task.wait(0.12)
                if GetEventGUI() then break end
            end
            local isActive, cdLeft, endLeft, liveRead = UpdateLochnessStatsUI(true)
            if savedCF and not isActive then
                TeleportTo(savedCF)
            end
            return isActive, cdLeft, endLeft, liveRead
        end

        local function RunLochnessSyncLoop()
            if LochnessSyncThread then
                pcall(function() task.cancel(LochnessSyncThread) end)
                LochnessSyncThread = nil
            end

            LochnessSyncThread = task.spawn(function()
                local isTeleportedToEvent = false
                local sawLiveActive = false
                local arrivedTick = 0
                local endedChecks = 0

                if not GetEventGUI() and not lochnessCache.StartAt and not lochnessCache.EndAt then
                    pcall(peekLochnessBoardAndSync)
                end

                while autoJoinLochnessActive do
                    local isEventActive, cdLeft, _, liveRead = false, nil, 0, false
                    pcall(function()
                        isEventActive, cdLeft, _, liveRead = UpdateLochnessStatsUI()
                    end)

                    local shouldPreEnter = (not isEventActive) and cdLeft ~= nil and cdLeft <= 2

                    if (isEventActive or shouldPreEnter) and not isTeleportedToEvent then
                        local hrp = getHRP()
                        if hrp and lastPositionBeforeLochness == nil then
                            lastPositionBeforeLochness = { Pos = hrp.Position, Look = hrp.CFrame.LookVector }
                            NotifyInfo("Lochness Event", "Posisi sebelum event disimpan.")
                        end

                        local targetCF = CFrame.new(LOCHNESS_POS, LOCHNESS_POS + LOCHNESS_LOOK) * CFrame.new(0, 0.5, 0)
                        TeleportTo(targetCF)
                        isTeleportedToEvent = true
                        sawLiveActive = isEventActive
                        arrivedTick = tick()
                        endedChecks = 0
                        NotifySuccess("Lochness Event", "Event aktif! Teleport ke Ancient Lochness.")

                    elseif isTeleportedToEvent then
                        if isEventActive then
                            sawLiveActive = true
                            endedChecks = 0
                        elseif liveRead and (sawLiveActive or (tick() - arrivedTick >= 15)) then
                            endedChecks = endedChecks + 1
                            if endedChecks >= 3 then
                                NotifyInfo("Lochness Event", "Event selesai! Menunggu 15 detik sebelum kembali...")
                                task.wait(15)

                                if lastPositionBeforeLochness then
                                    local targetCF = CFrame.new(lastPositionBeforeLochness.Pos, lastPositionBeforeLochness.Pos + lastPositionBeforeLochness.Look) * CFrame.new(0, 0.5, 0)
                                    TeleportTo(targetCF)
                                    lastPositionBeforeLochness = nil
                                end
                                isTeleportedToEvent = false
                                sawLiveActive = false
                                endedChecks = 0
                                lochnessCache.EndAt = nil
                                pcall(UpdateLochnessStatsUI)
                                NotifySuccess("Lochness Event", "Kembali ke posisi semula.")
                            end
                        end
                    end

                    task.wait(1)
                end
                LochnessSyncThread = nil
            end)
        end

        Section_MainTab_Lochness:AddToggle("Toggle_AutoJoinLochness", {
            Title = "Auto Join Lochness",
            Description = "Otomatis Teleport ke Lochness saat event aktif, dan kembali ke posisi awal 15 detik setelah event selesai.",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                autoJoinLochnessActive = state
                if state then
                    RunLochnessSyncLoop()
                    NotifySuccess("Lochness Event", "Mulai memantau event Ancient Lochness.")
                else
                    if LochnessSyncThread then
                        pcall(function() task.cancel(LochnessSyncThread) end)
                        LochnessSyncThread = nil
                    end
                    UpdateLochnessStatsUI()
                    NotifyInfo("Lochness Event", "Pemantauan event Lochness dihentikan.")
                end
            end
        })

        Section_MainTab_Lochness:AddButton({
            Title = "Check Timer",
            Description = "Sinkronisasi timer Event Tracker secara otomatis",
            Callback = function()
                task.spawn(function()
                    peekLochnessBoardAndSync()
                    NotifyInfo("Lochness Event", "Status Lochness diperbarui.")
                end)
            end
        })

        Section_MainTab_Lochness:AddButton({
            Title = "TP Lochness",
            Description = "Teleport manual ke lokasi Ancient Lochness",
            Callback = function()
                local targetCF = CFrame.new(LOCHNESS_POS, LOCHNESS_POS + LOCHNESS_LOOK) * CFrame.new(0, 0.5, 0)
                TeleportTo(targetCF)
                NotifySuccess("Lochness Event", "Teleport ke spot Ancient Lochness.")
            end
        })
    end)
end

if MainTab then
    pcall(function()
        local Section_MainTab_Lighthouse = MainTab:AddSection("Lighthouse Puzzle", "rbxassetid://10723376114")
        local _lighthousePuzzleRunning = false

        local LIGHTHOUSE_STEPS = {
            {
                label = "Lens 1 (Anchor)",
                cf = CFrame.new(-1034.3160, 85.9526, 4002.7964, 0.662763, 0.000000, 0.748829, -0.000000, 1.000000, -0.000000, -0.748829, -0.000000, 0.662763),
                keyCode = Enum.KeyCode.E,
                vk = 0x45,
                clicks = 2
            },
            {
                label = "Lens 2 (Star)",
                cf = CFrame.new(-1030.8333, 85.9526, 3996.0513, 0.233034, -0.000000, 0.972469, 0.000000, 1.000000, -0.000000, -0.972469, 0.000000, 0.233034),
                keyCode = Enum.KeyCode.E,
                vk = 0x45,
                clicks = 2
            },
            {
                label = "Lens 3 (Moon)",
                cf = CFrame.new(-1028.8956, 85.9526, 3989.0833, -0.283795, 0.000000, 0.958885, 0.000000, 1.000000, 0.000000, -0.958885, 0.000000, -0.283795),
                keyCode = Enum.KeyCode.E,
                vk = 0x45,
                clicks = 2
            },
            {
                label = "Activate Lighthouse",
                cf = CFrame.new(-1028.5485, 85.9526, 3997.8562, 0.283421, -0.000000, 0.958996, 0.000000, 1.000000, 0.000000, -0.958996, -0.000000, 0.283421),
                keyCode = Enum.KeyCode.F,
                vk = 0x46,
                clicks = 1
            }
        }

        local function getLighthousePromptWorldPos(prompt)
            local parent = prompt and prompt.Parent
            if not parent then return nil end
            if parent:IsA("Attachment") then return parent.WorldPosition end
            if parent:IsA("BasePart") then return parent.Position end
            if parent:IsA("Model") then return parent:GetPivot().Position end
            local ancPart = parent:FindFirstAncestorWhichIsA("BasePart")
            if ancPart then return ancPart.Position end
            return nil
        end

        local function findNearestLighthousePrompt(refPos, keyCode)
            local bestExact, bestExactDist = nil, 20
            local bestAny, bestAnyDist = nil, 10
            for _, desc in ipairs(workspace:GetDescendants()) do
                if desc:IsA("ProximityPrompt") and desc.Enabled then
                    local pos = getLighthousePromptWorldPos(desc)
                    if pos then
                        local dist = (pos - refPos).Magnitude
                        if desc.KeyboardKeyCode == keyCode and dist < bestExactDist then
                            bestExact = desc
                            bestExactDist = dist
                        end
                        if dist < bestAnyDist then
                            bestAny = desc
                            bestAnyDist = dist
                        end
                    end
                end
            end
            return bestExact or bestAny
        end

        local function triggerLighthouseInteraction(step)
            local prompt = findNearestLighthousePrompt(step.cf.Position, step.keyCode)
            if prompt then
                pcall(function()
                    prompt.RequiresLineOfSight = false
                    prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance or 10, 25)
                end)
                if typeof(fireproximityprompt) == "function" then
                    pcall(function() fireproximityprompt(prompt) end)
                else
                    local hold = (prompt.HoldDuration and prompt.HoldDuration > 0) and prompt.HoldDuration or 0.08
                    pcall(function() prompt:InputHoldBegin() end)
                    task.wait(hold + 0.05)
                    pcall(function() prompt:InputHoldEnd() end)
                end
                return true
            end

            local bestClick, bestClickDist = nil, 15
            for _, desc in ipairs(workspace:GetDescendants()) do
                if desc:IsA("ClickDetector") then
                    local parent = desc.Parent
                    local pos = (parent and parent:IsA("BasePart") and parent.Position)
                        or (parent and parent:IsA("Model") and parent:GetPivot().Position)
                    if pos then
                        local dist = (pos - step.cf.Position).Magnitude
                        if dist < bestClickDist then
                            bestClick = desc
                            bestClickDist = dist
                        end
                    end
                end
            end
            if bestClick then
                if typeof(fireclickdetector) == "function" then
                    pcall(function() fireclickdetector(bestClick) end)
                else
                    pcall(function() bestClick:MouseClick() end)
                end
                return true
            end

            if typeof(keypress) == "function" and typeof(keyrelease) == "function" and step.vk then
                pcall(function()
                    keypress(step.vk)
                    task.wait(0.08)
                    keyrelease(step.vk)
                end)
                return true
            end
            return false
        end

        Section_MainTab_Lighthouse:AddButton({
            Title = "Auto Lighthouse Puzzle",
            Callback = function()
                if _lighthousePuzzleRunning then
                    NotifyWarning("Lighthouse", "Already running!")
                    return
                end
                _lighthousePuzzleRunning = true
                task.spawn(function()
                    local ok, err = pcall(function()
                        NotifyInfo("Lighthouse", "Solving Lighthouse Puzzle...")
                        for _, step in ipairs(LIGHTHOUSE_STEPS) do
                            if not TeleportTo(step.cf) then
                                NotifyError("Lighthouse", "Teleport failed at " .. step.label)
                                return
                            end
                            task.wait(0.4)
                            for i = 1, step.clicks do
                                triggerLighthouseInteraction(step)
                                task.wait(0.35)
                            end
                        end
                        NotifySuccess("Lighthouse", "Lighthouse activated!")
                    end)
                    _lighthousePuzzleRunning = false
                    if not ok then
                        NotifyError("Lighthouse", tostring(err))
                    end
                end)
            end
        })

        Section_MainTab_Lighthouse:AddButton({
            Title = "TP Lighthouse",
            Callback = function()
                TeleportTo(LIGHTHOUSE_STEPS[4].cf)
                NotifySuccess("Lighthouse", "Teleported to Highwind Lighthouse!")
            end
        })
    end)
end

if MainTab then
    pcall(function()
        local Section_MainTab_AirShip = MainTab:AddSection("Air Ship", "rbxassetid://10723376114")
        local airShipWatchActive = false
        local airShipAutoBoardActive = false
        local airShipBoardRunning = false
        local airShipWatchThread = nil

        local AIRSHIP_BOARD_CF = CFrame.new(794.0125, 1887.6383, -5839.6484, 0.469639, -0.000000, -0.882859, 0.000000, 1.000000, -0.000000, 0.882859, -0.000000, 0.469639)
        local AIRSHIP_EDGE_CF  = CFrame.new(-5767.9912, 2203.9575, 10209.7578, -0.015632, 0.000000, 0.999878, 0.000000, 1.000000, -0.000000, -0.999878, 0.000000, -0.015632)

        local AirShipParagraph = Section_MainTab_AirShip:AddParagraph({
            Title = "Air Ship Status",
            Content = "Click 'Check Timer' or toggle 'Watch Air Ship' to read live timer."
        })

        local function getAirShipSignLabel()
            local ok, lbl = pcall(function()
                local islands = workspace:FindFirstChild("Islands")
                local hw = islands and islands:FindFirstChild("Highwind Isles")
                local sign = hw and hw:FindFirstChild("AirShipSign")
                if not sign then return nil end

                local board = sign:FindFirstChild("Board")
                local front = board and board:FindFirstChild("StatusFront")
                local content = front and front:FindFirstChild("Content")
                local status = content and content:FindFirstChild("Status")
                if status and status:IsA("TextLabel") then
                    return status
                end

                for _, desc in ipairs(sign:GetDescendants()) do
                    if desc:IsA("TextLabel") and desc.Name == "Status" then
                        return desc
                    end
                end
                return nil
            end)
            return ok and lbl or nil
        end

        local function parseAirShipTimer(raw)
            if not raw or raw == "" then return nil, false end
            local lower = raw:lower()
            local h, m, s = raw:match("(%d+):(%d+):(%d+)")
            local totalSecs = nil
            if h and m and s then
                totalSecs = (tonumber(h) or 0) * 3600 + (tonumber(m) or 0) * 60 + (tonumber(s) or 0)
            else
                local m2, s2 = raw:match("(%d+):(%d+)")
                if m2 and s2 then
                    totalSecs = (tonumber(m2) or 0) * 60 + (tonumber(s2) or 0)
                end
            end

            local isWaiting = lower:find("next", 1, true) ~= nil
            local isActive = (not isWaiting) and (
                lower:find("board", 1, true) ~= nil
                or lower:find("active", 1, true) ~= nil
                or lower:find("sail", 1, true) ~= nil
                or lower:find("depart", 1, true) ~= nil
                or lower:find("arrive", 1, true) ~= nil
                or lower:find("here", 1, true) ~= nil
                or (totalSecs ~= nil and totalSecs > 0)
            )
            if isWaiting and totalSecs == 0 then
                isActive = true
            end
            return totalSecs, isActive
        end

        local function updateAirShipStatusUI()
            local lbl = getAirShipSignLabel()
            if not lbl then
                SafeUpdateParagraph(AirShipParagraph, "Sign not found yet. Visit Highwind Isles to load AirShipSign.")
                return nil, nil, false
            end

            local raw = (lbl.ContentText ~= "" and lbl.ContentText) or lbl.Text or ""
            local totalSecs, isActive = parseAirShipTimer(raw)
            local stateText = isActive and "<font color='#39FF14'>ACTIVE / BOARDING</font>" or "<font color='#FFD700'>WAITING</font>"
            local text = string.format(
                "State: %s\nBoard: %s\nWatcher: %s | Auto Board: %s",
                stateText,
                raw ~= "" and raw or "N/A",
                airShipWatchActive and "ON" or "OFF",
                airShipAutoBoardActive and "ON" or "OFF"
            )
            SafeUpdateParagraph(AirShipParagraph, text)
            return raw, totalSecs, isActive
        end

        local function findAirShipBoardPrompt(refPos)
            local bestExact, bestExactDist = nil, 25
            local bestAny, bestAnyDist = nil, 15
            for _, desc in ipairs(workspace:GetDescendants()) do
                if desc:IsA("ProximityPrompt") and desc.Enabled then
                    local parent = desc.Parent
                    local pos = (parent and parent:IsA("Attachment") and parent.WorldPosition)
                        or (parent and parent:IsA("BasePart") and parent.Position)
                        or (parent and parent:IsA("Model") and parent:GetPivot().Position)
                        or (parent and parent:FindFirstAncestorWhichIsA("BasePart") and parent:FindFirstAncestorWhichIsA("BasePart").Position)
                    if pos then
                        local dist = (pos - refPos).Magnitude
                        if desc.KeyboardKeyCode == Enum.KeyCode.E and dist < bestExactDist then
                            bestExact = desc
                            bestExactDist = dist
                        end
                        if dist < bestAnyDist then
                            bestAny = desc
                            bestAnyDist = dist
                        end
                    end
                end
            end
            return bestExact or bestAny
        end

        local function isOnAirShipZone()
            local hrp = getHRP()
            if not hrp then return false end
            return (hrp.Position - AIRSHIP_EDGE_CF.Position).Magnitude < 500
        end

        local function boardAirShipAndMoveToEdge()
            if airShipBoardRunning then
                NotifyWarning("Air Ship", "Already boarding Air Ship!")
                return false
            end
            airShipBoardRunning = true
            local ok, res = pcall(function()
                if isOnAirShipZone() then
                    TeleportTo(AIRSHIP_EDGE_CF)
                    task.wait(0.25)
                    TeleportTo(AIRSHIP_EDGE_CF)
                    NotifySuccess("Air Ship", "Teleported to Air Ship edge!")
                    return true
                end

                NotifyInfo("Air Ship", "Going to Air Ship dock...")
                if not TeleportTo(AIRSHIP_BOARD_CF) then
                    NotifyError("Air Ship", "Failed to teleport to dock!")
                    return false
                end
                task.wait(0.5)

                local prompt = findAirShipBoardPrompt(AIRSHIP_BOARD_CF.Position)
                if prompt then
                    pcall(function()
                        prompt.RequiresLineOfSight = false
                        prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance or 10, 30)
                    end)
                    local holdDur = (prompt.HoldDuration and prompt.HoldDuration > 0) and prompt.HoldDuration or 1.2
                    pcall(function() prompt:InputHoldBegin() end)
                    local holdStart = tick()
                    while tick() - holdStart < (holdDur + 0.45) do
                        if isOnAirShipZone() then break end
                        local hrp = getHRP()
                        if hrp and (hrp.Position - AIRSHIP_BOARD_CF.Position).Magnitude > 300 then break end
                        task.wait(0.08)
                    end
                    pcall(function() prompt:InputHoldEnd() end)

                    local hrpAfterHold = getHRP()
                    if not isOnAirShipZone() and (not hrpAfterHold or (hrpAfterHold.Position - AIRSHIP_BOARD_CF.Position).Magnitude <= 300) then
                        if typeof(fireproximityprompt) == "function" then
                            pcall(function() fireproximityprompt(prompt, 0) end)
                            pcall(function() fireproximityprompt(prompt, holdDur) end)
                            pcall(function() fireproximityprompt(prompt) end)
                        end
                    end
                elseif typeof(keypress) == "function" and typeof(keyrelease) == "function" then
                    pcall(function() keypress(0x45) end)
                    local holdStart = tick()
                    while tick() - holdStart < 2.0 do
                        if isOnAirShipZone() then break end
                        local hrp = getHRP()
                        if hrp and (hrp.Position - AIRSHIP_BOARD_CF.Position).Magnitude > 300 then break end
                        task.wait(0.08)
                    end
                    pcall(function() keyrelease(0x45) end)
                else
                    NotifyWarning("Air Ship", "Boarding prompt not found at dock!")
                    return false
                end

                local warped = false
                for _ = 1, 80 do
                    if isOnAirShipZone() then
                        warped = true
                        break
                    end
                    local hrp = getHRP()
                    if hrp and (hrp.Position - AIRSHIP_BOARD_CF.Position).Magnitude > 300 then
                        warped = true
                        break
                    end
                    task.wait(0.1)
                end

                if not warped then
                    NotifyWarning("Air Ship", "Boarded prompt did not warp yet. Try clicking Board again!")
                    return false
                end

                task.wait(0.55)
                TeleportTo(AIRSHIP_EDGE_CF)
                task.wait(0.25)
                TeleportTo(AIRSHIP_EDGE_CF)
                NotifySuccess("Air Ship", "Boarded & moved to Air Ship edge!")
                return true
            end)
            airShipBoardRunning = false
            if not ok then
                NotifyError("Air Ship", tostring(res))
                return false
            end
            return res
        end

        local function startAirShipWatchLoop()
            if airShipWatchThread then
                pcall(function() task.cancel(airShipWatchThread) end)
                airShipWatchThread = nil
            end
            if not airShipWatchActive and not airShipAutoBoardActive then
                updateAirShipStatusUI()
                return
            end

            local warned5m, warned1m, notifiedActive, boardedThisCycle = false, false, false, false
            airShipWatchThread = task.spawn(function()
                while airShipWatchActive or airShipAutoBoardActive do
                    local _, totalSecs, isActive = updateAirShipStatusUI()
                    if isActive then
                        if not notifiedActive then
                            notifiedActive = true
                            warned5m, warned1m = false, false
                            NotifySuccess("Air Ship", "Air Ship is active now at Highwind Isles!")
                        end
                        if airShipAutoBoardActive and not boardedThisCycle and not isOnAirShipZone() then
                            boardedThisCycle = true
                            boardAirShipAndMoveToEdge()
                        end
                    else
                        notifiedActive = false
                        boardedThisCycle = false
                        if totalSecs then
                            if totalSecs <= 300 and totalSecs > 60 and not warned5m then
                                warned5m = true
                                NotifyInfo("Air Ship", "Next Air Ship in ~5 minutes!")
                            elseif totalSecs <= 60 and totalSecs > 0 and not warned1m then
                                warned1m = true
                                NotifyWarning("Air Ship", "Next Air Ship in < 1 minute!")
                            elseif totalSecs > 310 then
                                warned5m, warned1m = false, false
                            end
                        end
                    end
                    task.wait(1)
                end
                airShipWatchThread = nil
            end)
        end

        Section_MainTab_AirShip:AddToggle("Toggle_WatchAirShip", {
            Title = "Watch Air Ship",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                airShipWatchActive = state
                startAirShipWatchLoop()
                if state then
                    NotifySuccess("Air Ship", "Watching Air Ship timer!")
                else
                    NotifyInfo("Air Ship", "Stopped watching Air Ship.")
                end
            end
        })

        Section_MainTab_AirShip:AddToggle("Toggle_AutoBoardAirShip", {
            Title = "Auto Board Ship",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                airShipAutoBoardActive = state
                startAirShipWatchLoop()
                if state then
                    NotifySuccess("Air Ship", "Auto Board Air Ship ON!")
                else
                    NotifyInfo("Air Ship", "Auto Board Air Ship OFF.")
                end
            end
        })

        Section_MainTab_AirShip:AddButton({
            Title = "Board Air Ship",
            Callback = function()
                task.spawn(boardAirShipAndMoveToEdge)
            end
        })

        Section_MainTab_AirShip:AddButton({
            Title = "TP Ship Edge",
            Callback = function()
                TeleportTo(AIRSHIP_EDGE_CF)
                NotifySuccess("Air Ship", "Teleported to Air Ship edge!")
            end
        })

        Section_MainTab_AirShip:AddButton({
            Title = "Check Timer",
            Callback = function()
                local raw = updateAirShipStatusUI()
                if raw then
                    NotifyInfo("Air Ship", raw)
                else
                    NotifyWarning("Air Ship", "AirShipSign not loaded yet!")
                end
            end
        })

        Section_MainTab_AirShip:AddButton({
            Title = "TP Cartographer",
            Callback = function()
                task.spawn(function()
                    local npcFolder = workspace:FindFirstChild("NPC")
                    local carto = npcFolder and npcFolder:FindFirstChild("Sky Cartographer")
                    if not carto and LOCATIONS["Highwind Isles"] then
                        TeleportTo(LOCATIONS["Highwind Isles"])
                        for _ = 1, 25 do
                            task.wait(0.1)
                            npcFolder = workspace:FindFirstChild("NPC")
                            carto = npcFolder and npcFolder:FindFirstChild("Sky Cartographer")
                            if carto then break end
                        end
                    end
                    if carto then
                        local cf = carto:IsA("PVInstance") and carto:GetPivot() or carto.CFrame
                        TeleportTo(cf * CFrame.new(0, 0, -4))
                        NotifySuccess("Air Ship", "Teleported to Sky Cartographer!")
                    else
                        NotifyWarning("Air Ship", "Sky Cartographer not found!")
                    end
                end)
            end
        })
    end)
end

if MainTab then
    pcall(function()
        local Section_MainTab_SeaMine = MainTab:AddSection("Auto Sea Mine", "rbxassetid://10723376114")

        local ESSENCE_IDS = {
            Small  = 1422,
            Medium = 1423,
            Large  = 1424,
        }

        local seaMineState = {
            AutoMine = false,
            AutoDefuse = false,
            AutoCharge = false,
            SafeESP = false,
            MineThread = nil,
            DefuseThread = nil,
            ESPThread = nil,
            Hooked = false,
            KnownSeed = 0,
            KnownSafe = {},
            LocalUsed = {},
            StatusText = "Idle",
        }

        local SeaMineStatusParagraph = Section_MainTab_SeaMine:AddParagraph({
            Title = "Sea Mine Status",
            Content = "Safe Sea Mines : Sweep Radar (0/10)\nRadar Charges  : 0/3\nStatus         : Idle"
        })
        local RadarEssenceParagraph = nil

        local function getHighwindMinesData()
            local data = nil
            pcall(function()
                local replion = GetPlayerDataReplion()
                if replion then
                    data = replion:Get("HighwindMines")
                end
            end)
            return type(data) == "table" and data or nil
        end

        local function recordSafeMinesForSeed(seed, safeList, replaceSafe)
            if type(safeList) ~= "table" then return end
            if seed and seed ~= 0 then
                if seaMineState.KnownSeed ~= 0 and seaMineState.KnownSeed ~= seed then
                    table.clear(seaMineState.KnownSafe)
                    table.clear(seaMineState.LocalUsed)
                end
                seaMineState.KnownSeed = seed
            elseif seaMineState.KnownSeed == 0 then
                seaMineState.KnownSeed = -1
            end
            if replaceSafe then
                table.clear(seaMineState.KnownSafe)
            end
            for _, idx in pairs(safeList) do
                local n = tonumber(idx)
                if n then
                    seaMineState.KnownSafe[n] = true
                end
            end
        end

        local function scanExistingRadarHighlights()
            local minesFolder = workspace:FindFirstChild("HighwindMinesLocal")
            local data = getHighwindMinesData()
            local dataSeed = data and tonumber(data.Seed) or 0
            if dataSeed ~= 0 then
                if seaMineState.KnownSeed ~= 0 and seaMineState.KnownSeed ~= dataSeed then
                    table.clear(seaMineState.KnownSafe)
                    table.clear(seaMineState.LocalUsed)
                end
                seaMineState.KnownSeed = dataSeed
            end
            if not minesFolder or dataSeed == 0 then return end
            for i = 1, 16 do
                local m = minesFolder:FindFirstChild("Mine" .. tostring(i))
                if m and m:FindFirstChild("RadarHighlight", true) then
                    seaMineState.KnownSafe[i] = true
                end
            end
        end

        local function ensureHighwindMinesHook()
            if seaMineState.Hooked then return end
            pcall(function()
                local ctrlMod = ReplicatedStorage:FindFirstChild("Controllers")
                    and ReplicatedStorage.Controllers:FindFirstChild("HighwindMinesController")
                if not ctrlMod then return end
                local ctrl = require(ctrlMod)
                if type(ctrl) == "table" and type(ctrl.SetRadarSafeMines) == "function" then
                    local orig = ctrl.SetRadarSafeMines
                    ctrl.SetRadarSafeMines = function(self, safeList, ...)
                        local d = getHighwindMinesData()
                        local s = (d and tonumber(d.Seed)) or (seaMineState.KnownSeed ~= 0 and seaMineState.KnownSeed) or -1
                        if type(safeList) == "table" and #safeList > 0 then
                            recordSafeMinesForSeed(s, safeList, true)
                        end
                        return orig(self, safeList, ...)
                    end
                    seaMineState.Hooked = true
                end
            end)
        end

        local function getRemainingSafeMineIndices()
            ensureHighwindMinesHook()
            scanExistingRadarHighlights()

            local data = getHighwindMinesData()
            local seed = data and tonumber(data.Seed) or 0
            if seed ~= 0 then
                if seaMineState.KnownSeed ~= 0 and seaMineState.KnownSeed ~= seed then
                    table.clear(seaMineState.KnownSafe)
                    table.clear(seaMineState.LocalUsed)
                end
                seaMineState.KnownSeed = seed
            end

            local usedMap = {}
            if data and type(data.Used) == "table" then
                for _, u in pairs(data.Used) do
                    local n = tonumber(u)
                    if n then usedMap[n] = true end
                end
            end
            for idx, isDone in pairs(seaMineState.LocalUsed) do
                if isDone then
                    usedMap[idx] = true
                end
            end

            local list = {}
            local anyKnown = false
            local knownTotal = 0
            local knownDone = 0
            for idx, isSafe in pairs(seaMineState.KnownSafe) do
                if isSafe then
                    anyKnown = true
                    knownTotal = knownTotal + 1
                    if usedMap[idx] then
                        knownDone = knownDone + 1
                    else
                        table.insert(list, idx)
                    end
                end
            end
            table.sort(list)

            local usedTotal = 0
            for _ in pairs(usedMap) do
                usedTotal = usedTotal + 1
            end
            local doneCount = anyKnown and math.max(knownDone, usedTotal) or usedTotal
            return list, anyKnown, data, knownTotal, doneCount
        end

        local function getEssenceInventoryStats()
            local counts = { Small = 0, Medium = 0, Large = 0 }
            local entries = { Small = {}, Medium = {}, Large = {} }

            pcall(function()
                local replion = GetPlayerDataReplion()
                if not replion then return end
                local inv = replion:GetExpect("Inventory")
                if type(inv) ~= "table" then return end

                local seenUUID = {}
                for bucketName, bucket in pairs(inv) do
                    if type(bucket) == "table" then
                        for _, item in pairs(bucket) do
                            if type(item) == "table" and item.Id then
                                local idNum = tonumber(item.Id)
                                local qty = tonumber(item.Quantity) or 1
                                for tier, targetId in pairs(ESSENCE_IDS) do
                                    if idNum == targetId then
                                        local key = item.UUID or (tostring(bucketName) .. "_" .. tostring(idNum) .. "_" .. tostring(qty))
                                        if not seenUUID[key] then
                                            seenUUID[key] = true
                                            counts[tier] = counts[tier] + qty
                                            table.insert(entries[tier], {
                                                UUID = item.UUID,
                                                Id = idNum,
                                                Name = item.Name or (tier .. " Mutation Essence"),
                                                Quantity = qty,
                                                Category = tostring(bucketName)
                                            })
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)

            return counts, entries
        end

        local function updateSeaMineStatusUI(overrideStatus)
            if overrideStatus then
                seaMineState.StatusText = overrideStatus
            end

            local safeList, anyKnown, data, knownTotal, doneCount = getRemainingSafeMineIndices()
            local charges = data and tonumber(data.RadarCharges) or 0
            local lockedUntil = data and tonumber(data.LockedUntil) or 0
            local lockLeft = math.max(0, math.ceil(lockedUntil - workspace:GetServerTimeNow()))
            local counts = getEssenceInventoryStats()

            local remCount = anyKnown and #safeList or math.max(0, 10 - (doneCount or 0))
            local safeText
            if not anyKnown then
                safeText = string.format("<font color='#FFD700'>%d/10 Belum Selesai - Sweep Radar</font>", remCount)
            elseif #safeList > 0 then
                local labels = {}
                for _, idx in ipairs(safeList) do
                    table.insert(labels, "#" .. tostring(idx))
                end
                safeText = string.format("<font color='#39FF14'>%d/10 Belum Selesai</font> - %s", #safeList, table.concat(labels, ", "))
            elseif (doneCount or 0) >= 10 or (knownTotal or 0) >= 10 then
                safeText = "<font color='#39FF14'>0/10 Belum Selesai - Semua Selesai</font>"
            else
                safeText = string.format("<font color='#FFA500'>%d/10 Belum Selesai - Perlu Sweep</font>", math.max(0, 10 - (doneCount or 0)))
            end

            local statusDisplay = seaMineState.StatusText or "Idle"
            if lockLeft > 0 then
                statusDisplay = string.format("Cave-In Cooldown %ds", lockLeft)
            end

            local seaMineContent = string.format(
                "Belum Selesai  : %s\nSudah Selesai  : %d/10\nRadar Charges  : <font color='%s'>%d/3</font>\nStatus         : %s",
                safeText,
                math.min(doneCount or 0, 10),
                charges > 0 and "#39FF14" or "#FF6B6B",
                charges,
                statusDisplay
            )
            SafeUpdateParagraph(SeaMineStatusParagraph, seaMineContent)

            local radarContent = string.format(
                "Radar Charges  : <font color='%s'>%d/3</font>\nSmall Essence  : <font color='#87CEEB'>%dx</font>\nMedium Essence : <font color='#87CEEB'>%dx</font>\nLarge Essence  : <font color='#87CEEB'>%dx</font>\nStatus         : %s",
                charges > 0 and "#39FF14" or "#FF6B6B",
                charges,
                counts.Small,
                counts.Medium,
                counts.Large,
                statusDisplay
            )
            SafeUpdateParagraph(RadarEssenceParagraph, radarContent)
            return safeList, anyKnown, data, counts
        end

        local function clearSafeMineESP()
            local minesFolder = workspace:FindFirstChild("HighwindMinesLocal")
            if not minesFolder then return end
            for _, m in ipairs(minesFolder:GetChildren()) do
                local hl = m:FindFirstChild("QuantumSafeMineHL")
                if hl then pcall(function() hl:Destroy() end) end
                local bb = m:FindFirstChild("QuantumSafeMineBB", true)
                if bb then pcall(function() bb:Destroy() end) end
            end
        end

        local function syncSafeMineESP()
            if not seaMineState.SafeESP then
                clearSafeMineESP()
                return
            end
            local minesFolder = workspace:FindFirstChild("HighwindMinesLocal")
            if not minesFolder then return end

            local safeList = getRemainingSafeMineIndices()
            local safeLookup = {}
            for _, idx in ipairs(safeList) do
                safeLookup[idx] = true
            end

            for i = 1, 16 do
                local m = minesFolder:FindFirstChild("Mine" .. tostring(i))
                if m then
                    local hl = m:FindFirstChild("QuantumSafeMineHL")
                    local bb = m:FindFirstChild("QuantumSafeMineBB", true)
                    if safeLookup[i] then
                        if not hl then
                            hl = Instance.new("Highlight")
                            hl.Name = "QuantumSafeMineHL"
                            hl.FillColor = Color3.fromRGB(163, 230, 53)
                            hl.FillTransparency = 0.45
                            hl.OutlineColor = Color3.fromRGB(217, 249, 157)
                            hl.OutlineTransparency = 0
                            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            hl.Parent = m
                        end
                        local adornee = m:IsA("Model") and (m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")) or m
                        if adornee and not bb then
                            local gui = Instance.new("BillboardGui")
                            gui.Name = "QuantumSafeMineBB"
                            gui.Adornee = adornee
                            gui.Size = UDim2.new(0, 140, 0, 28)
                            gui.StudsOffset = Vector3.new(0, 3.5, 0)
                            gui.AlwaysOnTop = true
                            gui.Parent = m

                            local lbl = Instance.new("TextLabel")
                            lbl.Size = UDim2.new(1, 0, 1, 0)
                            lbl.BackgroundColor3 = Color3.fromRGB(13, 23, 8)
                            lbl.BackgroundTransparency = 0.25
                            lbl.TextColor3 = Color3.fromRGB(190, 242, 100)
                            lbl.Font = Enum.Font.GothamBold
                            lbl.TextSize = 12
                            lbl.Text = "SAFE MINE #" .. tostring(i)
                            lbl.Parent = gui

                            local corner = Instance.new("UICorner")
                            corner.CornerRadius = UDim.new(0, 6)
                            corner.Parent = lbl
                        end
                    else
                        if hl then pcall(function() hl:Destroy() end) end
                        if bb then pcall(function() bb:Destroy() end) end
                    end
                end
            end
        end

        local MINE_RADAR_ID = 1417

        local function findAndHoldItem(targetId, targetUUID, preferredCategory, nameHint)
            local replion = GetPlayerDataReplion()
            local RE_EquipItem = Events.equipItemRemote or GetServerRemote("RE/EquipItem") or (net and net:FindFirstChild("RE/EquipItem"))
            local RE_EquipTool = Events.equipToolRemote or Events.equip or GetServerRemote("RE/EquipToolFromHotbar") or (net and net:FindFirstChild("RE/EquipToolFromHotbar"))
            local RE_UnequipItem = Events.unequip_item or GetServerRemote("RE/UnequipItem") or (net and net:FindFirstChild("RE/UnequipItem"))
            local hintLow = type(nameHint) == "string" and nameHint:lower() or ""

            local uuid = targetUUID
            local bucketCat = preferredCategory
            local rodIds = {}
            local radarIds = {}
            if replion then
                local okInv, inv = pcall(function() return replion:GetExpect("Inventory") end)
                if okInv and type(inv) == "table" then
                    if type(inv["Fishing Rods"]) == "table" then
                        for _, r in pairs(inv["Fishing Rods"]) do
                            if type(r) == "table" and r.UUID then rodIds[r.UUID] = true end
                        end
                    end
                    for catName, bucket in pairs(inv) do
                        if type(bucket) == "table" then
                            for _, it in pairs(bucket) do
                                if type(it) == "table" and it.UUID then
                                    if tonumber(it.Id) == MINE_RADAR_ID then
                                        radarIds[it.UUID] = true
                                    end
                                    if (uuid and it.UUID == uuid) or (not uuid and targetId and tonumber(it.Id) == tonumber(targetId)) then
                                        uuid = it.UUID
                                        bucketCat = tostring(catName)
                                    end
                                end
                            end
                        end
                    end
                end
            end

            local function isHoldingTarget()
                if uuid and replion then
                    local okEq, eqId = pcall(function() return replion:Get("EquippedId") end)
                    if okEq then
                        return eqId == uuid
                    end
                end
                local char = LocalPlayer and LocalPlayer.Character
                local heldTool = char and char:FindFirstChildOfClass("Tool")
                if heldTool then
                    local tId = tonumber(heldTool:GetAttribute("ItemId") or heldTool:GetAttribute("Id"))
                    if targetId and tId == tonumber(targetId) then return true end
                    if hintLow ~= "" and heldTool.Name:lower():find(hintLow, 1, true) then return true end
                end
                return false
            end

            if isHoldingTarget() then
                return true
            end

            local function getHotbarSlot()
                if not uuid or not replion then return nil, {}, 0 end
                local okList, eqItems = pcall(function() return replion:Get("EquippedItems") end)
                if okList and type(eqItems) == "table" then
                    local foundIdx = nil
                    local count = 0
                    for k, eqU in pairs(eqItems) do
                        local n = tonumber(k)
                        if n and eqU ~= nil then
                            count = count + 1
                            if eqU == uuid then
                                foundIdx = n
                            end
                        end
                    end
                    return foundIdx, eqItems, count
                end
                return nil, {}, 0
            end

            local function trySlotItem(eqItems, forceFreeSlot)
                if forceFreeSlot and type(eqItems) == "table" and RE_UnequipItem then
                    local unequipTarget = nil
                    for i = 10, 2, -1 do
                        local u = eqItems[i]
                        if u and u ~= uuid and not radarIds[u] and not rodIds[u] then
                            unequipTarget = u
                            break
                        end
                    end
                    if not unequipTarget then
                        for i = 10, 2, -1 do
                            local u = eqItems[i]
                            if u and u ~= uuid and not radarIds[u] then
                                unequipTarget = u
                                break
                            end
                        end
                    end
                    if unequipTarget then
                        pcall(function() RE_UnequipItem:FireServer(unequipTarget) end)
                        task.wait(0.25)
                    end
                end
                local tried = {}
                for _, cat in ipairs({ bucketCat, preferredCategory, "Items", "Gears" }) do
                    if cat and cat ~= "" and not tried[cat] then
                        tried[cat] = true
                        pcall(function() RE_EquipItem:FireServer(uuid, cat) end)
                        for _ = 1, 12 do
                            task.wait(0.05)
                            local s = getHotbarSlot()
                            if s then return s end
                        end
                    end
                end
                return nil
            end

            if uuid and replion then
                local slotIdx, eqItems, eqCount = getHotbarSlot()
                if not slotIdx and RE_EquipItem then
                    slotIdx = trySlotItem(eqItems, eqCount >= 5)
                    if not slotIdx and RE_UnequipItem then
                        local _, eqItems2 = getHotbarSlot()
                        slotIdx = trySlotItem(eqItems2, true)
                    end
                end
                if slotIdx and RE_EquipTool then
                    for attempt = 1, 2 do
                        pcall(function() RE_EquipTool:FireServer(slotIdx) end)
                        for _ = 1, 14 do
                            task.wait(0.05)
                            if isHoldingTarget() then return true end
                        end
                        if attempt == 1 then
                            slotIdx = getHotbarSlot() or slotIdx
                        end
                    end
                end
            end

            if RE_EquipTool and hintLow ~= "" then
                local bpGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("Backpack")
                local display = bpGui and bpGui:FindFirstChild("Display")
                if display then
                    local tiles = {}
                    for _, ch in ipairs(display:GetChildren()) do
                        if ch:IsA("ImageButton") and ch.Name == "Tile" then
                            table.insert(tiles, ch)
                        end
                    end
                    table.sort(tiles, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
                    for slotNum, tile in ipairs(tiles) do
                        for _, desc in ipairs(tile:GetDescendants()) do
                            if desc:IsA("TextLabel") and desc.Text:lower():find(hintLow, 1, true) then
                                pcall(function() RE_EquipTool:FireServer(slotNum) end)
                                task.wait(0.25)
                                if isHoldingTarget() then return true end
                            end
                        end
                    end
                end
            end

            return isHoldingTarget()
        end

        local function triggerRadarSweep()
            ensureHighwindMinesHook()
            local rfSweep = GetServerRemote("RF/HighwindMinesRadarSweep") or (net and net:FindFirstChild("RF/HighwindMinesRadarSweep"))
            if not rfSweep then
                NotifyError("Sea Mine", "RF/HighwindMinesRadarSweep not found!")
                return false, "NoRemote"
            end

            updateSeaMineStatusUI("Holding Mine Radar...")
            local heldOk = findAndHoldItem(MINE_RADAR_ID, nil, "Gears", "mine radar")
            if not heldOk then
                task.wait(0.15)
                heldOk = findAndHoldItem(MINE_RADAR_ID, nil, "Gears", "mine radar")
            end
            if not heldOk then
                updateSeaMineStatusUI("Failed to Hold Mine Radar")
                return false, "HoldRadarFailed"
            end
            task.wait(0.12)

            local ok, res1, res2, res3 = pcall(function()
                return rfSweep:InvokeServer()
            end)
            if not ok then
                NotifyError("Sea Mine", "Radar sweep error: " .. tostring(res1))
                return false, tostring(res1)
            end

            local safeTable = (type(res1) == "table" and res1) or (type(res2) == "table" and res2)
            local data = getHighwindMinesData()
            local activeSeed = (data and tonumber(data.Seed)) or (seaMineState.KnownSeed ~= 0 and seaMineState.KnownSeed) or -1
            if safeTable then
                local candidate = safeTable.SafeMines or safeTable.Mines or safeTable
                if type(candidate) == "table" then
                    recordSafeMinesForSeed(activeSeed, candidate, true)
                    if #candidate > 0 then
                        pcall(function()
                            local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
                            local ctrlMod = ctrlFolder and ctrlFolder:FindFirstChild("HighwindMinesController")
                            if ctrlMod then
                                local okCtrl, ctrl = pcall(require, ctrlMod)
                                if okCtrl and type(ctrl) == "table" and type(ctrl.SetRadarSafeMines) == "function" then
                                    ctrl:SetRadarSafeMines(candidate)
                                end
                            end
                        end)
                    end
                end
            elseif res1 == false then
                local errMsg = type(res2) == "string" and res2 or "SweepRejected"
                NotifyWarning("Sea Mine", errMsg)
                updateSeaMineStatusUI(errMsg)
                return false, errMsg
            end

            task.wait(0.2)
            scanExistingRadarHighlights()
            syncSafeMineESP()
            local safeList = updateSeaMineStatusUI()
            NotifySuccess("Sea Mine", string.format("Radar swept! %d safe mines found.", #safeList))
            return #safeList > 0, #safeList > 0 and nil or "NoSafeMines"
        end

        local function getEssenceTankCharger()
            local frontCF = CFrame.new(661.5201, 1900.8239, -5565.2881, 0.845793, -0.000000, 0.533512, 0.000000, 1.000000, -0.000000, -0.533512, 0.000000, 0.845793)
            local cs = game:GetService("CollectionService")
            for _, obj in ipairs(cs:GetTagged("RadarCharger")) do
                return obj, frontCF
            end
            local islands = workspace:FindFirstChild("Islands")
            local hw = islands and islands:FindFirstChild("Highwind Isles")
            local bldg = hw and hw:FindFirstChild("ScienceLaundromat_Building")
            local interior = bldg and bldg:FindFirstChild("Interior")
            local tank = interior and interior:FindFirstChild("EssenceTank_RadarCharger")
            return tank, frontCF
        end

        local function chooseBestEssenceEntry(entries, missingCharges)
            local order
            if missingCharges >= 3 then
                order = { "Large", "Medium", "Small" }
            elseif missingCharges == 2 then
                order = { "Medium", "Large", "Small" }
            else
                order = { "Small", "Medium", "Large" }
            end
            for _, tier in ipairs(order) do
                if entries[tier] and #entries[tier] > 0 then
                    return entries[tier][1], tier
                end
            end
            return nil, nil
        end

        local function chargeRadarRoutine(returnAfter)
            local dataBefore = getHighwindMinesData()
            local chargesNow = dataBefore and tonumber(dataBefore.RadarCharges) or 0
            if chargesNow >= 3 then
                NotifyInfo("Sea Mine", "Mine Radar already 3/3!")
                return true
            end

            local rfCharge = GetServerRemote("RF/HighwindMinesChargeRadar") or (net and net:FindFirstChild("RF/HighwindMinesChargeRadar"))
            if not rfCharge then
                NotifyError("Sea Mine", "RF/HighwindMinesChargeRadar not found!")
                return false
            end

            local _, initEntries = getEssenceInventoryStats()
            local firstEntry = chooseBestEssenceEntry(initEntries, 3 - chargesNow)
            if not firstEntry then
                NotifyWarning("Sea Mine", "No Mutation Essence left (Small/Medium/Large = 0)!")
                return false
            end

            local hrp = getHRP()
            local savedCF = returnAfter and hrp and hrp.CFrame or nil

            updateSeaMineStatusUI("TP Radar Charger...")
            local charger, targetCF = getEssenceTankCharger()
            pcall(function()
                if LocalPlayer and type(LocalPlayer.RequestStreamAroundAsync) == "function" then
                    LocalPlayer:RequestStreamAroundAsync(targetCF.Position, 25)
                end
            end)
            TeleportTo(targetCF)

            local cs = game:GetService("CollectionService")
            for _ = 1, 20 do
                task.wait(0.1)
                charger, targetCF = getEssenceTankCharger()
                local hrpNow = getHRP()
                if hrpNow and (hrpNow.Position - targetCF.Position).Magnitude > 6 then
                    TeleportTo(targetCF)
                end
                if #cs:GetTagged("RadarCharger") > 0 or (charger and charger:FindFirstChildWhichIsA("BasePart", true)) then
                    break
                end
            end
            TeleportTo(targetCF)
            task.wait(0.25)

            local anyCharged = false
            local lastErr = nil
            for _ = 1, 3 do
                local dCur = getHighwindMinesData()
                local curCharges = dCur and tonumber(dCur.RadarCharges) or chargesNow
                if curCharges >= 3 then
                    chargesNow = curCharges
                    break
                end

                local _, entries = getEssenceInventoryStats()
                local entry, tier = chooseBestEssenceEntry(entries, 3 - curCharges)
                if not entry or not entry.UUID then break end

                updateSeaMineStatusUI("Charging Radar (" .. tier .. ")...")
                local heldOk = findAndHoldItem(entry.Id, entry.UUID, "Items", "essence")
                if not heldOk then
                    task.wait(0.15)
                    heldOk = findAndHoldItem(entry.Id, entry.UUID, "Items", "essence")
                end
                if not heldOk then
                    lastErr = "Failed to hold " .. tostring(tier) .. " Essence"
                    break
                end

                local hrpPosCheck = getHRP()
                if hrpPosCheck and (hrpPosCheck.Position - targetCF.Position).Magnitude > 8 then
                    TeleportTo(targetCF)
                    task.wait(0.25)
                else
                    task.wait(0.12)
                end

                local okC, r1, r2 = pcall(function()
                    return rfCharge:InvokeServer(entry.UUID)
                end)
                local resTbl = okC and ((type(r1) == "table" and r1) or (r1 == true and type(r2) == "table" and r2)) or nil
                if resTbl and tonumber(resTbl.Charges) then
                    chargesNow = tonumber(resTbl.Charges)
                    anyCharged = true
                    local tSync = os.clock() + 1.0
                    while os.clock() < tSync do
                        local dSync = getHighwindMinesData()
                        if dSync and tonumber(dSync.RadarCharges) and tonumber(dSync.RadarCharges) >= chargesNow then
                            break
                        end
                        task.wait(0.08)
                    end
                    task.wait(0.15)
                else
                    task.wait(0.25)
                    local dAfter = getHighwindMinesData()
                    if dAfter and tonumber(dAfter.RadarCharges) and tonumber(dAfter.RadarCharges) > curCharges then
                        chargesNow = tonumber(dAfter.RadarCharges)
                        anyCharged = true
                    else
                        if okC and r1 == false and type(r2) == "string" then
                            lastErr = r2
                            if r2:lower():find("cooldown") then
                                task.wait(0.6)
                                continue
                            end
                        elseif not okC then
                            lastErr = tostring(r1)
                        end
                        break
                    end
                end
            end

            if savedCF then
                task.wait(0.2)
                TeleportTo(savedCF)
                task.wait(0.25)
            end

            updateSeaMineStatusUI(anyCharged and string.format("Radar Charged (%d/3)", chargesNow) or (lastErr or "Charge Failed"))
            if anyCharged then
                NotifySuccess("Sea Mine", string.format("Mine Radar charged (%d/3)!", chargesNow))
            else
                NotifyWarning("Sea Mine", lastErr and ("Charge failed: " .. tostring(lastErr)) or "Failed to charge Radar. Ensure Essence is in Inventory.")
            end
            return anyCharged
        end

        local function getMineVisible(r, c)
            local y = r + 0.5
            if y < 0.94 then return false end
            local dx = (c + 0.5) - 5.0
            local dy = y - 5.17
            return (dx * dx + dy * dy) <= (4.9 * 4.9)
        end

        local function solveBoardViaRemote(board)
            if type(board) ~= "table" then return false, "NoBoard" end
            local rfDig = GetServerRemote("RF/HighwindMinesDigHit") or (net and net:FindFirstChild("RF/HighwindMinesDigHit"))
            if not rfDig then return false, "NoDigRemote" end
            local rfLeave = GetServerRemote("RF/HighwindMinesLeaveDig") or (net and net:FindFirstChild("RF/HighwindMinesLeaveDig"))

            local width = tonumber(board.Width) or 10
            local height = tonumber(board.Height) or 10
            local dur = tonumber(board.Durability) or 40
            local totalTreasures = tonumber(board.TreasureCount) or 0
            local layers = {}
            for i = 1, width * height do
                layers[i] = (board.Layers and tonumber(board.Layers[i])) or 0
            end

            local revealed = {}
            local foundKeys = {}
            local foundCount = 0
            local hitCounts = {}
            local lastHitTime = 0
            local retryCount = 0
            local ended = false
            local reason = "Unknown"

            while dur > 0 and not ended and seaMineState.AutoMine do
                local revMap = {}
                local revList = {}
                local unfoundRevCount = 0
                local minRevLayer = 99
                for key, rev in pairs(revealed) do
                    if not foundKeys[key] and type(rev.Cells) == "table" then
                        local hasLive = false
                        for _, ci in ipairs(rev.Cells) do
                            if (layers[ci] or 0) > 0 then
                                hasLive = true
                                revMap[ci] = true
                                table.insert(revList, ci)
                                if layers[ci] < minRevLayer then minRevLayer = layers[ci] end
                            end
                        end
                        if hasLive then
                            unfoundRevCount = unfoundRevCount + 1
                        end
                    end
                end

                local targetIdx, chosenTool = nil, "Pickaxe"
                local PICK_PAT = { {0,0,2}, {1,0,1}, {-1,0,1}, {0,1,1}, {0,-1,1} }
                local HAMM_PAT = { {0,0,2}, {1,0,2}, {-1,0,2}, {0,1,2}, {0,-1,2}, {1,1,1}, {-1,1,1}, {1,-1,1}, {-1,-1,1} }

                if #revList > 0 then
                    local bestPickIdx, bestPickScore = nil, -9999
                    for r = 0, height - 1 do
                        for c = 0, width - 1 do
                            if getMineVisible(r, c) then
                                local idx = r * width + c + 1
                                local revDmg, revCleared, extraDmg = 0, 0, 0
                                for _, p in ipairs(PICK_PAT) do
                                    local nr, nc = r + p[1], c + p[2]
                                    if nr >= 0 and nr < height and nc >= 0 and nc < width and getMineVisible(nr, nc) then
                                        local ni = nr * width + nc + 1
                                        local l = layers[ni] or 0
                                        if l > 0 then
                                            local dmg = math.min(l, p[3])
                                            if revMap[ni] then
                                                revDmg = revDmg + dmg
                                                if l <= p[3] then revCleared = revCleared + 1 end
                                            else
                                                extraDmg = extraDmg + dmg
                                            end
                                        end
                                    end
                                end
                                if revDmg > 0 then
                                    local sc = (revDmg * 12) + (revCleared * 8) + (extraDmg * 1.5) - ((hitCounts[idx] or 0) * 18)
                                    if sc > bestPickScore then
                                        bestPickScore = sc
                                        bestPickIdx = idx
                                    end
                                end
                            end
                        end
                    end

                    local bestHammIdx, bestHammScore, bestHammRevCells = nil, -9999, 0
                    if dur >= 4 and #revList >= 3 then
                        for r = 0, height - 1 do
                            for c = 0, width - 1 do
                                if getMineVisible(r, c) then
                                    local idx = r * width + c + 1
                                    local revDmg, revCells, revCleared, extraDmg = 0, 0, 0, 0
                                    for _, p in ipairs(HAMM_PAT) do
                                        local nr, nc = r + p[1], c + p[2]
                                        if nr >= 0 and nr < height and nc >= 0 and nc < width and getMineVisible(nr, nc) then
                                            local ni = nr * width + nc + 1
                                            local l = layers[ni] or 0
                                            if l > 0 then
                                                local dmg = math.min(l, p[3])
                                                if revMap[ni] then
                                                    revDmg = revDmg + dmg
                                                    revCells = revCells + 1
                                                    if l <= p[3] then revCleared = revCleared + 1 end
                                                else
                                                    extraDmg = extraDmg + dmg
                                                end
                                            end
                                        end
                                    end
                                    if revCells >= 4 then
                                        local sc = ((revDmg * 12) + (revCleared * 8) + (extraDmg * 1.2)) / 3 - ((hitCounts[idx] or 0) * 18)
                                        if sc > bestHammScore then
                                            bestHammScore = sc
                                            bestHammIdx = idx
                                            bestHammRevCells = revCells
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if bestHammIdx and bestHammRevCells >= 4 and bestHammScore > bestPickScore * 1.05 then
                        targetIdx = bestHammIdx
                        chosenTool = "Hammer"
                    elseif bestPickIdx then
                        targetIdx = bestPickIdx
                        chosenTool = "Pickaxe"
                    end
                else
                    if dur <= 1 then
                        if rfLeave then pcall(function() rfLeave:InvokeServer() end) end
                        return false, "LeftSafe"
                    end
                    local minBoardLayer = 99
                    for r = 0, height - 1 do
                        for c = 0, width - 1 do
                            if getMineVisible(r, c) then
                                local l = layers[r * width + c + 1] or 0
                                if l > 0 and l < minBoardLayer then minBoardLayer = l end
                            end
                        end
                    end
                    if minBoardLayer >= 99 then break end

                    local bestPickIdx, bestPickEff = nil, -9999
                    for r = 0, height - 1 do
                        for c = 0, width - 1 do
                            if getMineVisible(r, c) then
                                local idx = r * width + c + 1
                                local effDmg, breaks = 0, 0
                                for _, p in ipairs(PICK_PAT) do
                                    local nr, nc = r + p[1], c + p[2]
                                    if nr >= 0 and nr < height and nc >= 0 and nc < width and getMineVisible(nr, nc) then
                                        local l = layers[nr * width + nc + 1] or 0
                                        if l > 0 then
                                            effDmg = effDmg + math.min(l, p[3])
                                            if l <= p[3] then breaks = breaks + 1 end
                                        end
                                    end
                                end
                                if effDmg > 0 then
                                    local centerBonus = ((layers[idx] or 0) > 0) and 1.2 or 0
                                    local eff = effDmg + (breaks * 3.0) + centerBonus - ((hitCounts[idx] or 0) * 15)
                                    if eff > bestPickEff then
                                        bestPickEff = eff
                                        bestPickIdx = idx
                                    end
                                end
                            end
                        end
                    end

                    local bestHammIdx, bestHammEff = nil, -9999
                    if dur >= 4 then
                        for r = 0, height - 1 do
                            for c = 0, width - 1 do
                                if getMineVisible(r, c) then
                                    local idx = r * width + c + 1
                                    local effDmg, breaks = 0, 0
                                    for _, p in ipairs(HAMM_PAT) do
                                        local nr, nc = r + p[1], c + p[2]
                                        if nr >= 0 and nr < height and nc >= 0 and nc < width and getMineVisible(nr, nc) then
                                            local l = layers[nr * width + nc + 1] or 0
                                            if l > 0 then
                                                effDmg = effDmg + math.min(l, p[3])
                                                if l <= p[3] then breaks = breaks + 1 end
                                            end
                                        end
                                    end
                                    if effDmg >= 11 or breaks >= 4 then
                                        local eff = (effDmg + (breaks * 3.0)) / 3 - ((hitCounts[idx] or 0) * 15)
                                        if eff > bestHammEff then
                                            bestHammEff = eff
                                            bestHammIdx = idx
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if bestHammIdx and bestHammEff > bestPickEff * 1.15 then
                        targetIdx = bestHammIdx
                        chosenTool = "Hammer"
                    else
                        targetIdx = bestPickIdx
                        chosenTool = "Pickaxe"
                    end
                end

                if dur <= 1 then
                    local canClearOnLastHit = false
                    if chosenTool == "Pickaxe" and targetIdx and #revList > 0 then
                        local remTreasures = (totalTreasures > 0) and (totalTreasures - foundCount) or unfoundRevCount
                        if remTreasures <= unfoundRevCount then
                            local hitMap = {}
                            local tr0 = math.floor((targetIdx - 1) / width)
                            local tc0 = (targetIdx - 1) % width
                            for _, p in ipairs(PICK_PAT) do
                                local nr, nc = tr0 + p[1], tc0 + p[2]
                                if nr >= 0 and nr < height and nc >= 0 and nc < width and getMineVisible(nr, nc) then
                                    local ni = nr * width + nc + 1
                                    hitMap[ni] = (hitMap[ni] or 0) + p[3]
                                end
                            end
                            local allCleared = true
                            for _, ci in ipairs(revList) do
                                if (layers[ci] or 0) > (hitMap[ci] or 0) then
                                    allCleared = false
                                    break
                                end
                            end
                            canClearOnLastHit = allCleared
                        end
                    end
                    if not canClearOnLastHit then
                        if rfLeave then pcall(function() rfLeave:InvokeServer() end) end
                        return false, "LeftSafe"
                    end
                end

                if not targetIdx then break end
                local dt = os.clock() - lastHitTime
                if dt < 0.11 then task.wait(0.11 - dt) end
                lastHitTime = os.clock()

                local okH, r1, r2 = pcall(function()
                    return rfDig:InvokeServer(chosenTool, targetIdx)
                end)
                local hitRes = okH and ((type(r1) == "table" and r1) or (r1 == true and type(r2) == "table" and r2)) or nil
                if not hitRes then
                    if okH and r1 == false and type(r2) == "string" and r2:lower():find("cooldown") and retryCount < 4 then
                        retryCount = retryCount + 1
                        task.wait(0.12)
                        continue
                    end
                    if okH and r1 == false and type(r2) == "string" then
                        reason = r2
                    end
                    break
                end

                retryCount = 0
                hitCounts[targetIdx] = (hitCounts[targetIdx] or 0) + 1

                if type(hitRes.Tiles) == "table" then
                    for _, tile in ipairs(hitRes.Tiles) do
                        local ti, nl = tonumber(tile[1]), tonumber(tile[2])
                        if ti and nl then layers[ti] = nl end
                    end
                end
                if hitRes.Durability ~= nil then
                    dur = tonumber(hitRes.Durability) or dur
                end
                if type(hitRes.Revealed) == "table" then
                    for _, rv in ipairs(hitRes.Revealed) do
                        if type(rv) == "table" and type(rv.Cells) == "table" and rv.Cells[1] then
                            revealed[rv.Cells[1]] = rv
                        end
                    end
                end
                if type(hitRes.Found) == "table" then
                    for _, fnd in ipairs(hitRes.Found) do
                        if type(fnd) == "table" and type(fnd.Cells) == "table" and fnd.Cells[1] then
                            local k = fnd.Cells[1]
                            if not foundKeys[k] then
                                foundKeys[k] = true
                                foundCount = foundCount + 1
                            end
                        end
                    end
                end
                if hitRes.Ended then
                    ended = true
                    reason = tostring(hitRes.Reason or "Ended")
                    break
                end
            end

            if not ended and rfLeave then
                pcall(function() rfLeave:InvokeServer() end)
                task.wait(0.15)
            else
                task.wait(0.2)
            end

            return reason == "Cleared", reason
        end

        local ROCK_IMG_TIER1 = "rbxassetid://79161511077297"
        local ROCK_IMG_TIER2 = "rbxassetid://94108835963986"
        local ROCK_IMG_TIER3 = "rbxassetid://108314679049072"

        local function solveMiningGameBoard()
            local playerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
            local mg = playerGui and playerGui:FindFirstChild("MiningGame")
            if not mg or not mg.Enabled then return false end

            local mainFrame = mg:FindFirstChild("MainFrame")
            if mainFrame and (seaMineState.AutoMine or seaMineState.AutoDefuse) then
                mainFrame.Visible = false
            end
            local cellContainer = mainFrame and mainFrame:FindFirstChild("CellContainer")
            local bg = mainFrame and mainFrame:FindFirstChild("BG")
            local hiddenTreasures = bg and bg:FindFirstChild("HiddenTreasures")
            local buttons = mainFrame and mainFrame:FindFirstChild("Buttons")
            local btnContainer = buttons and buttons:FindFirstChild("Container")
            local hammerBtn = btnContainer and btnContainer:FindFirstChild("Hammer")
            local pickaxeBtn = btnContainer and btnContainer:FindFirstChild("Pickaxe")
            local top = mainFrame and mainFrame:FindFirstChild("Top")
            local bar = top and top:FindFirstChild("Bar")
            local barGrad = bar and bar:FindFirstChildOfClass("UIGradient")
            if not cellContainer or not hammerBtn or not pickaxeBtn then return false end

            local rfDig = GetServerRemote("RF/HighwindMinesDigHit") or (net and net:FindFirstChild("RF/HighwindMinesDigHit"))

            local function getActiveToolName()
                local hCol = hammerBtn.ImageColor3
                local pCol = pickaxeBtn.ImageColor3
                if hCol and pCol and hCol.R > 0.8 and pCol.R < 0.7 then
                    return "Hammer"
                end
                return "Pickaxe"
            end

            local function pickTool(name)
                if getActiveToolName() == name then return true end
                local btn = (name == "Hammer") and hammerBtn or pickaxeBtn
                for _ = 1, 3 do
                    if typeof(firesignal) == "function" then
                        pcall(function() firesignal(btn.Activated) end)
                        pcall(function() firesignal(btn.MouseButton1Click) end)
                    else
                        pcall(function() btn:Activate() end)
                    end
                    for _ = 1, 8 do
                        task.wait(0.015)
                        if getActiveToolName() == name then return true end
                    end
                end
                return getActiveToolName() == name
            end

            local function getDurability()
                if barGrad then
                    return math.floor(math.clamp(barGrad.Offset.X, 0, 1) * 40 + 0.5)
                end
                return 40
            end

            local function isInsideCircle(r, c)
                return getMineVisible(r, c)
            end

            local function getCellState(idx)
                local cell = cellContainer:FindFirstChild("Cell" .. tostring(idx))
                if not cell then return false, 0, 0, nil end
                local rock = cell:FindFirstChild("Rock")
                if not rock or not rock.Visible then return false, 0, 0, cell end

                local c1 = cell:FindFirstChild("Cracked1")
                local c2 = cell:FindFirstChild("Cracked2")
                local cracked1 = c1 and c1.Visible or false
                local cracked2 = c2 and c2.Visible or false

                local tier = 2
                local estHits = 3.5
                if rock.Image == ROCK_IMG_TIER1 then
                    tier = 1
                    estHits = cracked1 and 1.0 or 2.0
                elseif rock.Image == ROCK_IMG_TIER2 then
                    tier = 2
                    estHits = cracked2 and 3.0 or (cracked1 and 3.2 or 4.0)
                elseif rock.Image == ROCK_IMG_TIER3 then
                    tier = 3
                    estHits = cracked2 and 4.2 or (cracked1 and 4.6 or 5.0)
                end
                return true, tier, estHits, cell
            end

            local lastDigTick = 0
            local function clickCell(idx, toolName)
                local covered, _, _, cell = getCellState(idx)
                if not covered or not cell then return false end
                local elapsed = os.clock() - lastDigTick
                if elapsed < 0.085 then
                    task.wait(0.085 - elapsed)
                end
                local prevOffset = barGrad and barGrad.Offset.X or 0
                local toolReady = (typeof(firesignal) == "function") and pickTool(toolName) or false

                lastDigTick = os.clock()
                if toolReady and typeof(firesignal) == "function" then
                    pcall(function() firesignal(cell.Activated) end)
                elseif rfDig then
                    pcall(function() rfDig:InvokeServer(toolName, idx) end)
                    return true
                else
                    pcall(function() cell:Activate() end)
                end

                local t0 = os.clock()
                while os.clock() - t0 < 0.45 do
                    if not mg.Enabled then break end
                    if barGrad and barGrad.Offset.X < (prevOffset - 0.001) then
                        break
                    end
                    task.wait(0.015)
                end
                return true
            end

            local hitCounts = {}
            local hitsTaken = 0
            local maxMoves = 45

            while mg.Enabled and hitsTaken < maxMoves and (seaMineState.AutoDefuse or seaMineState.AutoMine) do
                local dur = getDurability()
                if dur <= 0 then break end

                local targetIdx = nil
                local chosenTool = (dur >= 3) and "Hammer" or "Pickaxe"

                if hiddenTreasures then
                    local treasureCoveredMap = {}
                    local treasureCellEst = {}
                    local bestPickCell = nil
                    local bestPickScore = -999

                    for _, tFrame in ipairs(hiddenTreasures:GetChildren()) do
                        if tFrame:IsA("Frame") and not tFrame:FindFirstChildOfClass("UIScale") then
                            local minCol = math.clamp(math.floor(tFrame.Position.X.Scale * 10 + 0.5), 0, 9)
                            local minRow = math.clamp(math.floor(tFrame.Position.Y.Scale * 10 + 0.5), 0, 9)
                            local boxW = math.max(1, math.floor(tFrame.Size.X.Scale * 10 + 0.5))
                            local boxH = math.max(1, math.floor(tFrame.Size.Y.Scale * 10 + 0.5))
                            local maxCol = math.clamp(minCol + boxW - 1, 0, 9)
                            local maxRow = math.clamp(minRow + boxH - 1, 0, 9)

                            for r = minRow, maxRow do
                                for c = minCol, maxCol do
                                    local idx = r * 10 + c + 1
                                    local covered, tier, estHits = getCellState(idx)
                                    if covered then
                                        treasureCoveredMap[idx] = true
                                        treasureCellEst[idx] = estHits

                                        local adjOpen = 0
                                        local dirs = { {-1,0}, {1,0}, {0,-1}, {0,1} }
                                        for _, d in ipairs(dirs) do
                                            local nr, nc = r + d[1], c + d[2]
                                            if nr >= minRow and nr <= maxRow and nc >= minCol and nc <= maxCol then
                                                local nCovered = getCellState(nr * 10 + nc + 1)
                                                if not nCovered then
                                                    adjOpen = adjOpen + 1
                                                end
                                            end
                                        end
                                        local score = (adjOpen * 12) + ((6 - estHits) * 4)
                                        if score > bestPickScore then
                                            bestPickScore = score
                                            bestPickCell = idx
                                        end
                                    end
                                end
                            end
                        end
                    end

                    local bestHammerCell = nil
                    local bestHammerValue = 0
                    if dur >= 3 then
                        for r = 0, 9 do
                            for c = 0, 9 do
                                local idx = r * 10 + c + 1
                                local covCenter = getCellState(idx)
                                if covCenter and isInsideCircle(r, c) then
                                    local tCellsHit = 0
                                    local layersSaved = 0
                                    for dr = -1, 1 do
                                        for dc = -1, 1 do
                                            local nr, nc = r + dr, c + dc
                                            if nr >= 0 and nr <= 9 and nc >= 0 and nc <= 9 then
                                                local nIdx = nr * 10 + nc + 1
                                                if treasureCoveredMap[nIdx] then
                                                    tCellsHit = tCellsHit + 1
                                                    layersSaved = layersSaved + math.min(treasureCellEst[nIdx] or 1, 2)
                                                end
                                            end
                                        end
                                    end
                                    if tCellsHit >= 3 or (tCellsHit >= 2 and layersSaved >= 3.5) then
                                        local value = (tCellsHit * 10) + layersSaved
                                        if value > bestHammerValue then
                                            bestHammerValue = value
                                            bestHammerCell = idx
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if bestHammerCell then
                        targetIdx = bestHammerCell
                        chosenTool = "Hammer"
                    elseif bestPickCell then
                        targetIdx = bestPickCell
                        chosenTool = "Pickaxe"
                    end
                end

                if not targetIdx then
                    local bestScore = -999
                    local bestCell = nil
                    local useHammer = (dur >= 3)

                    for r = 0, 9 do
                        for c = 0, 9 do
                            local idx = r * 10 + c + 1
                            local covered, tier, estHits = getCellState(idx)
                            if covered and isInsideCircle(r, c) then
                                if useHammer then
                                    local cluster = 0
                                    local thinBonus = 0
                                    local covCount = 0
                                    for dr = -1, 1 do
                                        for dc = -1, 1 do
                                            local nr, nc = r + dr, c + dc
                                            if nr >= 0 and nr <= 9 and nc >= 0 and nc <= 9 and isInsideCircle(nr, nc) then
                                                local nCov, nTier, nEst = getCellState(nr * 10 + nc + 1)
                                                if nCov then
                                                    covCount = covCount + 1
                                                    if nTier == 1 then
                                                        thinBonus = thinBonus + 3.2
                                                    elseif nTier == 2 then
                                                        thinBonus = thinBonus + 1.8
                                                    else
                                                        thinBonus = thinBonus + 0.7
                                                    end
                                                    cluster = cluster + (6 - nEst) * 0.45 + 1.0
                                                end
                                            end
                                        end
                                    end
                                    if covCount >= 2 then
                                        local repeatPenalty = (hitCounts[idx] or 0) * 6.0
                                        local centerDist = math.abs(r - 4.5) + math.abs(c - 4.5)
                                        local score = cluster + thinBonus - repeatPenalty - (centerDist * 0.12)
                                        if score > bestScore then
                                            bestScore = score
                                            bestCell = idx
                                        end
                                    end
                                else
                                    local score = ((6 - estHits) * 5) - ((hitCounts[idx] or 0) * 4) - (math.abs(r - 4.5) + math.abs(c - 4.5)) * 0.1
                                    if score > bestScore then
                                        bestScore = score
                                        bestCell = idx
                                    end
                                end
                            end
                        end
                    end

                    targetIdx = bestCell
                    chosenTool = useHammer and "Hammer" or "Pickaxe"
                end

                if not targetIdx then break end
                hitCounts[targetIdx] = (hitCounts[targetIdx] or 0) + 1
                clickCell(targetIdx, chosenTool)
                hitsTaken = hitsTaken + 1
            end

            return true
        end

        local function startAutoDefuseWatcher()
            if seaMineState.DefuseThread then
                pcall(function() task.cancel(seaMineState.DefuseThread) end)
                seaMineState.DefuseThread = nil
            end
            if not seaMineState.AutoDefuse then return end

            seaMineState.DefuseThread = task.spawn(function()
                while seaMineState.AutoDefuse do
                    if not seaMineState.AutoMine then
                        local playerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
                        local mg = playerGui and playerGui:FindFirstChild("MiningGame")
                        if mg and mg.Enabled then
                            local mf = mg:FindFirstChild("MainFrame")
                            if mf then mf.Visible = false end
                            updateSeaMineStatusUI("Auto Defusing...")
                            solveMiningGameBoard()
                            updateSeaMineStatusUI("Idle")
                            task.wait(0.25)
                        end
                    end
                    task.wait(0.08)
                end
                seaMineState.DefuseThread = nil
            end)
        end

        local function startSafeMineESPLoop()
            if seaMineState.ESPThread then
                pcall(function() task.cancel(seaMineState.ESPThread) end)
                seaMineState.ESPThread = nil
            end
            if not seaMineState.SafeESP then
                clearSafeMineESP()
                return
            end

            seaMineState.ESPThread = task.spawn(function()
                while seaMineState.SafeESP do
                    syncSafeMineESP()
                    updateSeaMineStatusUI()
                    task.wait(1)
                end
                clearSafeMineESP()
                seaMineState.ESPThread = nil
            end)
        end

        local function startAutoSeaMineLoop()
            if seaMineState.MineThread then
                pcall(function() task.cancel(seaMineState.MineThread) end)
                seaMineState.MineThread = nil
            end
            if not seaMineState.AutoMine then return end

            local DEPTHS_CENTER = Vector3.new(1202.56, 740.65, -5941.76)
            local function captureFishingSpotIfOutside()
                if seaMineState.ReturnCF then return end
                local hrpNow = getHRP()
                if hrpNow and (hrpNow.Position - DEPTHS_CENTER).Magnitude > 350 and (hrpNow.Position - Vector3.new(661.5201, 1900.8239, -5565.2881)).Magnitude > 60 then
                    seaMineState.ReturnCF = hrpNow.CFrame
                end
            end

            local function returnToFishingSpot(waitSec)
                if not seaMineState.ReturnCF then
                    updateSeaMineStatusUI("All Safe Mines Done")
                    return
                end
                local hrpNow = getHRP()
                if hrpNow and (hrpNow.Position - DEPTHS_CENTER).Magnitude <= 350 then
                    if waitSec and waitSec > 0 then
                        for rem = waitSec, 1, -1 do
                            if not seaMineState.AutoMine then return end
                            updateSeaMineStatusUI("Finished! Returning in " .. tostring(rem) .. "s")
                            task.wait(1)
                        end
                    end
                    if not seaMineState.AutoMine then return end
                    local hrpAfter = getHRP()
                    if hrpAfter and (hrpAfter.Position - DEPTHS_CENTER).Magnitude <= 350 then
                        pcall(function()
                            if LocalPlayer and type(LocalPlayer.RequestStreamAroundAsync) == "function" then
                                LocalPlayer:RequestStreamAroundAsync(seaMineState.ReturnCF.Position, 25)
                            end
                        end)
                        TeleportTo(seaMineState.ReturnCF)
                        task.wait(0.25)
                        local hrpVerify = getHRP()
                        if hrpVerify and (hrpVerify.Position - seaMineState.ReturnCF.Position).Magnitude > 20 then
                            TeleportTo(seaMineState.ReturnCF)
                            task.wait(0.15)
                        end
                        NotifyInfo("Sea Mine", "Finished mining! Returned to fishing spot.")
                    end
                end
            end

            captureFishingSpotIfOutside()

            seaMineState.MineThread = task.spawn(function()
                ensureHighwindMinesHook()
                while seaMineState.AutoMine do
                    local safeList, anyKnown, data, knownTotal, doneCount = getRemainingSafeMineIndices()
                    local charges = data and tonumber(data.RadarCharges) or 0
                    local lockedUntil = data and tonumber(data.LockedUntil) or 0
                    local lockLeft = math.max(0, math.ceil(lockedUntil - workspace:GetServerTimeNow()))

                    if lockLeft > 0 then
                        seaMineState.KnownSeed = 0
                        table.clear(seaMineState.KnownSafe)
                        table.clear(seaMineState.LocalUsed)
                        returnToFishingSpot(5)
                        updateSeaMineStatusUI("Waiting Cave-In (" .. tostring(lockLeft) .. "s)")
                        task.wait(1)
                        continue
                    end

                    local needSweep = (not anyKnown) or (#safeList == 0 and (doneCount or 0) < 10 and (knownTotal or 0) < 10)
                    if #safeList == 0 and not needSweep then
                        returnToFishingSpot(5)
                        updateSeaMineStatusUI("All Safe Mines Done")
                        task.wait(3)
                        continue
                    end

                    if needSweep and charges <= 0 then
                        if seaMineState.AutoCharge then
                            local okCharge = chargeRadarRoutine(false)
                            if not okCharge then
                                returnToFishingSpot()
                                updateSeaMineStatusUI("Need Essence to Charge Radar")
                                task.wait(5)
                                continue
                            end
                        else
                            returnToFishingSpot()
                            updateSeaMineStatusUI("0 Radar Charges (Need Recharge)")
                            task.wait(3)
                            continue
                        end
                    end

                    local minesFolder = workspace:FindFirstChild("HighwindMinesLocal")
                    local hrpCheck = getHRP()
                    local outsideDepths = not hrpCheck or (hrpCheck.Position - DEPTHS_CENTER).Magnitude > 350
                    if outsideDepths then
                        captureFishingSpotIfOutside()
                        updateSeaMineStatusUI("Going to Cloudstone Depths...")
                        pcall(function()
                            if LocalPlayer and type(LocalPlayer.RequestStreamAroundAsync) == "function" then
                                LocalPlayer:RequestStreamAroundAsync(Vector3.new(1195.67, 662.4, -5995.68), 25)
                            end
                        end)
                        TeleportTo(CFrame.new(1195.67, 662.4, -5995.68))
                        task.wait(0.8)
                        minesFolder = workspace:FindFirstChild("HighwindMinesLocal")
                    end

                    safeList, anyKnown, data, knownTotal, doneCount = getRemainingSafeMineIndices()
                    charges = data and tonumber(data.RadarCharges) or 0
                    updateSeaMineStatusUI()

                    needSweep = (not anyKnown) or (#safeList == 0 and (doneCount or 0) < 10 and (knownTotal or 0) < 10)
                    if needSweep then
                        if charges <= 0 then
                            if seaMineState.AutoCharge then
                                local okCharge = chargeRadarRoutine(false)
                                if not okCharge then
                                    returnToFishingSpot()
                                    updateSeaMineStatusUI("Need Essence to Charge Radar")
                                    task.wait(5)
                                    continue
                                end
                            else
                                returnToFishingSpot()
                                updateSeaMineStatusUI("0 Radar Charges (Need Recharge)")
                                task.wait(3)
                                continue
                            end
                        end
                        updateSeaMineStatusUI("Sweeping Radar...")
                        local sweptOk, sweepErr = triggerRadarSweep()
                        if not sweptOk then
                            local errLow = type(sweepErr) == "string" and sweepErr:lower() or ""
                            if errLow:find("charge") then
                                if seaMineState.AutoCharge then
                                    chargeRadarRoutine(false)
                                else
                                    returnToFishingSpot()
                                    updateSeaMineStatusUI("0 Radar Charges (Need Recharge)")
                                    task.wait(3)
                                end
                            elseif errLow:find("nosafemines") then
                                returnToFishingSpot(5)
                                updateSeaMineStatusUI("All Safe Mines Done")
                                task.wait(3)
                            elseif errLow:find("lock") or errLow:find("cave") then
                                returnToFishingSpot()
                                updateSeaMineStatusUI("Cave Locked (Waiting...)")
                                task.wait(1.5)
                            else
                                updateSeaMineStatusUI(type(sweepErr) == "string" and sweepErr or "Retrying Radar Sweep...")
                                task.wait(1.5)
                            end
                            continue
                        end
                        task.wait(0.35)
                        safeList, anyKnown, data, knownTotal, doneCount = getRemainingSafeMineIndices()
                        updateSeaMineStatusUI()
                    end

                    if #safeList == 0 then
                        returnToFishingSpot(5)
                        updateSeaMineStatusUI("All Safe Mines Done")
                        task.wait(3)
                        continue
                    end

                    local hrp = getHRP()
                    local nearestIdx, nearestModel, nearestDist = nil, nil, math.huge
                    for attempt = 1, 12 do
                        minesFolder = workspace:FindFirstChild("HighwindMinesLocal")
                        if minesFolder then
                            for _, idx in ipairs(safeList) do
                                local m = minesFolder:FindFirstChild("Mine" .. tostring(idx))
                                if m then
                                    local pos = m:IsA("PVInstance") and m:GetPivot().Position or m.Position
                                    local d = hrp and (pos - hrp.Position).Magnitude or 0
                                    if d < nearestDist then
                                        nearestDist = d
                                        nearestIdx = idx
                                        nearestModel = m
                                    end
                                end
                            end
                        end
                        if nearestModel or not seaMineState.AutoMine then break end
                        task.wait(0.2)
                    end

                    if not nearestModel then
                        if minesFolder then
                            for _, idx in ipairs(safeList) do
                                seaMineState.LocalUsed[idx] = true
                            end
                            safeList, anyKnown, data, knownTotal, doneCount = getRemainingSafeMineIndices()
                        end
                        if #safeList == 0 and ((doneCount or 0) >= 10 or (knownTotal or 0) >= 10) then
                            returnToFishingSpot(5)
                            updateSeaMineStatusUI("All Safe Mines Done")
                            task.wait(3)
                        else
                            updateSeaMineStatusUI("Waiting Mines to Refresh...")
                            task.wait(1.0)
                        end
                        continue
                    end

                    updateSeaMineStatusUI("Opening Mine #" .. tostring(nearestIdx))
                    local targetCF = nearestModel:IsA("PVInstance") and nearestModel:GetPivot() or nearestModel.CFrame
                    TeleportTo(targetCF * CFrame.new(0, 3.5, 0))
                    task.wait(0.22)

                    local rfTrigger = GetServerRemote("RF/HighwindMinesTrigger") or (net and net:FindFirstChild("RF/HighwindMinesTrigger"))
                    if rfTrigger then
                        local okT, r1, r2 = pcall(function()
                            return rfTrigger:InvokeServer(nearestIdx)
                        end)
                        local trigRes = okT and ((type(r1) == "table" and r1) or (r1 == true and type(r2) == "table" and r2)) or nil
                        if trigRes and trigRes.Status == "Dig" and type(trigRes.Board) == "table" then
                            seaMineState.LocalUsed[nearestIdx] = true
                            pcall(function() nearestModel:Destroy() end)
                            updateSeaMineStatusUI("Defusing Mine #" .. tostring(nearestIdx))
                            solveBoardViaRemote(trigRes.Board)
                            task.wait(0.25)
                        elseif trigRes and trigRes.Status == "Exploded" then
                            seaMineState.KnownSeed = 0
                            table.clear(seaMineState.KnownSafe)
                            table.clear(seaMineState.LocalUsed)
                            pcall(function() nearestModel:Destroy() end)
                        elseif r1 == false and type(r2) == "string" then
                            local errLow = r2:lower()
                            if errLow:find("busy") then
                                updateSeaMineStatusUI("Clearing Busy State...")
                                local rfLeaveNow = GetServerRemote("RF/HighwindMinesLeaveDig") or (net and net:FindFirstChild("RF/HighwindMinesLeaveDig"))
                                if rfLeaveNow then pcall(function() rfLeaveNow:InvokeServer() end) end
                                task.wait(0.45)
                            elseif errLow:find("already") or errLow:find("used") or errLow:find("invalid") then
                                seaMineState.LocalUsed[nearestIdx] = true
                                task.wait(0.2)
                            else
                                updateSeaMineStatusUI(r2)
                                task.wait(0.4)
                            end
                        else
                            local mg = LocalPlayer.PlayerGui:FindFirstChild("MiningGame")
                            if mg and mg.Enabled then
                                local mf = mg:FindFirstChild("MainFrame")
                                if mf then mf.Visible = false end
                                updateSeaMineStatusUI("Defusing Mine #" .. tostring(nearestIdx))
                                solveMiningGameBoard()
                                for _ = 1, 150 do
                                    if not mg.Enabled or not seaMineState.AutoMine then break end
                                    task.wait(0.03)
                                end
                            end
                        end
                    else
                        local prompt = nearestModel:FindFirstChildWhichIsA("ProximityPrompt", true)
                        if prompt then
                            pcall(function()
                                prompt.RequiresLineOfSight = false
                                prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance or 10, 20)
                            end)
                            if typeof(fireproximityprompt) == "function" then
                                pcall(function() fireproximityprompt(prompt) end)
                            else
                                pcall(function() prompt:InputHoldBegin() end)
                                task.wait(0.06)
                                pcall(function() prompt:InputHoldEnd() end)
                            end
                        end

                        local mg = LocalPlayer.PlayerGui:FindFirstChild("MiningGame")
                        local opened = false
                        for _ = 1, 60 do
                            if mg and mg.Enabled then
                                local mf = mg:FindFirstChild("MainFrame")
                                if mf then mf.Visible = false end
                                opened = true
                                break
                            end
                            task.wait(0.03)
                        end

                        if opened then
                            updateSeaMineStatusUI("Defusing Mine #" .. tostring(nearestIdx))
                            solveMiningGameBoard()
                            for _ = 1, 150 do
                                if not mg.Enabled or not seaMineState.AutoMine then break end
                                task.wait(0.03)
                            end
                        else
                            seaMineState.KnownSafe[nearestIdx] = nil
                        end
                    end

                    syncSafeMineESP()
                    updateSeaMineStatusUI("Idle")
                    task.wait(0.1)
                end
                seaMineState.MineThread = nil
            end)
        end

        Section_MainTab_SeaMine:AddToggle("Toggle_AutoSeaMine", {
            Title = "Auto Sea Mine",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                seaMineState.AutoMine = state
                if state then
                    startAutoSeaMineLoop()
                    NotifySuccess("Sea Mine", "Auto Sea Mine ON!")
                else
                    if seaMineState.MineThread then
                        pcall(function() task.cancel(seaMineState.MineThread) end)
                        seaMineState.MineThread = nil
                    end
                    if not seaMineState.AutoDefuse then
                        local mg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("MiningGame")
                        local mf = mg and mg:FindFirstChild("MainFrame")
                        if mf then mf.Visible = true end
                    end
                    if seaMineState.ReturnCF then
                        local hrpNow = getHRP()
                        if hrpNow and (hrpNow.Position - Vector3.new(1202.56, 740.65, -5941.76)).Magnitude <= 350 then
                            TeleportTo(seaMineState.ReturnCF)
                        end
                        seaMineState.ReturnCF = nil
                    end
                    updateSeaMineStatusUI("Idle")
                    NotifyInfo("Sea Mine", "Auto Sea Mine OFF.")
                end
            end
        })

        Section_MainTab_SeaMine:AddToggle("Toggle_AutoDefuse", {
            Title = "Auto Defuse",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                seaMineState.AutoDefuse = state
                startAutoDefuseWatcher()
                if not state and not seaMineState.AutoMine then
                    local mg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("MiningGame")
                    local mf = mg and mg:FindFirstChild("MainFrame")
                    if mf then mf.Visible = true end
                end
                NotifyInfo("Sea Mine", state and "Auto Defuse ON!" or "Auto Defuse OFF.")
            end
        })

        Section_MainTab_SeaMine:AddToggle("Toggle_SafeMineESP", {
            Title = "Safe Mine ESP",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                seaMineState.SafeESP = state
                startSafeMineESPLoop()
                NotifyInfo("Sea Mine", state and "Safe Mine ESP ON!" or "Safe Mine ESP OFF.")
            end
        })

        Section_MainTab_SeaMine:AddButton({
            Title = "Sweep Radar",
            Callback = function()
                task.spawn(triggerRadarSweep)
            end
        })

        Section_MainTab_SeaMine:AddButton({
            Title = "TP Cloudstone Depths",
            Callback = function()
                TeleportTo(CFrame.new(1195.67, 662.4, -5995.68))
                NotifySuccess("Sea Mine", "Teleported to Cloudstone Depths!")
            end
        })

        local Section_MainTab_MineRadar = MainTab:AddSection("Mine Radar", "rbxassetid://10723376114")

        RadarEssenceParagraph = Section_MainTab_MineRadar:AddParagraph({
            Title = "Radar & Essence",
            Content = "Radar Charges  : 0/3\nSmall Essence  : 0x\nMedium Essence : 0x\nLarge Essence  : 0x\nStatus         : Idle"
        })

        Section_MainTab_MineRadar:AddToggle("Toggle_AutoChargeRadar", {
            Title = "Auto Charge Radar",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                seaMineState.AutoCharge = state
                NotifyInfo("Sea Mine", state and "Auto Charge Radar ON!" or "Auto Charge Radar OFF.")
                if state and not seaMineState.AutoMine then
                    task.spawn(function()
                        local d = getHighwindMinesData()
                        local c = d and tonumber(d.RadarCharges) or 0
                        if c < 3 then
                            chargeRadarRoutine(true)
                        end
                    end)
                end
            end
        })

        Section_MainTab_MineRadar:AddButton({
            Title = "Charge Radar",
            Callback = function()
                task.spawn(function()
                    chargeRadarRoutine(false)
                end)
            end
        })

        Section_MainTab_MineRadar:AddButton({
            Title = "Refresh Status",
            Callback = function()
                updateSeaMineStatusUI()
                NotifyInfo("Sea Mine", "Status & Essence counts refreshed!")
            end
        })

        Section_MainTab_MineRadar:AddButton({
            Title = "TP Radar Charger",
            Callback = function()
                task.spawn(function()
                    local _, targetCF = getEssenceTankCharger()
                    pcall(function()
                        if LocalPlayer and type(LocalPlayer.RequestStreamAroundAsync) == "function" then
                            LocalPlayer:RequestStreamAroundAsync(targetCF.Position, 25)
                        end
                    end)
                    TeleportTo(targetCF)
                    for _ = 1, 15 do
                        task.wait(0.1)
                        local c, nextCF = getEssenceTankCharger()
                        targetCF = nextCF
                        if c then break end
                    end
                    TeleportTo(targetCF)
                    NotifySuccess("Sea Mine", "Teleported to Essence Tank Charger!")
                end)
            end
        })

        task.defer(function()
            ensureHighwindMinesHook()
            updateSeaMineStatusUI()
            pcall(function()
                local replion = GetPlayerDataReplion()
                if replion and type(replion.OnChange) == "function" then
                    replion:OnChange("HighwindMines", function()
                        task.defer(function()
                            updateSeaMineStatusUI()
                            syncSafeMineESP()
                        end)
                    end)
                end
            end)
        end)
    end)
end

if MainTab then
    pcall(function()
        local Section_MainTab_AutoEssence = MainTab:AddSection("Auto Essence", "rbxassetid://10723376114")

        local ESSENCE_TIER_VALUES = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Secret", "Forgotten"}
        local autoEssenceState = {
            Active = false,
            SkipCutscene = false,
            RunningBatch = false,
            RunToken = 0,
            Thread = nil,
            SelectedTiers = {
                ["Common"] = true,
                ["Uncommon"] = true,
                ["Rare"] = true,
            },
            WashedCount = 0,
            StatusText = "Idle",
        }

        local AutoEssenceParagraph = Section_MainTab_AutoEssence:AddParagraph({
            Title = "Wash Status",
            Content = "Washable Fish  : 0 (0 total)\nEssence Bag    : 0 S | 0 M | 0 L\nWashed Session : 0x\nStatus         : Idle"
        })

        local function setLaundromatCutsceneSkipped(skip)
            pcall(function()
                local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
                local scCtrl = ctrlFolder and ctrlFolder:FindFirstChild("ScienceLaundromatController")
                local cinMod = scCtrl and scCtrl:FindFirstChild("Cinematic")
                if not cinMod then return end
                local cin = require(cinMod)
                if type(cin) ~= "table" then return end

                if skip then
                    if not cin._quantumOrigPlay and type(cin.Play) == "function" then
                        cin._quantumOrigPlay = cin.Play
                    end
                    if not cin._quantumOrigIsPlaying and type(cin.IsPlaying) == "function" then
                        cin._quantumOrigIsPlaying = cin.IsPlaying
                    end
                    cin.Play = function() end
                    cin.IsPlaying = function() return false end
                else
                    if cin._quantumOrigPlay then
                        cin.Play = cin._quantumOrigPlay
                    end
                    if cin._quantumOrigIsPlaying then
                        cin.IsPlaying = cin._quantumOrigIsPlaying
                    end
                end
            end)
        end

        local WASHER_CFRAMES = {
            Washer_2 = CFrame.new(667.3754, 1900.8239, -5561.5664, 0.815097, -0.000000, -0.579324, 0.000000, 1.000000, 0.000000, 0.579324, -0.000000, 0.815097),
            Washer_3 = CFrame.new(672.0869, 1900.8239, -5558.6221, 0.748785, -0.000000, -0.662813, 0.000000, 1.000000, -0.000000, 0.662813, -0.000000, 0.748785),
            Washer_4 = CFrame.new(678.0470, 1900.8239, -5555.6460, 0.723989, -0.000000, -0.689811, 0.000000, 1.000000, -0.000000, 0.689811, 0.000000, 0.723989),
        }

        local function getWasherModels()
            local islands = workspace:FindFirstChild("Islands")
            local hw = islands and islands:FindFirstChild("Highwind Isles")
            local bldg = hw and hw:FindFirstChild("ScienceLaundromat_Building")
            local interior = bldg and bldg:FindFirstChild("Interior")
            local washersFolder = interior and interior:FindFirstChild("Washers")
            if not washersFolder then return {} end

            local list = {}
            for _, wName in ipairs({"Washer_2", "Washer_3", "Washer_4"}) do
                local w = washersFolder:FindFirstChild(wName)
                if w then
                    table.insert(list, w)
                end
            end
            return list
        end

        local function ensureWashersLoaded()
            local list = getWasherModels()
            if #list == 0 and LOCATIONS["Highwind Isles"] then
                TeleportTo(LOCATIONS["Highwind Isles"])
                for _ = 1, 25 do
                    task.wait(0.1)
                    list = getWasherModels()
                    if #list > 0 then break end
                end
            end
            return list
        end

        local function getWashableFishQueue()
            local matching = {}
            local totalWashable = 0
            local essenceBag = { Small = 0, Medium = 0, Large = 0 }

            local tierLookupLower = {}
            for k, enabled in pairs(autoEssenceState.SelectedTiers) do
                if enabled then
                    tierLookupLower[string.lower(tostring(k))] = true
                end
            end

            pcall(function()
                local sharedFolder = ReplicatedStorage:FindFirstChild("Shared")
                local cfgMod = sharedFolder and sharedFolder:FindFirstChild("ScienceLaundromatConfig")
                local slCfg = cfgMod and require(cfgMod)
                local replion = GetPlayerDataReplion()
                if not replion then return end

                local inv = replion:GetExpect("Inventory")
                if type(inv) ~= "table" then return end

                local seenUUID = {}
                for _, bucket in pairs(inv) do
                    if type(bucket) == "table" then
                        for _, item in pairs(bucket) do
                            if type(item) == "table" and item.Id then
                                local idNum = tonumber(item.Id)
                                local qty = tonumber(item.Quantity) or 1
                                if idNum == 1422 then
                                    essenceBag.Small = essenceBag.Small + qty
                                elseif idNum == 1423 then
                                    essenceBag.Medium = essenceBag.Medium + qty
                                elseif idNum == 1424 then
                                    essenceBag.Large = essenceBag.Large + qty
                                end

                                if item.UUID and not seenUUID[item.UUID] and slCfg then
                                    seenUUID[item.UUID] = true
                                    local itemData = ItemUtility and ItemUtility:GetItemData(item.Id)
                                    if itemData and slCfg.IsFish and slCfg.IsFish(itemData) then
                                        local isFav = (item.Favorited == true or item.IsFavorite == true)
                                        if not isFav and slCfg.GetVariant and slCfg.CanWashOff then
                                            local variant = slCfg.GetVariant(item.Metadata)
                                            if variant and slCfg.CanWashOff(variant) then
                                                local reward = slCfg.GetReward and slCfg.GetReward(itemData, variant)
                                                if reward then
                                                    totalWashable = totalWashable + 1
                                                    local fishName, rarity = GetFishNameAndRarity(item)
                                                    local rLow = string.lower(tostring(rarity or ""))
                                                    if tierLookupLower[rLow] then
                                                        table.insert(matching, {
                                                            UUID = item.UUID,
                                                            Id = item.Id,
                                                            ItemType = (itemData.Data and itemData.Data.Type) or "Fish",
                                                            Name = fishName,
                                                            Rarity = rarity,
                                                            VariantName = (variant.Data and variant.Data.Name) or "Mutated",
                                                            RewardAmount = tonumber(reward.Amount) or 1,
                                                            RewardName = reward.EssenceName or "Mutation Essence",
                                                        })
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)

            return matching, totalWashable, essenceBag
        end

        local function isFishStillWashable(fishUUID)
            local stillWashable = false
            pcall(function()
                local sharedFolder = ReplicatedStorage:FindFirstChild("Shared")
                local cfgMod = sharedFolder and sharedFolder:FindFirstChild("ScienceLaundromatConfig")
                local slCfg = cfgMod and require(cfgMod)
                local replion = GetPlayerDataReplion()
                if not replion or not slCfg then return end
                local inv = replion:GetExpect("Inventory")
                if type(inv) ~= "table" then return end
                for _, bucket in pairs(inv) do
                    if type(bucket) == "table" then
                        for _, item in pairs(bucket) do
                            if type(item) == "table" and item.UUID == fishUUID then
                                local variant = slCfg.GetVariant and slCfg.GetVariant(item.Metadata)
                                if variant and slCfg.CanWashOff and slCfg.CanWashOff(variant) then
                                    stillWashable = true
                                end
                                return
                            end
                        end
                    end
                end
            end)
            return stillWashable
        end

        local function cleanWashedFishFromHotbar(removeAllFish, targetFreeCount)
            pcall(function()
                local replion = GetPlayerDataReplion()
                local RE_UnequipItem = GetServerRemote("RE/UnequipItem") or (net and net:FindFirstChild("RE/UnequipItem"))
                local sharedFolder = ReplicatedStorage:FindFirstChild("Shared")
                local cfgMod = sharedFolder and sharedFolder:FindFirstChild("ScienceLaundromatConfig")
                local slCfg = cfgMod and require(cfgMod)
                if not replion or not RE_UnequipItem then return end

                local okEq, equipped = pcall(function() return replion:Get("EquippedItems") end)
                local inv = replion:GetExpect("Inventory")
                if not okEq or type(equipped) ~= "table" or type(inv) ~= "table" then return end

                local snapshot = {}
                for idx, eqUUID in ipairs(equipped) do
                    snapshot[idx] = eqUUID
                end

                local invByUUID = {}
                for _, bucket in pairs(inv) do
                    if type(bucket) == "table" then
                        for _, item in pairs(bucket) do
                            if type(item) == "table" and item.UUID then
                                invByUUID[item.UUID] = item
                            end
                        end
                    end
                end

                local toUnequip = {}
                local keptCount = #snapshot
                for idx = #snapshot, 2, -1 do
                    local eqUUID = snapshot[idx]
                    local item = invByUUID[eqUUID]
                    if item then
                        local itemData = ItemUtility and ItemUtility:GetItemData(item.Id)
                        local isFish = itemData and ((slCfg and slCfg.IsFish and slCfg.IsFish(itemData)) or (itemData.Data and string.lower(tostring(itemData.Data.Type or "")) == "fish"))
                        if isFish then
                            local variant = slCfg and slCfg.GetVariant and slCfg.GetVariant(item.Metadata)
                            local canWash = variant and slCfg and slCfg.CanWashOff and slCfg.CanWashOff(variant)
                            if removeAllFish or not canWash then
                                table.insert(toUnequip, eqUUID)
                                keptCount = keptCount - 1
                            end
                        elseif removeAllFish and idx >= 2 then
                            local isRod = itemData and itemData.Data and tostring(itemData.Data.Type or "") == "Fishing Rods"
                            if not isRod then
                                table.insert(toUnequip, eqUUID)
                                keptCount = keptCount - 1
                            end
                        end
                    end
                end

                if type(targetFreeCount) == "number" and targetFreeCount > 0 then
                    for idx = #snapshot, 2, -1 do
                        if keptCount <= (5 - targetFreeCount) then break end
                        local eqUUID = snapshot[idx]
                        if not table.find(toUnequip, eqUUID) then
                            table.insert(toUnequip, eqUUID)
                            keptCount = keptCount - 1
                        end
                    end
                end

                for _, eqUUID in ipairs(toUnequip) do
                    pcall(function() RE_UnequipItem:FireServer(eqUUID) end)
                    task.wait(0.2)
                end
            end)
        end

        local function equipAndHoldMutatedFish(fishUUID, fishItemType)
            local replion = GetPlayerDataReplion()
            local RE_EquipItem = Events.equipItemRemote or GetServerRemote("RE/EquipItem") or (net and net:FindFirstChild("RE/EquipItem"))
            local RE_EquipTool = Events.equipToolRemote or Events.equip or GetServerRemote("RE/EquipToolFromHotbar") or (net and net:FindFirstChild("RE/EquipToolFromHotbar"))
            if not replion or not fishUUID then return false end

            local function isHoldingTarget()
                local okEq, eqId = pcall(function() return replion:Get("EquippedId") end)
                local okTp, eqType = pcall(function() return replion:Get("EquippedType") end)
                return okEq and eqId == fishUUID and okTp and eqType == "Fish"
            end

            if isHoldingTarget() then
                return true
            end

            local function getHotbarSlot()
                local okList, eqItems = pcall(function() return replion:Get("EquippedItems") end)
                if okList and type(eqItems) == "table" then
                    for idx, u in ipairs(eqItems) do
                        if u == fishUUID then
                            return idx, #eqItems
                        end
                    end
                    return nil, #eqItems
                end
                return nil, 0
            end

            cleanWashedFishFromHotbar(false)

            local slotIdx, totalEquipped = getHotbarSlot()
            if not slotIdx and RE_EquipItem then
                if totalEquipped >= 5 then
                    cleanWashedFishFromHotbar(false, 1)
                    task.wait(0.2)
                end

                pcall(function() RE_EquipItem:FireServer(fishUUID, fishItemType or "Fish") end)
                for _ = 1, 16 do
                    task.wait(0.05)
                    slotIdx = getHotbarSlot()
                    if slotIdx then break end
                end

                if not slotIdx then
                    cleanWashedFishFromHotbar(true, 1)
                    task.wait(0.2)
                    pcall(function() RE_EquipItem:FireServer(fishUUID, fishItemType or "Fish") end)
                    for _ = 1, 16 do
                        task.wait(0.05)
                        slotIdx = getHotbarSlot()
                        if slotIdx then break end
                    end
                end
            end

            if not slotIdx then
                return false
            end

            if RE_EquipTool then
                pcall(function() RE_EquipTool:FireServer(slotIdx) end)
                for _ = 1, 14 do
                    task.wait(0.05)
                    if isHoldingTarget() then return true end
                end

                for slot = 2, 5 do
                    if slot ~= slotIdx then
                        pcall(function() RE_EquipTool:FireServer(slot) end)
                        for _ = 1, 7 do
                            task.wait(0.05)
                            if isHoldingTarget() then return true end
                        end
                    end
                end
            end

            return isHoldingTarget()
        end

        local function confirmWashFishDialog(maxPolls)
            local function isGuiVisible(obj)
                local cur = obj
                while cur do
                    if cur:IsA("GuiObject") then
                        if not cur.Visible then return false end
                    elseif cur:IsA("ScreenGui") then
                        if not cur.Enabled then return false end
                        break
                    elseif cur == LocalPlayer.PlayerGui then
                        break
                    end
                    cur = cur.Parent
                end
                return true
            end

            local function getCleanText(inst)
                local raw = ""
                pcall(function()
                    if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
                        raw = (inst.ContentText ~= "" and inst.ContentText or inst.Text) or ""
                    end
                end)
                return raw:gsub("<[^>]+>", ""):gsub("^%s+", ""):gsub("%s+$", ""):lower()
            end

            local function getButtonStrings(btn, scopeRoot)
                local texts = { btn.Name:lower() }
                local own = getCleanText(btn)
                if own ~= "" then table.insert(texts, own) end

                for _, sub in ipairs(btn:GetDescendants()) do
                    if sub:IsA("TextLabel") or sub:IsA("TextButton") then
                        local t = getCleanText(sub)
                        if t ~= "" then table.insert(texts, t) end
                    end
                end

                local parentObj = btn.Parent
                if parentObj and parentObj:IsA("GuiObject") and parentObj ~= scopeRoot then
                    table.insert(texts, parentObj.Name:lower())
                    for _, sib in ipairs(parentObj:GetChildren()) do
                        if sib ~= btn and (sib:IsA("TextLabel") or sib:IsA("TextButton")) then
                            local t = getCleanText(sib)
                            if t ~= "" then table.insert(texts, t) end
                        end
                    end
                end
                return texts
            end

            local function clickGuiButton(btn, promptScreen)
                local fakeInput = {
                    UserInputState = Enum.UserInputState.End,
                    UserInputType = Enum.UserInputType.MouseButton1,
                    KeyCode = Enum.KeyCode.Unknown,
                    Position = Vector3.zero,
                    Delta = Vector3.zero,
                }
                local getConns = getconnections or get_signal_cons
                if typeof(getConns) == "function" then
                    pcall(function()
                        for _, conn in ipairs(getConns(btn.Activated)) do
                            pcall(function()
                                if conn.Function then
                                    conn.Function(fakeInput, 1)
                                end
                            end)
                            pcall(function() conn:Fire(fakeInput, 1) end)
                        end
                    end)
                end
                if typeof(firesignal) == "function" then
                    pcall(function() firesignal(btn.Activated, fakeInput, 1) end)
                    pcall(function() firesignal(btn.MouseButton1Down) end)
                    pcall(function() firesignal(btn.MouseButton1Up) end)
                    pcall(function() firesignal(btn.MouseButton1Click) end)
                end
                pcall(function() btn:Activate() end)

                task.wait(0.28)
                if promptScreen and not promptScreen.Enabled then
                    return true
                end

                pcall(function()
                    local GuiService = cloneref(game:GetService("GuiService"))
                    local inset = GuiService:GetGuiInset()
                    local cx = btn.AbsolutePosition.X + btn.AbsoluteSize.X * 0.5
                    local cy = btn.AbsolutePosition.Y + btn.AbsoluteSize.Y * 0.5 + inset.Y
                    local okVu, vu = pcall(function() return cloneref(game:GetService("VirtualUser")) end)
                    if okVu and vu then
                        vu:ClickButton1(Vector2.new(cx, cy))
                    end
                    if typeof(mousemoveabs) == "function" and typeof(mouse1click) == "function" then
                        mousemoveabs(cx, cy)
                        task.wait(0.03)
                        mouse1click()
                    end
                end)
                task.wait(0.25)
                return not promptScreen or not promptScreen.Enabled
            end

            local polls = maxPolls or 18
            for _ = 1, polls do
                local promptGui = LocalPlayer.PlayerGui:FindFirstChild("Prompt")
                if promptGui and promptGui:IsA("ScreenGui") and promptGui.Enabled then
                    local blackout = promptGui:FindFirstChild("Blackout")
                    local lbl = blackout and blackout:FindFirstChild("Label")
                    local options = blackout and blackout:FindFirstChild("Options")
                    local yesBtn = options and options:FindFirstChild("Yes")
                    if lbl and yesBtn and yesBtn:IsA("GuiButton") and isGuiVisible(yesBtn) then
                        local clean = getCleanText(lbl)
                        if clean:find("wash", 1, true) or clean:find("mutation", 1, true) or clean:find("essence", 1, true) then
                            if clickGuiButton(yesBtn, promptGui) then
                                return true
                            end
                        end
                    end
                end

                local foundPromptLbl = nil
                local scopeRoot = nil
                for _, desc in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
                    if desc:IsA("TextLabel") and isGuiVisible(desc) then
                        local clean = getCleanText(desc)
                        if clean:find("wash the", 1, true)
                            or clean:find("mutation off", 1, true)
                            or clean:find("mutation essence", 1, true)
                            or (clean:find("wash", 1, true) and clean:find("mutation", 1, true)) then
                            foundPromptLbl = desc
                            break
                        end
                    end
                end

                if foundPromptLbl then
                    local sg = foundPromptLbl:FindFirstAncestorOfClass("ScreenGui")
                    local cur = foundPromptLbl.Parent
                    while cur and not cur:IsA("ScreenGui") do
                        if cur:IsA("GuiObject") then
                            local btnCount = 0
                            for _, d in ipairs(cur:GetDescendants()) do
                                if d:IsA("GuiButton") and isGuiVisible(d) then
                                    btnCount = btnCount + 1
                                end
                            end
                            if btnCount >= 2 then
                                scopeRoot = cur
                                break
                            end
                        end
                        cur = cur.Parent
                    end
                    if not scopeRoot then
                        scopeRoot = sg or LocalPlayer.PlayerGui
                    end

                    for _, obj in ipairs(scopeRoot:GetDescendants()) do
                        if obj:IsA("GuiButton") and isGuiVisible(obj) then
                            local texts = getButtonStrings(obj, scopeRoot)
                            local isYes = false
                            for _, t in ipairs(texts) do
                                if t == "yes" or t == "confirm" or t == "ok" or t:find("yes", 1, true) or t:find("confirm", 1, true) then
                                    isYes = true
                                    break
                                end
                            end
                            if isYes then
                                if clickGuiButton(obj, sg) then
                                    return true
                                end
                            end
                        end
                    end
                end
                task.wait(0.08)
            end
            return false
        end

        local function updateAutoEssenceUI(overrideStatus)
            if overrideStatus then
                autoEssenceState.StatusText = overrideStatus
            end

            local matching, totalWashable, essenceBag = getWashableFishQueue()
            local content = string.format(
                "Washable Fish  : <font color='%s'>%d match</font> (%d total)\nEssence Bag    : <font color='#87CEEB'>%d S</font> | <font color='#87CEEB'>%d M</font> | <font color='#87CEEB'>%d L</font>\nWashed Session : <font color='#39FF14'>%dx</font>\nStatus         : %s",
                #matching > 0 and "#39FF14" or "#FFD700",
                #matching,
                totalWashable,
                essenceBag.Small,
                essenceBag.Medium,
                essenceBag.Large,
                autoEssenceState.WashedCount,
                autoEssenceState.StatusText or "Idle"
            )
            SafeUpdateParagraph(AutoEssenceParagraph, content)
            return matching, totalWashable, essenceBag
        end

        local function runWashBatchOnce(fromAutoLoop, expectedToken)
            if autoEssenceState.RunningBatch then
                return false
            end
            local batchToken = expectedToken or autoEssenceState.RunToken
            autoEssenceState.RunningBatch = true

            local okRun, errRun = pcall(function()
                setLaundromatCutsceneSkipped(true)

                local rfWash = GetServerRemote("RF/ScienceLaundromatWash") or (net and net:FindFirstChild("RF/ScienceLaundromatWash"))

                local matching = getWashableFishQueue()
                if #matching == 0 then
                    cleanWashedFishFromHotbar(false)
                    updateAutoEssenceUI(fromAutoLoop and "Waiting Mutated Fish..." or "Idle")
                    if not fromAutoLoop then
                        NotifyInfo("Auto Essence", "No matching mutated fish in bag!")
                    end
                    return false
                end

                local washers = ensureWashersLoaded()
                if #washers == 0 then
                    NotifyWarning("Auto Essence", "Washer_2..4 not found!")
                    return false
                end

                local washerIdx = 1
                for i, fish in ipairs(matching) do
                    if (fromAutoLoop and not autoEssenceState.Active) or autoEssenceState.RunToken ~= batchToken then break end

                    washers = ensureWashersLoaded()
                    if #washers == 0 then break end
                    local targetWasher = washers[((washerIdx - 1) % #washers) + 1]
                    washerIdx = washerIdx + 1

                    updateAutoEssenceUI(string.format("Holding %s (%d/%d)...", fish.Name, i, #matching))
                    if not equipAndHoldMutatedFish(fish.UUID, fish.ItemType) then
                        NotifyWarning("Auto Essence", "Failed to hold " .. fish.Name .. " on hotbar!")
                        continue
                    end

                    local wCF = WASHER_CFRAMES[targetWasher.Name] or (targetWasher:IsA("PVInstance") and targetWasher:GetPivot() or targetWasher.CFrame)
                    if wCF then
                        TeleportTo(WASHER_CFRAMES[targetWasher.Name] and wCF or (wCF * CFrame.new(0, 1, -3.5)))
                        task.wait(0.4)
                    end

                    updateAutoEssenceUI(string.format("Washing %d/%d @ %s...", i, #matching, targetWasher.Name))

                    local washed = false
                    if rfWash then
                        local okW, r1, r2 = pcall(function()
                            return rfWash:InvokeServer(fish.UUID)
                        end)
                        local washRes = okW and ((type(r1) == "table" and r1) or (r1 == true and type(r2) == "table" and r2)) or nil
                        if washRes and washRes.Success then
                            washed = true
                        else
                            for _ = 1, 12 do
                                task.wait(0.1)
                                if not isFishStillWashable(fish.UUID) then
                                    washed = true
                                    break
                                end
                            end
                        end
                    end

                    if not washed and not rfWash then
                        local prompt = targetWasher:FindFirstChild("ScienceLaundromatPrompt", true)
                            or targetWasher:FindFirstChildWhichIsA("ProximityPrompt", true)

                        if prompt then
                            pcall(function()
                                prompt.RequiresLineOfSight = false
                                prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance or 12, 20)
                            end)
                            local holdDur = (prompt.HoldDuration and prompt.HoldDuration > 0) and prompt.HoldDuration or 0.35

                            local confirmed = false
                            pcall(function() prompt:InputHoldBegin() end)
                            task.wait(holdDur + 0.15)
                            pcall(function() prompt:InputHoldEnd() end)
                            confirmed = confirmWashFishDialog(12)

                            if not confirmed and typeof(fireproximityprompt) == "function" then
                                pcall(function() fireproximityprompt(prompt) end)
                                confirmed = confirmWashFishDialog(15)
                            end

                            if not confirmed and typeof(keypress) == "function" and typeof(keyrelease) == "function" then
                                pcall(function()
                                    keypress(0x45)
                                    task.wait(holdDur + 0.15)
                                    keyrelease(0x45)
                                end)
                                confirmed = confirmWashFishDialog(15)
                            end

                            if confirmed then
                                for _ = 1, 24 do
                                    task.wait(0.15)
                                    if not isFishStillWashable(fish.UUID) then
                                        washed = true
                                        break
                                    end
                                end
                            end
                        end
                    end

                    if washed then
                        autoEssenceState.WashedCount = autoEssenceState.WashedCount + 1
                        cleanWashedFishFromHotbar(false)
                        task.wait(0.2)
                    else
                        task.wait(0.4)
                    end

                    updateAutoEssenceUI()
                    task.wait(0.25)
                end

                cleanWashedFishFromHotbar(false)
                updateAutoEssenceUI(fromAutoLoop and "Monitoring..." or "Idle")
                if not fromAutoLoop then
                    NotifySuccess("Auto Essence", "Batch wash finished!")
                end
            end)

            if autoEssenceState.RunToken == batchToken then
                autoEssenceState.RunningBatch = false
            end
            if not autoEssenceState.SkipCutscene and not autoEssenceState.Active then
                setLaundromatCutsceneSkipped(false)
            end
            if not okRun then
                NotifyError("Auto Essence", tostring(errRun))
                return false
            end
            return true
        end

        Section_MainTab_AutoEssence:AddDropdown("Dropdown_AutoEssenceTiers", {
            Title = "Select Fish Tiers",
            Values = ESSENCE_TIER_VALUES,
            Default = {"Common", "Uncommon", "Rare"},
            Multi = true,
            Callback = function(val)
                autoEssenceState.SelectedTiers = {}
                if typeof(val) == "table" then
                    for k, v in pairs(val) do
                        if v == true then
                            autoEssenceState.SelectedTiers[k] = true
                        elseif typeof(v) == "string" then
                            autoEssenceState.SelectedTiers[v] = true
                        end
                    end
                elseif typeof(val) == "string" then
                    autoEssenceState.SelectedTiers[val] = true
                end
                updateAutoEssenceUI()
            end
        })

        Section_MainTab_AutoEssence:AddToggle("Toggle_AutoEssence", {
            Title = "Auto Essence",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                autoEssenceState.Active = state
                autoEssenceState.RunToken = (autoEssenceState.RunToken or 0) + 1
                local myToken = autoEssenceState.RunToken

                if autoEssenceState.Thread then
                    pcall(function() task.cancel(autoEssenceState.Thread) end)
                    autoEssenceState.Thread = nil
                end
                autoEssenceState.RunningBatch = false

                if state then
                    setLaundromatCutsceneSkipped(true)
                    autoEssenceState.Thread = task.spawn(function()
                        while autoEssenceState.Active and autoEssenceState.RunToken == myToken do
                            runWashBatchOnce(true, myToken)
                            if not autoEssenceState.Active or autoEssenceState.RunToken ~= myToken then break end
                            task.wait(1.2)
                        end
                        if autoEssenceState.RunToken == myToken then
                            autoEssenceState.Thread = nil
                        end
                    end)
                    NotifySuccess("Auto Essence", "Auto Essence ON! (Cutscene skipped)")
                else
                    if typeof(keyrelease) == "function" then
                        pcall(function() keyrelease(0x45) end)
                    end
                    if not autoEssenceState.SkipCutscene then
                        setLaundromatCutsceneSkipped(false)
                    end
                    updateAutoEssenceUI("Idle")
                    NotifyInfo("Auto Essence", "Auto Essence OFF.")
                end
            end
        })

        Section_MainTab_AutoEssence:AddToggle("Toggle_SkipWashCutscene", {
            Title = "Skip Wash Cutscene",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                autoEssenceState.SkipCutscene = state
                setLaundromatCutsceneSkipped(state or autoEssenceState.Active)
                NotifyInfo("Auto Essence", state and "Wash Cutscene Disabled!" or "Wash Cutscene Restored.")
            end
        })

        Section_MainTab_AutoEssence:AddButton({
            Title = "Wash Once",
            Callback = function()
                task.spawn(function()
                    runWashBatchOnce(false)
                end)
            end
        })

        Section_MainTab_AutoEssence:AddButton({
            Title = "TP Washers",
            Callback = function()
                task.spawn(function()
                    local targetCF = WASHER_CFRAMES.Washer_2
                    if targetCF then
                        TeleportTo(targetCF)
                        NotifySuccess("Auto Essence", "Teleported to Washer_2!")
                        return
                    end
                    local washers = ensureWashersLoaded()
                    if #washers > 0 then
                        local w = washers[1]
                        local wCF = w:IsA("PVInstance") and w:GetPivot() or w.CFrame
                        if wCF then
                            TeleportTo(wCF * CFrame.new(0, 1, -3.5))
                            NotifySuccess("Auto Essence", "Teleported to " .. w.Name .. "!")
                            return
                        end
                    end
                    NotifyWarning("Auto Essence", "Washer_2..4 not found!")
                end)
            end
        })

        Section_MainTab_AutoEssence:AddButton({
            Title = "Refresh",
            Callback = function()
                updateAutoEssenceUI()
                NotifyInfo("Auto Essence", "Washable fish & essence counts refreshed!")
            end
        })

        task.defer(updateAutoEssenceUI)
    end)
end

if MainTab then
    pcall(function()
        local Section_MainTab_RuinDoor = MainTab:AddSection("Ruin Door", "rbxassetid://10723376114")

        local AUTO_UNLOCK_RUIN_STATE = false
        local AUTO_UNLOCK_RUIN_THREAD = nil
        local AUTO_UNLOCK_RUIN_ATTEMPT_THREAD = nil
        local RUIN_ITEM_NAMES = {"Freshwater Piranha", "Goliath Tiger", "Sacred Guardian Squid", "Crocodile"}
        local SACRED_TEMPLE_POS = Vector3.new(1461.815, -22.125, -670.234)
        local SACRED_TEMPLE_LOOK = Vector3.new(-0.990, -0.000, 0.143)
        local RUIN_DOOR_POS = Vector3.new(6031.981, -585.924, 4713.157)
        local RUIN_DOOR_LOOK = Vector3.new(0.316, -0.000, -0.949)

        local RuinDoorMonitorParagraph = Section_MainTab_RuinDoor:AddParagraph({
            Title = "Ruin Door Status",
            Content = "Status Door: Memeriksa...\nItem Yang Dibutuhkan:\n- Memuat data inventory..."
        })

        local function GetRuinDoorCurrentStatus()
            local ruinInteractions = workspace:FindFirstChild("RUIN INTERACTIONS")
            local ruinDoor = ruinInteractions and ruinInteractions:FindFirstChild("Door")
            local status = "LOCKED"

            if ruinDoor and ruinDoor:FindFirstChild("RuinDoor") then
                local LDoor = ruinDoor.RuinDoor:FindFirstChild("LDoor")
                if LDoor then
                    local currentX = nil
                    if LDoor:IsA("BasePart") then
                        currentX = LDoor.Position.X
                    elseif LDoor:IsA("Model") then
                        local ok, pivot = pcall(function() return LDoor:GetPivot() end)
                        if ok and pivot then
                            currentX = pivot.Position.X
                        end
                    end

                    if currentX ~= nil and currentX > 6075 then
                        status = "UNLOCKED"
                    end
                end
            end
            return status
        end

        local function IsRuinItemInInventory(itemName)
            local replion = GetPlayerDataReplion()
            if not replion then return false end
            local success, inventoryData = pcall(function()
                return (replion.GetExpect and replion:GetExpect("Inventory")) or (replion.Get and replion:Get("Inventory"))
            end)
            if not success or not inventoryData or not inventoryData.Items then return false end

            for _, item in ipairs(inventoryData.Items) do
                if item.Identifier == itemName then
                    return true
                end
                local name, _ = GetFishNameAndRarity(item)
                if name == itemName and (item.Count or 1) >= 1 then
                    return true
                end
            end
            return false
        end

        local function ScanRuinFishInventory()
            local results = {}
            local missingList = {}
            local ownedCount = 0

            for _, name in ipairs(RUIN_ITEM_NAMES) do
                local have = IsRuinItemInInventory(name)
                results[name] = have
                if have then
                    ownedCount = ownedCount + 1
                else
                    table.insert(missingList, name)
                end
            end

            return results, missingList, ownedCount
        end

        local function UpdateRuinDoorUI(customAction)
            local doorStatus = GetRuinDoorCurrentStatus()
            local itemResults, missingList, ownedCount = ScanRuinFishInventory()

            local lines = {}
            local doorColor = doorStatus:find("UNLOCKED") and "#39FF14" or "#FF5555"
            table.insert(lines, string.format("Door Status: <font color='%s'><b>%s</b></font>", doorColor, doorStatus))
            table.insert(lines, string.format("Progress Item: <font color='#00BFFF'><b>%d/%d Ikan Tersedia</b></font>", ownedCount, #RUIN_ITEM_NAMES))
            table.insert(lines, "<b>Status Item Ikan:</b>")

            for _, name in ipairs(RUIN_ITEM_NAMES) do
                if itemResults[name] then
                    table.insert(lines, string.format("  [<font color='#39FF14'>OK</font>] %s : <font color='#39FF14'>Ada di Tas</font>", name))
                else
                    table.insert(lines, string.format("  [<font color='#FF5555'>NO</font>] %s : <font color='#FF5555'>KURANG / BUTUH</font>", name))
                end
            end

            local actionText = customAction or (AUTO_UNLOCK_RUIN_STATE and (#missingList > 0 and ("Farming " .. missingList[1] .. "...") or "Semua item ada! Membuka pintu...") or "Idle / Nonaktif")
            table.insert(lines, string.format("Status Aksi: <font color='#FFD700'>%s</font>", actionText))

            SafeUpdateParagraph(RuinDoorMonitorParagraph, table.concat(lines, "\n"))
            return doorStatus, missingList
        end

        local function RunRuinDoorUnlockAttemptLoop()
            if AUTO_UNLOCK_RUIN_ATTEMPT_THREAD then
                pcall(function() task.cancel(AUTO_UNLOCK_RUIN_ATTEMPT_THREAD) end)
            end

            local RUIN_DOOR_REMOTE = GetServerRemote("RE/PlacePressureItem") or (net and net:FindFirstChild("RE/PlacePressureItem")) or GetServerRemoteReverse("RE/PlacePressureItem")
            if not RUIN_DOOR_REMOTE then
                NotifyError("Ruin Door", "Remote Ruin Door (RE/PlacePressureItem) tidak ditemukan.")
                return
            end

            AUTO_UNLOCK_RUIN_ATTEMPT_THREAD = task.spawn(function()
                local targetCF = CFrame.new(RUIN_DOOR_POS, RUIN_DOOR_POS + RUIN_DOOR_LOOK) * CFrame.new(0, 0.5, 0)
                TeleportTo(targetCF)
                task.wait(1.5)

                NotifySuccess("Ruin Door", "Mulai agresif kirim remote PlacePressureItem...")

                while AUTO_UNLOCK_RUIN_STATE and GetRuinDoorCurrentStatus() == "LOCKED" do
                    for _, name in ipairs(RUIN_ITEM_NAMES) do
                        task.wait(2.1)
                        pcall(function()
                            if RUIN_DOOR_REMOTE:IsA("RemoteFunction") then
                                RUIN_DOOR_REMOTE:InvokeServer(name)
                            else
                                RUIN_DOOR_REMOTE:FireServer(name)
                            end
                        end)
                    end
                    task.wait(5)
                end
            end)
        end

        local RuinAutoUnlockToggle = nil

        local function RunRuinAutoUnlockMainLoop()
            if AUTO_UNLOCK_RUIN_THREAD then pcall(function() task.cancel(AUTO_UNLOCK_RUIN_THREAD) end) end
            if AUTO_UNLOCK_RUIN_ATTEMPT_THREAD then pcall(function() task.cancel(AUTO_UNLOCK_RUIN_ATTEMPT_THREAD) end) end

            AUTO_UNLOCK_RUIN_THREAD = task.spawn(function()
                local isFarming = false
                local lastPositionBeforeRuin = nil

                while AUTO_UNLOCK_RUIN_STATE do
                    local doorStatus, missingList = UpdateRuinDoorUI()

                    if doorStatus == "LOCKED" then
                        local missingItem = missingList and missingList[1] or nil

                        if missingItem then

                            if not isFarming then
                                local hrp = getHRP()
                                if hrp and lastPositionBeforeRuin == nil then
                                    lastPositionBeforeRuin = { Pos = hrp.Position, Look = hrp.CFrame.LookVector }
                                    NotifyInfo("Ruin Door", "Posisi sebelum Ruin Door farm disimpan.")
                                end
                                local templeCF = CFrame.new(SACRED_TEMPLE_POS, SACRED_TEMPLE_POS + SACRED_TEMPLE_LOOK) * CFrame.new(0, 0.5, 0)
                                TeleportTo(templeCF)
                                task.wait(1.2)
                                ensureRodEquipped(true)
                                isFarming = true
                                NotifySuccess("Ruin Door", "Teleport ke Sacred Temple!")
                                NotifyInfo("Ruin Door", "Kurang " .. tostring(#missingList) .. " item. Silakan aktifkan Auto Fishing pilihan Anda!")
                            end

                            UpdateRuinDoorUI("Mencari: " .. missingItem .. " di Sacred Temple (Gunakan Auto Fishing Anda)")
                            task.wait(2)
                        else

                            if isFarming then
                                NotifySuccess("Ruin Door", "Semua 4 item ikan terkumpul! Menuju Ruin Door...")
                                isFarming = false
                            end
                            UpdateRuinDoorUI("Semua item ada! Menuju Ruin Door & membuka pintu...")
                            RunRuinDoorUnlockAttemptLoop()
                            task.wait(3)
                        end

                    elseif doorStatus == "UNLOCKED" then
                        UpdateRuinDoorUI("Pintu sudah TERBUKA - UNLOCKED. Selesai!")
                        NotifySuccess("Ruin Door", "Pintu Ruin sudah TERBUKA!")

                        if lastPositionBeforeRuin then
                            local returnCF = CFrame.new(lastPositionBeforeRuin.Pos, lastPositionBeforeRuin.Pos + lastPositionBeforeRuin.Look) * CFrame.new(0, 0.5, 0)
                            TeleportTo(returnCF)
                            lastPositionBeforeRuin = nil
                            NotifySuccess("Ruin Door", "Kembali ke posisi semula.")
                        end
                        break
                    else
                        UpdateRuinDoorUI("Status Pintu tidak terdeteksi. Memeriksa ulang...")
                        task.wait(5)
                    end
                end

                AUTO_UNLOCK_RUIN_STATE = false
                if AUTO_UNLOCK_RUIN_ATTEMPT_THREAD then
                    pcall(function() task.cancel(AUTO_UNLOCK_RUIN_ATTEMPT_THREAD) end)
                    AUTO_UNLOCK_RUIN_ATTEMPT_THREAD = nil
                end
                if RuinAutoUnlockToggle and RuinAutoUnlockToggle.SetValue then
                    RuinAutoUnlockToggle:SetValue(false)
                end
                UpdateRuinDoorUI("Auto Unlock Ruin Door Selesai / OFF")
                NotifyInfo("Ruin Door", "Proses Auto Unlock Ruin Door selesai.")
            end)
        end

        RuinAutoUnlockToggle = Section_MainTab_RuinDoor:AddToggle("Toggle_AutoUnlockRuinDoor", {
            Title = "Auto Ruin Door",
            Description = "Teleport ke Sacred Temple jika item kurang, lalu ke Ruin Door membuka pintu",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                AUTO_UNLOCK_RUIN_STATE = state
                if state then
                    RunRuinAutoUnlockMainLoop()
                    NotifySuccess("Ruin Door", "Auto Unlock Ruin Door Aktif!")
                else
                    if AUTO_UNLOCK_RUIN_THREAD then pcall(function() task.cancel(AUTO_UNLOCK_RUIN_THREAD) end) AUTO_UNLOCK_RUIN_THREAD = nil end
                    if AUTO_UNLOCK_RUIN_ATTEMPT_THREAD then pcall(function() task.cancel(AUTO_UNLOCK_RUIN_ATTEMPT_THREAD) end) AUTO_UNLOCK_RUIN_ATTEMPT_THREAD = nil end
                    UpdateRuinDoorUI("Auto Unlock Dimatikan")
                    NotifyInfo("Ruin Door", "Auto Unlock Ruin Door Dimatikan.")
                end
            end
        })

        Section_MainTab_RuinDoor:AddButton({
            Title = "TP Ruin Door",
            Description = "Teleport langsung ke depan pintu Ruin Door",
            Callback = function()
                local targetCF = CFrame.new(RUIN_DOOR_POS, RUIN_DOOR_POS + RUIN_DOOR_LOOK) * CFrame.new(0, 0.5, 0)
                TeleportTo(targetCF)
                NotifySuccess("Ruin Door", "Teleport ke Ruin Door.")
            end
        })

        Section_MainTab_RuinDoor:AddButton({
            Title = "TP Sacred Temple",
            Description = "Teleport ke Sacred Temple untuk mancing item Ruin Door",
            Callback = function()
                local targetCF = CFrame.new(SACRED_TEMPLE_POS, SACRED_TEMPLE_POS + SACRED_TEMPLE_LOOK) * CFrame.new(0, 0.5, 0)
                TeleportTo(targetCF)
                NotifySuccess("Ruin Door", "Teleport ke Sacred Temple.")
            end
        })

        Section_MainTab_RuinDoor:AddButton({
            Title = "Refresh Status",
            Description = "Pindai ulang status pintu dan ketersediaan ikan di tas",
            Callback = function()
                UpdateRuinDoorUI()
                NotifyInfo("Ruin Door", "Status Door dan Ikan diperbarui.")
            end
        })
    end)
end

if MainTab then
    pcall(function()
        local CollectionService = game:GetService("CollectionService")
        local Section_MainTab_AnomalyTear = MainTab:AddSection("Anomaly Tear", "rbxassetid://10723376114")

        local AnomalyState = {
            Active = false,
            SkipCutscene = false,
            ReturnToSpot = true,
            LastReward = "None",
            StatusText = "Idle",
            Thread = nil,
            Busy = false,
            OpenedConn = nil,
            AddedConn = nil,
            RemovedConn = nil,
            OrigPlay = nil,
            HookedModule = nil,
        }

        local AnomalyParagraph = Section_MainTab_AnomalyTear:AddParagraph({
            Title = "Anomaly Tear Status",
            Content = "Active Tears: 0\nNearest: None\nLast Reward: None\nState: Idle"
        })

        local function getTearPrimaryPart(tear)
            if not tear or not tear.Parent then return nil end
            if tear:IsA("BasePart") then return tear end
            if tear:IsA("Model") then
                if tear.PrimaryPart and tear.PrimaryPart.Parent then
                    return tear.PrimaryPart
                end
                return tear:FindFirstChildWhichIsA("BasePart", true)
            end
            return tear:FindFirstChildWhichIsA("BasePart", true)
        end

        local function getActiveAnomalyTears()
            local tears = {}
            local ok, tagged = pcall(function()
                return CollectionService:GetTagged("AnomalyTear")
            end)
            if ok and type(tagged) == "table" then
                for _, inst in ipairs(tagged) do
                    if inst and inst:IsDescendantOf(workspace) then
                        local part = getTearPrimaryPart(inst)
                        if part then
                            table.insert(tears, { Model = inst, Part = part })
                        end
                    end
                end
            end
            return tears
        end

        local function findTearPrompt(tear)
            if not tear or not tear.Parent then return nil end
            local part = getTearPrimaryPart(tear)
            if part then
                local p = part:FindFirstChildWhichIsA("ProximityPrompt", true)
                if p then return p end
            end
            return tear:FindFirstChildWhichIsA("ProximityPrompt", true)
        end

        local function getNearestTear()
            local tears = getActiveAnomalyTears()
            local hrp = getHRP()
            local myPos = hrp and hrp.Position or nil
            local nearest, minDist = nil, math.huge
            for _, entry in ipairs(tears) do
                local dist = myPos and (myPos - entry.Part.Position).Magnitude or 0
                if dist < minDist then
                    minDist = dist
                    nearest = entry
                end
            end
            return nearest, minDist, #tears
        end

        local function updateAnomalyStatus(customState)
            if customState then AnomalyState.StatusText = customState end
            pcall(function()
                local nearest, dist, count = getNearestTear()
                local nearStr = "None"
                if nearest then
                    nearStr = string.format("%s - %.0f studs", nearest.Model.Name, dist)
                end
                SafeUpdateParagraph(AnomalyParagraph, string.format(
                    "Active Tears: %d\nNearest: %s\nLast Reward: %s\nState: %s",
                    count, nearStr, tostring(AnomalyState.LastReward), tostring(AnomalyState.StatusText)
                ))
            end)
        end

        local function setSkipTearCutscene(enabled)
            AnomalyState.SkipCutscene = enabled
            pcall(function()
                local ctrl = ReplicatedStorage:FindFirstChild("Controllers")
                local atc = ctrl and ctrl:FindFirstChild("AnomalyTearController")
                local ruMod = atc and atc:FindFirstChild("RiftUnboxing")
                if not ruMod or not ruMod:IsA("ModuleScript") then return end
                local ok, ru = pcall(require, ruMod)
                if not ok or type(ru) ~= "table" then return end

                if enabled then
                    if not AnomalyState.OrigPlay and type(ru.Play) == "function" then
                        AnomalyState.OrigPlay = ru.Play
                        AnomalyState.HookedModule = ru
                    end
                    if AnomalyState.OrigPlay then
                        ru.Play = function(clone, itemInfo, opts)
                            if opts and type(opts.OnBurst) == "function" then
                                pcall(opts.OnBurst)
                            end
                            if clone and clone.Parent then
                                pcall(function() clone:Destroy() end)
                            end
                        end
                    end
                else
                    if AnomalyState.HookedModule and AnomalyState.OrigPlay then
                        AnomalyState.HookedModule.Play = AnomalyState.OrigPlay
                    end
                end
            end)
        end

        local function openAnomalyTear(entry)
            if not entry or not entry.Model or not entry.Model.Parent then return false end
            if AnomalyState.Busy then return false end
            AnomalyState.Busy = true

            local hrp = getHRP()
            local savedCF = hrp and hrp.CFrame or nil
            local opened = false

            local ok = pcall(function()
                local part = getTearPrimaryPart(entry.Model)
                if not part then return end

                updateAnomalyStatus("Teleporting to Tear")
                TeleportTo(CFrame.new(part.Position + Vector3.new(0, 3, 4), part.Position))
                task.wait(0.3)

                local prompt = findTearPrompt(entry.Model)
                if not prompt then
                    task.wait(0.25)
                    prompt = findTearPrompt(entry.Model)
                end

                if prompt and prompt.Parent then
                    updateAnomalyStatus("Opening Tear")
                    pcall(function()
                        prompt.RequiresLineOfSight = false
                        prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance or 10, 35)
                    end)
                    local hold = (prompt.HoldDuration and prompt.HoldDuration > 0) and prompt.HoldDuration or 0.35
                    if typeof(fireproximityprompt) == "function" then
                        pcall(function() fireproximityprompt(prompt, 0) end)
                        pcall(function() fireproximityprompt(prompt, hold) end)
                        pcall(function() fireproximityprompt(prompt) end)
                    end
                    pcall(function() prompt:InputHoldBegin() end)
                    local t0 = tick()
                    while tick() - t0 < (hold + 0.8) do
                        if not entry.Model.Parent or not prompt.Parent or not prompt.Enabled then
                            opened = true
                            break
                        end
                        task.wait(0.1)
                    end
                    pcall(function() prompt:InputHoldEnd() end)
                    if not entry.Model.Parent or not prompt.Parent or not prompt.Enabled then
                        opened = true
                    end
                    if not opened and typeof(fireproximityprompt) == "function" and prompt.Parent then
                        pcall(function() fireproximityprompt(prompt) end)
                        task.wait(0.35)
                    end
                end
            end)

            if AnomalyState.ReturnToSpot and savedCF then
                task.wait(0.15)
                TeleportTo(savedCF)
            end

            AnomalyState.Busy = false
            updateAnomalyStatus(AnomalyState.Active and "Scanning workspace" or "Idle")
            return ok and opened
        end

        local function ensureOpenedListener()
            if AnomalyState.OpenedConn then return end
            local rem = GetServerRemote("RE/AnomalyTearOpened")
            if rem and rem:IsA("RemoteEvent") then
                AnomalyState.OpenedConn = rem.OnClientEvent:Connect(function(_, rewardInfo)
                    if type(rewardInfo) == "table" then
                        local rName = rewardInfo.Name or rewardInfo.Title or rewardInfo.Notification
                        if rName and tostring(rName) ~= "" then
                            AnomalyState.LastReward = tostring(rName)
                            updateAnomalyStatus()
                        end
                    end
                end)
            end
        end

        ensureOpenedListener()

        Section_MainTab_AnomalyTear:AddToggle("Toggle_AutoAnomalyTear", {
            Title = "Auto Anomaly Tear",
            Description = "Automatically detects spawned Anomaly Tears, teleports, opens, and returns",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                AnomalyState.Active = val
                if val then
                    ensureOpenedListener()
                    if not AnomalyState.AddedConn then
                        AnomalyState.AddedConn = CollectionService:GetInstanceAddedSignal("AnomalyTear"):Connect(function()
                            updateAnomalyStatus("Tear detected")
                        end)
                    end
                    if not AnomalyState.RemovedConn then
                        AnomalyState.RemovedConn = CollectionService:GetInstanceRemovedSignal("AnomalyTear"):Connect(function()
                            updateAnomalyStatus()
                        end)
                    end
                    if AnomalyState.Thread then
                        pcall(task.cancel, AnomalyState.Thread)
                    end
                    AnomalyState.Thread = task.spawn(function()
                        updateAnomalyStatus("Scanning workspace")
                        while AnomalyState.Active do
                            local nearest = getNearestTear()
                            if nearest then
                                openAnomalyTear(nearest)
                            else
                                updateAnomalyStatus("Waiting for spawn")
                            end
                            task.wait(1.2)
                        end
                    end)
                    NotifySuccess("Anomaly Tear", "Auto Anomaly Tear aktif!")
                else
                    if AnomalyState.Thread then
                        pcall(task.cancel, AnomalyState.Thread)
                        AnomalyState.Thread = nil
                    end
                    if AnomalyState.AddedConn then
                        pcall(function() AnomalyState.AddedConn:Disconnect() end)
                        AnomalyState.AddedConn = nil
                    end
                    if AnomalyState.RemovedConn then
                        pcall(function() AnomalyState.RemovedConn:Disconnect() end)
                        AnomalyState.RemovedConn = nil
                    end
                    updateAnomalyStatus("Idle")
                    NotifyInfo("Anomaly Tear", "Auto Anomaly Tear dimatikan.")
                end
            end
        })

        Section_MainTab_AnomalyTear:AddToggle("Toggle_SkipAnomalyCutscene", {
            Title = "Skip Tear Cutscene",
            Description = "Skips the unboxing animation when opening an Anomaly Tear",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                setSkipTearCutscene(val)
            end
        })

        Section_MainTab_AnomalyTear:AddToggle("Toggle_ReturnAnomalySpot", {
            Title = "Return to Spot",
            Description = "Teleports back to previous fishing spot after opening a tear",
            Default = true,
            Callback = function(val)
                AnomalyState.ReturnToSpot = val
            end
        })

        Section_MainTab_AnomalyTear:AddButton({
            Title = "Open Nearest Tear",
            Description = "Scans and opens the closest active Anomaly Tear immediately",
            Callback = function()
                task.spawn(function()
                    local nearest, _, count = getNearestTear()
                    if not nearest or count == 0 then
                        updateAnomalyStatus("No active tear")
                        NotifyWarning("Anomaly Tear", "Belum ada Anomaly Tear yang spawn di map.")
                        return
                    end
                    openAnomalyTear(nearest)
                end)
            end
        })

        Section_MainTab_AnomalyTear:AddButton({
            Title = "Scan Active Tears",
            Description = "Refreshes Anomaly Tear count and distance in status panel",
            Callback = function()
                updateAnomalyStatus()
                local _, _, count = getNearestTear()
                NotifyInfo("Anomaly Tear", "Active tears: " .. tostring(count))
            end
        })

        task.defer(updateAnomalyStatus)
    end)
end

if MainTab then
    pcall(function()
        local Section_MainTab_RodCrafting = MainTab:AddSection("Rod Crafting", "rbxassetid://10723376114")

        local CraftAutoState = {
            Withering = false,
            Voidspire = false,
            LastResult = "None",
            Status = "Idle",
            WitherOrigPlay = nil,
            WitherCtrl = nil,
            VoidOrigPlay = nil,
            VoidCtrl = nil,
        }

        local RodCraftingParagraph = Section_MainTab_RodCrafting:AddParagraph({
            Title = "Crafting Minigame Status",
            Content = "Withering Rod : OFF\nVoidspire Rod : OFF\nLast Result   : None\nState         : Idle"
        })

        local function updateCraftStatusUI(statusText)
            if statusText then CraftAutoState.Status = statusText end
            pcall(function()
                SafeUpdateParagraph(RodCraftingParagraph, string.format(
                    "Withering Rod : %s\nVoidspire Rod : %s\nLast Result   : %s\nState         : %s",
                    CraftAutoState.Withering and "ON" or "OFF",
                    CraftAutoState.Voidspire and "ON" or "OFF",
                    tostring(CraftAutoState.LastResult),
                    tostring(CraftAutoState.Status)
                ))
            end)
        end

        local function getOneWayLatency()
            local pingMs = 60
            pcall(function()
                pingMs = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
            end)
            return math.clamp((tonumber(pingMs) or 60) / 2000, 0.01, 0.22)
        end

        local function computePerfectBarSendTime(startedAt, bar, minSendTime, oneWay)
            local speed = tonumber(bar and bar.Speed) or 1
            if speed <= 0.01 then speed = 0.5 end
            local phase = tonumber(bar and bar.Phase) or 0
            local minArrive = math.max(minSendTime + oneWay, startedAt)
            local uMin = (minArrive - startedAt) / speed + phase
            local pm = uMin % 2
            local arriveTime
            if pm >= 0.88 and pm <= 1.12 then
                arriveTime = minArrive
            else
                local deltaU = (pm < 1.0) and (1.0 - pm) or (3.0 - pm)
                arriveTime = minArrive + deltaU * speed
            end
            return arriveTime - oneWay
        end

        local function runAutoPerfectWithering(p17)
            if type(p17) ~= "table" then
                return { Passed = false, Score = 0 }
            end
            local rfClick = GetServerRemote("RF/RodCraftingMinigameClick") or (net and net:FindFirstChild("RF/RodCraftingMinigameClick"))
            if not rfClick then
                return { Passed = false, Score = 0 }
            end

            local barCount = tonumber(p17.BarCount) or (type(p17.Bars) == "table" and #p17.Bars) or 4
            local startedAt = tonumber(p17.StartedAt) or workspace:GetServerTimeNow()
            local duration = tonumber(p17.DurationSeconds) or 25
            local deadline = workspace:GetServerTimeNow() + duration
            local barIdx = 1
            local lastClick = 0
            local scoreSum = 0
            local passed = false

            updateCraftStatusUI("Perfecting Withering Rod...")

            while CraftAutoState.Withering and workspace:GetServerTimeNow() < (deadline - 0.15) do
                local bar = type(p17.Bars) == "table" and p17.Bars[barIdx] or nil
                if type(bar) == "table" and bar.Speed then
                    local oneWay = getOneWayLatency()
                    local minSend = math.max(workspace:GetServerTimeNow(), lastClick + 0.105)
                    local sendAt = computePerfectBarSendTime(startedAt, bar, minSend, oneWay)
                    if sendAt > deadline - 0.1 then
                        sendAt = minSend
                    end
                    while CraftAutoState.Withering and workspace:GetServerTimeNow() < sendAt do
                        local rem = sendAt - workspace:GetServerTimeNow()
                        if rem > 0.04 then
                            task.wait(rem - 0.025)
                        else
                            RunService.Heartbeat:Wait()
                        end
                    end
                else
                    local gap = os.clock() - lastClick
                    if gap < 0.105 then task.wait(0.105 - gap) end
                end

                if not CraftAutoState.Withering then break end

                lastClick = workspace:GetServerTimeNow()
                local okC, res = pcall(function()
                    return rfClick:InvokeServer(barIdx)
                end)

                if okC and type(res) == "table" then
                    if res.Accepted then
                        scoreSum = scoreSum + (tonumber(res.ClickScore) or 1)
                        if res.Complete then
                            passed = res.Passed == true
                            local finalPct = math.round(math.clamp(res.Score or (scoreSum / math.max(barCount, 1)), 0, 1) * 100)
                            CraftAutoState.LastResult = string.format("Withering %d%%", finalPct)
                            updateCraftStatusUI("Completed")
                            return {
                                Passed = passed,
                                Score = math.clamp(res.Score or 1, 0, 1)
                            }
                        end
                        barIdx = res.NextBarIndex or (barIdx + 1)
                        startedAt = res.NextStartedAt or workspace:GetServerTimeNow()
                    else
                        if res.Complete then
                            CraftAutoState.LastResult = string.format("Withering %d%%", math.round((res.Score or 0) * 100))
                            updateCraftStatusUI("Completed")
                            return { Passed = res.Passed == true, Score = res.Score or 0 }
                        end
                        task.wait(0.12)
                    end
                else
                    task.wait(0.12)
                end
            end

            updateCraftStatusUI("Idle")
            return { Passed = passed, Score = math.clamp(scoreSum / math.max(barCount, 1), 0, 1) }
        end

        local function setWitheringAuto(enabled)
            CraftAutoState.Withering = enabled
            pcall(function()
                local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
                local mod = ctrlFolder and ctrlFolder:FindFirstChild("RodCraftingMinigameController")
                if not mod or not mod:IsA("ModuleScript") then return end
                local ok, ctrl = pcall(require, mod)
                if not ok or type(ctrl) ~= "table" then return end

                if enabled then
                    if not CraftAutoState.WitherOrigPlay and type(ctrl.Play) == "function" then
                        CraftAutoState.WitherOrigPlay = ctrl.Play
                        CraftAutoState.WitherCtrl = ctrl
                    end
                    ctrl.Play = function(self, p17)
                        if CraftAutoState.Withering then
                            return runAutoPerfectWithering(p17)
                        elseif CraftAutoState.WitherOrigPlay then
                            return CraftAutoState.WitherOrigPlay(self, p17)
                        end
                    end
                elseif CraftAutoState.WitherCtrl and CraftAutoState.WitherOrigPlay then
                    CraftAutoState.WitherCtrl.Play = CraftAutoState.WitherOrigPlay
                end
            end)
            updateCraftStatusUI(enabled and "Armed" or "Idle")
        end

        local function runAutoPerfectVoidspire(payload)
            if type(payload) ~= "table" or type(payload.SessionId) ~= "string" or type(payload.Notes) ~= "table" then
                return
            end

            local rfReady = GetServerRemote("RF/RhythmMinigameReady") or (net and net:FindFirstChild("RF/RhythmMinigameReady"))
            local reInput = GetServerRemote("RE/RhythmMinigameInput") or (net and net:FindFirstChild("RE/RhythmMinigameInput"))
            local rfCancel = GetServerRemote("RF/RhythmMinigameCancel") or (net and net:FindFirstChild("RF/RhythmMinigameCancel"))
            local reEnded = GetServerRemote("RE/RhythmMinigameEnded") or (net and net:FindFirstChild("RE/RhythmMinigameEnded"))
            if not rfReady or not reInput then return end

            local sid = payload.SessionId
            local ended = false
            local finalResult = nil
            local endConn = nil
            if reEnded and reEnded:IsA("RemoteEvent") then
                endConn = reEnded.OnClientEvent:Connect(function(esid, res)
                    if esid == sid then
                        ended = true
                        if type(res) == "table" then finalResult = res end
                    end
                end)
            end

            local cutsceneWait = os.clock() + 5
            while LocalPlayer and LocalPlayer:GetAttribute("InCutscene") == true and os.clock() < cutsceneWait and not ended do
                task.wait(0.1)
            end

            local okR, startAt = pcall(function()
                return rfReady:InvokeServer(sid)
            end)
            if not okR or type(startAt) ~= "number" or ended then
                if endConn then pcall(function() endConn:Disconnect() end) end
                if not ended and rfCancel then pcall(function() rfCancel:InvokeServer(sid) end) end
                updateCraftStatusUI("Idle")
                return
            end

            local events = {}
            for _, note in ipairs(payload.Notes) do
                if type(note) == "table" and note.Lane and type(note.Time) == "number" then
                    table.insert(events, { Time = note.Time, Lane = note.Lane, Down = true })
                    if type(note.Length) == "number" and note.Length > 0 then
                        table.insert(events, { Time = note.Time + note.Length + 0.02, Lane = note.Lane, Down = false })
                    end
                end
            end
            table.sort(events, function(a, b)
                if math.abs(a.Time - b.Time) > 1e-6 then return a.Time < b.Time end
                if a.Down ~= b.Down then return not a.Down end
                return a.Lane < b.Lane
            end)

            updateCraftStatusUI("Perfecting Voidspire (" .. tostring(#payload.Notes) .. " notes)...")

            local idx = 1
            local totalEv = #events
            local deadline = startAt + (tonumber(payload.Duration) or 60) + 12

            while not ended and CraftAutoState.Voidspire and idx <= totalEv and workspace:GetServerTimeNow() < deadline do
                local ev = events[idx]
                local targetAbs = startAt + ev.Time
                local now = workspace:GetServerTimeNow()
                if now < targetAbs then
                    local diff = targetAbs - now
                    if diff > 0.06 then
                        task.wait(math.min(diff - 0.03, 0.25))
                    else
                        RunService.Heartbeat:Wait()
                    end
                else
                    while idx <= totalEv and (workspace:GetServerTimeNow() - startAt) >= events[idx].Time do
                        local cur = events[idx]
                        pcall(function()
                            reInput:FireServer(sid, cur.Lane, cur.Down, cur.Time)
                        end)
                        idx = idx + 1
                    end
                end
            end

            local waitEnd = os.clock() + 6
            while not ended and os.clock() < waitEnd do
                task.wait(0.1)
            end
            if endConn then pcall(function() endConn:Disconnect() end) end

            if finalResult and type(finalResult.Accuracy) == "number" then
                CraftAutoState.LastResult = string.format("Voidspire %.0f%%", finalResult.Accuracy * 100)
            else
                CraftAutoState.LastResult = "Voidspire Done"
            end
            updateCraftStatusUI(CraftAutoState.Voidspire and "Armed" or "Idle")
        end

        local function setVoidspireAuto(enabled)
            CraftAutoState.Voidspire = enabled
            _G._QH_RhythmHandlers = _G._QH_RhythmHandlers or {}
            _G._QH_RhythmHandlers.Voidspire = enabled and runAutoPerfectVoidspire or nil
            pcall(function()
                local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
                local mod = ctrlFolder and ctrlFolder:FindFirstChild("RhythmMinigameController")
                if not mod or not mod:IsA("ModuleScript") then return end
                local ok, ctrl = pcall(require, mod)
                if not ok or type(ctrl) ~= "table" then return end

                if not ctrl._qhOrigPlay and type(ctrl.Play) == "function" then
                    ctrl._qhOrigPlay = ctrl.Play
                    ctrl.Play = function(self, payload)
                        local handlers = _G._QH_RhythmHandlers
                        if type(handlers) == "table" then
                            if type(handlers.Voidspire) == "function" then
                                task.spawn(handlers.Voidspire, payload)
                                return
                            elseif _G._QH_AutoKnockRhythm and type(handlers.XmasKnock) == "function" then
                                task.spawn(handlers.XmasKnock, payload)
                                return
                            end
                        end
                        if ctrl._qhOrigPlay then
                            return ctrl._qhOrigPlay(self, payload)
                        end
                    end
                end
            end)
            updateCraftStatusUI(enabled and "Armed" or "Idle")
        end

        Section_MainTab_RodCrafting:AddToggle("Toggle_AutoPerfectWithering", {
            Title = "Auto Perfect Withering Rod",
            Description = "Automatically hits every Withering Rod crafting bar on Perfect",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                setWitheringAuto(val)
                if val then
                    NotifySuccess("Rod Crafting", "Auto Perfect Withering Rod aktif!")
                else
                    NotifyInfo("Rod Crafting", "Auto Perfect Withering Rod dimatikan.")
                end
            end
        })

        Section_MainTab_RodCrafting:AddToggle("Toggle_AutoPerfectVoidspire", {
            Title = "Auto Perfect Voidspire Rod",
            Description = "Automatically hits and holds every Voidspire rhythm note on Perfect",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                setVoidspireAuto(val)
                if val then
                    NotifySuccess("Rod Crafting", "Auto Perfect Voidspire Rod aktif!")
                else
                    NotifyInfo("Rod Crafting", "Auto Perfect Voidspire Rod dimatikan.")
                end
            end
        })

        task.defer(updateCraftStatusUI)
    end)
end

if ExclusiveTab then
    pcall(function()
        local Section_ExclusiveTab_1 = ExclusiveTab:AddSection("Quantum Beta", "rbxassetid://10747376931")
        Section_ExclusiveTab_1:AddToggle("Toggle_UseCastMode", {
            Title = "Use Cast Mode",
            Description = "Enable Perfect/Normal catch quality mode",
            Default = true,
            Callback = function(val) Config.UB.UseCastMode = val end
        })
        Section_ExclusiveTab_1:AddDropdown("Dropdown_CastMode", {
            Title = "Cast Mode",
            Values = {"Perfect", "Normal"},
            Default = "Perfect",
            Callback = function(val) Config.UB.CastMode = val end, Multi = false
        })
        Section_ExclusiveTab_1:AddInput("Input_CastDelaydetik", {
            Title = "Cast Delay", Placeholder = "0.3", Default = "0.3",
            Callback = function(text)
                local num = tonumber(text); if not num or num < 0 then return end
                Config.UB.Settings.CastDelay = num
            end, Finished = true
        })
        Section_ExclusiveTab_1:AddInput("Input_HookDelaydetik", {
            Title = "Hook Delay", Placeholder = "0.3", Default = "0.3",
            Callback = function(text)
                local num = tonumber(text); if not num or num < 0 then return end
                Config.UB.Settings.HookDelay = num
            end, Finished = true
        })
        Section_ExclusiveTab_1:AddToggle("Toggle_QuantumFishingBeta", { Title = "Quantum Beta", Default = false, Callback = function(val) if not _uiReady then return end; needCast = true; onToggleUB(val) end })

        local Section_ExclusiveTab_2 = ExclusiveTab:AddSection("Quantum Max", "rbxassetid://10747376931")
        Section_ExclusiveTab_2:AddInput("Input_QHDelaydetik", {
            Title = "QH Delay", Placeholder = "2.8671", Default = "2.8671",
            Callback = function(text)
                local num = tonumber(text); if not num or num < 1 then NotifyError("QH Delay", "Minimal 1 detik!"); return end
                Config.YTTA.Settings.QHDelay = math.clamp(num, 1, 10); NotifySuccess("QH Delay", "Set ke " .. Config.YTTA.Settings.QHDelay .. "s")
            end, Finished = true
        })
        Section_ExclusiveTab_2:AddToggle("Toggle_QuantumYTTA", { Title = "Quantum YTTA", Default = false, Callback = function(val) if not _uiReady then return end; onToggleYTTA(val) end })
        Section_ExclusiveTab_2:AddSlider("Slider_JumlahNotifQuantumYTTA", {
            Title = "Notif Count",
            Min = 1,
            Max = 30,
            Default = 3,
            Rounding = 0,
            Callback = function(val)
                Config.YTTA.NotifCount = tonumber(val) or 3
            end
        })
        Section_ExclusiveTab_2:AddSlider("Slider_DelayAntarCatch001detik", {
            Title = "Catch Delay",
            Min = 0,
            Max = 300,
            Default = 10,
            Rounding = 0,
            Callback = function(val)
                Config.YTTA.NotifDelay = (tonumber(val) or 10) / 100
            end
        })
        Section_ExclusiveTab_2:AddToggle("Toggle_RandomCastAntiDetection", {
            Title = "Random Cast",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                Config.antiOKOK = val
            end
        })

        local Section_ExclusiveTab_3 = ExclusiveTab:AddSection("Legit Fishing", "rbxassetid://10747376931")
        Section_ExclusiveTab_3:AddInput("Input_CatchDelaydetik", {
            Title = "Pull Delay",
            Description = "Seberapa cepat narik ikan setelah minigame hook, misal 0.2s - 1.5s",
            Placeholder = "0.7",
            Default = tostring(Config.CatchDelay or 0.7),
            Callback = function(text)
                local num = tonumber(text); if not num then return end
                Config.CatchDelay = math.clamp(num, 0.01, 10)
                NotifyInfo("Legit Fishing", "Kecepatan Tarik diatur ke: " .. tostring(Config.CatchDelay) .. "s")
            end, Finished = true
        })
        Section_ExclusiveTab_3:AddToggle("Toggle_LegitFishingAutoCatch", {
            Title = "Legit Fishing", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                onToggleLegitFishing(val)
            end
        })
        Section_ExclusiveTab_3:AddToggle("Toggle_PerfectionEnchant", {
            Title = "Perfection Enchant",
            Description = "Spam Perfection secara otomatis",
            Default = false,
            Callback = function(Value)
                if not _uiReady then return end
                Config.PerfectionEnchant = Value
                if Value then
                    Config.HookNotif = true
                    pcall(function() if Events.UpdateAutoFishing then CallRemote(Events.UpdateAutoFishing, true) end end)
                else
                    pcall(function() if Events.UpdateAutoFishing then CallRemote(Events.UpdateAutoFishing, false) end end)
                    Config.HookNotif = false
                end
            end
        })

Config.InstantV2 = {
    Active = false,
    CastMode = "Fast",
    UseCastMode = true,
    ForcePerfect = true,
    PerfectOffset = 0.0,
    CompleteDelay = 0,
    CastDelay = 0,
}

local PI = math.pi
local sin = math.sin
local Workspace = workspace
local GetTime = Workspace.GetServerTimeNow

local function instantV2_loop()
    local Charge  = Config.UB.Remotes.ChargeFishingRod
    local Request = Config.UB.Remotes.RequestMinigame
    local Complete = Config.UB.Remotes.FishingCompleted
    local CompleteRE = Config.UB.Remotes.FishingCompletedRE

    local cfg = Config.InstantV2

    local completeDelay = cfg.ReduceAnimation and (cfg.ReducedCompleteDelay or 0.001) or (cfg.CompleteDelay or 3.0)
    local castDelay = cfg.ReduceAnimation and (cfg.ReducedCastDelay or 0.001) or (cfg.CastDelay or 0.3)

    while cfg.Active do
        local success, err = pcall(function()
            local t0 = workspace:GetServerTimeNow()

            if Charge then
                Charge:InvokeServer({[1] = t0})
            end

            local power = 1

            if Request then
                Request:InvokeServer(1, power, t0)
            end

            if completeDelay > 0 then
                task.wait(completeDelay)
            end

            local quality = "Perfect"
            if Complete then
                Complete:InvokeServer(quality)
            end
            if CompleteRE then
                CompleteRE:FireServer(quality)
            end

            local postWait = (castDelay and castDelay > 0) and castDelay or 0.15
            task.wait(postWait)
        end)

        if not success then
            warn("[InstantV2] Error: " .. tostring(err))
            task.wait(0.05)
        end
    end
end

function startInstantV2()
    if Config.InstantV2.Active then return end
    if Config.AutoCatch then onToggleLegitFishing(false) end
    if Config.UB.Active then onToggleUB(false) end
    if Config.amblatant then onToggleYTTA(false) end
    _currentNotifDelayDuration = NOTIF_DELAY_DURATION_INSTV2
    enableNotifDelay()
    enableBlockNotif()
    EnsureAnimSpeedHook()
    EnsureCatchTrackingHooks()
    EnsureFishingCharHook()
    EnsureFishCaughtNotifHook()
    UB_init()
    equipRod()
    task.wait(0.3)
    Config.InstantV2.Active = true
    Tasks.instantV2Task = task.spawn(instantV2_loop)
    NotifySuccess("Instant V2", "Aktif! Mode: " .. Config.InstantV2.CastMode)
end

function stopInstantV2()
    if not Config.InstantV2.Active then return end
    Config.InstantV2.Active = false
    if Tasks.instantV2Task then
        pcall(task.cancel, Tasks.instantV2Task)
        Tasks.instantV2Task = nil
    end
    disableNotifDelay()
    disableBlockNotif()
    safeFire(function()
        if Config.UB.Remotes.CancelFishingInputs then
            CallRemote(Config.UB.Remotes.CancelFishingInputs)
        end
    end)
    CleanupFishingSystemsIfIdle()
    NotifyWarning("Instant V2", "Dimatikan.")
end

local Section_InstantV2 = ExclusiveTab:AddSection("Instant V2", "rbxassetid://10747376931")

local castModes = {"Perfect", "Fast", "Random"}
Section_InstantV2:AddDropdown("Dropdown_CastMode_6", {
    Title = "Cast Mode",
    Values = castModes,
    Default = castModes[2],
    Callback = function(val)
        Config.InstantV2.CastMode = val
    end, Multi = false
})

Section_InstantV2:AddInput("Input_CompleteDelaydetik", {
    Title = "Complete Delay",
    Placeholder = "3.0",
    Default = "0.3",
    Callback = function(text)
        local num = tonumber(text)
        if num and num >= 0 then Config.InstantV2.CompleteDelay = num end
    end, Finished = true
})

Section_InstantV2:AddInput("Input_CastDelaydetik_5", {
    Title = "Cast Delay",
    Placeholder = "3.0",
    Default = "0.03",
    Callback = function(text)
        local num = tonumber(text)
        if num and num >= 0 then Config.InstantV2.CastDelay = num end
    end, Finished = true
})

Section_InstantV2:AddToggle("Toggle_EnableInstantFishingV2", {
    Title = "Instant V2",
    Default = false,
    Callback = function(val)
        if not _uiReady then return end
        if val then startInstantV2() else stopInstantV2() end
    end
})

local InstantBobberState = {
    instantOverrideActive = false,
    instantOverrideSetupDone = false,
    activeBaitsByUserId = {},
    cosmeticFolder = nil,
    connections = {},
    baitDestroyedConn = nil,
    renderConn = nil,
    fallbackConn = nil,
}

local function patchInstantBaitOverrideToCastPosition(enabled)

    if InstantBobberState.renderConn then
        InstantBobberState.renderConn:Disconnect()
        InstantBobberState.renderConn = nil
    end
    if InstantBobberState.baitDestroyedConn then
        InstantBobberState.baitDestroyedConn:Disconnect()
        InstantBobberState.baitDestroyedConn = nil
    end
    if InstantBobberState.fallbackConn then
        InstantBobberState.fallbackConn:Disconnect()
        InstantBobberState.fallbackConn = nil
    end
    for _, conn in ipairs(InstantBobberState.connections) do
        conn:Disconnect()
    end
    table.clear(InstantBobberState.connections)
    table.clear(InstantBobberState.activeBaitsByUserId)

    if not enabled then
        InstantBobberState.instantOverrideActive = false
        return
    end

    InstantBobberState.instantOverrideActive = true

    local ok, cosmeticFolder = pcall(function()
        return workspace:WaitForChild("CosmeticFolder", 3)
    end)
    if ok and cosmeticFolder then
        InstantBobberState.cosmeticFolder = cosmeticFolder
    else
        warn("[InstantBobber] CosmeticFolder not found, bobber reposition may fail.")
    end

    local remoteCandidates = {
        "RE/BaitCastVisual", "BaitCastVisual",
        "RE/CastRod", "CastRod",
        "RE/FishingCast", "FishingCast",
        "RE/RodCast", "RodCast",
        "RE/StartFishing", "StartFishing",
        "RE/FishingStart", "FishingStart",
        "RE/Cast", "Cast",
    }

    local foundRemotes = {}
    for _, name in ipairs(remoteCandidates) do
        local remote = GetServerRemote(name)
        if remote and remote:IsA("RemoteEvent") then
            table.insert(foundRemotes, remote)
        end
    end

    local function onCastEvent(player, data)
        if not InstantBobberState.instantOverrideActive then return end
        if not player or not player.UserId then return end

        local pos
        if typeof(data) == "Vector3" then
            pos = data
        elseif typeof(data) == "table" then
            pos = data.CastPosition or data.Position or data.TargetPosition
        end
        if typeof(pos) ~= "Vector3" then return end

        InstantBobberState.activeBaitsByUserId[player.UserId] = {
            pivot = CFrame.new(pos),
            expiresAt = tick() + 0.8,
        }
    end

    for _, remote in ipairs(foundRemotes) do
        local conn = remote.OnClientEvent:Connect(onCastEvent)
        table.insert(InstantBobberState.connections, conn)
    end

    local baitDestroyed = GetServerRemote("RE/BaitDestroyed") or GetServerRemote("BaitDestroyed")
    if baitDestroyed and baitDestroyed:IsA("RemoteEvent") then
        InstantBobberState.baitDestroyedConn = baitDestroyed.OnClientEvent:Connect(function(player)
            if not InstantBobberState.instantOverrideActive then return end
            if player and player.UserId then
                InstantBobberState.activeBaitsByUserId[player.UserId] = nil
            end
        end)
    end

    if #foundRemotes == 0 then
        warn("[InstantBobber] No casting remote found. Using fallback polling (less instant).")

        local player = game.Players.LocalPlayer
        InstantBobberState.fallbackConn = RunService.Heartbeat:Connect(function()
            if not InstantBobberState.instantOverrideActive then return end
            if not player or not player.Character then return end

            local character = player.Character
            local bobber = character:FindFirstChild("Bobber") or character:FindFirstChild("Bait")
            if not bobber then

                for _, child in ipairs(workspace:GetChildren()) do
                    if child:IsA("Model") and (child.Name == "Bobber" or child.Name == "Bait") then
                        bobber = child
                        break
                    end
                end
            end
            if bobber and bobber:IsA("BasePart") and bobber.Parent then

                local root = character:FindFirstChild("HumanoidRootPart")
                if root then
                    local forward = root.CFrame.LookVector * 10
                    local targetPos = root.Position + forward
                    bobber.Position = targetPos
                    bobber.AssemblyLinearVelocity = Vector3.new(0, -75, 0)
                end
            end
        end)
    end

    InstantBobberState.renderConn = RunService.RenderStepped:Connect(function()
        if not InstantBobberState.instantOverrideActive then return end
        local now = tick()
        local cfolder = InstantBobberState.cosmeticFolder
        if not cfolder then

            local ok, folder = pcall(function() return workspace:WaitForChild("CosmeticFolder", 0) end)
            if ok and folder then
                InstantBobberState.cosmeticFolder = folder
                cfolder = folder
            else
                return
            end
        end

        for userId, entry in pairs(InstantBobberState.activeBaitsByUserId) do
            if now > entry.expiresAt then
                InstantBobberState.activeBaitsByUserId[userId] = nil
            else
                local model = cfolder:FindFirstChild(tostring(userId))
                if model and model.PivotTo then
                    model:PivotTo(entry.pivot)
                    if model:IsA("Model") and model.PrimaryPart then
                        model.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, -75, 0)
                    elseif model:IsA("BasePart") then
                        model.AssemblyLinearVelocity = Vector3.new(0, -75, 0)
                    end
                end
            end
        end
    end)

    InstantBobberState.instantOverrideSetupDone = true
end

local Section_InstantBobber = ExclusiveTab:AddSection("Instant Bobber", "rbxassetid://10747376931")

Section_InstantBobber:AddToggle("Toggle_InstantBobber", {
    Title = "Instant Bobber",
    Description = "Bobber instantly moves to cast position without animation via BaitCastVisual remote",
    Default = false,
    Callback = function(val)
        if not _uiReady then return end
        patchInstantBaitOverrideToCastPosition(val)
        if val then
            NotifySuccess("Instant Bobber", "ON - Bobber will snap to cast position")
        else
            NotifyInfo("Instant Bobber", "OFF")
        end
    end
})
    end)
end

   local Section_ShopTab_5 = ExclusiveTab:AddSection("Auto Sell", "rbxassetid://10747376931")

local sellMethodValues = {"Timer", "Catch"}
Section_ShopTab_5:AddDropdown("Dropdown_MetodeSell", {
    Title = "Sell Method",
    Values = sellMethodValues,
    Default = sellMethodValues[1],
    Callback = function(val) Config.AutoSellMethod = val end,
    Multi = false
})

Section_ShopTab_5:AddInput("Input_SellValue", {
    Title = "Sell Value",
    Placeholder = "50",
    Default = "50",
    Numeric = true,
    Callback = function(text)
        local num = tonumber(text)
        if num and num > 0 then Config.AutoSellValue = math.clamp(num, 1, 9999) end
    end
})

Section_ShopTab_5:AddToggle("Toggle_EnableAutoSell", {
    Title = "Auto Sell",
    Default = false,
    Callback = function(val)
        if not _uiReady then return end
        Config.AutoSellState = val
        if val then
            RunAutoSellLoop()
        else
            if Tasks.AutoSellThread then
                pcall(task.cancel, Tasks.AutoSellThread)
                Tasks.AutoSellThread = nil
            end
            CleanupCatchTrackingHooksIfIdle()
        end
    end
})

if MainTab then
    pcall(function()
        local Section_MainTab_9 = MainTab:AddSection("Crystal Mining", "rbxassetid://10723376114")

        _G.axeUuid = _G.axeUuid or ""
        _G.AutoMining = false
        _G.AutoMiningThread = nil
        _G.isMining = false
        local Toggle_AutoMiningCrystal = nil

        local function getAxeUUID()
            local replion = GetPlayerDataReplion()
            local inv = replion and replion:GetExpect("Inventory")
            if inv and inv.Items then
                for _, item in pairs(inv.Items) do
                    local itemData = ItemUtility and ItemUtility:GetItemData(item.Id)
                    if itemData and itemData.Data and (itemData.Data.Name:match("Axe") or itemData.Data.Name:match("Pickaxe")) then
                        _G.axeUuid = item.UUID
                        return item.UUID
                    end
                end
            end
            return nil
        end

        local function getMineableNormalCrystals()
            local crystals = {}
            pcall(function()
                local seenPrompts = {}
                local searchContainers = {}

                local islandsFolder = Workspace:FindFirstChild("Islands")
                if islandsFolder then
                    local crystalDepth = islandsFolder:FindFirstChild("Crystal Depth")
                    if crystalDepth then
                        table.insert(searchContainers, crystalDepth)
                    end
                end

                local directDepth = Workspace:FindFirstChild("Crystal Depth")
                if directDepth and not table.find(searchContainers, directDepth) then
                    table.insert(searchContainers, directDepth)
                end

                local directCrystals = Workspace:FindFirstChild("Crystals")
                if directCrystals and not table.find(searchContainers, directCrystals) then
                    table.insert(searchContainers, directCrystals)
                end

                if #searchContainers == 0 and islandsFolder then
                    for _, isl in ipairs(islandsFolder:GetChildren()) do
                        local nameLower = isl.Name:lower()
                        if nameLower:find("crystal") and not nameLower:find("lava") then
                            table.insert(searchContainers, isl)
                        end
                    end
                end

                if #searchContainers == 0 then
                    table.insert(searchContainers, Workspace)
                end

                for _, container in ipairs(searchContainers) do
                    for _, desc in ipairs(container:GetDescendants()) do
                        if desc:IsA("ProximityPrompt") and desc.Enabled and not seenPrompts[desc] then
                            local isLava = false
                            local ancestor = desc
                            while ancestor and ancestor ~= Workspace do
                                local aName = ancestor.Name:lower()
                                if aName:find("lava basin") or aName:find("veilshard") then
                                    isLava = true
                                    break
                                end
                                ancestor = ancestor.Parent
                            end

                            if not isLava then
                                local actText = (desc.ActionText or ""):lower()
                                local objText = (desc.ObjectText or ""):lower()

                                local isIgnored = actText:find("talk") or actText:find("shop") or actText:find("buy") or actText:find("sell") or actText:find("boat") or actText:find("chest") or actText:find("peti") or objText:find("chest") or objText:find("merchant") or objText:find("boat") or objText:find("npc")

                                if not isIgnored then
                                    local targetPart = nil
                                    if desc.Parent and desc.Parent:IsA("BasePart") then
                                        targetPart = desc.Parent
                                    elseif desc.Parent and desc.Parent:IsA("Model") then
                                        targetPart = desc.Parent.PrimaryPart or desc.Parent:FindFirstChildWhichIsA("BasePart")
                                    end

                                    if targetPart and targetPart:IsDescendantOf(Workspace) and targetPart.Transparency < 0.95 then
                                        seenPrompts[desc] = true
                                        local model = desc:FindFirstAncestorWhichIsA("Model") or targetPart
                                        local holdDuration = (desc.HoldDuration and desc.HoldDuration > 0) and desc.HoldDuration or 1.0

                                        table.insert(crystals, {
                                            Prompt = desc,
                                            Part = targetPart,
                                            Model = model,
                                            Position = targetPart.Position,
                                            CFrame = targetPart.CFrame,
                                            HoldDuration = holdDuration
                                        })
                                    end
                                end
                            end
                        end
                    end
                end

                local hrp = getHRP()
                if hrp and #crystals > 1 then
                    local myPos = hrp.Position
                    table.sort(crystals, function(a, b)
                        return (a.Position - myPos).Magnitude < (b.Position - myPos).Magnitude
                    end)
                end
            end)
            return crystals
        end

        local function mineNormalCrystal(crystalData, crystalIndex, totalCrystals)
            local hrp = getHRP()
            if not hrp then return false end
            local prompt = crystalData.Prompt
            local targetPart = crystalData.Part

            if not prompt or not prompt.Parent or not prompt.Enabled or not targetPart or not targetPart.Parent then
                return false
            end

            NotifyInfo("Mining", "Mining crystal " .. crystalIndex .. "/" .. totalCrystals .. "...")

            local targetPos = targetPart.Position
            local standPos = targetPos + Vector3.new(0, 1.2, 3.2)
            local lookCF = CFrame.lookAt(standPos, targetPos)

            TeleportTo(lookCF)
            task.wait(0.2)

            if _G.axeUuid and _G.axeUuid ~= "" and Events.equipItem then
                pcall(function() Events.equipItem:FireServer(_G.axeUuid, "Gears") end)
                task.wait(0.2)
            end

            pcall(function()
                prompt.RequiresLineOfSight = false
                prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance or 10, 35)
            end)

            local holdTime = (prompt.HoldDuration and prompt.HoldDuration > 0) and prompt.HoldDuration or 1.0

            if typeof(fireproximityprompt) == "function" then
                pcall(function() fireproximityprompt(prompt, 0) end)
                pcall(function() fireproximityprompt(prompt, holdTime) end)
                pcall(function() fireproximityprompt(prompt) end)
            end

            pcall(function()
                prompt:InputHoldBegin()
            end)

            local startTime = tick()
            while tick() - startTime < (holdTime + 0.3) do
                if not prompt or not prompt.Parent or not prompt.Enabled then
                    break
                end
                task.wait(0.1)
            end

            pcall(function()
                prompt:InputHoldEnd()
            end)

            if typeof(fireproximityprompt) == "function" and prompt and prompt.Parent and prompt.Enabled then
                pcall(function() fireproximityprompt(prompt) end)
            end

            task.wait(0.6)

            if prompt and prompt.Parent and prompt.Enabled and targetPart and targetPart.Parent then
                if typeof(fireproximityprompt) == "function" then
                    pcall(function() fireproximityprompt(prompt, 0) end)
                    pcall(function() fireproximityprompt(prompt, holdTime) end)
                    pcall(function() fireproximityprompt(prompt) end)
                end
                pcall(function() prompt:InputHoldBegin() end)
                local s2 = tick()
                while tick() - s2 < (holdTime + 0.2) do
                    if not prompt or not prompt.Parent or not prompt.Enabled then break end
                    task.wait(0.1)
                end
                pcall(function() prompt:InputHoldEnd() end)
                task.wait(0.4)
            end

            return true
        end

        local function ensurePickaxeEquipped()
            local lp = Players.LocalPlayer
            local char = lp and lp.Character
            if not char then return false end

            local held = char:FindFirstChildOfClass("Tool")
            if held and (held.Name:lower():find("axe") or held.Name:lower():find("pickaxe") or held.Name:lower():find("drill") or held.Name:lower():find("hammer")) then
                return true
            end

            local bp = lp:FindFirstChild("Backpack")
            if bp then
                for _, t in ipairs(bp:GetChildren()) do
                    if t:IsA("Tool") and (t.Name:lower():find("axe") or t.Name:lower():find("pickaxe") or t.Name:lower():find("drill") or t.Name:lower():find("hammer")) then
                        pcall(function() char.Humanoid:EquipTool(t) end)
                        task.wait(0.1)
                        if char:FindFirstChildOfClass("Tool") then return true end
                    end
                end
            end

            local axeUUID = (_G.veilshardAxeUuid and _G.veilshardAxeUuid ~= "") and _G.veilshardAxeUuid or (_G.axeUuid and _G.axeUuid ~= "" and _G.axeUuid or nil)
            if not axeUUID then
                axeUUID = (getVeilshardAxeUUID and getVeilshardAxeUUID()) or (getAxeUUID and getAxeUUID())
            end

            local equipItem = Events.equipItem or Events.equipItemRemote or GetServerRemote("RF/EquipItem") or GetServerRemote("RE/EquipItem")
            if axeUUID and axeUUID ~= "" and equipItem then
                pcall(function()
                    if equipItem:IsA("RemoteEvent") then
                        equipItem:FireServer(axeUUID, "Gears")
                    elseif equipItem:IsA("RemoteFunction") then
                        equipItem:InvokeServer(axeUUID, "Gears")
                    end
                end)
                task.wait(0.2)
            end

            return true
        end

        local function runCrystalDepthMining(isContinuous)
            if _G.isMining and not isContinuous then return end
            _G.isMining = true

            local hrp = getHRP()
            if not hrp then
                _G.isMining = false
                _G.AutoMining = false
                if Toggle_AutoMiningCrystal and Toggle_AutoMiningCrystal.SetValue then
                    pcall(function() Toggle_AutoMiningCrystal:SetValue(false) end)
                end
                return
            end

            ensurePickaxeEquipped()

            local savedCFrame = hrp.CFrame
            local depthPos = LOCATIONS["Crystal Depth"] or Vector3.new(5504.77, -904.97, 15290.48)
            local hasInitialTeleported = false

            while (isContinuous and _G.AutoMining) or (not isContinuous and _G.isMining) do
                local hrpCurrent = getHRP()
                if not hrpCurrent then task.wait(1); continue end

                if not hasInitialTeleported then
                    hasInitialTeleported = true
                    NotifyInfo("Mining", "Teleporting ke Crystal Depth untuk deteksi awal...")
                    TeleportTo(CFrame.new(depthPos + Vector3.new(0, 5, 0)))
                    task.wait(0.5)
                    ensurePickaxeEquipped()

                    NotifyInfo("Mining", "Menunggu 5 detik deteksi crystal...")
                    local waited = 0
                    while waited < 5 and ((isContinuous and _G.AutoMining) or (not isContinuous and _G.isMining)) do
                        task.wait(0.5)
                        waited = waited + 0.5
                    end
                    if isContinuous and not _G.AutoMining then break end
                    if not isContinuous and not _G.isMining then break end

                    local crystals = getMineableNormalCrystals()
                    if #crystals > 0 then
                        NotifySuccess("Mining", "Ditemukan " .. #crystals .. " crystal! Mulai mining...")
                        for i, crystalData in ipairs(crystals) do
                            if isContinuous and not _G.AutoMining then break end
                            if not isContinuous and not _G.isMining then break end
                            ensurePickaxeEquipped()
                            mineNormalCrystal(crystalData, i, #crystals)
                            task.wait(0.5)
                        end
                    else
                        NotifyWarning("Mining", "Tidak ada crystal saat ini. Kembali ke posisi awal...")
                    end

                    TeleportTo(savedCFrame * CFrame.new(0, 20, 0))
                    task.wait(0.2)
                    TeleportTo(savedCFrame)

                    if not isContinuous then
                        NotifySuccess("Mining", "Selesai 1x putaran mining Crystal Depth!")
                        break
                    else
                        NotifyInfo("Mining", "Kembali ke posisi semula. Lanjut scan berkala di tempat...")
                    end
                else

                    local crystals = getMineableNormalCrystals()
                    if #crystals > 0 then
                        NotifySuccess("Mining", "Crystal baru terdeteksi (" .. #crystals .. ")! Teleporting ke Crystal Depth...")
                        TeleportTo(CFrame.new(depthPos + Vector3.new(0, 5, 0)))
                        task.wait(0.5)
                        ensurePickaxeEquipped()

                        for i, crystalData in ipairs(crystals) do
                            if not _G.AutoMining then break end
                            ensurePickaxeEquipped()
                            mineNormalCrystal(crystalData, i, #crystals)
                            task.wait(0.5)
                        end

                        TeleportTo(savedCFrame * CFrame.new(0, 20, 0))
                        task.wait(0.2)
                        TeleportTo(savedCFrame)
                        NotifySuccess("Mining", "Mining selesai! Kembali ke posisi semula & lanjut scan di tempat...")
                    end

                    local delayCount = 0
                    while delayCount < 5 and _G.AutoMining do
                        task.wait(1)
                        delayCount = delayCount + 1
                    end
                end
            end

            _G.isMining = false
            _G.AutoMining = false
            if Toggle_AutoMiningCrystal and Toggle_AutoMiningCrystal.SetValue then
                pcall(function() Toggle_AutoMiningCrystal:SetValue(false) end)
            end
        end

        Section_MainTab_9:AddButton({
            Title = "Mine Crystal",
            Description = "Scan crystal mineable, hold ProximityPrompt, dan kembali ke posisi semula",
            Callback = function()
                task.spawn(function()
                    runCrystalDepthMining(false)
                end)
            end
        })

        Toggle_AutoMiningCrystal = Section_MainTab_9:AddToggle("Toggle_AutoMiningCrystal", {
            Title = "Auto Mine Crystal",
            Description = "Aktifkan untuk 1x mining semua crystal di Crystal Depth lalu otomatis mati",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                _G.AutoMining = state
                if state then
                    if _G.AutoMiningThread then
                        pcall(function() task.cancel(_G.AutoMiningThread) end)
                        _G.AutoMiningThread = nil
                    end
                    _G.AutoMiningThread = task.spawn(function()
                        runCrystalDepthMining(true)
                        _G.AutoMiningThread = nil
                    end)
                else
                    _G.isMining = false
                    if _G.AutoMiningThread then
                        pcall(function() task.cancel(_G.AutoMiningThread) end)
                        _G.AutoMiningThread = nil
                    end
                    NotifyInfo("Mining", "Auto mining dihentikan.")
                end
            end
        })

        local Section_MainTab_10 = MainTab:AddSection("Veilshard Mining", "rbxassetid://10723376114")

        _G.veilshardAxeUuid = _G.veilshardAxeUuid or ""
        _G.VeilshardMiningActive = false
        _G.VeilshardMiningThread = nil

        local function getVeilshardAxeUUID()
            local replion = GetPlayerDataReplion()
            local inv = replion and replion:GetExpect("Inventory")
            if inv and inv.Items then
                for _, item in pairs(inv.Items) do
                    local itemData = ItemUtility and ItemUtility:GetItemData(item.Id)
                    if itemData and itemData.Data and (itemData.Data.Name:match("Axe") or itemData.Data.Name:match("Pickaxe")) then
                        _G.veilshardAxeUuid = item.UUID
                        return item.UUID
                    end
                end
            end
            return nil
        end

        local function getMineableVeilshardCrystals()
            local crystals = {}
            pcall(function()
                local lavaBasin = workspace:FindFirstChild("Islands")
                if not lavaBasin then return end
                lavaBasin = lavaBasin:FindFirstChild("Lava Basin")
                if not lavaBasin then return end
                local crystalsFolder = lavaBasin:FindFirstChild("Crystals")
                if not crystalsFolder then return end
                for _, crystal in ipairs(crystalsFolder:GetChildren()) do
                    if crystal:IsA("Model") and crystal.Name == "Crystal" then
                        local isMineable = false
                        for _, child in ipairs(crystal:GetDescendants()) do
                            if child:IsA("BasePart") then
                                local color = child.Color
                                if color.R > 0.4 and color.B > 0.5 and color.G < 0.3 then
                                    isMineable = true
                                    break
                                end
                                if child:FindFirstChild("Mineable") or child:GetAttribute("Mineable") == true then
                                    isMineable = true
                                    break
                                end
                            end
                        end

                        if not isMineable then
                            for _, child in ipairs(crystal:GetDescendants()) do
                                if child:IsA("ProximityPrompt") and child.Enabled then
                                    isMineable = true
                                    break
                                elseif child:IsA("ClickDetector") then
                                    isMineable = true
                                    break
                                end
                            end
                        end
                        if isMineable then
                            local primaryPart = crystal.PrimaryPart or crystal:FindFirstChildWhichIsA("BasePart")
                            if primaryPart then
                                table.insert(crystals, {
                                    Model = crystal,
                                    Position = primaryPart.Position,
                                    CFrame = primaryPart.CFrame
                                })
                            end
                        end
                    end
                end
            end)
            return crystals
        end

        local function mineVeilshardCrystal(crystalData, crystalIndex, totalCrystals)
            local hrp = getHRP()
            if not hrp then return false end

            NotifyInfo("Veilshard", "Teleporting to crystal " .. crystalIndex .. "/" .. totalCrystals .. "...")

            local highTarget = crystalData.CFrame * CFrame.new(0, 12, 0)
            TeleportTo(highTarget)
            task.wait(0.2)

            local mineTarget = crystalData.CFrame * CFrame.new(0, 4, 0)
            TeleportTo(mineTarget)
            task.wait(0.2)

            ensurePickaxeEquipped()

            pcall(function()
                for _, child in ipairs(crystalData.Model:GetDescendants()) do
                    if child:IsA("ClickDetector") and typeof(fireclickdetector) == "function" then
                        pcall(function() fireclickdetector(child) end)
                    elseif child:IsA("ProximityPrompt") and typeof(fireproximityprompt) == "function" then
                        pcall(function() fireproximityprompt(child) end)
                    end
                end
            end)
            task.wait(1.2)
            return true
        end

        local function runVeilshardMining(isContinuous)
            local hrp = getHRP()
            if not hrp then return end

            ensurePickaxeEquipped()

            local savedCFrame = hrp.CFrame
            local lavaBasinPos = CFrame.new(950.876, 85.282, -10199.427)
            local hasInitialTeleported = false

            while (isContinuous and _G.VeilshardMiningActive) or (not isContinuous and _G.isVeilshardMining) do
                local hrpCurrent = getHRP()
                if not hrpCurrent then task.wait(1); continue end

                if not hasInitialTeleported then
                    hasInitialTeleported = true
                    NotifyInfo("Veilshard", "Teleporting ke Lava Basin untuk deteksi awal...")
                    TeleportTo(CFrame.new(950.876, 140, -10199.427))
                    task.wait(0.2)
                    TeleportTo(lavaBasinPos)
                    task.wait(0.5)
                    ensurePickaxeEquipped()

                    NotifyInfo("Veilshard", "Menunggu 5 detik deteksi crystal...")
                    local waited = 0
                    while waited < 5 and ((isContinuous and _G.VeilshardMiningActive) or (not isContinuous and _G.isVeilshardMining)) do
                        task.wait(0.5)
                        waited = waited + 0.5
                    end
                    if isContinuous and not _G.VeilshardMiningActive then break end
                    if not isContinuous and not _G.isVeilshardMining then break end

                    local crystals = getMineableVeilshardCrystals()
                    if #crystals > 0 then
                        NotifySuccess("Veilshard", "Ditemukan " .. #crystals .. " crystal! Mulai mining...")
                        for i, crystalData in ipairs(crystals) do
                            if isContinuous and not _G.VeilshardMiningActive then break end
                            if not isContinuous and not _G.isVeilshardMining then break end
                            ensurePickaxeEquipped()
                            mineVeilshardCrystal(crystalData, i, #crystals)
                            if i < #crystals then
                                NotifyInfo("Veilshard", "Cooldown 11 detik...")
                                task.wait(11)
                            end
                        end
                    else
                        NotifyWarning("Veilshard", "Tidak ada crystal saat ini. Kembali ke posisi awal...")
                    end

                    TeleportTo(savedCFrame * CFrame.new(0, 50, 0))
                    task.wait(0.2)
                    TeleportTo(savedCFrame)

                    if not isContinuous then
                        NotifySuccess("Veilshard", "Selesai 1x putaran mining Veilshard!")
                        break
                    else
                        NotifyInfo("Veilshard", "Kembali ke posisi semula. Lanjut scan berkala di tempat...")
                    end
                else

                    local crystals = getMineableVeilshardCrystals()
                    if #crystals > 0 then
                        NotifySuccess("Veilshard", "Veilshard crystal terdeteksi (" .. #crystals .. ")! Teleporting ke Lava Basin...")
                        TeleportTo(CFrame.new(950.876, 140, -10199.427))
                        task.wait(0.2)
                        TeleportTo(lavaBasinPos)
                        task.wait(0.5)
                        ensurePickaxeEquipped()

                        for i, crystalData in ipairs(crystals) do
                            if not _G.VeilshardMiningActive then break end
                            ensurePickaxeEquipped()
                            mineVeilshardCrystal(crystalData, i, #crystals)
                            if i < #crystals then
                                NotifyInfo("Veilshard", "Cooldown 11 detik...")
                                task.wait(11)
                            end
                        end

                        TeleportTo(savedCFrame * CFrame.new(0, 50, 0))
                        task.wait(0.2)
                        TeleportTo(savedCFrame)
                        NotifySuccess("Veilshard", "Mining selesai! Kembali ke posisi semula & lanjut scan di tempat...")
                    end

                    local delayCount = 0
                    while delayCount < 5 and _G.VeilshardMiningActive do
                        task.wait(1)
                        delayCount = delayCount + 1
                    end
                end
            end

            _G.isVeilshardMining = false
            _G.VeilshardMiningActive = false
        end

        Section_MainTab_10:AddButton({
            Title = "Mine Veilshard",
            Description = "Teleport ke Lava Basin & mining semua crystal Anti-Detect",
            Callback = function()
                _G.isVeilshardMining = true
                task.spawn(function()
                    runVeilshardMining(false)
                end)
            end
        })

        Section_MainTab_10:AddToggle("Toggle_AutoMineVeilshard", {
            Title = "Auto Mine Veilshard",
            Description = "Otomatis teleport ke Lava Basin & mining crystal Anti-Detect loop",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                _G.VeilshardMiningActive = state
                if state then
                    if _G.VeilshardMiningThread then
                        pcall(function() task.cancel(_G.VeilshardMiningThread) end)
                        _G.VeilshardMiningThread = nil
                    end
                    _G.VeilshardMiningThread = task.spawn(function()
                        runVeilshardMining(true)
                        _G.VeilshardMiningThread = nil
                    end)
                    NotifySuccess("Veilshard", "Auto mining aktif! Anti-Detect Teleport Mode.")
                else
                    _G.isVeilshardMining = false
                    if _G.VeilshardMiningThread then
                        pcall(function() task.cancel(_G.VeilshardMiningThread) end)
                        _G.VeilshardMiningThread = nil
                    end
                    NotifyInfo("Veilshard", "Auto mining dihentikan.")
                end
            end
        })

        _G.QH_TreasureHopActive = false
        local function CheckAndHopForTreasure()
            if not _G.QH_TreasureHopActive then return end

            local wreckage = workspace:FindFirstChild("Sunken Wreckage")
            if wreckage then
                NotifySuccess("Treasure Hop", "FOUND! Treasure Hunt event detected in this server!")
                _G.QH_TreasureHopActive = false
                return
            end

            NotifyWarning("Treasure Hop", "No Treasure Hunt here. Hopping to next server...")
            task.wait(2)

            local PlaceID = game.PlaceId
            local AllIDs = {}
            local foundAnything = ""

            local function TPReturner()
                local Site
                if foundAnything == "" then
                    Site = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. PlaceID .. '/servers/Public?sortOrder=Asc&limit=100'))
                else
                    Site = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. PlaceID .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. foundAnything))
                end

                if Site.nextPageCursor and Site.nextPageCursor ~= "null" and Site.nextPageCursor ~= nil then
                    foundAnything = Site.nextPageCursor
                end

                for _, server in pairs(Site.data) do
                    local possible = true
                    local ID = tostring(server.id)
                    if tonumber(server.maxPlayers) > tonumber(server.playing) then
                        for _, Existing in pairs(AllIDs) do
                            if ID == tostring(Existing) then
                                possible = false
                            end
                        end
                        if possible then
                            table.insert(AllIDs, ID)
                            task.wait()
                            pcall(function()
                                game:GetService("TeleportService"):TeleportToPlaceInstance(PlaceID, ID, LocalPlayer)
                            end)
                            task.wait(4)
                        end
                    end
                end
            end

            while _G.QH_TreasureHopActive do
                pcall(TPReturner)
                task.wait(1)
            end
        end

        local function StartAutoHopForTreasure()
            _G.QH_TreasureHopActive = true
            task.spawn(CheckAndHopForTreasure)
        end

        local function StopAutoHopForTreasure()
            _G.QH_TreasureHopActive = false
            NotifyWarning("Treasure Hop", "Auto-hop disabled.")
        end

        do
            local TH = {
                Active = false,
                Thread = nil,
                IsRunning = false,
                LastPosition = nil,
                ScanInterval = 2,
                Debug = true,
            }

            local function thPrint(msg)
                if TH.Debug then
                    print("[QH-Treasure] " .. tostring(msg))
                end
            end

            local function thNotify(title, msg, kind)
                local ok, _ = pcall(function()
                    if kind == "success" and NotifySuccess then
                        NotifySuccess(title, msg)
                    elseif kind == "warn" and NotifyWarning then
                        NotifyWarning(title, msg)
                    elseif kind == "error" and NotifyError then
                        NotifyError(title, msg)
                    elseif kind == "info" and NotifyInfo then
                        NotifyInfo(title, msg)
                    end
                end)
                if not ok then
                    thPrint("[" .. (kind or "?") .. "] " .. title .. ": " .. msg)
                end
            end

            local function safeGetHRP()
                if typeof(getHRP) == "function" then
                    local ok, hrp = pcall(getHRP)
                    if ok and hrp then return hrp end
                end
                local ok, lp = pcall(function() return game:GetService("Players").LocalPlayer end)
                if not ok or not lp then return nil end
                local ok2, char = pcall(function() return lp.Character end)
                if not ok2 or not char then return nil end
                local ok3, hrp = pcall(function() return char:FindFirstChild("HumanoidRootPart") end)
                if ok3 and hrp then return hrp end
                return nil
            end

            local function findWreckage()
                local ok, result = pcall(function()
                    return workspace:FindFirstChild("Sunken Wreckage")
                end)
                if ok then return result end
                return nil
            end

            local function getChest(wreckage)
                if not wreckage then return nil end
                local ok, descs = pcall(function()
                    return wreckage:GetDescendants()
                end)
                if not ok or not descs then return nil end

                local bestChest = nil
                local bestDist = math.huge
                local hrp = safeGetHRP()
                local playerPos = hrp and hrp.Position or Vector3.new()

                for _, obj in ipairs(descs) do
                    local ok2, name = pcall(function() return obj.Name end)
                    if not ok2 or not name then continue end

                    local nameLower = string.lower(name)
                    local isChestName = string.find(nameLower, "chest") or string.find(nameLower, "treasure")
                        or string.find(nameLower, "loot") or string.find(nameLower, "reward") or string.find(nameLower, "peti")
                        or string.find(nameLower, "harta") or string.find(nameLower, "box")

                    local prompt = nil
                    local click = nil
                    local targetObj = obj

                    pcall(function()
                        if obj:IsA("ProximityPrompt") then prompt = obj; targetObj = obj.Parent end
                        if obj:IsA("ClickDetector") then click = obj; targetObj = obj.Parent end
                    end)

                    if not prompt and not click then
                        pcall(function()
                            for _, d in ipairs(obj:GetDescendants()) do
                                if d:IsA("ProximityPrompt") then prompt = d; break end
                                if d:IsA("ClickDetector") then click = d; break end
                            end
                        end)
                    end

                    local isInteractable = (prompt ~= nil) or (click ~= nil)

                    if isChestName or isInteractable then
                        local cf = nil
                        local partPos = nil
                        pcall(function()
                            if targetObj:IsA("BasePart") then
                                cf = targetObj.CFrame
                                partPos = targetObj.Position
                            elseif targetObj.PrimaryPart then
                                cf = targetObj.PrimaryPart.CFrame
                                partPos = targetObj.PrimaryPart.Position
                            else
                                local part = targetObj:FindFirstChildWhichIsA("BasePart")
                                if part then cf = part.CFrame; partPos = part.Position end
                            end
                        end)

                        if cf and partPos then
                            local dist = (partPos - playerPos).Magnitude
                            if isInteractable and dist < bestDist then
                                bestDist = dist
                                bestChest = {
                                    Object = targetObj,
                                    CFrame = cf,
                                    Prompt = prompt,
                                    Click = click,
                                }
                            end
                        end
                    end
                end
                return bestChest
            end

            local function lootChestDirect(chest, savedPos)
                local hrp = safeGetHRP()
                if not hrp or not chest then return false end

                local chestPart = nil
                pcall(function()
                    if chest.Object:IsA("BasePart") then
                        chestPart = chest.Object
                    elseif chest.Object.PrimaryPart then
                        chestPart = chest.Object.PrimaryPart
                    else
                        chestPart = chest.Object:FindFirstChildWhichIsA("BasePart")
                    end
                end)

                if not chestPart then return false end

                local targetPos = chestPart.Position + Vector3.new(0, 1.5, 2.5)
                local targetCF = CFrame.lookAt(targetPos, chestPart.Position)

                local ok = TeleportTo(targetCF)
                if not ok then
                    pcall(function() hrp.CFrame = targetCF end)
                end
                task.wait(0.35)

                local opened = false

                if chest.Prompt and chest.Prompt.Parent then
                    pcall(function()
                        chest.Prompt.RequiresLineOfSight = false
                        chest.Prompt.MaxActivationDistance = math.max(chest.Prompt.MaxActivationDistance or 10, 35)
                    end)

                    local holdTime = (chest.Prompt.HoldDuration and chest.Prompt.HoldDuration > 0) and chest.Prompt.HoldDuration or 0.7

                    if typeof(fireproximityprompt) == "function" then
                        pcall(function() fireproximityprompt(chest.Prompt, 0) end)
                        pcall(function() fireproximityprompt(chest.Prompt, holdTime) end)
                        pcall(function() fireproximityprompt(chest.Prompt) end)
                    end

                    pcall(function()
                        chest.Prompt:InputHoldBegin()
                    end)

                    local startTime = tick()
                    while tick() - startTime < (holdTime + 0.25) do
                        if not chest.Prompt or not chest.Prompt.Parent or not chest.Prompt.Enabled then
                            break
                        end
                        task.wait(0.1)
                    end

                    pcall(function()
                        chest.Prompt:InputHoldEnd()
                    end)

                    if typeof(fireproximityprompt) == "function" and chest.Prompt and chest.Prompt.Parent and chest.Prompt.Enabled then
                        pcall(function() fireproximityprompt(chest.Prompt) end)
                    end

                    opened = true
                end

                if not opened and chest.Click and chest.Click.Parent then
                    pcall(function()
                        if typeof(fireclickdetector) == "function" then
                            fireclickdetector(chest.Click)
                        else
                            chest.Click:MouseClick()
                        end
                        opened = true
                    end)
                end

                thNotify("Treasure", "Peti diklaim! Menunggu 4 detik...", "info")
                task.wait(4)

                if savedPos then
                    thNotify("Treasure", "Kembali ke posisi semula...", "info")
                    local hrp2 = safeGetHRP()
                    if hrp2 then
                        local ok2 = TeleportTo(savedPos * CFrame.new(0, 10, 0))
                        if not ok2 then pcall(function() hrp2.CFrame = savedPos end) end
                        task.wait(0.2)
                        TeleportTo(savedPos)
                    end
                end

                return opened
            end

            local function runHunt()
                if TH.IsRunning then return end
                TH.IsRunning = true

                TH.Thread = task.spawn(function()
                    while TH.Active do
                        local ok, err = pcall(function()
                            local hrp = safeGetHRP()
                            if hrp then
                                TH.LastPosition = hrp.CFrame
                            end

                            local wreckage = findWreckage()
                            if not wreckage then
                                thPrint("Menunggu Sunken Wreckage...")
                                task.wait(TH.ScanInterval)
                                return
                            end

                            local chest = getChest(wreckage)
                            if not chest then
                                thNotify("Treasure", "Wreckage kosong / peti sudah diambil. Scan ulang...", "warn")
                                task.wait(TH.ScanInterval)
                                return
                            end

                            local chestValid = false
                            pcall(function()
                                if chest.Prompt and chest.Prompt.Parent and chest.Prompt.Enabled then
                                    chestValid = true
                                elseif chest.Click and chest.Click.Parent then
                                    chestValid = true
                                end
                            end)
                            if not chestValid then
                                thNotify("Treasure", "Peti sudah tidak aktif. Scan ulang...", "warn")
                                task.wait(TH.ScanInterval)
                                return
                            end

                            thNotify("Treasure", "Peti ditemukan! Teleport ke peti...", "success")

                            local savedPos = TH.LastPosition
                            local opened = lootChestDirect(chest, savedPos)

                            if opened then
                                thNotify("Treasure", "Peti berhasil di-loot & kembali ke posisi semula!", "success")
                                task.wait(5)
                            else
                                thNotify("Treasure", "Gagal loot peti", "warn")
                                task.wait(3)
                            end

                            TH.LastPosition = nil
                            task.wait(3)
                        end)

                        if not ok then
                            warn("[QH-Treasure] ERROR: " .. tostring(err))
                            thNotify("Treasure", "Error: " .. tostring(err):sub(1, 50), "error")
                            task.wait(3)
                        end
                    end

                    TH.IsRunning = false
                    thNotify("Treasure", "Auto Treasure Hunt dihentikan.", "info")
                end)
            end

            local function stopHunt()
                TH.Active = false
                if TH.Thread then
                    pcall(function()
                        if typeof(task.cancel) == "function" then
                            task.cancel(TH.Thread)
                        end
                    end)
                    TH.Thread = nil
                end

                local hrp = safeGetHRP()
                if hrp then
                    pcall(function() hrp.Anchored = false end)
                end
                TH.IsRunning = false
            end

            local Section_MainTab_11 = MainTab:AddSection("Auto Treasure Hunt", "rbxassetid://10723376114")

            Section_MainTab_11:AddToggle("Toggle_AutoTreasureHunt", {
                Title = "Auto Treasure Hunt",
                Description = "Auto scan Sunken Wreckage, teleport langsung ke peti, tunggu 4 detik, dan kembali",
                Default = false,
                Callback = function(val)
                    if not _uiReady then return end
                    TH.Active = val
                    if val then
                        runHunt()
                        thNotify("Treasure", "Auto aktif! Scanning...", "success")
                    else
                        stopHunt()
                        thNotify("Treasure", "Dimatikan.", "warn")
                    end
                end
            })

            Section_MainTab_11:AddButton({
                Title = "Loot Treasure",
                Description = "Teleport langsung 1x ke peti Sunken Wreckage, tunggu 4 detik, lalu kembali",
                Callback = function()
                    task.spawn(function()
                        local hrp = safeGetHRP()
                        local savedPos = hrp and hrp.CFrame or nil

                        local wreckage = findWreckage()
                        if not wreckage then
                            thNotify("Treasure", "Sunken Wreckage tidak ada di server ini!", "warn")
                            return
                        end
                        local chest = getChest(wreckage)
                        if not chest then
                            thNotify("Treasure", "Peti tidak ditemukan atau sudah diambil!", "warn")
                            return
                        end

                        thNotify("Treasure", "Teleport langsung ke peti...", "info")
                        local ok = lootChestDirect(chest, savedPos)
                        if ok then
                            thNotify("Treasure", "Manual loot selesai & kembali ke posisi semula!", "success")
                        end
                    end)
                end
            })

            Section_MainTab_11:AddToggle("Toggle_AutoHopServerTreasureHunt", {
                Title = "Auto Hop Treasure",
                Description = "Hop server terus sampai ketemu event Treasure Hunt Sunken Wreckage",
                Default = false,
                Callback = function(val)
                    if not _uiReady then return end
                    if val then
                        StartAutoHopForTreasure()
                        NotifySuccess("Treasure Hop", "Auto-hop aktif! Mencari server dengan Treasure Hunt...")
                    else
                        StopAutoHopForTreasure()
                    end
                end
            })

            Section_MainTab_11:AddButton({
                Title = "Server Hop",
                Description = "Hop ke server lain & cek apakah ada Treasure Hunt",
                Callback = function()
                    NotifyInfo("Treasure Hop", "Hopping server...")
                    StartAutoHopForTreasure()
                end
            })
        end

        local Section_MainTab_12 = MainTab:AddSection("Totem Controls", "rbxassetid://10723376114")

        local totemData = {
            ["Pilih Totem"] = 0,
            ["Luck Totem"] = 1,
            ["Mutation Totem"] = 2,
            ["Shiny Totem"] = 3,
            ["Super Love Totem"] = 4,
            ["Love Totem"] = 5,
            ["Super Easter Totem"] = 6,
            ["Easter Totem"] = 7,
            ["Noob Totem"] = 8,
            ["Abyssal Totem"] = 9,
            ["Cosmic Totem"] = 10,
            ["Super Cosmic Totem"] = 11,
            ["Arcadia Totem"] = 12,
            ["Tombstone Totem"] = 13,
            ["Golden Crew Totem"] = 14,
            ["Skyforge Totem"] = 15,
            ["Noble Fern Totem"] = 16
        }
        local totemValues = {
            "Pilih Totem",
            "Luck Totem",
            "Mutation Totem",
            "Shiny Totem",
            "Super Love Totem",
            "Love Totem",
            "Super Easter Totem",
            "Easter Totem",
            "Noob Totem",
            "Abyssal Totem",
            "Cosmic Totem",
            "Super Cosmic Totem",
            "Arcadia Totem",
            "Tombstone Totem",
            "Golden Crew Totem",
            "Skyforge Totem",
            "Noble Fern Totem"
        }
        Section_MainTab_12:AddDropdown("Dropdown_ChooseTotem", {
            Title = "Choose Totem",
            Values = totemValues,
            Default = totemValues[1],
            Callback = function(val)
                Config.SelectedTotemID = totemData[val] or 0
                Config.SelectedTotemName = val
                NotifyInfo("Totem", "Totem dipilih: " .. val)
            end,
            Multi = false
        })

        Section_MainTab_12:AddToggle("Toggle_AutoSpawnTotem", {
            Title = "Auto Spawn Totem",
            Description = "Spawn otomatis dengan cooldown 1 jam",
            Default = false,
            Callback = function(Value)
                if not _uiReady then return end
                Config.AutoTotem = Value
                if Value then
                    Tasks.totemTask = task.spawn(function()
                        while Config.AutoTotem do
                            pcall(function()
                                if not Events.SpawnTotem then
                                    Events.SpawnTotem = GetServerRemote("RE/SpawnTotem") or GetServerRemote("SpawnTotem")
                                end
                                local totemUUID = nil
                                pcall(function()
                                    local replion = GetPlayerDataReplion()
                                    local inv = replion and replion:GetExpect("Inventory")
                                    if inv and inv.Totems then
                                        for _, item in ipairs(inv.Totems) do
                                            if Config.SelectedTotemID == 0 or tonumber(item.Id) == Config.SelectedTotemID then
                                                totemUUID = item.UUID
                                                break
                                            end
                                        end
                                    end
                                end)
                                if totemUUID and Events.SpawnTotem then
                                    pcall(function() Events.SpawnTotem:FireServer(totemUUID) end)
                                    NotifySuccess("Totem", "Totem berhasil di-spawn!")
                                    task.wait(3)
                                    equipRod()
                                else
                                    if Config.SelectedTotemID ~= 0 then
                                        local totemName = Config.SelectedTotemName or "Totem"
                                        NotifyWarning("Totem", totemName .. " tidak ditemukan di inventory!")
                                    end
                                end
                            end)
                            task.wait(3600)
                        end
                    end)
                else
                    if Tasks.totemTask then pcall(function() task.cancel(Tasks.totemTask) end) end
                end
            end
        })

        local Section_MainTab_13 = MainTab:AddSection("Auto Mix 3 Totem", "rbxassetid://10723376114")

        local _mixTotemBaseplates = {}
        local MIN_MIX_TOTEM_RADIUS = 78

        local function ClearMixTotemBaseplates()
            for _, bp in ipairs(_mixTotemBaseplates) do
                pcall(function() if bp and bp.Parent then bp:Destroy() end end)
            end
            _mixTotemBaseplates = {}
        end

        local function GetMixTotemSpots(startCFrame)
            local radius = MIN_MIX_TOTEM_RADIUS
            local forward = startCFrame.LookVector
            local right = startCFrame.RightVector
            local origin = startCFrame.Position

            local spot1 = CFrame.new(origin + forward * radius)
            local spot2 = CFrame.new(origin - forward * (radius * 0.5) + right * (radius * 0.866))
            local spot3 = CFrame.new(origin - forward * (radius * 0.5) - right * (radius * 0.866))

            return {
                spot1,
                spot2,
                spot3
            }
        end

        local function MixTotemSmoothFly(targetCF, duration)
            return TeleportTo(targetCF)
        end

        local function DropTotemAtPosition(totemUUID, targetCFrame, index)
            local hrp = getHRP()
            if not hrp then return false end

            local baseplate = Instance.new("Part")
            baseplate.Name = "QH_MixTotemBaseplate_" .. tostring(index)
            baseplate.Size = Vector3.new(14, 0.5, 14)
            baseplate.CFrame = targetCFrame * CFrame.new(0, -2.5, 0)
            baseplate.Anchored = true
            baseplate.Transparency = 1
            baseplate.CanCollide = true
            baseplate.CanTouch = false
            baseplate.CastShadow = false
            baseplate.Parent = Workspace
            table.insert(_mixTotemBaseplates, baseplate)

            local flyTarget = targetCFrame * CFrame.new(0, 0.5, 0)
            TeleportTo(flyTarget)
            task.wait(0.1)

            local movedHrp = getHRP()
            if movedHrp then
                pcall(function()
                    movedHrp.AssemblyLinearVelocity = Vector3.zero
                    movedHrp.AssemblyAngularVelocity = Vector3.zero
                end)
            end

            pcall(function()
                if not Events.SpawnTotem then
                    Events.SpawnTotem = GetServerRemote("RE/SpawnTotem") or GetServerRemote("SpawnTotem")
                end
                if Events.SpawnTotem then
                    Events.SpawnTotem:FireServer(totemUUID)
                elseif Events.equipItemRemote then
                    Events.equipItemRemote:FireServer(totemUUID, "Totems")
                end
            end)
            task.wait(0.3)

            pcall(function()
                if Events.equipToolRemote then
                    Events.equipToolRemote:FireServer(1)
                elseif Events.equip then
                    CallRemote(Events.equip, 1)
                end
            end)
            task.wait(0.15)

            pcall(function()
                if Events.unequip then
                    Events.unequip:FireServer()
                end
            end)
            task.wait(0.1)

            pcall(function()
                local RE_Unequip = GetServerRemote("RE/UnequipToolFromHotbar")
                if RE_Unequip then
                    RE_Unequip:FireServer()
                end
            end)
            task.wait(0.1)

            return true
        end

        Section_MainTab_13:AddToggle("Toggle_AutoMix3TotemBETA", {
            Title = "Auto Mix 3 Totem",
            Description = "Fast Teleport -> Pasang 3 totem minimal jarak -> Kembali ke posisi awal",
            Default = false,
            Callback = function(v)
                if not _uiReady then return end
                Config.AutoMixTotem = v
                if v then
                    Tasks.mixTotemThread = task.spawn(function()
                        local MIX_CONFIG = {
                            { name = "Shiny Totem", id = 3 },
                            { name = "Luck Totem", id = 1 },
                            { name = "Mutation Totem", id = 2 }
                        }

                        while Config.AutoMixTotem do
                            local hrp = getHRP()
                            if not hrp then task.wait(5); continue end

                            local startCFrame = hrp.CFrame
                            local RITUAL_SPOTS = GetMixTotemSpots(startCFrame)

                            NotifyInfo("Mix Totem", "Memulai ritual 3 totem (Fast Teleport)...")
                            ClearMixTotemBaseplates()

                            for i, config in ipairs(MIX_CONFIG) do
                                if not Config.AutoMixTotem then break end

                                local uuid = nil
                                pcall(function()
                                    local replion = GetPlayerDataReplion()
                                    if not replion then return end
                                    local inv = replion:GetExpect("Inventory")
                                    if not inv or not inv.Totems then return end
                                    for _, item in ipairs(inv.Totems) do
                                        if tonumber(item.Id) == config.id then
                                            uuid = item.UUID
                                            break
                                        end
                                    end
                                end)

                                if not uuid then
                                    NotifyError("Mix Totem", config.name .. " tidak ditemukan di inventory!")
                                    task.wait(2)
                                    continue
                                end

                                NotifyInfo("Mix Totem", "Memasang " .. config.name .. " di titik " .. i .. "/3...")

                                local success = DropTotemAtPosition(uuid, RITUAL_SPOTS[i], i)
                                if success then
                                    NotifySuccess("Mix Totem", config.name .. " berhasil dipasang!")
                                else
                                    NotifyError("Mix Totem", "Gagal pasang " .. config.name)
                                end

                                task.wait(1)
                            end

                            if Config.AutoMixTotem then
                                NotifyInfo("Mix Totem", "Kembali ke posisi awal...")
                                TeleportTo(startCFrame)
                                ClearMixTotemBaseplates()
                                _G.Noclip = false
                                RestoreCharacterCollision(LocalPlayer.Character)
                                equipRod()
                                NotifySuccess("Mix Totem", "Ritual selesai! Cooldown 1 jam")
                                task.wait(3600)
                            end
                        end
                    end)
                else
                    if Tasks.mixTotemThread then pcall(function() task.cancel(Tasks.mixTotemThread) end) end
                    _G.Noclip = false
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        LocalPlayer.Character.HumanoidRootPart.Anchored = false
                        LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                    end
                    ClearMixTotemBaseplates()
                    RestoreCharacterCollision(LocalPlayer.Character)
                    NotifyWarning("Mix Totem", "Auto Mix dihentikan.")
                end
            end
        })

        local Section_MainTab_AutoFav = MainTab:AddSection("Auto Favorite", "rbxassetid://10723376114")
        local rarityValues = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "SECRET"}
        Section_MainTab_AutoFav:AddDropdown("MultiDropdown_FilterRarity", { Title = "Filter Rarity", Values = rarityValues, Default = {},  Callback = function(val) Config.SelectedRarities = {}; for k, v in pairs(val or {}) do if v then table.insert(Config.SelectedRarities, typeof(k) == "string" and k or tostring(k)) end end end, Multi = true })
        local mutationValues = {"Galaxy", "Corrupt", "Gemstone", "Fairy Dust", "Midnight", "Color Burn", "Holographic", "Ghostly", "Abyssal", "Radiant", "Translucent", "Neon", "Electric", "Dark", "Holy", "Frozen", "Amber", "Radioactive", "Festive", "Gold", "Diamond", "Albino"}
        Section_MainTab_AutoFav:AddDropdown("MultiDropdown_FilterMutation", { Title = "Filter Mutation", Values = mutationValues, Default = {},  Callback = function(val) Config.SelectedMutations = {}; for k, v in pairs(val or {}) do if v then table.insert(Config.SelectedMutations, typeof(k) == "string" and k or tostring(k)) end end end, Multi = true })
        Section_MainTab_AutoFav:AddToggle("Toggle_AutoFavorite", {
            Title = "Auto Favorite", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                Config.AutoFavoriteState = val
                if val then Tasks.AutoFavoriteThread = task.spawn(function() while Config.AutoFavoriteState do RunAutoFavLoop(false); task.wait(5) end end)
                else if Tasks.AutoFavoriteThread then pcall(function() task.cancel(Tasks.AutoFavoriteThread) end) end end
            end
        })
        Section_MainTab_AutoFav:AddToggle("Toggle_AutoUnfavorite", {
            Title = "Auto Unfavorite", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                Config.AutoUnfavoriteState = val
                if val then Tasks.AutoUnfavoriteThread = task.spawn(function() while Config.AutoUnfavoriteState do RunAutoFavLoop(true); task.wait(5) end end)
                else if Tasks.AutoUnfavoriteThread then pcall(function() task.cancel(Tasks.AutoUnfavoriteThread) end) end end
            end
        })
end)
end

if FlyTab then
    pcall(function()
        local Section_FlyTab_1 = FlyTab:AddSection("Map Locations", "rbxassetid://10734886004")
        local locationNames = {}; for name in pairs(LOCATIONS) do table.insert(locationNames, name) end; table.sort(locationNames)
        local selectedLocation = locationNames[1]
        local locationValues = locationNames
        Section_FlyTab_1:AddDropdown("Dropdown_PilihLokasi", { Title = "Select Location", Values = locationValues, Default = locationValues[1],  Callback = function(val) selectedLocation = val end, Multi = false })
        Section_FlyTab_1:AddButton({ Title = "Teleport", Callback = function()
            if selectedLocation and LOCATIONS[selectedLocation] then teleportTo(selectedLocation); NotifySuccess("Teleport", "Teleported to " .. selectedLocation .. "!")
            else NotifyError("Teleport", "Lokasi tidak ditemukan!") end
        end })
        local Section_FlyTab_2 = FlyTab:AddSection("Player Teleport", "rbxassetid://10734886004")
        local selectedPlayerTP = nil
        local playerDropdownRef = nil
        local currentMap = {}

        local function getPlayerList()
            local list = {}
            local map = {}
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer then
                    local label = p.DisplayName .. " (@" .. p.Name .. ")"
                    table.insert(list, label)
                    map[label] = p
                    map[p.Name] = p
                    map[p.DisplayName] = p
                end
            end
            table.sort(list)
            if #list == 0 then
                table.insert(list, "Tidak ada player lain")
            end
            return list, map
        end

        local currentList
        currentList, currentMap = getPlayerList()
        selectedPlayerTP = currentList[1]

        local function refreshPlayerDropdown()
            local newList, newMap = getPlayerList()
            currentList = newList
            currentMap = newMap
            if playerDropdownRef and playerDropdownRef.SetValues then
                pcall(function()
                    playerDropdownRef:SetValues(currentList)
                    if not currentMap[selectedPlayerTP] then
                        selectedPlayerTP = currentList[1]
                        playerDropdownRef:SetValue(selectedPlayerTP)
                    end
                end)
            end
        end

        playerDropdownRef = Section_FlyTab_2:AddDropdown("Dropdown_PilihPlayer", {
            Title = "Select Player",
            Values = currentList,
            Default = currentList[1],
            Callback = function(val)
                selectedPlayerTP = val
            end,
            Multi = false
        })

        Section_FlyTab_2:AddButton({
            Title = "Teleport to Player",
            Description = "Teleport langsung ke samping player yang dipilih",
            Callback = function()
                if not selectedPlayerTP or selectedPlayerTP == "Tidak ada player lain" then
                    NotifyError("Teleport", "Pilih player yang valid!")
                    return
                end

                local targetPlayer = currentMap[selectedPlayerTP]
                if not targetPlayer then
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer and (p.Name == selectedPlayerTP or p.DisplayName == selectedPlayerTP or selectedPlayerTP:find(p.Name, 1, true)) then
                            targetPlayer = p
                            break
                        end
                    end
                end

                if not targetPlayer then
                    NotifyError("Teleport", "Player tidak ditemukan di server!")
                    refreshPlayerDropdown()
                    return
                end

                local targetChar = targetPlayer.Character
                if not targetChar then
                    NotifyError("Teleport", "Character " .. targetPlayer.DisplayName .. " belum spawn!")
                    return
                end

                local targetPart = targetChar:FindFirstChild("HumanoidRootPart") or targetChar.PrimaryPart or targetChar:FindFirstChild("Head") or targetChar:FindFirstChild("UpperTorso") or targetChar:FindFirstChild("Torso") or targetChar:FindFirstChildWhichIsA("BasePart")

                if not targetPart then
                    NotifyError("Teleport", "Target part tidak ditemukan!")
                    return
                end

                local hrp = getHRP()
                if not hrp then
                    NotifyError("Teleport", "HumanoidRootPart kamu tidak ditemukan!")
                    return
                end

                local targetCF = targetPart.CFrame * CFrame.new(0, 2, 3)
                local ok = TeleportTo(targetCF)
                if not ok then
                    pcall(function()
                        hrp.CFrame = targetCF
                    end)
                end

                NotifySuccess("Teleport", "Teleported to " .. targetPlayer.DisplayName .. " (@" .. targetPlayer.Name .. ")!")
            end
        })

        Section_FlyTab_2:AddButton({
            Title = "Refresh Players",
            Description = "Update daftar player di dalam server",
            Callback = function()
                refreshPlayerDropdown()
                NotifyInfo("Teleport", "Daftar player diperbarui!")
            end
        })

        Players.PlayerAdded:Connect(function()
            task.wait(0.5)
            refreshPlayerDropdown()
        end)

        Players.PlayerRemoving:Connect(function()
            task.wait(0.5)
            refreshPlayerDropdown()
        end)

        local Section_FlyTab_3 = FlyTab:AddSection("Event Teleport", "rbxassetid://10734886004")
        local eventNames = {}; for name in pairs(eventData) do table.insert(eventNames, name) end; table.sort(eventNames)
        local eventValues = eventNames
        Section_FlyTab_3:AddDropdown("MultiDropdown_SelectEvents", { Title = "Select Events", Values = eventValues, Default = {},  Callback = function(val) selectedEvents = {}; for k, v in pairs(val or {}) do if v then table.insert(selectedEvents, typeof(k) == "string" and k or tostring(k)) end end end, Multi = true })
        Section_FlyTab_3:AddToggle("Toggle_HuntTeleport", {
            Title = "Hunt Teleport", Default = false,
            Description = "Auto teleport ke event yang sedang aktif di platform atas air",
            Callback = function(state)
                if not _uiReady then return end
                autoEventTPEnabled = state
                if state then
                    if #selectedEvents == 0 then NotifyWarning("Hunt Teleport", "Pilih minimal 1 event!"); autoEventTPEnabled = false; return end
                    if autoEventThread then pcall(function() task.cancel(autoEventThread) end) end
                    autoEventThread = task.spawn(runMultiEventTP)
                    NotifySuccess("Hunt Teleport", "Aktif! Scanning " .. #selectedEvents .. " event...")
                else
                    destroyEventPlatform()
                    if autoEventThread then pcall(function() task.cancel(autoEventThread) end); autoEventThread = nil end
                    NotifyInfo("Hunt Teleport", "Dimatikan.")
                end
            end
        })

        local Section_FlyTab_4 = FlyTab:AddSection("Teleport to NPC", "rbxassetid://10734886004")

        local npcTeleportData = {
            SelectedNPC = nil,
            NPCList = {},
            NPCDropdownRef = nil,
        }

        local function ScanNPCs()
            local npcs = {}
            pcall(function()
                local npcFolder = ReplicatedStorage:FindFirstChild("NPC") or Workspace:FindFirstChild("NPC")
                if not npcFolder then return end
                for _, npc in ipairs(npcFolder:GetChildren()) do
                    local targetCFrame = nil
                    pcall(function()
                        if npc:IsA("Model") then
                            if npc.PrimaryPart then
                                targetCFrame = npc.PrimaryPart.CFrame
                            else
                                local hrp = npc:FindFirstChild("HumanoidRootPart")
                                    or npc:FindFirstChild("Head")
                                    or npc:FindFirstChildWhichIsA("BasePart")
                                if hrp then targetCFrame = hrp.CFrame end
                            end
                        elseif npc:IsA("BasePart") then
                            targetCFrame = npc.CFrame
                        end
                    end)
                    if targetCFrame then
                        table.insert(npcs, { Name = npc.Name, CFrame = targetCFrame })
                    end
                end
            end)
            table.sort(npcs, function(a, b) return a.Name:lower() < b.Name:lower() end)
            return npcs
        end

        local npcDropdownValues = {"-- Refresh dulu --"}
        npcTeleportData.NPCDropdownRef = Section_FlyTab_4:AddDropdown("Dropdown_PilihNPC", {
            Title = "Select NPC",
            Description = "Klik Refresh untuk scan NPC",
            Values = npcDropdownValues,
            Default = npcDropdownValues[1],

            Callback = function(val)
                if val and val ~= "-- Refresh dulu --" and val ~= "Tidak ada NPC" then
                    for _, npc in ipairs(npcTeleportData.NPCList) do
                        if npc.Name == val then
                            npcTeleportData.SelectedNPC = npc
                            NotifyInfo("NPC", "Selected: " .. npc.Name)
                            break
                        end
                    end
                end
            end,
            Multi = false
        })

        Section_FlyTab_4:AddButton({
            Title = "Refresh NPCs",
            Description = "Scan NPC dari ReplicatedStorage.NPC",
            Callback = function()
                local npcs = ScanNPCs()
                npcTeleportData.NPCList = npcs
                if #npcs == 0 then
                    npcTeleportData.SelectedNPC = nil
                    pcall(function()
                        if npcTeleportData.NPCDropdownRef and npcTeleportData.NPCDropdownRef.SetValues then
                            npcTeleportData.NPCDropdownRef:SetValues({"Tidak ada NPC"})
                            npcTeleportData.NPCDropdownRef:SetValue("Tidak ada NPC")
                        end
                    end)
                    NotifyWarning("NPC", "Tidak ada NPC ditemukan!")
                    return
                end
                local newValues = {}
                for _, npc in ipairs(npcs) do
                    table.insert(newValues, npc.Name)
                end
                pcall(function()
                    if npcTeleportData.NPCDropdownRef and npcTeleportData.NPCDropdownRef.SetValues then
                        npcTeleportData.NPCDropdownRef:SetValues(newValues)
                        npcTeleportData.NPCDropdownRef:SetValue(newValues[1])
                    end
                end)
                npcTeleportData.SelectedNPC = npcs[1]
                NotifySuccess("NPC", "Ditemukan " .. #npcs .. " NPC!")
            end
        })

        Section_FlyTab_4:AddButton({
            Title = "Teleport NPC",
            Description = "Teleport ke NPC yang dipilih",
            Callback = function()
                if not npcTeleportData.SelectedNPC then
                    NotifyError("NPC", "Pilih NPC dulu!")
                    return
                end
                local hrp = getHRP()
                if not hrp then return end
                TeleportTo(npcTeleportData.SelectedNPC.CFrame * CFrame.new(0, 3, 0))
                NotifySuccess("NPC", "Teleport ke " .. npcTeleportData.SelectedNPC.Name .. "!")
            end
        })
    end)
end

if ShopTab then
    pcall(function()
        local Section_ShopTab_1 = ShopTab:AddSection("Weather Shop", "rbxassetid://10734952273")
        local weatherMap = {["Windy (10k)"]="Wind",["Foggy (20k)"]="Fog",["Snow (15k)"]="Snow",["Stormy (35k)"]="Storm",["Radiant (50k)"]="Radiant",["Shark Hunt (300k)"]="Shark Hunt",["Treasure Hunt (750k)"]="Treasure Hunt"}
        local weatherNames = {}; for name in pairs(weatherMap) do table.insert(weatherNames, name) end; table.sort(weatherNames)
        local selectedWeathers = {}
        local weatherValues = weatherNames
        Section_ShopTab_1:AddDropdown("MultiDropdown_PilihWeather", { Title = "Select Weather", Values = weatherValues, Default = {},  Callback = function(val) selectedWeathers = {}; for k, v in pairs(val or {}) do if v then table.insert(selectedWeathers, typeof(k) == "string" and k or tostring(k)) end end end, Multi = true })
        Section_ShopTab_1:AddButton({ Title = "Buy Weather", Callback = function()
            if #selectedWeathers == 0 then NotifyError("Weather", "Pilih weather dulu!"); return end
            if not Events.BuyWeather then Events.BuyWeather = GetServerRemote("RF/PurchaseWeatherEvent") end
            if not Events.BuyWeather then NotifyError("Weather", "Remote tidak ditemukan!"); return end
            for _, name in ipairs(selectedWeathers) do local key = weatherMap[name]; if key then pcall(function() Events.BuyWeather:InvokeServer(key) end); NotifySuccess("Weather", "Purchased: " .. name); task.wait(0.5) end end
        end })

        Section_ShopTab_1:AddButton({
            Title = "Buy 3 Weathers",
            Description = "Langsung beli Foggy, Wind, dan Storm sekaligus",
            Callback = function()
                if not Events.BuyWeather then Events.BuyWeather = GetServerRemote("RF/PurchaseWeatherEvent") end
                if not Events.BuyWeather then NotifyError("Weather", "Remote tidak ditemukan!"); return end
                local threeWeather = {"Fog", "Wind", "Storm"}
                local bought = 0
                for _, w in ipairs(threeWeather) do
                    local ok = pcall(function() Events.BuyWeather:InvokeServer(w) end)
                    if ok then bought = bought + 1; NotifySuccess("3 Weather", "Purchased: " .. w) end
                    task.wait(0.3)
                end
                if bought == 3 then
                    NotifySuccess("3 Weather", "Semua 3 weather berhasil dibeli!")
                else
                    NotifyWarning("3 Weather", "Hanya " .. bought .. "/3 berhasil dibeli.")
                end
            end
        })
        Section_ShopTab_1:AddToggle("Toggle_AutoBuyWeather", {
            Title = "Auto Buy Weather", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.AutoBuyWeather = val
                if val then
                    task.spawn(function()
                        while _G.AutoBuyWeather do
                            if not Events.BuyWeather then Events.BuyWeather = GetServerRemote("RF/PurchaseWeatherEvent") end
                            for _, name in ipairs(selectedWeathers) do local key = weatherMap[name]; if key and Events.BuyWeather then pcall(function() Events.BuyWeather:InvokeServer(key) end) end; task.wait(0.5) end
                            task.wait(5)
                        end
                    end)
                end
            end
        })

        local Section_ShopTab_2 = ShopTab:AddSection("Rod Shop", "rbxassetid://10734952273")
        local rods = {["Luck Rod"]=79,["Carbon Rod"]=76,["Grass Rod"]=85,["Demascus Rod"]=77,["Ice Rod"]=78,["Lucky Rod"]=4,["Midnight Rod"]=80,["Steampunk Rod"]=6,["Chrome Rod"]=7,["Astral Rod"]=5,["Ares Rod"]=126,["Angler Rod"]=168,["Bamboo Rod"]=258}
        local rodNames = {"Luck Rod (350 Coins)","Carbon Rod (900 Coins)","Grass Rod (1.5k)","Demascus Rod (3k)","Ice Rod (5k)","Lucky Rod (15k)","Midnight Rod (50k)","Steampunk Rod (215k)","Chrome Rod (437k)","Astral Rod (1M)","Ares Rod (3M)","Angler Rod (8M)","Bamboo Rod (12M)"}
        local rodKeyMap = {["Luck Rod (350 Coins)"]="Luck Rod",["Carbon Rod (900 Coins)"]="Carbon Rod",["Grass Rod (1.5k)"]="Grass Rod",["Demascus Rod (3k)"]="Demascus Rod",["Ice Rod (5k)"]="Ice Rod",["Lucky Rod (15k)"]="Lucky Rod",["Midnight Rod (50k)"]="Midnight Rod",["Steampunk Rod (215k)"]="Steampunk Rod",["Chrome Rod (437k)"]="Chrome Rod",["Astral Rod (1M)"]="Astral Rod",["Ares Rod (3M)"]="Ares Rod",["Angler Rod (8M)"]="Angler Rod",["Bamboo Rod (12M)"]="Bamboo Rod"}
        local selectedRodName = rodNames[1]
        local rodNameValues = rodNames
        Section_ShopTab_2:AddDropdown("Dropdown_SelectRod", { Title = "Select Rod", Values = rodNameValues, Default = rodNameValues[1],  Callback = function(val) selectedRodName = val end, Multi = false })
        Section_ShopTab_2:AddButton({ Title = "Buy Rod", Callback = function()
            local key = rodKeyMap[selectedRodName]
            if key and rods[key] then
                local r = GetServerRemote("RF/PurchaseFishingRod")
                if not r then NotifyError("Buy Rod", "Remote tidak ditemukan!"); return end
                pcall(function() r:InvokeServer(rods[key]) end); NotifySuccess("Buy Rod", "Purchased: " .. selectedRodName)
            end
        end })
        local Section_ShopTab_3 = ShopTab:AddSection("Bait Shop", "rbxassetid://10734952273")
        local baits = {["TopWater Bait"]=10,["Lucky Bait"]=2,["Midnight Bait"]=3,["Chroma Bait"]=6,["Dark Matter Bait"]=8,["Corrupt Bait"]=15,["Aether Bait"]=16,["Floral Bait"]=20}
        local baitNames = {"TopWater Bait","Lucky Bait","Midnight Bait","Chroma Bait","Dark Matter Bait","Corrupt Bait","Aether Bait","Floral Bait"}
        local selectedBaitName = baitNames[1]
        local baitNameValues = baitNames
        Section_ShopTab_3:AddDropdown("Dropdown_SelectBait", { Title = "Select Bait", Values = baitNameValues, Default = baitNameValues[1],  Callback = function(val) selectedBaitName = val end, Multi = false })
        Section_ShopTab_3:AddButton({ Title = "Buy Bait", Callback = function()
            if baits[selectedBaitName] then
                local r = GetServerRemote("RF/PurchaseBait")
                if not r then NotifyError("Buy Bait", "Remote tidak ditemukan!"); return end
                pcall(function() r:InvokeServer(baits[selectedBaitName]) end); NotifySuccess("Buy Bait", "Purchased: " .. selectedBaitName)
            end
        end })
        local Section_ShopTab_4 = ShopTab:AddSection("Boat Shop", "rbxassetid://10734952273")
        local boats = {["Small Boat"]=1,["Kayak"]=2,["Jetski"]=3,["Highfield Boat"]=4,["Speed Boat"]=5,["Fish Boat"]=6,["Mini Yach"]=14}
        local boatNames = {"Small Boat (100 Coins)","Kayak (1.1k)","Jetski (7.5k)","Highfield Boat (25k)","Speed Boat (70k)","Fish Boat (180k)","Mini Yach (1.2M)"}
        local boatKeyMap = {["Small Boat (100 Coins)"]="Small Boat",["Kayak (1.1k)"]="Kayak",["Jetski (7.5k)"]="Jetski",["Highfield Boat (25k)"]="Highfield Boat",["Speed Boat (70k)"]="Speed Boat",["Fish Boat (180k)"]="Fish Boat",["Mini Yach (1.2M)"]="Mini Yach"}
        local selectedBoatName = boatNames[1]
        local boatNameValues = boatNames
        Section_ShopTab_4:AddDropdown("Dropdown_SelectBoat", { Title = "Select Boat", Values = boatNameValues, Default = boatNameValues[1],  Callback = function(val) selectedBoatName = val end, Multi = false })
        Section_ShopTab_4:AddButton({ Title = "Buy Boat", Callback = function()
            local key = boatKeyMap[selectedBoatName]
            if key and boats[key] then
                local r = GetServerRemote("RF/PurchaseBoat")
                if not r then NotifyError("Buy Boat", "Remote tidak ditemukan!"); return end
                pcall(function() r:InvokeServer(boats[key]) end); NotifySuccess("Buy Boat", "Purchased: " .. selectedBoatName)
            end
        end })
        local autoBuyBoatState = false
        Section_ShopTab_4:AddToggle("Toggle_AutoBuyBoat", {
            Title = "Auto Buy Boat", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                autoBuyBoatState = val
                if val then
                    task.spawn(function()
                        while autoBuyBoatState do
                            local key = boatKeyMap[selectedBoatName]
                            if key and boats[key] then
                                local r = GetServerRemote("RF/PurchaseBoat")
                                if r then pcall(function() r:InvokeServer(boats[key]) end) end
                            end
                            task.wait(2)
                        end
                    end)
                end
            end
        })

        local Section_ShopTab_BM = ShopTab:AddSection("Black Market", "rbxassetid://10734952273")

        local BM = {
            Items = {},
            SelectedItem = nil,
            SelectedItemName = nil,
            AutoBuyActive = false,
            AutoReturn = true,
            AutoBuyThread = nil,
            Remote = nil,
            ReplionRef = nil,
            ParagraphRef = nil,
            DropdownRef = nil,
            StatusNote = "Idle",
        }

        local function FindBMRemote()
            local possible = {
                "RF/PurchaseBlackMarketItem",
                "RF/BuyBlackMarketItem",
                "RE/PurchaseBlackMarketItem",
                "RE/BuyBlackMarketItem",
                "RF/BlackMarketPurchase",
                "RE/BlackMarketBuy",
            }
            for _, name in ipairs(possible) do
                local r = GetServerRemote(name) or (net and net:FindFirstChild(name))
                if r then return r end
            end
            return nil
        end

        local function GetBMReplion()
            if BM.ReplionRef then return BM.ReplionRef end
            pcall(function()
                if Replion and Replion.Client then
                    BM.ReplionRef = Replion.Client:GetReplion("BlackMarket")
                end
            end)
            return BM.ReplionRef
        end

        local function GetBMLiveInfo(itemId)
            local bmRep = GetBMReplion()
            if not bmRep then return nil, 0 end
            local stockVal = nil
            local nextRestock = 0
            pcall(function()
                local itemsTbl = bmRep:Get("Items")
                if type(itemsTbl) == "table" and itemId then
                    local entry = itemsTbl[itemId]
                    if type(entry) == "table" then
                        stockVal = tonumber(entry.Stock or entry.Amount or entry.Quantity)
                    elseif type(entry) == "number" then
                        stockVal = entry
                    else
                        for _, sub in pairs(itemsTbl) do
                            if type(sub) == "table" and (sub.Id == itemId or sub.ItemId == itemId) then
                                stockVal = tonumber(sub.Stock or sub.Amount or sub.Quantity)
                                break
                            end
                        end
                    end
                end
                nextRestock = tonumber(bmRep:Get("NextRestock")) or 0
            end)
            return stockVal, nextRestock
        end

        local function FormatBMPrice(n)
            n = tonumber(n) or 0
            if n >= 1e9 then return string.format("%.2fB", n / 1e9)
            elseif n >= 1e6 then return string.format("%.2fM", n / 1e6)
            elseif n >= 1e3 then return string.format("%.1fK", n / 1e3) end
            return tostring(n)
        end

        local function FormatBMTimeLeft(nextTs)
            if not nextTs or nextTs <= 0 then return "--:--:--" end
            local rem = math.max(0, math.floor(nextTs - workspace:GetServerTimeNow()))
            local h = math.floor(rem / 3600)
            local m = math.floor((rem % 3600) / 60)
            local s = rem % 60
            return string.format("%02d:%02d:%02d", h, m, s)
        end

        local function GetBlackMarketDealerCF()
            local wsSetup = workspace:FindFirstChild("WorldSetup")
            local trench = wsSetup and wsSetup:FindFirstChild("Mariana Trench")
            local openFolder = trench and trench:FindFirstChild("Open")
            local dealer = openFolder and openFolder:FindFirstChild("Blackmarket Dealer")
            if dealer then
                local cf = dealer:IsA("PVInstance") and dealer:GetPivot() or dealer.CFrame
                if cf then return cf * CFrame.new(0, 1, -4) end
            end
            return LOCATIONS["Black Market"]
        end

        local function MoveToDealerForBuy()
            local hrp = getHRP()
            local savedCF = hrp and hrp.CFrame or nil
            local targetCF = GetBlackMarketDealerCF()
            local moved = false
            if targetCF and (not hrp or (hrp.Position - targetCF.Position).Magnitude > 18) then
                TeleportTo(targetCF)
                task.wait(0.45)
                moved = true
                local liveCF = GetBlackMarketDealerCF()
                hrp = getHRP()
                if liveCF and hrp and (hrp.Position - liveCF.Position).Magnitude > 12 then
                    TeleportTo(liveCF)
                    task.wait(0.25)
                end
            end
            return moved and savedCF or nil
        end

        local function ReturnFromDealer(savedCF)
            if savedCF and BM.AutoReturn then
                task.wait(0.15)
                TeleportTo(savedCF)
            end
        end

        local function ScanBMItems()
            BM.Items = {}
            local addedIds = {}
            pcall(function()
                local cfgMod = ReplicatedStorage:FindFirstChild("Shared")
                    and ReplicatedStorage.Shared:FindFirstChild("BlackMarketConfig")
                if cfgMod then
                    local cfg = require(cfgMod)
                    local rawItems = (type(cfg) == "table" and type(cfg.GetItems) == "function") and cfg:GetItems()
                        or (type(cfg) == "table" and type(cfg.GetItems) == "function" and cfg.GetItems())
                    if type(rawItems) ~= "table" and type(cfg) == "table" then
                        for _, v in pairs(cfg) do
                            if type(v) == "table" and v[1] and v[1].Id then
                                rawItems = v
                                break
                            end
                        end
                    end
                    if type(rawItems) == "table" then
                        for _, entry in ipairs(rawItems) do
                            if type(entry) == "table" and entry.Id and not addedIds[entry.Id] then
                                addedIds[entry.Id] = true
                                table.insert(BM.Items, {
                                    Id = tostring(entry.Id),
                                    Name = tostring(entry.DisplayName or entry.Id),
                                    Price = tonumber(entry.Price) or 0,
                                    Currency = tostring(entry.Currency or "Coins"),
                                    MaxStock = tonumber(entry.Stock) or 1,
                                    SingleCopy = entry.SingleCopy == true,
                                })
                            end
                        end
                    end
                end
            end)

            if #BM.Items == 0 then
                local fallback = {
                    { Id = "undersea_racer", Name = "Undersea Racer", Price = 400000000, Currency = "Coins", MaxStock = 1, SingleCopy = true },
                    { Id = "venombone_skin", Name = "Venombone", Price = 3000000, Currency = "Coins", MaxStock = 4, SingleCopy = true },
                    { Id = "phantom_skin", Name = "Phantom Tide", Price = 3000000, Currency = "Coins", MaxStock = 5, SingleCopy = true },
                    { Id = "hadalith_skin", Name = "Raging Hadalith", Price = 1500000, Currency = "Coins", MaxStock = 4, SingleCopy = true },
                    { Id = "trinket_skin", Name = "Mecha Nautical Trinket", Price = 2200000, Currency = "Coins", MaxStock = 4, SingleCopy = true },
                    { Id = "basic_flippers", Name = "Basic Flippers", Price = 4000000, Currency = "Coins", MaxStock = 3, SingleCopy = true },
                    { Id = "gilded_boots", Name = "Gilded Boots", Price = 30000000, Currency = "Coins", MaxStock = 1, SingleCopy = true },
                    { Id = "winged_boots_m", Name = "Winged Boots M", Price = 0, Currency = "Coins", MaxStock = 1, SingleCopy = true },
                    { Id = "winged_boots_f", Name = "Winged Boots F", Price = 0, Currency = "Coins", MaxStock = 1, SingleCopy = true },
                }
                for _, it in ipairs(fallback) do
                    addedIds[it.Id] = true
                    table.insert(BM.Items, it)
                end
            end

            pcall(function()
                local bmRep = GetBMReplion()
                local itemsTbl = bmRep and bmRep:Get("Items")
                if type(itemsTbl) == "table" then
                    for k, v in pairs(itemsTbl) do
                        local itemId = (type(v) == "table" and (v.Id or v.ItemId)) or tostring(k)
                        if itemId and itemId ~= "" and not addedIds[itemId] then
                            addedIds[itemId] = true
                            local pretty = (type(v) == "table" and (v.DisplayName or v.Name)) or itemId:gsub("_", " ")
                            table.insert(BM.Items, {
                                Id = itemId,
                                Name = tostring(pretty),
                                Price = (type(v) == "table" and tonumber(v.Price)) or 0,
                                Currency = "Coins",
                                MaxStock = (type(v) == "table" and tonumber(v.MaxStock or v.Stock)) or 1,
                                SingleCopy = true,
                            })
                        end
                    end
                end
            end)

            table.sort(BM.Items, function(a, b) return a.Name < b.Name end)
            return BM.Items
        end

        local function UpdateBMStatus(overrideStatus)
            if overrideStatus then BM.StatusNote = overrideStatus end
            if not BM.ParagraphRef then return end
            local rStatus = BM.Remote and "<font color='#39FF14'>FOUND</font>" or "<font color='#FF4444'>NOT FOUND</font>"
            local selText = BM.SelectedItem and ("<font color='#00BFFF'>" .. BM.SelectedItem.Name .. "</font>") or "<font color='#B4B4B4'>None</font>"
            local _, nextRestock = GetBMLiveInfo(nil)
            local auto = BM.AutoBuyActive and "<font color='#39FF14'>RUNNING</font>" or "<font color='#B4B4B4'>OFF</font>"

            local lines = {
                string.format("Remote: %s | Restock: <font color='#FFD700'>%s</font>", rStatus, FormatBMTimeLeft(nextRestock)),
                string.format("Selected: %s | Auto: %s (%s)", selText, auto, BM.StatusNote or "Idle"),
                ""
            }

            if #BM.Items == 0 then
                table.insert(lines, "<font color='#B4B4B4'>No items scanned yet.</font>")
            else
                for _, itm in ipairs(BM.Items) do
                    local stockVal = GetBMLiveInfo(itm.Id)
                    local maxS = itm.MaxStock or 1
                    local tag
                    if stockVal == nil then
                        tag = "<font color='#B4B4B4'>?/" .. tostring(maxS) .. "</font>"
                    elseif stockVal > 0 then
                        tag = string.format("<font color='#39FF14'>%d/%d</font>", stockVal, maxS)
                    else
                        tag = "<font color='#FF5555'>Out of Stock</font>"
                    end
                    table.insert(lines, string.format("%s : %s", itm.Name, tag))
                end
            end

            SafeUpdateParagraph(BM.ParagraphRef, table.concat(lines, "\n"))
        end

        local function RefreshBM(silent)
            BM.Remote = FindBMRemote()
            local items = ScanBMItems()

            local opts = {}
            if #items == 0 then
                table.insert(opts, "No Items Found")
                if not silent then NotifyWarning("Black Market", "BlackMarketConfig item tidak ditemukan!") end
            else
                for _, itm in ipairs(items) do
                    table.insert(opts, itm.Name)
                end
                if not silent then NotifySuccess("Black Market", "Scanned " .. #items .. " items!") end
            end

            local matched = nil
            if BM.SelectedItemName then
                for _, itm in ipairs(items) do
                    if itm.Name == BM.SelectedItemName then matched = itm; break end
                end
            end
            if not matched and items[1] then
                matched = items[1]
            end
            BM.SelectedItem = matched
            BM.SelectedItemName = matched and matched.Name or nil

            pcall(function()
                if BM.DropdownRef and BM.DropdownRef.SetValues then
                    BM.DropdownRef:SetValues(opts)
                    if BM.SelectedItemName then
                        BM.DropdownRef:SetValue(BM.SelectedItemName)
                    elseif opts[1] then
                        BM.DropdownRef:SetValue(opts[1])
                    end
                end
            end)

            UpdateBMStatus("Ready")
        end

        local function TryPurchaseBMItem(itemData)
            if not BM.Remote or not itemData or not itemData.Id then
                return false, "Remote/Item missing"
            end

            local ok, r1, r2
            if BM.Remote:IsA("RemoteFunction") then
                ok, r1, r2 = pcall(function()
                    return BM.Remote:InvokeServer(itemData.Id)
                end)
            else
                ok, r1, r2 = pcall(function()
                    BM.Remote:FireServer(itemData.Id)
                    return true
                end)
            end

            if not ok then
                return false, tostring(r1)
            end
            if r1 == true then
                return true, "OK"
            elseif type(r1) == "table" then
                if r1.Success == true then
                    return true, tostring(r1.Message or "OK")
                elseif r1.Success == false then
                    return false, tostring(r1.Message or r1.Reason or "Failed")
                end
            elseif r1 == false then
                return false, tostring(r2 or "Failed")
            end
            if r1 ~= nil then
                return true, tostring(r1)
            end
            return false, tostring(r2 or "No response")
        end

        local function BuyBMItem(itemData, quantity, silent, skipTravel)
            if not BM.Remote then
                BM.Remote = FindBMRemote()
                if not BM.Remote then
                    if not silent then NotifyError("Black Market", "Remote PurchaseBlackMarketItem tidak ditemukan!") end
                    return 0, "NoRemote"
                end
            end
            if not itemData then
                if not silent then NotifyError("Black Market", "Pilih item dulu dari dropdown!") end
                return 0, "NoItem"
            end

            local savedCF = nil
            if not skipTravel then
                savedCF = MoveToDealerForBuy()
            end

            quantity = math.clamp(tonumber(quantity) or 1, 1, 99)
            local bought = 0
            local lastErr = ""

            for i = 1, quantity do
                local okBuy, msg = TryPurchaseBMItem(itemData)
                if not okBuy and i == 1 then
                    local low = tostring(msg):lower()
                    if low:find("location", 1, true) or low:find("mariana", 1, true) or low:find("range", 1, true) or low:find("far", 1, true) or low:find("dealer", 1, true) then
                        local liveCF = GetBlackMarketDealerCF()
                        if liveCF then
                            TeleportTo(liveCF)
                            task.wait(0.5)
                            okBuy, msg = TryPurchaseBMItem(itemData)
                        end
                    end
                end
                if okBuy then
                    bought = bought + 1
                else
                    lastErr = msg
                    if not silent then
                        NotifyWarning("Black Market", itemData.Name .. ": " .. msg)
                    end
                    break
                end
                if i < quantity then task.wait(0.25) end
            end

            if not skipTravel then
                ReturnFromDealer(savedCF)
            end

            if bought > 0 and not silent then
                NotifySuccess("Black Market", "Berhasil beli " .. itemData.Name .. " x" .. bought)
            end
            UpdateBMStatus(bought > 0 and ("Bought " .. itemData.Name) or lastErr)
            return bought, lastErr
        end

        local function StartBMAutoBuy()
            if BM.AutoBuyThread then
                pcall(function() task.cancel(BM.AutoBuyThread) end)
                BM.AutoBuyThread = nil
            end
            BM.AutoBuyThread = task.spawn(function()
                while BM.AutoBuyActive do
                    local sel = BM.SelectedItem
                    if sel then
                        if not BM.Remote then BM.Remote = FindBMRemote() end
                        local stockVal = GetBMLiveInfo(sel.Id)
                        if stockVal ~= nil and stockVal <= 0 then
                            UpdateBMStatus("Waiting Restock at Fishing Spot")
                            task.wait(1)
                        else
                            local savedCF = MoveToDealerForBuy()
                            local okBuy, msg = TryPurchaseBMItem(sel)
                            if not okBuy then
                                local low = tostring(msg):lower()
                                if low:find("location", 1, true) or low:find("mariana", 1, true) or low:find("range", 1, true) or low:find("far", 1, true) or low:find("dealer", 1, true) then
                                    local liveCF = GetBlackMarketDealerCF()
                                    if liveCF then
                                        TeleportTo(liveCF)
                                        task.wait(0.5)
                                        okBuy, msg = TryPurchaseBMItem(sel)
                                    end
                                end
                            end
                            ReturnFromDealer(savedCF)

                            if okBuy then
                                UpdateBMStatus("Bought " .. sel.Name .. "!")
                                pcall(function()
                                    if Window and Window.Notify then
                                        Fluent:Notify({ Title = "[OK] Black Market", Content = "Bought " .. sel.Name, Duration = 2, Icon = "rbxassetid://10709790387" })
                                    end
                                end)
                                task.wait(0.6)
                            else
                                UpdateBMStatus(msg)
                                local lowMsg = tostring(msg):lower()
                                if lowMsg:find("already", 1, true) or lowMsg:find("own", 1, true) or lowMsg:find("coin", 1, true) or lowMsg:find("afford", 1, true) or lowMsg:find("fund", 1, true) then
                                    NotifyWarning("Black Market", sel.Name .. ": " .. msg)
                                    BM.AutoBuyActive = false
                                    break
                                end
                                task.wait(1.5)
                            end
                        end
                    else
                        task.wait(0.5)
                    end
                end
                BM.AutoBuyThread = nil
                UpdateBMStatus("Idle")
            end)
        end

        local function StopBMAutoBuy()
            BM.AutoBuyActive = false
            if BM.AutoBuyThread then
                pcall(function() task.cancel(BM.AutoBuyThread) end)
                BM.AutoBuyThread = nil
            end
            UpdateBMStatus("Idle")
        end

        BM.ParagraphRef = Section_ShopTab_BM:AddParagraph({
            Title = "Black Market Status",
            Content = "Loading BlackMarketConfig..."
        })

        Section_ShopTab_BM:AddButton({
            Title = "Refresh Items",
            Description = "Scan BlackMarketConfig & live stock",
            Callback = function()
                RefreshBM(false)
            end
        })

        local bmDefaultOpts = {"Loading..."}
        BM.DropdownRef = Section_ShopTab_BM:AddDropdown("Dropdown_SelectBlackMarketItem", {
            Title = "Select Item",
            Description = "Pilih item Black Market",
            Values = bmDefaultOpts,
            Default = bmDefaultOpts[1],
            Callback = function(val)
                local targetName = type(val) == "table" and (val.Title or val.Value or val[1]) or tostring(val)
                if targetName == "Refresh Required" or targetName == "No Items Found" or targetName == "Loading..." then
                    BM.SelectedItem = nil
                    BM.SelectedItemName = nil
                    UpdateBMStatus("Idle")
                    return
                end
                for _, itm in ipairs(BM.Items) do
                    if itm.Name == targetName then
                        BM.SelectedItem = itm
                        BM.SelectedItemName = itm.Name
                        break
                    end
                end
                UpdateBMStatus("Selected")
            end, Multi = false
        })

        Section_ShopTab_BM:AddButton({
            Title = "Buy Item",
            Description = "Beli 1x item yang dipilih",
            Callback = function()
                task.spawn(function()
                    BuyBMItem(BM.SelectedItem, 1, false)
                end)
            end
        })

        Section_ShopTab_BM:AddButton({
            Title = "Buy All In-Stock",
            Description = "Beli semua item Black Market yang masih ada stok",
            Callback = function()
                if #BM.Items == 0 then
                    RefreshBM(true)
                end
                if #BM.Items == 0 then
                    NotifyWarning("Black Market", "Item kosong! Refresh dulu.")
                    return
                end
                task.spawn(function()
                    local savedCF = MoveToDealerForBuy()
                    local successCount = 0
                    for _, itm in ipairs(BM.Items) do
                        local st = GetBMLiveInfo(itm.Id)
                        if st == nil or st > 0 then
                            local n = BuyBMItem(itm, 1, true, true)
                            if n > 0 then successCount = successCount + 1 end
                            task.wait(0.25)
                        end
                    end
                    ReturnFromDealer(savedCF)
                    UpdateBMStatus("Buy All done: " .. successCount)
                    NotifySuccess("Black Market", "Selesai! " .. successCount .. " item berhasil dibeli.")
                end)
            end
        })

        Section_ShopTab_BM:AddToggle("Toggle_BMAutoReturnSpot", {
            Title = "Return to Spot",
            Description = "Otomatis balik ke spot mancing setelah beli di Black Market",
            Default = true,
            Callback = function(val)
                if not _uiReady then return end
                BM.AutoReturn = val
                NotifyInfo("Black Market", val and "Auto Return Spot ON" or "Auto Return Spot OFF")
            end
        })

        Section_ShopTab_BM:AddToggle("Toggle_AutoBuySelectedItem", {
            Title = "Auto Buy Item",
            Description = "Beli otomatis saat stok tersedia",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                BM.AutoBuyActive = val
                if val then
                    if not BM.Remote then BM.Remote = FindBMRemote() end
                    if not BM.SelectedItem then
                        NotifyError("Black Market", "Pilih item dulu!")
                        BM.AutoBuyActive = false
                        UpdateBMStatus("No Item")
                        return
                    end
                    StartBMAutoBuy()
                    NotifySuccess("Black Market", "Auto Buy aktif untuk: " .. BM.SelectedItemName)
                else
                    StopBMAutoBuy()
                    NotifyWarning("Black Market", "Auto Buy dimatikan.")
                end
                UpdateBMStatus()
            end
        })

        task.defer(function()
            RefreshBM(true)
            pcall(function()
                local bmRep = GetBMReplion()
                if bmRep and type(bmRep.OnChange) == "function" then
                    bmRep:OnChange("Items", function()
                        task.defer(function() UpdateBMStatus() end)
                    end)
                end
            end)
        end)
 end)
end

if MiscTab then
    pcall(function()
        local Section_MiscTab_1 = MiscTab:AddSection("Visual & Performance", "rbxassetid://10734963400")

        Section_MiscTab_1:AddToggle("Toggle_DisableQuantumPanel", {
            Title = "Quantum Panel",
            Description = "Tampilkan panel monitoring Ping, Notif & FPS Quantum",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.DisableQuantumPanel = not val
                if val then
                    if not statsPanelGui or not statsPanelGui.Parent then
                        statsPanelGui = CreateQuantumPanel()
                    else
                        statsPanelGui.Enabled = true
                    end
                    NotifySuccess("Quantum Panel", "Panel Ping & FPS ditampilkan.")
                else
                    if statsPanelGui then
                        pcall(function() statsPanelGui:Destroy() end)
                        statsPanelGui = nil
                    end
                    local existingPanel = (gethui and gethui():FindFirstChild("QuantumPanelV4")) or CoreGui:FindFirstChild("QuantumPanelV4") or (LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("QuantumPanelV4"))
                    if existingPanel then
                        pcall(function() existingPanel:Destroy() end)
                    end
                    NotifyInfo("Quantum Panel", "Panel Ping & FPS dimatikan.")
                end
            end
        })

        Section_MiscTab_1:AddToggle("Toggle_NoAnimation", {
            Title = "No Animation", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                _G.NoAnimationEnabled = val
                if val then
                    local char = LocalPlayer.Character; if char then SetupNoAnimation(char) end
                    pcall(function() noAnimCharConnection = LocalPlayer.CharacterAdded:Connect(function(newChar) task.wait(0.5); SetupNoAnimation(newChar) end) end)
                else
                    if noAnimConnection then pcall(function() noAnimConnection:Disconnect() end); noAnimConnection = nil end
                    if noAnimCharConnection then pcall(function() noAnimCharConnection:Disconnect() end); noAnimCharConnection = nil end
                end
            end
        })

        local renderEnabled = true
        local renderLoopThread = nil
        local renderCharConn = nil

        function setRender(state)
            renderEnabled = state
            RunService:Set3dRenderingEnabled(state)
            print(state and "[Render] 3D ENABLED" or "[Render] 3D DISABLED")
        end

        Section_MiscTab_1:AddToggle("Toggle_Disable3DRendering", {
            Title = "Disable 3D Rendering",
            Description = "Matikan semua tampilan 3D untuk performa ekstrem, UI tetap terlihat",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                if renderLoopThread then
                    pcall(function() task.cancel(renderLoopThread) end)
                    renderLoopThread = nil
                end
                if renderCharConn then
                    pcall(function() renderCharConn:Disconnect() end)
                    renderCharConn = nil
                end
                setRender(not state)
                if state then
                    renderLoopThread = task.spawn(function()
                        while not renderEnabled do
                            task.wait(3)
                            if not renderEnabled then
                                RunService:Set3dRenderingEnabled(false)
                            end
                        end
                    end)
                    renderCharConn = LocalPlayer.CharacterAdded:Connect(function()
                        task.wait(1)
                        if not renderEnabled then
                            RunService:Set3dRenderingEnabled(false)
                        end
                    end)
                    NotifySuccess("3D Rendering", "Dimatikan! (layar kosong/abu-abu)")
                else
                    NotifyInfo("3D Rendering", "Dinyalakan kembali.")
                end
            end
        })

        local _cleanScreenBackup = {}
        local _cleanScreenActive = false
        local _cleanScreenConn = nil

        local function IsScriptGui(gui)
            if not gui or not gui.Name then return false end
            local name = gui.Name:lower()
            if name:find("windui") then return true end
            if name:find("quantum") then return true end
            if name:find("qh") then return true end
            if name:find("assets_hub") then return true end
            if name:find("buttonrezise") then return true end
            if name:find("stree") then return true end
            if name:find("screengui_1") then return true end
            if gui:FindFirstChild("ButtonRezise_2") then return true end
            return false
        end

do
    local Terrain = workspace:FindFirstChildOfClass("Terrain")
    local Lighting = game:GetService("Lighting")
    local StarterGui = game:GetService("StarterGui")
    local SoundService = game:GetService("SoundService")
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UserSettings = game:GetService("UserSettings")

    local E_SMOOTH = Enum.SurfaceType.SmoothNoOutlines
    local E_PLASTIC = Enum.Material.SmoothPlastic
    local E_LEGACY = Enum.Technology.Legacy
    local E_LVL1 = Enum.QualityLevel.Level01
    local E_MESH1 = Enum.MeshPartDetailLevel.Level01
    local E_AUTO = Enum.QualityLevel.Automatic
    local E_DISTBASE = Enum.MeshPartDetailLevel.DistanceBased
    local E_SAVEDAUTO = Enum.SavedQualitySetting.Automatic
    local E_SAVEDQ1 = Enum.SavedQualitySetting.QualityLevel1
    local E_NOREVRB = Enum.ReverbType.NoReverb
    local E_LISTCAM = Enum.ListenerType.Camera
    local WHITE = Color3.new(1, 1, 1)
    local SURFACES = { "TopSurface","BottomSurface","LeftSurface","RightSurface","FrontSurface","BackSurface" }

    local DESTROY_SET = {
        ParticleEmitter=true, Trail=true, Beam=true, Fire=true,
        Smoke=true, Sparkles=true, ForceField=true, Explosion=true,
        BloomEffect=true, BlurEffect=true, ColorCorrectionEffect=true,
        SunRaysEffect=true, DepthOfFieldEffect=true, Atmosphere=true,
        Decal=true, Texture=true, SurfaceAppearance=true,
        SpecialMesh=true, BlockMesh=true, CylinderMesh=true,
        PointLight=true, SpotLight=true, SurfaceLight=true,
        Accessory=true, Hat=true, Shirt=true, Pants=true,
        ShirtGraphic=true, CharacterMesh=true, BodyColors=true,
        Clothing=true, HumanoidDescription=true,
    }

    local _potato = {
        enabled = false,
        connections = {},
        processedObjects = setmetatable({}, { __mode = "k" }),
        origStates = { lighting = {}, water = {}, camera = {} },
        loopThread = nil,
    }

    local function _optimizeObj(obj)
        if _potato.processedObjects[obj] then return end
        _potato.processedObjects[obj] = true
        if DESTROY_SET[obj.ClassName] then
            obj:Destroy()
            return
        end
        if obj:IsA("BasePart") then
            obj.Material = E_PLASTIC
            obj.CastShadow = false
            obj.Reflectance = 0
            for i = 1, 6 do obj[SURFACES[i]] = E_SMOOTH end
        end
    end

    local function _optimizeChar(char)
        if not char or _potato.processedObjects[char] then return end
        _potato.processedObjects[char] = true
        pcall(function()
            local desc = char:GetDescendants()
            for i = 1, #desc do
                local obj = desc[i]
                if DESTROY_SET[obj.ClassName] then
                    obj:Destroy()
                elseif obj:IsA("BasePart") then
                    if obj.Name == "Head" then obj.Transparency = 1 end
                    obj.Material = E_PLASTIC
                    obj.CastShadow = false
                    obj.Reflectance = 0
                    obj.CanCollide = (obj.Name == "HumanoidRootPart" or obj.Name == "Head")
                    for s = 1, 6 do obj[SURFACES[s]] = E_SMOOTH end
                elseif obj:IsA("Humanoid") then
                    local tracks = obj:GetPlayingAnimationTracks()
                    for t = 1, #tracks do tracks[t]:Stop(0) end
                    obj.HealthDisplayDistance = 0
                    obj.NameDisplayDistance = 0
                end
            end
        end)
    end

    local function _potatoCleanup()
        local conns = _potato.connections
        for i = 1, #conns do pcall(conns[i].Disconnect, conns[i]) end
        _potato.connections = {}
        _potato.processedObjects = setmetatable({}, { __mode = "k" })
        if _potato.loopThread then task.cancel(_potato.loopThread); _potato.loopThread = nil end
    end

    local function _applyWorldSettings()
        if Terrain then
            pcall(function()
                _potato.origStates.water = {
                    WaterReflectance = Terrain.WaterReflectance,
                    WaterWaveSize = Terrain.WaterWaveSize,
                    WaterWaveSpeed = Terrain.WaterWaveSpeed,
                    WaterTransparency = Terrain.WaterTransparency,
                }
                Terrain.WaterWaveSize = 0
                Terrain.WaterWaveSpeed = 0
                Terrain.WaterReflectance = 0
                Terrain.WaterTransparency = 1
                Terrain.Decoration = false
            end)
            local clouds = Terrain:FindFirstChildOfClass("Clouds")
            if clouds then clouds:Destroy() end
        end
        pcall(function()
            _potato.origStates.lighting = {
                GlobalShadows = Lighting.GlobalShadows,
                Brightness = Lighting.Brightness,
                Technology = Lighting.Technology,
            }
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            Lighting.Brightness = 0
            Lighting.OutdoorAmbient = WHITE
            Lighting.Ambient = WHITE
            Lighting.Technology = E_LEGACY
            Lighting.EnvironmentDiffuseScale = 0
            Lighting.EnvironmentSpecularScale = 0
            Lighting.ShadowSoftness = 0
        end)
        local lchildren = Lighting:GetChildren()
        for i = 1, #lchildren do
            local c = lchildren[i]
            if c:IsA("PostEffect") or c:IsA("Atmosphere") then
                pcall(c.Destroy, c)
            elseif c:IsA("Sky") then
                pcall(function()
                    c.StarCount = 0
                    c.SunAngularSize = 0
                    c.MoonAngularSize = 0
                    c.CelestialBodiesShown = false
                    c.SkyboxBk = ""; c.SkyboxDn = ""; c.SkyboxFt = ""
                    c.SkyboxLf = ""; c.SkyboxRt = ""; c.SkyboxUp = ""
                end)
            end
        end
        pcall(function()
            SoundService.AmbientReverb = E_NOREVRB
            SoundService:SetListener(E_LISTCAM)
        end)
        pcall(function()
            local rs = settings().Rendering
            rs.QualityLevel = E_LVL1
            rs.MeshPartDetailLevel = E_MESH1
            rs.EditQualityLevel = E_LVL1
        end)
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            ugs.SavedQualityLevel = E_SAVEDQ1
        end)
        pcall(function()
            local cam = workspace.CurrentCamera
            if cam then
                _potato.origStates.camera = { FieldOfView = cam.FieldOfView }
                cam.FieldOfView = 70
            end
        end)
        pcall(function()
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false)
        end)
    end

    local function _restoreWorldSettings()
        if Terrain and _potato.origStates.water.WaterReflectance ~= nil then
            pcall(function()
                local w = _potato.origStates.water
                Terrain.WaterReflectance = w.WaterReflectance
                Terrain.WaterWaveSize = w.WaterWaveSize
                Terrain.WaterWaveSpeed = w.WaterWaveSpeed
                Terrain.WaterTransparency = w.WaterTransparency
                Terrain.Decoration = true
            end)
        end
        pcall(function()
            local l = _potato.origStates.lighting
            if l.GlobalShadows ~= nil then
                Lighting.GlobalShadows = l.GlobalShadows
                Lighting.Brightness = l.Brightness
                Lighting.Technology = l.Technology
            end
        end)
        pcall(function()
            local cam = workspace.CurrentCamera
            if cam and _potato.origStates.camera.FieldOfView then
                cam.FieldOfView = _potato.origStates.camera.FieldOfView
            end
        end)
        pcall(function()
            local rs = settings().Rendering
            rs.QualityLevel = E_AUTO
            rs.MeshPartDetailLevel = E_DISTBASE
        end)
        pcall(function()
            UserSettings():GetService("UserGameSettings").SavedQualityLevel = E_SAVEDAUTO
        end)
        pcall(function()
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, true)
        end)
        _potato.origStates = { lighting = {}, water = {}, camera = {} }
    end

    Section_MiscTab_1:AddToggle("Toggle_PotatoMode", {
        Title = "Potato Mode",
        Description = "Hapus efek, turunkan kualitas, matikan shadow untuk FPS maksimal",
        Default = false,
        Callback = function(on)
            if not _uiReady then return end
            _potato.enabled = on
            _potatoCleanup()
            if not on then
                _restoreWorldSettings()
                NotifyInfo("Potato Mode", "Dimatikan. Visual akan kembali normal.")
                return
            end
            _applyWorldSettings()
            NotifySuccess("Potato Mode", "Diaktifkan! FPS Boost maksimal.")
            _potato.loopThread = task.spawn(function()
                while _potato.enabled do
                    _potato.processedObjects = setmetatable({}, { __mode = "k" })
                    local all = workspace:GetDescendants()
                    local n = #all
                    local BATCH = 50
                    for i = 1, n, BATCH do
                        if not _potato.enabled then break end
                        for j = i, math.min(i + BATCH - 1, n) do
                            _optimizeObj(all[j])
                        end
                        task.wait()
                    end
                    if not _potato.enabled then break end
                    for _, plr in ipairs(Players:GetPlayers()) do
                        if plr.Character then task.defer(_optimizeChar, plr.Character) end
                    end
                    local waitTime = 600
                    while waitTime > 0 and _potato.enabled do
                        task.wait(1)
                        waitTime = waitTime - 1
                    end
                    if _potato.enabled then
                        pcall(_applyWorldSettings)
                    end
                end
            end)

            table.insert(_potato.connections, Players.PlayerAdded:Connect(function(plr)
                table.insert(_potato.connections, plr.CharacterAdded:Connect(function(char)
                    if not _potato.enabled then return end
                    task.delay(0.2, function()
                        if _potato.enabled then _optimizeChar(char) end
                    end)
                end))
                if plr.Character then task.defer(_optimizeChar, plr.Character) end
            end))
            table.insert(_potato.connections, Players.LocalPlayer.CharacterAdded:Connect(function(char)
                if not _potato.enabled then return end
                task.delay(0.2, function()
                    if _potato.enabled then _optimizeChar(char) end
                end)
            end))
            table.insert(_potato.connections, workspace.DescendantAdded:Connect(function(obj)
                if not _potato.enabled then return end
                _optimizeObj(obj)
            end))
        end,
    })
end

        Section_MiscTab_1:AddToggle("Toggle_CleanScreenToggle", {
            Title = "Clean Screen", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                if val then
                    _cleanScreenActive = true
                    for _, gui in pairs(LocalPlayer.PlayerGui:GetChildren()) do
                        if (gui:IsA("ScreenGui") or gui:IsA("BillboardGui") or gui:IsA("SurfaceGui")) and not IsScriptGui(gui) then
                            if _cleanScreenBackup[gui] == nil then _cleanScreenBackup[gui] = gui.Enabled end
                            gui.Enabled = false
                        end
                    end
                    for _, gui in pairs(CoreGui:GetChildren()) do
                        if (gui:IsA("ScreenGui") or gui:IsA("BillboardGui") or gui:IsA("SurfaceGui")) and not IsScriptGui(gui) then
                            if _cleanScreenBackup[gui] == nil then _cleanScreenBackup[gui] = gui.Enabled end
                            gui.Enabled = false
                        end
                    end
                    if _cleanScreenConn then _cleanScreenConn:Disconnect() end
                    _cleanScreenConn = RunService.Heartbeat:Connect(function()
                        if not _cleanScreenActive then return end
                        pcall(function()
                            for _, gui in pairs(LocalPlayer.PlayerGui:GetChildren()) do
                                if (gui:IsA("ScreenGui") or gui:IsA("BillboardGui") or gui:IsA("SurfaceGui")) and gui.Enabled and not IsScriptGui(gui) then
                                    if _cleanScreenBackup[gui] == nil then _cleanScreenBackup[gui] = true end
                                    gui.Enabled = false
                                end
                            end
                            for _, gui in pairs(CoreGui:GetChildren()) do
                                if (gui:IsA("ScreenGui") or gui:IsA("BillboardGui") or gui:IsA("SurfaceGui")) and gui.Enabled and not IsScriptGui(gui) then
                                    if _cleanScreenBackup[gui] == nil then _cleanScreenBackup[gui] = true end
                                    gui.Enabled = false
                                end
                            end
                        end)
                    end)
                    NotifySuccess("Clean Screen", "Semua UI game di-hidden! Script UI tetap aktif.")
                else
                    _cleanScreenActive = false
                    if _cleanScreenConn then _cleanScreenConn:Disconnect(); _cleanScreenConn = nil end
                    local restoredCount = 0
                    for gui, originalEnabled in pairs(_cleanScreenBackup) do
                        pcall(function()
                            if gui and gui.Parent then
                                gui.Enabled = originalEnabled
                                restoredCount = restoredCount + 1
                            end
                        end)
                    end
                    _cleanScreenBackup = {}
                    NotifySuccess("Clean Screen", "UI game restored! " .. restoredCount .. " GUI diaktifkan kembali.")
                end
            end
        })

        Section_MiscTab_1:AddToggle("Toggle_DisableVFX", {
            Title = "Disable VFX",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                if Controllers.VFX then
                    if val then

                        if not _backupVFX then _backupVFX = {} end
                        for k, v in pairs(Controllers.VFX) do
                            if type(v) == "function" then
                                _backupVFX[k] = v
                                Controllers.VFX[k] = function() end
                            end
                        end
                    else
                        if _backupVFX then
                            for k, v in pairs(_backupVFX) do
                                Controllers.VFX[k] = v
                            end
                            _backupVFX = nil
                        end
                    end
                end
            end
        })

        local skipCutscene = false
        local replicateConn = nil
        local stopConn = nil
        local originalPlay = nil
        local originalStop = nil
        local cutsceneCtrlRef = nil
        Section_MiscTab_1:AddToggle("Toggle_SkipCutscene", {
            Title = "Skip Cutscene",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                skipCutscene = state
                if state then
                    if not replicateConn then
                        local RE_ReplicateCutscene = GetServerRemote("RE/ReplicateCutscene") or GetServerRemote("ReplicateCutscene")
                        if RE_ReplicateCutscene then
                            replicateConn = RE_ReplicateCutscene.OnClientEvent:Connect(function()
                            end)
                        end
                    end
                    if not stopConn then
                        local RE_StopCutscene = GetServerRemote("RE/StopCutscene") or GetServerRemote("StopCutscene")
                        if RE_StopCutscene then
                            stopConn = RE_StopCutscene.OnClientEvent:Connect(function()
                            end)
                        end
                    end
                    pcall(function()
                        if not cutsceneCtrlRef then
                            cutsceneCtrlRef = require(ReplicatedStorage.Controllers.CutsceneController)
                        end
                        if cutsceneCtrlRef then
                            originalPlay = originalPlay or cutsceneCtrlRef.Play
                            originalStop = originalStop or cutsceneCtrlRef.Stop
                            cutsceneCtrlRef.Play = function() end
                            cutsceneCtrlRef.Stop = function() end
                        end
                    end)
                else
                    if replicateConn then
                        pcall(function() replicateConn:Disconnect() end)
                        replicateConn = nil
                    end
                    if stopConn then
                        pcall(function() stopConn:Disconnect() end)
                        stopConn = nil
                    end
                    if cutsceneCtrlRef then
                        if originalPlay then cutsceneCtrlRef.Play = originalPlay end
                        if originalStop then cutsceneCtrlRef.Stop = originalStop end
                    end
                end
            end
        })

        local delEffects = false
        local effectsConnection = nil
        local effectsLoopThread = nil
        local function hideCosmeticEffect(child)
            if not child or not child.Parent then return end
            local isExactPart = child.Name == "Part"
            local isPureNumber = string.match(child.Name, "^%d+$")
            local isModel = child:IsA("Model")
            if isExactPart or isPureNumber or isModel then return end
            pcall(function()
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false
                    child:Clear()
                elseif child:IsA("Trail") or child:IsA("Beam") or child:IsA("Light") or child:IsA("BillboardGui") or child:IsA("SurfaceGui") then
                    child.Enabled = false
                elseif child:IsA("BasePart") then
                    child.LocalTransparencyModifier = 1
                elseif child:IsA("Decal") or child:IsA("Texture") then
                    child.Transparency = 1
                end
                for _, d in ipairs(child:GetDescendants()) do
                    if d:IsA("ParticleEmitter") then
                        d.Enabled = false
                        d:Clear()
                    elseif d:IsA("Trail") or d:IsA("Beam") or d:IsA("Light") or d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
                        d.Enabled = false
                    elseif d:IsA("BasePart") then
                        d.LocalTransparencyModifier = 1
                    elseif d:IsA("Decal") or d:IsA("Texture") then
                        d.Transparency = 1
                    end
                end
            end)
        end
        local function toggleDisableFishingEffect(state)
            delEffects = state
            if state then
                if effectsLoopThread then task.cancel(effectsLoopThread) end
                effectsLoopThread = task.spawn(function()
                    while delEffects do
                        local cosmetic = workspace:FindFirstChild("CosmeticFolder")
                        if cosmetic then
                            for _, child in ipairs(cosmetic:GetChildren()) do
                                hideCosmeticEffect(child)
                            end
                        end
                        task.wait(0.15)
                    end
                end)
                if not effectsConnection then
                    local cosmetic = workspace:WaitForChild("CosmeticFolder", 5)
                    if cosmetic then
                        effectsConnection = cosmetic.ChildAdded:Connect(function(child)
                            if delEffects then
                                task.wait()
                                hideCosmeticEffect(child)
                            end
                        end)
                    end
                end
                NotifySuccess("Fishing Effect", "Disabled! (effects hidden)")
            else
                if effectsLoopThread then task.cancel(effectsLoopThread); effectsLoopThread = nil end
                if effectsConnection then effectsConnection:Disconnect(); effectsConnection = nil end
                NotifyInfo("Fishing Effect", "Enabled (effects visible)")
            end
        end
        Section_MiscTab_1:AddToggle("Toggle_DisableFishingEffect", {
            Title = "Disable Fishing Effect",
            Default = false,
            Callback = function(val) if not _uiReady then return end; toggleDisableFishingEffect(val) end
        })

        local _fullbrightBackup = {}
        Section_MiscTab_1:AddToggle("Toggle_Fullbright", {
            Title = "Fullbright", Default = false,
            Callback = function(val)
                if not _uiReady then return end
                pcall(function()
                    if val then
                        _fullbrightBackup.Brightness = Lighting.Brightness
                        _fullbrightBackup.ClockTime = Lighting.ClockTime
                        _fullbrightBackup.FogEnd = Lighting.FogEnd
                        _fullbrightBackup.GlobalShadows = Lighting.GlobalShadows
                        _fullbrightBackup.EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale
                        _fullbrightBackup.EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale
                        Lighting.Brightness = 3
                        Lighting.ClockTime = 12
                        Lighting.FogEnd = 1e10
                        Lighting.GlobalShadows = false
                        Lighting.EnvironmentDiffuseScale = 1
                        Lighting.EnvironmentSpecularScale = 1
                        NotifySuccess("Fullbright", "Aktif!")
                    else
                        if _fullbrightBackup.Brightness ~= nil then Lighting.Brightness = _fullbrightBackup.Brightness end
                        if _fullbrightBackup.ClockTime ~= nil then Lighting.ClockTime = _fullbrightBackup.ClockTime end
                        if _fullbrightBackup.FogEnd ~= nil then Lighting.FogEnd = _fullbrightBackup.FogEnd end
                        if _fullbrightBackup.GlobalShadows ~= nil then Lighting.GlobalShadows = _fullbrightBackup.GlobalShadows end
                        if _fullbrightBackup.EnvironmentDiffuseScale ~= nil then Lighting.EnvironmentDiffuseScale = _fullbrightBackup.EnvironmentDiffuseScale end
                        if _fullbrightBackup.EnvironmentSpecularScale ~= nil then Lighting.EnvironmentSpecularScale = _fullbrightBackup.EnvironmentSpecularScale end
                        NotifySuccess("Fullbright", "Dimatikan!")
                    end
                end)
            end
        })

        Section_MiscTab_1:AddToggle("Toggle_DisableFishPopup", {
            Title = "Disable Fish Popup",
            Description = "Matikan pop up gambar ikan besar saat dapat ikan",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                Config.DisableObtained = state
                pcall(function()
                    local ctrl = Controllers.Notification
                    if not ctrl then
                        local ctrls = ReplicatedStorage:FindFirstChild("Controllers")
                        local mod = ctrls and ctrls:FindFirstChild("NotificationController")
                        if mod then
                            ctrl = require(mod)
                            Controllers.Notification = ctrl
                        end
                    end
                    if ctrl then
                        if not ctrl._qhOrigPlaySmall and type(ctrl.PlaySmallItemObtained) == "function" then
                            ctrl._qhOrigPlaySmall = ctrl.PlaySmallItemObtained
                        end
                        if not ctrl._qhOrigAddObtained and type(ctrl.AddObtainedItem) == "function" then
                            ctrl._qhOrigAddObtained = ctrl.AddObtainedItem
                        end
                        if state then
                            ctrl.PlaySmallItemObtained = function() return end
                            ctrl.AddObtainedItem = function() return end
                        else
                            if ctrl._qhOrigPlaySmall then ctrl.PlaySmallItemObtained = ctrl._qhOrigPlaySmall end
                            if ctrl._qhOrigAddObtained then ctrl.AddObtainedItem = ctrl._qhOrigAddObtained end
                        end
                    end
                end)
                pcall(function()
                    local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
                    local smallGui = pg and pg:FindFirstChild("Small Notification")
                    if smallGui and smallGui:IsA("ScreenGui") and state then
                        smallGui.Enabled = false
                    end
                end)
                NotifyInfo("Performance", state and "Pop up ikan dimatikan!" or "Pop up ikan diaktifkan.")
            end
        })

        local Section_MiscTab_3 = MiscTab:AddSection("Anti-AFK", "rbxassetid://10734963400")
        Section_MiscTab_3:AddToggle("Toggle_AntiAFK", {
            Title = "Anti-AFK",
            Default = false,
            Callback = function(value)
                if not _uiReady then return end
                _G.AntiAFKEnabled = value
                local sange = getconnections or get_signal_cons
                if sange then
                    for _, v in next, sange(Players.LocalPlayer.Idled) do
                        if value then
                            v:Disable()
                        else
                            v:Enable()
                        end
                    end
                end
            end
        })

        local Section_DisableNotif = MiscTab:AddSection("Notifications", "rbxassetid://10734963400")
        Section_DisableNotif:AddDropdown("Dropdown_NotifPosition", {
            Title = "Notification Position",
            Description = "Pilih posisi tampilan notifikasi",
            Values = {"Normal (Mid)", "Left", "Right"},
            Default = "Normal (Mid)",
            Callback = function(val)
                local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
                if PlayerGui then
                    local NotifyGui = PlayerGui:FindFirstChild("Text Notifications")
                    if NotifyGui then
                        local Frame = NotifyGui:FindFirstChild("Frame")
                        if Frame then
                            if val == "Normal (Mid)" then
                                Frame.Position = UDim2.new(0.5, 0, 0, 110)
                            elseif val == "Left" then
                                Frame.Position = UDim2.new(0.3, 0, 0, 110)
                            elseif val == "Right" then
                                Frame.Position = UDim2.new(0.7, 0, 0, 110)
                            end
                        end
                    end
                end
            end
        })
    end)
end

if QuestTab then
    pcall(function()

        local function DetectFishRarityFromArgs(args)
            if not args or #args == 0 then return nil end
            local id, metadata = nil, nil

            if type(args[1]) == "number" or type(args[1]) == "string" then
                id = args[1]
                if type(args[2]) == "table" then metadata = args[2] end
            end

            if not id and #args >= 3 then
                if (type(args[2]) == "number" or type(args[2]) == "string") and type(args[3]) == "table" then
                    id = args[2]; metadata = args[3]
                end
            end

            if not id and type(args[1]) == "table" then
                id = args[1].Id or args[1].id
                metadata = args[1].Metadata or args[1].metadata
            end

            if not id then return nil end

            local rarity = "COMMON"
            if metadata and metadata.Rarity then
                rarity = tostring(metadata.Rarity):upper()
            else
                pcall(function()
                    if ItemUtility then
                        local data = ItemUtility:GetItemData(id)
                        if data and data.Probability and data.Probability.Chance and TierUtility then
                            local tierObj = TierUtility:GetTierFromRarity(data.Probability.Chance)
                            if tierObj and tierObj.Name then rarity = tostring(tierObj.Name):upper() end
                        end
                    end
                end)
            end
            return rarity
        end

        local function GetQuestZone()
            local hrp = getHRP()
            if not hrp then return "Unknown" end
            local pos = hrp.Position

            local sisyphusPos = LOCATIONS and LOCATIONS["Sisyphus Statue"] or Vector3.new(-3732.14013671875,-135.07444763183594,-1013.1876831054688)
            local treasurePos = LOCATIONS and LOCATIONS["Treasure Room"] or Vector3.new(-3648.86328125,-268.6123352050781,-1662.415283203125)
            local ancientPos = LOCATIONS and LOCATIONS["Ancient Jungle"] or Vector3.new(1484.5361328125,11.14309024810791,-300.48779296875)
            local sacredPos = LOCATIONS and LOCATIONS["Sacred Temple"] or Vector3.new(1421.6331787109375,4.8749680519104,-659.717041015625)
            local cellarPos = Vector3.new(2139.544677734375,-91.19776916503906,-766.829833984375)

            if typeof(sisyphusPos) == "CFrame" then sisyphusPos = sisyphusPos.Position end
            if typeof(treasurePos) == "CFrame" then treasurePos = treasurePos.Position end
            if typeof(ancientPos) == "CFrame" then ancientPos = ancientPos.Position end
            if typeof(sacredPos) == "CFrame" then sacredPos = sacredPos.Position end

            if (pos - sisyphusPos).Magnitude < 200 then return "Sisyphus" end
            if (pos - treasurePos).Magnitude < 150 then return "TreasureRoom" end
            if (pos - ancientPos).Magnitude < 300 then return "AncientJungle" end
            if (pos - sacredPos).Magnitude < 200 then return "SacredTemple" end
            if (pos - cellarPos).Magnitude < 100 then return "UndergroundCellar" end
            return "Other"
        end

        local function HasRod(rodId)
            local has = false
            pcall(function()
                local replion = GetPlayerDataReplion()
                if not replion then return end
                local inv = replion:GetExpect("Inventory")
                if not inv then return end
                if inv["Fishing Rods"] and type(inv["Fishing Rods"]) == "table" then
                    for _, rod in ipairs(inv["Fishing Rods"]) do
                        if rod and rod.Id and tonumber(rod.Id) == rodId then has = true; break end
                    end
                end
                if not has and inv.Items and type(inv.Items) == "table" then
                    for _, item in ipairs(inv.Items) do
                        if item and item.Id and tonumber(item.Id) == rodId then has = true; break end
                    end
                end
            end)
            return has
        end

        local function CountTranscendedStones()
            local count = 0
            pcall(function()
                local replion = GetPlayerDataReplion()
                if not replion then return end
                local inv = replion:GetExpect("Inventory")
                if not inv or not inv.Items then return end
                for _, item in ipairs(inv.Items) do
                    if item and item.Id and tonumber(item.Id) == 246 then
                        count = count + (item.Quantity or 1)
                    end
                end
            end)
            return count
        end

        local GhostfinQuest = {
            Active = false, Phase = "Idle",
            SecretCaught = 0, MythicCaught = 0, RareEpicCaught = 0,
            Thread = nil, PollThread = nil, Conns = {}, StatusLabel = nil, HooksSetup = false, IsRunning = false,
        }

        local function UpdateGhostfinStatus()
            local hasRod = HasRod(169)
            local txt = ""
            if hasRod then
                txt = "Ghostfin Rod: <font color='#00ff00'>OWNED</font>\nStatus: <font color='#00ff00'>COMPLETE</font>"
            else
                txt = string.format(
                    "Ghostfin Rod: <font color='#ff0000'>NOT OWNED</font>\n" ..
                    "Phase: <font color='#ffff00'>%s</font>\n" ..
                    "Sisyphus: <font color='#00aaff'>%d/1 Secret</font> | <font color='#ff00ff'>%d/3 Mythic</font>\n" ..
                    "Treasure Room: <font color='#00ff00'>%d/300 Rare+Epic</font>",
                    GhostfinQuest.Phase, GhostfinQuest.SecretCaught,
                    GhostfinQuest.MythicCaught, GhostfinQuest.RareEpicCaught
                )
            end
            SafeUpdateParagraph(GhostfinQuest.StatusLabel, txt)
        end

        local function CleanupGhostfinHooks()
            GhostfinQuest.HooksSetup = false
            if GhostfinQuest.PollThread then
                pcall(function() task.cancel(GhostfinQuest.PollThread) end)
                GhostfinQuest.PollThread = nil
            end
            for _, conn in ipairs(GhostfinQuest.Conns) do
                pcall(function() conn:Disconnect() end)
            end
            table.clear(GhostfinQuest.Conns)
            CleanupCatchTrackingHooksIfIdle()
        end

        local function SetupGhostfinHooks()
            if GhostfinQuest.HooksSetup then return end
            GhostfinQuest.HooksSetup = true
            EnsureCatchTrackingHooks()

            local function OnFish(args)
                if not GhostfinQuest.Active then return end
                local rarity = DetectFishRarityFromArgs(args)
                if not rarity then return end
                local zone = GetQuestZone()
                local updated = false

                if zone == "Sisyphus" then
                    if rarity == "SECRET" and GhostfinQuest.SecretCaught < 1 then
                        GhostfinQuest.SecretCaught = GhostfinQuest.SecretCaught + 1
                        updated = true
                        NotifySuccess("Ghostfin Quest", "SECRET caught! (" .. GhostfinQuest.SecretCaught .. "/1)")
                    elseif rarity == "MYTHIC" and GhostfinQuest.MythicCaught < 3 then
                        GhostfinQuest.MythicCaught = GhostfinQuest.MythicCaught + 1
                        updated = true
                        NotifySuccess("Ghostfin Quest", "MYTHIC caught! (" .. GhostfinQuest.MythicCaught .. "/3)")
                    end
                elseif zone == "TreasureRoom" then
                    if (rarity == "RARE" or rarity == "EPIC") and GhostfinQuest.RareEpicCaught < 300 then
                        GhostfinQuest.RareEpicCaught = GhostfinQuest.RareEpicCaught + 1
                        updated = true
                        if GhostfinQuest.RareEpicCaught % 50 == 0 or GhostfinQuest.RareEpicCaught == 300 then
                            NotifyInfo("Ghostfin Quest", "Rare/Epic: " .. GhostfinQuest.RareEpicCaught .. "/300")
                        end
                    end
                end
                if updated then UpdateGhostfinStatus() end
            end

            local lastNotifCount = 0
            GhostfinQuest.PollThread = task.spawn(function()
                while GhostfinQuest.Active do
                    task.wait(1)
                    if not GhostfinQuest.Active then break end
                    local currentNotif = _G.SavedData and _G.SavedData.FishNotif
                    if currentNotif and #currentNotif > 0 then
                        if #currentNotif ~= lastNotifCount then
                            lastNotifCount = #currentNotif
                            OnFish(currentNotif)
                        end
                    end
                end
                GhostfinQuest.PollThread = nil
            end)

            if Events.fishNotif then
                pcall(function() table.insert(GhostfinQuest.Conns, Events.fishNotif.OnClientEvent:Connect(function(...) OnFish({...}) end)) end)
            end
            local fishCaughtRemote = GetServerRemote("RE/FishCaught")
            if fishCaughtRemote then
                pcall(function() table.insert(GhostfinQuest.Conns, fishCaughtRemote.OnClientEvent:Connect(function(...) OnFish({...}) end)) end)
            end
            local caughtVisualRemote = GetServerRemote("RE/CaughtFishVisual")
            if caughtVisualRemote then
                pcall(function() table.insert(GhostfinQuest.Conns, caughtVisualRemote.OnClientEvent:Connect(function(...) OnFish({...}) end)) end)
            end

            pcall(function()
                local replionFolder = ReplicatedStorage:FindFirstChild("Packages")
                if not replionFolder then return end
                local idx = replionFolder:FindFirstChild("_Index")
                if not idx then return end
                local replionMod
                for _, child in ipairs(idx:GetChildren()) do
                    if child.Name:find("ytrev_replion") then replionMod = child:FindFirstChild("replion"); break end
                end
                if not replionMod then return end
                local remotes = replionMod:FindFirstChild("Remotes")
                if not remotes then return end
                local Event = remotes:FindFirstChild("Set")
                if not Event then return end
                table.insert(GhostfinQuest.Conns, Event.OnClientEvent:Connect(function(...)
                    if not GhostfinQuest.Active then return end
                    local Args = {...}
                    if type(Args[2]) == "table" then
                        local category = Args[2][1]
                        local subCategory = Args[2][2]
                        if category == "InventoryNotifications" and subCategory == "Fish" then
                            if _G.SavedData and _G.SavedData.FishNotif and #_G.SavedData.FishNotif > 0 then
                                task.spawn(function() task.wait(0.1); OnFish(_G.SavedData.FishNotif) end)
                            end
                        end
                    end
                end))
            end)
        end

        local function RunGhostfinQuest()
            if GhostfinQuest.IsRunning then return end
            GhostfinQuest.IsRunning = true
            GhostfinQuest.Active = true
            GhostfinQuest.Phase = "Checking"
            UpdateGhostfinStatus()
            SetupGhostfinHooks()

            if HasRod(169) then
                NotifySuccess("Ghostfin Quest", "Ghostfin Rod already owned! Quest complete.")
                GhostfinQuest.Phase = "Completed"
                UpdateGhostfinStatus()
                GhostfinQuest.IsRunning = false
                return
            end

            GhostfinQuest.Phase = "Sisyphus"
            UpdateGhostfinStatus()
            NotifyInfo("Ghostfin Quest", "Phase 1: Sisyphus Statue. TP + Tracking ON.")
            NotifyInfo("Ghostfin Quest", "Turn on Quantum Fishing Beta MANUALLY!")
            teleportTo("Sisyphus Statue")

            while GhostfinQuest.Active and not HasRod(169) do
                if GhostfinQuest.SecretCaught >= 1 and GhostfinQuest.MythicCaught >= 3 then
                    NotifySuccess("Ghostfin Quest", "Phase 1 COMPLETE!")
                    break
                end
                task.wait(5)
                UpdateGhostfinStatus()
            end

            if not GhostfinQuest.Active then GhostfinQuest.IsRunning = false; return end

            GhostfinQuest.Phase = "TreasureRoom"
            UpdateGhostfinStatus()
            NotifyInfo("Ghostfin Quest", "Phase 2: Treasure Room. TP + Tracking ON.")
            teleportTo("Treasure Room")

            while GhostfinQuest.Active and not HasRod(169) do
                if GhostfinQuest.RareEpicCaught >= 300 then
                    NotifySuccess("Ghostfin Quest", "Phase 2 COMPLETE! All requirements done.")
                    GhostfinQuest.Phase = "Completed"
                    UpdateGhostfinStatus()
                    break
                end
                task.wait(5)
                UpdateGhostfinStatus()
            end

            GhostfinQuest.IsRunning = false
            if not GhostfinQuest.Active then GhostfinQuest.Phase = "Idle" end
            CleanupGhostfinHooks()
            UpdateGhostfinStatus()
        end

        local ElementQuest = {
            Active = false, Phase = "Idle",
            AncientJungleSecret = 0, SacredTempleSecret = 0,
            Thread = nil, PollThread = nil, Conns = {}, StatusLabel = nil, HooksSetup = false, IsRunning = false,
        }

        local function UpdateElementStatus()
            local hasGhostfin = HasRod(169)
            local hasElement = HasRod(257)
            local stones = CountTranscendedStones()
            local txt = ""

            if hasElement then
                txt = "Element Rod: <font color='#00ff00'>OWNED</font>\nStatus: <font color='#00ff00'>COMPLETE</font>"
            elseif not hasGhostfin then
                txt = "Element Rod: <font color='#ff0000'>LOCKED</font>\nNeed: <font color='#ffff00'>Ghostfin Rod first!</font>"
            else
                txt = string.format(
                    "Element Rod: <font color='#ffaa00'>IN PROGRESS</font>\n" ..
                    "Phase: <font color='#ffff00'>%s</font>\n" ..
                    "Ancient Jungle Secret: <font color='#00aaff'>%d/1</font>\n" ..
                    "Sacred Temple Secret: <font color='#ff00ff'>%d/1</font>\n" ..
                    "Transcended Stones: <font color='#00ff00'>%d/3</font>",
                    ElementQuest.Phase, ElementQuest.AncientJungleSecret,
                    ElementQuest.SacredTempleSecret, stones
                )
            end
            SafeUpdateParagraph(ElementQuest.StatusLabel, txt)
        end

        local function CleanupElementHooks()
            ElementQuest.HooksSetup = false
            if ElementQuest.PollThread then
                pcall(function() task.cancel(ElementQuest.PollThread) end)
                ElementQuest.PollThread = nil
            end
            for _, conn in ipairs(ElementQuest.Conns) do
                pcall(function() conn:Disconnect() end)
            end
            table.clear(ElementQuest.Conns)
            CleanupCatchTrackingHooksIfIdle()
        end

        local function SetupElementHooks()
            if ElementQuest.HooksSetup then return end
            ElementQuest.HooksSetup = true
            EnsureCatchTrackingHooks()

            local function OnFish(args)
                if not ElementQuest.Active then return end
                local rarity = DetectFishRarityFromArgs(args)
                if not rarity or rarity ~= "SECRET" then return end
                local zone = GetQuestZone()
                local updated = false

                if zone == "AncientJungle" and ElementQuest.AncientJungleSecret < 1 then
                    ElementQuest.AncientJungleSecret = ElementQuest.AncientJungleSecret + 1
                    updated = true
                    NotifySuccess("Element Quest", "Ancient Jungle SECRET caught! (1/1)")
                elseif zone == "SacredTemple" and ElementQuest.SacredTempleSecret < 1 then
                    ElementQuest.SacredTempleSecret = ElementQuest.SacredTempleSecret + 1
                    updated = true
                    NotifySuccess("Element Quest", "Sacred Temple SECRET caught! (1/1)")
                end
                if updated then UpdateElementStatus() end
            end

            local lastNotifCount = 0
            ElementQuest.PollThread = task.spawn(function()
                while ElementQuest.Active do
                    task.wait(1)
                    if not ElementQuest.Active then break end
                    local currentNotif = _G.SavedData and _G.SavedData.FishNotif
                    if currentNotif and #currentNotif > 0 then
                        if #currentNotif ~= lastNotifCount then
                            lastNotifCount = #currentNotif
                            OnFish(currentNotif)
                        end
                    end
                end
                ElementQuest.PollThread = nil
            end)

            if Events.fishNotif then
                pcall(function() table.insert(ElementQuest.Conns, Events.fishNotif.OnClientEvent:Connect(function(...) OnFish({...}) end)) end)
            end
            local fishCaughtRemote = GetServerRemote("RE/FishCaught")
            if fishCaughtRemote then
                pcall(function() table.insert(ElementQuest.Conns, fishCaughtRemote.OnClientEvent:Connect(function(...) OnFish({...}) end)) end)
            end
            local caughtVisualRemote = GetServerRemote("RE/CaughtFishVisual")
            if caughtVisualRemote then
                pcall(function() table.insert(ElementQuest.Conns, caughtVisualRemote.OnClientEvent:Connect(function(...) OnFish({...}) end)) end)
            end
        end

        local function RunElementQuest()
            if ElementQuest.IsRunning then return end
            ElementQuest.IsRunning = true
            ElementQuest.Active = true
            ElementQuest.Phase = "Checking"
            UpdateElementStatus()
            SetupElementHooks()

            if HasRod(257) then
                NotifySuccess("Element Quest", "Element Rod already owned! Quest complete.")
                ElementQuest.Phase = "Completed"
                UpdateElementStatus()
                ElementQuest.IsRunning = false
                return
            end

            if not HasRod(169) then
                NotifyError("Element Quest", "You need Ghostfin Rod first! Do Ghostfin Quest.")
                ElementQuest.Phase = "Locked"
                UpdateElementStatus()
                ElementQuest.IsRunning = false
                return
            end

            ElementQuest.Phase = "AncientJungle"
            UpdateElementStatus()
            NotifyInfo("Element Quest", "Phase 1: Ancient Jungle. Catch 1 SECRET.")
            NotifyInfo("Element Quest", "Turn on Quantum Fishing Beta MANUALLY!")
            teleportTo("Ancient Jungle")

            while ElementQuest.Active and not HasRod(257) do
                if ElementQuest.AncientJungleSecret >= 1 then
                    NotifySuccess("Element Quest", "Phase 1 COMPLETE!")
                    break
                end
                task.wait(5)
                UpdateElementStatus()
            end

            if not ElementQuest.Active then ElementQuest.IsRunning = false; return end

            ElementQuest.Phase = "SacredTemple"
            UpdateElementStatus()
            NotifyInfo("Element Quest", "Phase 2: Sacred Temple. Catch 1 SECRET.")
            teleportTo("Sacred Temple")

            while ElementQuest.Active and not HasRod(257) do
                if ElementQuest.SacredTempleSecret >= 1 then
                    NotifySuccess("Element Quest", "Phase 2 COMPLETE!")
                    break
                end
                task.wait(5)
                UpdateElementStatus()
            end

            if not ElementQuest.Active then ElementQuest.IsRunning = false; return end

            ElementQuest.Phase = "TranscendedStones"
            UpdateElementStatus()
            NotifyInfo("Element Quest", "Phase 3: Make 3 Transcended Stones at Temple Guardian.")
            NotifyInfo("Element Quest", "Use 'Auto Make Transcended Stones' in MainTab!")
            teleportTo("Sacred Temple")

            while ElementQuest.Active and not HasRod(257) do
                local stones = CountTranscendedStones()
                if stones >= 3 then
                    NotifySuccess("Element Quest", "Phase 3 COMPLETE! " .. stones .. " stones ready.")
                    break
                end
                task.wait(5)
                UpdateElementStatus()
            end

            if not ElementQuest.Active then ElementQuest.IsRunning = false; return end

            ElementQuest.Phase = "Claim"
            UpdateElementStatus()
            NotifyInfo("Element Quest", "Phase 4: Go to Underground Cellar to claim Element Rod!")
            teleportTo("Underground Cellar")

            while ElementQuest.Active and not HasRod(257) do
                task.wait(5)
                UpdateElementStatus()
            end

            if HasRod(257) then
                ElementQuest.Phase = "Completed"
                NotifySuccess("Element Quest", "ELEMENT ROD CLAIMED! Quest complete!")
            end

            ElementQuest.IsRunning = false
            if not ElementQuest.Active then ElementQuest.Phase = "Idle" end
            CleanupElementHooks()
            UpdateElementStatus()
        end

        local Section_QuestTab_1 = QuestTab:AddSection("Ghostfin Quest", "rbxassetid://10723367380")
        Section_QuestTab_1:AddParagraph({
            Title = "Deep Sea Quest Info",
            Content = "Requirements for Ghostfin Rod (ID 169):\n1. Catch 1 SECRET at Sisyphus Statue\n2. Catch 3 MYTHIC at Sisyphus Statue\n3. Catch 300 RARE/EPIC in Treasure Room\n4. Earn 1M Coins (manual)\n\nEnable toggle -> Auto TP + Tracking. Turn on Quantum Fishing Beta MANUALLY."
        })

        GhostfinQuest.StatusLabel = Section_QuestTab_1:AddParagraph({
            Title = "Ghostfin Status",
            Content = "Ghostfin Rod: <font color='#ff0000'>NOT OWNED</font>\nPhase: Idle\nClick Refresh to check."
        })

        Section_QuestTab_1:AddButton({
            Title = "Refresh Ghostfin Status",
            Callback = function()
                pcall(function()
                    UpdateGhostfinStatus()
                    if HasRod(169) then NotifySuccess("Ghostfin Quest", "Ghostfin Rod OWNED!")
                    else NotifyInfo("Ghostfin Quest", "Not owned yet. Keep fishing!") end
                end)
            end
        })

        Section_QuestTab_1:AddToggle("Toggle_AutoGhostfinQuestBETA", {
            Title = "Auto Ghostfin",
            Description = "Auto TP + Tracking. You MUST turn on Quantum Fishing Beta manually!",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                pcall(function()
                    if val then
                        GhostfinQuest.SecretCaught = 0
                        GhostfinQuest.MythicCaught = 0
                        GhostfinQuest.RareEpicCaught = 0
                        GhostfinQuest.Thread = task.spawn(function() pcall(RunGhostfinQuest) end)
                        NotifySuccess("Ghostfin Quest", "Auto Quest ACTIVE! Now turn on Quantum Fishing Beta!")
                    else
                        GhostfinQuest.Active = false
                        if GhostfinQuest.Thread then pcall(function() task.cancel(GhostfinQuest.Thread) end); GhostfinQuest.Thread = nil end
                        CleanupGhostfinHooks()
                        GhostfinQuest.Phase = "Idle"
                        GhostfinQuest.IsRunning = false
                        UpdateGhostfinStatus()
                        NotifyWarning("Ghostfin Quest", "Stopped.")
                    end
                end)
            end
        })

        Section_QuestTab_1:AddButton({
            Title = "TP Sisyphus",
            Callback = function()
                pcall(function() teleportTo("Sisyphus Statue"); NotifySuccess("Quest", "Teleported!") end)
            end
        })
        Section_QuestTab_1:AddButton({
            Title = "TP Treasure Room",
            Callback = function()
                pcall(function() teleportTo("Treasure Room"); NotifySuccess("Quest", "Teleported!") end)
            end
        })

        local Section_QuestTab_2 = QuestTab:AddSection("Element Quest", "rbxassetid://10723367380")
        Section_QuestTab_2:AddParagraph({
            Title = "Element Rod Info",
            Content = "Best rod in Fish It! (1111% Luck, 130% Speed, 900k kg)\n\n1. Own Ghostfinn Rod\n2. Catch 1 Secret at Ancient Jungle\n3. Catch 1 Secret at Sacred Temple\n4. Create 3 Transcended Stones\n5. Claim at Underground Cellar (NIGHT)\n\nEnable toggle -> Auto TP + Tracking. Turn on Quantum Fishing Beta MANUALLY."
        })

        ElementQuest.StatusLabel = Section_QuestTab_2:AddParagraph({
            Title = "Element Status",
            Content = "Element Rod: <font color='#ff0000'>LOCKED</font>\nNeed Ghostfin Rod first."
        })

        Section_QuestTab_2:AddButton({
            Title = "Refresh Element Status",
            Callback = function()
                pcall(function()
                    UpdateElementStatus()
                    if HasRod(257) then NotifySuccess("Element Quest", "Element Rod OWNED!")
                    elseif not HasRod(169) then NotifyWarning("Element Quest", "Need Ghostfin Rod first!")
                    else NotifyInfo("Element Quest", "In progress...") end
                end)
            end
        })

        Section_QuestTab_2:AddToggle("Toggle_AutoElementQuestBETA", {
            Title = "Auto Element",
            Description = "Auto TP + Tracking. You MUST turn on Quantum Fishing Beta manually!",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                pcall(function()
                    if val then
                        ElementQuest.AncientJungleSecret = 0
                        ElementQuest.SacredTempleSecret = 0
                        ElementQuest.Thread = task.spawn(function() pcall(RunElementQuest) end)
                        NotifySuccess("Element Quest", "Auto Quest ACTIVE! Now turn on Quantum Fishing Beta!")
                    else
                        ElementQuest.Active = false
                        if ElementQuest.Thread then pcall(function() task.cancel(ElementQuest.Thread) end); ElementQuest.Thread = nil end
                        CleanupElementHooks()
                        ElementQuest.Phase = "Idle"
                        ElementQuest.IsRunning = false
                        UpdateElementStatus()
                        NotifyWarning("Element Quest", "Stopped.")
                    end
                end)
            end
        })

        Section_QuestTab_2:AddButton({
            Title = "TP Ancient Jungle",
            Callback = function()
                pcall(function() teleportTo("Ancient Jungle"); NotifySuccess("Element", "Teleported!") end)
            end
        })
        Section_QuestTab_2:AddButton({
            Title = "TP Sacred Temple",
            Callback = function()
                pcall(function() teleportTo("Sacred Temple"); NotifySuccess("Element", "Teleported!") end)
            end
        })
        Section_QuestTab_2:AddButton({
            Title = "TP Cellar",
            Callback = function()
                pcall(function()
                    local hrp = getHRP()
                    if hrp then TeleportTo(CFrame.new(2139.544677734375, -91.19776916503906, -766.829833984375)) end
                    NotifySuccess("Element", "Teleported to Underground Cellar!")
                end)
            end
        })
        Section_QuestTab_2:AddButton({
            Title = "TP Temple Top",
            Description = "For making Transcended Stones",
            Callback = function()
                pcall(function()
                    local hrp = getHRP()
                    if hrp then TeleportTo(CFrame.new(1479.587, 128.295, -604.224)) end
                    NotifySuccess("Element", "Teleported to Temple Guardian!")
                end)
            end
        })

        local Section_QuestTab_LostOverboard = QuestTab:AddSection("Lost Overboard", "rbxassetid://10723367380")
        local LOST_OVERBOARD_ITEMS = {
            { id = 1391, name = "Brass Spyglass" },
            { id = 1392, name = "Drawing Compass" },
            { id = 1393, name = "Astrolabe" },
        }
        local lostOverboardAutoActive = false
        local lostOverboardThread = nil
        local lostOverboardTeleported = false

        local LostOverboardStatusLabel = Section_QuestTab_LostOverboard:AddParagraph({
            Title = "Lost Overboard Status",
            Content = "Brass Spyglass : 0/1\nDrawing Compass : 0/1\nAstrolabe : 0/1\nAuto TP : OFF"
        })

        local function getLostOverboardCounts()
            local counts = { [1391] = 0, [1392] = 0, [1393] = 0 }
            pcall(function()
                local replion = GetPlayerDataReplion()
                if replion then
                    local inv = replion:GetExpect("Inventory")
                    if type(inv) == "table" then
                        for _, bucket in pairs(inv) do
                            if type(bucket) == "table" then
                                for _, entry in pairs(bucket) do
                                    if type(entry) == "table" and entry.Id then
                                        local idNum = tonumber(entry.Id)
                                        if idNum and counts[idNum] ~= nil then
                                            counts[idNum] = counts[idNum] + (tonumber(entry.Quantity) or 1)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)

            pcall(function()
                local containers = { LocalPlayer and LocalPlayer:FindFirstChild("Backpack"), LocalPlayer and LocalPlayer.Character }
                for _, container in ipairs(containers) do
                    if container then
                        for _, tool in ipairs(container:GetChildren()) do
                            if tool:IsA("Tool") then
                                local idNum = tonumber(tool:GetAttribute("ItemId") or tool:GetAttribute("Id"))
                                if idNum and counts[idNum] ~= nil and counts[idNum] == 0 then
                                    counts[idNum] = 1
                                end
                            end
                        end
                    end
                end
            end)
            return counts
        end

        local function teleportToSkyCartographer()
            local npcFolder = workspace:FindFirstChild("NPC")
            local carto = npcFolder and npcFolder:FindFirstChild("Sky Cartographer")
            if not carto and LOCATIONS["Highwind Isles"] then
                TeleportTo(LOCATIONS["Highwind Isles"])
                for _ = 1, 25 do
                    task.wait(0.1)
                    npcFolder = workspace:FindFirstChild("NPC")
                    carto = npcFolder and npcFolder:FindFirstChild("Sky Cartographer")
                    if carto then break end
                end
            end
            if carto then
                TeleportTo(carto:GetPivot() * CFrame.new(0, 0, -4))
                task.wait(0.15)
                TeleportTo(carto:GetPivot() * CFrame.new(0, 0, -4))
                return true
            end
            return false
        end

        local function updateLostOverboardUI()
            local counts = getLostOverboardCounts()
            local lines = {}
            local doneCount = 0
            for _, item in ipairs(LOST_OVERBOARD_ITEMS) do
                local owned = counts[item.id] or 0
                local capped = owned > 0 and 1 or 0
                if capped == 1 then doneCount = doneCount + 1 end
                local color = capped == 1 and "#39FF14" or "#FFD700"
                table.insert(lines, string.format("%s : <font color='%s'>%d/1</font>", item.name, color, capped))
            end
            table.insert(lines, string.format("Auto TP : %s", lostOverboardAutoActive and "<font color='#39FF14'>ON</font>" or "<font color='#B4B4B4'>OFF</font>"))
            SafeUpdateParagraph(LostOverboardStatusLabel, table.concat(lines, "\n"))
            return doneCount == #LOST_OVERBOARD_ITEMS, counts
        end

        Section_QuestTab_LostOverboard:AddToggle("Toggle_AutoLostOverboard", {
            Title = "Auto Lost Overboard",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                lostOverboardAutoActive = state
                if lostOverboardThread then
                    pcall(function() task.cancel(lostOverboardThread) end)
                    lostOverboardThread = nil
                end

                if state then
                    lostOverboardTeleported = false
                    lostOverboardThread = task.spawn(function()
                        while lostOverboardAutoActive do
                            local isComplete = updateLostOverboardUI()
                            if isComplete and not lostOverboardTeleported then
                                lostOverboardTeleported = true
                                NotifySuccess("Lost Overboard", "All 3 items collected! Teleporting to Sky Cartographer...")
                                if teleportToSkyCartographer() then
                                    NotifySuccess("Lost Overboard", "Teleported to Sky Cartographer!")
                                else
                                    NotifyWarning("Lost Overboard", "Sky Cartographer not found!")
                                end
                            elseif not isComplete then
                                lostOverboardTeleported = false
                            end
                            task.wait(0.8)
                        end
                        lostOverboardThread = nil
                    end)
                    NotifySuccess("Lost Overboard", "Tracking 3 quest items!")
                else
                    updateLostOverboardUI()
                    NotifyInfo("Lost Overboard", "Stopped tracking.")
                end
            end
        })

        Section_QuestTab_LostOverboard:AddButton({
            Title = "Check Items",
            Callback = function()
                local isComplete = updateLostOverboardUI()
                if isComplete then
                    NotifySuccess("Lost Overboard", "All 3 items complete (1/1)!")
                else
                    NotifyInfo("Lost Overboard", "Item counts refreshed.")
                end
            end
        })

        Section_QuestTab_LostOverboard:AddButton({
            Title = "TP Cartographer",
            Callback = function()
                task.spawn(function()
                    if teleportToSkyCartographer() then
                        NotifySuccess("Lost Overboard", "Teleported to Sky Cartographer!")
                    else
                        NotifyWarning("Lost Overboard", "Sky Cartographer not found!")
                    end
                end)
            end
        })

        task.defer(updateLostOverboardUI)

        _G.ESP_Master = false
        if _G.ESP_Treasure == nil then _G.ESP_Treasure = true end
        if _G.ESP_Hunt == nil then _G.ESP_Hunt = true end
        if _G.ESP_Veilshard == nil then _G.ESP_Veilshard = true end
        if _G.ESP_Crystal == nil then _G.ESP_Crystal = true end
        if _G.ESP_Player == nil then _G.ESP_Player = true end

        local ESP_Cache = {}

        local ESP_Colors = {
            Treasure = Color3.fromRGB(255, 215, 0),
            Hunt = Color3.fromRGB(255, 80, 80),
            Veilshard = Color3.fromRGB(190, 80, 255),
            Crystal = Color3.fromRGB(0, 230, 255),
            Player = Color3.fromRGB(50, 255, 126)
        }

        local function ClearAllESP()
            for inst, data in pairs(ESP_Cache) do
                pcall(function()
                    if data.Billboard then data.Billboard:Destroy() end
                end)
            end
            table.clear(ESP_Cache)
        end

        local function GetTargetPart(inst)
            if not inst or not inst.Parent then return nil end
            if inst:IsA("BasePart") then return inst end
            if inst:IsA("Model") then
                if inst.PrimaryPart and inst.PrimaryPart:IsA("BasePart") and inst.PrimaryPart.Parent then
                    return inst.PrimaryPart
                end
                local head = inst:FindFirstChild("Head")
                if head and head:IsA("BasePart") then return head end
                local hrp = inst:FindFirstChild("HumanoidRootPart")
                if hrp and hrp:IsA("BasePart") then return hrp end
                return inst:FindFirstChildWhichIsA("BasePart")
            end
            return nil
        end

        local function CreateESPItem(inst, targetPart, displayName, categoryLabel, color)
            if not targetPart or not targetPart.Parent then return nil end

            local existing = targetPart:FindFirstChild("QuantumESP")
            if existing then pcall(function() existing:Destroy() end) end

            local bb = Instance.new("BillboardGui")
            bb.Name = "QuantumESP"
            bb.Adornee = targetPart
            bb.Size = UDim2.new(0, 190, 0, 28)
            bb.StudsOffset = Vector3.new(0, 2.5, 0)
            bb.AlwaysOnTop = true
            bb.MaxDistance = math.huge
            bb.LightInfluence = 0
            bb.ClipsDescendants = false
            bb.ResetOnSpawn = false

            local textLabel = Instance.new("TextLabel")
            textLabel.Size = UDim2.new(1, 0, 1, 0)
            textLabel.BackgroundTransparency = 1
            textLabel.Font = Enum.Font.GothamBold
            textLabel.TextSize = 13
            textLabel.TextColor3 = color
            textLabel.TextStrokeTransparency = 0
            textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            textLabel.Text = "[" .. categoryLabel .. "] " .. displayName
            textLabel.Parent = bb

            bb.Parent = targetPart

            local cacheEntry = {
                Billboard = bb,
                TextLabel = textLabel,
                TargetPart = targetPart,
                TargetInst = inst,
                Category = categoryLabel,
                DisplayName = displayName,
                Color = color
            }
            ESP_Cache[inst] = cacheEntry
            return cacheEntry
        end

        local function UpdateESPEngine()
            if not _G.ESP_Master then
                if next(ESP_Cache) ~= nil then
                    ClearAllESP()
                end
                return
            end

            local char = LocalPlayer.Character
            local localHrp = char and char:FindFirstChild("HumanoidRootPart")
            local localPos = localHrp and localHrp.Position or Vector3.new(0, 0, 0)

            local activeItems = {}

            if _G.ESP_Player then
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character and p.Character.Parent then
                        local pChar = p.Character
                        local hum = pChar:FindFirstChildOfClass("Humanoid")
                        if not hum or hum.Health > 0 then
                            local targetPart = pChar:FindFirstChild("HumanoidRootPart") or pChar:FindFirstChild("Head") or pChar.PrimaryPart
                            if targetPart and targetPart.Parent then
                                activeItems[pChar] = {
                                    TargetPart = targetPart,
                                    Category = "Player",
                                    DisplayName = p.DisplayName or p.Name,
                                    Color = ESP_Colors.Player
                                }
                            end
                        end
                    end
                end
            end

            if _G.ESP_Treasure then
                local storage = Workspace:FindFirstChild("PirateChestStorage")
                if storage then
                    for _, chest in ipairs(storage:GetChildren()) do
                        local targetPart = findPirateChestPart(chest) or GetTargetPart(chest)
                        if targetPart and targetPart.Parent then
                            activeItems[chest] = {
                                TargetPart = targetPart,
                                Category = "Treasure",
                                DisplayName = "Pirate Chest",
                                Color = ESP_Colors.Treasure
                            }
                        end
                    end
                end

                local wreckage = Workspace:FindFirstChild("Sunken Wreckage")
                if wreckage then
                    for _, desc in ipairs(wreckage:GetDescendants()) do
                        local nameLower = desc.Name:lower()
                        local isChest = nameLower:find("chest") or nameLower:find("treasure") or nameLower:find("peti") or nameLower:find("loot") or nameLower:find("reward")
                        local hasInteraction = desc:FindFirstChildWhichIsA("ProximityPrompt") or desc:FindFirstChildWhichIsA("ClickDetector") or desc:IsA("ProximityPrompt") or desc:IsA("ClickDetector")
                        if isChest or hasInteraction then
                            local chestModel = desc:IsA("Model") and desc or (desc.Parent:IsA("Model") and desc.Parent or desc)
                            local targetPart = GetTargetPart(chestModel)
                            if targetPart and targetPart.Parent and not activeItems[chestModel] then
                                activeItems[chestModel] = {
                                    TargetPart = targetPart,
                                    Category = "Treasure",
                                    DisplayName = "Sunken Chest",
                                    Color = ESP_Colors.Treasure
                                }
                            end
                        end
                    end
                end

                local treasureFolder = Workspace:FindFirstChild("Treasure") or Workspace:FindFirstChild("Chests")
                if treasureFolder then
                    for _, chest in ipairs(treasureFolder:GetChildren()) do
                        local targetPart = GetTargetPart(chest)
                        if targetPart and targetPart.Parent and not activeItems[chest] then
                            activeItems[chest] = {
                                TargetPart = targetPart,
                                Category = "Treasure",
                                DisplayName = chest.Name,
                                Color = ESP_Colors.Treasure
                            }
                        end
                    end
                end
            end

            if _G.ESP_Hunt then
                local wreckage = Workspace:FindFirstChild("Sunken Wreckage")
                if wreckage and wreckage.Parent then
                    local targetPart = GetTargetPart(wreckage)
                    if targetPart and targetPart.Parent and not activeItems[wreckage] then
                        activeItems[wreckage] = {
                            TargetPart = targetPart,
                            Category = "Hunt",
                            DisplayName = "Sunken Wreckage",
                            Color = ESP_Colors.Hunt
                        }
                    end
                end

                local menuRings = Workspace:FindFirstChild("!!! MENU RINGS")
                if menuRings then
                    local props = menuRings:FindFirstChild("Props")
                    if props then
                        local model = props:FindFirstChild("Model")
                        if model and model.PrimaryPart then
                            activeItems[model] = {
                                TargetPart = model.PrimaryPart,
                                Category = "Hunt",
                                DisplayName = "Worm Hunt",
                                Color = ESP_Colors.Hunt
                            }
                        end
                    end
                end

                local knownHunts = {
                    ["Megalodon Hunt"] = "Megalodon Hunt",
                    ["Dark Megalodon Hunt"] = "Dark Megalodon Hunt",
                    ["Ghost Shark Hunt"] = "Ghost Shark Hunt",
                    ["Shark Hunt"] = "Shark Hunt",
                    ["Glacial Serpent Hunt"] = "Glacial Serpent Hunt",
                    ["Shocked"] = "Thunderzilla Event",
                    ["Thunderzilla"] = "Thunderzilla Event",
                    ["Thunderzilla Hunt"] = "Thunderzilla Event",
                    ["Worm Hunt"] = "Worm Hunt",
                    ["Whirlpool"] = "Whirlpool",
                    ["Meteor"] = "Meteor Event"
                }

                for _, child in ipairs(Workspace:GetChildren()) do
                    local cName = child.Name
                    local matchedTitle = knownHunts[cName]
                    if not matchedTitle then
                        local nameLower = cName:lower()
                        if nameLower:find("megalodon") or nameLower:find("shark hunt") or nameLower:find("serpent hunt") or nameLower:find("ghost shark") or nameLower:find("thunderzilla") then
                            matchedTitle = cName
                        end
                    end

                    if matchedTitle then
                        local targetPart = GetTargetPart(child)
                        if targetPart and targetPart.Parent and not activeItems[child] then
                            activeItems[child] = {
                                TargetPart = targetPart,
                                Category = "Hunt",
                                DisplayName = matchedTitle,
                                Color = ESP_Colors.Hunt
                            }
                        end
                    end
                end

                local zones = Workspace:FindFirstChild("Zones")
                if zones then
                    local levi = zones:FindFirstChild("Leviathan's Den")
                    if levi and not activeItems[levi] then
                        local targetPart = GetTargetPart(levi)
                        if targetPart then
                            activeItems[levi] = {
                                TargetPart = targetPart,
                                Category = "Hunt",
                                DisplayName = "Leviathan's Den",
                                Color = ESP_Colors.Hunt
                            }
                        end
                    end
                end
            end

            if _G.ESP_Veilshard then
                local islands = Workspace:FindFirstChild("Islands")
                if islands then
                    local lavaBasin = islands:FindFirstChild("Lava Basin")
                    if lavaBasin then
                        local crystalsFolder = lavaBasin:FindFirstChild("Crystals")
                        if crystalsFolder then
                            for _, crystal in ipairs(crystalsFolder:GetChildren()) do
                                if crystal:IsA("Model") and (crystal.Name == "Crystal" or crystal.Name:find("Crystal")) then
                                    local isMineable = false
                                    for _, child in ipairs(crystal:GetDescendants()) do
                                        if child:IsA("BasePart") then
                                            local color = child.Color
                                            if (color.R > 0.4 and color.B > 0.5 and color.G < 0.3) or child:FindFirstChild("Mineable") or child:GetAttribute("Mineable") == true then
                                                isMineable = true
                                                break
                                            end
                                        elseif (child:IsA("ProximityPrompt") and child.Enabled) or child:IsA("ClickDetector") then
                                            isMineable = true
                                            break
                                        end
                                    end
                                    if isMineable then
                                        local targetPart = crystal.PrimaryPart or crystal:FindFirstChildWhichIsA("BasePart")
                                        if targetPart and targetPart.Parent and not activeItems[crystal] then
                                            activeItems[crystal] = {
                                                TargetPart = targetPart,
                                                Category = "Veilshard",
                                                DisplayName = "Veilshard Crystal",
                                                Color = ESP_Colors.Veilshard
                                            }
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
            if _G.ESP_Crystal then
                local islandsFolder = Workspace:FindFirstChild("Islands")
                local searchContainers = {}
                if islandsFolder then
                    local crystalDepth = islandsFolder:FindFirstChild("Crystal Depth")
                    if crystalDepth then table.insert(searchContainers, crystalDepth) end
                end
                local directDepth = Workspace:FindFirstChild("Crystal Depth")
                if directDepth and not table.find(searchContainers, directDepth) then
                    table.insert(searchContainers, directDepth)
                end
                local directCrystals = Workspace:FindFirstChild("Crystals")
                if directCrystals and not table.find(searchContainers, directCrystals) then
                    table.insert(searchContainers, directCrystals)
                end

                for _, container in ipairs(searchContainers) do
                    for _, desc in ipairs(container:GetDescendants()) do
                        if desc:IsA("ProximityPrompt") and desc.Enabled then
                            local actText = (desc.ActionText or ""):lower()
                            local objText = (desc.ObjectText or ""):lower()
                            local isIgnored = actText:find("talk") or actText:find("shop") or actText:find("buy") or actText:find("sell") or actText:find("boat") or actText:find("chest") or actText:find("peti") or objText:find("chest") or objText:find("merchant") or objText:find("boat") or objText:find("npc")

                            if not isIgnored then
                                local targetPart = desc.Parent and (desc.Parent:IsA("BasePart") and desc.Parent or (desc.Parent:IsA("Model") and (desc.Parent.PrimaryPart or desc.Parent:FindFirstChildWhichIsA("BasePart"))))
                                if targetPart and targetPart:IsDescendantOf(Workspace) and targetPart.Transparency < 0.95 then
                                    local model = desc:FindFirstAncestorWhichIsA("Model") or targetPart
                                    if not activeItems[model] and not activeItems[targetPart] then
                                        activeItems[model] = {
                                            TargetPart = targetPart,
                                            Category = "Crystal",
                                            DisplayName = "Crystal Depth",
                                            Color = ESP_Colors.Crystal
                                        }
                                    end
                                end
                            end
                        end
                    end
                end
            end

            for inst, info in pairs(activeItems) do
                local entry = ESP_Cache[inst]
                if not entry or not entry.Billboard or not entry.Billboard.Parent or entry.TargetPart ~= info.TargetPart then
                    entry = CreateESPItem(inst, info.TargetPart, info.DisplayName, info.Category, info.Color)
                end
                if entry and entry.TextLabel and entry.TargetPart and entry.TargetPart.Parent then
                    local dist = math.floor((entry.TargetPart.Position - localPos).Magnitude)
                    entry.TextLabel.Text = string.format("[%s] %s [%dm]", info.Category, info.DisplayName, dist)
                end
            end

            for inst, entry in pairs(ESP_Cache) do
                if not activeItems[inst] or not inst.Parent or not entry.TargetPart or not entry.TargetPart.Parent then
                    pcall(function()
                        if entry.Billboard then entry.Billboard:Destroy() end
                    end)
                    ESP_Cache[inst] = nil
                end
            end
        end

        local espLoopThread = nil

        if VisualTab then
            pcall(function()
                local Section_VisualTab_ESP = VisualTab:AddSection("ESP", "rbxassetid://10723346959")

                Section_VisualTab_ESP:AddToggle("Toggle_EnableESP", {
                    Title = "Enable ESP",
                    Description = "Aktifkan master ESP",
                    Default = false,
                    Callback = function(val)
                        if not _uiReady then return end
                        _G.ESP_Master = val
                        if val then
                            if espLoopThread then
                                pcall(function() task.cancel(espLoopThread) end)
                            end
                            espLoopThread = task.spawn(function()
                                while _G.ESP_Master do
                                    pcall(UpdateESPEngine)
                                    task.wait(0.2)
                                end
                                espLoopThread = nil
                            end)
                        else
                            if espLoopThread then
                                pcall(function() task.cancel(espLoopThread) end)
                                espLoopThread = nil
                            end
                            ClearAllESP()
                        end
                    end
                })

                Section_VisualTab_ESP:AddToggle("Toggle_ESPTreasureItem", {
                    Title = "ESP Treasure",
                    Description = "Menampilkan lokasi Treasure & Pirate Chest",
                    Default = true,
                    Callback = function(val)
                        _G.ESP_Treasure = val
                    end
                })

                Section_VisualTab_ESP:AddToggle("Toggle_ESPHunt", {
                    Title = "ESP Hunt",
                    Description = "Menampilkan lokasi Sunken Wreckage & Hunt Event",
                    Default = true,
                    Callback = function(val)
                        _G.ESP_Hunt = val
                    end
                })

                Section_VisualTab_ESP:AddToggle("Toggle_ESPCrystalVeilshard", {
                    Title = "ESP Veilshard",
                    Description = "Menampilkan lokasi Veilshard Crystal",
                    Default = true,
                    Callback = function(val)
                        _G.ESP_Veilshard = val
                    end
                })

                Section_VisualTab_ESP:AddToggle("Toggle_ESPCrystal", {
                    Title = "ESP Crystal",
                    Description = "Menampilkan lokasi Normal Crystal",
                    Default = true,
                    Callback = function(val)
                        _G.ESP_Crystal = val
                    end
                })

                Section_VisualTab_ESP:AddToggle("Toggle_ESPPlayer", {
                    Title = "ESP Player",
                    Description = "Menampilkan lokasi Player lain di server",
                    Default = true,
                    Callback = function(val)
                        _G.ESP_Player = val
                    end
                })

                local Section_VisualTab_ColorRes = VisualTab:AddSection("Color Resolution", "rbxassetid://10723346959")

                local function ApplyColorResolution(resName)
                    pcall(function()
                        local Lighting = game:GetService("Lighting")

                        local cc = Lighting:FindFirstChild("QH_ColorResolution_CC")
                        if not cc then
                            cc = Instance.new("ColorCorrectionEffect")
                            cc.Name = "QH_ColorResolution_CC"
                            cc.Parent = Lighting
                        end

                        local bloom = Lighting:FindFirstChild("QH_ColorResolution_Bloom")
                        if not bloom then
                            bloom = Instance.new("BloomEffect")
                            bloom.Name = "QH_ColorResolution_Bloom"
                            bloom.Parent = Lighting
                        end

                        local sunRays = Lighting:FindFirstChild("QH_ColorResolution_SunRays")
                        if not sunRays then
                            sunRays = Instance.new("SunRaysEffect")
                            sunRays.Name = "QH_ColorResolution_SunRays"
                            sunRays.Parent = Lighting
                        end

                        local res = tostring(resName)

                        if string.find(res, "240p") then
                            cc.Enabled = true
                            cc.Brightness = 0
                            cc.Contrast = -0.05
                            cc.Saturation = -0.1
                            cc.TintColor = Color3.fromRGB(240, 240, 240)
                            bloom.Enabled = false
                            sunRays.Enabled = false
                            pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1 end)
                            pcall(function() if setfpscap then setfpscap(30) end end)
                            NotifyInfo("Color Resolution", "Resolusi diatur ke 240p (Potato Mode)")
                        elseif string.find(res, "360p") then
                            cc.Enabled = true
                            cc.Brightness = 0
                            cc.Contrast = 0
                            cc.Saturation = 0
                            cc.TintColor = Color3.fromRGB(250, 250, 250)
                            bloom.Enabled = false
                            sunRays.Enabled = false
                            pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel2 end)
                            pcall(function() if setfpscap then setfpscap(45) end end)
                            NotifyInfo("Color Resolution", "Resolusi diatur ke 360p (Low)")
                        elseif string.find(res, "480p") then
                            cc.Enabled = false
                            bloom.Enabled = false
                            sunRays.Enabled = false
                            pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel3 end)
                            pcall(function() if setfpscap then setfpscap(60) end end)
                            NotifyInfo("Color Resolution", "Resolusi diatur ke 480p (Standard)")
                        elseif string.find(res, "720p") then
                            cc.Enabled = true
                            cc.Brightness = 0
                            cc.Contrast = 0.05
                            cc.Saturation = 0.05
                            cc.TintColor = Color3.fromRGB(255, 255, 255)
                            bloom.Enabled = true
                            bloom.Intensity = 0.1
                            bloom.Size = 12
                            bloom.Threshold = 0.95
                            sunRays.Enabled = false
                            pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel6 end)
                            pcall(function() if setfpscap then setfpscap(0) end end)
                            NotifyInfo("Color Resolution", "Resolusi diatur ke 720p HD")
                        elseif string.find(res, "1080p") then
                            cc.Enabled = true
                            cc.Brightness = 0
                            cc.Contrast = 0.08
                            cc.Saturation = 0.08
                            cc.TintColor = Color3.fromRGB(255, 255, 255)
                            bloom.Enabled = true
                            bloom.Intensity = 0.15
                            bloom.Size = 14
                            bloom.Threshold = 0.94
                            sunRays.Enabled = true
                            sunRays.Intensity = 0.03
                            sunRays.Spread = 0.6
                            pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel8 end)
                            pcall(function() if setfpscap then setfpscap(0) end end)
                            pcall(function() if sethiddenproperty then sethiddenproperty(Lighting, "Technology", Enum.Technology.ShadowMap) end end)
                            NotifyInfo("Color Resolution", "Resolusi diatur ke 1080p Full HD (Tajam & Jernih)")
                        elseif string.find(res, "1440p") then
                            cc.Enabled = true
                            cc.Brightness = 0
                            cc.Contrast = 0.1
                            cc.Saturation = 0.1
                            cc.TintColor = Color3.fromRGB(255, 255, 255)
                            bloom.Enabled = true
                            bloom.Intensity = 0.18
                            bloom.Size = 16
                            bloom.Threshold = 0.94
                            sunRays.Enabled = true
                            sunRays.Intensity = 0.05
                            sunRays.Spread = 0.7
                            pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel10 end)
                            pcall(function() if setfpscap then setfpscap(0) end end)
                            pcall(function() if sethiddenproperty then sethiddenproperty(Lighting, "Technology", Enum.Technology.Future) end end)
                            NotifyInfo("Color Resolution", "Resolusi diatur ke 1440p 2K Ultra HD")
                        elseif string.find(res, "4K") or string.find(res, "2160p") then
                            cc.Enabled = true
                            cc.Brightness = 0
                            cc.Contrast = 0.12
                            cc.Saturation = 0.12
                            cc.TintColor = Color3.fromRGB(255, 255, 255)
                            bloom.Enabled = true
                            bloom.Intensity = 0.2
                            bloom.Size = 18
                            bloom.Threshold = 0.95
                            sunRays.Enabled = true
                            sunRays.Intensity = 0.06
                            sunRays.Spread = 0.8
                            pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel10 end)
                            pcall(function() if setfpscap then setfpscap(0) end end)
                            pcall(function() if sethiddenproperty then sethiddenproperty(Lighting, "Technology", Enum.Technology.Future) end end)
                            NotifyInfo("Color Resolution", "Resolusi diatur ke 4K True HD (Ultra Clear)")
                        end
                    end)
                end

                local resOptions = {"240p (Potato)", "360p (Low)", "480p (SD)", "720p HD", "1080p Full HD", "1440p 2K HD", "2160p 4K HD"}

                Section_VisualTab_ColorRes:AddDropdown("Dropdown_PilihColorResolution", {
                    Title = "Color Resolution",
                    Description = "Sesuaikan resolusi & warna visual hingga 4K HD",
                    Values = resOptions,
                    Default = resOptions[5],
                    Callback = function(val)
                        local selName = typeof(val) == "table" and val or tostring(val)
                        ApplyColorResolution(selName)
                    end, Multi = false
                })
            end)
        end
    end)
end

if VisualTab then
    pcall(function()
        local LightingSvc = game:GetService("Lighting")
        local RunSvc = game:GetService("RunService")
        local Section_VisualTab_Shader = VisualTab:AddSection("Shader", "rbxassetid://10723346959")

        local SHADER_PRESETS = {
            ["Golden Hour"] = {
                ClockTime = 17.45,
                GeographicLatitude = 28,
                Brightness = 2.6,
                Exposure = 0.25,
                Ambient = Color3.fromRGB(112, 86, 62),
                OutdoorAmbient = Color3.fromRGB(168, 128, 86),
                ColorShiftTop = Color3.fromRGB(255, 206, 134),
                ColorShiftBottom = Color3.fromRGB(92, 68, 58),
                Diffuse = 0.85,
                Specular = 0.95,
                ShadowSoftness = 0.35,
                AtmoDensity = 0.31,
                AtmoOffset = 0.12,
                AtmoColor = Color3.fromRGB(255, 208, 148),
                AtmoDecay = Color3.fromRGB(214, 132, 74),
                AtmoGlare = 0.72,
                AtmoHaze = 2.4,
                Tint = Color3.fromRGB(255, 236, 208),
                Contrast = 0.16,
                Saturation = 0.24,
                CCBrightness = 0.04,
                BloomIntensity = 0.65,
                BloomSize = 28,
                BloomThreshold = 0.88,
                SunIntensity = 0.18,
                SunSpread = 0.78
            },
            ["Sunset"] = {
                ClockTime = 18.2,
                GeographicLatitude = 22,
                Brightness = 2.2,
                Exposure = 0.15,
                Ambient = Color3.fromRGB(96, 58, 72),
                OutdoorAmbient = Color3.fromRGB(168, 92, 78),
                ColorShiftTop = Color3.fromRGB(255, 136, 92),
                ColorShiftBottom = Color3.fromRGB(78, 42, 68),
                Diffuse = 0.8,
                Specular = 0.9,
                ShadowSoftness = 0.4,
                AtmoDensity = 0.36,
                AtmoOffset = 0.08,
                AtmoColor = Color3.fromRGB(255, 148, 108),
                AtmoDecay = Color3.fromRGB(190, 66, 84),
                AtmoGlare = 0.85,
                AtmoHaze = 2.9,
                Tint = Color3.fromRGB(255, 214, 196),
                Contrast = 0.22,
                Saturation = 0.32,
                CCBrightness = 0.02,
                BloomIntensity = 0.75,
                BloomSize = 32,
                BloomThreshold = 0.85,
                SunIntensity = 0.22,
                SunSpread = 0.85
            },
            ["Soft Morning"] = {
                ClockTime = 6.35,
                GeographicLatitude = 32,
                Brightness = 2.35,
                Exposure = 0.28,
                Ambient = Color3.fromRGB(122, 128, 146),
                OutdoorAmbient = Color3.fromRGB(178, 168, 174),
                ColorShiftTop = Color3.fromRGB(255, 224, 208),
                ColorShiftBottom = Color3.fromRGB(118, 128, 148),
                Diffuse = 0.9,
                Specular = 0.75,
                ShadowSoftness = 0.55,
                AtmoDensity = 0.34,
                AtmoOffset = 0.16,
                AtmoColor = Color3.fromRGB(246, 220, 212),
                AtmoDecay = Color3.fromRGB(186, 174, 204),
                AtmoGlare = 0.42,
                AtmoHaze = 2.2,
                Tint = Color3.fromRGB(255, 244, 238),
                Contrast = 0.08,
                Saturation = 0.12,
                CCBrightness = 0.06,
                BloomIntensity = 0.52,
                BloomSize = 30,
                BloomThreshold = 0.9,
                SunIntensity = 0.12,
                SunSpread = 0.65
            },
            ["Tropical Paradise"] = {
                ClockTime = 11.2,
                GeographicLatitude = 12,
                Brightness = 3.1,
                Exposure = 0.18,
                Ambient = Color3.fromRGB(98, 148, 162),
                OutdoorAmbient = Color3.fromRGB(142, 196, 208),
                ColorShiftTop = Color3.fromRGB(244, 255, 255),
                ColorShiftBottom = Color3.fromRGB(72, 144, 164),
                Diffuse = 1.0,
                Specular = 1.0,
                ShadowSoftness = 0.22,
                AtmoDensity = 0.24,
                AtmoOffset = 0.18,
                AtmoColor = Color3.fromRGB(164, 232, 248),
                AtmoDecay = Color3.fromRGB(88, 178, 212),
                AtmoGlare = 0.3,
                AtmoHaze = 1.3,
                Tint = Color3.fromRGB(244, 255, 255),
                Contrast = 0.16,
                Saturation = 0.34,
                CCBrightness = 0.04,
                BloomIntensity = 0.48,
                BloomSize = 22,
                BloomThreshold = 0.92,
                SunIntensity = 0.14,
                SunSpread = 0.6
            },
            ["Vibrant Midday"] = {
                ClockTime = 13.6,
                GeographicLatitude = 36,
                Brightness = 2.95,
                Exposure = 0.12,
                Ambient = Color3.fromRGB(122, 132, 146),
                OutdoorAmbient = Color3.fromRGB(168, 176, 188),
                ColorShiftTop = Color3.fromRGB(255, 252, 244),
                ColorShiftBottom = Color3.fromRGB(98, 112, 128),
                Diffuse = 0.95,
                Specular = 1.0,
                ShadowSoftness = 0.2,
                AtmoDensity = 0.22,
                AtmoOffset = 0.15,
                AtmoColor = Color3.fromRGB(198, 224, 255),
                AtmoDecay = Color3.fromRGB(118, 164, 218),
                AtmoGlare = 0.25,
                AtmoHaze = 1.1,
                Tint = Color3.fromRGB(255, 255, 255),
                Contrast = 0.2,
                Saturation = 0.28,
                CCBrightness = 0.03,
                BloomIntensity = 0.42,
                BloomSize = 20,
                BloomThreshold = 0.94,
                SunIntensity = 0.12,
                SunSpread = 0.55
            },
            ["Oceanic Mist"] = {
                ClockTime = 8.1,
                GeographicLatitude = 44,
                Brightness = 2.15,
                Exposure = 0.16,
                Ambient = Color3.fromRGB(84, 114, 132),
                OutdoorAmbient = Color3.fromRGB(124, 158, 176),
                ColorShiftTop = Color3.fromRGB(206, 236, 252),
                ColorShiftBottom = Color3.fromRGB(58, 92, 114),
                Diffuse = 0.85,
                Specular = 0.92,
                ShadowSoftness = 0.5,
                AtmoDensity = 0.42,
                AtmoOffset = 0.06,
                AtmoColor = Color3.fromRGB(154, 206, 226),
                AtmoDecay = Color3.fromRGB(84, 128, 156),
                AtmoGlare = 0.35,
                AtmoHaze = 3.2,
                Tint = Color3.fromRGB(224, 244, 255),
                Contrast = 0.12,
                Saturation = 0.14,
                CCBrightness = 0.02,
                BloomIntensity = 0.5,
                BloomSize = 26,
                BloomThreshold = 0.9,
                SunIntensity = 0.1,
                SunSpread = 0.7
            },
            ["Sakura Dream"] = {
                ClockTime = 16.4,
                GeographicLatitude = 34,
                Brightness = 2.5,
                Exposure = 0.24,
                Ambient = Color3.fromRGB(134, 102, 124),
                OutdoorAmbient = Color3.fromRGB(192, 146, 172),
                ColorShiftTop = Color3.fromRGB(255, 212, 232),
                ColorShiftBottom = Color3.fromRGB(118, 86, 116),
                Diffuse = 0.88,
                Specular = 0.88,
                ShadowSoftness = 0.45,
                AtmoDensity = 0.3,
                AtmoOffset = 0.14,
                AtmoColor = Color3.fromRGB(255, 208, 228),
                AtmoDecay = Color3.fromRGB(204, 138, 178),
                AtmoGlare = 0.52,
                AtmoHaze = 2.1,
                Tint = Color3.fromRGB(255, 228, 242),
                Contrast = 0.14,
                Saturation = 0.26,
                CCBrightness = 0.05,
                BloomIntensity = 0.72,
                BloomSize = 32,
                BloomThreshold = 0.86,
                SunIntensity = 0.15,
                SunSpread = 0.72
            },
            ["Autumn Warmth"] = {
                ClockTime = 15.8,
                GeographicLatitude = 42,
                Brightness = 2.4,
                Exposure = 0.18,
                Ambient = Color3.fromRGB(118, 82, 54),
                OutdoorAmbient = Color3.fromRGB(174, 122, 78),
                ColorShiftTop = Color3.fromRGB(255, 192, 118),
                ColorShiftBottom = Color3.fromRGB(88, 56, 42),
                Diffuse = 0.85,
                Specular = 0.82,
                ShadowSoftness = 0.38,
                AtmoDensity = 0.33,
                AtmoOffset = 0.1,
                AtmoColor = Color3.fromRGB(248, 188, 128),
                AtmoDecay = Color3.fromRGB(176, 98, 58),
                AtmoGlare = 0.58,
                AtmoHaze = 2.3,
                Tint = Color3.fromRGB(255, 232, 204),
                Contrast = 0.18,
                Saturation = 0.25,
                CCBrightness = 0.03,
                BloomIntensity = 0.56,
                BloomSize = 26,
                BloomThreshold = 0.89,
                SunIntensity = 0.16,
                SunSpread = 0.7
            },
            ["Overcast Cozy"] = {
                ClockTime = 14.5,
                GeographicLatitude = 48,
                Brightness = 1.95,
                Exposure = 0.2,
                Ambient = Color3.fromRGB(128, 134, 144),
                OutdoorAmbient = Color3.fromRGB(154, 162, 174),
                ColorShiftTop = Color3.fromRGB(218, 224, 234),
                ColorShiftBottom = Color3.fromRGB(98, 106, 118),
                Diffuse = 0.75,
                Specular = 0.55,
                ShadowSoftness = 0.85,
                AtmoDensity = 0.45,
                AtmoOffset = 0.05,
                AtmoColor = Color3.fromRGB(196, 206, 218),
                AtmoDecay = Color3.fromRGB(132, 142, 158),
                AtmoGlare = 0.08,
                AtmoHaze = 3.6,
                Tint = Color3.fromRGB(238, 242, 248),
                Contrast = 0.08,
                Saturation = -0.08,
                CCBrightness = 0.04,
                BloomIntensity = 0.35,
                BloomSize = 24,
                BloomThreshold = 0.92,
                SunIntensity = 0.02,
                SunSpread = 0.4
            },
            ["Moonlight Night"] = {
                ClockTime = 23.2,
                GeographicLatitude = 30,
                Brightness = 1.65,
                Exposure = 0.35,
                Ambient = Color3.fromRGB(62, 78, 116),
                OutdoorAmbient = Color3.fromRGB(92, 116, 162),
                ColorShiftTop = Color3.fromRGB(154, 186, 244),
                ColorShiftBottom = Color3.fromRGB(34, 46, 78),
                Diffuse = 0.75,
                Specular = 0.95,
                ShadowSoftness = 0.45,
                AtmoDensity = 0.34,
                AtmoOffset = 0.1,
                AtmoColor = Color3.fromRGB(108, 142, 204),
                AtmoDecay = Color3.fromRGB(46, 68, 116),
                AtmoGlare = 0.22,
                AtmoHaze = 2.0,
                Tint = Color3.fromRGB(210, 226, 255),
                Contrast = 0.18,
                Saturation = 0.12,
                CCBrightness = 0.04,
                BloomIntensity = 0.68,
                BloomSize = 30,
                BloomThreshold = 0.84,
                SunIntensity = 0.06,
                SunSpread = 0.6
            },
            ["Midnight Neon"] = {
                ClockTime = 1.0,
                GeographicLatitude = 24,
                Brightness = 1.5,
                Exposure = 0.28,
                Ambient = Color3.fromRGB(46, 64, 108),
                OutdoorAmbient = Color3.fromRGB(72, 104, 158),
                ColorShiftTop = Color3.fromRGB(112, 178, 255),
                ColorShiftBottom = Color3.fromRGB(26, 34, 72),
                Diffuse = 0.7,
                Specular = 1.0,
                ShadowSoftness = 0.35,
                AtmoDensity = 0.38,
                AtmoOffset = 0.08,
                AtmoColor = Color3.fromRGB(78, 128, 204),
                AtmoDecay = Color3.fromRGB(32, 48, 96),
                AtmoGlare = 0.18,
                AtmoHaze = 2.4,
                Tint = Color3.fromRGB(204, 228, 255),
                Contrast = 0.26,
                Saturation = 0.34,
                CCBrightness = 0.02,
                BloomIntensity = 0.95,
                BloomSize = 36,
                BloomThreshold = 0.78,
                SunIntensity = 0.04,
                SunSpread = 0.5
            },
            ["Crimson Eclipse"] = {
                ClockTime = 18.85,
                GeographicLatitude = 18,
                Brightness = 1.85,
                Exposure = 0.2,
                Ambient = Color3.fromRGB(96, 48, 54),
                OutdoorAmbient = Color3.fromRGB(148, 68, 68),
                ColorShiftTop = Color3.fromRGB(255, 98, 86),
                ColorShiftBottom = Color3.fromRGB(58, 26, 36),
                Diffuse = 0.78,
                Specular = 0.9,
                ShadowSoftness = 0.35,
                AtmoDensity = 0.38,
                AtmoOffset = 0.06,
                AtmoColor = Color3.fromRGB(232, 96, 88),
                AtmoDecay = Color3.fromRGB(132, 34, 48),
                AtmoGlare = 0.75,
                AtmoHaze = 2.8,
                Tint = Color3.fromRGB(255, 206, 202),
                Contrast = 0.24,
                Saturation = 0.28,
                CCBrightness = 0.01,
                BloomIntensity = 0.78,
                BloomSize = 32,
                BloomThreshold = 0.84,
                SunIntensity = 0.2,
                SunSpread = 0.85
            }
        }

        local shaderNames = {
            "Golden Hour",
            "Sunset",
            "Soft Morning",
            "Tropical Paradise",
            "Vibrant Midday",
            "Oceanic Mist",
            "Sakura Dream",
            "Autumn Warmth",
            "Overcast Cozy",
            "Moonlight Night",
            "Midnight Neon",
            "Crimson Eclipse"
        }

        local shaderState = {
            Enabled = false,
            Preset = "Golden Hour",
            Intensity = 100,
            LockTime = true,
            Backup = nil,
            EffectBackups = {},
            LoopConn = nil
        }

        local function backupOriginalLighting()
            if shaderState.Backup then return end
            local tech = nil
            pcall(function()
                if type(gethiddenproperty) == "function" then
                    tech = gethiddenproperty(LightingSvc, "Technology")
                else
                    tech = LightingSvc.Technology
                end
            end)
            shaderState.Backup = {
                ClockTime = LightingSvc.ClockTime,
                GeographicLatitude = LightingSvc.GeographicLatitude,
                Brightness = LightingSvc.Brightness,
                ExposureCompensation = LightingSvc.ExposureCompensation,
                Ambient = LightingSvc.Ambient,
                OutdoorAmbient = LightingSvc.OutdoorAmbient,
                ColorShift_Top = LightingSvc.ColorShift_Top,
                ColorShift_Bottom = LightingSvc.ColorShift_Bottom,
                EnvironmentDiffuseScale = LightingSvc.EnvironmentDiffuseScale,
                EnvironmentSpecularScale = LightingSvc.EnvironmentSpecularScale,
                GlobalShadows = LightingSvc.GlobalShadows,
                ShadowSoftness = LightingSvc.ShadowSoftness,
                FogStart = LightingSvc.FogStart,
                FogEnd = LightingSvc.FogEnd,
                FogColor = LightingSvc.FogColor,
                Technology = tech
            }
            shaderState.EffectBackups = {}
            for _, ch in ipairs(LightingSvc:GetChildren()) do
                if not ch.Name:find("^QH_Shader_") then
                    if ch:IsA("PostEffect") then
                        shaderState.EffectBackups[ch] = ch.Enabled
                    elseif ch:IsA("Atmosphere") then
                        shaderState.EffectBackups[ch] = ch.Density
                    end
                end
            end
        end

        local function destroyShaderEffects()
            for _, effName in ipairs({"QH_Shader_Atmosphere", "QH_Shader_CC", "QH_Shader_Bloom", "QH_Shader_SunRays"}) do
                local inst = LightingSvc:FindFirstChild(effName)
                if inst then pcall(function() inst:Destroy() end) end
            end
        end

        local function applyShaderProperties(presetCfg, includeTime)
            if not presetCfg then return end
            local scale = math.clamp((shaderState.Intensity or 100) / 100, 0.25, 1.5)

            if includeTime then
                LightingSvc.ClockTime = presetCfg.ClockTime
                LightingSvc.GeographicLatitude = presetCfg.GeographicLatitude
            end
            LightingSvc.Brightness = presetCfg.Brightness
            LightingSvc.ExposureCompensation = presetCfg.Exposure * scale
            LightingSvc.Ambient = presetCfg.Ambient
            LightingSvc.OutdoorAmbient = presetCfg.OutdoorAmbient
            LightingSvc.ColorShift_Top = presetCfg.ColorShiftTop
            LightingSvc.ColorShift_Bottom = presetCfg.ColorShiftBottom
            LightingSvc.EnvironmentDiffuseScale = presetCfg.Diffuse
            LightingSvc.EnvironmentSpecularScale = presetCfg.Specular
            LightingSvc.GlobalShadows = true
            LightingSvc.ShadowSoftness = presetCfg.ShadowSoftness
            LightingSvc.FogEnd = 100000
            pcall(function()
                if type(sethiddenproperty) == "function" then
                    sethiddenproperty(LightingSvc, "Technology", Enum.Technology.Future)
                end
            end)

            for _, ch in ipairs(LightingSvc:GetChildren()) do
                if not ch.Name:find("^QH_Shader_") then
                    if ch:IsA("ColorCorrectionEffect") or ch:IsA("BloomEffect") or ch:IsA("SunRaysEffect") then
                        if shaderState.EffectBackups[ch] == nil then
                            shaderState.EffectBackups[ch] = ch.Enabled
                        end
                        ch.Enabled = false
                    elseif ch:IsA("Atmosphere") then
                        if shaderState.EffectBackups[ch] == nil then
                            shaderState.EffectBackups[ch] = ch.Density
                        end
                        ch.Density = 0
                    end
                end
            end

            local atmo = LightingSvc:FindFirstChild("QH_Shader_Atmosphere")
            if not atmo then
                atmo = Instance.new("Atmosphere")
                atmo.Name = "QH_Shader_Atmosphere"
                atmo.Parent = LightingSvc
            end
            atmo.Density = math.clamp(presetCfg.AtmoDensity * (0.7 + 0.3 * scale), 0, 0.85)
            atmo.Offset = presetCfg.AtmoOffset
            atmo.Color = presetCfg.AtmoColor
            atmo.Decay = presetCfg.AtmoDecay
            atmo.Glare = math.clamp(presetCfg.AtmoGlare * scale, 0, 1)
            atmo.Haze = math.clamp(presetCfg.AtmoHaze * (0.75 + 0.25 * scale), 0, 10)

            local cc = LightingSvc:FindFirstChild("QH_Shader_CC")
            if not cc then
                cc = Instance.new("ColorCorrectionEffect")
                cc.Name = "QH_Shader_CC"
                cc.Parent = LightingSvc
            end
            cc.Enabled = true
            cc.TintColor = Color3.new(1, 1, 1):Lerp(presetCfg.Tint, math.min(scale, 1.25))
            cc.Contrast = presetCfg.Contrast * scale
            cc.Saturation = presetCfg.Saturation * scale
            cc.Brightness = presetCfg.CCBrightness * scale

            local bloom = LightingSvc:FindFirstChild("QH_Shader_Bloom")
            if not bloom then
                bloom = Instance.new("BloomEffect")
                bloom.Name = "QH_Shader_Bloom"
                bloom.Parent = LightingSvc
            end
            bloom.Enabled = true
            bloom.Intensity = presetCfg.BloomIntensity * scale
            bloom.Size = presetCfg.BloomSize
            bloom.Threshold = presetCfg.BloomThreshold

            local sunRays = LightingSvc:FindFirstChild("QH_Shader_SunRays")
            if not sunRays then
                sunRays = Instance.new("SunRaysEffect")
                sunRays.Name = "QH_Shader_SunRays"
                sunRays.Parent = LightingSvc
            end
            sunRays.Enabled = presetCfg.SunIntensity > 0
            sunRays.Intensity = presetCfg.SunIntensity * scale
            sunRays.Spread = presetCfg.SunSpread
        end

        local function stopShader(notifyUser)
            shaderState.Enabled = false
            if shaderState.LoopConn then
                pcall(function() shaderState.LoopConn:Disconnect() end)
                shaderState.LoopConn = nil
            end
            destroyShaderEffects()

            if shaderState.Backup then
                local b = shaderState.Backup
                pcall(function()
                    LightingSvc.ClockTime = b.ClockTime
                    LightingSvc.GeographicLatitude = b.GeographicLatitude
                    LightingSvc.Brightness = b.Brightness
                    LightingSvc.ExposureCompensation = b.ExposureCompensation
                    LightingSvc.Ambient = b.Ambient
                    LightingSvc.OutdoorAmbient = b.OutdoorAmbient
                    LightingSvc.ColorShift_Top = b.ColorShift_Top
                    LightingSvc.ColorShift_Bottom = b.ColorShift_Bottom
                    LightingSvc.EnvironmentDiffuseScale = b.EnvironmentDiffuseScale
                    LightingSvc.EnvironmentSpecularScale = b.EnvironmentSpecularScale
                    LightingSvc.GlobalShadows = b.GlobalShadows
                    LightingSvc.ShadowSoftness = b.ShadowSoftness
                    LightingSvc.FogStart = b.FogStart
                    LightingSvc.FogEnd = b.FogEnd
                    LightingSvc.FogColor = b.FogColor
                    if b.Technology ~= nil and type(sethiddenproperty) == "function" then
                        sethiddenproperty(LightingSvc, "Technology", b.Technology)
                    end
                end)
                for inst, origVal in pairs(shaderState.EffectBackups) do
                    pcall(function()
                        if inst and inst.Parent then
                            if inst:IsA("PostEffect") and type(origVal) == "boolean" then
                                inst.Enabled = origVal
                            elseif inst:IsA("Atmosphere") and type(origVal) == "number" then
                                inst.Density = origVal
                            end
                        end
                    end)
                end
                shaderState.Backup = nil
                shaderState.EffectBackups = {}
            end
            if notifyUser then
                NotifyInfo("Shader", "Shader dimatikan dan pencahayaan dikembalikan.")
            end
        end

        local function applyCurrentShader(showNotif)
            local cfg = SHADER_PRESETS[shaderState.Preset]
            if not cfg then return end
            backupOriginalLighting()
            shaderState.Enabled = true
            pcall(function()
                applyShaderProperties(cfg, true)
            end)

            if not shaderState.LoopConn then
                local lastEnforce = 0
                shaderState.LoopConn = RunSvc.Heartbeat:Connect(function()
                    if not shaderState.Enabled then return end
                    local now = os.clock()
                    if (now - lastEnforce) < 0.2 then return end
                    lastEnforce = now
                    local curCfg = SHADER_PRESETS[shaderState.Preset]
                    if curCfg then
                        pcall(function()
                            applyShaderProperties(curCfg, shaderState.LockTime)
                        end)
                    end
                end)
            end
            if showNotif then
                NotifySuccess("Shader", "Shader aktif: " .. tostring(shaderState.Preset))
            end
        end

        Section_VisualTab_Shader:AddToggle("Toggle_EnableShader", {
            Title = "Enable Shader",
            Description = "Aktifkan shader visual untuk mengubah suasana dunia game",
            Default = false,
            Callback = function(val)
                if not _uiReady then return end
                if val then
                    applyCurrentShader(true)
                else
                    stopShader(true)
                end
            end
        })

        Section_VisualTab_Shader:AddDropdown("Dropdown_ShaderPreset", {
            Title = "Shader Preset",
            Description = "Pilih gaya pencahayaan seperti Golden Hour, Sunset, atau Tropis",
            Values = shaderNames,
            Default = shaderNames[1],
            Callback = function(val)
                local sel = typeof(val) == "table" and val[1] or tostring(val)
                if not sel or not SHADER_PRESETS[sel] then return end
                shaderState.Preset = sel
                if not _uiReady then return end
                if shaderState.Enabled then
                    applyCurrentShader(true)
                else
                    NotifyInfo("Shader", "Preset dipilih: " .. sel .. ". Aktifkan Enable Shader untuk menerapkan.")
                end
            end,
            Multi = false
        })

        Section_VisualTab_Shader:AddSlider("Slider_ShaderIntensity", {
            Title = "Shader Intensity",
            Description = "Atur intensitas warna, bloom, dan sinar matahari shader",
            Min = 25,
            Max = 150,
            Default = 100,
            Rounding = 0,
            Callback = function(val)
                shaderState.Intensity = tonumber(val) or 100
                if not _uiReady then return end
                if shaderState.Enabled then
                    applyCurrentShader(false)
                end
            end
        })

        Section_VisualTab_Shader:AddToggle("Toggle_ShaderLockTime", {
            Title = "Lock Shader Time",
            Description = "Kunci waktu langit agar tidak ditimpa siklus siang malam game",
            Default = true,
            Callback = function(val)
                shaderState.LockTime = val
                if not _uiReady then return end
                if shaderState.Enabled and val then
                    applyCurrentShader(false)
                end
            end
        })

        Section_VisualTab_Shader:AddButton({
            Title = "Reset Original Lighting",
            Description = "Matikan shader dan kembalikan lighting asli game",
            Callback = function()
                stopShader(true)
            end
        })
    end)
end

if VisualTab then
    pcall(function()
        local RunSvc = game:GetService("RunService")
        local Section_VisualTab_FakeCatch = VisualTab:AddSection("Visual Secret & Forgotten", "rbxassetid://10723346959")

        local fakeCatchState = {
            SelectedSecret = "Random SECRET",
            SelectedForgotten = "Random FORGOTTEN",
            Mutation = "None",
            AutoSecret = false,
            AutoForgotten = false,
            Thread = nil,
            SecretList = {},
            ForgottenList = {},
            SecretMap = {},
            ForgottenMap = {}
        }

        local secretFishDropdown = nil
        local forgottenFishDropdown = nil

        local function getVisualModules()
            local mods = {}
            pcall(function()
                local ctrls = ReplicatedStorage:FindFirstChild("Controllers")
                local sharedFolder = ReplicatedStorage:FindFirstChild("Shared")
                if ctrls then
                    local cc = ctrls:FindFirstChild("CutsceneController")
                    if cc then mods.Cutscene = require(cc) end
                    local nc = ctrls:FindFirstChild("NotificationController")
                    if nc then mods.Notif = require(nc) end
                    local ac = ctrls:FindFirstChild("AnimationController")
                    if ac then mods.Anim = require(ac) end
                    local vc = ctrls:FindFirstChild("VFXController")
                    if vc then mods.VFX = require(vc) end
                end
                if sharedFolder then
                    local iu = sharedFolder:FindFirstChild("ItemUtility")
                    if iu then mods.ItemUtil = require(iu) end
                    local tu = sharedFolder:FindFirstChild("TierUtility")
                    if tu then mods.TierUtil = require(tu) end
                    local sb = sharedFolder:FindFirstChild("Soundbook")
                    if sb then mods.Soundbook = require(sb) end
                end
                local mp = ReplicatedStorage:FindFirstChild("ModelProvider")
                if mp then mods.ModelProvider = require(mp) end
            end)
            return mods
        end

        local function scanRareFishCatalog()
            local mods = getVisualModules()
            local itemsRoot = ReplicatedStorage:FindFirstChild("Items")
            if not itemsRoot then return end

            local secrets = {}
            local forgottens = {}
            local secMap = {}
            local forgMap = {}
            local seenId = {}
            local checked = 0

            for _, desc in ipairs(itemsRoot:GetDescendants()) do
                if desc:IsA("ModuleScript") then
                    checked = checked + 1
                    local ok, data = pcall(require, desc)
                    if ok and type(data) == "table" and type(data.Data) == "table" and data.Data.Type == "Fish" and data.Data.Id then
                        local idNum = tonumber(data.Data.Id)
                        local name = tostring(data.Data.Name or desc.Name)
                        if idNum and not seenId[idNum] then
                            local tier = nil
                            pcall(function()
                                if data.Probability and type(data.Probability.Chance) == "number" and mods.TierUtil then
                                    local t = mods.TierUtil:GetTierFromRarity(data.Probability.Chance)
                                    tier = t and tonumber(t.Tier)
                                end
                            end)
                            if not tier and data.Data.Tier then
                                tier = tonumber(data.Data.Tier)
                            end
                            if tier == 7 or tier == 8 then
                                seenId[idNum] = true
                                local entry = {
                                    Id = idNum,
                                    Name = name,
                                    Tier = tier,
                                    Scene = (tier == 8) and "FORGOTTEN" or "SECRET"
                                }
                                if tier == 8 then
                                    table.insert(forgottens, entry)
                                else
                                    table.insert(secrets, entry)
                                end
                            end
                        end
                    end
                    if checked % 25 == 0 then
                        task.wait()
                    end
                end
            end

            table.sort(secrets, function(a, b) return a.Name < b.Name end)
            table.sort(forgottens, function(a, b) return a.Name < b.Name end)

            local secValues = { "Random SECRET" }
            for _, f in ipairs(secrets) do
                secMap[f.Name] = f
                table.insert(secValues, f.Name)
            end

            local forgValues = { "Random FORGOTTEN" }
            for _, f in ipairs(forgottens) do
                forgMap[f.Name] = f
                table.insert(forgValues, f.Name)
            end

            fakeCatchState.SecretList = secrets
            fakeCatchState.ForgottenList = forgottens
            fakeCatchState.SecretMap = secMap
            fakeCatchState.ForgottenMap = forgMap

            pcall(function()
                if secretFishDropdown and secretFishDropdown.SetValues then
                    secretFishDropdown:SetValues(secValues)
                end
            end)
            pcall(function()
                if forgottenFishDropdown and forgottenFishDropdown.SetValues then
                    forgottenFishDropdown:SetValues(forgValues)
                end
            end)
        end

        local function spawnRisingVisualFish(mods, fishId, metadata, spawnPos, isForgotten, isRunning)
            if not mods.ModelProvider then return end
            task.spawn(function()
                local model = nil
                pcall(function()
                    model = mods.ModelProvider:GetModel(LocalPlayer, "Fish", {
                        Id = fishId,
                        Metadata = metadata
                    }, true)
                end)
                if not model then return end

                for _, desc in ipairs(model:GetDescendants()) do
                    if desc:IsA("BasePart") then
                        desc.Anchored = true
                        desc.CanCollide = false
                        desc.CanQuery = false
                        desc.CanTouch = false
                    end
                end

                local hl = Instance.new("Highlight")
                hl.FillColor = isForgotten and Color3.fromRGB(255, 85, 160) or Color3.fromRGB(95, 255, 175)
                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                hl.FillTransparency = 0.6
                hl.OutlineTransparency = 0.1
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.Parent = model

                local cosmeticFolder = Workspace:FindFirstChild("CosmeticFolder") or Workspace
                local startPos = spawnPos + Vector3.new(0, 1.5, 0)
                model:PivotTo(CFrame.new(startPos) * CFrame.Angles(0, 0, math.rad(90)))
                model.Parent = cosmeticFolder

                task.wait(1.1)
                if not model.Parent or (isRunning and not isRunning()) then
                    pcall(function() if model then model:Destroy() end end)
                    return
                end

                local startTime = os.clock()
                local riseDuration = 3.6
                local spinRate = 1.8
                local riseHeight = 42
                local conn = nil
                conn = RunSvc.Heartbeat:Connect(function()
                    if not model or not model.Parent or (isRunning and not isRunning()) then
                        if conn then pcall(function() conn:Disconnect() end) end
                        return
                    end
                    local t = math.clamp((os.clock() - startTime) / riseDuration, 0, 1)
                    local eased = 1 - ((1 - t) ^ 2)
                    local curPos = startPos + Vector3.new(0, riseHeight * eased, 0)
                    local spin = (os.clock() - startTime) * spinRate
                    pcall(function()
                        model:PivotTo(CFrame.new(curPos) * CFrame.Angles(0, spin, math.rad(90)))
                    end)
                    if t >= 1 then
                        if conn then pcall(function() conn:Disconnect() end) end
                    end
                end)

                task.delay(riseDuration + 0.6, function()
                    if conn then pcall(function() conn:Disconnect() end) end
                    pcall(function() if model then model:Destroy() end end)
                end)
            end)
        end

        local function stopVisualFishingAnims(mods)
            pcall(function()
                if mods and mods.Anim and mods.Anim.StopAnimation then
                    for _, an in ipairs({"StartRodCharge", "LoopedRodCharge", "RodThrow", "ReelStart", "ReelingIdle", "ReelIntermission", "FishCaught"}) do
                        pcall(function() mods.Anim:StopAnimation(an) end)
                    end
                end
            end)
        end

        local function playVisualCastAndPull(mods, spawnPos, isRunning)
            pcall(equipRod)
            if not isRunning() then return end

            pcall(function()
                if mods.VFX and mods.VFX.PlayVFX then
                    mods.VFX.PlayVFX:Fire("Water Impact", CFrame.new(spawnPos))
                end
                if mods.Soundbook and mods.Soundbook.RenderAt then
                    mods.Soundbook:RenderAt("Splash", spawnPos)
                end
            end)

            pcall(function()
                if mods.Anim and mods.Anim.PlayAnimation then
                    local tr = mods.Anim:PlayAnimation("ReelIntermission")
                    if tr and tr.AdjustSpeed then pcall(function() tr:AdjustSpeed(3.5) end) end
                end
            end)
            task.wait(0.28)
        end

        local function pickVisualFish(tierType)
            if #fakeCatchState.SecretList == 0 and #fakeCatchState.ForgottenList == 0 then
                scanRareFishCatalog()
            end
            if tierType == "FORGOTTEN" then
                if fakeCatchState.SelectedForgotten ~= "Random FORGOTTEN" and fakeCatchState.ForgottenMap[fakeCatchState.SelectedForgotten] then
                    return fakeCatchState.ForgottenMap[fakeCatchState.SelectedForgotten]
                end
                if #fakeCatchState.ForgottenList > 0 then
                    return fakeCatchState.ForgottenList[math.random(1, #fakeCatchState.ForgottenList)]
                end
                if #fakeCatchState.SecretList > 0 then
                    local s = fakeCatchState.SecretList[1]
                    return { Id = s.Id, Name = s.Name, Tier = 8, Scene = "FORGOTTEN" }
                end
            else
                if fakeCatchState.SelectedSecret ~= "Random SECRET" and fakeCatchState.SecretMap[fakeCatchState.SelectedSecret] then
                    return fakeCatchState.SecretMap[fakeCatchState.SelectedSecret]
                end
                if #fakeCatchState.SecretList > 0 then
                    return fakeCatchState.SecretList[math.random(1, #fakeCatchState.SecretList)]
                end
                if #fakeCatchState.ForgottenList > 0 then
                    local f = fakeCatchState.ForgottenList[1]
                    return { Id = f.Id, Name = f.Name, Tier = 7, Scene = "SECRET" }
                end
            end
            return nil
        end

        local function runVisualCatchLoop(tierType)
            if fakeCatchState.Thread then
                pcall(function() task.cancel(fakeCatchState.Thread) end)
                fakeCatchState.Thread = nil
            end

            local function isRunning()
                return (tierType == "FORGOTTEN" and fakeCatchState.AutoForgotten) or (tierType == "SECRET" and fakeCatchState.AutoSecret)
            end

            fakeCatchState.Thread = task.spawn(function()
                local mods = getVisualModules()
                while isRunning() do
                    local char = LocalPlayer and LocalPlayer.Character
                    local hrp = getHRP()
                    local chosen = pickVisualFish(tierType)
                    if not char or not hrp or not chosen then
                        task.wait(1)
                        continue
                    end

                    local flatLook = Vector3.new(hrp.CFrame.LookVector.X, 0, hrp.CFrame.LookVector.Z)
                    if flatLook.Magnitude < 0.05 then
                        flatLook = Vector3.new(0, 0, -1)
                    else
                        flatLook = flatLook.Unit
                    end
                    local spawnPos = Vector3.new(hrp.Position.X + flatLook.X * 16, hrp.Position.Y - 1.5, hrp.Position.Z + flatLook.Z * 16)
                    local metadata = {
                        Weight = math.random(1500, 9500)
                    }
                    if fakeCatchState.Mutation and fakeCatchState.Mutation ~= "None" then
                        metadata.VariantId = fakeCatchState.Mutation
                    end

                    playVisualCastAndPull(mods, spawnPos, isRunning)
                    if not isRunning() then break end

                    pcall(function()
                        if mods.Cutscene and mods.Cutscene.Stop then
                            mods.Cutscene:Stop()
                        end
                    end)
                    task.wait(0.05)

                    local okCut, cutRes = pcall(function()
                        if mods.Cutscene and type(mods.Cutscene.Play) == "function" then
                            return mods.Cutscene:Play(tierType, char, spawnPos, chosen.Id, metadata, false, nil)
                        end
                        return nil
                    end)
                    if not okCut then
                        NotifyWarning("Visual Cutscene", tostring(cutRes))
                    end

                    pcall(function()
                        if mods.Anim and mods.Anim.StopAnimation then
                            mods.Anim:StopAnimation("ReelIntermission")
                        end
                        if mods.Anim and mods.Anim.PlayAnimation then
                            local trC = mods.Anim:PlayAnimation("FishCaught")
                            if trC and trC.AdjustSpeed then pcall(function() trC:AdjustSpeed(3.0) end) end
                        end
                    end)

                    spawnRisingVisualFish(mods, chosen.Id, metadata, spawnPos, tierType == "FORGOTTEN", isRunning)

                    task.delay(0.8, function()
                        if not isRunning() then return end
                        pcall(function()
                            if TextNotificationController and TextNotificationController.DeliverNotification then
                                TextNotificationController:DeliverNotification({
                                    Type = "Item",
                                    ItemType = "Fish",
                                    ItemId = chosen.Id,
                                    Quantity = 1,
                                    Text = "Anda mendapatkan"
                                })
                            end
                        end)
                        pcall(function()
                            if mods.Notif and type(mods.Notif.AddObtainedItem) == "function" then
                                mods.Notif:AddObtainedItem("Small", chosen.Id, metadata, true)
                            end
                        end)
                    end)

                    for _ = 1, 50 do
                        if not isRunning() then break end
                        task.wait(0.1)
                    end
                    stopVisualFishingAnims(mods)
                    task.wait(0.15)
                end

                stopVisualFishingAnims(mods)
                pcall(function()
                    if mods.Cutscene and mods.Cutscene.Stop then
                        mods.Cutscene:Stop()
                    end
                end)
                fakeCatchState.Thread = nil
            end)
        end

        secretFishDropdown = Section_VisualTab_FakeCatch:AddDropdown("Dropdown_FakeSecretFish", {
            Title = "Secret Fish",
            Description = "Pilih ikan Secret yang ingin ditampilkan saat Auto Secret Visual",
            Values = { "Random SECRET" },
            Default = "Random SECRET",
            Callback = function(val)
                local sel = typeof(val) == "table" and val[1] or tostring(val)
                if sel and sel ~= "" then
                    fakeCatchState.SelectedSecret = sel
                end
            end,
            Multi = false
        })

        forgottenFishDropdown = Section_VisualTab_FakeCatch:AddDropdown("Dropdown_FakeForgottenFish", {
            Title = "Forgotten Fish",
            Description = "Pilih ikan Forgotten yang ingin ditampilkan saat Auto Forgotten Visual",
            Values = { "Random FORGOTTEN" },
            Default = "Random FORGOTTEN",
            Callback = function(val)
                local sel = typeof(val) == "table" and val[1] or tostring(val)
                if sel and sel ~= "" then
                    fakeCatchState.SelectedForgotten = sel
                end
            end,
            Multi = false
        })

        Section_VisualTab_FakeCatch:AddDropdown("Dropdown_FakeCatchMutation", {
            Title = "Mutation",
            Description = "Pilih efek mutasi visual pada ikan Secret atau Forgotten",
            Values = { "None", "Galaxy", "Corrupt", "Abyssal", "Frozen", "Radioactive", "Gold", "Festive", "Gemstone", "Radiant", "Midnight", "Albino", "Electric", "Neon" },
            Default = "None",
            Callback = function(val)
                local sel = typeof(val) == "table" and val[1] or tostring(val)
                fakeCatchState.Mutation = sel or "None"
            end,
            Multi = false
        })

        Section_VisualTab_FakeCatch:AddToggle("Toggle_AutoSecretVisual", {
            Title = "Auto Secret Visual",
            Description = "Mancing visual otomatis lalu narik cutscene Secret dan ikannya naik",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                fakeCatchState.AutoSecret = state
                if state then
                    fakeCatchState.AutoForgotten = false
                    runVisualCatchLoop("SECRET")
                    NotifySuccess("Visual Catch", "Auto Secret Visual ON!")
                else
                    if not fakeCatchState.AutoForgotten and fakeCatchState.Thread then
                        pcall(function() task.cancel(fakeCatchState.Thread) end)
                        fakeCatchState.Thread = nil
                    end
                    stopVisualFishingAnims(getVisualModules())
                    NotifyInfo("Visual Catch", "Auto Secret Visual OFF.")
                end
            end
        })

        Section_VisualTab_FakeCatch:AddToggle("Toggle_AutoForgottenVisual", {
            Title = "Auto Forgotten Visual",
            Description = "Mancing visual otomatis lalu narik cutscene Forgotten dan ikannya naik",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                fakeCatchState.AutoForgotten = state
                if state then
                    fakeCatchState.AutoSecret = false
                    runVisualCatchLoop("FORGOTTEN")
                    NotifySuccess("Visual Catch", "Auto Forgotten Visual ON!")
                else
                    if not fakeCatchState.AutoSecret and fakeCatchState.Thread then
                        pcall(function() task.cancel(fakeCatchState.Thread) end)
                        fakeCatchState.Thread = nil
                    end
                    stopVisualFishingAnims(getVisualModules())
                    NotifyInfo("Visual Catch", "Auto Forgotten Visual OFF.")
                end
            end
        })

        task.defer(function()
            task.wait(2.5)
            pcall(scanRareFishCatalog)
        end)
    end)
end

if EventTab then
    pcall(function()
        local CollectionSvc = game:GetService("CollectionService")
        local RunSvc = game:GetService("RunService")
        local Section_EventTab_Xmas = EventTab:AddSection("Christmas Features", "rbxassetid://10723376114")

        local XMAS_HOUSES_CENTER = Vector3.new(1310, 45, 2860)
        local CLOCK_POS = Vector3.new(1300.88623, 61.19338, 3078.73145)
        local DOOR_COOLDOWN = 86400

        local xmasState = {
            AutoHouses = false,
            AutoClock = false,
            AutoSkating = false,
            HouseThread = nil,
            ClockThread = nil,
            SkatingThread = nil,
            HouseReturnCF = nil,
            ClockReturnCF = nil,
            SkatingReturnCF = nil,
            KnockedCount = 0,
            ClaimedPresents = 0,
            LastReward = "None",
            StatusText = "Idle"
        }

        local XmasStatusParagraph = Section_EventTab_Xmas:AddParagraph({
            Title = "Christmas Status",
            Content = "Gift Doors     : 0/8 Ready\nClock Event    : Checking\nSkating Pool   : 0 Presents\nLast Reward    : None\nStatus         : Idle"
        })

        local function formatHMS(sec)
            local v = math.max(0, math.ceil(tonumber(sec) or 0))
            local h = math.floor(v / 3600)
            local m = math.floor((v % 3600) / 60)
            local s = v % 60
            return string.format("%02d:%02d:%02d", h, m, s)
        end

        local function getDoorCooldownMap()
            local cd = nil
            pcall(function()
                local replion = GetPlayerDataReplion()
                if replion then
                    cd = replion:Get("HolidayLootbox26")
                end
            end)
            return type(cd) == "table" and cd or {}
        end

        local function getDoorRemaining(houseId, cdMap)
            local ts = cdMap and cdMap[houseId]
            if type(ts) ~= "number" then return 0 end
            return math.max(0, math.ceil(ts + DOOR_COOLDOWN - workspace:GetServerTimeNow()))
        end

        local function getHolidayDoors()
            local cdMap = getDoorCooldownMap()
            local seen = {}
            local doors = {}

            local function addDoorModel(m)
                if not m or seen[m] or not m:IsA("Model") then return end
                local hId = m:GetAttribute("HouseId")
                if type(hId) ~= "string" then return end
                local rp = m:FindFirstChild("RootPart")
                local kp = rp and rp:FindFirstChild("KnockPrompt")
                seen[m] = true
                table.insert(doors, {
                    Model = m,
                    HouseId = hId,
                    RootPart = rp,
                    Prompt = kp,
                    Remaining = getDoorRemaining(hId, cdMap)
                })
            end

            for _, obj in ipairs(CollectionSvc:GetTagged("TrickOrTreatDoor")) do
                addDoorModel(obj)
            end
            local islands = Workspace:FindFirstChild("Islands")
            local xmasIsle = islands and islands:FindFirstChild("Christmas Island")
            local housesFolder = xmasIsle and xmasIsle:FindFirstChild("Houses")
            if housesFolder then
                for _, ch in ipairs(housesFolder:GetChildren()) do
                    addDoorModel(ch)
                end
            end

            table.sort(doors, function(a, b)
                return tostring(a.HouseId) < tostring(b.HouseId)
            end)
            return doors
        end

        local function getGingerbreadClockInfo()
            local cycleSec, activeSec, offsetSec = 14400, 3600, 0
            pcall(function()
                local sharedFolder = ReplicatedStorage:FindFirstChild("Shared")
                local mod = sharedFolder and sharedFolder:FindFirstChild("GingerbreadClock")
                if mod and mod:IsA("ModuleScript") then
                    local ok, tbl = pcall(require, mod)
                    if ok and type(tbl) == "table" then
                        cycleSec = tonumber(tbl.CycleSeconds) or cycleSec
                        activeSec = tonumber(tbl.ActiveSeconds) or activeSec
                        offsetSec = tonumber(tbl.CycleOffset) or offsetSec
                    end
                end
            end)
            local now = workspace:GetServerTimeNow()
            local phase = (now - offsetSec) % cycleSec
            local waitSpan = cycleSec - activeSec
            local active = phase >= waitSpan
            local rem = active and (cycleSec - phase) or (waitSpan - phase)
            pcall(function()
                local modRepl = ReplicatedStorage:FindFirstChild("Packages") and ReplicatedStorage.Packages:FindFirstChild("Replion")
                if modRepl then
                    local Replion = require(modRepl)
                    local evRepl = Replion and Replion.Client and Replion.Client:GetReplion("Events")
                    if evRepl and evRepl.Find and evRepl:Find("Events", "Gingerbread Clock") then
                        active = true
                    end
                end
            end)
            local trackPos = CLOCK_POS
            for _, t in ipairs(CollectionSvc:GetTagged("GingerbreadClockTrack")) do
                pcall(function()
                    if t:IsA("PVInstance") then
                        trackPos = t:GetPivot().Position
                    elseif t:IsA("BasePart") then
                        trackPos = t.Position
                    end
                end)
                break
            end
            return active, math.max(0, rem), trackPos
        end

        local function getSkatingInfo()
            local chanName = "SkatingRewards"
            local radius = 8
            local rootFolderName = "Skating"
            local boundsName = "RinkBounds"
            pcall(function()
                local sharedFolder = ReplicatedStorage:FindFirstChild("Shared")
                local mod = sharedFolder and sharedFolder:FindFirstChild("SkatingConfig")
                if mod and mod:IsA("ModuleScript") then
                    local ok, cfg = pcall(require, mod)
                    if ok and type(cfg) == "table" then
                        if type(cfg.REPLION_CHANNEL) == "string" then chanName = cfg.REPLION_CHANNEL end
                        if tonumber(cfg.PICKUP_RADIUS) then radius = tonumber(cfg.PICKUP_RADIUS) end
                        if type(cfg.ROOT_FOLDER) == "string" then rootFolderName = cfg.ROOT_FOLDER end
                        if type(cfg.BOUNDS_NAME) == "string" then boundsName = cfg.BOUNDS_NAME end
                    end
                end
            end)
            return chanName, radius, rootFolderName, boundsName
        end

        local function getSkatingRewards()
            local list = {}
            local chanName = getSkatingInfo()
            pcall(function()
                local modRepl = ReplicatedStorage:FindFirstChild("Packages") and ReplicatedStorage.Packages:FindFirstChild("Replion")
                if not modRepl then return end
                local Replion = require(modRepl)
                local sr = Replion and Replion.Client and Replion.Client:GetReplion(chanName)
                local raw = sr and sr:Get("Rewards")
                if type(raw) == "table" then
                    for _, entry in pairs(raw) do
                        if type(entry) == "table" and entry.Id ~= nil and typeof(entry.Position) == "Vector3" then
                            table.insert(list, { Id = entry.Id, Position = entry.Position })
                        end
                    end
                end
            end)
            return list
        end

        local function updateXmasStatusUI(overrideStatus)
            if overrideStatus then
                xmasState.StatusText = overrideStatus
            end
            local doors = getHolidayDoors()
            local readyCount = 0
            local minRem = nil
            for _, d in ipairs(doors) do
                if d.Remaining <= 0 then
                    readyCount = readyCount + 1
                elseif not minRem or d.Remaining < minRem then
                    minRem = d.Remaining
                end
            end
            local doorStr
            if #doors == 0 then
                doorStr = "Visit Christmas Island to scan"
            elseif readyCount > 0 then
                doorStr = string.format("%d/%d Ready", readyCount, #doors)
            else
                doorStr = "0/" .. tostring(#doors) .. " Cooldown " .. formatHMS(minRem)
            end

            local clockActive, clockRem = getGingerbreadClockInfo()
            local clockStr = (clockActive and "ACTIVE " or "Next in ") .. formatHMS(clockRem)
            local presents = getSkatingRewards()

            local txt = string.format(
                "Gift Doors     : %s\nClock Event    : %s\nSkating Pool   : %d Presents | Claimed: %d\nLast Reward    : %s\nStatus         : %s",
                doorStr,
                clockStr,
                #presents,
                xmasState.ClaimedPresents,
                tostring(xmasState.LastReward or "None"),
                tostring(xmasState.StatusText or "Idle")
            )
            SafeUpdateParagraph(XmasStatusParagraph, txt)
            return doors, readyCount, clockActive
        end

        local function runAutoRhythmForKnock(payload)
            if type(payload) ~= "table" or type(payload.SessionId) ~= "string" or type(payload.Notes) ~= "table" then
                return
            end
            local rfReady = GetServerRemote("RF/RhythmMinigameReady") or (net and net:FindFirstChild("RF/RhythmMinigameReady"))
            local reInput = GetServerRemote("RE/RhythmMinigameInput") or (net and net:FindFirstChild("RE/RhythmMinigameInput"))
            local rfCancel = GetServerRemote("RF/RhythmMinigameCancel") or (net and net:FindFirstChild("RF/RhythmMinigameCancel"))
            local reEnded = GetServerRemote("RE/RhythmMinigameEnded") or (net and net:FindFirstChild("RE/RhythmMinigameEnded"))
            if not rfReady or not reInput then return end

            local sid = payload.SessionId
            local ended = false
            local endConn = nil
            if reEnded and reEnded:IsA("RemoteEvent") then
                endConn = reEnded.OnClientEvent:Connect(function(esid)
                    if esid == sid then
                        ended = true
                    end
                end)
            end

            local cutsceneWait = os.clock() + 5
            while LocalPlayer and LocalPlayer:GetAttribute("InCutscene") == true and os.clock() < cutsceneWait and not ended do
                task.wait(0.1)
            end

            local okR, startAt = pcall(function()
                return rfReady:InvokeServer(sid)
            end)
            if not okR or type(startAt) ~= "number" or ended then
                if endConn then pcall(function() endConn:Disconnect() end) end
                if not ended and rfCancel then pcall(function() rfCancel:InvokeServer(sid) end) end
                return
            end

            local events = {}
            for _, note in ipairs(payload.Notes) do
                if type(note) == "table" and note.Lane and type(note.Time) == "number" then
                    table.insert(events, { Time = note.Time, Lane = note.Lane, Down = true })
                    if type(note.Length) == "number" and note.Length > 0 then
                        table.insert(events, { Time = note.Time + note.Length + 0.02, Lane = note.Lane, Down = false })
                    end
                end
            end
            table.sort(events, function(a, b)
                if math.abs(a.Time - b.Time) > 1e-6 then return a.Time < b.Time end
                if a.Down ~= b.Down then return not a.Down end
                return a.Lane < b.Lane
            end)

            updateXmasStatusUI("Solving Rhythm (" .. tostring(#payload.Notes) .. " notes)...")

            local idx = 1
            local totalEv = #events
            local deadline = startAt + (tonumber(payload.Duration) or 60) + 12
            while not ended and _G._QH_AutoKnockRhythm and idx <= totalEv and workspace:GetServerTimeNow() < deadline do
                local ev = events[idx]
                local targetAbs = startAt + ev.Time
                local now = workspace:GetServerTimeNow()
                if now < targetAbs then
                    local diff = targetAbs - now
                    if diff > 0.06 then
                        task.wait(math.min(diff - 0.03, 0.25))
                    else
                        RunSvc.Heartbeat:Wait()
                    end
                else
                    while idx <= totalEv and (workspace:GetServerTimeNow() - startAt) >= events[idx].Time do
                        local cur = events[idx]
                        pcall(function()
                            reInput:FireServer(sid, cur.Lane, cur.Down, cur.Time)
                        end)
                        idx = idx + 1
                    end
                end
            end

            local waitEnd = os.clock() + 5
            while not ended and os.clock() < waitEnd do
                task.wait(0.1)
            end
            if endConn then pcall(function() endConn:Disconnect() end) end
        end

        local function ensureKnockRhythmHook(enabled)
            _G._QH_AutoKnockRhythm = enabled
            _G._QH_RhythmHandlers = _G._QH_RhythmHandlers or {}
            _G._QH_RhythmHandlers.XmasKnock = enabled and runAutoRhythmForKnock or nil
            pcall(function()
                local ctrlFolder = ReplicatedStorage:FindFirstChild("Controllers")
                local mod = ctrlFolder and ctrlFolder:FindFirstChild("RhythmMinigameController")
                if not mod or not mod:IsA("ModuleScript") then return end
                local ok, ctrl = pcall(require, mod)
                if not ok or type(ctrl) ~= "table" then return end
                if not ctrl._qhOrigPlay and type(ctrl.Play) == "function" then
                    ctrl._qhOrigPlay = ctrl.Play
                    ctrl.Play = function(self, payload)
                        local handlers = _G._QH_RhythmHandlers
                        if type(handlers) == "table" then
                            if type(handlers.Voidspire) == "function" then
                                task.spawn(handlers.Voidspire, payload)
                                return
                            elseif _G._QH_AutoKnockRhythm and type(handlers.XmasKnock) == "function" then
                                task.spawn(handlers.XmasKnock, payload)
                                return
                            end
                        end
                        if ctrl._qhOrigPlay then
                            return ctrl._qhOrigPlay(self, payload)
                        end
                    end
                end
            end)
        end

        local function streamToPosition(pos)
            pcall(function()
                if LocalPlayer and type(LocalPlayer.RequestStreamAroundAsync) == "function" then
                    LocalPlayer:RequestStreamAroundAsync(pos, 25)
                end
            end)
        end

        local function knockAllReadyDoorsOnce(keepActiveCheck)
            ensureKnockRhythmHook(true)
            local reResult = GetServerRemote("RE/HolidayLootboxResult") or (net and net:FindFirstChild("RE/HolidayLootboxResult"))
            local reKnock = GetServerRemote("RE/HolidayLootboxKnock") or (net and net:FindFirstChild("RE/HolidayLootboxKnock"))

            local doors = getHolidayDoors()
            if #doors < 8 then
                streamToPosition(XMAS_HOUSES_CENTER)
                TeleportTo(CFrame.new(XMAS_HOUSES_CENTER))
                for _ = 1, 20 do
                    task.wait(0.15)
                    doors = getHolidayDoors()
                    if #doors >= 8 then break end
                end
            end

            local knockedAny = false
            for _, door in ipairs(doors) do
                if keepActiveCheck and not keepActiveCheck() then break end
                local cdNow = getDoorCooldownMap()
                if getDoorRemaining(door.HouseId, cdNow) <= 0 and door.RootPart then
                    knockedAny = true
                    updateXmasStatusUI("Knocking " .. tostring(door.HouseId) .. "...")
                    local targetPos = door.RootPart.Position + Vector3.new(0, 2.5, 0)
                    streamToPosition(targetPos)
                    TeleportTo(CFrame.new(targetPos))
                    task.wait(0.3)

                    local gotResult = false
                    local rewardText = nil
                    local resConn = nil
                    if reResult and reResult:IsA("RemoteEvent") then
                        resConn = reResult.OnClientEvent:Connect(function(resTbl)
                            if type(resTbl) == "table" and (resTbl.Door == door.Model or resTbl.Completed ~= nil) then
                                gotResult = true
                                if type(resTbl.RewardText) == "string" then
                                    rewardText = resTbl.RewardText
                                elseif type(resTbl.EntryId) == "string" then
                                    rewardText = resTbl.EntryId
                                end
                            end
                        end)
                    end

                    local prompt = door.RootPart:FindFirstChild("KnockPrompt")
                    if prompt and prompt:IsA("ProximityPrompt") then
                        pcall(function()
                            prompt.RequiresLineOfSight = false
                            prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance or 10, 20)
                        end)
                        if typeof(fireproximityprompt) == "function" then
                            pcall(function() fireproximityprompt(prompt) end)
                        else
                            pcall(function() prompt:InputHoldBegin() end)
                            task.wait(0.1)
                            pcall(function() prompt:InputHoldEnd() end)
                        end
                    elseif reKnock and reKnock:IsA("RemoteEvent") then
                        pcall(function() reKnock:FireServer(door.Model) end)
                    end

                    local waitStart = os.clock()
                    local fallbackFired = false
                    while (not keepActiveCheck or keepActiveCheck()) and os.clock() - waitStart < 28 do
                        if gotResult then break end
                        local cdCheck = getDoorCooldownMap()
                        if getDoorRemaining(door.HouseId, cdCheck) > 0 then
                            gotResult = true
                            break
                        end
                        if not fallbackFired and (os.clock() - waitStart) > 2.0 and prompt and prompt.Enabled and reKnock then
                            fallbackFired = true
                            pcall(function() reKnock:FireServer(door.Model) end)
                        end
                        task.wait(0.2)
                    end

                    if resConn then pcall(function() resConn:Disconnect() end) end
                    if gotResult then
                        xmasState.KnockedCount = xmasState.KnockedCount + 1
                        if rewardText then
                            xmasState.LastReward = rewardText
                            NotifySuccess("Gift House", tostring(door.HouseId) .. ": " .. tostring(rewardText))
                        end
                    end
                    task.wait(0.4)
                end
            end

            if not xmasState.AutoHouses then
                ensureKnockRhythmHook(false)
            end
            return knockedAny
        end

        Section_EventTab_Xmas:AddToggle("Toggle_AutoGiftHouses", {
            Title = "Auto Gift Houses",
            Description = "Otomatis ketuk semua pintu hadiah Natal dan selesaikan minigame rhythm",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                xmasState.AutoHouses = state
                if xmasState.HouseThread then
                    pcall(function() task.cancel(xmasState.HouseThread) end)
                    xmasState.HouseThread = nil
                end
                if state then
                    local hrp = getHRP()
                    if hrp and (hrp.Position - XMAS_HOUSES_CENTER).Magnitude > 250 then
                        xmasState.HouseReturnCF = hrp.CFrame
                    end
                    ensureKnockRhythmHook(true)
                    xmasState.HouseThread = task.spawn(function()
                        while xmasState.AutoHouses do
                            local doors, readyCount = updateXmasStatusUI()
                            if #doors == 0 or readyCount > 0 then
                                knockAllReadyDoorsOnce(function() return xmasState.AutoHouses end)
                                if not xmasState.AutoHouses then break end
                                doors, readyCount = updateXmasStatusUI()
                            end
                            if #doors > 0 and readyCount == 0 then
                                if xmasState.HouseReturnCF then
                                    local hrpNow = getHRP()
                                    if hrpNow and (hrpNow.Position - XMAS_HOUSES_CENTER).Magnitude <= 350 then
                                        streamToPosition(xmasState.HouseReturnCF.Position)
                                        TeleportTo(xmasState.HouseReturnCF)
                                        task.wait(0.25)
                                        NotifyInfo("Gift Houses", "Semua pintu selesai diketuk! Kembali ke posisi awal.")
                                    end
                                end
                                updateXmasStatusUI("All Doors on Cooldown")
                                for _ = 1, 10 do
                                    if not xmasState.AutoHouses then break end
                                    task.wait(1)
                                end
                            else
                                task.wait(1.5)
                            end
                        end
                        ensureKnockRhythmHook(false)
                        xmasState.HouseThread = nil
                    end)
                    NotifySuccess("Christmas", "Auto Gift Houses ON!")
                else
                    ensureKnockRhythmHook(false)
                    updateXmasStatusUI("Idle")
                    NotifyInfo("Christmas", "Auto Gift Houses OFF.")
                end
            end
        })

        Section_EventTab_Xmas:AddToggle("Toggle_AutoGingerbreadClock", {
            Title = "Auto Gingerbread Clock",
            Description = "Otomatis menuju Gingerbread Clock saat event aktif lalu kembali saat selesai",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                xmasState.AutoClock = state
                if xmasState.ClockThread then
                    pcall(function() task.cancel(xmasState.ClockThread) end)
                    xmasState.ClockThread = nil
                end
                if state then
                    local hrp = getHRP()
                    if hrp and (hrp.Position - CLOCK_POS).Magnitude > 120 then
                        xmasState.ClockReturnCF = hrp.CFrame
                    end
                    xmasState.ClockThread = task.spawn(function()
                        while xmasState.AutoClock do
                            local isActive, rem, trackPos = getGingerbreadClockInfo()
                            if isActive then
                                local hrpNow = getHRP()
                                if hrpNow then
                                    if not xmasState.ClockReturnCF and (hrpNow.Position - trackPos).Magnitude > 120 then
                                        xmasState.ClockReturnCF = hrpNow.CFrame
                                    end
                                    if (hrpNow.Position - trackPos).Magnitude > 40 then
                                        local dest = trackPos + Vector3.new(0, 4, 0)
                                        streamToPosition(dest)
                                        TeleportTo(CFrame.new(dest))
                                        task.wait(0.3)
                                    end
                                end
                                updateXmasStatusUI("Clock Active " .. formatHMS(rem))
                            else
                                if xmasState.ClockReturnCF then
                                    local hrpNow = getHRP()
                                    if hrpNow and (hrpNow.Position - trackPos).Magnitude <= 140 then
                                        streamToPosition(xmasState.ClockReturnCF.Position)
                                        TeleportTo(xmasState.ClockReturnCF)
                                        task.wait(0.25)
                                        NotifyInfo("Gingerbread Clock", "Event selesai! Kembali ke posisi awal.")
                                    end
                                end
                                updateXmasStatusUI("Waiting Clock " .. formatHMS(rem))
                            end
                            task.wait(2)
                        end
                        xmasState.ClockThread = nil
                    end)
                    NotifySuccess("Christmas", "Auto Gingerbread Clock ON!")
                else
                    updateXmasStatusUI("Idle")
                    NotifyInfo("Christmas", "Auto Gingerbread Clock OFF.")
                end
            end
        })

        Section_EventTab_Xmas:AddToggle("Toggle_AutoSkatingPresents", {
            Title = "Auto Skating Presents",
            Description = "Otomatis ambil hadiah skating yang muncul di arena es Natal",
            Default = false,
            Callback = function(state)
                if not _uiReady then return end
                xmasState.AutoSkating = state
                if xmasState.SkatingThread then
                    pcall(function() task.cancel(xmasState.SkatingThread) end)
                    xmasState.SkatingThread = nil
                end
                if state then
                    local hrp = getHRP()
                    if hrp then
                        xmasState.SkatingReturnCF = hrp.CFrame
                    end
                    xmasState.SkatingThread = task.spawn(function()
                        local reClaim = GetServerRemote("RE/ClaimSkatingReward") or (net and net:FindFirstChild("RE/ClaimSkatingReward"))
                        local _, _, rootFolderName, boundsName = getSkatingInfo()
                        local patrolIdx = 1
                        while xmasState.AutoSkating do
                            local rewards = getSkatingRewards()
                            if #rewards > 0 then
                                for _, rw in ipairs(rewards) do
                                    if not xmasState.AutoSkating then break end
                                    updateXmasStatusUI("Claiming Present...")
                                    local dest = rw.Position + Vector3.new(0, 3, 0)
                                    streamToPosition(dest)
                                    TeleportTo(CFrame.new(dest))
                                    task.wait(0.18)
                                    if reClaim and reClaim:IsA("RemoteEvent") then
                                        pcall(function() reClaim:FireServer(rw.Id) end)
                                    end
                                    xmasState.ClaimedPresents = xmasState.ClaimedPresents + 1
                                    xmasState.LastReward = "Skating Present"
                                    task.wait(0.2)
                                end
                            else
                                local wsRoot = Workspace:FindFirstChild("WorldSetup")
                                local skRoot = wsRoot and wsRoot:FindFirstChild(rootFolderName)
                                local rinkPart = skRoot and skRoot:FindFirstChild(boundsName, true)
                                if rinkPart and rinkPart:IsA("BasePart") then
                                    local halfX = math.max(10, rinkPart.Size.X * 0.35)
                                    local halfZ = math.max(10, rinkPart.Size.Z * 0.35)
                                    local offsets = {
                                        Vector3.new(halfX, 3, 0),
                                        Vector3.new(0, 3, halfZ),
                                        Vector3.new(-halfX, 3, 0),
                                        Vector3.new(0, 3, -halfZ)
                                    }
                                    local pt = rinkPart.CFrame:PointToWorldSpace(offsets[patrolIdx])
                                    patrolIdx = (patrolIdx % #offsets) + 1
                                    local hrpNow = getHRP()
                                    if hrpNow and (hrpNow.Position - rinkPart.Position).Magnitude > 220 then
                                        streamToPosition(pt)
                                        TeleportTo(CFrame.new(pt))
                                    else
                                        local char = LocalPlayer and LocalPlayer.Character
                                        local hum = char and char:FindFirstChildOfClass("Humanoid")
                                        if hum then hum:MoveTo(pt) end
                                    end
                                end
                                updateXmasStatusUI("Skating for Presents...")
                                task.wait(0.9)
                            end
                        end
                        xmasState.SkatingThread = nil
                    end)
                    NotifySuccess("Christmas", "Auto Skating Presents ON!")
                else
                    if xmasState.SkatingReturnCF then
                        streamToPosition(xmasState.SkatingReturnCF.Position)
                        TeleportTo(xmasState.SkatingReturnCF)
                        xmasState.SkatingReturnCF = nil
                    end
                    updateXmasStatusUI("Idle")
                    NotifyInfo("Christmas", "Auto Skating Presents OFF.")
                end
            end
        })

        Section_EventTab_Xmas:AddButton({
            Title = "Knock All Ready Doors Now",
            Description = "Langsung ketuk semua pintu hadiah yang tidak cooldown",
            Callback = function()
                task.spawn(function()
                    local hrp = getHRP()
                    local savedCF = hrp and (hrp.Position - XMAS_HOUSES_CENTER).Magnitude > 250 and hrp.CFrame or nil
                    local did = knockAllReadyDoorsOnce(nil)
                    if savedCF then
                        streamToPosition(savedCF.Position)
                        TeleportTo(savedCF)
                    end
                    updateXmasStatusUI("Idle")
                    if did then
                        NotifySuccess("Gift Houses", "Selesai ketuk semua pintu yang siap!")
                    else
                        NotifyInfo("Gift Houses", "Semua pintu masih dalam cooldown.")
                    end
                end)
            end
        })

        local Section_EventTab_TP = EventTab:AddSection("Christmas Teleports", "rbxassetid://10734886004")

        Section_EventTab_TP:AddButton({
            Title = "TP Christmas Island",
            Callback = function()
                local destCF = CFrame.new(1179.3925, 17.9768, 3047.1116, 0.707157, 0.000000, -0.707056, -0.000000, 1.000000, 0.000000, 0.707056, 0.000000, 0.707157)
                streamToPosition(destCF.Position)
                TeleportTo(destCF)
                NotifySuccess("Christmas", "Teleported to Christmas Island!")
            end
        })

        Section_EventTab_TP:AddButton({
            Title = "TP Gift Houses",
            Callback = function()
                streamToPosition(XMAS_HOUSES_CENTER)
                TeleportTo(CFrame.new(XMAS_HOUSES_CENTER))
                NotifySuccess("Christmas", "Teleported to Holiday Gift Houses!")
            end
        })

        Section_EventTab_TP:AddButton({
            Title = "TP Gingerbread Clock",
            Callback = function()
                local _, _, trackPos = getGingerbreadClockInfo()
                local dest = trackPos + Vector3.new(0, 4, 0)
                streamToPosition(dest)
                TeleportTo(CFrame.new(dest))
                NotifySuccess("Christmas", "Teleported to Gingerbread Clock!")
            end
        })

        Section_EventTab_TP:AddButton({
            Title = "TP Skating Rink",
            Callback = function()
                local _, _, rootFolderName, boundsName = getSkatingInfo()
                local wsRoot = Workspace:FindFirstChild("WorldSetup")
                local skRoot = wsRoot and wsRoot:FindFirstChild(rootFolderName)
                local rinkPart = skRoot and skRoot:FindFirstChild(boundsName, true)
                if rinkPart and rinkPart:IsA("BasePart") then
                    local dest = rinkPart.Position + Vector3.new(0, 4, 0)
                    streamToPosition(dest)
                    TeleportTo(CFrame.new(dest))
                    NotifySuccess("Christmas", "Teleported to Skating Rink!")
                else
                    NotifyWarning("Christmas", "Skating Rink belum termuat, coba TP Christmas Island dulu.")
                end
            end
        })

        task.spawn(function()
            while true do
                pcall(updateXmasStatusUI)
                task.wait(2)
            end
        end)
    end)
end

_uiReady = true

pcall(function()
    Fluent:Notify({
        Title = "Quantum | ID",
        Content = "Loaded! Remotes: " .. loadedCount .. " | Failed: " .. failedCount .. " | Map: " .. (isSupported and supportedMaps["121864768012064"] or mapName),
        Duration = 5,
        Icon = "rbxthumb://type=Asset&id=126397329085771&w=420&h=420"
    })
end)

task.delay(1.5, function()
    _scriptInitialized = true
end)
