-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.m8
-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local GuiService = game:GetService("GuiService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local u5 = require(script.Parent.Parent.Shared.u5)
local CrashHandler = require(script.Parent:WaitForChild("CrashHandler"))

local Module = {}
local LocalPlayer = Players.LocalPlayer
local rng = Random.new()

-- ============================================================================
-- UTILITY FUNCTIONS
-- ============================================================================

local function hexString(length)
    local parts = table.create(length)
    for i = 1, length do
        local n = rng:NextInteger(1, 16)
        parts[i] = string.sub("0123456789ABCDEF", n, n)
    end
    return table.concat(parts)
end

local function newInstance(className, props, parent)
    local inst = Instance.new(className)
    for k, v in pairs(props) do
        inst[k] = v
    end
    inst.Parent = parent
    return inst
end

local function tween(instance, duration, props, style, direction)
    local t = TweenService:Create(
        instance,
        TweenInfo.new(
            duration,
            style or Enum.EasingStyle.Quad,
            direction or Enum.EasingDirection.Out
        ),
        props
    )
    t:Play()
    return t
end

local function richEscape(s)
    return (string.gsub(s, "[&<>\"']", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;",
        ["\""] = "&quot;",
        ["'"] = "&apos;"",
    }))
end

local function hexColor(value, fallback)
    if type(value) ~= "string" then
        return fallback
    end
    local ok, result = pcall(Color3.fromHex, value)
    if ok and result then
        return result
    end
    return fallback
end

local function fmtClock(seconds)
    if seconds >= 3600 then
        return ("%d:%02d:%02d"):format(seconds // 3600, seconds % 3600 // 60, seconds % 60)
    end
    return ("%02d:%02d"):format(seconds // 60, seconds % 60)
end

-- ============================================================================
-- TRAP SYSTEM (honeypot folders in ReplicatedStorage)
-- ============================================================================

local trapArmed = false
local trapDeploying = false
local trapFolders = {}
local trapConfig

local function buildTrapTree(parent, maxDepth, dataValue, counter)
    local stack = { { parent, 1 } }

    while #stack > 0 do
        local entry = table.remove(stack)
        local node, depth = entry[1], entry[2]

        if depth <= maxDepth then
            local config = Instance.new("Configuration")
            config.Name = "Node_" .. hexString(10)

            local data = Instance.new("StringValue")
            data.Name = "Data_" .. hexString(8)
            data.Value = dataValue
            data.Parent = config
            config.Parent = node

            counter.n += 1
            if counter.n % 10 == 0 then
                task.wait()
            end

            if depth + 1 <= maxDepth then
                stack[#stack + 1] = { config, depth + 1 }
            end
        end
    end
end

local function deployTrap()
    if trapDeploying or #trapFolders > 0 then
        return
    end
    trapDeploying = true

    task.spawn(function()
        local ok = pcall(function()
            local dataValue = string.rep(hexString(64), 4)
            local counter = { n = 0 }

            local root = Instance.new("Folder")
            root.Name = u5.camoName(rng)

            local sector = Instance.new("Folder")
            sector.Name = "Sector_1_" .. hexString(8)
            buildTrapTree(sector, 1, dataValue, counter)
            sector.Parent = root
            root.Parent = ReplicatedStorage

            table.insert(trapFolders, root)
        end)

        trapDeploying = false
    end)
end

local Trap = {
    executePunishment = function(_, _) end,
}

function Trap.configure(config)
    trapConfig = config
    local trapTable = type(config) == "table" and config.Trap
    trapArmed = type(trapTable) == "table" and trapTable.Armed == true
    deployTrap()
end

function Trap.onDetection(detectionInfo)
    if not trapArmed then
        return false
    end
    Trap.executePunishment(LocalPlayer, detectionInfo)
    return true
end

function Trap.isArmed()
    return trapArmed
end

function Trap.deactivate()
    for _, folder in ipairs(trapFolders) do
        pcall(function() folder:Destroy() end)
    end
    table.clear(trapFolders)
end

Module.Trap = table.freeze(Trap)

-- ============================================================================
-- UI THEME CONSTANTS
-- ============================================================================

local ACCENT_RED = Color3.fromRGB(235, 28, 48)
local ACCENT_RED_DARK = Color3.fromRGB(70, 0, 8)
local TEXT_WHITE = Color3.fromRGB(238, 234, 230)
local ACCENT_CYAN = Color3.fromRGB(0, 220, 255)

local NOTICE_KIND_COLORS = {
    Announcement = Color3.fromRGB(91, 124, 255),
    Message = Color3.fromRGB(91, 124, 255),
    Warning = Color3.fromRGB(240, 169, 40),
    System = Color3.fromRGB(161, 161, 172),
}

local NOTICE_KIND_LABELS = {
    Announcement = "ANNOUNCEMENT",
    Message = "MESSAGE",
    Warning = "WARNING",
    System = "SERVER",
}

local NOTICE_LANG = {
    EN = {
        ok = "OK",
        votes = "%d votes",
        left = "%ds left",
        ended = "POLL CLOSED",
        timeUp = "Time's up",
        event = "Event",
    },
    TR = {
        ok = "Tamam",
        votes = "%d oy",
        left = "%d sn kaldı",
        ended = "OYLAMA SONA ERDİ",
        timeUp = "Süre doldu",
        event = "Etkinlik",
    },
}

local AUTO_X, AUTO_Y = Enum.AutomaticSize.X, Enum.AutomaticSize.Y

local THEME_DARK = {
    Alpha = 0.16,
    LineAlpha = 0.88,
    Bg = Color3.fromRGB(12, 12, 16),
    Line = Color3.new(1, 1, 1),
    Text = Color3.fromRGB(244, 244, 247),
    Muted = Color3.fromRGB(160, 160, 172),
}

local THEME_LIGHT = {
    Alpha = 0.08,
    LineAlpha = 0.9,
    Bg = Color3.fromRGB(250, 250, 252),
    Line = Color3.new(0, 0, 0),
    Text = Color3.fromRGB(22, 22, 28),
    Muted = Color3.fromRGB(98, 98, 110),
}

-- Duration ranges [min, max, perCharRate] for auto-dismiss
local NOTICE_DURATION = {
    Card = { 4, 12, 20 },
    Banner = { 5, 15, 18 },
    Event = { 8, 25, 20 },
    Full = { 6, 25, 14 },
}

-- Blur strength per notice mode
local NOTICE_BLUR = {
    Full = 14,
    Event = 6,
    Countdown = 6,
    Card = 6,
}

-- ============================================================================
-- UI PRIMITIVE HELPERS
-- ============================================================================

local function builderFont(weight)
    return Font.new("rbxasset://fonts/families/BuilderSans.json", weight)
end

local function circleFrame(props, parent)
    local frame = Instance.new("Frame")
    for k, v in pairs(props) do
        frame[k] = v
    end
    frame.Parent = parent
    frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.BorderSizePixel = 0

    newInstance("UICorner", { CornerRadius = UDim.new(0.5, 0) }, frame)
    return frame
end

local function textLabel(props, parent)
    local label = newInstance("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        RichText = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
    }, parent)

    for k, v in pairs(props) do
        label[k] = v
    end
    return label
end

local function addCorner(parent, radius)
    newInstance("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end

local function addPadding(parent, top, right, bottom, left)
    newInstance("UIPadding", {
        PaddingTop = UDim.new(0, top),
        PaddingRight = UDim.new(0, right or top),
        PaddingBottom = UDim.new(0, bottom or top),
        PaddingLeft = UDim.new(0, left or right or top),
    }, parent)
end

local function addList(parent, spacing, alignment)
    newInstance("UIListLayout", {
        Padding = UDim.new(0, spacing or 0),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = alignment or Enum.HorizontalAlignment.Left,
    }, parent)
end

local function createSurface(parent, palette, props, cornerRadius)
    local frame = newInstance("Frame", props, parent)
    frame.BackgroundColor3 = palette.Dark and Color3.fromRGB(12, 12, 16) or Color3.fromRGB(250, 250, 252)
    frame.BackgroundTransparency = palette.Dark and 0.16 or 0.08
    frame.BorderSizePixel = 0
    cornerRadius = cornerRadius or 14
    addCorner(frame, cornerRadius)

    newInstance("UIStroke", {
        Thickness = 1,
        Color = palette.Dark and Color3.new(1, 1, 1) or Color3.new(0, 0, 0),
        Transparency = palette.Dark and 0.88 or 0.9,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, frame)

    return frame
end

local function accentFill(frame, palette, rotation)
    frame.BackgroundColor3 = Color3.new(1, 1, 1)
    frame.BackgroundTransparency = 0
    frame.BorderSizePixel = 0

    newInstance("UIGradient", {
        Color = ColorSequence.new(palette.Accent, palette.Accent2),
        Rotation = rotation or 0,
    }, frame)
end

local function autoText(parent, props)
    local label = newInstance("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = AUTO_Y,
    }, parent)

    for k, v in pairs(props) do
        label[k] = v
    end
    return label
end

local function captureFade(root)
    local records = {}

    local function add(instance)
        if instance:IsA("GuiObject") then
            records[#records + 1] = { instance, "BackgroundTransparency", instance.BackgroundTransparency }

            if instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox") then
                records[#records + 1] = { instance, "TextTransparency", instance.TextTransparency }
            elseif instance:IsA("ImageLabel") or instance:IsA("ImageButton") then
                records[#records + 1] = { instance, "ImageTransparency", instance.ImageTransparency }
            end
        elseif instance:IsA("UIStroke") then
            records[#records + 1] = { instance, "Transparency", instance.Transparency }
        end
    end

    add(root)
    for _, descendant in ipairs(root:GetDescendants()) do
        add(descendant)
    end
    return records
end

local function fadeIn(records, duration)
    for _, record in ipairs(records) do
        record[1][record[2]] = 1
    end
    for _, record in ipairs(records) do
        tween(record[1], duration, { [record[2]] = record[3] })
    end
end

local function dismiss(root, fadeRecords, duration, onComplete)
    if not root.Parent or root:GetAttribute("Closing") then
        return
    end

    root:SetAttribute("Closing", true)
    duration = duration or 0.25

    for _, record in ipairs(fadeRecords) do
        if record[1].Parent then
            tween(record[1], duration, { [record[2]] = 1 })
        end
    end

    if onComplete then
        onComplete(duration)
    end

    task.delay(duration + 0.05, function()
        pcall(root.Destroy, root)
    end)
end

local function progressBar(parent, palette, duration, layoutOrder)
    local bar = newInstance("Frame", {
        Name = "Progress",
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 4),
        BackgroundColor3 = palette.Track,
        LayoutOrder = layoutOrder or 99,
    }, parent)

    addCorner(bar, 2)

    local fill = newInstance("Frame", {
        Name = "Fill",
        Size = UDim2.fromScale(1, 1),
    }, bar)

    accentFill(fill, palette)
    addCorner(fill, 2)

    if duration then
        tween(fill, duration, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)
    end

    return bar, fill
end

-- ============================================================================
-- SCREEN MODULE (fullscreen alert)
-- ============================================================================

local screenShowing = false

local Screen = {}

local function buildScreenGui(options, opaque)
    options = (type(options) == "table" and options) or {}

    local messageText = tostring(options.Text or options.Message or "Sideeye see you...")

    local screenGui = newInstance("ScreenGui", {
        Name = "SideeyeScreen",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 2147483647,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ScreenInsets = Enum.ScreenInsets.None,
    }, nil)

    local background = newInstance("Frame", {
        Name = "Background",
        BorderSizePixel = 0,
        Active = true,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = opaque and 0 or 1,
    }, screenGui)

    local messageLabel = textLabel({
        Name = "Message",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.85, 0.08),
        Font = Enum.Font.GothamMedium,
        Text = messageText,
        TextColor3 = Color3.fromRGB(245, 245, 245),
        TextTransparency = opaque and 0 or 1,
    }, background)

    newInstance("UITextSizeConstraint", { MaxTextSize = 32 }, messageLabel)

    local sound
    local soundId = options.SoundId

    if type(soundId) == "string" and soundId ~= "" then
        sound = newInstance("Sound", {
            Name = "Sting",
            SoundId = soundId,
            Volume = tonumber(options.Volume) or 1,
        }, screenGui)
    end

    return {
        gui = screenGui,
        bg = background,
        label = messageLabel,
        sound = sound,
    }
end

local function playScreen(screen, duration)
    local totalDuration = math.clamp(tonumber(duration) or 2, 0.8, 4)
    local startTime = os.clock()

    local blur = Instance.new("BlurEffect")
    blur.Size = 0
    blur.Parent = Workspace.CurrentCamera

    tween(blur, totalDuration * 0.12, { Size = 24 })

    if screen.sound then
        screen.sound:Play()
    end

    tween(screen.bg, totalDuration * 0.1, { BackgroundTransparency = 0 })

    local wait1 = totalDuration * 0.12 - (os.clock() - startTime)
    if wait1 > 0 then
        task.wait(wait1)
    end

    tween(screen.label, totalDuration * 0.2, { TextTransparency = 0 })

    local wait2 = totalDuration - (os.clock() - startTime)
    if wait2 > 0 then
        task.wait(wait2)
    end

    pcall(blur.Destroy, blur)
end

function Screen.build(options, opaque)
    return buildScreenGui(options, opaque)
end

function Screen.play(screen, duration)
    playScreen(screen, duration)
end

function Screen.show(options)
    if screenShowing and (type(options) ~= "table" or not options.Force) then
        return
    end
    screenShowing = true

    local playerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not playerGui then
        return
    end

    local screen = buildScreenGui(options, false)
    screen.gui.Parent = playerGui
    playScreen(screen, options.Duration)
end

-- ============================================================================
-- TOAST MODULE
-- ============================================================================

function Screen.toast(options)
    options = (type(options) == "table" and options) or {}

    local text = tostring(options.Text or "Player removed")
    local reason = tostring(options.Reason or "Exploit Detected")
    local prefix = tostring(options.Prefix or "DETECTED  ·  ")

    -- Announce via TextChatService
    pcall(function()
        local textChannels = game:GetService("TextChatService"):FindFirstChild("TextChannels")
        textChannels = textChannels and (textChannels:FindFirstChild("RBXGeneral") or textChannels:FindFirstChildOfClass("TextChannel"))

        if textChannels then
            textChannels:DisplaySystemMessage(
                ('<font color="#eb1c30"><b>[SIDEEYE]</b></font> <font color="#eeeae6">%s (%s)</font>'):format(text, reason)
            )
        end
    end)

    local playerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not playerGui then
        return
    end

    local toastGui = playerGui:FindFirstChild("SideeyeToast")
    if not toastGui then
        toastGui = newInstance("ScreenGui", {
            Name = "SideeyeToast",
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 2147483640,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        }, playerGui)
    end

    local card = newInstance("Frame", {
        Name = "ToastCard",
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 340, 0, 22),
        Size = UDim2.fromOffset(310, 68),
        BackgroundColor3 = Color3.fromRGB(14, 12, 14),
    }, toastGui)

    addCorner(card, 8)

    newInstance("UIStroke", {
        Thickness = 1.5,
        Transparency = 0.25,
        Color = ACCENT_RED,
    }, card)

    local accentBar = newInstance("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.new(0, 4, 1, -12),
        Position = UDim2.fromOffset(6, 6),
        BackgroundColor3 = ACCENT_RED,
    }, card)

    addCorner(accentBar, 4)

    local titleLabel = textLabel({
        Text = "SIDEEYE ANTICHEAT",
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromOffset(18, 8),
        Size = UDim2.new(1, -26, 0, 16),
        Font = Enum.Font.GothamBlack,
        TextColor3 = ACCENT_RED,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)

    newInstance("UITextSizeConstraint", { MaxTextSize = 13 }, titleLabel)

    local textLabelWidget = textLabel({
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromOffset(18, 25),
        Size = UDim2.new(1, -26, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = text,
        TextColor3 = TEXT_WHITE,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)

    newInstance("UITextSizeConstraint", { MaxTextSize = 15 }, textLabelWidget)

    local reasonLabel = textLabel({
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromOffset(18, 45),
        Size = UDim2.new(1, -26, 0, 16),
        Font = Enum.Font.GothamMedium,
        Text = prefix .. string.upper(reason),
        TextColor3 = Color3.fromRGB(185, 175, 175),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)

    newInstance("UITextSizeConstraint", { MaxTextSize = 11 }, reasonLabel)

    tween(card, 0.35, { Position = UDim2.new(1, -20, 0, 22) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    task.delay(4.5, function()
        if card.Parent then
            local t = tween(
                card,
                0.3,
                { Position = UDim2.new(1, 340, 0, 22) },
                Enum.EasingStyle.Quad,
                Enum.EasingDirection.In
            )
            t.Completed:Wait()
            pcall(card.Destroy, card)
        end
    end)
end

-- ============================================================================
-- NOTICE SYSTEM (overlays, polls)
-- ============================================================================

local function getNoticeGui()
    local playerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not playerGui then
        return nil
    end

    local existing = playerGui:FindFirstChild("SideeyeNotice")
    if existing then
        return existing
    end

    return newInstance("ScreenGui", {
        Name = "SideeyeNotice",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 2147483600,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }, playerGui)
end

local function topInset()
    local ok, result = pcall(GuiService.GetGuiInset, GuiService)
    return ok and result.Y or 36
end

local function overlayStack(parentGui)
    local existing = parentGui:FindFirstChild("OverlayStack")
    if existing then
        return existing
    end

    local inset = topInset()
    local frame = newInstance("Frame", {
        Name = "OverlayStack",
        BackgroundTransparency = 1,
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, inset + 14),
        Size = UDim2.new(0.92, 0, 1, -(inset + 28)),
    }, parentGui)

    newInstance("UISizeConstraint", { MaxSize = Vector2.new(540, 1e999) }, frame)

    newInstance("UIListLayout", {
        Padding = UDim.new(0, 10),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, frame)

    return frame
end

local function resolvePalette(config, defaultAccent)
    local palette = type(config.Palette) == "table" and config.Palette or {}
    return {
        Card = hexColor(palette.Card, Color3.fromRGB(17, 17, 21)),
        CardTop = hexColor(palette.CardTop, Color3.fromRGB(25, 25, 31)),
        Text = hexColor(palette.Text, Color3.fromRGB(243, 243, 245)),
        Muted = hexColor(palette.Muted, Color3.fromRGB(170, 170, 180)),
        Border = hexColor(palette.Border, Color3.fromRGB(52, 52, 61)),
        Track = hexColor(palette.Track, Color3.fromRGB(34, 34, 41)),
        Accent = hexColor(palette.Accent, defaultAccent),
        Accent2 = hexColor(palette.Accent2, defaultAccent),
        OnAccent = hexColor(palette.OnAccent, Color3.new(1, 1, 1)),
        Dark = palette.Dark ~= false,
    }
end

-- Blur refcount management
local sharedBlur = nil
local blurRefCount = 0

local function holdBlur(size)
    blurRefCount += 1

    if not (sharedBlur and sharedBlur.Parent) then
        sharedBlur = newInstance("BlurEffect", {
            Name = "SideeyeNoticeBlur",
            Size = 0,
        }, Lighting)
    end

    tween(sharedBlur, 0.4, { Size = math.max(sharedBlur.Size, size) })
end

local function releaseBlur()
    blurRefCount = math.max(0, blurRefCount - 1)

    local blur = sharedBlur
    if blurRefCount ~= 0 or not blur then
        return
    end

    tween(blur, 0.35, { Size = 0 })

    task.delay(0.4, function()
        if blurRefCount ~= 0 or not blur.Parent then
            return
        end
        pcall(blur.Destroy, blur)
        if sharedBlur == blur then
            sharedBlur = nil
        end
    end)
end

-- Per-mode close functions (for "replace on same mode")
local modeClosers = {}

local function showOverlayNotice(config, palette, label, message, lang, mode)
    local parentGui = getNoticeGui()
    if not parentGui then
        return
    end

    local resolvedMode = mode
    if not (mode == "Banner" or mode == "Full" or mode == "Countdown" or mode == "Event") then
        resolvedMode = "Card"
    end

    if modeClosers[resolvedMode] then
        modeClosers[resolvedMode](true)
    end

    local theme = palette.Dark and THEME_DARK or THEME_LIGHT
    local isFull = resolvedMode == "Full"
    local isCountdown = resolvedMode == "Countdown"
    local countdownSeconds

    if isCountdown then
        local seconds = tonumber(config.Seconds) or 10
        countdownSeconds = math.clamp(math.floor(seconds), 1, 3600)
    end

    -- Root container
    local fullScreenButton
    local container
    if isFull then
        fullScreenButton = newInstance("TextButton", {
            Name = "OverlayFull",
            Text = "",
            AutoButtonColor = false,
            Active = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 20,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(0, 0, 0),
        }, parentGui)

        tween(fullScreenButton, 0.35, {
            BackgroundTransparency = palette.Dark and 0.5 or 0.65,
        })
        container = fullScreenButton
    else
        container = overlayStack(parentGui)
    end

    local groupProps = {
        BackgroundTransparency = 1,
        GroupTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 21,
        Name = "Overlay" .. resolvedMode,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = AUTO_Y,
    }

    if resolvedMode == "Banner" then
        groupProps.LayoutOrder = -3
    elseif resolvedMode == "Countdown" then
        groupProps.LayoutOrder = -2
    elseif resolvedMode == "Event" then
        groupProps.LayoutOrder = -1
    else
        groupProps.LayoutOrder = math.floor(os.clock() * 10) % 1e8
    end

    local group = newInstance("CanvasGroup", groupProps, container)

    if isFull then
        group.AnchorPoint = Vector2.new(0.5, 0.5)
        group.Position = UDim2.fromScale(0.5, 0.45)
        group.Size = UDim2.new(0.9, 0, 0, 0)
        newInstance("UISizeConstraint", { MaxSize = Vector2.new(560, 1e999) }, group)
    end

    local uiScale = newInstance("UIScale", { Scale = 0.96 }, group)

    local panel = newInstance("Frame", {
        Name = "Panel",
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = AUTO_Y,
        BackgroundColor3 = theme.Bg,
        BackgroundTransparency = theme.Alpha,
    }, group)

    addCorner(panel, isFull and 18 or 14)

    newInstance("UIStroke", {
        Thickness = 1,
        Color = theme.Line,
        Transparency = theme.LineAlpha,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, panel)

    if isFull then
        addPadding(panel, 22, 24, 24, 24)
        addList(panel, 10)
    else
        addPadding(panel, 14, 16, 16, 16)
        addList(panel, 6, isCountdown and Enum.HorizontalAlignment.Center or nil)
    end

    -- Header row: mark, glyph, headline, close button
    local header = newInstance("Frame", {
        Name = "Top",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 20),
    }, panel)

    local mark = newInstance("Frame", { Name = "Mark", Size = UDim2.fromOffset(20, 20) }, header)
    accentFill(mark, palette, 45)
    addCorner(mark, 6)

    autoText(mark, {
        Name = "Glyph",
        Text = "S",
        TextSize = 12,
        TextWrapped = false,
        FontFace = builderFont(Enum.FontWeight.Bold),
        TextColor3 = palette.OnAccent,
        TextXAlignment = Enum.TextXAlignment.Center,
        AutomaticSize = Enum.AutomaticSize.None,
        Size = UDim2.fromScale(1, 1),
    })

    autoText(header, {
        Name = "Head",
        TextSize = 12,
        TextWrapped = false,
        Text = label,
        FontFace = builderFont(Enum.FontWeight.Bold),
        TextColor3 = theme.Muted,
        TextTruncate = Enum.TextTruncate.AtEnd,
        AutomaticSize = Enum.AutomaticSize.None,
        Size = UDim2.new(1, -64, 1, 0),
        Position = UDim2.fromOffset(30, 0),
    })

    local closeButton = newInstance("TextButton", {
        Name = "Close",
        Text = "×",
        TextSize = 20,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        FontFace = builderFont(Enum.FontWeight.Medium),
        TextColor3 = theme.Muted,
        Size = UDim2.fromOffset(24, 24),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 4, 0.5, 0),
    }, header)

    -- Title
    local titleText
    if type(config.Title) == "string" and config.Title ~= "" then
        titleText = string.sub(config.Title, 1, 80)
    elseif resolvedMode == "Event" then
        titleText = lang.event
    end

    if titleText then
        autoText(panel, {
            Name = "Title",
            LayoutOrder = 2,
            Text = titleText,
            FontFace = builderFont(Enum.FontWeight.Bold),
            TextSize = isFull and 26 or 19,
            TextColor3 = theme.Text,
            TextXAlignment = isCountdown and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
        })
    end

    -- Countdown digits
    local digitsLabel
    if countdownSeconds then
        digitsLabel = autoText(panel, {
            Name = "Digits",
            TextSize = 40,
            TextWrapped = false,
            LayoutOrder = 3,
            Text = fmtClock(countdownSeconds),
            FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold),
            TextColor3 = theme.Text,
            TextXAlignment = Enum.TextXAlignment.Center,
            AutomaticSize = Enum.AutomaticSize.None,
            Size = UDim2.new(1, 0, 0, 46),
        })
    end

    -- Message
    local messageLabel = autoText(panel, {
        Name = "Message",
        TextTransparency = 0.06,
        LineHeight = 1.12,
        LayoutOrder = 4,
        Text = message,
        FontFace = builderFont(Enum.FontWeight.Medium),
        TextSize = isFull and 18 or 16,
        TextColor3 = theme.Text,
        TextXAlignment = isCountdown and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
    })

    -- Progress bar
    local progressTrack = newInstance("Frame", {
        Name = "Progress",
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0,
        LayoutOrder = 5,
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = theme.Line,
    }, panel)

    addCorner(progressTrack, 1)

    local progressFill = newInstance("Frame", {
        Name = "Fill",
        Size = UDim2.fromScale(1, 1),
    }, progressTrack)

    accentFill(progressFill, palette)
    addCorner(progressFill, 1)

    -- Duration (used for progress bar + auto-close)
    local duration
    if countdownSeconds then
        duration = countdownSeconds
    else
        local range = NOTICE_DURATION[resolvedMode]
        local explicitDuration = config.Duration
        local computed = tonumber(explicitDuration) or range[1] + #message / range[3]
        duration = math.clamp(computed, range[1], range[2])
    end

    tween(progressFill, duration, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)

    -- Blur
    local blurAmount
    if resolvedMode ~= "Card" or config.Kind == "Announcement" then
        blurAmount = NOTICE_BLUR[resolvedMode]
    end
    if blurAmount then
        holdBlur(blurAmount)
    end

    -- Close logic
    local closing = false

    local function close(instant)
        if closing then
            return
        end
        closing = true

        if modeClosers[resolvedMode] == close then
            modeClosers[resolvedMode] = nil
        end

        local fadeDuration = instant and 0.12 or 0.28

        tween(group, fadeDuration, { GroupTransparency = 1 })
        tween(uiScale, fadeDuration, { Scale = 0.98 })

        if fullScreenButton then
            tween(fullScreenButton, fadeDuration, { BackgroundTransparency = 1 })
        end

        if blurAmount then
            releaseBlur()
        end

        local toDestroy = fullScreenButton or group
        task.delay(fadeDuration + 0.05, function()
            pcall(toDestroy.Destroy, toDestroy)
        end)
    end

    if resolvedMode ~= "Card" then
        modeClosers[resolvedMode] = close
    end

    closeButton.Activated:Connect(function()
        close()
    end)

    closeButton.MouseEnter:Connect(function()
        closeButton.TextColor3 = theme.Text
    end)

    closeButton.MouseLeave:Connect(function()
        closeButton.TextColor3 = theme.Muted
    end)

    -- Entrance animation
    tween(group, 0.32, { GroupTransparency = 0 })
    tween(uiScale, 0.42, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

    -- Auto-close for non-countdown
    if not countdownSeconds then
        task.delay(duration, close)
        return
    end

    -- Countdown loop
    local deadline = os.clock() + countdownSeconds

    task.spawn(function()
        local lastDisplayed = countdownSeconds

        while not closing and group.Parent do
            local remaining = math.max(0, math.ceil(deadline - os.clock()))

            if remaining ~= lastDisplayed then
                lastDisplayed = remaining
                digitsLabel.Text = fmtClock(remaining)
                if remaining <= 5 then
                    digitsLabel.TextColor3 = palette.Accent
                end
            end

            if remaining <= 0 then
                break
            end

            task.wait(0.1)
        end

        if closing then
            return
        end

        messageLabel.Text = lang.timeUp
        task.wait(3)
        close()
    end)
end

-- Poll vote callback (set by network layer)
local onVoteCallback

-- Active polls by id
local activePolls = {}

local function pollRender(poll, counts)
    local totalVotes = 0
    for i = 1, #poll.options do
        totalVotes += tonumber(counts and counts[i]) or 0
    end

    for index, row in ipairs(poll.rows) do
        local count = tonumber(counts and counts[index]) or 0
        local fraction = totalVotes > 0 and (count / totalVotes) or 0

        tween(row.fill, 0.35, { Size = UDim2.fromScale(fraction, 1) })
        row.pct.Text = ("%d%%"):format(math.floor(fraction * 100 + 0.5))
    end

    poll.total.Text = poll.ui.votes:format(totalVotes)
    poll.counts = counts
end

local function showPollNotice(config, palette, label, question, lang)
    local parentGui = getNoticeGui()
    local options = type(config.Options) == "table" and config.Options or {}

    if not parentGui or #options < 2 then
        return
    end

    local pollId = tonumber(config.Id) or 0

    -- Close existing polls
    for id, poll in pairs(activePolls) do
        if poll.root.Parent then
            pcall(poll.root.Destroy, poll.root)
        end
        activePolls[id] = nil
    end

    local seconds = math.clamp(math.floor(tonumber(config.Seconds) or 30), 5, 600)

    local root = createSurface(parentGui, palette, {
        Name = "Poll",
        ZIndex = 6,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 20, 0.5, 0),
        Size = UDim2.fromOffset(370, 0),
        AutomaticSize = AUTO_Y,
    }, 16)

    addPadding(root, 18, 18, 18, 18)
    addList(root, 10)

    local headLabel = autoText(root, {
        Name = "Head",
        TextSize = 12,
        TextWrapped = false,
        LayoutOrder = 1,
        Text = label,
        FontFace = builderFont(Enum.FontWeight.Bold),
        TextColor3 = palette.Accent,
    })

    autoText(root, {
        Name = "Question",
        TextSize = 18,
        LayoutOrder = 2,
        Text = question,
        FontFace = builderFont(Enum.FontWeight.Bold),
        TextColor3 = palette.Text,
    })

    local optionsFrame = newInstance("Frame", {
        Name = "Options",
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = AUTO_Y,
    }, root)
    addList(optionsFrame, 6)

    local pollState = {
        closed = false,
        id = pollId,
        root = root,
        options = options,
        rows = {},
        ui = lang,
        head = headLabel,
        P = palette,
    }

    for i, optionText in ipairs(options) do
        local button = newInstance("TextButton", {
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            ClipsDescendants = true,
            Name = "Option" .. i,
            Size = UDim2.new(1, 0, 0, 42),
            BackgroundColor3 = palette.Track,
            LayoutOrder = i,
        }, optionsFrame)

        addCorner(button, 10)

        local stroke = newInstance("UIStroke", {
            Thickness = 1,
            Color = palette.Border,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, button)

        local fill = newInstance("Frame", {
            Name = "Fill",
            BackgroundTransparency = 0.72,
            Size = UDim2.fromScale(0, 1),
        }, button)

        accentFill(fill, palette)
        fill.BackgroundTransparency = 0.72
        addCorner(fill, 10)

        autoText(button, {
            Name = "Label",
            TextSize = 15,
            TextWrapped = false,
            Text = string.sub(tostring(optionText), 1, 60),
            FontFace = builderFont(Enum.FontWeight.SemiBold),
            TextColor3 = palette.Text,
            TextTruncate = Enum.TextTruncate.AtEnd,
            AutomaticSize = Enum.AutomaticSize.None,
            Size = UDim2.new(1, -78, 1, 0),
            Position = UDim2.fromOffset(14, 0),
        })

        local pct = autoText(button, {
            Name = "Pct",
            Text = "0%",
            TextSize = 14,
            TextWrapped = false,
            FontFace = builderFont(Enum.FontWeight.Bold),
            TextColor3 = palette.Muted,
            TextXAlignment = Enum.TextXAlignment.Right,
            AutomaticSize = Enum.AutomaticSize.None,
            Size = UDim2.new(0, 56, 1, 0),
            Position = UDim2.new(1, -68, 0, 0),
        })

        pollState.rows[i] = {
            button = button,
            fill = fill,
            stroke = stroke,
            pct = pct,
        }

        button.Activated:Connect(function()
            if pollState.closed then
                return
            end

            pollState.voted = i
            for index, row in ipairs(pollState.rows) do
                row.stroke.Color = (index == i) and (palette.Accent or palette.Border) or palette.Border
                row.stroke.Thickness = (index == i) and 2 or 1
            end

            if onVoteCallback then
                onVoteCallback(pollId, i)
            end
        end)
    end

    -- Footer
    local footer = newInstance("Frame", {
        Name = "Foot",
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        Size = UDim2.new(1, 0, 0, 16),
    }, root)

    pollState.total = autoText(footer, {
        Name = "Total",
        TextSize = 13,
        TextWrapped = false,
        Text = lang.votes:format(0),
        FontFace = builderFont(Enum.FontWeight.Medium),
        TextColor3 = palette.Muted,
        AutomaticSize = Enum.AutomaticSize.None,
        Size = UDim2.new(0.5, 0, 1, 0),
    })

    pollState.left = autoText(footer, {
        Name = "Left",
        TextSize = 13,
        TextWrapped = false,
        Text = lang.left:format(seconds),
        FontFace = builderFont(Enum.FontWeight.Medium),
        TextColor3 = palette.Muted,
        TextXAlignment = Enum.TextXAlignment.Right,
        AutomaticSize = Enum.AutomaticSize.None,
        Size = UDim2.new(0.5, 0, 1, 0),
        Position = UDim2.fromScale(0.5, 0),
    })

    pollState.bar = progressBar(root, palette, seconds, 5)
    pollState.fade = captureFade(root)
    fadeIn(pollState.fade, 0.3)

    tween(root, 0.5, { Position = UDim2.new(1, -24, 0.5, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

    activePolls[pollId] = pollState
    pollRender(pollState, config.Counts)

    local deadline = os.clock() + seconds

    task.spawn(function()
        while root.Parent and not pollState.closed do
            pollState.left.Text = lang.left:format(math.max(0, math.ceil(deadline - os.clock())))
            task.wait(0.25)
        end
    end)

    task.delay(seconds + 15, function()
        if activePolls[pollId] == pollState then
            activePolls[pollId] = nil
            dismiss(root, pollState.fade, 0.3)
        end
    end)
end

local function pollUpdate(data)
    local poll = activePolls[tonumber(data.Id) or -1]
    if not (poll and poll.root.Parent) then
        return
    end

    pollRender(poll, type(data.Counts) == "table" and data.Counts or nil)

    if data.Mode == "PollEnd" then
        poll.closed = true
        poll.head.Text = poll.ui.ended
        poll.left.Text = ""
        poll.bar.Visible = false

        local maxVotes = -1
        local winner
        for i = 1, #poll.options do
            local count = tonumber(data.Counts and data.Counts[i]) or 0
            if maxVotes < count then
                maxVotes = count
                winner = i
            end
        end

        if winner and maxVotes > 0 then
            local row = poll.rows[winner]
            row.fill.BackgroundTransparency = 0.45
            row.stroke.Color = poll.P.Accent
            row.stroke.Thickness = 2
        end

        task.delay(7, function()
            if activePolls[poll.id] == poll then
                activePolls[poll.id] = nil
            end
            dismiss(poll.root, poll.fade, 0.3)
        end)
    end
end

function Screen.notice(config)
    config = (type(config) == "table" and config) or {}

    local lang = NOTICE_LANG[config.Lang == "TR" and "TR" or "EN"]
    local mode = config.Mode

    if mode == "PollUpdate" or mode == "PollEnd" then
        return pollUpdate(config)
    end

    local message = string.sub(tostring(config.Text or ""), 1, 400)
    if message == "" then
        return
    end

    local kind = NOTICE_KIND_COLORS[config.Kind] and config.Kind or "Message"
    local accent = hexColor(config.Accent, NOTICE_KIND_COLORS[kind])
    local palette = resolvePalette(config, accent)

    if kind == "Warning" then
        palette.Accent = NOTICE_KIND_COLORS.Warning
        palette.Accent2 = NOTICE_KIND_COLORS.Warning
        palette.OnAccent = Color3.fromRGB(26, 18, 4)
    end

    local baseLabel
    if type(config.Label) == "string" and config.Label ~= "" then
        baseLabel = string.sub(config.Label, 1, 40)
    else
        baseLabel = NOTICE_KIND_LABELS[kind]
    end

    local displayLabel = baseLabel
    if type(config.From) == "string" and config.From ~= "" then
        displayLabel = baseLabel .. "  ·  " .. string.upper(string.sub(config.From, 1, 40))
    end

    -- Post announcements to chat
    if kind == "Announcement" and mode ~= "Poll" then
        pcall(function()
            local textChannels = game:GetService("TextChatService"):FindFirstChild("TextChannels")
            textChannels = textChannels and (textChannels:FindFirstChild("RBXGeneral") or textChannels:FindFirstChildOfClass("TextChannel"))
            if not textChannels then
                return
            end

            textChannels:DisplaySystemMessage(
                ('<font color="#%s"><b>[%s]</b></font> %s'):format(
                    palette.Accent:ToHex(),
                    richEscape(displayLabel),
                    richEscape(message)
                )
            )
        end)
    end

    if mode == "Poll" then
        showPollNotice(config, palette, displayLabel, message, lang)
    else
        showOverlayNotice(config, palette, displayLabel, message, lang, mode)
    end
end

Module.Screen = table.freeze(Screen)
Module.build = Screen.build
Module.show = Screen.show

Module.CrashHandler = CrashHandler

function Module.triggerCrash(reason)
    CrashHandler.execute(reason or "Manual Crash Trigger")
end

-- ============================================================================
-- NETWORK / SESSION LAYER
-- ============================================================================

local remoteEvent           -- active RemoteEvent
local session               -- established crypto session
local serverConfig          -- config from server
local dhPrivateKey          -- our DH private key (nil after handshake)
local dhPublicKey, ourNonce -- our DH public key + nonce
local challenge = 0
local outboundSeq = 0
local inboundSeq = 0
local pendingReports = {}
local reportedKeys = {}
local freecamAllowed = false

local onScreenHandler = Screen.show
local onTrapHandler = function()
    CrashHandler.execute("Server Trap")
end

local currentFps = 60

local function fire(code, value, extra)
    if not (remoteEvent and session) then
        return
    end

    local safeCode = type(code) == "number" and code == code
        and math.clamp(math.floor(code), 0, 65535) or 0

    local safeValue = 0
    if type(value) == "number" and value == value and math.abs(value) ~= 1e999 then
        safeValue = math.floor(value)
    end

    outboundSeq += 1

    local payload = string.pack("<I2I4", safeCode, safeValue % 4294967296) .. (extra or "")
    local ok, sealed = pcall(u5.seal, session, 0, outboundSeq, payload)

    if ok and sealed then
        pcall(remoteEvent.FireServer, remoteEvent, sealed)
    end
end

onVoteCallback = function(pollId, optionIndex)
    if remoteEvent and session then
        fire(u5.CODES.VOTE, math.floor(pollId) % 1e6 * 16 + math.clamp(math.floor(optionIndex), 0, 15))
    end
end

-- FPS estimator
do
    local fpsCounter = 0
    local fpsElapsed = os.clock()

    if RunService:IsClient() then
        RunService.RenderStepped:Connect(function()
            fpsCounter += 1
            local now = os.clock()
            if now - fpsElapsed >= 1 then
                currentFps = math.floor(fpsCounter / (now - fpsElapsed) + 0.5)
                fpsCounter = 0
                fpsElapsed = now
            end
        end)
    end
end

-- Shared remote event handler
local function handleRemoteEvent(remote, msg1, msg2, msg3)
    if session then
        local ok, seq, payload, timestamp = pcall(u5.open, session, 1, msg1)
        if ok and payload and seq > inboundSeq and #payload >= 1
            and u5.isFresh(timestamp, u5.HS.INBOUND_SKEW) then
            inboundSeq = seq

            local msgType = string.byte(payload, 1)

            if msgType == u5.MSG.CHALLENGE and #payload >= 5 then
                challenge = string.unpack("<I4", payload, 2)

            elseif msgType == u5.MSG.SCREEN and onScreenHandler then
                local data = u5.decode(string.sub(payload, 2))
                if type(data) == "table" then
                    task.spawn(onScreenHandler, data)
                end

            elseif msgType == u5.MSG.TOAST then
                local data = u5.decode(string.sub(payload, 2))
                if type(data) == "table" then
                    task.spawn(Screen.toast, data)
                end

            elseif msgType == u5.MSG.TRAP and onTrapHandler then
                task.spawn(onTrapHandler)

            elseif msgType == u5.MSG.FREECAM and #payload >= 2 then
                freecamAllowed = string.byte(payload, 2) == 1

            elseif msgType == u5.MSG.NOTICE then
                local data = u5.decode(string.sub(payload, 2))
                if type(data) == "table" then
                    task.spawn(Screen.notice, data)
                end
            end
        end
    elseif u5.isValidDhPub(msg1) and type(msg2) == "string" and u5.isNonce(msg3) then
        local shared = u5.dhShared(dhPrivateKey, msg1)
        if not shared then
            return
        end

        local ok, newSession = pcall(u5.session, shared, dhPublicKey, msg1, ourNonce, msg3)
        if not (ok and type(newSession) == "table") then
            return
        end

        local openOk, openSeq, opened, openTimestamp = pcall(u5.open, newSession, 1, msg2)
        if not (openOk and opened and u5.isFresh(openTimestamp, u5.HS.INBOUND_SKEW)) then
            return
        end

        local config = u5.decode(opened)
        if type(config) ~= "table" then
            return
        end

        session = newSession
        inboundSeq = openSeq
        serverConfig = config
        freecamAllowed = config.FreecamAllowed == true
        dhPrivateKey = nil

        local readyTime = u5.now()
        pcall(remote.FireServer, remote, u5.READY, 0, readyTime, 0,
            u5.proof(newSession, ourNonce, msg3))

        Trap.configure(config)

        -- Flush queued reports
        for _, entry in ipairs(pendingReports) do
            fire(entry[1], entry[2], entry[3])
        end
        table.clear(pendingReports)
    end
end

function Module.init()
    local folder = ReplicatedStorage:WaitForChild(u5.FOLDER, 120)
    remoteEvent = folder and folder:WaitForChild(u5.REMOTE, 120)
    if not remoteEvent then
        return false
    end

    local connection

    local function bindRemote(remote)
        if connection then
            connection:Disconnect()
        end
        remoteEvent = remote
        connection = remote.OnClientEvent:Connect(function(a, b, c)
            handleRemoteEvent(remote, a, b, c)
        end)
    end

    bindRemote(remoteEvent)

    task.spawn(function()
        local attempts = 0

        while not session do
            -- Re-acquire remote if lost
            if not (remoteEvent and remoteEvent.Parent) then
                local folderNow = ReplicatedStorage:FindFirstChild(u5.FOLDER) or ReplicatedStorage:WaitForChild(u5.FOLDER, 10)
                local newRemote = folderNow and (folderNow:FindFirstChild(u5.REMOTE) or folderNow:WaitForChild(u5.REMOTE, 10))
                if newRemote and newRemote:IsA("RemoteEvent") then
                    bindRemote(newRemote)
                end
            end

            -- Handshake
            if remoteEvent and remoteEvent.Parent and u5.isValidDhPub(dhPublicKey) then
                pcall(remoteEvent.FireServer, remoteEvent, u5.HANDSHAKE, ourNonce, u5.now(), 0, dhPublicKey)
            end

            attempts += 1
            task.wait(attempts < 5 and 0.8 or 1.5)
        end
    end)

    return true
end

function Module.freecamAllowed()
    return freecamAllowed
end

function Module.onScreen(handler)
    onScreenHandler = handler
end

function Module.onTrap(handler)
    onTrapHandler = handler
end

function Module.config(timeout)
    local deadline = os.clock() + (timeout or 60)
    while not serverConfig and os.clock() < deadline do
        task.wait(0.25)
    end
    return serverConfig
end

function Module.report(code, value, extra, dedupKey)
    if type(code) ~= "number" or code ~= code then
        return
    end

    local safeValue = 0
    if type(value) == "number" and value == value and math.abs(value) ~= 1e999 then
        safeValue = math.floor(value)
    end

    local safeExtra = nil
    if type(extra) == "string" and extra ~= "" then
        safeExtra = #extra > u5.EXTRA_MAX and string.sub(extra, 1, u5.EXTRA_MAX) or extra
    end

    if code == u5.CODES.HB then
        if remoteEvent and session then
            fire(code, safeValue)
        end
        return
    end

    local key
    if dedupKey then
        key = dedupKey
    elseif safeExtra then
        key = code .. ":" .. safeValue .. ":" .. safeExtra
    else
        key = code * 65536 + safeValue
    end

    if reportedKeys[key] then
        return
    end
    reportedKeys[key] = true

    if not remoteEvent then
        return
    end

    if session then
        fire(code, safeValue, safeExtra)
    elseif #pendingReports < 64 then
        table.insert(pendingReports, { code, safeValue, safeExtra })
    end
end

function Module.heartbeat(tick)
    if not (remoteEvent and session) then
        return
    end

    local safeTick = 0
    if type(tick) == "number" and tick == tick and math.abs(tick) ~= 1e999 then
        safeTick = math.floor(tick)
    end

    local mix = u5.mix(challenge, u5.SALT.HB, session.chal) % 65536
    local combined = mix * 65536 + safeTick % 65536
    local fpsBytes = string.pack("<I2", math.clamp(currentFps, 0, 999))

    fire(u5.CODES.HB, combined, fpsBytes)
end

function Module.probe(payload)
    if remoteEvent and remoteEvent.Parent then
        return (pcall(remoteEvent.FireServer, remoteEvent, u5.PROBE, 0, 0, 0, payload))
    end
    return false
end

-- Initialize crypto keys
do
    local pub, priv = u5.dhKeypair()
    dhPrivateKey = pub  -- note: original names these backwards; preserved
    dhPublicKey = priv
    ourNonce = u5.nonce(rng)
end

return table.freeze(Module)