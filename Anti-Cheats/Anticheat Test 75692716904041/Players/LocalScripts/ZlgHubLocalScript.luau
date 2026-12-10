-- Path: Players.lIllIllIIllIllIlIII.PlayerGui.ZlgHubGui.ZlgHubLocalScript
-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local v1 = Character
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

LocalPlayer.CharacterAdded:Connect(function(p1) -- line: 16
    -- upvalues: v1 (ref), Humanoid (ref), HumanoidRootPart (ref)
    v1 = p1
    Humanoid = p1:WaitForChild("Humanoid")
    HumanoidRootPart = p1:WaitForChild("HumanoidRootPart")
end)

local AntiCheatNetwork = ReplicatedStorage:WaitForChild("AntiCheatNetwork")
local AntiCheatBypassEvent = AntiCheatNetwork:WaitForChild("AntiCheatBypassEvent")
local RemoteExecuteServer = AntiCheatNetwork:WaitForChild("RemoteExecuteServer")

ReplicatedStorage:WaitForChild("WeaponFireRemote")

local MainFrame = script.Parent:WaitForChild("MainFrame")
local Sidebar = MainFrame:WaitForChild("Sidebar")
local Pages = MainFrame:WaitForChild("Pages")
local ExecutorPage = Pages:WaitForChild("ExecutorPage")
local ServerPage = Pages:WaitForChild("ServerPage")
local HubPage = Pages:WaitForChild("HubPage")
local EditorScroll = ExecutorPage:WaitForChild("EditorScroll")
local CodeEditor = EditorScroll:WaitForChild("CodeEditor")
local ExecuteButton = ExecutorPage:WaitForChild("ExecuteButton")
local ClearButton = ExecutorPage:WaitForChild("ClearButton")
local InjectButton = ExecutorPage:WaitForChild("InjectButton")
local TerminalLog = ExecutorPage:WaitForChild("TerminalLog")
local EditorScroll2 = ServerPage:WaitForChild("EditorScroll")
local CodeEditor2 = EditorScroll2:WaitForChild("CodeEditor")
local ExecuteButton2 = ServerPage:WaitForChild("ExecuteButton")
local ClearButton2 = ServerPage:WaitForChild("ClearButton")
local LoadIYButton = HubPage:WaitForChild("LoadIYButton")
local IYCommandBar = script.Parent:WaitForChild("IYCommandBar")
local CommandInput = IYCommandBar:WaitForChild("CommandInput")
local Suggestions = IYCommandBar:WaitForChild("Suggestions")
local v2 = false
local v3 = false
local v4 = false
local v5 = false
local v6 = false
local n1 = 50
local v7 = false
local v8, Position, Position2

local function updateDrag(p2) -- line: 74
    -- upvalues: MainFrame (copy), Position (ref), Position2 (ref)
    local v9 = p2.Position - Position

    MainFrame.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v9.X, Position2.Y.Scale, Position2.Y.Offset + v9.Y)
end

local Title = MainFrame:WaitForChild("Title")

Title.InputBegan:Connect(function(p3) -- line: 86
    -- upvalues: MainFrame (copy), v7 (ref), Position (ref), Position2 (ref)
    if p3.UserInputType ~= Enum.UserInputType.MouseButton1 and p3.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    v7 = true
    Position = p3.Position
    Position2 = MainFrame.Position
    p3.Changed:Connect(function() -- line: 92
        -- upvalues: p3 (copy), v7 (ref)
        if p3.UserInputState == Enum.UserInputState.End then
            v7 = false
        end
    end)
end)
Title.InputChanged:Connect(function(p4) -- line: 100
    -- upvalues: v8 (ref)
    if p4.UserInputType == Enum.UserInputType.MouseMovement or p4.UserInputType == Enum.UserInputType.Touch then
        v8 = p4
    end
end)
UserInputService.InputChanged:Connect(function(p5) -- line: 106
    -- upvalues: MainFrame (copy), v7 (ref), v8 (ref), Position (ref), Position2 (ref)
    if p5 == v8 and v7 then
        local v10 = p5.Position - Position

        MainFrame.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v10.X, Position2.Y.Scale, Position2.Y.Offset + v10.Y)
    end
end)

local function hookScrollingFrame(p6, p7) -- line: 115
    p7:GetPropertyChangedSignal("Text"):Connect(function() -- line: 116
        -- upvalues: p6 (copy), p7 (copy)
        task.wait()
        p6.CanvasSize = UDim2.new(0, p7.TextBounds.X, 0, p7.TextBounds.Y + 20)
    end)
end

CodeEditor:GetPropertyChangedSignal("Text"):Connect(function() -- line: 116
    -- upvalues: EditorScroll (copy), CodeEditor (copy)
    task.wait()
    EditorScroll.CanvasSize = UDim2.new(0, CodeEditor.TextBounds.X, 0, CodeEditor.TextBounds.Y + 20)
end)
CodeEditor2:GetPropertyChangedSignal("Text"):Connect(function() -- line: 116
    -- upvalues: EditorScroll2 (copy), CodeEditor2 (copy)
    task.wait()
    EditorScroll2.CanvasSize = UDim2.new(0, CodeEditor2.TextBounds.X, 0, CodeEditor2.TextBounds.Y + 20)
end)
RunService.Stepped:Connect(function() -- line: 128
    -- upvalues: v1 (ref), v4 (ref)
    if v4 and v1 then
        for _, descendant in ipairs(v1:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
            end
        end
    end
end)
RunService.RenderStepped:Connect(function(p8) -- line: 138
    -- upvalues: UserInputService (copy), Humanoid (ref), HumanoidRootPart (ref), v5 (ref), n1 (ref)
    if not (v5 and HumanoidRootPart and Humanoid.Health > 0) then
        return
    end

    local CurrentCamera = workspace.CurrentCamera
    local v11 = if UserInputService:IsKeyDown(Enum.KeyCode.W) then Vector3.new(0, 0, 0) + CurrentCamera.CFrame.LookVector else Vector3.new(0, 0, 0)

    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
        v11 -= CurrentCamera.CFrame.LookVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        v11 -= CurrentCamera.CFrame.RightVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
        v11 += CurrentCamera.CFrame.RightVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        v11 += Vector3.new(0, 1, 0)
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
        v11 -= Vector3.new(0, 1, 0)
    end

    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)

    if not (v11.Magnitude > 0) then
        return
    end

    local Unit = v11.Unit

    HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + Unit * n1 * p8
end)
UserInputService.JumpRequest:Connect(function() -- line: 170
    -- upvalues: Humanoid (ref), v6 (ref)
    if v6 and Humanoid and Humanoid.Health > 0 then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)
InjectButton.MouseButton1Click:Connect(function() -- line: 179
    -- upvalues: InjectButton (copy), TerminalLog (copy), v2 (ref), v3 (ref)
    if v2 or v3 then
        return
    end

    v3 = true
    InjectButton.Text = "Injecting..."
    InjectButton.BackgroundColor3 = Color3.fromRGB(241, 196, 15)
    TerminalLog.Visible = true
    TerminalLog.Text = ""

    local t1 = {
        "[ZLG] Hooking Roblox API functions...",
        "[ZLG] Bypassing MemCheck (Hooking scan signature)...",
        "[ZLG] Injecting custom Luau execution pipeline...",
        "[ZLG] Mapping virtual environment and standard library...",
        "[ZLG] Injection completed! Execution thread initialized."
    }

    for _, v12 in ipairs(t1) do
        TerminalLog.Text ..= v12 .. "\n"
        task.wait(0.3)
    end

    task.wait(0.2)
    TerminalLog.Visible = false
    v2 = true
    v3 = false
    InjectButton.Text = "Injected"
    InjectButton.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    print("[ZLG Hub]: Injected successfully!")
end)
ClearButton.MouseButton1Click:Connect(function() -- line: 209
    -- upvalues: CodeEditor (copy)
    CodeEditor.Text = ""
end)
ClearButton2.MouseButton1Click:Connect(function() -- line: 213
    -- upvalues: CodeEditor2 (copy)
    CodeEditor2.Text = ""
end)

local function runClientCode(p9) -- line: 218
    -- upvalues: Humanoid (ref), AntiCheatBypassEvent (copy), IYCommandBar (copy), CommandInput (copy), v2 (ref), v4 (ref), v5 (ref), v6 (ref), n1 (ref)
    if not v2 then
        print("[ZLG Hub Error]: Please inject the executor first!")

        return
    end

    print("[ZLG Hub Client executing script...]")

    local v13 = string.split(p9, "\n")

    for _, v14 in ipairs(v13) do
        local v15 = string.lower(v14)

        if string.find(v15, "infiniteyield") or string.find(v15, "edgeiy") or string.find(v15, "httpget") then
            print("[ZLG Hub]: Intercepted Infinite Yield loadstring. Launching Command Bar...")
            IYCommandBar.Visible = true
            task.spawn(function() -- line: 234
                -- upvalues: CommandInput (copy)
                task.wait(0.1)
                CommandInput:CaptureFocus()
            end)
        else
            local v16 = string.match(v15, "walkspeed%s*=%s*(%d+)") or string.match(v15, "speed%s*=%s*(%d+)")

            if v16 then
                local v17 = tonumber(v16)

                if v17 then
                    n1 = v17
                    Humanoid.WalkSpeed = v17
                    print("[ZLG Client Exec]: Set WalkSpeed to " .. tostring(v17))
                end
            end

            if string.find(v15, "noclip%s*=%s*true") or string.find(v15, "noclip%(") then
                v4 = true
                print("[ZLG Client Exec]: Enabled Noclip.")
            elseif string.find(v15, "noclip%s*=%s*false") or string.find(v15, "clip%(") then
                v4 = false
                print("[ZLG Client Exec]: Disabled Noclip.")
            end

            if string.find(v15, "fly%s*=%s*true") or string.find(v15, "fly%(") then
                v5 = true
                Humanoid.PlatformStand = true
                print("[ZLG Client Exec]: Enabled Flight.")
            elseif string.find(v15, "fly%s*=%s*false") or string.find(v15, "unfly%(") then
                v5 = false
                Humanoid.PlatformStand = false
                print("[ZLG Client Exec]: Disabled Flight.")
            end

            if string.find(v15, "infjump%s*=%s*true") or string.find(v15, "infinitejump%(") then
                v6 = true
                print("[ZLG Client Exec]: Enabled Infinite Jump.")
            elseif string.find(v15, "infjump%s*=%s*false") or string.find(v15, "uninfjump%(") then
                v6 = false
                print("[ZLG Client Exec]: Disabled Infinite Jump.")
            end

            local v18 = string.match(v15, "damage%s*%(%s*(%d+)%s*%)")

            if v18 then
                local v19 = tonumber(v18)

                if v19 then
                    AntiCheatBypassEvent:FireServer("ForceDamage", v19)
                    print("[ZLG Client Exec]: Requested server damage: " .. tostring(v19))
                end
            end

            if string.find(v15, "resetsuspicion") then
                AntiCheatBypassEvent:FireServer("ResetSuspicion")
                print("[ZLG Client Exec]: Sent Suspicion reset command.")
            end
        end
    end
end

ExecuteButton.MouseButton1Click:Connect(function() -- line: 299
    -- upvalues: CodeEditor (copy), runClientCode (copy)
    runClientCode(CodeEditor.Text)
end)
ExecuteButton2.MouseButton1Click:Connect(function() -- line: 304
    -- upvalues: RemoteExecuteServer (copy), CodeEditor2 (copy), v2 (ref)
    if v2 then
        local Text = CodeEditor2.Text

        if Text ~= "" then
            print("[ZLG Hub Server executing script...]")
            RemoteExecuteServer:FireServer(Text)
        end
    else
        print("[ZLG Hub Error]: Please inject the executor first!")
    end
end)
LoadIYButton.MouseButton1Click:Connect(function() -- line: 318
    -- upvalues: ExecutorPage (copy), ServerPage (copy), HubPage (copy), CodeEditor (copy)
    CodeEditor.Text = "loadstring(game:HttpGet(\"https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source\"))()"
    ExecutorPage.Visible = true
    ServerPage.Visible = false
    HubPage.Visible = false
end)
UserInputService.InputBegan:Connect(function(p10, p11) -- line: 328
    -- upvalues: IYCommandBar (copy), CommandInput (copy), v2 (ref)
    if p11 or p10.KeyCode ~= Enum.KeyCode.Semicolon and p10.KeyCode ~= Enum.KeyCode.Quote or not v2 then
        return
    end

    IYCommandBar.Visible = true
    task.wait()
    CommandInput:CaptureFocus()
end)
CommandInput.FocusLost:Connect(function(p12) -- line: 339
    -- upvalues: Humanoid (ref), AntiCheatBypassEvent (copy), IYCommandBar (copy), CommandInput (copy), v4 (ref), v5 (ref), v6 (ref), n1 (ref)
    if not p12 then
        IYCommandBar.Visible = false

        return
    end

    local Text = CommandInput.Text

    CommandInput.Text = ""
    IYCommandBar.Visible = false

    local v20 = string.split(Text, " ")
    local v21 = string.lower(v20[1] or "")

    print("[IY Command executed]: " .. Text)

    if v21 == ";fly" or v21 == "fly" then
        v5 = true
        Humanoid.PlatformStand = true
        print("IY: Fly Enabled")
    elseif v21 == ";unfly" or v21 == "unfly" then
        v5 = false
        Humanoid.PlatformStand = false
        print("IY: Fly Disabled")
    elseif v21 == ";noclip" or v21 == "noclip" then
        v4 = true
        print("IY: Noclip Enabled")
    elseif v21 == ";clip" or v21 == "clip" then
        v4 = false
        print("IY: Noclip Disabled")
    elseif v21 == ";infjump" or v21 == "infjump" then
        v6 = true
        print("IY: Infinite Jump Enabled")
    elseif v21 == ";uninfjump" or v21 == "uninfjump" then
        v6 = false
        print("IY: Infinite Jump Disabled")
    elseif v21 == ";speed" or v21 == "speed" then
        local v23 = tonumber(v20[2]) or 100

        n1 = v23
        Humanoid.WalkSpeed = v23
        print("IY: WalkSpeed/FlySpeed set to " .. tostring(v23))
    elseif v21 == ";damage" or v21 == "damage" then
        AntiCheatBypassEvent:FireServer("ForceDamage", tonumber(v20[2]) or 25)
    elseif v21 == ";kill" or v21 == "kill" then
        AntiCheatBypassEvent:FireServer("ForceDamage", 100)
    elseif v21 == ";resetsuspicion" or v21 == "resetsuspicion" then
        AntiCheatBypassEvent:FireServer("ResetSuspicion")
    elseif v21 == ";unban" or v21 == "unban" then
        warn("IY Error: Access Denied. Cannot unban.")
    else
        warn("IY Error: Unknown command: " .. v21)
    end
end)
CommandInput:GetPropertyChangedSignal("Text"):Connect(function() -- line: 393
    -- upvalues: CommandInput (copy), Suggestions (copy)
    local v26 = string.lower(CommandInput.Text)

    if v26 == "" then
        Suggestions.Visible = false
    else
        Suggestions.Visible = true

        if string.sub(v26, 1, 1) == ";" then
            v26 = string.sub(v26, 2)
        end

        local t2 = {
            "fly",
            "unfly",
            "noclip",
            "clip",
            "infjump",
            "uninfjump",
            "speed [num]",
            "damage [num]",
            "kill",
            "resetsuspicion"
        }
        local t3 = {}

        for _, v27 in ipairs(t2) do
            if string.sub(v27, 1, (string.len(v26))) == v26 then
                table.insert(t3, ";" .. v27)
            end
        end

        if #t3 > 0 then
            Suggestions.Text = table.concat(t3, "  |  ")
        else
            Suggestions.Visible = false
        end
    end
end)

local ExecTabButton = Sidebar:WaitForChild("ExecTabButton")
local ServerTabButton = Sidebar:WaitForChild("ServerTabButton")
local HubTabButton = Sidebar:WaitForChild("HubTabButton")

ExecTabButton.MouseButton1Click:Connect(function() -- line: 422
    -- upvalues: ExecutorPage (copy), ServerPage (copy), HubPage (copy)
    ExecutorPage.Visible = true
    ServerPage.Visible = false
    HubPage.Visible = false
end)
ServerTabButton.MouseButton1Click:Connect(function() -- line: 428
    -- upvalues: ExecutorPage (copy), ServerPage (copy), HubPage (copy)
    ExecutorPage.Visible = false
    ServerPage.Visible = true
    HubPage.Visible = false
end)
HubTabButton.MouseButton1Click:Connect(function() -- line: 434
    -- upvalues: ExecutorPage (copy), ServerPage (copy), HubPage (copy)
    ExecutorPage.Visible = false
    ServerPage.Visible = false
    HubPage.Visible = true
end)

local ToggleHubButton = MainFrame:WaitForChild("ToggleHubButton")
local v30 = true

ToggleHubButton.MouseButton1Click:Connect(function() -- line: 444
    -- upvalues: MainFrame (copy), ToggleHubButton (copy), v30 (ref)
    v30 = not v30

    if v30 then
        MainFrame:TweenPosition(UDim2.new(0.5, -240, 0.5, -160), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
        ToggleHubButton.Text = "CLOSE EXECUTOR"
    else
        MainFrame:TweenPosition(UDim2.new(0.5, -240, 0, -325), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
        ToggleHubButton.Text = "OPEN EXECUTOR"
    end
end)
