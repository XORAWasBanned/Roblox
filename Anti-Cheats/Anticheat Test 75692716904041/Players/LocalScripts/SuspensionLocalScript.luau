-- Path: Players.lIllIllIIllIllIlIII.PlayerGui.SuspensionGui.SuspensionLocalScript
-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local Card = Parent:WaitForChild("Frame"):WaitForChild("Card")
local v1 = Card:FindFirstChild("UserIdValue", true)
local v2 = Card:FindFirstChild("UsernameValue", true)
local v3 = Card:FindFirstChild("CaseIdValue", true)
local v4 = Card:FindFirstChild("CaseFooterValue", true)

ReplicatedStorage:WaitForChild("AntiCheatNetwork"):WaitForChild("RemoteSuspension").OnClientEvent:Connect(function(p1, p2) -- line: 23
    -- upvalues: Lighting (copy), StarterGui (copy), LocalPlayer (copy), Parent (copy), Card (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy)
    v1.Text = tostring(LocalPlayer.UserId)
    v2.Text = LocalPlayer.Name
    v3.Text = "#" .. tostring(p1)
    v4.Text = "*Automated security enforcement • Case #" .. tostring(p1) .. "*"

    local v5 = Card:FindFirstChild("ViolationValue", true)

    if v5 then
        v5.Text = "Rule 1.1 — Exploiting, cheating, or using unauthorized third-party software (" .. tostring(p2 or "Exploit Detected") .. ")"
    end

    Parent.Enabled = true

    local BlurEffect = Instance.new("BlurEffect")

    BlurEffect.Size = 24
    BlurEffect.Name = "AntiCheatBlur"
    BlurEffect.Parent = Lighting

    local function v7() -- line: 45
        -- upvalues: StarterGui (copy)
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
    end

    pcall(v7)
    task.spawn(function() -- line: 50
        -- upvalues: LocalPlayer (copy)
        local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
        local v8 = PlayerScripts and PlayerScripts:WaitForChild("PlayerModule", 2)

        if not v8 then
            return
        end

        local _require = require
        local ok, result = pcall(_require, v8)

        if ok and result then
            local Controls = result:GetControls()

            if Controls and Controls.Disable then
                Controls:Disable()
            end
        end
    end)
end)
