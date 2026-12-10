-- Readable version of the dumped client anti-cheat.
-- Same logic as the dump. Names come from decoding the char() strings.
-- Spots where the dump looks broken are marked NOTE. They are NOT changed.
--
-- How it reports: OnDetect(Code) loads an Animation with AnimationIds[Code].
-- The animation id is the message (the server reads it). Codes 14, 16 and 53
-- also replace every script in the game with an empty copy.

task.spawn(function()
    local Env = getfenv()
    local Find = Env.string.find
    local Char = Env.string.char
    local Table = Env.table
    local Math = Env.math
    local Game = Env.game

    ---------------------------------------------------------------------------
    -- Cached Instance methods (taken once, called as Function(Object, ...))
    ---------------------------------------------------------------------------
    local Destroy = Game.Destroy
    local FindFirstChild = Game.FindFirstChild
    local FindService = Game.FindService
    local GetAttribute = Game.GetAttribute
    local GetAttributeChangedSignal = Game.GetAttributeChangedSignal
    local GetDescendants = Game.GetDescendants
    local GetService = Game.GetService
    local IsA = Game.IsA
    local WaitForChild = Game.WaitForChild

    -- Script protector: hide the real script, destroy it
    local OriginalScript = Env.script
    Env.script = OriginalScript.Parent.Parent
    task.spawn(Destroy, OriginalScript)

    ---------------------------------------------------------------------------
    -- Cached globals
    ---------------------------------------------------------------------------
    local InstanceNew = Env.Instance.new
    local Round = Math.round
    local TableFind = Table.find
    local Freeze = Table.freeze
    local Insert = Table.insert
    local Remove = Table.remove
    local Defer = Env.task.defer
    local Delay = Env.task.delay
    local Spawn = Env.task.spawn
    local Wait = Env.task.wait
    local NewProxy = Env.newproxy
    local Pcall = Env.pcall
    local ToString = Env.tostring
    local TypeOf = Env.typeof
    local XPcall = Env.xpcall

    ---------------------------------------------------------------------------
    -- Services
    ---------------------------------------------------------------------------
    local ContentProvider = GetService(Game, "ContentProvider")
    local GetAssetFetchStatus = ContentProvider.GetAssetFetchStatus
    local GetAssetFetchStatusChangedSignal = ContentProvider.GetAssetFetchStatusChangedSignal
    local MessageOut = GetService(Game, "LogService").MessageOut
    local RunService = GetService(Game, "RunService")
    local BindToRenderStep = RunService.BindToRenderStep
    local IsStudio = RunService:IsStudio()
    local UserInputService = GetService(Game, "UserInputService")
    local MouseSensitivityChanged = UserInputService:GetPropertyChangedSignal("MouseDeltaSensitivity")
    local Workspace = GetService(Game, "Workspace")
    local WorkspaceChildAdded = Workspace.ChildAdded
    local Camera = Workspace.CurrentCamera
    local LocalPlayer = GetService(Game, "Players").LocalPlayer
    local CharacterAdded = LocalPlayer.CharacterAdded
    local ReplicatedStorage = GetService(Game, "ReplicatedStorage")
    local GameChildAdded = Game.ChildAdded
    local GetConnectedParts = InstanceNew("Part").GetConnectedParts

    ---------------------------------------------------------------------------
    -- Detection codes that have their own logic in this script
    ---------------------------------------------------------------------------
    local Detect = {
        VirtualUser = 6,
        MouseSensitivityZero = 17,
        WorkspaceFolder = 29,
        BodyMover = 30,
        ToolGrip = 31,
        BombPartSize = 32,
        Watchdog = 51,
        UGCValidationService = 53,
        WalkSpeedTooHigh = 54,
    }

    ---------------------------------------------------------------------------
    -- Asset id -> detection code. If the client already loaded one of these
    -- assets (AssetFetchStatus Success) the code is reported.
    -- (Duplicates of the dump removed. 5054663650 was listed as 15 and later
    -- as 16, the last one wins, so it is 16.)
    ---------------------------------------------------------------------------
    local AssetCodes = Freeze({
        -- 7
        ["rbxassetid://7657867786"] = 7,
        ["rbxassetid://4427304036"] = 7,
        ["rbxassetid://7484772919"] = 7,
        ["rbxassetid://2454009026"] = 7,
        -- 8
        ["rbxassetid://71968920594655"] = 8,
        -- 9
        ["rbxassetid://10804731440"] = 9,
        -- 11
        ["rbxassetid://94324346713012"] = 11,
        ["rbxassetid://135757045959142"] = 11,
        -- 12
        ["rbxassetid://15110884615"] = 12,
        -- 13
        ["rbxassetid://9619665977"] = 13,
        ["rbxassetid://6282522798"] = 13,
        ["rbxassetid://12977615774"] = 13,
        ["rbxassetid://12978095818"] = 13,
        ["rbxassetid://4155801252"] = 13,
        -- 14
        ["rbxassetid://474172996"] = 14,
        ["rbxassetid://472635937"] = 14,
        ["rbxassetid://472636337"] = 14,
        ["rbxassetid://472635774"] = 14,
        ["rbxassetid://472636187"] = 14,
        ["rbxassetid://476354004"] = 14,
        ["rbxassetid://475456048"] = 14,
        -- 15
        ["rbxassetid://4911962991"] = 15,
        ["rbxassetid://1352543873"] = 15,
        ["rbxassetid://5147488658"] = 15,
        -- 16
        ["rbxassetid://5642383285"] = 16,
        ["rbxassetid://5034718129"] = 16,
        ["rbxassetid://5642310344"] = 16,
        ["rbxassetid://5034718180"] = 16,
        ["rbxassetid://5054663650"] = 16,
        ["rbxassetid://5034768003"] = 16,
        ["rbxassetid://1427967925"] = 16,
        ["rbxassetid://5060023708"] = 16,
        ["rbxassetid://5448127505"] = 16,
        ["rbxassetid://6234266378"] = 16,
        ["rbxassetid://6401617475"] = 16,
        ["rbxassetid://6425281788"] = 16,
        ["rbxassetid://1281023007"] = 16,
        ["rbxassetid://1072518406"] = 16,
        ["rbxassetid://1072518502"] = 16,
        ["rbxassetid://2764171053"] = 16,
        ["rbxassetid://6578871732"] = 16,
        ["rbxassetid://6578933307"] = 16,
        ["rbxassetid://6579106223"] = 16,
        -- 35
        ["rbxassetid://95640308369037"] = 35,
        ["rbxassetid://17816113278"] = 35,
        -- 37
        ["rbxassetid://7072720870"] = 37,
        ["rbxassetid://7072719338"] = 37,
        ["rbxassetid://6065821980"] = 37,
        ["rbxassetid://6065821086"] = 37,
        ["rbxassetid://6065821596"] = 37,
        ["rbxassetid://6065775281"] = 37,
        -- 38
        ["rbxassetid://11389137937"] = 38,
        ["rbxassetid://5042114982"] = 38,
        ["rbxassetid://4800232219"] = 38,
        ["rbxassetid://4666594276"] = 38,
        ["rbxassetid://4666593882"] = 38,
        ["rbxassetid://4666594723"] = 38,
        ["rbxassetid://4666593447"] = 38,
        -- 50
        ["rbxassetid://137842439297855"] = 50,
    })

    ---------------------------------------------------------------------------
    -- Detection code -> animation id (index = code, [0] = fallback)
    ---------------------------------------------------------------------------
    local AnimationIds = Freeze({
        [0] = "rbxassetid://117458864802289",
        "rbxassetid://134617261807632", -- 1
        "rbxassetid://85795618966403", -- 2
        "rbxassetid://120278096648583", -- 3
        "rbxassetid://91663384091805", -- 4
        "rbxassetid://131009860129183", -- 5
        "rbxassetid://82937450400374", -- 6
        "rbxassetid://122298535480089", -- 7
        "rbxassetid://98640820157716", -- 8
        "rbxassetid://130895323103945", -- 9
        "rbxassetid://89983578821166", -- 10
        "rbxassetid://85721143314341", -- 11
        "rbxassetid://119860210502811", -- 12
        "rbxassetid://86063781214792", -- 13
        "rbxassetid://131394472939617", -- 14
        "rbxassetid://105420259404492", -- 15
        "rbxassetid://137458997999540", -- 16
        "rbxassetid://135230474381645", -- 17
        "rbxassetid://135353435974345", -- 18
        "rbxassetid://132694302040718", -- 19
        "rbxassetid://74820269669053", -- 20
        "rbxassetid://136494055271074", -- 21
        "rbxassetid://111600278984943", -- 22
        "rbxassetid://130124023242026", -- 23
        "rbxassetid://124166352424449", -- 24
        "rbxassetid://125031790334359", -- 25
        "rbxassetid://140564755202159", -- 26
        "rbxassetid://70462567459433", -- 27
        "rbxassetid://72514593725106", -- 28
        "rbxassetid://94656752158448", -- 29
        "rbxassetid://100549331000453", -- 30
        "rbxassetid://91325573291264", -- 31
        "rbxassetid://106094143332362", -- 32
        "", -- 33
        "rbxassetid://71656036209434", -- 34
        "rbxassetid://104288611349681", -- 35
        "rbxassetid://114249111452534", -- 36
        "rbxassetid://111665805841008", -- 37
        "rbxassetid://109004606857730", -- 38
        "rbxassetid://135081220671897", -- 39
        "rbxassetid://87969999096596", -- 40
        "rbxassetid://114361165988120", -- 41
        "rbxassetid://86119381744313", -- 42
        "rbxassetid://116963882137080", -- 43
        "rbxassetid://103971638059170", -- 44
        "rbxassetid://116317963140162", -- 45
        "rbxassetid://121883637641153", -- 46
        "rbxassetid://132928995287453", -- 47
        "rbxassetid://134780203038809", -- 48
        "rbxassetid://134771985964242", -- 49
        "rbxassetid://85529152562794", -- 50
        "rbxassetid://98163102013862", -- 51
        "rbxassetid://127740300500805", -- 52
        "rbxassetid://98595056484588", -- 53
        "rbxassetid://112371673771637", -- 54
    })

    ---------------------------------------------------------------------------
    -- Log message patterns (string.find patterns, not plain text)
    ---------------------------------------------------------------------------
    -- Messages with these patterns are ignored
    local IgnoredLogPatterns = Freeze({
        "active://",
        "Unknown '[^']+' animation:",
        "%[ExpChat",
        "Failed to play animation:",
    })

    -- Pattern -> detection code
    local LogPatternCodes = Freeze({
        ["UpdateCFrame is not a valid member of Folder"] = 1,
        ["Maximum event re%-entrancy depth exceeded for Object%.WalkSpeedChanged"] = 19,
        ["%[AFEM"] = 20,
        ["Orion Library"] = 21,
        ["Maximum event re%-entrancy depth exceeded for Object%.Changed"] = 22,
        ["PlayerGui%.paid"] = 23,
        ["%[KRNL"] = 24,
        ["by Supr14"] = 25,
        ["Animator6D Pro V4"] = 26,
        ["SnapSanix HUB"] = 35,
        ["Godmode enabled"] = 36,
        ["RegisterDied is not a valid member of Folder"] = 40,
        ["Timebomb Detector"] = 52,
    })

    ---------------------------------------------------------------------------
    -- Probe functions. Each one should throw an error. If it does, the xpcall
    -- error handler runs CheckStack to look at the other environments.
    ---------------------------------------------------------------------------
    local ProxyA = NewProxy(true)
    local ProxyB = NewProxy(true)

    local Probes = Freeze({
        __namecall = function() return Game:__z() end,
        __index = function() return Game.__z end,
        __newindex = function() Game.__z = true end,
        __add = function() return ProxyA + ProxyB end,
        __sub = function() return ProxyA - ProxyB end,
        __mul = function() return ProxyA * ProxyB end,
        __div = function() return ProxyA / ProxyB end,
        __mod = function() return ProxyA % ProxyB end,
        __pow = function() return ProxyA ^ ProxyB end,
        __unm = function() return -ProxyA end,
        __concat = function() return ProxyA .. ProxyB end,
        __len = function() return #ProxyA end,
        __eq = function() return ProxyA == ProxyB end,
        __lt = function() return ProxyA < ProxyB end,
        __le = function() return ProxyA <= ProxyB end,
        __call = function() return ProxyA() end,
        __tostring = function() return ToString(ProxyA) end,
        __iter = function() for _ in ProxyA do return end end,
    })

    ---------------------------------------------------------------------------
    -- Kill remote: ReplicatedStorage.Remotes.Replicator.RegisterDied
    ---------------------------------------------------------------------------
    local KillRemote = nil
    local FireServer = nil
    Spawn(function()
        KillRemote = WaitForChild(WaitForChild(WaitForChild(ReplicatedStorage, "Remotes", 999999), "Replicator", 999999), "RegisterDied", 999999)
        FireServer = KillRemote.FireServer
    end)

    ---------------------------------------------------------------------------
    -- State
    ---------------------------------------------------------------------------
    local Connections = {}      -- per-character connections
    local Reported = {}         -- silent codes already reported (this character)
    local TrackedTools = {}     -- bomb tools already hooked
    local CharacterReady = false
    local PendingCode = false   -- detection that happened before a living character
    local PendingSilent = nil
    local Punished = false      -- a loud detection was already sent

    ---------------------------------------------------------------------------
    -- Reporting
    ---------------------------------------------------------------------------

    -- Replaces every script in the game with an empty copy (same class/name/parent)
    local function WipeScripts(Code)
        if Code == Detect.UGCValidationService and IsStudio == true then
            return
        end
        for _, Object in GetDescendants(Game) do
            if IsA(Object, "LuaSourceContainer") then
                local Blank = InstanceNew(Object.ClassName)
                Blank.Name = Object.Name
                Blank.Parent = Object.Parent
                Destroy(Object)
            end
        end
    end

    -- Loads and plays an animation. The animation id carries the detection code.
    local function SendCode(Humanoid, Code)
        local AnimationOwner = FindFirstChild(Humanoid, "Animator") or Humanoid
        local Animation = InstanceNew("Animation")
        Animation.AnimationId = AnimationIds[Code] or AnimationIds[0]
        local Track = AnimationOwner:LoadAnimation(Animation)
        Track:Play()
        Track:Stop()
        Destroy(Track)
        Destroy(Animation)
        if Code == 14 or Code == 16 or Code == 53 then
            Spawn(WipeScripts, Code)
        end
    end

    -- Silent = true: report once per character, no punish flag
    -- Silent ~= true: report and set Punished (blocks further loud reports)
    local function OnDetect(Code, Silent)
        if Silent ~= true and Punished == true then
            return
        end
        local Character = LocalPlayer.Character
        if Character == nil then
            PendingCode = Code
            PendingSilent = Silent
            return
        end
        local Humanoid = FindFirstChild(Character, "Humanoid")
        if Humanoid ~= nil then
            if not (Humanoid.Health <= 0) then
                if Silent ~= true then
                    Punished = true
                    SendCode(Humanoid, Code)
                    return
                end
                if Reported[Code] == true then
                    return
                end
                Reported[Code] = true
                SendCode(Humanoid, Code)
                return
            end
        end
        -- No Humanoid or dead: keep it for the next character
        PendingCode = Code
        PendingSilent = Silent
    end

    -- Looks at the environments of the first 20 stack levels
    local function CheckStack(Code)
        for Level = 1, 20 do
            local Ok, StackEnv = Pcall(getfenv, Level)
            if Ok ~= false and StackEnv ~= Env then
                Spawn(function()
                    if StackEnv.getgenv ~= nil or StackEnv.identifyexecutor ~= nil or StackEnv.writefile ~= nil then
                        OnDetect(Code)
                    end
                end)
                for _ in StackEnv do
                    OnDetect(Code)
                end
            end
        end
    end

    local function TableFindAndRemove(Target, Value)
        local Index = TableFind(Target, Value)
        if Index ~= nil then
            Remove(Target, Index)
        end
    end

    ---------------------------------------------------------------------------
    -- Thread: watchdog (code 51)
    -- NOTE: Alive is never set to true in the dump, so as written the delayed
    -- check fires every loop. Probably a lost "Alive = true" in the dump.
    ---------------------------------------------------------------------------
    Spawn(function()
        while true do
            local Alive = false
            Delay(5, function()
                if Alive == false then
                    OnDetect(Detect.Watchdog)
                end
            end)
            XPcall(function() end, function() end)
            Wait(5.3)
        end
    end)

    ---------------------------------------------------------------------------
    -- Thread: hook probes
    -- NOTE: Math.abs("2") and Math.sqrt("3") probably do not throw (string is
    -- converted to a number), so their handlers may never run. Not tested.
    ---------------------------------------------------------------------------
    Spawn(function()
        while true do
            for _, Probe in Probes do
                XPcall(Probe, function()
                    CheckStack(1)
                end)
            end
            XPcall(function()
                Table.remove("1")
            end, function()
                CheckStack(2)
            end)
            XPcall(function()
                Math.abs("2")
            end, function()
                CheckStack(3)
            end)
            XPcall(function()
                Math.sqrt("3")
            end, function()
                CheckStack(4)
            end)
            Wait(2.7)
        end
    end)

    ---------------------------------------------------------------------------
    -- Known executor assets
    ---------------------------------------------------------------------------
    for AssetId, Code in AssetCodes do
        if GetAssetFetchStatus(ContentProvider, AssetId) == Enum.AssetFetchStatus.Success then
            OnDetect(Code)
        end
        local Signal = GetAssetFetchStatusChangedSignal(ContentProvider, AssetId)
        Signal:Connect(function(Status)
            if Status == Enum.AssetFetchStatus.Success then
                OnDetect(Code)
            end
        end)
    end

    ---------------------------------------------------------------------------
    -- Services that should not exist
    ---------------------------------------------------------------------------
    if FindService(Game, "UGCValidationService") ~= nil then
        OnDetect(Detect.UGCValidationService)
    end
    if FindService(Game, "VirtualUser") ~= nil then
        OnDetect(Detect.VirtualUser)
    end

    GameChildAdded:Connect(function(Child)
        if TypeOf(Child) ~= "Instance" then
            return
        end
        local ClassName = Child.ClassName
        if ClassName == "UGCValidationService" then
            OnDetect(Detect.UGCValidationService)
            return
        end
        if ClassName == "VirtualUser" then
            OnDetect(Detect.VirtualUser)
        end
    end)

    ---------------------------------------------------------------------------
    -- Log messages
    ---------------------------------------------------------------------------
    MessageOut:Connect(function(Message)
        local Ignored = false
        for _, Pattern in IgnoredLogPatterns do
            if Find(Message, Pattern) then
                Ignored = true
                break
            end
        end
        if Ignored then
            return
        end
        for Pattern, Code in LogPatternCodes do
            if Find(Message, Pattern) then
                OnDetect(Code)
                return
            end
        end
    end)

    ---------------------------------------------------------------------------
    -- Render step (does nothing visible: reads the camera CFrame, waits one
    -- frame, then a deferred function that only returns)
    ---------------------------------------------------------------------------
    BindToRenderStep(RunService, Char(237, 190, 140), Enum.RenderPriority.Camera.Value + 1, function()
        if CharacterReady == false then
            return
        end
        local CameraCFrame = Camera.CFrame
        Wait()
        Defer(function()
            if CameraCFrame == Camera.CFrame then
                return
            end
        end)
    end)

    ---------------------------------------------------------------------------
    -- Mouse sensitivity set to 0
    ---------------------------------------------------------------------------
    MouseSensitivityChanged:Connect(function()
        if UserInputService.MouseDeltaSensitivity == 0 then
            OnDetect(Detect.MouseSensitivityZero)
        end
    end)

    ---------------------------------------------------------------------------
    -- Folder named "Folder" added to Workspace
    ---------------------------------------------------------------------------
    WorkspaceChildAdded:Connect(function(Child)
        if Child.ClassName == "Folder" and Child.Name == "Folder" then
            OnDetect(Detect.WorkspaceFolder)
        end
    end)

    ---------------------------------------------------------------------------
    -- Per character checks
    ---------------------------------------------------------------------------
    CharacterAdded:Connect(function(Character)
        if CharacterReady == false then
            CharacterReady = true
        end

        -- Send a detection that was waiting for a character
        if PendingCode ~= false then
            Defer(OnDetect, PendingCode, PendingSilent)
            PendingCode = false
            PendingSilent = nil
        end

        -- Reset state from the last character
        for _, Connection in Connections do
            Connection:Disconnect()
        end
        Connections = {}
        Reported = {}
        TrackedTools = {}

        -- WalkSpeed / JumpHeight / HipHeight validation
        Spawn(function()
            local Data = WaitForChild(LocalPlayer, "Data", 999999)
            local Humanoid = WaitForChild(Character, "Humanoid", 999999)
            if LocalPlayer.Character == Character and Character.Parent ~= nil then

                local function KillPlayer()
                    if TypeOf(KillRemote) ~= "Instance" or TypeOf(FireServer) ~= "function" then
                        return
                    end
                    FireServer(KillRemote)
                end

                -- Sets WalkSpeed from the Data attribute "ExpectedWalkSpeed".
                -- Returns false (and kills) when the value is bad or does not stick.
                local function SetExpectedWalkSpeed()
                    local Speed = GetAttribute(Data, "ExpectedWalkSpeed")
                    if TypeOf(Speed) ~= "number" then
                        Spawn(KillPlayer)
                        return false
                    end
                    if Speed > 20 then
                        OnDetect(Detect.WalkSpeedTooHigh, true)
                        Speed = 16
                    end
                    Humanoid.WalkSpeed = Speed
                    if Humanoid.WalkSpeed == Speed then
                        return true
                    end
                    Spawn(KillPlayer)
                    return false
                end

                if SetExpectedWalkSpeed() == false then
                    return
                end

                local SpeedAttributeChanged = GetAttributeChangedSignal(Data, "ExpectedWalkSpeed")
                local HumanoidChanged = Humanoid.Changed

                Insert(Connections, SpeedAttributeChanged:Connect(SetExpectedWalkSpeed))
                Insert(Connections, HumanoidChanged:Connect(function()
                    if Humanoid.Parent == nil then
                        return
                    end
                    if Round == nil then
                        Spawn(KillPlayer)
                        return
                    end
                    local Jump = Humanoid.JumpHeight
                    if TypeOf(Jump) ~= "number" then
                        Spawn(KillPlayer)
                        return
                    end
                    local RoundedJump = Round(Jump)
                    if RoundedJump == nil then
                        Spawn(KillPlayer)
                        return
                    end
                    if RoundedJump ~= 7 and Jump ~= 0 then
                        Spawn(KillPlayer)
                        return
                    end
                    local Hip = Humanoid.HipHeight
                    local HipType = TypeOf(Hip)
                    if HipType == "number" and Hip == 0 then
                        local Speed = Humanoid.WalkSpeed
                        if TypeOf(Speed) ~= "number" then
                            Spawn(KillPlayer)
                            return
                        end
                        SetExpectedWalkSpeed()
                        return
                    end
                    Spawn(KillPlayer)
                end))
                return
            end
        end)

        local ChildAdded = Character.ChildAdded
        local DescendantAdded = Character.DescendantAdded

        -- Bomb tool: watch Grip on the tool and Size on parts connected to BombHandle
        Insert(Connections, ChildAdded:Connect(function(Child)
            if not IsA(Child, "Tool") then
                return
            end
            local BombHandle = FindFirstChild(Child, "BombHandle")
            if BombHandle ~= nil and TrackedTools[Child] ~= true then
                TrackedTools[Child] = true

                local ToolAncestryChanged = Child.AncestryChanged
                local ToolChanged = Child.Changed

                local GripConnection = ToolChanged:Connect(function(Property)
                    if Property == "Grip" then
                        OnDetect(Detect.ToolGrip)
                    end
                end)
                Insert(Connections, GripConnection)

                local PartConnections = {}
                for _, Part in GetConnectedParts(BombHandle) do
                    local PartChanged = Part.Changed
                    local PartConnection = PartChanged:Connect(function(Property)
                        if Property == "Size" then
                            OnDetect(Detect.BombPartSize)
                        end
                    end)
                    Insert(Connections, PartConnection)
                    Insert(PartConnections, PartConnection)
                end

                -- NOTE: AncestryConnection is never assigned in the dump (the
                -- :Connect result below is dropped), so AncestryConnection:Disconnect()
                -- would index nil when the tool is removed. Also the last
                -- TableFindAndRemove runs after GripConnection is set to nil, so it
                -- removes nothing. Kept as dumped.
                local AncestryConnection = nil
                ToolAncestryChanged:Connect(function(_, NewParent)
                    if NewParent == nil then
                        TrackedTools[Child] = nil
                        AncestryConnection:Disconnect()
                        GripConnection:Disconnect()
                        for _, PartConnection in PartConnections do
                            PartConnection:Disconnect()
                            TableFindAndRemove(Connections, PartConnection)
                        end
                        AncestryConnection = nil
                        GripConnection = nil
                        PartConnections = {}
                        TableFindAndRemove(Connections, GripConnection)
                    end
                end)
                return
            end
        end))

        -- Any BodyMover added under the character
        Insert(Connections, DescendantAdded:Connect(function(Descendant)
            if IsA(Descendant, "BodyMover") then
                OnDetect(Detect.BodyMover)
            end
        end))
    end)
end)
