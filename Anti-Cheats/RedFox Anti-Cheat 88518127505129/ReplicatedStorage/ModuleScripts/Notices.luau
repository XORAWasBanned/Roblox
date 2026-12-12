-- Path: ReplicatedStorage.HDAdminHDClient.Modules.Notices
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local Notices = HDAdminMain.gui.Notices
local Template = Notices.Template
local v1 = true
local t2 = {}
local t3 = {}
local v2 = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v3 = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v4 = TweenInfo.new(0.625, Enum.EasingStyle.Back, Enum.EasingDirection.In)

local function updateNotices(_) -- line: 27
    -- upvalues: HDAdminMain (copy), Template (copy), t3 (copy), v2 (copy), v3 (copy)
    for v5, v6 in pairs(t3) do
        if not v6.Complete.Value then
            local v7 = v2
            local v8

            if v5 == 1 then
                v8 = Template.Position + UDim2.new(0, -v6.Size.X.Offset, 0, 0)
            else
                local _ = t3[v5 - 1]

                v8 = UDim2.new(v6.Position.X.Scale, v6.Position.X.Offset, v6.Position.Y.Scale, Template.Position.Y.Offset - (v5 - 1) * (Template.Size.Y.Offset * 1.07))
            end

            if v8.Y.Offset > v6.Position.Y.Offset then
                v7 = v3
            end

            if v8 then
                HDAdminMain.tweenService:Create(v6, v7, {
                    Position = v8
                }):Play()
            end
        end
    end
end

local function endNotice(p2) -- line: 48
    -- upvalues: HDAdminMain (copy), t3 (copy), v4 (copy), updateNotices (copy)
    if p2:FindFirstChild("Complete") and not p2.Complete.Value then
        p2.Complete.Value = true

        for v9, v10 in pairs(t3) do
            if v10 == p2 then
                table.remove(t3, v9)

                local v11 = HDAdminMain.tweenService:Create(p2, v4, {
                    Position = p2.Position + UDim2.new(0, p2.Size.X.Offset - 0, 0, 0)
                })

                v11:Play()
                v11.Completed:Wait()
                p2:Destroy()
            end
        end
    end

    updateNotices()
end

local function Queue() -- line: 64
    -- upvalues: HDAdminMain (copy), Notices (copy), v1 (ref), t2 (copy), t3 (copy), updateNotices (copy), endNotice (copy)
    if not v1 then
        return
    end

    v1 = false

    repeat
        wait()

        if #t2 > 0 then
            local v12 = t2[1]
            local CustomAudio = v12:GetAttribute("CustomAudio")

            v12.Parent = Notices

            if CustomAudio then
                HDAdminMain.audio[CustomAudio]:Play()
            elseif v12.NoticeType.Value == "Error" then
                HDAdminMain.audio.Error:Play()
            else
                HDAdminMain.audio.Notice:Play()
            end

            table.insert(t3, 1, v12)

            if v12.Countdown.Value < 900 then
                spawn(function() -- line: 82
                    -- upvalues: v12 (copy), endNotice (copy)
                    if v12.Countdown.Value > 0 then
                        local v13 = os.time()

                        repeat
                            wait()
                        until os.time() ~= v13

                        local Text = v12.Desc.Text

                        for i = 1, v12.Countdown.Value do
                            if not v12:FindFirstChild("Desc") or v12.Desc.Text == "Teleporting..." then
                                break
                            end

                            v12.Desc.Text = Text .. " (" .. v12.Countdown.Value + 1 - i .. ")"
                            wait(1)
                        end
                    else
                        local v14 = tick()

                        repeat
                            wait(0.1)
                        until tick() - v14 >= 7
                    end

                    endNotice(v12)
                end)
            end

            updateNotices(true)
            wait(0.5)
            table.remove(t2, 1)
        end
    until #t2 < 1

    v1 = true
end

function t1.Notice(_, p4, p5, p6, p7) -- line: 114
    -- upvalues: HDAdminMain (copy), Template (copy), t2 (copy), endNotice (copy), Queue (copy)
    if not HDAdminMain.pdata or not HDAdminMain.pdata.SetupData then
        repeat
            wait(0.1)
        until HDAdminMain.pdata and HDAdminMain.pdata.SetupData
    end

    if HDAdminMain.settings.DisableAllNotices ~= true then
        task.defer(function() -- line: 119
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p7 (copy), HDAdminMain (copy), Template (copy), t2 (copy), endNotice (copy), Queue (copy)
            local MainFrame = HDAdminMain.gui:FindFirstChild("MainFrame")

            if not MainFrame then
                return
            end

            local v15 = MainFrame.AbsoluteSize.X * 0.75
            local AbsoluteSize = Template.AbsoluteSize
            local v16 = v15 * (AbsoluteSize.Y / AbsoluteSize.X)
            local v17 = v16 / 6

            Template.Position = UDim2.new(1, 0, 1, -v16)
            Template.Size = UDim2.new(0, v15, 0, v16)
            Template.Title.TextSize = v17
            Template.Desc.UITextSizeConstraint.MaxTextSize = v17
            Template.Desc.TextSize = v17

            local clone = Template:Clone()

            clone.Visible = true
            clone.Title.Text = p5
            clone.Desc.Text = p6
            clone.NoticeType.Value = p4

            if type(p7) == "table" then
                local v18 = true

                local function checkDe() -- line: 147
                    -- upvalues: v18 (ref)
                    if v18 then
                        v18 = false

                        return true
                    end
                end

                local v19 = p7[1]

                if v19 == "ShowSpecificPage" then
                    clone.Countdown.Value = 20
                    clone.TextButton.MouseButton1Down:Connect(function() -- line: 156
                        -- upvalues: clone (copy), v18 (ref), p7 (copy), HDAdminMain (copy), endNotice (copy)
                        local v20

                        if v18 then
                            v18 = false
                            v20 = true
                        end

                        if v20 then
                            HDAdminMain:GetModule("GUIs"):ShowSpecificPage(p7[2], p7[3])
                            endNotice(clone)
                        end
                    end)
                elseif v19 == "OpenCommands" then
                    local v21 = p7[2]

                    clone.TextButton.MouseButton1Down:Connect(function() -- line: 164
                        -- upvalues: clone (copy), v21 (copy), HDAdminMain (copy), endNotice (copy)
                        HDAdminMain:GetModule("GUIs"):ShowSpecificPage("Commands", "Commands", true)
                        HDAdminMain:GetModule("PageCommands"):SetSearchText(v21)
                        endNotice(clone)
                    end)
                elseif v19 == "Teleport" then
                    clone.Countdown.Value = 25
                    clone.TextButton.MouseButton1Down:Connect(function() -- line: 172
                        -- upvalues: clone (copy), v18 (ref), p7 (copy), HDAdminMain (copy)
                        local v22

                        if v18 then
                            v18 = false
                            v22 = true
                        end

                        if v22 then
                            HDAdminMain.teleportService:Teleport(p7[2])
                            clone.Desc.Text = "Teleporting..."
                        end
                    end)
                elseif v19 == "PM" then
                    clone.Countdown.Value = 999
                    clone.TextButton.MouseButton1Down:Connect(function() -- line: 179
                        -- upvalues: clone (copy), v18 (ref), p7 (copy), HDAdminMain (copy), endNotice (copy)
                        local v23

                        if v18 then
                            v18 = false
                            v23 = true
                        end

                        if v23 then
                            HDAdminMain:GetModule("cf"):CreateNewCommandMenu("privateMessage", {
                                p7[2],
                                p7[3]
                            }, 4)
                            endNotice(clone)
                        end
                    end)
                elseif v19 == "CallFunctionOnClick" then
                    local v24 = p7[2]

                    if v24 then
                        clone.TextButton.MouseButton1Down:Connect(function() -- line: 187
                            -- upvalues: clone (copy), v18 (ref), v24 (copy), endNotice (copy)
                            local v25

                            if v18 then
                                v18 = false
                                v25 = true
                            end

                            if v25 then
                                v24()
                                endNotice(clone)
                            end
                        end)
                    end
                elseif v19 == "CallFunctionSpecialOnClick" then
                    local v26 = p7[2]

                    clone:SetAttribute("CustomAudio", "Prompt")

                    if v26 then
                        clone.Countdown.Value = 60
                        clone.TextButton.MouseButton1Down:Connect(function() -- line: 198
                            -- upvalues: clone (copy), v18 (ref), v26 (copy), endNotice (copy)
                            local v27

                            if v18 then
                                v18 = false
                                v27 = true
                            end

                            if v27 then
                                v26()
                                endNotice(clone)
                            end
                        end)
                    end
                elseif v19 == "CallFunctionWithTime" then
                    local v28 = p7[2]
                    local v29 = p7[3]

                    clone:SetAttribute("CustomAudio", "Prompt")
                    clone.Countdown.Value = v28

                    if v29 then
                        clone.TextButton.MouseButton1Down:Connect(function() -- line: 210
                            -- upvalues: clone (copy), v18 (ref), v29 (copy), endNotice (copy)
                            local v30

                            if v18 then
                                v18 = false
                                v30 = true
                            end

                            if v30 then
                                v29()
                                endNotice(clone)
                            end
                        end)
                    end
                end
            end

            clone.CloseX.MouseButton1Down:Connect(function() -- line: 218
                -- upvalues: clone (copy), endNotice (copy)
                endNotice(clone)
            end)
            table.insert(t2, clone)
            Queue()
        end)
    end
end

return t1
