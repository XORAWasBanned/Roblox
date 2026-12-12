-- Path: ReplicatedStorage.HDAdminHDClient.Modules.ClientNetwork
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local _ = HDAdminMain.gui.CustomTopBar
local v1 = true

for _, child in pairs(HDAdminMain.signals:GetChildren()) do
    if child:IsA("RemoteEvent") then
        child.OnClientEvent:Connect(function(p1) -- line: 18
            -- upvalues: HDAdminMain (copy), v1 (ref), child (copy)
            if not HDAdminMain.initialized then
                HDAdminMain.client.Signals.Initialized.Event:Wait()
            end

            if child.Name == "ChangeStat" then
                local v2 = p1[1]
                local v3 = p1[2]

                HDAdminMain.pdata[v2] = v3
            elseif child.Name == "InsertStat" then
                local v4 = p1[1]
                local v5 = p1[2]

                table.insert(HDAdminMain.pdata[v4], v5)
            elseif child.Name == "RemoveStat" then
                local v7 = p1[1]
                local v8 = p1[2]

                for v9, v10 in pairs(HDAdminMain.pdata[v7]) do
                    if tostring(v10) == tostring(v8) then
                        table.remove(HDAdminMain.pdata[v7], v9)

                        return
                    end
                end
            elseif child.Name == "BecomeControlled" then
                local v11 = p1[1]
                local player = HDAdminMain.player
                local PlayerScripts = player.PlayerScripts
                local PlayerModule = require(PlayerScripts:WaitForChild("PlayerModule", 3))
                local v12 = PlayerModule and PlayerModule:GetControls()
                local Character = player.Character
                local Animate = Character and Character:FindFirstChild("Animate")

                if v12 then
                    if v11 then
                        if Animate then
                            Animate.Enabled = false
                        end

                        v12:Disable()
                    else
                        v12:Enable()

                        if Animate then
                            Animate.Enabled = true
                        end
                    end
                end
            elseif child.Name == "ViewPlayer" then
                local v13 = p1[1]
                local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid(v13)

                if Humanoid then
                    HDAdminMain:GetModule("cf"):SetCameraSubject(Humanoid)
                end

                local Character = HDAdminMain.player.Character
                local Animate = Character and Character:FindFirstChild("Animate")

                if Animate then
                    Animate.Enabled = false
                    task.wait()
                    Animate.Enabled = true
                end
            elseif child.Name == "SetResetButtonCallbackEnabled" then
                local StarterGui = game:GetService("StarterGui")
                local RunService = game:GetService("RunService")

                for _ = 1, 100 do
                    local SetCore = StarterGui.SetCore

                    if pcall(SetCore, StarterGui, "ResetButtonCallback", p1) then
                        return
                    end

                    RunService.Heartbeat:Wait()
                end
            elseif child.Name == "JoinGroup" then
                local v14 = p1[1]
                local v15 = p1[2]
                local GroupService = game:GetService("GroupService")

                HDAdminMain:GetModule("Notices"):Notice("Notice", HDAdminMain.hdAdminCoreName, v15)

                local function v16() -- line: 93
                    -- upvalues: v14 (copy), GroupService (copy)
                    return GroupService:PromptJoinAsync(v14)
                end

                local ok, result = pcall(v16)

                if ok and result ~= Enum.GroupMembershipStatus.None then
                    HDAdminMain.signals.JoinGroup:FireServer()
                    HDAdminMain:GetModule("Notices"):Notice("Notice", HDAdminMain.hdAdminCoreName, "Successfully joined!")
                end
            elseif child.Name == "UndoCommand" then
                HDAdminMain:GetModule("PageCommands"):UpdateRunCommandIndicator(unpack(p1))
            elseif child.Name == "ForceBubbleChat" then
                local v17 = p1[1]
                local v18 = v17 and v17.Character
                local v19 = p1[2]

                if v18 and v19 then
                    HDAdminMain.textChatService:DisplayBubble(v18, v19)
                end
            elseif child.Name == "SystemMessage" then
                HDAdminMain.textChatService:WaitForChild("TextChannels").RBXGeneral:DisplaySystemMessage(p1)
            elseif child.Name == "Notice" or child.Name == "Error" then
                HDAdminMain:GetModule("Notices"):Notice(child.Name, p1[1], p1[2], p1[3])
            elseif child.Name == "ShowPage" then
                local v20 = p1[1]
                local v21 = p1[2]

                HDAdminMain:GetModule("GUIs"):ShowSpecificPage(v20, v21, nil, nil, nil, v1)
                v1 = v1 and false
            elseif child.Name == "UpdateIceBlock" then
                local v23 = p1[1]
                local v24 = p1[2]

                if v23 and v24 then
                    v23.CFrame = v24.CFrame * CFrame.new(0, 0.8, 0)
                end
            elseif child.Name == "ShowCommands" then
                HDAdminMain:GetModule("PageCommands"):SetSearchText(p1[1])
                task.wait()
                HDAdminMain:GetModule("GUIs"):ShowSpecificPage("Commands", "Commands", p1[2], nil, p1[3])
            elseif child.Name == "ShowBannedUser" then
                HDAdminMain:GetModule("GUIs"):ShowSpecificPage("Moderation", "Banland")

                if type(p1) == "table" then
                    HDAdminMain:GetModule("cf"):ShowBannedUser(p1)
                end
            else
                if child.Name == "SetCameraSubject" then
                    HDAdminMain:GetModule("cf"):SetCameraSubject(p1)

                    return
                end

                if child.Name == "ChartsHttpNotice" then
                    if p1 == true then
                        HDAdminMain:GetModule("Notices"):Notice("Notice", HDAdminMain.hdAdminCoreName, "Your game was successfully added to the HD Admin Charts!")
                    else
                        HDAdminMain:GetModule("Notices"):Notice("Error", HDAdminMain.hdAdminCoreName, "HttpService disabled: Unable to join HD Admin Charts. Click to add.", {
                            "CallFunctionOnClick",
                            function() -- line: 151
                                -- upvalues: HDAdminMain (copy)
                                HDAdminMain:GetModule("cf"):CreateNewCommandMenu("purchase", nil, 15)
                            end
                        })
                    end

                    return
                end

                if child.Name == "Clear" then
                    HDAdminMain:GetModule("Messages"):ClearMessageContainer()

                    return
                end

                if child.Name == "ShowWarning" then
                    HDAdminMain:GetModule("cf"):ShowWarning(p1)

                    return
                end

                if child.Name == "UpdateBanland" then
                    HDAdminMain:GetModule("PageModeration"):CreateBanland()

                    return
                end

                if child.Name == "Message" then
                    HDAdminMain:GetModule("Messages"):Message(p1)

                    return
                end

                if child.Name == "Hint" then
                    HDAdminMain:GetModule("Messages"):Hint(p1)

                    return
                end

                if child.Name == "GlobalAnnouncement" then
                    HDAdminMain:GetModule("Messages"):GlobalAnnouncement(p1)

                    return
                end

                if child.Name == "SetCoreGuiEnabled" then
                    HDAdminMain.starterGui:SetCoreGuiEnabled(Enum.CoreGuiType[p1[1]], p1[2])

                    return
                end

                if child.Name == "CreateLog" then
                    HDAdminMain:GetModule("cf"):CreateNewCommandMenu(p1[1], p1[2], 5)
                elseif child.Name == "CreateAlert" then
                    HDAdminMain:GetModule("cf"):CreateNewCommandMenu("alert", p1, 8, true)
                elseif child.Name == "PromptGamepass" then
                    HDAdminMain:GetModule("cf"):PromptGamepass(HDAdminMain.player, p1)
                elseif child.Name == "UpdatePageBoostStatus" then
                    HDAdminMain:GetModule("PageBooster"):UpdateBoostStatus(p1[1], p1[2])
                elseif child.Name == "CheckOffer" then
                    if HDAdminMain.pdata.Rank < 4 or p1 then
                        HDAdminMain:GetModule("PageBooster"):CheckOffer(p1)
                    end
                else
                    if child.Name == "CreateBanMenu" then
                        HDAdminMain:GetModule("cf"):CreateNewCommandMenu("banMenu", p1, 6)

                        return
                    end

                    if child.Name == "CreateEmotesMenu" then
                        HDAdminMain:GetModule("cf"):CreateNewCommandMenu("emotes", nil, 16)

                        return
                    end

                    if child.Name == "CreatePollMenu" then
                        HDAdminMain:GetModule("cf"):CreateNewCommandMenu("pollMenu", p1, 9)
                    elseif child.Name == "CreateMenu" then
                        HDAdminMain:GetModule("cf"):CreateNewCommandMenu(p1.MenuName, p1.Data, p1.TemplateId)
                    elseif child.Name == "CreateCommandMenu" then
                        local v25 = p1[1]
                        local v26 = p1[2]
                        local v27 = p1[3]

                        HDAdminMain:GetModule("cf"):CreateNewCommandMenu(v25, v26, v27)
                    elseif child.Name == "RankChanged" then
                        HDAdminMain:GetModule("cf"):RankChangedUpdater()
                    elseif child.Name == "PlaySoundInstance" then
                        if p1 then
                            p1:Play()
                        end
                    elseif child.Name == "AddEmoteDetail" then
                        local Emotes = HDAdminMain:GetModule("cf"):GetEmotes()
                        local id = p1.id
                        local v28 = tostring(id)
                        local v29 = false

                        for _, v30 in Emotes do
                            if tostring(v30.id) == v28 then
                                v29 = true
                                break
                            end
                        end

                        if not v29 then
                            table.insert(Emotes, p1)
                        end

                        HDAdminMain:GetModule("cf"):RegisterEmoteId(id)
                    elseif child.Name == "ExecuteClientCommand" then
                        local v31 = p1[1]
                        local v32 = p1[2]
                        local v33 = p1[3]
                        local v34 = if p1[4].UnFunction then "UnFunction" else "Function"
                        local v35 = HDAdminMain:GetModule("ClientCommands")[v33]

                        if not v35 then
                            return
                        end

                        local v36 = v35[v34]

                        if v36 then
                            v36(v31, v32, v35)
                        end
                    elseif child.Name == "ReplicationEffectClientCommand" then
                        local v37 = p1[1]
                        local v38 = p1[2]
                        local v39 = p1[3]
                        local v40 = HDAdminMain:GetModule("ClientCommands")[v37]

                        if not v40 then
                            return
                        end

                        local ReplicationEffect = v40.ReplicationEffect

                        if ReplicationEffect then
                            ReplicationEffect(v38, v39, v40)
                        end
                    elseif child.Name == "ActivateClientCommand" then
                        local v41 = p1[1]
                        local v42 = p1[2]
                        local v43 = p1[3]
                        local v44 = v42 and (v42.Speed ~= 0 and v42.Speed or nil)

                        if v44 then
                            HDAdminMain.commandSpeeds[v41] = v44

                            local CommandMenufly = HDAdminMain.gui:FindFirstChild("CommandMenufly")

                            HDAdminMain:GetModule("cf"):DestroyCommandMenuFrame(CommandMenufly)
                        end

                        if HDAdminMain.commandSpeeds[v41] then
                            for v45, _ in pairs(HDAdminMain.commandSpeeds) do
                                if v45 ~= v41 then
                                    HDAdminMain:GetModule("cf"):DeactivateCommand(v45)
                                end
                            end
                        end

                        HDAdminMain.commandsAllowedToUse[v41] = true
                        HDAdminMain:GetModule("cf"):ActivateClientCommand(v41, v42)

                        local v46, v47

                        for v48, v49 in pairs(HDAdminMain.commandsWithMenus) do
                            v46 = v49[v41]

                            if v46 then
                                v47 = tonumber(v48:match("%d+"))
                                break
                            end

                            v47 = nil
                        end

                        if v46 then
                            HDAdminMain:GetModule("cf"):CreateNewCommandMenu(v41, v46, v47, nil, v43)
                        end
                    elseif child.Name == "DeactivateClientCommand" then
                        HDAdminMain:GetModule("cf"):DeactivateCommand(p1[1])
                    else
                        if child.Name == "FadeInIcon" then
                            return
                        end

                        if child.Name == "ChangeMainVariable" then
                            HDAdminMain[p1[1]] = p1
                        else
                            if child.Name ~= "BindAudioEmitter" then
                                return
                            end

                            local v50 = p1[1]
                            local v51 = p1[2]

                            if not v50 then
                                return
                            end

                            local AudioListener = Instance.new("AudioListener")

                            AudioListener.Name = "HDAudioListener"
                            AudioListener.Parent = workspace.Camera

                            local AudioDeviceOutput = Instance.new("AudioDeviceOutput")

                            AudioDeviceOutput.Parent = AudioListener

                            local Wire = Instance.new("Wire")

                            Wire.Parent = AudioDeviceOutput
                            Wire.SourceInstance = AudioListener
                            Wire.TargetInstance = AudioDeviceOutput

                            local Wire2 = Instance.new("Wire")

                            Wire2.Parent = AudioListener
                            Wire2.SourceInstance = AudioListener
                            Wire2.TargetInstance = v50

                            local v52 = false

                            local function cleanup() -- line: 336
                                -- upvalues: AudioListener (copy), v52 (ref)
                                if not v52 then
                                    v52 = true
                                    AudioListener:Destroy()
                                end
                            end

                            v50.Destroying:Once(cleanup)
                            v51:Play()
                            v51.Ended:Once(cleanup)
                        end
                    end
                end
            end
        end)
    elseif child:IsA("RemoteFunction") then
        function child.OnClientInvoke(p2) -- line: 360
            -- upvalues: HDAdminMain (copy), child (copy)
            if not HDAdminMain.initialized then
                HDAdminMain.client.Signals.Initialized.Event:Wait()
            end

            if child.Name == "GetLocalDate" then
                return os.date("*t", p2)
            end
        end
    end
end

return t1
