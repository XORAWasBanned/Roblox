-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.MainFramework
-- https://lua.expert

local _script = script
local Reference = require(_script.Reference)
local v1 = Reference.getObject()
local v2 = v1 and v1.Value

if v2 and v2 ~= _script then
    warn("Two HD Admin applications attempted to initialize. Consider deleting one.")

    return (require(game:GetService("ReplicatedStorage"):WaitForChild("HDAdminSetup")):GetMain())
end

if not v1 then
    Reference.addToReplicatedStorage()
end

local self = setmetatable({}, {
    __index = function(p1, p2) -- __index | line: 22
        local GetService = game.GetService
        local _game = game
        local v3 = p2:sub(1, 1):upper() .. p2:sub(2)
        local ok, result = pcall(GetService, _game, v3)

        if ok then
            p1[p2] = result

            return result
        end
    end
})

function self.Initialize(_, p4, p5) -- line: 33
    -- upvalues: self (copy)
    if self.alreadyInitialized then
        return
    end

    self.alreadyInitialized = true
    self.rs = game:GetService("ReplicatedStorage")
    self.ss = game:GetService("ServerStorage")
    self.sss = game:GetService("ServerScriptService")

    local function ConvertToCamelCase(p6) -- line: 51
        return string.lower((string.sub(p6, 1, 1))) .. string.sub(p6, 2)
    end

    if p4 == "Server" then
        self.mainModule = script:FindFirstAncestor("MainModule")
        self.server = self.mainModule.HDServer
        self.client = self.mainModule.HDClient
        self.workspaceFolder = Instance.new("Folder")
        self.workspaceFolder.Name = "HDAdminWorkspaceFolder"
        self.workspaceFolder.Parent = workspace

        local v5 = self.server.Assets:WaitForChild("SettingsCopy", 1000)

        if v5 then
            self.settings = require(v5)
        end

        local Settings = require(p5:FindFirstChild("Settings", true))

        if Settings then
            for v6, v7 in pairs(Settings) do
                local v8 = false

                if typeof(v7) == "table" then
                    for v9, _ in pairs(v7) do
                        v8 = tonumber(v9) == nil
                        break
                    end
                end

                if v8 then
                    local v10 = self.settings[v6]

                    if typeof(v10) ~= "table" then
                        v10 = {}
                        self.settings[v6] = v10
                    end

                    for v11, v12 in pairs(v7) do
                        v10[v11] = v12
                    end
                else
                    self.settings[v6] = v7
                end
            end
        end

        local v13 = p5:FindFirstChild("CustomFeatures", true)
        local Config = p5:FindFirstChild("Config")
        local v14

        if Config then
            local Configuration

            if v13 then
                Configuration = v13
            else
                Configuration = Instance.new("Configuration")
                Configuration.Name = "CustomFeatures"
                Configuration.Parent = p5
            end

            local Commands = Config:FindFirstChild("Commands")

            v14 = Configuration

            if Commands then
                for _, child in pairs(Commands:GetChildren()) do
                    v14 = Configuration

                    local Name = child.Name
                    local v15 = Configuration:FindFirstChild(Name)

                    if not v15 then
                        v15 = Instance.new("Folder")
                        v15.Name = Name
                        v15.Parent = Configuration
                    end

                    local Modules = v15:FindFirstChild("Modules")

                    if not Modules then
                        Modules = Instance.new("Folder")
                        Modules.Name = "Modules"
                        Modules.Parent = v15
                    end

                    local v16 = if Name == "Client" then "ClientCommands" else "Commands"
                    local clone = child:Clone()

                    clone.Name = v16
                    clone.Parent = Modules
                end
            end
        else
            v14 = v13
        end

        local function UpdateStorageWithContents(p7, p8) -- line: 135
            -- upvalues: self (copy)
            local v17 = string.lower(if p8 ~= "Client" or not p8 then "Server" else p8)
            local Name = p7.Name
            local v18 = self[v17]:FindFirstChild(Name)

            if v18 and Name ~= "client" and Name ~= "server" then
                for _, child in pairs(p7:GetChildren()) do
                    local v19 = v18:FindFirstChild(child.Name)

                    if v19 and not v19:IsA("ModuleScript") then
                        v19:Destroy()
                    end

                    local Name = child.Name
                    local v20 = Name == "ClientCommands"

                    if v19 then
                        if Name == "Commands" then
                            local ObjectValue = Instance.new("ObjectValue")

                            ObjectValue.Name = "CommandsToMerge"
                            ObjectValue.Value = child
                            ObjectValue.Parent = v19

                            if v20 then
                                child.Name = "CustomClientCommands"
                                child.Parent = v18
                            end
                        else
                            if v20 then
                                local ObjectValue = Instance.new("ObjectValue")

                                ObjectValue.Name = "CommandsToMerge"
                                ObjectValue.Value = child
                                ObjectValue.Parent = v19
                                child.Name = "CustomClientCommands"
                            end

                            child.Parent = v18
                        end
                    else
                        child.Parent = v18
                    end
                end
            end
        end

        local Core = p5 and p5:FindFirstChild("Core")

        if Core then
            local PackageLink = Core:FindFirstChildOfClass("PackageLink")
            local MainModule = Core:FindFirstChild("MainModule")

            if PackageLink and MainModule and #MainModule:GetChildren() > 0 and workspace:GetAttribute("HD") then
            end
        end

        if v14 then
            for _, child in pairs(v14:GetChildren()) do
                UpdateStorageWithContents(child)

                local Name = child.Name

                for _, child in pairs(child:GetChildren()) do
                    UpdateStorageWithContents(child, Name)
                end
            end
        end

        local t3 = {
            HDClient = self.rs,
            HDServer = self.ss
        }
        local t4 = {
            HDAdminStarterCharacter = self.starterPlayer.StarterCharacterScripts,
            HDAdminInterface = self.starterGui,
            Preload = self.replicatedFirst
        }

        local function CheckToMove(p9) -- line: 198
            -- upvalues: t3 (copy), t4 (copy)
            local Name = p9.Name
            local v21 = t3[Name] or t4[Name]

            if v21 and not v21:FindFirstChild(Name) then
                if t3[Name] then
                    p9.Name = "HDAdmin" .. Name
                    p9.Parent = v21
                elseif t4[Name] then
                    local clone = p9:Clone()

                    clone.Parent = v21

                    if clone:IsA("BaseScript") then
                        clone.Disabled = false
                    end
                end
            end
        end

        for _, child in pairs(self.mainModule:GetChildren()) do
            CheckToMove(child)

            for _, child in pairs(child:GetChildren()) do
                CheckToMove(child)

                for _, child in pairs(child:GetChildren()) do
                    CheckToMove(child)
                end
            end
        end

        local SetupQuickJoiners = self.server.Assets.SetupQuickJoiners

        for _, child in pairs(self.players:GetChildren()) do
            local clone = SetupQuickJoiners:Clone()

            clone.Parent = child.PlayerGui
            clone.Disabled = false
        end

        task.defer(function() -- line: 233
            -- upvalues: self (copy)
            local Folder = Instance.new("Folder")

            Folder.Name = "HDAdminMapBackup"
            Folder.Parent = self.ss
            self.client.Signals.Initialized.Event:Wait()

            if self.settings.AutoSaveMap == true then
                self:GetModule("cf"):SaveMap()
            end
        end)
    elseif p4 == "Client" then
        self.client = self.rs:WaitForChild("HDAdminHDClient")

        for _, _ in pairs(self.client:GetChildren()) do
        end

        self.workspaceFolder = workspace:WaitForChild("HDAdminWorkspaceFolder")
        self.player = game:GetService("Players").LocalPlayer
        self.playerGui = self.player:WaitForChild("PlayerGui")
        self.gui = self.playerGui:WaitForChild("HDAdminInterface", 1000)
        self.mainFrame = self.gui and self.gui:WaitForChild("MainFrame", 1000)
        self.templates = self.gui:WaitForChild("Templates")
        self.warnings = self.gui.MainFrame:WaitForChild("Warnings")
        self.camera = workspace.CurrentCamera
        task.wait()
        self.tablet = false

        if self.guiService:IsTenFootInterface() then
            self.device = "Console"
        elseif not self.userInputService.TouchEnabled or self.userInputService.MouseEnabled then
            self.device = "Computer"
        else
            self.device = "Mobile"
        end

        if self.gui.AbsoluteSize.Y < 1 then
            repeat
                wait()
            until self.gui.AbsoluteSize.Y > 0
        end

        if self.device == "Mobile" and math.min(self.gui.AbsoluteSize.X, self.gui.AbsoluteSize.Y) >= 650 then
            self.tablet = true
        end

        local result

        for _ = 1, 50 do
            local function v22() -- line: 285
                -- upvalues: self (copy)
                return self.client.Signals.RetrieveData:InvokeServer()
            end

            local ok

            ok, result = pcall(v22)

            if ok and result then
                break
            end

            wait(1)
        end

        for v23, v24 in pairs(result) do
            self[v23] = v24
        end
    end

    os.date("*t", os.time())
    self.hdAdminCoreName = "System"
    self.modules = {}
    self.coreFolder = self[string.lower(p4)]
    self.moduleGroup = self.coreFolder.Modules
    self.sharedModules = self.client.SharedModules
    self.signals = self.client.Signals
    self.audio = self.client.Audio

    local t5 = {}

    function self.GetModule(_, p11) -- line: 312
        -- upvalues: t5 (copy), self (copy)
        if self.modules[p11] then
            return self.modules[p11]
        end

        local t6 = {
            name = p11,
            addedSignal = Instance.new("BindableEvent")
        }

        t5[#t5 + 1] = t6
        t6.addedSignal.Event:Wait()

        return self.modules[p11]
    end

    function self.loadModule(p12) -- line: 320
        -- upvalues: t5 (copy), self (copy)
        if self.modules[p12] then
            return self.modules[p12]
        end

        local t7 = {
            name = p12,
            addedSignal = Instance.new("BindableEvent")
        }

        t5[#t5 + 1] = t7
        t7.addedSignal.Event:Wait()

        return self.modules[p12]
    end

    local t8 = {
        cf = { "ClientCoreFunctions", "SharedCoreFunctions", "ServerCoreFunctions" },
        API = { "ClientAPI", "ServerAPI", "SharedAPI" }
    }
    local t9 = {}

    for v25, v26 in pairs(t8) do
        for _, v27 in pairs(v26) do
            t9[v27] = v25
        end
    end

    local v28 = false
    local BindableEvent = Instance.new("BindableEvent")

    local function mergeComplete() -- line: 342
        -- upvalues: v28 (ref), BindableEvent (copy)
        if v28 then
            return
        end

        v28 = true
        BindableEvent:Fire()
        BindableEvent:Destroy()
    end

    task.delay(10, mergeComplete)

    local n1 = 0

    local function SetupModules(p13, p14) -- line: 351
        -- upvalues: t5 (copy), t9 (copy), v28 (ref), BindableEvent (copy), n1 (ref)
        for _, descendant in pairs(p13:GetDescendants()) do
            if descendant:IsA("ModuleScript") and descendant.Name ~= script.Name then
                n1 += 1
                task.defer(function() -- line: 355
                    -- upvalues: p14 (copy), descendant (copy), t5 (copy), t9 (copy), v28 (ref), BindableEvent (copy), n1 (ref)
                    local Name = descendant.Name
                    local v29 = t9[Name] or Name

                    local function v30() -- line: 364
                        -- upvalues: descendant (copy)
                        return require(descendant)
                    end

                    local ok, result = pcall(v30)

                    if ok then
                        if p14[v29] then
                            local v31 = p14[v29]

                            for v32, v33 in pairs(result) do
                                if tonumber(v32) then
                                    table.insert(v31, v33)
                                else
                                    v31[v32] = v33
                                end
                            end
                        else
                            local CommandsToMerge = descendant:FindFirstChild("CommandsToMerge")

                            if CommandsToMerge then
                                local v34 = descendant.Name == "Commands"
                                local t10 = {}
                                local Value = require(CommandsToMerge.Value)

                                for v35, v36 in result do
                                    local v38 = tostring(v34 and v36.Name or v35):lower()
                                    local t11 = {}

                                    if typeof(t11) == "table" then
                                        for _, v39 in t11 do
                                            t10[tostring(v39):lower()] = v36
                                        end
                                    end

                                    t10[v38] = v36
                                end

                                for v40, v41 in Value do
                                    local v42 = v34 and v41.Name or v40
                                    local v43 = t10[tostring(v42):lower()]

                                    if v43 then
                                        for v44, v45 in pairs(v41) do
                                            v43[v44] = v45
                                        end
                                    elseif v34 then
                                        table.insert(result, v41)
                                    else
                                        result[v42] = v41
                                    end
                                end
                            end

                            p14[v29] = result

                            for i = #t5, 1, -1 do
                                local v46 = t5[i]

                                if v46 and v46.name == v29 then
                                    table.remove(t5, i)
                                    v46.addedSignal:Fire()
                                end
                            end
                        end
                    else
                        warn("HD Admin Module Error | " .. descendant.Name .. " | " .. tostring(result))
                    end

                    n1 -= 1

                    if n1 ~= 0 or v28 then
                        return
                    end

                    v28 = true
                    BindableEvent:Fire()
                    BindableEvent:Destroy()
                end)
            end
        end
    end

    require(script.MainVariables):SetupMainVariables(p4)
    SetupModules(self.moduleGroup, self.modules)
    SetupModules(self.sharedModules, self.modules)

    if not v28 then
        BindableEvent.Event:Wait()
    end

    if p4 == "Server" then
        self.server.Assets:WaitForChild("HDAdminSetup").Parent = self.rs

        if not self.ownerName then
            self.ownerName = self:GetModule("cf"):GetName(self.ownerId)
        end

        self:GetModule("CommandHandler"):Setup()
        self:GetModule("LoaderHandler"):Setup()
    end

    self.initialized = true
    self.client.Signals.Initialized:Fire()
end

function self.CheckInitialized(_) -- line: 469
    -- upvalues: self (copy)
    if not self.initialized then
        script.Parent.Parent:WaitForChild("Signals"):WaitForChild("Initialized").Event:Wait()
    end

    return self
end

_G.HDAdminMain = self

return self
