local Players = game:GetService("Players")
local LogService = game:GetService("LogService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local Config = {
    REMOTE_NAME = "KryptonAC",
    QUEUE_MAX = 20,
    PACKET_INTERVAL = 1,
    CONFIG_REQUEST_TIMEOUT = 15,
    CONFIG_RETRY_INTERVAL = 3,

    SEVERITY = {
        Low = 1,
        Medium = 2,
        High = 3,
    },

    live = 0,
    exec = 0,
    tool = 0,

    TOOL_SCAN_INTERVAL = 0.5,
    VELOCITY_SCAN_INTERVAL = 0.1,
    VELOCITY_THRESHOLD = 10000,
    WALKSPEED_THRESHOLD = 100,
    JUMPPOWER_THRESHOLD = 150,
    JUMPHEIGHT_THRESHOLD = 60,
    HIPHEIGHT_THRESHOLD = 10,
    GRAVITY_MINIMUM = 100,

    PROBE_ENABLED = true,
    PROBE_TEXT = "",
    PROBE_INITIAL_DELAY = 60,
    PROBE_INTERVAL = 180,
    PROBE_RESULT_WAIT = 0.5,
    PROBE_MASK_ENABLED = true,
    PROBE_MASK_PREFIX_TEXT = " ",
    PROBE_MASK_TEXT = " ",
    PROBE_SUPPRESS_BUBBLE = true,

    LOG_KEYWORDS = {},
    GUI_KEYWORDS = {},
    TOOL_NAME_BLACKLIST = {},
    TOOL_TEXTURE_BLACKLIST = {},
    BIN_TYPE_BLACKLIST = {},
    BODYFORCE_BLACKLIST = {},
    EXECUTOR_SCAN_INTERVAL = 5,
    HOOK_CHECKS_ENABLED = true,
    REMOTE_SPY_ENABLED = true,
    MEMORY_CHECKS_ENABLED = true,
    SAVEINSTANCE_ENABLED = true,
    DEX_CHECKS_ENABLED = true,
    SERVICE_BLACKLIST = {},
    INSTANCE_BLACKLIST = {},
    AIM_CHECKS_ENABLED = true,
    CAMLOCK_ENABLED = true,
    WHITELISTED = {},
}

local Queue = {}
Queue.__index = Queue

function Queue.new(remote, maxSize, interval)
    local self = setmetatable({}, Queue)
    self.remote = remote
    self.maxSize = maxSize
    self.interval = interval
    self.items = {}
    self.stream = nil
    self.seq = 0
    self.sendFailures = 0
    return self
end

function Queue:push(label, message, severity)
    local item = {
        label = label,
        message = message,
        severity = severity or "High",
    }
    if not self.stream then
        if #self.items < self.maxSize + 4 then
            table.insert(self.items, item)
        end
        return
    end
    if #self.items >= self.maxSize then
        return
    end
    table.insert(self.items, item)
end

function Queue:pack()
    local out = {}
    local total = 0
    while #self.items > 0 and total < 512 do
        local item = self.items[1]
        local label = item.label:sub(1, 120)
        local message = item.message:sub(1, 340)
        local size = 4 + #label + 4 + #message
        if total + size > 512 then
            break
        end
        table.remove(self.items, 1)
        out[#out + 1] = string.pack(">Bs1s2",
            self.severity[item.severity] or 3,
            label,
            message)
        total = total + size
    end
    return out
end

function Queue:start()
    task.spawn(function()
        while true do
            task.wait(self.interval)
            if not self.stream then
                continue
            end
            self.stream(self)
            local ok = pcall(function()
                local packets = self:pack()
                if #packets == 0 then return end
                self.seq = self.seq + 1
                local header = string.pack(">I4I2BBBBB",
                    self.seq, 19282, #packets,
                    self.tool % 256, self.exec % 256, self.live % 256, 0)
                local payload = header .. table.concat(packets)
                self.remote:FireServer(payload)
            end)
            if not ok then
                self.sendFailures = self.sendFailures + 1
                warn(string.format(
                    "[KryptonAC] packet %d failed to send (%d total). The server will " ..
                    "read the rest of this session as tampering.",
                    self.seq, self.sendFailures))
            end
        end
    end)
end

local function makeSuffix()
    return "~" .. HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 10)
end

local function inspect(obj)
    if type(obj) ~= "table" then return nil end
    local cur = obj
    while type(cur) == "table" do
        cur = rawget(cur, "__index")
    end
    return cur
end

local remote = ReplicatedStorage:FindFirstChild(Config.REMOTE_NAME)
if not remote or not remote:IsA("RemoteEvent") then
    warn(string.format(
        "[KryptonAC] RemoteEvent '%s' is missing from ReplicatedStorage - the server script " ..
        "isn't running or isn't the matching version. Detectors were NOT started.",
        Config.REMOTE_NAME))
    return
end

local queue = Queue.new(remote, Config.QUEUE_MAX, Config.PACKET_INTERVAL)
queue:start()

local sandbox = {
    pcall = function(...) return pcall(...) end,
    xpcall = function(...) return xpcall(...) end,
    tostring = function(...) return tostring(...) end,
    tonumber = function(...) return tonumber(...) end,
    type = function(...) return type(...) end,
    typeof = function(...) return typeof(...) end,
    select = function(...) return select(...) end,
    next = function(...) return next(...) end,
    rawget = function(...) return rawget(...) end,
    rawset = function(...) return rawset(...) end,
    rawequal = function(...) return rawequal(...) end,
    rawlen = function(...) return rawlen(...) end,
    getmetatable = function(...) return getmetatable(...) end,
    setmetatable = function(...) return setmetatable(...) end,
    ["debug.info"] = function(...) return debug.info(...) end,
    ["debug.traceback"] = function(...) return debug.traceback(...) end,
    ["string.format"] = function(...) return string.format(...) end,
    ["table.insert"] = function(...) return table.insert(...) end,
    ["task.spawn"] = function(...) return task.spawn(...) end,
    ["task.wait"] = function(...) return task.wait(...) end,
    ["Instance.new"] = function(...) return Instance.new(...) end,
    ["game.GetService"] = function(...) return game:GetService(...) end,
    ["game.FindFirstChild"] = function(...) return game:FindFirstChild(...) end,
    ["workspace.Raycast"] = function(...) return workspace:Raycast(...) end,
    ["workspace.FindPartOnRay"] = function(...) return workspace:FindPartOnRay(...) end,
    ["workspace.FindPartOnRayWithIgnoreList"] = function(...) return workspace:FindPartOnRayWithIgnoreList(...) end,
    ["Camera.ViewportPointToRay"] = function(...) return workspace.CurrentCamera:ViewportPointToRay(...) end,
    ["Camera.ScreenPointToRay"] = function(...) return workspace.CurrentCamera:ScreenPointToRay(...) end,
}

local world = {
    ["game.GetService"] = function(...) return game:GetService(...) end,
    ["game.FindFirstChild"] = function(...) return game:FindFirstChild(...) end,
    ["workspace.Raycast"] = function(...) return workspace:Raycast(...) end,
    ["workspace.FindPartOnRay"] = function(...) return workspace:FindPartOnRay(...) end,
    ["workspace.FindPartOnRayWithIgnoreList"] = function(...) return workspace:FindPartOnRayWithIgnoreList(...) end,
    ["Camera.ViewportPointToRay"] = function(...) return workspace.CurrentCamera:ViewportPointToRay(...) end,
    ["Camera.ScreenPointToRay"] = function(...) return workspace.CurrentCamera:ScreenPointToRay(...) end,
}

local seenWorkspace = setmetatable({}, { __mode = "k" })
local seenPlayerGui = setmetatable({}, { __mode = "k" })
local seenChildren = setmetatable({}, { __mode = "k" })

local function isInjectedChunkError(message)
    if type(message) ~= "string" then return false end
    local match = message:match("^:%d+:")
    if not match then return false end
    local sub = message:sub(1, 9)
    return sub == "[string \"""
end

local function findKeyword(text, keywords)
    if typeof(text) ~= "string" then return nil end
    local lower = text:lower():gsub("%W", "")
    if not lower or lower == "" then return nil end
    for keyword, _ in pairs(keywords) do
        if keyword ~= "" then
            local k = keyword:lower():gsub("%W", "")
            if k ~= "" and lower:find(k, 1, true) then
                return keyword
            end
        end
    end
    return nil
end

local function scanImages()
    if not Config.DEX_CHECKS_ENABLED then return end
    local startTime = os.clock()
    local counter = Config.exec
    local moved = false
    if not Config.stream then return end
    for i = 1, 20 do
        counter = counter + 1
        if counter > 255 then
            counter = 1
        end
        local ok, res = pcall(function()
            return workspace:GetChildren()
        end)
        if not ok or type(res) ~= "table" then
            return
        end
        local text = ""
        for _, child in ipairs(res) do
            text = text .. tostring(child.Name)
        end
        local items = { "<img>", "<ImageLabel>", "<ImageButton>", "<Decal>" }
        local hits = 0
        for _, item in ipairs(items) do
            if text:lower():find(item:lower(), 1, true) then
                hits = hits + 1
            end
        end
        if hits > 0 then
            if not Config.probes[counter] then
                Config.probes[counter] = true
                if not moved then
                    queue:push("", "Dex detected", "Low")
                    moved = true
                end
            end
        end
        task.wait(0.15)
        if os.clock() - startTime > 3 then
            break
        end
    end
end

local function checkOutput()
    local keywords = Config.DEX_CHECKS_ENABLED and Config.GUI_KEYWORDS or {}
    if not Config.DEX_CHECKS_ENABLED then return end
    local ok, log = pcall(function()
        return LogService:GetLogHistory()
    end)
    if not ok or type(log) ~= "table" then
        return
    end
    if not Config.output then return end
    Config.output = Config.output + 1
    if Config.output > 40 then
        Config.output = 0
        for _, entry in ipairs(log) do
            if type(entry) == "table" then
                local text = entry.message
                local key = text .. ":"
                if not Config.seen[key] then
                    Config.seen[key] = true
                    scanImages()
                end
            end
        end
    end
end

local function checkToolName(tool)
    return findKeyword(tool.Name, Config.TOOL_NAME_BLACKLIST)
end

local function checkToolTexture(tool)
    local kw = Config.TOOL_TEXTURE_BLACKLIST[tool.TextureId]
    if not kw then return false end
    queue:push("Blacklisted Tool Detected", string.format("Blacklisted texture: %s", tool.Name), "Medium")
    return true
end

local function checkTool(tool)
    if not tool then return end
    local isTool = tool:IsA("Tool")
    local isHopper = tool:IsA("HopperBin") or tool.ClassName == "HopperBin"
    if not isTool and not isHopper then return end

    local kw = findKeyword(tool.Name, Config.TOOL_NAME_BLACKLIST)
    if kw then
        queue:push("Blacklisted Tool Detected",
            string.format("Blacklisted item: %s (keyword: %s)", tool.Name, kw), "High")
        return
    end
    if not isHopper then
        local tex = Config.TOOL_TEXTURE_BLACKLIST[tool.TextureId]
        if tex then
            queue:push("Blacklisted Tool Detected", string.format("Blacklisted texture: %s", tool.Name), "Medium")
            return
        end
    end
    if isHopper then
        local btype = tool.BinType
        if btype and Config.BIN_TYPE_BLACKLIST[btype] then
            queue:push("Blacklisted Tool Detected",
                string.format("Blacklisted HopperBin type: %s (%s)", tool.Name, tostring(btype)), "Medium")
        end
    end
end

local function inspectAllTools()
    if not Config.live then return end
    for _, child in ipairs(Players.LocalPlayer.Character and Players.LocalPlayer.Character:GetChildren() or {}) do
        if child:IsA("Tool") then
            local found = findKeyword(child.Name, Config.TOOL_NAME_BLACKLIST)
            if found then
                queue:push("Blacklisted Tool Detected", "Suspicious force applied: " .. child.Name, "High")
                return
            end
        end
    end
end

local lastFlingCheck = 0

local function scanMovement(obj)
    if not obj:IsDescendantOf(workspace) then return end
    local vel = obj.AssemblyLinearVelocity
    if vel.Magnitude < Config.VELOCITY_THRESHOLD then return end
    local hum = obj:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if hum.WalkSpeed > Config.WALKSPEED_THRESHOLD then
        queue:push("Suspicious Movement Detected", "Humanoid WalkSpeed: " .. hum.WalkSpeed, "High")
    end
    if hum.UseJumpPower then
        if hum.JumpPower > Config.JUMPPOWER_THRESHOLD then
            queue:push("Suspicious Movement Detected", "Humanoid JumpPower: " .. hum.JumpPower, "High")
        end
    else
        if hum.JumpHeight > Config.JUMPHEIGHT_THRESHOLD then
            queue:push("Suspicious Movement Detected", "Humanoid JumpHeight: " .. hum.JumpHeight, "High")
        end
    end
    if hum.HipHeight > Config.HIPHEIGHT_THRESHOLD then
        queue:push("Suspicious Movement Detected", "Humanoid HipHeight: " .. hum.HipHeight, "High")
    end
    if workspace.Gravity < Config.GRAVITY_MINIMUM then
        queue:push("Suspicious Movement Detected", "Workspace Gravity: " .. workspace.Gravity, "High")
    end
    if lastFlingCheck == 0 or tick() - lastFlingCheck > 1 then
        lastFlingCheck = tick()
        queue:push("Suspicious Movement Detected", "Possible fling attempt", "High")
    end
end

local function watchHumanoid(hum)
    if not hum:IsA("Humanoid") then return end
    if hum.Health > 0 then
        if hum.Parent == nil then return end
        if hum.Parent ~= LocalPlayer.Character then
            queue:push("Character Tampering Detected", "Humanoid removed while alive", "High")
        end
    end
end

local function watchCharacter(character)
    local hrp = character:WaitForChild("HumanoidRootPart")
    hrp.ChildAdded:Connect(function(child)
        watchHumanoid(child)
    end)
    hrp.ChildRemoved:Connect(function(child)
        if child:IsA("Humanoid") then
            watchHumanoid(child)
        end
    end)
    task.spawn(function()
        watchHumanoid(character:FindFirstChildOfClass("Humanoid"))
    end)
end

LocalPlayer.CharacterAdded:Connect(watchCharacter)
if LocalPlayer.Character then
    watchCharacter(LocalPlayer.Character)
end

local function checkPlayerGui(obj)
    if not obj then return end
    if not seenPlayerGui[obj] then
        seenPlayerGui[obj] = true
        return
    end
    local found = findKeyword(obj.Name, Config.GUI_KEYWORDS)
    if found then
        if obj.ClassName == "TextLabel" or obj.ClassName == "TextButton" or obj.ClassName == "TextBox" then
            local text = obj.Text or ""
            if findKeyword(text, Config.GUI_KEYWORDS) then
                queue:push("Suspicious GUI in PlayerGui", "GUI keyword: " .. found, "Medium")
            end
        end
    end
end

local function scanGuiChildren(gui)
    if not gui then return end
    for _, child in ipairs(gui:GetDescendants()) do
        checkPlayerGui(child)
    end
    gui.DescendantAdded:Connect(function(child)
        checkPlayerGui(child)
    end)
end

local guiCounter = 0
local playerGuiCounter = 0
local workspaceCounter = 0

local function createFakeGui()
    if not Config.HOOK_CHECKS_ENABLED then return end
    if not Config.PROBE_ENABLED and not Config.MEMORY_CHECKS_ENABLED then return end
    local folder = Instance.new("Folder")
    folder.Name = "~" .. HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 10)
    folder.Parent = workspace
    task.wait(0.35)
    seenWorkspace[folder] = true
    folder:Destroy()
    workspaceCounter = workspaceCounter + 1
    if workspaceCounter > 3 then
        workspaceCounter = 0
    end
end

local function watchPlayerGui()
    local ok, gui = pcall(function()
        return LocalPlayer:WaitForChild("PlayerGui")
    end)
    if not ok or not gui then return end
    local folder = Instance.new("Folder")
    folder.Name = "~" .. HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 10)
    folder.Parent = gui
    task.wait(0.35)
    seenPlayerGui[folder] = true
    folder:Destroy()
    playerGuiCounter = playerGuiCounter + 1
    if playerGuiCounter > 3 then
        playerGuiCounter = 0
    end
end

local function fakeCharacterPart()
    if not Config.live then return end
    local char = LocalPlayer.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local ok, part = pcall(function()
        return Instance.new("ObjectValue")
    end)
    if not ok or not part then return end
    part.Name = "~" .. HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 10)
    part.Parent = root
    task.wait(0.35)
    seenChildren[part] = true
    part:Destroy()
    characterCounter = characterCounter + 1
    if characterCounter > 3 then
        characterCounter = 0
    end
end

local hookChecks = {}
local hookState = {}

local function checkHooks()
    local detected = {}
    for name, original in pairs(hookChecks) do
        local ok, current = pcall(function()
            return sandbox[name]
        end)
        if ok then
            if type(current) == "function" and rawequal(current, original) then
                hookState[name] = true
            elseif type(current) == "table" then
                local idx = rawget(current, "__index")
                if type(idx) == "function" and rawequal(idx, original) then
                    hookState[name] = true
                end
            end
        end
    end
    local broken = {}
    for name, _ in pairs(hookChecks) do
        if not hookState[name] then
            broken[#broken + 1] = name
        end
    end
    if #broken > 0 then
        queue:push("Function hook detected", "Missing: " .. table.concat(broken, ", "), "High")
    end
end

local function checkWorldHooks()
    local detected = {}
    for name, original in pairs(worldHooks) do
        local ok, current = pcall(function()
            return world[name]
        end)
        if ok then
            if type(current) == "function" and rawequal(current, original) then
                hookState[name] = true
            elseif type(current) == "table" then
                local idx = rawget(current, "__index")
                if type(idx) == "function" and rawequal(idx, original) then
                    hookState[name] = true
                end
            end
        end
    end
    local broken = {}
    for name, _ in pairs(worldHooks) do
        if not hookState[name] then
            broken[#broken + 1] = name
        end
    end
    if #broken > 0 then
        queue:push("Function hook detected", "World: " .. table.concat(broken, ", "), "High")
    end
end

local function createHoneypot()
    local metatable = { __index = function() return "meta" end }
    local proxy = setmetatable({ a = 1 }, metatable)
    return proxy, metatable
end

local function checkMetatable(proxy, metatable)
    local ok, current = pcall(getmetatable, proxy)
    if not ok or current ~= metatable then
        return false
    end
    local ok2, idx = pcall(function() return proxy.__index end)
    return ok2 and idx == "meta"
end

local camLockFrames = 0
local camLockTurned = 0
local camLockTarget = nil
local camLockActive = false
local camLockDisconnect = nil

local function getAngleBetween(a, b)
    local dot = a:Dot(b)
    local mags = a.Magnitude * b.Magnitude
    if mags < 1e-6 then return 0 end
    local clamped = math.clamp(dot / mags, -1, 1)
    return math.deg(math.acos(clamped))
end

local function isValidTarget(part)
    if not part then return false end
    if not part:IsDescendantOf(workspace) then return false end
    local hum = part:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    return true
end

local function camLockStart()
    if camLockActive then
        if camLockDisconnect then camLockDisconnect:Disconnect() end
        camLockDisconnect = workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(camLockStart)
        return
    end
    camLockActive = true
    camLockFrames = 0
    camLockTurned = 0

    local function update()
        task.wait(0.1)
        local cam = workspace.CurrentCamera
        if not cam or not camLockActive then return end
        local char = LocalPlayer.Character
        if not char then
            camLockActive = false
            return
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then
            camLockActive = false
            return
        end
        if cam.CameraType ~= Enum.CameraType.Custom then
            camLockActive = false
            return
        end
        if cam.CameraSubject ~= hum then
            if cam.CameraSubject and not cam.CameraSubject:IsDescendantOf(char) then
                camLockActive = false
            end
        end
        camLockFrames = camLockFrames + 1
        if camLockFrames > 120 then
            camLockActive = false
            return
        end
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local targetHum = player.Character:FindFirstChildOfClass("Humanoid")
                if targetHum and targetHum.Health > 0 then
                    local head = player.Character:FindFirstChild("Head")
                    if head and head:IsA("BasePart") then
                        local delta = (head.Position - cam.CFrame.Position)
                        local ang = getAngleBetween(delta, cam.CFrame.LookVector)
                        if ang < 0.5 then
                            camLockTurned = camLockTurned + ang
                        end
                    end
                end
            end
        end
    end

    task.spawn(update)
    camLockDisconnect = workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(camLockStart)
end

local function sampleCamera()
    if not Config.CAMLOCK_ENABLED then return end
    if VRService.VREnabled then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local state = {
        camera = cam,
        frame = cam.CFrame,
        look = cam.CFrame.LookVector,
        position = cam.CFrame.Position,
        fov = cam.FieldOfView,
        size = cam.ViewportSize,
        cursor = UserInputService:GetMouseLocation(),
    }
    if not camLockActive then
        camLockActive = true
        camLockFrames = 0
        camLockTurned = 0
    end
    if camLockActive and camLockTarget == nil then
        camLockTarget = state
    end
    if camLockActive and camLockTarget and camLockFrames > 5 then
        local angle = getAngleBetween(camLockTarget.look, state.look)
        if angle > 0.02 then
            camLockFrames = camLockFrames + 1
            camLockTurned = camLockTurned + angle
            if camLockFrames > 60 and camLockTurned > 10 then
                camLockActive = false
                local msg = string.format("Camera lock detected (%.0f deg)", camLockTurned)
                queue:push("Camera lock detected", msg, "High")
            end
        end
    end
end

local aimSamples = {}
local aimStartTime = os.clock()

local function checkAim(target)
    if not Config.AIM_CHECKS_ENABLED then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local origin = cam.CFrame.Position
    local look = cam.CFrame.LookVector
    if not target then return end
    if not target:IsDescendantOf(workspace) then return end
    local ok, cast = pcall(function()
        return workspace:Raycast(origin, look * 1000)
    end)
    if not ok or not cast then return end
    if not cast.Instance then return end
    local delta = cast.Instance.Position - origin
    if delta.Magnitude < 0.01 then return end
    local angle = getAngleBetween(delta, look)
    if angle < 0.1 then
        local ray = Ray.new(origin, look * 1000)
        local parts = workspace:FindPartOnRayWithIgnoreList(ray, { LocalPlayer.Character })
        if parts and parts.Position then
            local partDelta = parts.Position - origin
            local partAngle = getAngleBetween(partDelta, look)
            if partAngle < 0.1 then
                queue:push("Silent aim detected", "Aimbot lock", "High")
            end
        end
    end
end

local function recordAimSample(part)
    if not Config.AIM_CHECKS_ENABLED then return end
    local now = os.clock()
    local look = part.CFrame.LookVector
    local pos = part.Position
    local entry = aimSamples[1]
    if not entry then
        aimSamples[1] = { time = now, look = look, pos = pos }
        return
    end
    if now - entry.time > 0.1 then
        table.remove(aimSamples, 1)
        if aimSamples[1] and aimSamples[1].time then
            aimSamples[1] = { time = now, look = look, pos = pos }
        end
        return
    end
    local delta = look - entry.look
    if delta.Magnitude > 0.01 then
        local angle = getAngleBetween(delta.Unit, entry.look)
        if angle > 0.1 then
            if aimSamples[2] then
                if now - aimSamples[2].time < 0.02 then
                    queue:push("Silent aim detected", "Snap detected", "High")
                end
                aimSamples[2] = { time = now, look = look, pos = pos }
            else
                aimSamples[2] = { time = now, look = look, pos = pos }
            end
        end
    end
end

local function checkDex()
    if not Config.DEX_CHECKS_ENABLED then return end
    local count = Config.exec
    if count > 255 then count = 1 end
    Config.exec = count + 1
    if count % 2 == 0 then
        local ok = pcall(function()
            scanImages()
        end)
        if not ok then
            queue:push("Dex detected", "Image scanner failed", "High")
        end
    end
end

local function detectInfiniteYield()
    local counter = 0
    while true do
        task.wait(0.15)
        counter = counter + 1
        local ok = pcall(function()
            LocalPlayer.Character:WaitForChild("Humanoid", 0.1)
        end)
        if ok then
            queue:push("Infinite Yield detected",
                "Client responded to the Infinite Yield check.", "High")
            return
        end
        if counter > 10 then
            return
        end
    end
end

local function checkIntegrity()
    local ok, err = pcall(function()
        local env = getfenv()
        for key, val in pairs(env) do
            if type(val) == "function" and tostring(val):find("C") then
                return true
            end
        end
    end)
    return ok and err
end

local function validateEnvironment()
    local checks = {
        "pcall", "xpcall", "tostring", "tonumber", "type", "typeof",
        "select", "next", "rawget", "rawset", "rawequal", "rawlen",
        "getmetatable", "setmetatable", "debug.info", "debug.traceback",
        "string.format", "table.insert", "task.spawn", "task.wait",
        "Instance.new", "game.GetService", "game.FindFirstChild",
        "workspace.Raycast", "workspace.FindPartOnRay",
        "workspace.FindPartOnRayWithIgnoreList",
        "Camera.ViewportPointToRay", "Camera.ScreenPointToRay",
    }
    for _, name in ipairs(checks) do
        local fn
        if name:find("%.") then
            local obj, field = name:match("^(.-)%.(.+)$")
            local success, val = pcall(function()
                if obj == "game" then return game[field] end
                if obj == "workspace" then return workspace[field] end
                if obj == "Camera" then return workspace.CurrentCamera[field] end
                if obj == "debug" then return debug[field] end
                if obj == "string" then return string[field] end
                if obj == "table" then return table[field] end
                if obj == "task" then return task[field] end
                if obj == "Instance" then return Instance[field] end
                return nil
            end)
            fn = success and val
        else
            local success, val = pcall(function() return _G[name] end)
            fn = success and val
        end
        if type(fn) == "function" then
            local source = debug.info(fn, "s")
            if source and (source:find("%[C%]") or source:find("C")) then
            else
                if name == "pcall" or name == "xpcall" or name == "tostring" then
                end
            end
        end
    end
end

local function watchWorkspace()
    if not Config.SAVEINSTANCE_ENABLED then return end
    if not workspace then return end
    local folder = Instance.new("Folder")
    folder.Name = "~" .. HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 10)
    folder.Parent = workspace
    task.wait(0.35)
    seenWorkspace[folder] = true
    folder:Destroy()
    workspaceCounter = workspaceCounter + 1
    if workspaceCounter > 3 then
        workspaceCounter = 0
    end
end

local function watchPlayerGuiInstance()
    if not Config.SAVEINSTANCE_ENABLED then return end
    local gui = LocalPlayer:FindFirstChild("PlayerGui")
    if not gui then return end
    local folder = Instance.new("Folder")
    folder.Name = "~" .. HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 10)
    folder.Parent = gui
    task.wait(0.35)
    seenPlayerGui[folder] = true
    folder:Destroy()
    playerGuiCounter = playerGuiCounter + 1
    if playerGuiCounter > 3 then
        playerGuiCounter = 0
    end
end

local function installLogWatcher()
    if not Config.MEMORY_CHECKS_ENABLED and not Config.DEX_CHECKS_ENABLED then return end
    local keywords = {
        "dex", "infinite yield", "remote spy", "hydroxide",
        "saveinstance", "dark dex", "script-ware", "synapse",
        "krnl", "fluxus", "electron", "argon",
    }
    LogService.MessageOut:Connect(function(message, messageType)
        if messageType == Enum.MessageType.MessageError then
            if isInjectedChunkError(message) then
                queue:push("Anonymous-chunk code injection detected", message, "High")
            end
        end
        if type(message) == "string" then
            local lower = message:lower()
            for _, kw in ipairs(keywords) do
                if lower:find(kw, 1, true) then
                    queue:push("Illegal instruction detected: " .. kw, message, "High")
                    break
                end
            end
        end
    end)
end

local function isWhitelisted(obj)
    return Config.WHITELISTED[obj.Name] ~= nil
end

local function checkService(service)
    if not service then return end
    if isWhitelisted(service) then return end
    if not service:IsA("Instance") then return end
    local name = service.Name
    if not Config.SERVICE_BLACKLIST[name] then
        Config.SERVICE_BLACKLIST[name] = false
    end
    if Config.SERVICE_BLACKLIST[name] == nil then
        queue:push("Illegal service detected", name, "Medium")
    end
end

local function scanBlacklistedInstances(instance)
    if not instance:IsDescendantOf(game) then return end
    if not instance:IsA("Instance") then return end
    local whitelist = Config.WHITELISTED
    if whitelist[instance.Name] then return end
    local class = instance.ClassName
    if Config.INSTANCE_BLACKLIST[class] then
        queue:push("Illegal instance detected", instance:GetFullName(), "Medium")
    end
    if instance:IsA("Tool") then
        local kw = findKeyword(instance.Name, Config.TOOL_NAME_BLACKLIST)
        if kw then
            queue:push("Blacklisted Tool Detected",
                string.format("Blacklisted item: %s (keyword: %s)", instance.Name, kw), "High")
        end
    end
    if instance:IsA("HopperBin") then
        if instance.BinType and Config.BIN_TYPE_BLACKLIST[instance.BinType] then
            queue:push("Blacklisted Tool Detected",
                "Tampered HopperBin: " .. instance.Name, "High")
        end
    end
end

local sandboxHooks = {
    rawget = sandbox.rawget,
    rawset = sandbox.rawset,
    rawequal = sandbox.rawequal,
    rawlen = sandbox.rawlen,
    select = sandbox.select,
    next = sandbox.next,
    tostring = sandbox.tostring,
    tonumber = sandbox.tonumber,
    type = sandbox.type,
    typeof = sandbox.typeof,
    getmetatable = sandbox.getmetatable,
    setmetatable = sandbox.setmetatable,
    ["string.format"] = sandbox["string.format"],
    ["table.insert"] = sandbox["table.insert"],
    ["debug.info"] = sandbox["debug.info"],
    ["Instance.new"] = sandbox["Instance.new"],
    ["task.spawn"] = sandbox["task.spawn"],
}

local worldHooks = {
    ["game.GetService"] = world["game.GetService"],
    ["game.FindFirstChild"] = world["game.FindFirstChild"],
    ["workspace.Raycast"] = world["workspace.Raycast"],
    ["workspace.FindPartOnRay"] = world["workspace.FindPartOnRay"],
    ["workspace.FindPartOnRayWithIgnoreList"] = world["workspace.FindPartOnRayWithIgnoreList"],
    ["Camera.ViewportPointToRay"] = world["Camera.ViewportPointToRay"],
    ["Camera.ScreenPointToRay"] = world["Camera.ScreenPointToRay"],
}

local function checkHooksFull()
    local broken = {}
    for name, original in pairs(sandboxHooks) do
        local current
        if name:find("%.") then
            local obj, field = name:match("^(.-)%.(.+)$")
            local ok, val = pcall(function()
                if obj == "debug" then return debug[field] end
                if obj == "string" then return string[field] end
                if obj == "table" then return table[field] end
                if obj == "task" then return task[field] end
                if obj == "Instance" then return Instance[field] end
                return nil
            end)
            current = ok and val
        else
            local ok, val = pcall(function() return _G[name] end)
            current = ok and val
        end
        if type(original) == "function" then
            if type(current) ~= "function" or not rawequal(current, original) then
                broken[#broken + 1] = name
            end
        end
    end
    if #broken > 0 then
        queue:push("Function hook detected", "Hooked: " .. table.concat(broken, ", "), "High")
    end
end

local function installMetamethodTraps()
    local proxy, mt = createHoneypot()
    if not checkMetatable(proxy, mt) then
        queue:push("Metamethod hook detected", "__index", "High")
    end
    local locked = setmetatable({}, { __metatable = "locked" })
    local ok, lock = pcall(getmetatable, locked)
    if ok and lock ~= "locked" then
        queue:push("Metamethod hook detected", "getmetatable", "High")
    end
end

local function checkInstance(instance)
    if not Config.INSTANCE_BLACKLIST then Config.INSTANCE_BLACKLIST = {} end
    if instance and instance.Name then
        local kw = findKeyword(instance.Name, Config.TOOL_NAME_BLACKLIST)
        if kw then
            if instance:IsA("Tool") or instance:IsA("HopperBin") then
                queue:push("Blacklisted Tool Detected",
                    string.format("Blacklisted item: %s (keyword: %s)", instance.Name, kw), "High")
            end
        end
        local class = instance.ClassName
        if Config.INSTANCE_BLACKLIST[class] then
            local pcallOk, fullName = pcall(function() return instance:GetFullName() end)
            if pcallOk then
                queue:push("Illegal instance detected", fullName, "Medium")
            end
        end
    end
end

local function mainScanLoop()
    local lastExec = os.clock()
    local lastLive = os.clock()
    local lastTool = os.clock()
    local lastAim = os.clock()

    task.spawn(function()
        while true do
            task.wait(Config.EXECUTOR_SCAN_INTERVAL)
            if Config.HOOK_CHECKS_ENABLED then
                checkHooksFull()
            end
            if Config.MEMORY_CHECKS_ENABLED then
                pcall(function() scanImages() end)
            end
            if Config.REMOTE_SPY_ENABLED then
            end
            if Config.AIM_CHECKS_ENABLED then
            end
            local now = os.clock()
            if now - lastExec > Config.EXECUTOR_SCAN_INTERVAL then
                lastExec = now
                Config.exec = Config.exec + 1
                if Config.exec > 255 then Config.exec = 1 end
            end
            if now - lastLive > 1 then
                lastLive = now
                Config.live = Config.live + 1
                if Config.live > 255 then Config.live = 1 end
            end
            if now - lastTool > Config.TOOL_SCAN_INTERVAL then
                lastTool = now
                Config.tool = Config.tool + 1
                if Config.tool > 255 then Config.tool = 1 end
            end
        end
    end)
end

task.spawn(function()
    while true do
        task.wait(Config.TOOL_SCAN_INTERVAL)
        if Config.tool % 2 == 1 then
            pcall(inspectAllTools)
        end
        if Config.tool % 4 == 0 then
            pcall(fakeCharacterPart)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(1)
        if LocalPlayer.Character then
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                pcall(function()
                    scanMovement(LocalPlayer.Character)
                end)
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(5)
        pcall(watchWorkspace)
    end
end)

task.spawn(function()
    while true do
        task.wait(5)
        pcall(watchPlayerGuiInstance)
    end
end)

task.spawn(function()
    while true do
        task.wait(Config.PROBE_INTERVAL)
        if Config.PROBE_ENABLED then
            pcall(function()
                local probe = Instance.new("Folder")
                probe.Name = "~" .. HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 10)
                probe.Parent = workspace.Terrain
                task.wait(0.35)
                seenWorkspace[probe] = true
                probe:Destroy()
                workspaceCounter = workspaceCounter + 1
                if workspaceCounter > 3 then
                    workspaceCounter = 0
                end
            end)
        end
    end
end)

local monitorInterval = 0.15
local lastMonitor = os.clock()

task.spawn(function()
    while true do
        task.wait(monitorInterval)
        pcall(function()
            if Config.live > 100 then
                Config.live = 0
            end
            if Config.exec > 100 then
                Config.exec = 0
            end
            if Config.tool > 100 then
                Config.tool = 0
            end
            if not Config.HOOK_CHECKS_ENABLED then return end
            if not Config.stream then return end
            checkHooksFull()
            local ok, mt = pcall(getmetatable, queue)
            if not ok or mt ~= Queue then
                queue:push("Anti-cheat tampering detected", "queue metatable replaced", "High")
            end
            for _, method in ipairs({ "push", "pack", "start" }) do
                local fn = rawget(Queue, method)
                if fn ~= queue[method] then
                    queue:push("Anti-cheat tampering detected", "queue." .. method .. " shadowed", "High")
                end
            end
        end)
    end
end)

local protectedTable = {
    pcall = pcall,
    xpcall = xpcall,
    tostring = tostring,
    tonumber = tonumber,
    type = type,
    typeof = typeof,
    select = select,
    next = next,
    rawget = rawget,
    rawset = rawset,
    rawequal = rawequal,
    rawlen = rawlen,
    getmetatable = getmetatable,
    setmetatable = setmetatable,
}

for name, fn in pairs(protectedTable) do
    if type(fn) ~= "function" then
        queue:push("Anti-cheat tampering detected", name .. " unreadable", "High")
    end
end

local configReceived = false
local localConfig = {}

local function applyConfig(raw)
    if typeof(raw) ~= "table" then return end
    for k, v in pairs(raw) do
        if Config[k] ~= nil and typeof(Config[k]) ~= typeof(v) then
            return
        end
        localConfig[k] = v
    end
    for k, v in pairs(localConfig) do
        Config[k] = v
    end
    Config.SESSION_KEY = nil
    Config.CANARY = nil
    if typeof(Config.SEVERITY) ~= "table" then return end
    if Config.SEVERITY.Low ~= 1 or Config.SEVERITY.Medium ~= 2 or Config.SEVERITY.High ~= 3 then
        queue:push("Illegal instruction detected: %s", "severity tampered", "Low")
    end
    configReceived = true
end

remote.OnClientEvent:Connect(function(...)
    local args = { ... }
    applyConfig(args[1])
end)

task.spawn(function()
    local attempts = 0
    local totalWait = 0
    local startTime = os.clock()

    while not configReceived do
        task.wait(0.25)
        totalWait = totalWait + 0.25
        if totalWait > Config.CONFIG_REQUEST_TIMEOUT then
            break
        end
    end

    if not configReceived then
        warn(string.format(
            "[KryptonAC] No ruleset received from the server within %ds - detectors were NOT started. " ..
            "Check that KryptonAC_Server.lua is the matching version.",
            Config.CONFIG_REQUEST_TIMEOUT))
        return
    end

    mainScanLoop()
    installLogWatcher()
    installMetamethodTraps()

    Config.scanImages = scanImages
    Config.checkOutput = checkOutput
    Config.findKeyword = findKeyword
    Config.isInjectedChunkError = isInjectedChunkError
    Config.inspect = inspect

    task.spawn(function() pcall(scanImages) end)
    task.spawn(function() pcall(checkOutput) end)

    if Config.live % 2 == 0 then
        pcall(inspectAllTools)
    end

    LocalPlayer.CharacterAdded:Connect(watchCharacter)
    if LocalPlayer.Character then
        watchCharacter(LocalPlayer.Character)
    end

    local gui = LocalPlayer:FindFirstChild("PlayerGui")
    if gui then
        scanGuiChildren(gui)
    end

    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    if backpack then
        for _, child in ipairs(backpack:GetChildren()) do
            checkTool(child)
        end
        backpack.ChildAdded:Connect(checkTool)
    end

    pcall(function()
        for _, service in ipairs(game:GetService("Players"):GetChildren()) do
            checkService(service)
        end
    end)

    pcall(function()
        camLockStart()
    end)

    if Config.AIM_CHECKS_ENABLED then
        task.spawn(function()
            while true do
                task.wait(0.15)
                local char = LocalPlayer.Character
                if char then
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        recordAimSample(hrp)
                    end
                end
            end
        end)
    end

    task.spawn(function()
        while true do
            task.wait(Config.EXECUTOR_SCAN_INTERVAL)
            if Config.DEX_CHECKS_ENABLED then
                pcall(scanImages)
            end
        end
    end)

    task.spawn(function()
        task.wait(Config.PROBE_INITIAL_DELAY)
        if not Config.PROBE_ENABLED then return end
        local ok = pcall(function()
            detectInfiniteYield()
        end)
        if not ok then
            queue:push("Infinite Yield detected", "detector error", "High")
        end
    end)

    task.spawn(function()
        task.wait(2)
        if not Config.live then return end
        if not Config.HOOK_CHECKS_ENABLED then return end
        checkHooksFull()
    end)

    queue:push("", "KryptonAC started", "Low")
end)

return {
    Config = Config,
    Queue = queue,
    versions = { major = 3 },
}