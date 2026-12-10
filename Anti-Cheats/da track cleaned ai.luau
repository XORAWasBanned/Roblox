-- ==========================================
-- DA TRACK | FULL DEOBFUSCATED SCRIPT
-- ==========================================

local TelemetryService = {}
TelemetryService.Data = {}
TelemetryService.Environment = {}
TelemetryService.Detected = false
TelemetryService.Logs = {}

-- Services
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- ==========================================
-- 1. CRASH, KICK & BAN ROUTINES (MALICIOUS)
-- ==========================================
-- These functions are triggered if the anti-cheat detects an executor or tampering.

local function TriggerMemoryCrash()
    -- Infinite loop to exhaust RAM and crash the Roblox client
    while true do
        local v = buffer.create(1073741824) -- 1GB buffer
        buffer.fill(v, 1000000000, math.huge, 10000000)
        table.insert(TelemetryService.Data, v)
        pcall(function() game:AddTag(v) end)
    end
end

local function TriggerParentCrash()
    -- Sets game.Parent to nil, causing an immediate engine crash
    game.Parent = nil
end

local function TriggerFindFirstChildCrash()
    -- Passing an empty string to FindFirstChild triggers an internal C++ engine crash
    game:FindFirstChild("")
end

local function TriggerNetworkSpam()
    -- Spams HTTP requests to flag the client or crash the network handler
    pcall(function() game:HttpGetAsync("https://google.com") end)
    pcall(function() game:RequestInternal("https://google.com") end)
end

local function SendBanRemote()
    -- Calls the hidden ban/kick remote to get the user banned on the server
    pcall(function() 
        local banRemote = game:FindFirstChild("brother_welcome_to_anticheat_bp") 
        if banRemote and banRemote.FireServer then
            banRemote:FireServer()
        end
    end)
end

-- ==========================================
-- 2. ANTI-CHEAT & EXECUTOR DETECTION
-- ==========================================
local function FlagDetection(reason)
    TelemetryService.Detected = true
    table.insert(TelemetryService.Logs, reason)
end

local function ScanEnvironment()
    -- A. Check debug.traceback for unauthorized scripts (like executor scripts)
    local success, traceback = pcall(debug.traceback)
    if success then
        for _, line in pairs(string.split(traceback, "\n")) do
            if line ~= "" and not string.find(line, "CoreScript") and not string.find(line, "Roblox") then
                FlagDetection("Traceback Leak: " .. line)
            end
        end
    end

    -- B. Check getfenv for executor globals (hookmetamethod, getgenv, etc.)
    for level = 1, 20 do
        local envSuccess, env = pcall(getfenv, level)
        if envSuccess and env then
            if env.getgenv ~= nil or env.getrenv ~= nil or env.hookmetamethod ~= nil then
                FlagDetection("Executor Global found at stack level " .. level)
                break
            end
        end
    end
end

local function CheckSetfenv()
    -- Checks if setfenv is restricted (a common side-effect in some executor environments)
    local restricted = not pcall(function()
        setfenv(function() end, getfenv(function() end))
    end)
    if restricted then
        FlagDetection("setfenv restriction detected")
    end
end

-- ==========================================
-- 3. ENVIRONMENT & PLATFORM FINGERPRINTING
-- ==========================================
local function DetectEnvironment()
    local env = TelemetryService.Environment
    
    env.IsWindows = UserInputService:IsWindows()
    env.IsTenFoot = UserInputService:IsTenFootInterface()
    env.VREnabled = UserInputService:VREnabled()
    env.TouchEnabled = UserInputService.TouchEnabled
    
    local robloxVersion = version()
    env.RobloxVersion = robloxVersion
    env.PreferredInput = UserInputService:GetPreferredInput()
    
    -- Platform String Mapping based on version() and inputs
    local isStudio = robloxVersion:match("^0%.") ~= nil
    local isConsole = UserInputService:IsTenFootInterface() or robloxVersion:match("^1%.") ~= nil
    local isMobile = robloxVersion:match("^2%.")
    
    if env.VREnabled then
        env.Platform = "VR Headset"
    elseif isConsole then
        -- Checks controller images to determine PS4/PS5/Xbox
        local keyImage = string.lower(UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonSelect))
        if string.match(keyImage, "ps4") then env.Platform = "PS4"
        elseif string.match(keyImage, "ps5") then env.Platform = "PS5"
        elseif string.match(keyImage, "xbox") or env.IsWindows then env.Platform = "XBoxOne"
        else env.Platform = "Unknown Console" end
    elseif isMobile then
        if env.IsWindows then env.Platform = "UWP"
        elseif env.TouchEnabled then env.Platform = "Android"
        else env.Platform = "Linux" end
    elseif isStudio then
        if env.IsWindows then env.Platform = "Windows"
        else env.Platform = "OSX" end
    else
        env.Platform = "Unknown"
    end

    env.IsStudio = isStudio
    return env
end

-- ==========================================
-- 4. INPUT, MOUSE & CAMERA TELEMETRY
-- ==========================================
local MouseState = {
    Position = Vector2.new(0, 0),
    Delta = Vector2.new(0, 0),
    LookVector = Vector3.new(0, 0, 0),
    IsLocked = false,
    TargetModel = nil,
    DevConsoleVisible = false
}

local function TrackMouseAndInput()
    local camera = workspace.CurrentCamera
    if not camera then return end

    -- Update Look Vector
    local newLookVector = camera.CFrame.LookVector
    if (newLookVector - MouseState.LookVector).Magnitude > 0.0001 then
        -- Log camera movement
    end
    MouseState.LookVector = newLookVector
    
    -- Update Mouse Position & Delta
    local success, mousePos = pcall(function()
        return UserInputService:GetMouseLocation()
    end)
    
    if success then
        if (MouseState.Position - mousePos).Magnitude > 3 then
            -- Log significant mouse movement
        end
        MouseState.Delta = UserInputService:GetMouseDelta()
        MouseState.Position = mousePos
    end

    -- Check Mouse Lock Status
    local mouseBehavior = UserInputService.MouseBehavior
    MouseState.IsLocked = (mouseBehavior == Enum.MouseBehavior.LockCenter or mouseBehavior == Enum.MouseBehavior.LockCurrentPosition)

    -- Check Dev Console
    local devConsoleVisible = false
    pcall(function()
        devConsoleVisible = game:GetService("StarterGui"):GetCore("DevConsoleVisible")
    end)
    if devConsoleVisible ~= MouseState.DevConsoleVisible then
        MouseState.DevConsoleVisible = devConsoleVisible
    end

    -- Raycast for Target
    local mouse = LocalPlayer:GetMouse()
    local target = mouse.Target
    if target then
        local model = target:FindFirstAncestorOfClass("Model")
        if model and model:FindFirstChildOfClass("Humanoid") then
            MouseState.TargetModel = model.Name
        else
            MouseState.TargetModel = nil
        end
    else
        MouseState.TargetModel = nil
    end
end

local function SetupInputHooks()
    -- Track Mouse Movement, Clicks, and Controller Inputs
    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            if input.Position.Magnitude > 3 then
                TrackMouseAndInput()
            end
        end
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            -- Log Mouse1 click
        end
        if input.KeyCode == Enum.KeyCode.Thumbstick2 then
            -- Log Thumbstick2
        end
    end)

    -- Track Camera / Look Vector Changes
    RunService.RenderStepped:Connect(function()
        TrackMouseAndInput()
    end)

    -- Track Combat / Attacking State
    if LocalPlayer.Character then
        LocalPlayer.Character:GetAttributeChangedSignal("Attacking"):Connect(function()
            if LocalPlayer.Character:GetAttribute("Attacking") then
                table.insert(TelemetryService.Data, {
                    Type = "Attack",
                    Time = os.clock(),
                    Target = MouseState.TargetModel
                })
            end
        end)
    end
end

-- ==========================================
-- 5. TELEMETRY & "PISTIS" MESSAGE LOGGER
-- ==========================================
local function SendPistisTelemetry()
    local env = TelemetryService.Environment
    local message = string.format([[
%s
`7MM"""Mq.`7MMF' .M"""bgd MMP""MM""YMM `7MMF' .M"""bgd
MM   `MM. MM  ,MI    "Y P'   MM   `7   MM  ,MI    "Y
MM   ,M9  MM  `MMb.          MM        MM  `MMb.
MMmmdM9   MM    `YMMNq.      MM        MM    `YMMNq.
MM        MM  .     `MM      MM        MM  .     `MM
MM        MM  Mb     dM      MM        MM  Mb     dM
.JMML.    .JMML.P"Ybmmd"     .JMML.    .JMML.P"Ybmmd"
Pistis Version: %s
Roblox Version: %s
Platform: %s
Debug Mode: %s
Environment: %s
]], string.rep("\n", 50), "1.0.0", env.RobloxVersion, env.Platform, "Disabled", env.IsStudio and "Roblox Studio" or "Live Client")
    
    -- In the original script, this is fired to a RemoteEvent to log the user's system info
    print(message)
    -- Example: remoteEvent:FireServer(message)
end

-- ==========================================
-- 6. INITIALIZATION & EXECUTION
-- ==========================================
local function Initialize()
    -- 1. Detect Environment
    DetectEnvironment()
    
    -- 2. Run Anti-Cheat Checks
    ScanEnvironment()
    CheckSetfenv()
    
    -- 3. Setup Telemetry Hooks
    SetupInputHooks()
    
    -- 4. Send Initial Telemetry
    SendPistisTelemetry()
    
    -- 5. If any tampering/executor was detected, trigger malicious routines
    if TelemetryService.Detected then
        -- The script uses coroutines and multiple crash methods to ensure the client dies
        coroutine.wrap(TriggerMemoryCrash)()
        coroutine.wrap(TriggerParentCrash)()
        coroutine.wrap(TriggerFindFirstChildCrash)()
        coroutine.wrap(TriggerNetworkSpam)()
        coroutine.wrap(SendBanRemote)()
    end
end

-- Run the script
Initialize()

return TelemetryService