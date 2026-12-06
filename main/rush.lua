local repo = "https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/"

local Library      = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager  = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

local GunModule = require(game:GetService("ReplicatedStorage").Modules.Weapons.GunModule)

local Options = getgenv().Options
local Toggles = getgenv().Toggles

Library.ShowToggleFrameInKeybinds = true
Library.ShowCustomCursor = true
Library.NotifySide = "Left"

local Window = Library:CreateWindow({
    Title = "Rush | by apple sauce",
    Center = true,
    AutoShow = true,
    Resizable = true,
    ShowCustomCursor = true,
    UnlockMouseWhileOpen = true,
    NotifySide = "Left",
    TabPadding = 8,
    MenuFadeTime = 0.2,
})

local Tabs = {
    Aimbot          = Window:AddTab("Aimbot"),
    Hitbox          = Window:AddTab("Hitbox"),
    ESP             = Window:AddTab("ESP"),
    Skins           = Window:AddTab("Skins"),
    Device          = Window:AddTab("Device"),
    ["UI Settings"] = Window:AddTab("UI Settings"),
}

-- ── aimbot tab ────────────────────────────────────────────────────────────────
local AimGroup     = Tabs.Aimbot:AddLeftGroupbox("Silent Aim")
local MiscGroup    = Tabs.Aimbot:AddRightGroupbox("Settings")
local TriggerGroup = Tabs.Aimbot:AddLeftGroupbox("Triggerbot")

AimGroup:AddToggle("SilentAim", {
    Text    = "Silent Aim",
    Default = false,
    Tooltip = "Bends shots toward closest target in FOV",
})

AimGroup:AddSlider("HitChance", {
    Text     = "Hit Chance %",
    Default  = 100,
    Min      = 1,
    Max      = 100,
    Rounding = 0,
    Tooltip  = "Chance per shot that SA actually fires — lower = more legit",
})

AimGroup:AddToggle("SmoothLock", {
    Text    = "Smooth Lock",
    Default = false,
    Tooltip = "Pulls mouse toward target each frame",
}):AddKeyPicker("SmoothLockKey", {
    Default         = "None",
    SyncToggleState = false,
    Mode            = "Toggle",
    Text            = "Smooth Lock Key",
    NoUI            = false,
})

AimGroup:AddSlider("SmoothLockStrength", {
    Text     = "Smooth Strength",
    Default  = 10,
    Min      = 1,
    Max      = 100,
    Rounding = 0,
    Tooltip  = "Higher = snappier pull",
})

AimGroup:AddToggle("AntiKatana", {
    Text    = "Anti-Katana",
    Default = true,
    Tooltip = "Suppresses aim during enemy katana deflect",
})

MiscGroup:AddSlider("FOV", {
    Text     = "FOV Radius",
    Default  = 180,
    Min      = 10,
    Max      = 500,
    Rounding = 0,
    Compact  = false,
    Tooltip  = "Viewport pixel radius for target selection",
})

MiscGroup:AddDropdown("TargetPart", {
    Values  = { "Head", "HumanoidRootPart", "UpperTorso" },
    Default = 1,
    Multi   = false,
    Text    = "Target Part",
})

MiscGroup:AddToggle("ClosestPart", {
    Text    = "Closest Part",
    Default = false,
    Tooltip = "Aims at whichever body part is closest to crosshair instead of fixed target part",
})

MiscGroup:AddToggle("TeamCheck", {
    Text    = "Team Check",
    Default = true,
    Tooltip = "Skip teammates",
})

-- triggerbot
TriggerGroup:AddToggle("Triggerbot", {
    Text    = "Triggerbot",
    Default = false,
    Tooltip = "Auto-clicks when crosshair is over an enemy",
})

TriggerGroup:AddSlider("TriggerDelay", {
    Text     = "Trigger Delay (ms)",
    Default  = 50,
    Min      = 0,
    Max      = 500,
    Rounding = 0,
    Tooltip  = "Delay before clicking after detecting enemy",
})

TriggerGroup:AddSlider("TriggerHoldTime", {
    Text     = "Hold Time (ms)",
    Default  = 80,
    Min      = 10,
    Max      = 300,
    Rounding = 0,
    Tooltip  = "How long to hold the click",
})

TriggerGroup:AddToggle("TriggerScopeOnly", {
    Text    = "Scope Only",
    Default = false,
    Tooltip = "Triggerbot only fires while scoped in",
})

-- ── hitbox tab ────────────────────────────────────────────────────────────────
local HBGroup = Tabs.Hitbox:AddLeftGroupbox("Hitbox Expander")

HBGroup:AddToggle("HitboxExpander", {
    Text    = "Hitbox Expander",
    Default = false,
    Tooltip = "Grows enemy character parts to make them easier to hit",
})

HBGroup:AddSlider("HitboxSize", {
    Text     = "Hitbox Size",
    Default  = 10,
    Min      = 1,
    Max      = 60,
    Rounding = 0,
    Tooltip  = "Added studs to each hitbox dimension",
})

HBGroup:AddDropdown("HitboxMode", {
    Values  = { "Add", "Set" },
    Default = 1,
    Multi   = false,
    Text    = "Mode",
    Tooltip = "Add: grows from original size. Set: sets fixed size.",
})

-- ── ESP tab ───────────────────────────────────────────────────────────────────
local ESPGroup = Tabs.ESP:AddLeftGroupbox("ESP")

ESPGroup:AddToggle("ESPEnabled", {
    Text    = "ESP",
    Default = false,
    Tooltip = "Shows box, name, health, distance on enemies",
})

ESPGroup:AddToggle("ESPBox", {
    Text    = "Box",
    Default = true,
})

ESPGroup:AddToggle("ESPName", {
    Text    = "Name",
    Default = true,
})

ESPGroup:AddToggle("ESPHealth", {
    Text    = "Health Bar",
    Default = true,
})

ESPGroup:AddToggle("ESPDistance", {
    Text    = "Distance",
    Default = true,
})

ESPGroup:AddToggle("ESPTracers", {
    Text    = "Tracers",
    Default = false,
})

ESPGroup:AddToggle("ESPWallCheck", {
    Text    = "Wall Check",
    Default = false,
    Tooltip = "Only show ESP for visible enemies",
})

ESPGroup:AddLabel("ESP Color"):AddColorPicker("ESPColor", {
    Default = Color3.fromRGB(255, 50, 50),
    Title   = "ESP Color",
})

-- ── device tab ────────────────────────────────────────────────────────────────
local DeviceGroup = Tabs.Device:AddLeftGroupbox("Device Spoofer")

DeviceGroup:AddDropdown("SpoofDevice", {
    Values  = { "PC", "Mobile", "Console" },
    Default = 1,
    Multi   = false,
    Text    = "Spoof As",
})

DeviceGroup:AddButton({
    Text = "Apply",
    Func = function()
        lp:SetAttribute("Platform", Options.SpoofDevice.Value)
        Library:Notify("Spoofed as " .. Options.SpoofDevice.Value, 3)
    end,
})

DeviceGroup:AddButton({
    Text = "Reset",
    Func = function()
        lp:SetAttribute("Platform", nil)
        Library:Notify("Platform reset", 2)
    end,
})

-- ═════════════════════════════════════════════════════════════════════════════
-- SERVICES + MODULES
-- ═════════════════════════════════════════════════════════════════════════════
local Players    = game:GetService("Players")
local RS         = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UIS        = game:GetService("UserInputService")
local lp         = Players.LocalPlayer

local Modules    = RS:WaitForChild("Modules")
local WatchState = require(Modules:WaitForChild("WatchState"))
local Loadout    = require(Modules:WaitForChild("Loadout"))
local SkinDefs   = require(RS:WaitForChild("Configs"):WaitForChild("SkinDefinitions"))
local WeaponSkins = RS:WaitForChild("WeaponSkins")

-- ── cfg (synced to UI) ────────────────────────────────────────────────────────
local cfg = {
    enabled    = false,
    targetpart = "Head",
    fov        = 180,
    teamcheck  = true,
}

Toggles.SilentAim:OnChanged(function() cfg.enabled = Toggles.SilentAim.Value end)
Options.TargetPart:OnChanged(function() cfg.targetpart = Options.TargetPart.Value end)
Options.FOV:OnChanged(function() cfg.fov = Options.FOV.Value end)
Toggles.TeamCheck:OnChanged(function() cfg.teamcheck = Toggles.TeamCheck.Value end)

-- ── helpers ───────────────────────────────────────────────────────────────────
local function isOwnCharacter(model)
    return lp.Character and lp.Character == model
end

local function getEnemyModels()
    local t      = {}
    local myTeam = lp.Team
    for _, model in ipairs(workspace:GetChildren()) do
        local hum = model:FindFirstChildOfClass("Humanoid")
        if not (hum and hum.Health > 0) then continue end
        if isOwnCharacter(model) then continue end
        if model:GetAttribute("KDecoy") then continue end
        local owner = Players:GetPlayerFromCharacter(model)
        if cfg.teamcheck and myTeam ~= nil and owner and owner.Team == myTeam then continue end
        table.insert(t, model)
    end
    return t
end

-- ── all parts list (used by closest part mode) ────────────────────────────────
local ALL_PARTS = {
    "Head", "UpperTorso", "LowerTorso", "HumanoidRootPart",
    "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm",
    "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg",
    "LeftHand", "RightHand", "LeftFoot", "RightFoot",
}

-- ── target list ───────────────────────────────────────────────────────────────
local activeTargets = {}

task.spawn(function()
    while task.wait(0.5) do
        local t = {}
        for _, model in ipairs(getEnemyModels()) do
            local part = model:FindFirstChild(cfg.targetpart)
            if part then table.insert(t, part) end
        end
        activeTargets = t
    end
end)

-- ── FOV picker ────────────────────────────────────────────────────────────────
local function getClosestTarget()
    if not cfg.enabled then return nil end
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local center = cam.ViewportSize / 2
    local best, bestDist = nil, cfg.fov

    if Toggles.ClosestPart.Value then
        for _, model in ipairs(getEnemyModels()) do
            for _, pn in ipairs(ALL_PARTS) do
                local part = model:FindFirstChild(pn)
                if not (part and part.Parent) then continue end
                local sp, on = cam:WorldToViewportPoint(part.Position)
                if not on then continue end
                local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                if d < bestDist then bestDist, best = d, part end
            end
        end
    else
        for _, part in ipairs(activeTargets) do
            if not (part and part.Parent) then continue end
            local sp, on = cam:WorldToViewportPoint(part.Position)
            if not on then continue end
            local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
            if d < bestDist then bestDist, best = d, part end
        end
    end

    return best
end

-- ── anti-katana ───────────────────────────────────────────────────────────────
local function targetIsDeflecting(target)
    if not (target and target.Parent) then return false end
    local player = Players:GetPlayerFromCharacter(target.Parent)
    if not player then return false end
    local ok, equipped = pcall(Loadout.equipped, player)
    if not ok or equipped ~= "Katana" then return false end
    return player:GetAttribute(WatchState.DEFLECTING) == true
end

-- ── silent aim hooks ──────────────────────────────────────────────────────────
local hooked = false

local function applyHooks()
    if hooked then return end

    local ok1, HitDetection = pcall(function()
        return require(RS:WaitForChild("Modules"):WaitForChild("Weapons"):WaitForChild("HitDetection"))
    end)
    local ok2, CameraPOV = pcall(function()
        return require(RS:WaitForChild("Modules"):WaitForChild("CameraPOV"))
    end)

    if not (ok1 and ok2) then return end
    hooked = true

    local origAimRay = CameraPOV.aimRay
    CameraPOV.aimRay = function(character, hitbox)
        local origin, dir = origAimRay(character, hitbox)
        local target = getClosestTarget()
        if target then
            if Toggles.AntiKatana.Value and targetIsDeflecting(target) then
                return origin, dir
            end
            local chance = (Options.HitChance.Value or 100) / 100
            if math.random() <= chance then
                return origin, (target.Position - origin).Unit
            end
        end
        return origin, dir
    end

    local origCast = HitDetection.cast
    HitDetection.cast = function(origin, direction, params, character, ...)
        local result = origCast(origin, direction, params, character, ...)
        if result then return result end
        if not cfg.enabled then return result end

        local target = getClosestTarget()
        if not target then return result end
        if Toggles.AntiKatana.Value and targetIsDeflecting(target) then return result end

        local chance = (Options.HitChance.Value or 100) / 100
        if math.random() > chance then return result end

        local targetChar   = target.Parent
        local targetPlayer = Players:GetPlayerFromCharacter(targetChar)
        if not targetPlayer then return result end

        return {
            Character = targetChar,
            Instance  = targetPlayer,
            Position  = target.Position,
        }
    end

    Library:Notify("Rush loaded", 3)
end

task.spawn(function()
    while not hooked do
        applyHooks()
        task.wait(1)
    end
end)

-- ── smooth lock ───────────────────────────────────────────────────────────────
local function moveMouseTo(x, y)
    local mousePos = UIS:GetMouseLocation()
    local dx, dy = x - mousePos.X, y - mousePos.Y
    if type(mousemoverel) == "function" then
        mousemoverel(dx, dy)
    elseif type(mousemoveto) == "function" then
        mousemoveto(x, y)
    elseif type(mouse1move) == "function" then
        mouse1move(dx, dy)
    end
end

RunService.RenderStepped:Connect(function()
    if not Toggles.SmoothLock.Value then return end
    local cam = workspace.CurrentCamera
    if not cam then return end

    local myTeam = lp.Team
    local best, bestDist = nil, Options.FOV.Value or 180
    local center = cam.ViewportSize / 2

    if Toggles.ClosestPart.Value then
        for _, model in ipairs(getEnemyModels()) do
            for _, pn in ipairs(ALL_PARTS) do
                local part = model:FindFirstChild(pn)
                if not (part and part.Parent) then continue end
                local sp, on = cam:WorldToViewportPoint(part.Position)
                if not on then continue end
                local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                if d < bestDist then bestDist, best = d, part end
            end
        end
    else
        for _, model in ipairs(workspace:GetChildren()) do
            local hum  = model:FindFirstChildOfClass("Humanoid")
            local part = model:FindFirstChild(Options.TargetPart.Value or "Head")
            if not (hum and hum.Health > 0 and part) then continue end
            if isOwnCharacter(model) then continue end
            if model:GetAttribute("KDecoy") then continue end
            local owner = Players:GetPlayerFromCharacter(model)
            if Toggles.TeamCheck.Value and myTeam ~= nil and owner and owner.Team == myTeam then continue end
            local sp, on = cam:WorldToViewportPoint(part.Position)
            if not on then continue end
            local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
            if d < bestDist then bestDist, best = d, part end
        end
    end

    if not best then return end
    if Toggles.AntiKatana.Value and targetIsDeflecting(best) then return end

    local camPos = cam.CFrame.Position
    local wallParams = RaycastParams.new()
    wallParams.FilterDescendantsInstances = { lp.Character, best.Parent }
    wallParams.FilterType = Enum.RaycastFilterType.Exclude
    if workspace:Raycast(camPos, best.Position - camPos, wallParams) then return end

    local sp = cam:WorldToViewportPoint(best.Position)
    local mousePos = UIS:GetMouseLocation()
    local t = math.clamp((Options.SmoothLockStrength.Value or 10) / 100, 0.01, 1)
    moveMouseTo(mousePos.X + (sp.X - mousePos.X) * t, mousePos.Y + (sp.Y - mousePos.Y) * t)
end)

-- ── triggerbot ────────────────────────────────────────────────────────────────
local triggering = false

RunService.Heartbeat:Connect(function()
    if not Toggles.Triggerbot.Value or triggering then return end
    if Toggles.TriggerScopeOnly.Value and not GunModule.isAiming then return end
    local cam = workspace.CurrentCamera
    if not cam then return end

    local unitRay = cam:ViewportPointToRay(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    local rp = RaycastParams.new()
    rp.FilterDescendantsInstances = { lp.Character }
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local hit = workspace:Raycast(unitRay.Origin, unitRay.Direction * 1000, rp)
    if not hit then return end

    local model = hit.Instance and hit.Instance:FindFirstAncestorOfClass("Model")
    if not model then return end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not (hum and hum.Health > 0) then return end
    if isOwnCharacter(model) then return end
    local myTeam = lp.Team
    local owner = Players:GetPlayerFromCharacter(model)
    if Toggles.TeamCheck.Value and myTeam ~= nil and owner and owner.Team == myTeam then return end

    triggering = true
    task.spawn(function()
        task.wait((Options.TriggerDelay.Value or 50) / 1000)
        if type(mouse1press) == "function" then
            mouse1press()
            task.wait((Options.TriggerHoldTime.Value or 80) / 1000)
            mouse1release()
        elseif type(mouse1click) == "function" then
            mouse1click()
        end
        task.wait(0.05)
        triggering = false
    end)
end)

-- ── hitbox expander ───────────────────────────────────────────────────────────
local hbOriginals = {}

local function restoreHitboxes()
    for part, data in pairs(hbOriginals) do
        if part and part.Parent then
            part.Size = data.Size
            part.LocalTransparencyModifier = data.LTM or 0
        end
    end
    hbOriginals = {}
end

local HB_PARTS = {
    "Head", "UpperTorso", "LowerTorso", "HumanoidRootPart",
    "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm",
    "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg",
    "LeftHand", "RightHand", "LeftFoot", "RightFoot",
}

RunService.Heartbeat:Connect(function()
    if not Toggles.HitboxExpander.Value then
        if next(hbOriginals) then restoreHitboxes() end
        return
    end
    local sz     = Options.HitboxSize.Value or 10
    local mode   = Options.HitboxMode.Value or "Add"
    local myTeam = lp.Team

    for _, model in ipairs(workspace:GetChildren()) do
        local hum = model:FindFirstChildOfClass("Humanoid")
        if not (hum and hum.Health > 0) then continue end
        if isOwnCharacter(model) then continue end
        local owner = Players:GetPlayerFromCharacter(model)
        if Toggles.TeamCheck.Value and myTeam ~= nil and owner and owner.Team == myTeam then continue end

        for _, pn in ipairs(HB_PARTS) do
            local part = model:FindFirstChild(pn)
            if not (part and part:IsA("BasePart")) then continue end
            if not hbOriginals[part] then
                hbOriginals[part] = { Size = part.Size, LTM = part.LocalTransparencyModifier }
            end
            if mode == "Add" then
                local orig = hbOriginals[part].Size
                part.Size = Vector3.new(orig.X + sz, orig.Y + sz, orig.Z + sz)
            else
                part.Size = Vector3.new(sz, sz, sz)
            end
            part.LocalTransparencyModifier = 1
        end
    end
end)

lp.CharacterRemoving:Connect(restoreHitboxes)

-- ── ESP ───────────────────────────────────────────────────────────────────────
local espDrawings = {}

local function removeESP(model)
    local d = espDrawings[model]
    if not d then return end
    for _, obj in pairs(d) do
        pcall(function() obj:Remove() end)
    end
    espDrawings[model] = nil
end

local function makeDrawing(class, props)
    local obj = Drawing.new(class)
    for k, v in pairs(props) do obj[k] = v end
    return obj
end

local function worldToViewport(pos)
    local cam = workspace.CurrentCamera
    if not cam then return Vector2.new(), false end
    local sp, vis = cam:WorldToViewportPoint(pos)
    return Vector2.new(sp.X, sp.Y), vis, sp.Z
end

RunService.RenderStepped:Connect(function()
    if not Toggles.ESPEnabled.Value then
        for model in pairs(espDrawings) do removeESP(model) end
        return
    end

    local cam = workspace.CurrentCamera
    if not cam then return end
    local color = Options.ESPColor.Value or Color3.fromRGB(255, 50, 50)
    local myTeam = lp.Team
    local seen = {}

    for _, model in ipairs(workspace:GetChildren()) do
        local hum = model:FindFirstChildOfClass("Humanoid")
        if not (hum and hum.Health > 0) then
            removeESP(model)
            continue
        end
        if isOwnCharacter(model) then continue end
        local owner = Players:GetPlayerFromCharacter(model)
        if Toggles.TeamCheck.Value and myTeam ~= nil and owner and owner.Team == myTeam then
            removeESP(model)
            continue
        end

        local root = model:FindFirstChild("HumanoidRootPart")
        if not root then removeESP(model); continue end

        if Toggles.ESPWallCheck.Value then
            local rp = RaycastParams.new()
            rp.FilterDescendantsInstances = { lp.Character, model }
            rp.FilterType = Enum.RaycastFilterType.Exclude
            local toTarget = root.Position - cam.CFrame.Position
            local hit = workspace:Raycast(cam.CFrame.Position, toTarget, rp)
            if hit then removeESP(model); continue end
        end

        local _, rootVis = worldToViewport(root.Position)
        if not rootVis then removeESP(model); continue end

        seen[model] = true

        local d = espDrawings[model]
        if not d then
            d = {
                box      = makeDrawing("Square", {Thickness = 1, Filled = false, Visible = false}),
                name     = makeDrawing("Text", {Size = 13, Center = true, Outline = true, Visible = false}),
                health   = makeDrawing("Line", {Thickness = 2, Visible = false}),
                healthBg = makeDrawing("Line", {Thickness = 4, Visible = false, Color = Color3.new(0,0,0)}),
                dist     = makeDrawing("Text", {Size = 11, Center = true, Outline = true, Visible = false}),
                tracer   = makeDrawing("Line", {Thickness = 1, Visible = false}),
            }
            espDrawings[model] = d
        end

        local head = model:FindFirstChild("Head")
        local headPos = head and head.Position or root.Position + Vector3.new(0, 1.5, 0)
        local footPos = root.Position - Vector3.new(0, 3, 0)

        local topSP, topVis = worldToViewport(headPos + Vector3.new(0, 0.5, 0))
        local botSP, botVis = worldToViewport(footPos)

        if not (topVis and botVis) then
            for _, obj in pairs(d) do obj.Visible = false end
            continue
        end

        local height = math.abs(botSP.Y - topSP.Y)
        local width  = height * 0.5
        local left   = topSP.X - width / 2
        local top2   = topSP.Y

        if Toggles.ESPBox.Value then
            d.box.Position = Vector2.new(left, top2)
            d.box.Size     = Vector2.new(width, height)
            d.box.Color    = color
            d.box.Visible  = true
        else
            d.box.Visible = false
        end

        if Toggles.ESPName.Value then
            local displayName = owner and owner.DisplayName or model.Name
            d.name.Text     = displayName
            d.name.Position = Vector2.new(topSP.X, top2 - 16)
            d.name.Color    = color
            d.name.Visible  = true
        else
            d.name.Visible = false
        end

        if Toggles.ESPHealth.Value then
            local ratio      = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
            local barX       = left - 6
            local barTop     = top2
            local barBot     = top2 + height
            local barFillBot = top2 + height * (1 - ratio)
            local hColor     = Color3.fromRGB(math.floor(255*(1-ratio)), math.floor(255*ratio), 0)
            d.healthBg.From    = Vector2.new(barX, barTop)
            d.healthBg.To      = Vector2.new(barX, barBot)
            d.healthBg.Visible = true
            d.health.From      = Vector2.new(barX, barFillBot)
            d.health.To        = Vector2.new(barX, barBot)
            d.health.Color     = hColor
            d.health.Visible   = true
        else
            d.health.Visible   = false
            d.healthBg.Visible = false
        end

        if Toggles.ESPDistance.Value then
            local dist = math.floor((cam.CFrame.Position - root.Position).Magnitude)
            d.dist.Text     = dist .. "m"
            d.dist.Position = Vector2.new(topSP.X, top2 + height + 2)
            d.dist.Color    = Color3.new(1,1,1)
            d.dist.Visible  = true
        else
            d.dist.Visible = false
        end

        if Toggles.ESPTracers.Value then
            d.tracer.From    = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y)
            d.tracer.To      = Vector2.new(topSP.X, top2 + height)
            d.tracer.Color   = color
            d.tracer.Visible = true
        else
            d.tracer.Visible = false
        end
    end

    for model in pairs(espDrawings) do
        if not seen[model] then removeESP(model) end
    end
end)

-- ═════════════════════════════════════════════════════════════════════════════
-- SKIN CHANGER
-- ═════════════════════════════════════════════════════════════════════════════
local SkinGroup  = Tabs.Skins:AddLeftGroupbox("Weapon Skins")
local skinMap    = {}
local weaponList = {}

for _, weaponFolder in ipairs(WeaponSkins:GetChildren()) do
    if not weaponFolder:IsA("Folder") then continue end
    local skins = { "Default" }
    for _, skinModel in ipairs(weaponFolder:GetChildren()) do
        table.insert(skins, skinModel.Name)
    end
    skinMap[weaponFolder.Name] = skins
    table.insert(weaponList, weaponFolder.Name)
end
table.sort(weaponList)

local selectedWeapon = weaponList[1]
local selectedSkin   = "Default"

local function applySkin()
    if not selectedWeapon then return end
    local attr = SkinDefs.equippedAttr(selectedWeapon)
    if not attr then return end
    if selectedSkin == "Default" then
        lp:SetAttribute(attr, nil)
    else
        lp:SetAttribute(attr, selectedSkin)
    end
end

SkinGroup:AddDropdown("WeaponSelect", {
    Values = weaponList, Default = 1, Multi = false,
    Text = "Weapon", Searchable = true,
})
SkinGroup:AddDropdown("SkinSelect", {
    Values = skinMap[selectedWeapon] or { "Default" }, Default = 1, Multi = false,
    Text = "Skin", Searchable = true,
})
SkinGroup:AddButton({
    Text = "Apply Skin",
    Func = function()
        applySkin()
        Library:Notify("Skin: " .. selectedWeapon .. " -> " .. selectedSkin, 3)
    end,
})
SkinGroup:AddButton({
    Text = "Reset All Skins",
    Func = function()
        for _, wn in ipairs(weaponList) do
            local attr = SkinDefs.equippedAttr(wn)
            if attr then lp:SetAttribute(attr, nil) end
        end
        Library:Notify("All skins reset", 3)
    end,
})

Options.WeaponSelect:OnChanged(function()
    selectedWeapon = Options.WeaponSelect.Value
    selectedSkin   = "Default"
    Options.SkinSelect:SetValues(skinMap[selectedWeapon] or { "Default" })
    Options.SkinSelect:SetValue("Default")
end)
Options.SkinSelect:OnChanged(function()
    selectedSkin = Options.SkinSelect.Value
    if not getgenv().__RushSkins then getgenv().__RushSkins = {} end
    getgenv().__RushSkins[selectedWeapon] = selectedSkin
end)

-- ═════════════════════════════════════════════════════════════════════════════
-- UI SETTINGS
-- ═════════════════════════════════════════════════════════════════════════════
local UIGroup = Tabs["UI Settings"]:AddLeftGroupbox("UI")
ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:SetFolder("RushCheat")
SaveManager:SetIgnoreIndexes({})
ThemeManager:ApplyToGroupbox(UIGroup)
SaveManager:BuildConfigSection(Tabs["UI Settings"])
SaveManager:LoadAutoloadConfig()

task.defer(function()
    local cache = getgenv().__RushSkins
    if not cache then return end
    for weaponName, skinName in pairs(cache) do
        if skinName == "Default" then continue end
        local attr = SkinDefs.equippedAttr(weaponName)
        if attr then lp:SetAttribute(attr, skinName) end
    end
    Library:Notify("Skins restored", 3)
end)