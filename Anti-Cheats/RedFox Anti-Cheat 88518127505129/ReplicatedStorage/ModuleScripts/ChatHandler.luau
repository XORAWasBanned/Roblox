-- Path: ReplicatedStorage.HDAdminHDClient.Modules.ChatHandler
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain

task.defer(function() -- line: 25
    -- upvalues: HDAdminMain (copy)
    if not HDAdminMain.player.Character then
        HDAdminMain.player.CharacterAdded:Wait()
    end

    task.wait(1)

    local TextChatService = game:GetService("TextChatService")
    local TextChatCommand = Instance.new("TextChatCommand")

    TextChatCommand.PrimaryAlias = "/zzz"
    TextChatCommand.Enabled = true
    TextChatCommand.AutocompleteVisible = true
    TextChatCommand.Name = "FixChat"
    TextChatCommand.Parent = TextChatService
    task.delay(0.25, function() -- line: 35
        -- upvalues: TextChatCommand (copy)
        TextChatCommand.Enabled = false
        TextChatCommand.AutocompleteVisible = false
        task.wait(0.25)
        TextChatCommand:Destroy()
    end)
end)

local TextChatService = HDAdminMain.TextChatService

local function bindToEvent(p1) -- line: 45
    -- upvalues: HDAdminMain (copy), TextChatService (copy)
    TextChatService[p1]:Connect(function(p2) -- line: 46
        -- upvalues: HDAdminMain (copy)
        local TextSource = p2.TextSource
        local v1 = TextSource and HDAdminMain.players:FindFirstChild(TextSource.Name)

        if not (v1 and v1:GetAttribute("HDChatConfigEnabled")) then
            return
        end

        local function escapeRich(p3) -- line: 56
            return tostring(p3):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
        end

        local ChatTag = v1:GetAttribute("ChatTag")
        local ChatTagColor = v1:GetAttribute("ChatTagColor")
        local ChatName = v1:GetAttribute("ChatName")
        local ChatNameColor = v1:GetAttribute("ChatNameColor")

        if p2.TextSource then
            local v2 = ChatTag and ("[%*]"):format((escapeRich(ChatTag)))

            if v2 and ChatTagColor then
                v2 = ("<font color='#%*'>%*</font>"):format(ChatTagColor:ToHex(), v2)
            end

            local v3 = ("%*:"):format(if ChatName then ("%* (@%*)"):format(escapeRich(ChatName), v1.Name) else v1.DisplayName)

            if v3 and ChatNameColor then
                v3 = ("<font color='#%*'>%*</font>"):format(ChatNameColor:ToHex(), v3)
            end

            if v2 then
                v3 = v2 .. " " .. v3
            end

            local PrefixText = p2.PrefixText
            local v4 = string.match(PrefixText, "<.*>(.*)<.*>")
            local v5, v6
            local v7 = v3

            if ChatTag then
            elseif v4 then
                local v8, v9 = string.find(string.reverse(PrefixText), string.reverse(v4))
                local v10 = string.len(PrefixText) - v9 + 1
                local v11 = string.len(PrefixText) - v8 + 1

                if v10 and v11 then
                    v5 = string.sub(PrefixText, 1, v10 - 1)

                    local v13 = string.match(v5, "<.*>(.*)<.*>")

                    v6 = string.sub(PrefixText, v11 + 1)

                    if v13 then
                        v5 ..= " "
                    end

                    v7 = v5 .. v3 .. v6
                end
            end

            p2.PrefixText = v7
        end

        return p2
    end)
end

TextChatService.SendingMessage:Connect(function(p4) -- line: 46
    -- upvalues: HDAdminMain (copy)
    local TextSource = p4.TextSource
    local v15 = TextSource and HDAdminMain.players:FindFirstChild(TextSource.Name)

    if not (v15 and v15:GetAttribute("HDChatConfigEnabled")) then
        return
    end

    local function escapeRich(p5) -- line: 56
        return tostring(p5):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
    end

    local ChatTag = v15:GetAttribute("ChatTag")
    local ChatTagColor = v15:GetAttribute("ChatTagColor")
    local ChatName = v15:GetAttribute("ChatName")
    local ChatNameColor = v15:GetAttribute("ChatNameColor")

    if p4.TextSource then
        local v16 = ChatTag and ("[%*]"):format((escapeRich(ChatTag)))

        if v16 and ChatTagColor then
            v16 = ("<font color='#%*'>%*</font>"):format(ChatTagColor:ToHex(), v16)
        end

        local v17 = ("%*:"):format(if ChatName then ("%* (@%*)"):format(escapeRich(ChatName), v15.Name) else v15.DisplayName)

        if v17 and ChatNameColor then
            v17 = ("<font color='#%*'>%*</font>"):format(ChatNameColor:ToHex(), v17)
        end

        if v16 then
            v17 = v16 .. " " .. v17
        end

        local PrefixText = p4.PrefixText
        local v18 = string.match(PrefixText, "<.*>(.*)<.*>")
        local v19, v20
        local v21 = v17

        if ChatTag then
        elseif v18 then
            local v22, v23 = string.find(string.reverse(PrefixText), string.reverse(v18))
            local v24 = string.len(PrefixText) - v23 + 1
            local v25 = string.len(PrefixText) - v22 + 1

            if v24 and v25 then
                v19 = string.sub(PrefixText, 1, v24 - 1)

                local v27 = string.match(v19, "<.*>(.*)<.*>")

                v20 = string.sub(PrefixText, v25 + 1)

                if v27 then
                    v19 ..= " "
                end

                v21 = v19 .. v17 .. v20
            end
        end

        p4.PrefixText = v21
    end

    return p4
end)
TextChatService.MessageReceived:Connect(function(p6) -- line: 46
    -- upvalues: HDAdminMain (copy)
    local TextSource = p6.TextSource
    local v29 = TextSource and HDAdminMain.players:FindFirstChild(TextSource.Name)

    if not (v29 and v29:GetAttribute("HDChatConfigEnabled")) then
        return
    end

    local function escapeRich(p7) -- line: 56
        return tostring(p7):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
    end

    local ChatTag = v29:GetAttribute("ChatTag")
    local ChatTagColor = v29:GetAttribute("ChatTagColor")
    local ChatName = v29:GetAttribute("ChatName")
    local ChatNameColor = v29:GetAttribute("ChatNameColor")

    if p6.TextSource then
        local v30 = ChatTag and ("[%*]"):format((escapeRich(ChatTag)))

        if v30 and ChatTagColor then
            v30 = ("<font color='#%*'>%*</font>"):format(ChatTagColor:ToHex(), v30)
        end

        local v31 = ("%*:"):format(if ChatName then ("%* (@%*)"):format(escapeRich(ChatName), v29.Name) else v29.DisplayName)

        if v31 and ChatNameColor then
            v31 = ("<font color='#%*'>%*</font>"):format(ChatNameColor:ToHex(), v31)
        end

        if v30 then
            v31 = v30 .. " " .. v31
        end

        local PrefixText = p6.PrefixText
        local v32 = string.match(PrefixText, "<.*>(.*)<.*>")
        local v33, v34
        local v35 = v31

        if ChatTag then
        elseif v32 then
            local v36, v37 = string.find(string.reverse(PrefixText), string.reverse(v32))
            local v38 = string.len(PrefixText) - v37 + 1
            local v39 = string.len(PrefixText) - v36 + 1

            if v38 and v39 then
                v33 = string.sub(PrefixText, 1, v38 - 1)

                local v41 = string.match(v33, "<.*>(.*)<.*>")

                v34 = string.sub(PrefixText, v39 + 1)

                if v41 then
                    v33 ..= " "
                end

                v35 = v33 .. v31 .. v34
            end
        end

        p6.PrefixText = v35
    end

    return p6
end)

local t2 = {}

local function createChatCommand(p8) -- line: 107
    -- upvalues: TextChatService (copy), t2 (copy)
    if t2[p8] then
        return
    end

    t2[p8] = true

    local TextChatCommand = Instance.new("TextChatCommand")

    TextChatCommand.AutocompleteVisible = true
    TextChatCommand.Enabled = true
    TextChatCommand.PrimaryAlias = p8
    TextChatCommand.Parent = TextChatService
end

function t1.GenerateChatCommands(_) -- line: 118
    -- upvalues: HDAdminMain (copy), TextChatService (copy), t2 (copy)
    for _, v43 in pairs(HDAdminMain.infoOnAllCommands.ChatCommands) do
        if not t2[v43] then
            t2[v43] = true

            local TextChatCommand = Instance.new("TextChatCommand")

            TextChatCommand.AutocompleteVisible = true
            TextChatCommand.Enabled = true
            TextChatCommand.PrimaryAlias = v43
            TextChatCommand.Parent = TextChatService
        end
    end
end

local _ = not game:GetService("RunService"):IsStudio()

function t1.DecideWelcomePrompt(_) -- line: 128
    -- upvalues: TextChatService (copy), t2 (copy)
    if not t2["/dance"] then
        t2["/dance"] = true

        local TextChatCommand = Instance.new("TextChatCommand")

        TextChatCommand.AutocompleteVisible = true
        TextChatCommand.Enabled = true
        TextChatCommand.PrimaryAlias = "/dance"
        TextChatCommand.Parent = TextChatService
    end

    if not t2["/backflip"] then
        t2["/backflip"] = true

        local TextChatCommand = Instance.new("TextChatCommand")

        TextChatCommand.AutocompleteVisible = true
        TextChatCommand.Enabled = true
        TextChatCommand.PrimaryAlias = "/backflip"
        TextChatCommand.Parent = TextChatService
    end

    if not t2["/commands"] then
        t2["/commands"] = true

        local TextChatCommand = Instance.new("TextChatCommand")

        TextChatCommand.AutocompleteVisible = true
        TextChatCommand.Enabled = true
        TextChatCommand.PrimaryAlias = "/commands"
        TextChatCommand.Parent = TextChatService
    end

    if not t2["/helicopter"] then
        t2["/helicopter"] = true

        local TextChatCommand = Instance.new("TextChatCommand")

        TextChatCommand.AutocompleteVisible = true
        TextChatCommand.Enabled = true
        TextChatCommand.PrimaryAlias = "/helicopter"
        TextChatCommand.Parent = TextChatService
    end

    if t2["/plane"] then
        return
    end

    t2["/plane"] = true

    local TextChatCommand = Instance.new("TextChatCommand")

    TextChatCommand.AutocompleteVisible = true
    TextChatCommand.Enabled = true
    TextChatCommand.PrimaryAlias = "/plane"
    TextChatCommand.Parent = TextChatService
end

return t1
