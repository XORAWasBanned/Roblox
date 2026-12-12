-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.l2
-- https://lua.expert

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local ContentProvider = game:GetService("ContentProvider")
local u5 = require(script.Parent.Parent.Shared.u5)
local t1 = {}
local GetService = game.GetService
local _game = game
local CoreGui, CoreGui2 = pcall(GetService, _game, "CoreGui")
local CoreGui3 = CoreGui2

if not CoreGui then
    CoreGui3 = nil
end

local t2 = {
    TextLabel = true,
    TextButton = true,
    TextBox = true
}
local t3 = {
    BodyVelocity = true,
    BodyGyro = true,
    BodyPosition = true,
    BodyAngularVelocity = true,
    BodyThrust = true,
    LinearVelocity = true,
    AngularVelocity = true,
    AlignPosition = true,
    AlignOrientation = true,
    VectorForce = true
}

local function lowerSet(p1) -- line: 22
    local t4 = {}

    for _, v1 in ipairs(p1 or {}) do
        t4[string.lower((tostring(v1)))] = true
    end

    return t4
end

local function wordPattern(p2) -- line: 30
    return "%f[%w]" .. string.gsub(string.lower(p2), "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0") .. "%f[%W]"
end

local function compileSignatures(p3) -- line: 35
    -- upvalues: lowerSet (copy)
    local t5 = {}

    for v2, v3 in ipairs(p3.Signatures or {}) do
        local t6 = {}

        for _, v4 in ipairs(v3.StrongTexts or {}) do
            t6[#t6 + 1] = string.lower(v4)
        end

        local t7 = {}

        for _, v5 in ipairs(v3.Keywords or {}) do
            t7[#t7 + 1] = {
                "%f[%w]" .. string.gsub(string.lower(v5), "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0") .. "%f[%W]",
                1
            }
        end

        for _, v6 in ipairs(v3.StrongKeywords or {}) do
            t7[#t7 + 1] = {
                "%f[%w]" .. string.gsub(string.lower(v6), "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0") .. "%f[%W]",
                2
            }
        end

        t5[v2] = {
            strong = t6,
            texts = lowerSet(v3.Texts),
            names = lowerSet(v3.Names),
            min = v3.MinScore or 6,
            strongNames = lowerSet(v3.StrongNames),
            keywords = t7,
            minKw = v3.MinKeywords or 3,
            verifyOwner = v3.VerifyOwner == true
        }
    end

    return t5
end

local function textsOf(p4) -- line: 58
    local Text = p4.Text

    if p4.ClassName == "TextBox" and p4.PlaceholderText ~= "" then
        Text ..= "\n" .. p4.PlaceholderText
    end

    return Text
end

local function evaluateGui(p5, p6) -- line: 66
    -- upvalues: t2 (copy)
    local GetDescendants = p5.GetDescendants
    local ok, result = pcall(GetDescendants, p5)

    if ok then
        for v7, v8 in ipairs(p6) do
            if v8.strongNames[string.lower(p5.Name)] then
                return v7, ("gui name \"%s\""):format((string.sub(p5.Name, 1, 40)))
            end

            local t8 = {}
            local t9 = {}
            local t10 = {}
            local t11 = {}
            local n1 = 0
            local n2 = 0

            for _, v9 in ipairs(result) do
                local v10 = string.lower(v9.Name)

                if v8.strongNames[v10] then
                    return v7, ("element \"%s\""):format((string.sub(v9.Name, 1, 40)))
                end

                if v8.names[v10] and not t8[v10] then
                    t8[v10] = true
                    n1 += 1
                end

                if t2[v9.ClassName] then
                    local Text = v9.Text

                    if v9.ClassName == "TextBox" and v9.PlaceholderText ~= "" then
                        Text ..= "\n" .. v9.PlaceholderText
                    end

                    local v11 = string.lower(Text)

                    for _, v12 in ipairs(v8.strong) do
                        if string.find(v11, v12, 1, true) then
                            return v7, ("text \"%s\""):format((string.sub(Text, 1, 40)))
                        end
                    end

                    if v8.texts[v11] and not t9[v11] then
                        t9[v11] = true
                        n1 += 1
                    end

                    for v14, v15 in ipairs(v8.keywords) do
                        if not t11[v14] and string.find(v11, v15[1]) then
                            t11[v14] = true
                            n2 += v15[2]
                            t10[#t10 + 1] = string.gsub(string.sub(Text, 1, 24), "%s+", " ")
                        end
                    end
                end
            end

            if #v8.keywords > 0 and v8.minKw <= n2 then
                return v7, ("cheat terms (score %d): %s"):format(n2, table.concat(t10, ", ", 1, (math.min(#t10, 5))))
            end

            if #v8.keywords == 0 and v8.min <= n1 then
                return v7, ("layout match %d/%d"):format(n1, v8.min)
            end
        end
    end

    return nil
end

local function watchGuis(p7, p8, p9) -- line: 117
    -- upvalues: Players (copy), StarterGui (copy), u5 (copy), compileSignatures (copy), evaluateGui (copy)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        local v17 = compileSignatures(p8)

        if #v17 ~= 0 then
            local v18 = LocalPlayer:WaitForChild("PlayerGui", 30)

            if v18 then
                local t12 = {}

                local function check(p10) -- line: 132
                    -- upvalues: p7 (copy), p8 (copy), p9 (copy), v17 (copy), t12 (copy), StarterGui (copy), u5 (copy), evaluateGui (copy)
                    t12[p10] = nil

                    if not p10.Parent
                        or p10.Name == "SideeyeScreen"
                        or p10.Name == "SideeyeToast"
                        or p10.Name == "SideeyeNotice"
                        or StarterGui:FindFirstChild(p10.Name)
                        or p10.Name == "Freecam" and p9 and p9.freecamAllowed() then
                        return
                    end

                    local v19, v20 = evaluateGui(p10, v17)

                    if not v19 then
                        return
                    end

                    local v21 = ("%s\n%s"):format(string.sub(p10.Name, 1, 40), v20)
                    local v22 = v17[v19].verifyOwner or p10.Name == "SideeyeAdmin"

                    if p8.Neutralize ~= false and not v22 then
                        local Destroy = p10.Destroy

                        pcall(Destroy, p10)
                    end

                    p7(u5.CODES.FPRINT, v19, v21, v22 and ("FP:%d:%s"):format(v19, p10.Name) or "FP:" .. v19)
                end

                local function topOf(p11) -- line: 156
                    -- upvalues: v18 (copy)
                    while p11 and p11.Parent ~= v18 do
                        p11 = p11.Parent
                    end

                    return p11
                end

                v18.DescendantAdded:Connect(function(p12) -- line: 164
                    -- upvalues: v18 (copy), t12 (copy), check (copy)
                    while p12 and p12.Parent ~= v18 do
                        p12 = p12.Parent
                    end

                    if p12 and not t12[p12] then
                        t12[p12] = true
                        task.delay(0.15, check, p12)
                    end
                end)
                task.spawn(function() -- line: 173
                    -- upvalues: p8 (copy), v18 (copy), t12 (copy), check (copy), u5 (copy)
                    while true do
                        u5.beat(5)

                        for _, child in ipairs(v18:GetChildren()) do
                            if not t12[child] then
                                pcall(check, child)
                            end
                        end

                        task.wait((math.max(p8.SweepInterval or 1.5, 0.5)))
                    end
                end)
            end
        end
    end
end

local function relPath(p13, p14) -- line: 186
    local t13 = {}
    local Parent = p13.Parent

    while Parent and Parent ~= p14 do
        table.insert(t13, 1, Parent.Name)
        Parent = Parent.Parent
    end

    return table.concat(t13, "/")
end

local function watchCharacterMovers(p15, p16) -- line: 196
    -- upvalues: Players (copy), u5 (copy), t3 (copy), relPath (copy)
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return
    end

    local function hook(p17) -- line: 201
        -- upvalues: p15 (copy), p16 (copy), u5 (copy), t3 (copy), relPath (copy)
        if p16.CheckMovers == false then
            return
        end

        p17.DescendantAdded:Connect(function(p18) -- line: 203
            -- upvalues: p17 (copy), p15 (copy), p16 (copy), u5 (copy), t3 (copy), relPath (copy)
            if t3[p18.ClassName] then
                task.delay(p16.VerifyDelay or 0, function() -- line: 207
                    -- upvalues: p18 (copy), p17 (copy), p15 (copy), u5 (copy), relPath (copy)
                    if p18.Parent and p18:IsDescendantOf(p17) then
                        local v28 = relPath(p18, p17)
                        local v29 = ("%s\n%s\n%s"):format(p18.ClassName, v28, p18.Name)

                        p15(u5.CODES.MOVER, 1, v29, ("MV:%s:%s:%d"):format(v28, p18.ClassName, os.clock() // 10))
                    end
                end)
            end
        end)
    end

    if LocalPlayer.Character then
        local Character = LocalPlayer.Character

        if p16.CheckMovers ~= false then
            Character.DescendantAdded:Connect(function(p19) -- line: 203
                -- upvalues: p15 (copy), p16 (copy), Character (copy), u5 (copy), t3 (copy), relPath (copy)
                if t3[p19.ClassName] then
                    task.delay(p16.VerifyDelay or 0, function() -- line: 207
                        -- upvalues: p15 (copy), Character (copy), u5 (copy), relPath (copy), p19 (copy)
                        if p19.Parent and p19:IsDescendantOf(Character) then
                            local v31 = relPath(p19, Character)
                            local v32 = ("%s\n%s\n%s"):format(p19.ClassName, v31, p19.Name)

                            p15(u5.CODES.MOVER, 1, v32, ("MV:%s:%s:%d"):format(v31, p19.ClassName, os.clock() // 10))
                        end
                    end)
                end
            end)
        end
    end

    LocalPlayer.CharacterAdded:Connect(hook)
end

local function iconMap(p20) -- line: 225
    local GuiFingerprint = p20.Detections.GuiFingerprint

    if not (GuiFingerprint and GuiFingerprint.Enabled) then
        return nil
    end

    local t14 = {}
    local v33 = false

    for v34, v35 in ipairs(GuiFingerprint.Signatures or {}) do
        for _, v36 in ipairs(v35.IconIds or {}) do
            v33 = true
            t14[tostring(v36)] = v34
        end
    end

    if not v33 or not t14 then
        t14 = nil
    end

    return t14
end

local function iconId(p21) -- line: 240
    return if type(p21) == "string" then string.match(p21, "[?&]id=(%d+)") or string.match(p21, "^rbxassetid://(%d+)") else nil
end

local function customAssetRules(p22) -- line: 247
    -- upvalues: lowerSet (copy)
    local CustomAsset = p22.Detections.CustomAsset

    return if CustomAsset and CustomAsset.Enabled then {
        suspicious = lowerSet(CustomAsset.SuspiciousRoots),
        allowed = lowerSet(CustomAsset.AllowedRoots),
        knownFiles = lowerSet(CustomAsset.KnownFiles),
        media = lowerSet(CustomAsset.MediaExtensions),
        strict = CustomAsset.StrictMode == true,
        maxFiles = CustomAsset.MaxFilesListed or 6
    } else nil
end

local function classifyAsset(p23, p24) -- line: 262
    if type(p23) ~= "string" then
        return nil
    end

    local v37 = string.match(p23, "^[Rr][Bb][Xx][Aa][Ss][Ss][Ee][Tt]://(.+)$")

    if not v37 then
        return nil
    end

    local v38 = string.gsub(string.gsub(v37, "\\", "/"), "^/+", "")
    local v39, v40 = string.match(v38, "^([^/]+)/(.+)$")

    if not v39 then
        local v41 = string.match(string.lower(v38), "%.(%w+)$")

        if v41 and p24.media[v41] then
            if p24.knownFiles[string.lower(v38)] then
                return 5, "(root)", v38
            end

            if p24.strict then
                return 4, "(root)", v38
            end

            return nil
        end

        v39 = v38
        v40 = ""
    end

    local v42 = string.lower(v39)

    if not p24.allowed[v42] then
        local v43 = string.lower(string.match(v40, "([^/]+)$") or v40)

        if p24.knownFiles[v43] then
            return 5, v39, v40
        end
    end

    if string.match(v42, "^{?%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x}?$") then
        return 1, v39, v40
    end

    if p24.suspicious[v42] then
        return 2, v39, v40
    end

    if not p24.strict or p24.allowed[v42] then
        return nil
    end

    return 3, v39, v40
end

local function createBatch(p25) -- line: 303
    -- upvalues: u5 (copy), iconMap (copy), customAssetRules (copy), classifyAsset (copy)
    local v44 = customAssetRules(p25)
    local v45 = iconMap(p25)

    if not (v44 or v45) then
        return nil
    end

    local t16 = {}
    local t17 = {}
    local t18 = {}
    local t19 = {}

    return {
        add = function(p26) -- add | line: 313
            -- upvalues: v44 (copy), v45 (copy), t16 (copy), t17 (copy), t18 (copy), t19 (copy), classifyAsset (copy)
            if v45 then
                local v46 = if type(p26) == "string" then string.match(p26, "[?&]id=(%d+)") or string.match(p26, "^rbxassetid://(%d+)") else nil
                local v47 = v46 and v45[v46]

                if v47 and not t18[v47] then
                    t18[v47] = p26
                    t19[#t19 + 1] = v47
                end
            end

            if v44 then
                local v48, v49, v50 = classifyAsset(p26, v44)

                if v48 then
                    local v51 = string.lower(v49)
                    local v52 = t16[v51]

                    if not v52 then
                        v52 = {
                            kind = v48,
                            folder = v49,
                            files = {},
                            seen = {}
                        }
                        t16[v51] = v52
                        t17[#t17 + 1] = v51
                    end

                    if v50 ~= "" and not v52.seen[v50] then
                        v52.seen[v50] = true
                        v52.files[#v52.files + 1] = v50
                    end
                end
            end
        end,
        flush = function(p27, p28) -- flush | line: 342
            -- upvalues: v44 (copy), t16 (copy), t17 (copy), t18 (copy), t19 (copy), u5 (copy)
            for _, v53 in ipairs(t19) do
                local v55 = ("CoreGui notification\nicon %s"):format((string.sub(t18[v53], 1, 120)))

                p27[#p27 + 1] = {
                    u5.CODES.FPRINT,
                    v53,
                    v55,
                    "FP:" .. v53
                }
            end

            for _, v56 in ipairs(t17) do
                local v57 = t16[v56]
                local v59 = table.create((math.min(#v57.files, v44.maxFiles)))

                for i = 1, math.min(#v57.files, v44.maxFiles) do
                    v59[i] = v57.files[i]
                end

                local v61 = ("%s\n%s\n%d\n%s"):format(p28, v57.folder, #v57.files, table.concat(v59, "|"))

                p27[#p27 + 1] = {
                    u5.CODES.CASSET,
                    v57.kind,
                    string.sub(v61, 1, u5.EXTRA_MAX),
                    "CA:" .. v56
                }
            end
        end
    }
end

local function scanCustomAssets(p29, p30, p31, p32) -- line: 361
    -- upvalues: ContentProvider (copy), createBatch (copy)
    local v63 = createBatch(p31)

    if not v63 or #p29 == 0 then
        return
    end

    local PreloadAsync = ContentProvider.PreloadAsync

    local function v64(p33) -- line: 366
        -- upvalues: v63 (copy)
        v63.add(p33)
    end

    pcall(PreloadAsync, ContentProvider, p29, v64)
    v63.flush(p32, p30)
end

local function idOf(p34) -- line: 372
    return type(p34) == "string" and string.match(p34, "%d%d%d+") or nil
end

local function buildAssetSet(p35) -- line: 376
    local KnownGuiAssets = p35.Detections.KnownGuiAssets

    if KnownGuiAssets and KnownGuiAssets.Enabled then
        local t21 = {}

        for v65, v66 in ipairs(KnownGuiAssets.AssetIds) do
            t21[tostring(v66)] = v65
        end

        return t21, KnownGuiAssets.AssetIds
    end

    return nil
end

function t1.scanGui(p36, p37) -- line: 388
    -- upvalues: Players (copy), u5 (copy), buildAssetSet (copy)
    local t22 = {}
    local v67 = buildAssetSet(p37)

    if v67 then
        local LocalPlayer = Players.LocalPlayer
        local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if PlayerGui then
            for _, descendant in ipairs(PlayerGui:GetDescendants()) do
                if descendant:IsA("ImageLabel") or descendant:IsA("ImageButton") then
                    t22[#t22 + 1] = descendant

                    local Image = descendant.Image
                    local v68 = type(Image) == "string" and string.match(Image, "%d%d%d+") or nil

                    v68 = v68 and v67[v68]

                    if v68 then
                        p36[#p36 + 1] = {
                            u5.CODES.ASSET,
                            v68
                        }
                    end
                end
            end
        end
    end

    return t22
end

function t1.scanCache(p38, p39) -- line: 412
    -- upvalues: ContentProvider (copy), u5 (copy), buildAssetSet (copy)
    local v69, v70 = buildAssetSet(p39)

    if v69 then
        for v71, v72 in ipairs(v70) do
            local GetAssetFetchStatus = ContentProvider.GetAssetFetchStatus
            local v73 = "rbxassetid://" .. v72
            local ok, result = pcall(GetAssetFetchStatus, ContentProvider, v73)

            if ok and result == Enum.AssetFetchStatus.Success then
                p38[#p38 + 1] = {
                    u5.CODES.ASSET,
                    v71
                }
            end
        end
    end
end

function t1.unified(p40, p41, p42, p43) -- line: 425
    -- upvalues: ContentProvider (copy), u5 (copy), createBatch (copy), buildAssetSet (copy)
    local v74 = buildAssetSet(p42)
    local v75 = createBatch(p42)

    if not (v74 or v75) or #p40 == 0 then
        return
    end

    local PreloadAsync = ContentProvider.PreloadAsync

    local function v76(p44) -- line: 431
        -- upvalues: p41 (copy), v74 (copy), v75 (copy), u5 (copy)
        if v74 then
            local v77 = type(p44) == "string" and string.match(p44, "%d%d%d+") or nil
            local v78 = v77 and v74[v77]

            if v78 then
                p41[#p41 + 1] = {
                    u5.CODES.ASSET,
                    v78
                }
            end
        end

        if v75 then
            v75.add(p44)
        end
    end

    pcall(PreloadAsync, ContentProvider, p40, v76)

    if v75 then
        v75.flush(p41, p43 or "PreloadAsync_UnifiedScan")
    end
end

function t1.deepRoots() -- line: 448
    -- upvalues: CoreGui3 (ref)
    return CoreGui3 and {
        game,
        CoreGui3
    } or { game }
end

function t1.start(p45, p46, p47) -- line: 452
    -- upvalues: Players (copy), u5 (copy), CoreGui3 (ref), t3 (copy), watchGuis (copy), relPath (copy), scanCustomAssets (copy)
    local Detections = p46.Detections
    local GuiFingerprint = Detections.GuiFingerprint

    if not GuiFingerprint or GuiFingerprint.Enabled == false then
        task.spawn(function() -- line: 458
            -- upvalues: u5 (copy)
            while true do
                u5.beat(5)
                task.wait(3)
            end
        end)
    else
        task.spawn(watchGuis, p45, GuiFingerprint, p47)
    end

    local ClientMover = Detections.ClientMover
    local LocalPlayer, hook

    if ClientMover and ClientMover.Enabled then
        LocalPlayer = Players.LocalPlayer

        if LocalPlayer then
            function hook(p48) -- line: 201
                -- upvalues: p45 (copy), ClientMover (copy), u5 (copy), t3 (copy), relPath (copy)
                if ClientMover.CheckMovers == false then
                    return
                end

                p48.DescendantAdded:Connect(function(p49) -- line: 203
                    -- upvalues: p45 (copy), ClientMover (copy), u5 (copy), t3 (copy), relPath (copy), p48 (copy)
                    if t3[p49.ClassName] then
                        task.delay(ClientMover.VerifyDelay or 0, function() -- line: 207
                            -- upvalues: p45 (copy), u5 (copy), relPath (copy), p48 (copy), p49 (copy)
                            if p49.Parent and p49:IsDescendantOf(p48) then
                                local v80 = relPath(p49, p48)
                                local v81 = ("%s\n%s\n%s"):format(p49.ClassName, v80, p49.Name)

                                p45(u5.CODES.MOVER, 1, v81, ("MV:%s:%s:%d"):format(v80, p49.ClassName, os.clock() // 10))
                            end
                        end)
                    end
                end)
            end

            if LocalPlayer.Character then
                local Character = LocalPlayer.Character

                if ClientMover.CheckMovers ~= false then
                    Character.DescendantAdded:Connect(function(p50) -- line: 203
                        -- upvalues: p45 (copy), ClientMover (copy), Character (copy), u5 (copy), t3 (copy), relPath (copy)
                        if t3[p50.ClassName] then
                            task.delay(ClientMover.VerifyDelay or 0, function() -- line: 207
                                -- upvalues: p45 (copy), Character (copy), u5 (copy), relPath (copy), p50 (copy)
                                if p50.Parent and p50:IsDescendantOf(Character) then
                                    local v83 = relPath(p50, Character)
                                    local v84 = ("%s\n%s\n%s"):format(p50.ClassName, v83, p50.Name)

                                    p45(u5.CODES.MOVER, 1, v84, ("MV:%s:%s:%d"):format(v83, p50.ClassName, os.clock() // 10))
                                end
                            end)
                        end
                    end)
                end
            end

            LocalPlayer.CharacterAdded:Connect(hook)
        end
    end

    local CustomAsset = Detections.CustomAsset
    local ScanInterval = CustomAsset and CustomAsset.ScanInterval or 3

    task.spawn(function() -- line: 471
        -- upvalues: p45 (copy), p46 (copy), CustomAsset (copy), ScanInterval (copy), u5 (copy), CoreGui3 (ref), scanCustomAssets (copy)
        task.wait(p46.StartupDelay or 3)

        local v85 = false
        local v86 = "PreloadAsync_CoreScan[Startup]"

        while true do
            u5.beat(4)

            if CoreGui3 and not v85 and CustomAsset and CustomAsset.Enabled ~= false then
                v85 = true

                local spawn = task.spawn
                local v87 = v86

                spawn(function() -- line: 480
                    -- upvalues: v85 (ref), v87 (copy), p45 (copy), p46 (copy), CoreGui3 (ref), scanCustomAssets (copy)
                    local t23 = {}
                    local t24 = {
                        CoreGui3
                    }

                    pcall(scanCustomAssets, t24, v87, p46, t23)

                    for _, v88 in ipairs(t23) do
                        p45(v88[1], v88[2], v88[3], v88[4])
                    end

                    v85 = false
                end)
            end

            v86 = "PreloadAsync_CoreScan[Periodic]"
            task.wait((math.max(ScanInterval, 2)))
        end
    end)
end

return table.freeze(t1)
