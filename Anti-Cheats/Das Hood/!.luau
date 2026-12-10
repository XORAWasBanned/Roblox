-- Decompiled at: 7/12/2025, 7:33:15 AM

local s_ReplicatedFirst_0 = game:GetService("ReplicatedFirst")
local s_HttpService_0 = game:GetService("HttpService")
script.Name = s_HttpService_0:GenerateGUID(false)
local v1 = {}
for _, v2 in pairs(s_ReplicatedFirst_0:GetChildren()) do
    if v2:IsA("LocalScript") and v2.Name ~= "/" then
        table.insert(v1, v2)
    end;
end;
if #v1 > 0 then
    script.Name = v1[math.random(1, #v1)].Name
else
    script.Name = s_HttpService_0:GenerateGUID(false)
end;
script.Parent = Instance.new("ManualWeld")
local s_RunService_0 = game:GetService("RunService")
local v3 = tick()
local v_u_4 = {}
local s_Teams_0 = game:GetService("Teams")
local v_u_5 = false
local v_u_6 = 0 - 1
task.spawn(function() --[[ Line: 38 ]]
    --[[ Upvalues: (ref 1): v_u_6, (ref 2): v_u_5, (copy 3): s_Teams_0, (copy 4): v_u_4 ]]
    repeat
        v_u_6 = v_u_6 + 1
        v_u_5 = pcall(function() --[[ Line: 41 ]]
            --[[ Upvalues: (ref 1): s_Teams_0, (ref 2): v_u_4 ]]
            s_Teams_0.DONE_LOADING:Destroy()
            local v7 = s_Teams_0:FindFirstChildOfClass("Folder")
            for _, v8 in pairs(v7:GetChildren()) do
                v_u_4[v8.Name] = v8.Value
            end;
            v7:Destroy()
        end)
        task.wait()
    until v_u_5;
end)
local v_u_9 = v_u_5
repeat
    v_u_6 = v_u_6 + 1
    local v17 = pcall(function() --[[ Line: 55 ]]
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer
        math.randomseed(os.time() + math.random(1, 508541))
        local function f_generateRandomName(p10) --[[ Name: generateRandomName ]] --[[ Line: 59 ]]
            math.randomseed(os.time() + math.random(1, 508541))
            local v11 = {
                "A",
                "B",
                "C",
                "D",
                "E",
                "F",
                "G",
                "H",
                "I",
                "J",
                "K",
                "L",
                "M",
                "N",
                "O",
                "P",
                "Q",
                "R",
                "S",
                "T",
                "U",
                "V",
                "W",
                "X",
                "Y",
                "Z",
                "a",
                "b",
                "c",
                "d",
                "e",
                "f",
                "g",
                "h",
                "i",
                "j",
                "k",
                "l",
                "m",
                "n",
                "o",
                "p",
                "q",
                "r",
                "s",
                "t",
                "u",
                "v",
                "w",
                "x",
                "y",
                "z",
                "0",
                "1",
                "2",
                "3",
                "4",
                "5",
                "6",
                "7",
                "8",
                "9",
                "\202\172",
                "\210\137",
                "\207\136",
                "\206\182",
                "\206\158",
                "\208\150",
                "\207\134",
                "\226\136\130",
                "\226\132\166",
                "\206\168",
                "\206\169",
                "\226\130\191",
                "\226\130\170",
                "\226\128\160",
                "\226\128\161",
                "\194\181",
                "\206\187",
                "\197\147",
                "\194\165",
                "\206\178",
                "\226\130\172",
                "\226\130\180",
                "\226\130\176",
                "\226\133\139",
                "\226\138\151"
            }
            local v12 = ""
            for _ = 1, p10 do
                v12 = v12 .. v11[math.random(1, #v11)]
            end;
            return v12;
        end;
        local v_u_13 = { game.Players, workspace, game.ReplicatedFirst }
        task.spawn(function() --[[ Line: 84 ]]
            --[[ Upvalues: (copy 1): v_u_13, (copy 2): f_generateRandomName ]]
            wait(3)
            for _, v_u_14 in pairs(v_u_13) do
                pcall(function() --[[ Line: 87 ]]
                    --[[ Upvalues: (copy 1): v_u_14, (ref 2): f_generateRandomName ]]
                    task.spawn(function() --[[ Line: 88 ]]
                        --[[ Upvalues: (ref 1): v_u_14, (ref 2): f_generateRandomName ]]
                        while wait(5) do
                            v_u_14.Name = f_generateRandomName(math.random(50, 100))
                        end;
                    end)
                end)
            end;
        end)
        local v_u_15 = {
            "137842439297855",
            "1204397029",
            "2764171053",
            "1352543873"
        }
        game:GetService("ContentProvider"):PreloadAsync({ (game:GetService("CoreGui")) }, function(p16, _) --[[ Line: 101 ]]
            --[[ Upvalues: (copy 1): v_u_15, (copy 2): l_LocalPlayer_0 ]]
            if table.find(v_u_15, (p16:gsub("rbxassetid://", ""):gsub("http://www.roblox.com/asset/?id=", ""))) then
                l_LocalPlayer_0:Kick(" ")
            end;
        end)
    end)
    local v_u_18 = 0
    local l_LocalPlayer_1 = game:GetService("Players").LocalPlayer
    task.spawn(function() --[[ Line: 115 ]]
        --[[ Upvalues: (ref 1): v_u_18 ]]
        while true do
            repeat
                task.wait(10)
            until v_u_18 > 0;
            v_u_18 = v_u_18 - 1
        end;
    end)
    task.spawn(function() --[[ Line: 124 ]]
        --[[ Upvalues: (ref 1): v_u_18, (copy 2): s_RunService_0, (copy 3): l_LocalPlayer_1 ]]
        local function f_DoWarningStuff() --[[ Name: DoWarningStuff ]] --[[ Line: 125 ]]
            --[[ Upvalues: (ref 1): v_u_18, (ref 2): s_RunService_0 ]]
            v_u_18 = v_u_18 + 1
            if s_RunService_0:IsStudio() then
                warn("[ANTICHEAT] Framework is missing or disabled. Warning #" .. v_u_18)
            end;
            if v_u_18 <= 20 then
                return false;
            end;
            local v19 = game:GetService("ReplicatedStorage"):FindFirstChild("MainEvent")
            if v19 and v19:IsA("RemoteEvent") then
                v19:FireServer("96f20d82036c9eda563fdbf638a7732e18ff7293139ed239a6ff642299e37e4b")
            end;
            return true;
        end;
        repeat
            task.wait()
        until game:IsLoaded();
        task.wait(3)
        while true do
            local v_u_20 = true
            task.wait(5)
            pcall(function() --[[ Line: 151 ]]
                --[[ Upvalues: (ref 1): l_LocalPlayer_1, (ref 2): v_u_20 ]]
                if l_LocalPlayer_1.Character and l_LocalPlayer_1.Character:FindFirstChildOfClass("ForceField") then
                    v_u_20 = false
                end;
            end)
            if not v_u_20 then
                return;
            end;
            local v21 = l_LocalPlayer_1:FindFirstChild("PlayerGui")
            if v21 then
                v21 = l_LocalPlayer_1.PlayerGui:FindFirstChild("Framework")
            end;
            if v21 then
                if not v21.Enabled and (not v21:GetAttribute("idkwhattoputatplol") and f_DoWarningStuff()) then
                    break;
                end;
            elseif f_DoWarningStuff() then
                break;
            end;
        end;
    end)
    task.spawn(function() --[[ Line: 179 ]]
        if not game:IsLoaded() then
            game.Loaded:Wait()
        end;
        task.wait(3)
        local v22 = tostring(math.random())
        local s_Chat_0 = game:GetService("Chat")
        Instance.new("BoolValue", s_Chat_0).Name = v22
        local v_u_23 = false
        game:GetService("ReplicatedStorage"):WaitForChild("MainEvent").OnClientEvent:Connect(function(p24) --[[ Line: 190 ]]
            --[[ Upvalues: (ref 1): v_u_23 ]]
            if p24 == "AUTHORIZE_DEX_PLAYER_6142317127197240812078712960481" then
                v_u_23 = true
            end;
        end)
        local v25 = setmetatable({}, {
            ["__mode"] = "v"
        })
        local v26 = v_u_23
        while task.wait() do
            v25[1] = {}
            v25[2] = s_Chat_0:FindFirstChild(v22)
            while v25[1] ~= nil do
                v25[3] = string.rep("ab", 2048)
                v25[3] = nil
                task.wait(0.05)
            end;
            if v25[2] ~= nil and not v26 then
                local v27 = game:GetService("ReplicatedStorage"):FindFirstChild("MainEvent")
                if v27 and v27:IsA("RemoteEvent") then
                    v27:FireServer("b683de94dcc3dee98f2883068d3265b099f0780274daf82ce52639b05b757b32")
                end;
                break;
            end;
        end;
    end)
    task.wait(0.1)
until v17;
local v_u_28 = 0
local function f_CompareShootingCooldowns(p_u_29, p30, p31) --[[ Name: CompareShootingCooldowns ]] --[[ Line: 219 ]]
    --[[ Upvalues: (copy 1): v_u_4, (ref 2): v_u_28, (copy 3): s_RunService_0 ]]
    if v_u_4[p30] and v_u_4[p30] ~= p31.Value then
        if v_u_28 >= 3 then
            local v32 = game:GetService("ReplicatedStorage"):FindFirstChild("MainEvent")
            if v32 and v32:IsA("RemoteEvent") then
                v32:FireServer("20b989423909d3fb5479b14c35f9bdbdff737903a9c0d6de7460b178e40ea2dc")
                task.delay(5, function() --[[ Line: 229 ]]
                    --[[ Upvalues: (copy 1): p_u_29 ]]
                    if not p_u_29:GetAttribute("DETECTED") then
                        Player:Kick(" ") you are so retarded that this errors for no reason this is so tuff anti cheat. attempt to index nil with kick so tuff error!!!
                    end;
                end)
            else
                p_u_29:Kick(" ")
            end;
            if s_RunService_0:IsStudio() then
                warn("[ANTICHEAT]: Detected player for Fast Shooting, banned due to too much warnings.")
                return;
            end;
        else
            v_u_28 = v_u_28 + 1
            if s_RunService_0:IsStudio() then
                warn("[ANTICHEAT]: Detected player for Fast Shooting, added a warning.")
            end;
        end;
    end;
end;
task.spawn(function() --[[ Line: 252 ]]
    --[[ Upvalues: (ref 1): v_u_9, (copy 2): f_CompareShootingCooldowns, (copy 3): s_RunService_0 ]]
    repeat
        task.wait()
    until v_u_9;
    while true do
        repeat
            local v38, v39 = pcall(function() --[[ Line: 255 ]]
                --[[ Upvalues: (ref 1): f_CompareShootingCooldowns ]]
                local l_LocalPlayer_2 = game:GetService("Players").LocalPlayer
                if l_LocalPlayer_2 then
                    local l_Character_0 = l_LocalPlayer_2.Character
                    if l_Character_0 then
                        for _, v33 in pairs(l_Character_0:GetChildren()) do
                            if v33:IsA("Tool") then
                                local v34 = v33:FindFirstChild("ShootingCooldown")
                                if v34 then
                                    f_CompareShootingCooldowns(l_LocalPlayer_2, v33.Name, v34)
                                end;
                            end;
                        end;
                    end;
                    task.wait(1.25)
                    local v35 = l_LocalPlayer_2:FindFirstChild("Backpack")
                    if v35 then
                        for _, v36 in pairs(v35:GetChildren()) do
                            if v36:IsA("Tool") then
                                local v37 = v36:FindFirstChild("ShootingCooldown")
                                if v37 then
                                    f_CompareShootingCooldowns(l_LocalPlayer_2, v36.Name, v37)
                                end;
                            end;
                        end;
                    end;
                    task.wait(1.25)
                end;
            end)
        until not v38 and s_RunService_0:IsStudio();
        warn("[ANTICHEAT]: Failed to check for ShootingCooldown: " .. v39 .. "!")
    end;
end)
task.spawn(function() --[[ Line: 294 ]]
    --[[ Upvalues: (ref 1): v_u_28 ]]
    while task.wait(30) do
        if v_u_28 > 0 then
            v_u_28 = v_u_28 - 1
        end;
    end;
end)
if s_RunService_0:IsStudio() then
    print("Successfully loaded AC after " .. v_u_6 .. " tries, and after " .. tick() - v3 .. " seconds! (hidden as " .. script.Name .. ")")
end;


bypass anti cheat gang!!!!
stop pasting from dev forums and actually make your own retard