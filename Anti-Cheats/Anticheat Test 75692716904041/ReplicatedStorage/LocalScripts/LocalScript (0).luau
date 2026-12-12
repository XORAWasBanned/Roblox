-- Path: ReplicatedStorage.IYAdminOld.LocalScript
-- https://lua.expert

game:GetService("RunService")

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function createESP(p1) -- line: 8
    -- upvalues: LocalPlayer (copy)
    if p1 == LocalPlayer then
        return
    end

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "ESP"
    BillboardGui.Adornee = p1.Character.Head
    BillboardGui.Size = UDim2.new(0, 100, 0, 50)
    BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
    BillboardGui.AlwaysOnTop = true

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = p1.Name
    TextLabel.TextColor3 = Color3.new(1, 0, 0)
    TextLabel.TextStrokeTransparency = 0.5
    TextLabel.TextScaled = true
    TextLabel.Parent = BillboardGui
    BillboardGui.Parent = p1.Character:FindFirstChild("Head")
end

local function removeESP(p2) -- line: 33
    if p2.Character and p2.Character:FindFirstChild("Head") then
        local ESP = p2.Character.Head:FindFirstChild("ESP")

        if ESP then
            ESP:Destroy()
        end
    end
end

Players.PlayerAdded:Connect(function(p3) -- line: 43
    -- upvalues: createESP (copy)
    p3.CharacterAdded:Connect(function(_) -- line: 44
        -- upvalues: p3 (copy), createESP (copy)
        createESP(p3)
    end)
end)
Players.PlayerRemoving:Connect(function(p5) -- line: 49
    if p5.Character and p5.Character:FindFirstChild("Head") then
        local ESP = p5.Character.Head:FindFirstChild("ESP")

        if ESP then
            ESP:Destroy()
        end
    end
end)

for _, player in ipairs(Players:GetPlayers()) do
    if player.Character then
        createESP(player)
    end

    player.CharacterAdded:Connect(function(_) -- line: 58
        -- upvalues: createESP (copy), player (copy)
        createESP(player)
    end)
end
