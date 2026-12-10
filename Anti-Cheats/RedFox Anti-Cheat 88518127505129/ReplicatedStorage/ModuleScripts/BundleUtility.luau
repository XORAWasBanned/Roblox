-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.BundleUtility
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain
local settings = HDAdminMain.settings
local Players = game:GetService("Players")
local AssetService = game:GetService("AssetService")
local t2 = {}
local t3 = {}
local t4 = {}
local t5 = {}
local t1 = {}

function t1.register(p1, p2, p3) -- line: 16
    -- upvalues: t1 (copy), HDAdminMain (copy), settings (copy), t4 (copy), t5 (copy)
    local t6 = {
        p1,
        p2,
        p3
    }

    t4[p1] = t6
    t5[tostring(p2)] = t6

    local v1 = p1:sub(1, 1):lower() .. p1:sub(2)
    local v2 = p3 and p3.Rank

    local function getPrefixes() -- line: 22
        -- upvalues: v2 (copy), settings (copy)
        if v2 then
            return { settings.Prefix }
        end

        return {
            settings.ChatPrefix,
            settings.UniversalPrefix
        }
    end

    local v3 = (not v2 or not tonumber(v2) or not (v2 > 0)) and 10
    local DisableBoosterBundles = settings.DisableBoosterBundles
    local DisableFunAndBoosterCommands = if not DisableBoosterBundles then settings.DisableFunAndBoosterCommands else nil

    if DisableBoosterBundles or DisableFunAndBoosterCommands then
        DisableFunAndBoosterCommands = not v2
    end

    local v4 = tostring(v1)
    local v5

    if not v2 then
        v5 = "/" .. v4
        v4 = "boosterBundle" .. v4
    end

    return {
        RankLock = false,
        Loopable = false,
        Description = "",
        DisableChatUndo = false,
        Name = v4,
        Override = v5,
        Aliases = {},
        Prefixes = if v2 then { settings.Prefix } else {
            settings.ChatPrefix,
            settings.UniversalPrefix
        },
        Rank = v2 or "Booster",
        Tags = { "fun" },
        Groups = { "Bundle" },
        Contributors = { "ForeverHD" },
        LimitGroupPerMinute = v3,
        DisabledByOwner = DisableFunAndBoosterCommands,
        Args = { "Player" },
        Function = function(_, p5) -- Function | line: 53
            -- upvalues: p1 (copy), v2 (copy), t1 (copy), HDAdminMain (copy)
            local v6 = p5[1]

            if not v2 then
                HDAdminMain:GetModule("cf"):CheckFirstTimeUsing(v6)
            end

            t1.apply(v6, p1)
        end,
        UnFunction = function(_, p7) -- UnFunction | line: 61
            -- upvalues: t1 (copy)
            local v7 = p7[1]

            t1.unapply(v7)
        end
    }
end

function t1.getDetail(p8) -- line: 69
    -- upvalues: t4 (copy), t5 (copy)
    local v8 = tostring(p8)

    return t4[v8] or t5[v8]
end

function t1.getWebsiteDescription(p9) -- line: 78
    -- upvalues: Players (copy), t2 (copy)
    local Name, Character = p9.Name, p9.Character
    local HDOriginalDescription = Character and Character:FindFirstChild("HDOriginalDescription")

    if HDOriginalDescription then
        task.defer(function() -- line: 83
            -- upvalues: HDOriginalDescription (copy)
            HDOriginalDescription:Destroy()
        end)

        return HDOriginalDescription
    end

    local result = t2[Name]
    local result2 = result

    if not result then
        local function v9() -- line: 90
            -- upvalues: p9 (copy), Players (copy)
            return Players:GetHumanoidDescriptionFromUserId(p9.UserId)
        end

        local ok

        ok, result = pcall(v9)

        if not ok then
            return false, result
        end

        result2 = result
        t2[Name] = result
        p9:GetPropertyChangedSignal("Parent"):Once(function() -- line: 98
            -- upvalues: Name (copy), result2 (ref), t2 (copy)
            t2[Name] = nil
            result2:Destroy()
        end)
    end

    return result2
end

function t1.unapply(p10) -- line: 106
    -- upvalues: t1 (copy)
    local v10, v11 = t1.getWebsiteDescription(p10)

    if not v10 then
        return false, v11
    end

    local Character = p10.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return false, "Missing humanoid"
    end

    local function v12() -- line: 116
        -- upvalues: v10 (copy), Humanoid (copy)
        Humanoid:ApplyDescriptionReset(v10, Enum.AssetTypeVerification.Always)
    end

    local ok, result = pcall(v12)

    return ok, result
end

function t1.getBundleDescription(p11) -- line: 122
    -- upvalues: Players (copy), AssetService (copy), t3 (copy)
    local v13 = tostring(p11)
    local v14 = t3[v13]

    if v14 then
        return v14
    end

    local function v15() -- line: 128
        -- upvalues: p11 (copy), AssetService (copy)
        return AssetService:GetBundleDetailsAsync(p11)
    end

    local ok, result = pcall(v15)

    if not ok then
        return false, result
    end

    local Id, Id2

    for _, v16 in pairs(result.Items) do
        if v16.Type == "UserOutfit" then
            local Id3 = v16.Id

            Id = Id3
            Id2 = Id3
            break
        end
    end

    if not Id2 then
        return false, "Missing Bundle Outfit"
    end

    local function v17() -- line: 144
        -- upvalues: Id (ref), Players (copy)
        return Players:GetHumanoidDescriptionFromOutfitId(Id)
    end

    local ok2, result2 = pcall(v17)

    if not ok2 then
        return false, result2
    end

    t3[v13] = result2

    return result2
end

function t1.apply(p12, p13) -- line: 154
    -- upvalues: t1 (copy), HDAdminMain (copy), settings (copy)
    local Humanoid = HDAdminMain:GetModule("cf"):GetHumanoid(p12)

    if Humanoid then
        Humanoid:UnequipTools()
    end

    local v18 = t1.getDetail(p13)
    local v19 = v18[2]
    local v20 = v18[3] or {}
    local IgnoreAccessories = v20.IgnoreAccessories
    local t8 = {}

    if typeof(IgnoreAccessories) == "table" then
        for _, v21 in pairs(IgnoreAccessories) do
            t8[v21] = true
        end
    end

    local IgnoreBodyParts = v20.IgnoreBodyParts
    local t9 = {}

    if typeof(IgnoreBodyParts) == "table" then
        for _, v22 in pairs(IgnoreBodyParts) do
            t9[v22] = true
        end
    end

    local RemoveBodyParts = v20.RemoveBodyParts
    local t10 = {}

    if typeof(RemoveBodyParts) == "table" then
        for _, v23 in pairs(RemoveBodyParts) do
            t10[v23] = true
        end
    end

    local v24, v25 = t1.getWebsiteDescription(p12)

    if not v24 then
        return false, v25
    end

    local v26, v27 = t1.getBundleDescription(v19)

    if not v26 then
        return false, v27
    end

    local clone = v26:Clone()

    for _, child in pairs(v24:GetChildren()) do
        if child:IsA("AccessoryDescription") then
            local Name = child.AccessoryType.Name

            if IgnoreAccessories ~= true and not t8[Name] then
                child:Clone().Parent = clone
            end
        elseif child:IsA("BodyPartDescription") then
            local Name = child.BodyPart.Name

            if IgnoreBodyParts ~= true and not t9[Name] then
                local child2

                for _, child3 in pairs(clone:GetChildren()) do
                    if child3:IsA("BodyPartDescription") and child3.BodyPart == child.BodyPart then
                        child2 = child3
                    end
                end

                if child2 then
                    child2.Color = child.Color
                else
                    child:Clone().Parent = clone
                end
            end

            if t10[Name] then
                clone[Name] = v24[Name]
            end
        end
    end

    local t11 = {
        "ClimbAnimation",
        "FallAnimation",
        "IdleAnimation",
        "JumpAnimation",
        "MoodAnimation",
        "RunAnimation",
        "SwimAnimation",
        "WalkAnimation",
        "GraphicTShirt",
        "Pants",
        "Shirt"
    }

    for _, v28 in pairs(t11) do
        clone[v28] = v24[v28]
    end

    local function splitByCapitals(p14) -- line: 234
        return p14:gsub("(%u)", " %1"):gsub("^%s", ""):split(" ")
    end

    local v29 = settings.ScaleLimit or 5

    for v30, v31 in pairs(v20) do
        if v30:sub(1, 5) == "Scale" then
            local v32 = if v29 < v31 then v29 else v31
            local v33 = v30:sub(6):gsub("(%u)", " %1"):gsub("^%s", ""):split(" ")

            for _, v34 in pairs(v33) do
                clone[v34 .. "Scale"] = v32
            end
        end
    end

    local Character = p12.Character
    local v35

    if Character then
        v35 = Character:FindFirstChild("Humanoid")
        Character:FindFirstChild("HDOriginalDescription")
    else
        v35 = Character
    end

    local function v36() -- line: 264
        -- upvalues: clone (copy), v35 (ref)
        v35:ApplyDescriptionReset(clone, Enum.AssetTypeVerification.Always)
    end

    local ok, result = pcall(v36)

    clone:Destroy()

    if ok then
        return true
    end

    return false, result
end

return t1
