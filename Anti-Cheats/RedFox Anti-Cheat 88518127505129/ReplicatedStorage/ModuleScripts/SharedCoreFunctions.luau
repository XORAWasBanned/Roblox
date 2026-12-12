-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.SharedCoreFunctions
-- https://lua.expert

local t1 = {}
local HDAdminMain = _G.HDAdminMain
local v1 = game:GetService("RunService"):IsClient()

function t1.SetSeed(_, p2) -- line: 14
    local v2 = p2

    if p2 > 1E+08 then
        local v3 = #tostring(1E+08)

        v2 = tonumber((string.sub(tostring(p2), -v3)))
    end

    math.randomseed(v2)

    return v2
end

local t2 = {}

function t1.GetAnimationId(_, p4) -- line: 25
    -- upvalues: HDAdminMain (copy), v1 (copy), t2 (copy)
    local v7 = tostring(p4)
    local v8 = t2[v7]

    if v8 then
        return v8
    end

    if v1 then
        local function v9() -- line: 32
            -- upvalues: p4 (copy), HDAdminMain (copy)
            return HDAdminMain.signals.GetAnimationId:InvokeServer(p4)
        end

        local ok, result = pcall(v9)

        if not ok or not result then
            return 0
        end

        t2[v7] = result

        return result
    end

    local function v10() -- line: 41
        -- upvalues: p4 (copy)
        return game:GetService("InsertService"):LoadAsset(p4)
    end

    local ok, result = pcall(v10)

    if not ok then
        return
    end

    local Animation = result:FindFirstChildOfClass("Animation")

    if Animation then
        v8 = tonumber(Animation.AnimationId:match("%d+"))
        t2[v7] = v8
        Animation:Destroy()
    end

    return v8
end

local t3

function t1.GetEmotesDict(_) -- line: 58
    -- upvalues: HDAdminMain (copy), t3 (ref)
    if t3 then
        return t3
    end

    local Emotes = HDAdminMain:GetModule("cf"):GetEmotes()

    t3 = {}

    for _, v11 in Emotes do
        local id = v11.id

        t3[tostring(id)] = v11.name
    end

    return t3
end

local v12
local v13 = false
local v14 = false

function t1.GetEmotes(_, p7) -- line: 74
    -- upvalues: HDAdminMain (copy), v1 (copy), v12 (ref), v13 (ref), v14 (ref)
    if v1 then
        while v14 do
            task.wait(0.5)
        end

        if not v12 then
            v14 = true

            local function v15() -- line: 84
                -- upvalues: HDAdminMain (copy)
                return HDAdminMain.signals.GetEmotes:InvokeServer()
            end

            local ok, result = pcall(v15)

            v14 = false

            if not ok or typeof(result) ~= "table" then
                return {}
            end

            v12 = result
        end

        return v12
    end

    local function returnWithFavorites(p8) -- line: 94
        -- upvalues: p7 (copy), HDAdminMain (copy)
        local v16 = p7 and HDAdminMain.pd[p7]
        local v17 = v16 and v16.FavoritedUGC

        if typeof(v17) == "table" then
            local t5 = {}

            for _, v18 in p8 do
                t5[tostring(v18.id)] = true
            end

            for v19, v20 in v17 do
                local v21 = tostring(v19)

                if not t5[v21] then
                    t5[v21] = true

                    local v22 = tostring(v20.name)

                    table.insert(p8, {
                        id = tonumber(v19),
                        name = v22
                    })
                end
            end
        end

        return p8
    end

    local AvatarEditorService = game:GetService("AvatarEditorService")

    if v13 == true then
        repeat
            task.wait(1)
        until v13 ~= true
    end

    if not v12 then
        local t7 = {}
        local v23 = CatalogSearchParams.new()

        v23.AssetTypes = { Enum.AvatarAssetType.EmoteAnimation }
        v23.CreatorType = Enum.CreatorTypeFilter.Group
        v23.CreatorId = 4676369
        v23.SortType = Enum.CatalogSortType.RecentlyCreated
        v23.Limit = 120
        v13 = true

        local n1 = 1
        local result

        while true do
            local function v24() -- line: 135
                -- upvalues: AvatarEditorService (copy), v23 (copy)
                return AvatarEditorService:SearchCatalog(v23)
            end

            local ok, result2 = pcall(v24)

            result = result2

            if ok then
                break
            end

            task.wait(n1)
            n1 *= 2
        end

        while true do
            for _, v25 in (result:GetCurrentPage()) do
                table.insert(t7, v25)
            end

            if not result.IsFinished then
                local function v26() -- line: 152
                    -- upvalues: result (ref)
                    result:AdvanceToNextPageAsync()
                end

                local ok, result2 = pcall(v26)

                if ok then
                    task.wait(0.1)

                    if result.IsFinished then
                        break
                    end

                    continue
                end

                warn("Failed to advance to next page:", result2)
            end

            break
        end

        v13 = false

        if #t7 == 0 then
            return (returnWithFavorites({}))
        end

        v12 = {}

        local t8 = {}
        local t9 = {}
        local v27 = HDAdminMain:GetModule("Emotes") or {}

        for _, v28 in v27 do
            local id, name = v28.id, v28.name

            t9[tostring(id)] = name
        end

        for _, v29 in t7 do
            local v30 = tostring(v29.Name)
            local Id = v29.Id
            local v31 = t9[tostring(Id)] or HDAdminMain:GetModule("cf"):normalizeName(v30)
            local v32 = v12

            table.insert(v32, {
                id = Id,
                name = v31
            })
            t8[tostring(Id)] = true
        end

        for _, v33 in v27 do
            local v34 = tostring(v33.id)

            if not t8[v34] then
                t8[v34] = true
                table.insert(v12, v33)
            end
        end
    end

    return (returnWithFavorites(v12))
end

function t1.denormalizeName(_, p10) -- line: 196
    if p10 == "" then
        return ""
    end

    local t11 = {}
    local n2 = 1

    for i = 2, #p10 do
        if p10:sub(i, i):match("%u") then
            table.insert(t11, p10:sub(n2, i - 1))
            n2 = i
        end
    end

    table.insert(t11, p10:sub(n2))

    for v37, v38 in ipairs(t11) do
        t11[v37] = v38:sub(1, 1):upper() .. v38:sub(2):lower()
    end

    return table.concat(t11, " ")
end

function t1.normalizeName(_, p12) -- line: 230
    local t12 = {}

    for match in tostring(p12):match("^%s*(.-)%s*$"):gsub("[^%a%s]", ""):gmatch("%S+") do
        table.insert(t12, match)
    end

    local v39 = #t12

    if v39 == 0 then
        return ""
    end

    if v39 == 1 then
        return t12[1]:lower()
    end

    if v39 ~= 2 then
        return table.concat(t12, ""):lower()
    end

    local v40 = t12[1]:lower()
    local v41 = t12[2]

    return v40 .. v41:sub(1, 1):upper() .. v41:sub(2):lower()
end

local t13 = {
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
    "1",
    "2",
    "3",
    "4",
    "5",
    "6",
    "7",
    "8",
    "9",
    "0",
    "<",
    ">",
    "?",
    "@",
    "{",
    "}",
    "[",
    "]",
    "!",
    "(",
    ")",
    "=",
    "+",
    "~",
    "#"
}

local function getListForLimiter(p13) -- line: 285
    -- upvalues: t13 (copy)
    local t14 = {}

    if p13 == "Letters" then
        for _, v42 in t13 do
            table.insert(t14, v42)

            if v42 == "Z" then
                return t14
            end
        end
    elseif p13 == "LettersAndNumbers" then
        for _, v43 in t13 do
            table.insert(t14, v43)

            if v43 == "0" then
                return t14
            end
        end
    elseif p13 ~= nil then
        error((("Limiter '%*' does not exist!"):format(p13)))
    end

    return t13
end

function t1.GenerateUID(_, p15, p16) -- line: 306
    -- upvalues: getListForLimiter (copy)
    p15 = p15 or 8

    local v45 = getListForLimiter(p16)
    local v46 = #v45
    local v47 = ""

    for _ = 1, p15 do
        v47 ..= v45[math.random(1, v46)]
    end

    return v47
end

local connection

function t1.PromptGamepass(_, p18, p19) -- line: 319
    -- upvalues: HDAdminMain (copy), connection (ref)
    local function getRealPassId(p20) -- line: 320
        -- upvalues: p19 (ref), HDAdminMain (copy)
        local v48 = not p20 and p19

        if tonumber(p19) == nil and typeof(p19) == "string" then
            if p20 then
                return HDAdminMain.accessories[p19]
            end

            v48 = HDAdminMain.products[p19]
        end

        return v48
    end

    if not HDAdminMain.runService:IsServer() then
        task.defer(function() -- line: 335
            -- upvalues: p18 (copy), p19 (ref), HDAdminMain (copy), connection (ref)
            if p19 == "Booster" then
                p19 = if HDAdminMain.gui.MainFrame.Pages.Boost.Buy.Banner.Fade.Discount.Visible then HDAdminMain.accessories.Booster2 else HDAdminMain.accessories.Booster
            end

            local v51 = false

            for _, v52 in HDAdminMain.accessories do
                if tostring(v52) == tostring(p19) then
                    v51 = true
                    break
                end
            end

            if v51 then
                HDAdminMain.signals.PurchaseAccessory:FireServer(p19)
            else
                local v56 = p19
                local v57 = v56

                if tonumber(p19) == nil and typeof(p19) == "string" then
                    v56 = HDAdminMain.products[p19]
                    v57 = v56
                end

                local v60 = p19
                local v61 = tonumber(v60) == nil and typeof(p19) == "string" and HDAdminMain.accessories[p19]

                if not v56 then
                    if v61 then
                        v57 = v61
                        v56 = v61
                    else
                        v57 = 0
                        v56 = 0
                    end
                end

                local LogService = game:GetService("LogService")

                if connection then
                    connection:Disconnect()
                    connection = nil
                end

                local Gamepasses = HDAdminMain:GetModule("cf"):GetGamepasses()
                local v63
                local v64 = tostring(v56)

                for _, v65 in pairs(Gamepasses) do
                    local v66 = v65[v64]

                    v63 = v66

                    if v66 then
                        break
                    end
                end

                connection = LogService.MessageOut:Connect(function(p21, p22) -- line: 407
                    -- upvalues: v57 (ref), v63 (ref), v61 (copy), HDAdminMain (copy), connection (ref)
                    if p22 ~= Enum.MessageType.MessageWarning or not tostring(p21):match("AllowThirdPartySales") then
                        return
                    end

                    if not v63 or v63.FromHD then
                        if v61 then
                            HDAdminMain.signals.PurchaseAccessory:FireServer(v61)
                        else
                            HDAdminMain:GetModule("cf"):CreateNewCommandMenu("purchase", v57, 13)
                        end
                    elseif v63.Rank then
                        if v63.Rank and HDAdminMain.pdata.Rank and v63.Rank <= HDAdminMain.pdata.Rank then
                            HDAdminMain:GetModule("Notices"):Notice("Error", HDAdminMain.hdAdminCoreName, "ThirdPartySales must be enabled. Click to see how.", {
                                "CallFunctionOnClick",
                                function() -- line: 412
                                    -- upvalues: v57 (ref), HDAdminMain (copy)
                                    HDAdminMain:GetModule("cf"):CreateNewCommandMenu("purchase", v57, 14)
                                end
                            })
                        elseif v61 then
                            HDAdminMain.signals.PurchaseAccessory:FireServer(v61)
                        else
                            HDAdminMain:GetModule("cf"):CreateNewCommandMenu("purchase", v57, 13)
                        end
                    else
                        HDAdminMain:GetModule("Notices"):Notice("Error", HDAdminMain.hdAdminCoreName, "ThirdPartySales must be enabled. Click to see how.", {
                            "CallFunctionOnClick",
                            function() -- line: 412
                                -- upvalues: v57 (ref), HDAdminMain (copy)
                                HDAdminMain:GetModule("cf"):CreateNewCommandMenu("purchase", v57, 14)
                            end
                        })
                    end

                    if connection then
                        connection:Disconnect()
                        connection = nil
                    end
                end)
                task.delay(5, function() -- line: 427
                    -- upvalues: connection (ref)
                    if connection then
                        connection:Disconnect()
                        connection = nil
                    end
                end)

                if game:GetService("RunService"):IsStudio() then
                    HDAdminMain:GetModule("Notices"):Notice("Error", HDAdminMain.hdAdminCoreName, "This can only be purchased in-game.")
                else
                    local function v72() -- line: 438
                        -- upvalues: v57 (ref), p18 (copy), HDAdminMain (copy)
                        return HDAdminMain.marketplaceService:PromptGamePassPurchase(p18, v57)
                    end

                    pcall(v72)
                end
            end
        end)

        return
    end

    local PromptGamepass = HDAdminMain.signals.PromptGamepass

    PromptGamepass:FireClient(p18, p19)
end

function t1.WaitForEvent(_, ...) -- line: 444
    local v74 = ({ ... })[1]
    local v75 = if typeof(v74) ~= "Instance" or not v74:IsA("BindableEvent") then Instance.new("BindableEvent") else v74
    local t15 = {}

    for _, v76 in pairs({ ... }) do
        if v76 ~= v74 then
            t15[#t15 + 1] = v76:Connect(function() -- line: 455
                -- upvalues: v75 (copy)
                v75:Fire()
            end)
        end
    end

    v75.Event:Wait()
    v75:Destroy()

    for _, v77 in pairs(t15) do
        v77:Disconnect()
    end
end

function t1.HasBooster(_, p25) -- line: 465
    -- upvalues: HDAdminMain (copy)
    local v78 = p25 or HDAdminMain.player

    local function v79() -- line: 467
        -- upvalues: v78 (copy), HDAdminMain (copy)
        return not (not HDAdminMain.marketplaceService:UserOwnsGamePassAsync(v78.UserId, HDAdminMain.products.Booster) and not HDAdminMain.marketplaceService:UserOwnsGamePassAsync(v78.UserId, HDAdminMain.products.Donor) and not HDAdminMain.marketplaceService:PlayerOwnsAsset(v78, HDAdminMain.accessories.Booster) and not HDAdminMain.marketplaceService:PlayerOwnsAsset(v78, HDAdminMain.accessories.Booster2))
    end

    local ok, result = pcall(v79)

    return ok == true and result == true
end

function t1.CreateSound(_, p27) -- line: 479
    local Sound = Instance.new("Sound")

    for v80, v81 in pairs(p27) do
        if v80 == "SoundId" then
            Sound[v80] = "rbxassetid://" .. v81
        else
            Sound[v80] = v81
        end
    end

    return Sound
end

function t1.FormatNotice2(_, p29, p30, ...) -- line: 490
    -- upvalues: HDAdminMain (copy)
    local Notice = HDAdminMain:GetModule("CoreNotices"):GetNotice(p29)

    Notice[2] = string.format(Notice[2], ...)
    Notice[3] = p30

    return Notice
end

function t1.FormatNotice(_, p32, ...) -- line: 497
    -- upvalues: HDAdminMain (copy)
    local Notice = HDAdminMain:GetModule("CoreNotices"):GetNotice(p32)

    Notice[2] = string.format(Notice[2], ...)

    return Notice
end

function t1.RandomiseTable(_, p34, p35) -- line: 503
    local v82 = p35 and math.floor(os.time() / p35)
    local t16 = {}

    if p34[1] ~= nil then
        for i = 1, #p34 do
            if p35 then
                math.randomseed(v82 + i)
            end

            table.insert(t16, math.random(1, #t16 + 1), p34[i])
        end
    end

    return t16
end

function t1.IsPunished(_, p37) -- line: 517
    return not (p37 and p37.Character and p37.Character.Parent == workspace)
end

function t1.UnSeatPlayer(_, p39) -- line: 525
    -- upvalues: t1 (copy)
    local Humanoid = t1:GetHumanoid(p39)

    if Humanoid then
        local SeatPart = Humanoid.SeatPart

        if SeatPart then
            local SeatWeld = SeatPart:FindFirstChild("SeatWeld")

            if SeatWeld then
                SeatWeld:Destroy()
                wait()
            end
        end
    end
end

function t1.GetBanDateString(_, p41, p42) -- line: 539
    -- upvalues: HDAdminMain (copy)
    local v86 = p41.min or p42.min
    local v87 = p41.hour or p42.hour
    local v88 = p41.day or p42.day
    local v89 = HDAdminMain:GetModule("cf"):GetMonths()[p41.month or p42.month]
    local v90 = p41.year or p42.year

    if v86 < 10 then
        v86 = "0" .. v86
    end

    if v87 < 10 then
        v87 = "0" .. v87
    end

    local v92 = tonumber((string.sub(v88, -1)))

    return v87 .. ":" .. v86 .. ", " .. v88 .. (if not (v92 < 10) and not (v92 > 15) then "th"
        elseif v92 == 1 then "st"
        elseif v92 == 2 then "nd"
        elseif v92 == 3 then "rd"
        else "th") .. " " .. v89 .. " " .. v90 .. (if (not p41 or next(p41) == nil) and p42 then " UTC" else "")
end

function t1.GetTimeAmount(_, p44, p45) -- line: 569
    local v93 = if p45 < 0 then 0 else p45
    local v94, v95, v96

    if p44 == "m" then
        v94 = if v93 > 60 then 60 else v93
        v95 = v94 * 60
        v96 = "Minutes"
    elseif p44 == "h" then
        v94 = if v93 > 24 then 24 else v93
        v95 = v94 * 3600
        v96 = "Hours"
    elseif p44 == "d" then
        v94 = if v93 > 1E+05 then 1E+05 else v93
        v95 = v94 * 86400
        v96 = "Days"
    else
        v94 = v93
        v95 = 0
        v96 = ""
    end

    return v95, v96, v94
end

function t1.GetMonths(_) -- line: 597
    return {
        "January",
        "February",
        "March",
        "April",
        "May",
        "June",
        "July",
        "August",
        "September",
        "October",
        "November",
        "December"
    }
end

function t1.AnchorModel(_, p48, p49) -- line: 614
    for _, descendant in pairs(p48:GetDescendants()) do
        if descendant:IsA("BasePart") and not descendant.Parent:IsA("Accessory") then
            descendant.Anchored = p49
        end
    end
end

function t1.TweenModel(_, p51, p52, p53) -- line: 622
    -- upvalues: HDAdminMain (copy)
    local CFrameValue = Instance.new("CFrameValue")

    CFrameValue.Value = p51:GetPrimaryPartCFrame()

    local connection

    connection = CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- line: 626
        -- upvalues: p51 (copy), CFrameValue (copy), connection (ref)
        if p51.PrimaryPart ~= nil then
            p51:SetPrimaryPartCFrame(CFrameValue.Value)
        else
            connection:Disconnect()
        end
    end)

    local v100 = HDAdminMain.tweenService:Create(CFrameValue, p53, {
        Value = p52
    })

    v100:Play()
    v100.Completed:Connect(function() -- line: 635
        -- upvalues: CFrameValue (copy)
        CFrameValue:Destroy()
    end)
end

function t1.Movement(_, p55, p56) -- line: 640
    -- upvalues: t1 (copy), HDAdminMain (copy)
    local v101 = if p56 == nil then HDAdminMain.player else p56
    local HRP = t1:GetHRP(v101)
    local Humanoid = t1:GetHumanoid(v101)

    if HRP and Humanoid then
        if not p55 then
            local WalkSpeed = Humanoid.WalkSpeed

            Humanoid.WalkSpeed = 0
            wait()
            Humanoid.WalkSpeed = WalkSpeed
            HRP.Anchored = true
        else
            HRP.Anchored = false
        end
    end
end

function t1.SetFakePart(_, p58, p59, p60) -- line: 659
    -- upvalues: t1 (copy), HDAdminMain (copy)
    task.defer(function() -- line: 660
        -- upvalues: p58 (copy), p59 (copy), p60 (copy), t1 (copy), HDAdminMain (copy)
        local Name = p60.Name
        local v102 = HDAdminMain:GetModule("MorphHandler"):CreateFakeBodyPart(p58, p60)
        local t17 = {}

        local function cleanup() -- line: 664
            -- upvalues: Name (copy), v102 (copy), t17 (copy), p58 (copy), p59 (copy), t1 (copy)
            for _, v103 in pairs(t17) do
                v103:Disconnect()
            end

            v102:Destroy()

            if v102:GetAttribute("DisableMorphPart") then
                return
            end

            local v104 = p58:WaitForChild(Name, 4)
            local Humanoid = p58:FindFirstChildOfClass("Humanoid")

            if v104 and p58.Parent and Humanoid and Humanoid.Health > 0 then
                t1:SetFakePart(p58, p59, v104)
            end
        end

        table.insert(t17, p60.Destroying:Once(cleanup))
        table.insert(t17, p60:GetPropertyChangedSignal("Size"):Once(cleanup))

        for v105, v106 in pairs(p59) do
            if v105 == "Material" then
                v102.Material = v106

                if v106 == Enum.Material.Glass then
                    v102.Transparency = 0.5
                else
                    v102.Transparency = 0
                end
            elseif v105 == "Reflectance" then
                v102.Reflectance = v106
            elseif v105 == "Transparency" then
                v102.Transparency = v106
            elseif v105 == "Color" then
                v102.Color = v106
            end
        end
    end)
end

function t1.SetFakeBodyParts(_, p62, p63) -- line: 699
    -- upvalues: t1 (copy), HDAdminMain (copy)
    for _, descendant in pairs(p62:GetDescendants()) do
        local Parent = descendant.Parent

        if (Parent == p62 or Parent and Parent:IsA("Accessory")) and HDAdminMain:GetModule("cf"):CheckBodyPart(descendant) then
            t1:SetFakePart(p62, p63, descendant)
        end
    end
end

function t1.CheckBodyPart(_, p65) -- line: 708
    if p65:IsA("BasePart") and p65.Name ~= "HumanoidRootPart" and string.sub(p65.Name, 1, 4) ~= "Fake" then
        return true
    end

    return false
end

function t1.CreateClone(_, p67) -- line: 716
    -- upvalues: HDAdminMain (copy)
    local v107 = if p67 == nil then HDAdminMain.player.Character else p67
    local Humanoid = v107:FindFirstChild("Humanoid")

    if not Humanoid then
        return
    end

    v107.Archivable = true

    local clone = v107:Clone()
    local Humanoid2 = clone.Humanoid

    clone.Name = v107.Name .. "'s HDAdminClone"

    local v108 = not not clone:FindFirstChild("Chest")

    for _, descendant in pairs(clone:GetDescendants()) do
        if descendant:IsA("Humanoid") then
            descendant.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        elseif descendant:IsA("BillboardGui") then
            descendant:Destroy()
        elseif descendant:IsA("Weld") and descendant.Part1 ~= nil then
            descendant.Part0 = descendant.Parent

            if clone:FindFirstChild(descendant.Part1.Name) then
                descendant.Part1 = clone[descendant.Part1.Name]
            elseif not v108 then
                descendant:Destroy()
            end
        end
    end

    clone.Parent = workspace

    local t18 = {}

    Humanoid:GetAppliedDescription()

    if clone:FindFirstChild("Animate") then
        for _, child in pairs(clone.Animate:GetChildren()) do
            local v109 = child:GetChildren()[1]

            if v109 then
                t18[child.Name] = Humanoid2:LoadAnimation(v109)
            end
        end

        t18.idle:Play()
    end

    return clone, t18
end

function t1.SetTransparency(_, p69, p70, p71) -- line: 772
    -- upvalues: HDAdminMain (copy)
    local PlayerFromCharacter = HDAdminMain.players:GetPlayerFromCharacter(p69)

    if PlayerFromCharacter and HDAdminMain.pd[PlayerFromCharacter] and HDAdminMain.pd[PlayerFromCharacter].Items.UnderControl and not p71 then
        return
    end

    if p69 then
        local v110 = not not p69:FindFirstChild("FakeHead")

        for _, descendant in pairs(p69:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" or descendant.Name == "face" and descendant:IsA("Decal") then
                local OriginalTransparency = descendant:FindFirstChild("OriginalTransparency")

                if p70 ~= 1 or descendant.Transparency == 0 then
                    if p70 == 0 and OriginalTransparency then
                        descendant.Transparency = OriginalTransparency.Value
                        OriginalTransparency:Destroy()
                    elseif not v110 or p69:FindFirstChild(descendant.Name .. "Fake") == nil then
                        descendant.Transparency = p70
                    end
                elseif OriginalTransparency then
                    if p70 == 0 then
                        descendant.Transparency = OriginalTransparency.Value
                        OriginalTransparency:Destroy()
                    elseif not v110 or p69:FindFirstChild(descendant.Name .. "Fake") == nil then
                        descendant.Transparency = p70
                    end
                else
                    local IntValue = Instance.new("IntValue")

                    IntValue.Name = "OriginalTransparency"
                    IntValue.Value = descendant.Transparency
                    IntValue.Parent = descendant
                end
            elseif descendant:IsA("ParticleEmitter") and descendant.Name == "BodyEffect" or descendant:IsA("PointLight") or descendant:IsA("BillboardGui") then
                if p70 == 1 then
                    descendant.Enabled = false
                elseif p70 == 0 then
                    descendant.Enabled = true
                end
            end
        end
    end
end

function t1.GetMessageTime(_, p73) -- line: 811
    local v111 = string.len(p73) * 0.08 + 2

    if v111 > 10 then
        v111 = 10
    end

    return v111
end

function t1.GetProductInfo(_, p75) -- line: 820
    -- upvalues: HDAdminMain (copy)
    local t19 = {}

    local function v112() -- line: 822
        -- upvalues: p75 (copy), HDAdminMain (copy)
        return HDAdminMain.marketplaceService:GetProductInfo(p75)
    end

    local ok, result = pcall(v112)

    if not ok then
        result = t19
    end

    return result
end

function t1.CheckIfValidSound(_, p77) -- line: 829
    -- upvalues: t1 (copy)
    return t1:GetProductInfo(p77).AssetTypeId == 3
end

function t1.GetChar(_, p79) -- line: 838
    -- upvalues: HDAdminMain (copy)
    local v113 = if p79 == nil then HDAdminMain.player else p79

    if v113 then
        return v113.Character
    end
end

function t1.GetHRP(_, p81) -- line: 847
    -- upvalues: HDAdminMain (copy)
    local v114 = if p81 == nil then HDAdminMain.player else p81

    if v114 and v114.Character then
        return (v114.Character:FindFirstChild("HumanoidRootPart"))
    end
end

local function getNeckAttachment(p82) -- line: 859
    return if p82:IsA("AnimationConstraint") then p82.Attachment0 else nil
end

function t1.GetNeckOffset(_, p84) -- line: 863
    if p84:IsA("JointInstance") then
        return p84.C0
    end

    local Attachment0 = if p84:IsA("AnimationConstraint") then p84.Attachment0 else nil

    if Attachment0 then
        return Attachment0.CFrame
    end

    return CFrame.identity
end

function t1.SetNeckOffset(_, p86, p87) -- line: 871
    if p86:IsA("JointInstance") then
        p86.C0 = p87
    else
        local Attachment0 = if p86:IsA("AnimationConstraint") then p86.Attachment0 else nil

        if Attachment0 then
            Attachment0.CFrame = p87
        end
    end
end

function t1.TweenNeckOffset(_, p89, p90, p91) -- line: 882
    local TweenService = game:GetService("TweenService")

    if p89:IsA("JointInstance") then
        TweenService:Create(p89, p91, {
            C0 = p90
        }):Play()
    else
        local Attachment0 = if p89:IsA("AnimationConstraint") then p89.Attachment0 else nil

        if Attachment0 then
            TweenService:Create(Attachment0, p91, {
                CFrame = p90
            }):Play()
        end
    end
end

function t1.GetNeck(_, p93) -- line: 894
    -- upvalues: HDAdminMain (copy)
    local v115 = if p93 == nil then HDAdminMain.player else p93

    if v115 and v115.Character then
        local Head = v115.Character:FindFirstChild("Head")
        local Neck

        if Head then
            Neck = Head:FindFirstChild("Neck")

            local Torso = v115.Character:FindFirstChild("Torso")

            if not Neck and Torso then
                Neck = Torso:FindFirstChild("Neck")
            end

            return Neck
        end
    end
end

function t1.GetHead(_, p95) -- line: 911
    -- upvalues: HDAdminMain (copy)
    local v116 = if p95 == nil then HDAdminMain.player else p95

    if v116 and v116.Character then
        return (v116.Character:FindFirstChild("Head"))
    end
end

function t1.GetFace(_, p97) -- line: 921
    -- upvalues: HDAdminMain (copy)
    local v117 = if p97 == nil then HDAdminMain.player else p97

    if v117 and v117.Character then
        local Head = v117.Character:FindFirstChild("Head")

        if Head then
            local face = Head:FindFirstChild("face")

            if face and face.ClassName == "Decal" then
                return face
            end
        end

        return Head
    end
end

function t1.GetHumanoid(_, p99) -- line: 937
    -- upvalues: HDAdminMain (copy)
    local v118 = if p99 == nil then HDAdminMain.player else p99

    if v118 and v118.Character then
        return (v118.Character:FindFirstChild("Humanoid"))
    end
end

function t1.GetTorso(_, p101) -- line: 947
    -- upvalues: HDAdminMain (copy)
    local v119 = if p101 == nil then HDAdminMain.player else p101

    if v119 and v119.Character then
        return v119.Character:FindFirstChild("UpperTorso") or v119.Character:FindFirstChild("Torso")
    end
end

function t1.SetJumpHeight(_, p103, p104) -- line: 957
    -- upvalues: t1 (copy)
    local Humanoid = t1:GetHumanoid(p103)

    if not Humanoid then
        return
    end

    Humanoid.JumpHeight = p104
    Humanoid.JumpPower = math.sqrt(2 * workspace.Gravity * p104)
end

function t1.GetDescription(_, p106) -- line: 965
    -- upvalues: t1 (copy)
    local Humanoid = t1:GetHumanoid(p106)

    return Humanoid and Humanoid:GetAppliedDescription()
end

function t1.GetProductInfo(_, p108, p109) -- line: 971
    -- upvalues: HDAdminMain (copy)
    local v121 = {}

    local function v122() -- line: 973
        -- upvalues: p108 (copy), p109 (copy), v121 (ref), HDAdminMain (copy)
        v121 = HDAdminMain.marketplaceService:GetProductInfo(p108, p109)
    end

    pcall(v122)

    return v121
end

function t1.GetFriends(_, p111) -- line: 982
    -- upvalues: HDAdminMain (copy)
    local t20 = {}

    local function v123() -- line: 984
        -- upvalues: p111 (copy), HDAdminMain (copy)
        return HDAdminMain.players:GetFriendsAsync(p111)
    end

    local ok, result = pcall(v123)

    if ok then
        repeat
            local CurrentPage = result:GetCurrentPage()

            for _, v124 in pairs(CurrentPage) do
                t20[v124.Username] = v124.Id
            end

            local IsFinished = result.IsFinished
            local v125

            if not IsFinished then
                local function v126() -- line: 992
                    -- upvalues: result (copy)
                    return result:AdvanceToNextPageAsync()
                end

                v125 = pcall(v126)
            end
        until not IsFinished and not v125 or result.IsFinished
    end

    return t20
end

function t1.GetRankName(_, p113) -- line: 1004
    -- upvalues: HDAdminMain (copy)
    local v127 = ""

    for _, v128 in pairs(HDAdminMain.settings.Ranks) do
        local v129 = v128[1]
        local v130 = v128[2]

        if p113 == v129 then
            v127 = v130
        end
    end

    return v127
end

function t1.GetRankId(_, p115) -- line: 1018
    -- upvalues: HDAdminMain (copy)
    local n3 = 0

    for _, v131 in pairs(HDAdminMain.settings.Ranks) do
        local v132 = v131[1]

        if p115 == v131[2] then
            n3 = v132
        end
    end

    return n3
end

function t1.CheckRankExists(_, p117) -- line: 1030
    -- upvalues: HDAdminMain (copy)
    for _, v133 in pairs(HDAdminMain.settings.Ranks) do
        if string.lower(v133[2]) == p117 then
            return true
        end
    end

    return false
end

function t1.GetUserId(_, p119) -- line: 1039
    -- upvalues: HDAdminMain (copy)
    tick()

    local v134 = HDAdminMain.UserIdsFromName[p119]
    local v135 = v134

    if not v134 or v134 <= 1 then
        v135 = 1

        local function v136() -- line: 1044
            -- upvalues: p119 (copy), v135 (ref), HDAdminMain (copy)
            v135 = HDAdminMain.players:GetUserIdFromNameAsync(p119)
        end

        pcall(v136)
        HDAdminMain.UserIdsFromName[p119] = v135
    end

    return v135
end

function t1.GetName(_, p121) -- line: 1053
    -- upvalues: HDAdminMain (copy)
    local v137 = tostring(p121)
    local v138 = tonumber(p121)
    local v139 = HDAdminMain.UsernamesFromUserId[v137]
    local v140 = v139

    if not v139 then
        v140 = ""

        if v138 then
            local function v141() -- line: 1060
                -- upvalues: v138 (copy), v140 (ref), HDAdminMain (copy)
                v140 = HDAdminMain.players:GetNameFromUserIdAsync(v138)
            end

            if pcall(v141) then
                HDAdminMain.UsernamesFromUserId[v137] = v140
            end
        end
    end

    return v140
end

function t1.FindValue(_, p123, p124) -- line: 1074
    for _, v142 in pairs(p123) do
        if tostring(v142) == tostring(p124) then
            return true
        end
    end

    return false
end

return t1
