-- Script Path: game:GetService("ReplicatedFirst")[""]
-- Took 0.05s to decompile.
-- Executor: Delta (1.0.729.838)

local v_u_1 = game:GetService("ContentProvider")
local v_u_2 = game:GetService("LogService")
local v_u_3 = game:GetService("CoreGui")
local v_u_4 = game:GetService("GuiService")
local v_u_5 = game:GetService("UserInputService")
local v_u_6 = game:GetService("RunService")
local v_u_7 = game:GetService("Workspace")
local v_u_8 = game:GetService("Players")
local v_u_9 = game:GetService("ReplicatedStorage")
local v_u_10 = game:GetService("TextChatService")
local v_u_11 = string.find
local v_u_12 = string.lower
local v_u_13 = v_u_6:IsStudio()
local v_u_14 = nil
pcall(function()
    -- upvalues: (copy) v_u_8, (ref) v_u_14
    local v15 = v_u_8.LocalPlayer
    if v15 then
        v_u_14 = v15:FindFirstChildOfClass("PlayerGui") or v15:WaitForChild("PlayerGui", 5)
    end
end)
local v_u_16 = {
    {
        ["name"] = "Infinite Yield Settings Structure",
        ["required"] = nil,
        ["minimum"] = 3,
        ["required"] = {
            "KeybindsFrame",
            "PositionsFrame",
            "AliasesFrame",
            "PluginsFrame",
            "CMDs"
        }
    },
    {
        ["name"] = "Infinite Yield Main Structure",
        ["required"] = nil,
        ["minimum"] = 2,
        ["required"] = { "Cmdbar", "CMDs", "Settings" }
    }
}
local v_u_17 = {
    ["infinite yield fe v"] = 8,
    ["command bar"] = 5,
    ["keep menu open"] = 3,
    ["edit theme"] = 3,
    ["edit keybinds"] = 3,
    ["edit aliases"] = 3,
    ["manage plugins"] = 3,
    ["edit/goto waypoints"] = 3,
    ["click to bind"] = 2,
    ["create toggle"] = 2,
    ["plugins are .iy files"] = 5,
    ["edge // zwolf"] = 8,
    ["my peanits"] = 5,
    ["server announcement"] = 4,
    ["edit event binds"] = 3,
    ["makes you fly"] = 3,
    ["go through objects"] = 3,
    ["invite to the infinite yield discord server."] = 5,
    ["edge // zwolf // moon // toon // peyton // atp"] = 8,
    ["download plugins from the iy discord"] = 5
}
local v_u_18 = {
    ["IntroBackground"] = "IY Intro Frame (Sat\196\177r 753)",
    ["KeybindsFrame"] = "IY Keybinds Frame (Sat\196\177r 784)",
    ["PositionsFrame"] = "IY Positions Frame (Sat\196\177r 1151)",
    ["AliasesFrame"] = "IY Aliases Frame (Sat\196\177r 1272)",
    ["PluginsFrame"] = "IY Plugins Frame (Sat\196\177r 1363)",
    ["AliasHint"] = "IY Alias Hint Label (Sat\196\177r 1586)",
    ["PluginsHint"] = "IY Plugins Hint Label (Sat\196\177r 257)",
    ["PositionsHint"] = "IY Positions Hint Label (Sat\196\177r 258)",
    ["CMDs"] = "IY Komut Listesi ScrollingFrame (Sat\196\177r 722)"
}
local v_u_19 = {
    "edge // zwolf",
    "infinite yield fe v",
    "plugins are .iy files",
    "command bar",
    "keep menu open",
    "notification title",
    "notification text",
    "server announcement",
    "infyiff.github.io",
    "jerk off",
    "in the stripped club",
    "my peanits",
    "add aliases by using the \'addalias\' command",
    "click the button below and press a key/mouse button",
    "plugins are .iy files and should be located in the \'workspace\' folder",
    "type the name of the plugin file you want to add below",
    "dark dex",
    "darkdex",
    "dex explorer",
    "dex++",
    "jjsploit",
    "wearedevs",
    "xeno",
    "novahub",
    "qiihub",
    "shattervast",
    "nameless admin",
    "namelessadmin",
    "nameless-admin",
    "filteringenabled/namelessadmin",
    "pnpvkkdpfd",
    "join the discord server!",
    "edit keybinds",
    "edit theme",
    "edit/goto waypoints",
    "manage plugins",
    "edit event binds",
    "makes you fly",
    "go through objects",
    "invite to the infinite yield discord server.",
    "edge // zwolf // moon // toon // peyton // atp",
    "download plugins from the iy discord"
}
local v_u_20 = {
    ["5147695474"] = "bindsandplugins.png",
    ["5054663650"] = "close.png",
    ["5147488658"] = "editaliases.png",
    ["129697930"] = "editkeybinds.png",
    ["4911962991"] = "edittheme.png",
    ["5147488592"] = "editwaypoints.png",
    ["4113050383"] = "imgstudiopluginlogo.png",
    ["1352543873"] = "logo.png",
    ["2406617031"] = "minimize.png",
    ["6234691350"] = "pin.png",
    ["3523243755"] = "reference.png",
    ["1204397029"] = "settings.png",
    ["4908465318"] = "IY Core Icon Asset",
    ["148840371"] = "IY Audio Asset 148840371",
    ["5918726674"] = "IY Audio Asset 5918726674",
    ["282574440"] = "IY Audio Asset 282574440",
    ["72042024"] = "IY Audio Asset 72042024",
    ["698251653"] = "IY Audio Asset 698251653",
    ["6015897843"] = "NovaHub UI Shadow",
    ["6598801908"] = "WeAreDevs UI Shadow",
    ["7072718307"] = "Xeno UI Background",
    ["474172996"] = "Dark Dex Slant Icon",
    ["588745174"] = "Dark Dex Icon",
    ["274948834"] = "Dark Dex Explorer Icon",
    ["4914145962"] = "KRNL Logo Asset",
    ["4914150793"] = "KRNL UI Panel Asset",
    ["6026579644"] = "KRNL Splash Screen Asset",
    ["6031097387"] = "Fluxus Logo Asset",
    ["6031097480"] = "Fluxus UI Shadow Asset",
    ["9093098249"] = "Fluxus Panel Background Asset",
    ["8739746828"] = "Evon UI Shadow Asset",
    ["8739775508"] = "Evon Logo Asset",
    ["8817352175"] = "Evon Panel Asset",
    ["9032698258"] = "Hydrogen Mobile UI Asset",
    ["12154702488"] = "Hydrogen Logo Asset",
    ["7784897985"] = "Arceus X UI Panel Asset",
    ["7784898120"] = "Arceus X Logo Asset",
    ["6031098234"] = "Script-Ware UI Asset",
    ["6031099012"] = "Script-Ware Background Asset",
    ["4946485832"] = "ProtoSmasher UI Asset",
    ["15687234901"] = "Solara/Wave UI Asset",
    ["15687235100"] = "Solara Logo Asset",
    ["13421897234"] = "Codex UI Asset",
    ["13466394554"] = "Delta Mobile UI Asset",
    ["13466395001"] = "Delta Logo Asset",
    ["11204538762"] = "Electron UI Shadow Asset",
    ["10845321987"] = "Comet UI Asset",
    ["9871234567"] = "Luna UI Asset",
    ["14523678901"] = "Synapse Z UI Asset",
    ["14523679100"] = "Synapse Z Background",
    ["8234512876"] = "Celery UI Asset",
    ["3523246891"] = "JJSploit UI Asset 2",
    ["3523247002"] = "JJSploit Logo New"
}
local v_u_21 = {
    ["TopBarApp"] = true,
    ["UniversalShareSheetScreenGuiRoot"] = true,
    ["CoreScriptLocalization"] = true,
    ["CaptureManager"] = true,
    ["CaptureOverlay"] = true,
    ["DevConsoleMaster"] = true,
    ["Drawing"] = true,
    ["ExperienceChat"] = true,
    ["FoundationOverlay"] = true,
    ["HeadsetDisconnectedDialog"] = true,
    ["ImmersiveBrandedAds"] = true,
    ["InExperienceInterventionApp"] = true,
    ["InGameFullscreenTitleBarScreen"] = true,
    ["MomentsCreationFlow"] = true,
    ["PlayerList"] = true,
    ["PurchasePromptApp"] = true,
    ["RewardedVideoAdPlayer"] = true,
    ["RobloxGui"] = true,
    ["RobloxNetworkPauseNotification"] = true,
    ["RobloxPromptGui"] = true,
    ["ScreenshotsCarousel"] = true,
    ["ShortcutBar"] = true,
    ["SystemScrim"] = true,
    ["TeleportEffectGui"] = true,
    ["_DeviceTestGui"] = true,
    ["_FullscreenTestGui"] = true,
    ["CursorContainer"] = true,
    ["FoundationCursorContainer"] = true,
    ["Toast"] = true,
    ["RobloxReplay"] = true,
    ["VoiceChatPrompt"] = true,
    ["EmotesMenu"] = true,
    ["InspectMenu"] = true,
    ["PurchasePrompt"] = true,
    ["SafetyCheck"] = true,
    ["CoreGui"] = true,
    ["KLAXXON_OWNER_PILL"] = true,
    ["KLAXXON_PANEL"] = true,
    ["KLAXXON_SURVEILLANCE"] = true,
    ["KLAXXON_NOTIFICATION"] = true
}
local v_u_22 = {
    ["IY_LOADED"] = true,
    ["iyassets"] = true,
    ["ScaledHolder"] = true,
    ["CMDsF"] = true,
    ["Cmdbar"] = true,
    ["IYMouse"] = true,
    ["shade1"] = true,
    ["shade2"] = true,
    ["shade3"] = true,
    ["text1"] = true,
    ["text2"] = true,
    ["DexGui"] = true,
    ["DexExecuted"] = true,
    ["DarkDex"] = true,
    ["DarkDexV3"] = true,
    ["DarkDexV5"] = true,
    ["DexV3"] = true,
    ["DexV5"] = true,
    ["KeybindsFrame"] = true,
    ["PluginsFrame"] = true,
    ["PositionsFrame"] = true,
    ["AliasesFrame"] = true,
    ["anniblockspam"] = true,
    ["Loopvoid"] = true,
    ["Loopkill"] = true,
    ["Loopbring"] = true,
    ["Loopbanish"] = true,
    ["Loopcuff"] = true,
    ["loopgrab"] = true,
    ["Loopstand"] = true,
    ["Looptornado"] = true,
    ["Loopmute"] = true,
    ["Loopglitch"] = true,
    ["IYLOADED"] = true,
    ["commandcount"] = true,
    ["mobilefly"] = true,
    ["FakeLag"] = true,
    ["_G.IY_DEBUG"] = true,
    ["currentVersion"] = true,
    ["waxwritefile"] = true,
    ["waxreadfile"] = true,
    ["waxgetcustomasset"] = true
}
local v_u_23 = {}
local v_u_24 = {}
local v_u_25 = {}
local v_u_26 = true
local function v_u_39(p27, p28, p29, p_u_30, p31) -- name: reportDetection
    -- upvalues: (copy) v_u_24, (copy) v_u_23, (copy) v_u_13
    v_u_24[p28] = (v_u_24[p28] or 0) + 1
    local v32 = p28 .. "::" .. p27
    if not v_u_23[v32] then
        v_u_23[v32] = true
        local v33 = p29 or "SEC-03-L0"
        local v34 = p31 or "Otomatik Tarama / Event Dinleyici"
        local v35 = os.date("%H:%M:%S")
        local v36 = "\226\148\140\226\148\128\226\148\128\226\148\128 \240\159\155\161\239\184\143 KLAXXON V2 FULL-HOOK SECURITY SYSTEM " .. (v_u_13 and "[STUDIO TEST]" or "[ANA OYUN / LIVE GAME]") .. " | ASSET TESP\196\176T KARTI \226\148\128\226\148\128\226\148\128\226\148\144"
        local v_u_37 = "Yok / Engine Level"
        if p_u_30 then
            if typeof(p_u_30) == "Instance" then
                pcall(function()
                    -- upvalues: (ref) v_u_37, (copy) p_u_30
                    v_u_37 = p_u_30:GetFullName() .. " (Class: " .. p_u_30.ClassName .. ")"
                end)
            else
                v_u_37 = tostring(p_u_30)
            end
        end
        local v38 = "\n" .. v36 .. "\n\226\148\130 \226\143\176 Zaman             : " .. v35 .. "\n\226\148\130 \240\159\147\141 Katman / B\195\182l\195\188m    : " .. p28 .. "\n\226\148\130 \240\159\155\160\239\184\143 Tespit API / Metot: " .. v34 .. "\n\226\148\130 \226\154\160\239\184\143 Tespit Edilen     : " .. p27 .. "\n\226\148\130 \240\159\148\145 Hata Kodu         : KLAXXON-" .. v33 .. "\n\226\148\130 \240\159\147\130 Hedef \195\150\196\159e / URL   : " .. v_u_37 .. "\n\226\148\130 \240\159\150\165\239\184\143 \195\135al\196\177\197\159ma Ortam\196\177    : " .. (v_u_13 and "Roblox Studio Test Modu" or "Canl\196\177 Oyuncu Sunucusu (Ana Oyun)") .. "\n\226\148\130 \226\155\148 Al\196\177nan Aksiyon     : CEZA YOK (Sadece Konsol Uyar\196\177s\196\177)\n\226\148\148\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\152"
        warn(v38)
        print("[KLAXXON V2 HOOK DETECT] Katman: " .. p28 .. " | Metot: " .. v34 .. " | Tespit: " .. p27 .. " | Kod: KLAXXON-" .. v33 .. " | \195\150\196\159e: " .. v_u_37)
    end
end
local function v_u_45(p_u_40) -- name: scanIYStructure
    -- upvalues: (copy) v_u_11, (copy) v_u_16, (copy) v_u_39
    if not p_u_40 then
        return false
    end
    if v_u_11(p_u_40.Name, "KLAXXON") then
        return false
    end
    for _, v41 in ipairs(v_u_16) do
        local v42 = 0
        for _, v_u_43 in ipairs(v41.required) do
            local v_u_44 = false
            pcall(function()
                -- upvalues: (ref) v_u_44, (copy) p_u_40, (copy) v_u_43
                v_u_44 = p_u_40:FindFirstChild(v_u_43, true) ~= nil
            end)
            if v_u_44 then
                v42 = v42 + 1
            end
        end
        if v41.minimum <= v42 then
            v_u_39(v41.name .. " Yap\196\177sal GUI Fingerprint Yakaland\196\177 (" .. v42 .. "/" .. #v41.required .. ")", "IY Structural GUI Fingerprint", "SEC-03-901", p_u_40, "Recursive GUI Structure Analysis")
            return true
        end
    end
    return false
end
local function v_u_58(p_u_46) -- name: calculateIYTextScore
    -- upvalues: (copy) v_u_12, (copy) v_u_17, (copy) v_u_11
    if not p_u_46 then
        return 0, {}
    end
    local v_u_47 = 0
    local v_u_48 = {}
    pcall(function()
        -- upvalues: (copy) p_u_46, (ref) v_u_12, (ref) v_u_17, (ref) v_u_11, (copy) v_u_48, (ref) v_u_47
        for _, v49 in ipairs(p_u_46:GetDescendants()) do
            if v49:IsA("TextLabel") or (v49:IsA("TextButton") or v49:IsA("TextBox")) then
                local v50 = v_u_12
                local v51 = v49.Text or ""
                local v52 = v50((tostring(v51)))
                local v53 = v_u_12
                local v54 = v49.PlaceholderText or ""
                local v55 = v52 .. " " .. v53((tostring(v54)))
                for v56, v57 in pairs(v_u_17) do
                    if v_u_11(v55, v56, 1, true) and not v_u_48[v56] then
                        v_u_48[v56] = true
                        v_u_47 = v_u_47 + v57
                    end
                end
            end
        end
    end)
    return v_u_47, v_u_48
end
local function v_u_64(p59) -- name: runIYScoreScan
    -- upvalues: (copy) v_u_11, (copy) v_u_58, (copy) v_u_39
    if p59 then
        if not v_u_11(p59.Name, "KLAXXON") then
            local v60, v61 = v_u_58(p59)
            if v60 >= 8 then
                local v62 = {}
                for v63 in pairs(v61) do
                    table.insert(v62, v63)
                end
                v_u_39("IY Davran\196\177\197\159sal UI Fingerprint: Skor=" .. tostring(v60) .. " | \196\176mzalar=" .. table.concat(v62, ", "), "IY Weighted UI Detection", "SEC-03-902", p59, "Weighted Text Fingerprint")
            end
        end
    else
        return
    end
end
local function v85() -- name: scanExistingContainers
    -- upvalues: (ref) v_u_14, (copy) v_u_3, (copy) v_u_45, (copy) v_u_64, (copy) v_u_11, (copy) v_u_39, (copy) v_u_21, (copy) v_u_7, (copy) v_u_18, (copy) v_u_12, (copy) v_u_19
    pcall(function()
        -- upvalues: (ref) v_u_14, (ref) v_u_3, (ref) v_u_45, (ref) v_u_64, (ref) v_u_11, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
        local v_u_65 = {}
        if v_u_14 then
            local v66 = v_u_14
            table.insert(v_u_65, v66)
        end
        local v67 = v_u_3
        table.insert(v_u_65, v67)
        local v68 = gethui
        if typeof(v68) == "function" then
            pcall(function()
                -- upvalues: (copy) v_u_65
                local v69 = v_u_65
                local v70 = gethui
                table.insert(v69, v70())
            end)
        end
        local v71 = get_hidden_gui
        if typeof(v71) == "function" then
            pcall(function()
                -- upvalues: (copy) v_u_65
                local v72 = v_u_65
                local v73 = get_hidden_gui
                table.insert(v72, v73())
            end)
        end
        for _, v74 in ipairs(v_u_65) do
            if v74 then
                v_u_45(v74)
                v_u_64(v74)
                for _, v_u_75 in ipairs(v74:GetDescendants()) do
                    pcall(function()
                        -- upvalues: (copy) v_u_75, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                        if v_u_75 then
                            local v76 = v_u_75.Name
                            if v_u_11(v76, "KLAXXON") or v_u_75.Parent and v_u_11(v_u_75.Parent.Name, "KLAXXON") then
                                return
                            else
                                if v_u_75:IsA("ScreenGui") then
                                    local v77
                                    if v_u_75.Parent == v_u_3 then
                                        v77 = true
                                    else
                                        local v78 = gethui
                                        if typeof(v78) == "function" and v_u_75.Parent == gethui() then
                                            v77 = true
                                        else
                                            local v79 = get_hidden_gui
                                            v77 = typeof(v79) == "function" and v_u_75.Parent == get_hidden_gui() and true or v_u_75:IsDescendantOf(v_u_3)
                                        end
                                    end
                                    if v77 and v_u_75.DisplayOrder >= 2000000000 then
                                        v_u_39("Exploit ScreenGui Max DisplayOrder Yakaland\196\177", "V5 Max DisplayOrder Tespiti", "SEC-03-805", v_u_75, "ScreenGui.DisplayOrder Taramas\196\177 (CoreGui / Hidden GUI)")
                                        return
                                    end
                                    if v_u_11(v76, "_DPP_", 1, true) or v_u_11(v76, "_DPP", 1, true) then
                                        v_u_39("Dark Dex / Dex++ ScreenGui Yakaland\196\177: " .. v76, "V7 Dark Dex Prefix Tespiti", "SEC-03-806", v_u_75, "ScreenGui Name Prefix _DPP_ Scan")
                                        return
                                    end
                                    if v77 and v_u_11(v76, "[^%w_]") then
                                        v_u_39("Exploit RandomString GUI \196\176mi Yakaland\196\177: " .. v76, "V7 Exploit RandomString Name Tespiti", "SEC-03-807", v_u_75, "ScreenGui Special Character Regex Scan (CoreGui / Hidden GUI)")
                                        return
                                    end
                                    if v77 and not v_u_21[v76] then
                                        v_u_39("CoreGui Whitelist D\196\177\197\159\196\177 Exploit GUI Yakaland\196\177: " .. v76, "V7 CoreGui Whitelist Violation", "SEC-03-808", v_u_75, "CoreGui ScreenGui Whitelist Scan")
                                    end
                                end
                                if v_u_75:IsDescendantOf(v_u_7) == false and (v_u_75:IsDescendantOf(v_u_3) == false and v_u_75.Parent) then
                                    local v80 = v_u_75.Parent.Name
                                    if v80 == "PlayerScripts" or (v80 == "PlayerModule" or (v80 == "CameraModule" or v80 == "MouseLockController")) then
                                        return
                                    end
                                end
                                local v81 = v_u_75.Name
                                if v_u_18[v81] then
                                    v_u_39("IY Sabit Nesne Ad\196\177 Yakaland\196\177: " .. v81 .. " (" .. v_u_18[v81] .. ")", "V4 0ms Sabit Nesne \196\176smi Tespiti", "SEC-03-602", v_u_75, "DescendantAdded / GetDescendants Taramas\196\177")
                                elseif v_u_75:IsA("TextLabel") or (v_u_75:IsA("TextBox") or v_u_75:IsA("TextButton")) then
                                    local v82 = v_u_12(v_u_75.Text or "")
                                    local v83 = v_u_12(v_u_75.PlaceholderText or "")
                                    for _, v84 in ipairs(v_u_19) do
                                        if v_u_11(v82, v84, 1, true) or v_u_11(v83, v84, 1, true) then
                                            v_u_39("UI Metin \196\176\195\167eri\196\159i Yakaland\196\177: \"" .. v84 .. "\"", "V4 UI Metin Tespiti", "SEC-03-604", v_u_75, "TextLabel/TextBox Metin Taramas\196\177")
                                            return
                                        end
                                    end
                                end
                            end
                        else
                            return
                        end
                    end)
                end
            end
        end
    end)
end
task.defer(v85)
pcall(function()
    -- upvalues: (copy) v_u_11, (copy) v_u_3, (copy) v_u_39, (copy) v_u_21, (copy) v_u_7, (copy) v_u_18, (copy) v_u_12, (copy) v_u_19, (copy) v_u_45, (copy) v_u_64, (copy) v_u_25
    game.DescendantAdded:Connect(function(p_u_86)
        -- upvalues: (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19, (ref) v_u_45, (ref) v_u_64, (ref) v_u_25
        pcall(function()
            -- upvalues: (copy) p_u_86, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
            if p_u_86 then
                local v87 = p_u_86.Name
                if v_u_11(v87, "KLAXXON") or p_u_86.Parent and v_u_11(p_u_86.Parent.Name, "KLAXXON") then
                    return
                else
                    if p_u_86:IsA("ScreenGui") then
                        local v88
                        if p_u_86.Parent == v_u_3 then
                            v88 = true
                        else
                            local v89 = gethui
                            if typeof(v89) == "function" and p_u_86.Parent == gethui() then
                                v88 = true
                            else
                                local v90 = get_hidden_gui
                                v88 = typeof(v90) == "function" and p_u_86.Parent == get_hidden_gui() and true or p_u_86:IsDescendantOf(v_u_3)
                            end
                        end
                        if v88 and p_u_86.DisplayOrder >= 2000000000 then
                            v_u_39("Exploit ScreenGui Max DisplayOrder Yakaland\196\177", "V5 Max DisplayOrder Tespiti", "SEC-03-805", p_u_86, "ScreenGui.DisplayOrder Taramas\196\177 (CoreGui / Hidden GUI)")
                            return
                        end
                        if v_u_11(v87, "_DPP_", 1, true) or v_u_11(v87, "_DPP", 1, true) then
                            v_u_39("Dark Dex / Dex++ ScreenGui Yakaland\196\177: " .. v87, "V7 Dark Dex Prefix Tespiti", "SEC-03-806", p_u_86, "ScreenGui Name Prefix _DPP_ Scan")
                            return
                        end
                        if v88 and v_u_11(v87, "[^%w_]") then
                            v_u_39("Exploit RandomString GUI \196\176mi Yakaland\196\177: " .. v87, "V7 Exploit RandomString Name Tespiti", "SEC-03-807", p_u_86, "ScreenGui Special Character Regex Scan (CoreGui / Hidden GUI)")
                            return
                        end
                        if v88 and not v_u_21[v87] then
                            v_u_39("CoreGui Whitelist D\196\177\197\159\196\177 Exploit GUI Yakaland\196\177: " .. v87, "V7 CoreGui Whitelist Violation", "SEC-03-808", p_u_86, "CoreGui ScreenGui Whitelist Scan")
                        end
                    end
                    if p_u_86:IsDescendantOf(v_u_7) == false and (p_u_86:IsDescendantOf(v_u_3) == false and p_u_86.Parent) then
                        local v91 = p_u_86.Parent.Name
                        if v91 == "PlayerScripts" or (v91 == "PlayerModule" or (v91 == "CameraModule" or v91 == "MouseLockController")) then
                            return
                        end
                    end
                    local v92 = p_u_86.Name
                    if v_u_18[v92] then
                        v_u_39("IY Sabit Nesne Ad\196\177 Yakaland\196\177: " .. v92 .. " (" .. v_u_18[v92] .. ")", "V4 0ms Sabit Nesne \196\176smi Tespiti", "SEC-03-602", p_u_86, "DescendantAdded / GetDescendants Taramas\196\177")
                    elseif p_u_86:IsA("TextLabel") or (p_u_86:IsA("TextBox") or p_u_86:IsA("TextButton")) then
                        local v93 = v_u_12(p_u_86.Text or "")
                        local v94 = v_u_12(p_u_86.PlaceholderText or "")
                        for _, v95 in ipairs(v_u_19) do
                            if v_u_11(v93, v95, 1, true) or v_u_11(v94, v95, 1, true) then
                                v_u_39("UI Metin \196\176\195\167eri\196\159i Yakaland\196\177: \"" .. v95 .. "\"", "V4 UI Metin Tespiti", "SEC-03-604", p_u_86, "TextLabel/TextBox Metin Taramas\196\177")
                                return
                            end
                        end
                    end
                end
            else
                return
            end
        end)
        if p_u_86:IsA("ScreenGui") or p_u_86:IsA("Frame") then
            v_u_45(p_u_86)
            v_u_64(p_u_86)
            pcall(function()
                -- upvalues: (ref) v_u_25, (copy) p_u_86
                v_u_25[p_u_86] = os.clock()
            end)
        end
    end)
    game.DescendantRemoving:Connect(function(p_u_96)
        -- upvalues: (ref) v_u_25, (ref) v_u_39, (ref) v_u_18
        pcall(function()
            -- upvalues: (ref) v_u_25, (copy) p_u_96, (ref) v_u_39, (ref) v_u_18
            if v_u_25[p_u_96] then
                local v97 = (os.clock() - v_u_25[p_u_96]) * 10
                local v98 = math.floor(v97) / 10
                local v99 = v_u_39
                local v100 = p_u_96.Name
                v99("Exploit GUI Silme Tespiti: " .. tostring(v100) .. " (" .. v98 .. "s sonra silindi)", "V8 DescendantRemoving GUI Silme Tespiti", "SEC-03-950", p_u_96, "game.DescendantRemoving (\197\158\195\188pheli GUI Silme \196\176zleyicisi)")
                v_u_25[p_u_96] = nil
            end
            if v_u_18[p_u_96.Name] then
                v_u_39("IY Sabit Nesne Silme Tespiti: " .. p_u_96.Name, "V8 DescendantRemoving IY Nesne Silme", "SEC-03-951", p_u_96, "game.DescendantRemoving (IY Sabit \196\176sim Silme)")
            end
        end)
    end)
    v_u_3.DescendantAdded:Connect(function(p_u_101)
        -- upvalues: (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19, (ref) v_u_45, (ref) v_u_64, (ref) v_u_25
        pcall(function()
            -- upvalues: (copy) p_u_101, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
            if p_u_101 then
                local v102 = p_u_101.Name
                if v_u_11(v102, "KLAXXON") or p_u_101.Parent and v_u_11(p_u_101.Parent.Name, "KLAXXON") then
                    return
                else
                    if p_u_101:IsA("ScreenGui") then
                        local v103
                        if p_u_101.Parent == v_u_3 then
                            v103 = true
                        else
                            local v104 = gethui
                            if typeof(v104) == "function" and p_u_101.Parent == gethui() then
                                v103 = true
                            else
                                local v105 = get_hidden_gui
                                v103 = typeof(v105) == "function" and p_u_101.Parent == get_hidden_gui() and true or p_u_101:IsDescendantOf(v_u_3)
                            end
                        end
                        if v103 and p_u_101.DisplayOrder >= 2000000000 then
                            v_u_39("Exploit ScreenGui Max DisplayOrder Yakaland\196\177", "V5 Max DisplayOrder Tespiti", "SEC-03-805", p_u_101, "ScreenGui.DisplayOrder Taramas\196\177 (CoreGui / Hidden GUI)")
                            return
                        end
                        if v_u_11(v102, "_DPP_", 1, true) or v_u_11(v102, "_DPP", 1, true) then
                            v_u_39("Dark Dex / Dex++ ScreenGui Yakaland\196\177: " .. v102, "V7 Dark Dex Prefix Tespiti", "SEC-03-806", p_u_101, "ScreenGui Name Prefix _DPP_ Scan")
                            return
                        end
                        if v103 and v_u_11(v102, "[^%w_]") then
                            v_u_39("Exploit RandomString GUI \196\176mi Yakaland\196\177: " .. v102, "V7 Exploit RandomString Name Tespiti", "SEC-03-807", p_u_101, "ScreenGui Special Character Regex Scan (CoreGui / Hidden GUI)")
                            return
                        end
                        if v103 and not v_u_21[v102] then
                            v_u_39("CoreGui Whitelist D\196\177\197\159\196\177 Exploit GUI Yakaland\196\177: " .. v102, "V7 CoreGui Whitelist Violation", "SEC-03-808", p_u_101, "CoreGui ScreenGui Whitelist Scan")
                        end
                    end
                    if p_u_101:IsDescendantOf(v_u_7) == false and (p_u_101:IsDescendantOf(v_u_3) == false and p_u_101.Parent) then
                        local v106 = p_u_101.Parent.Name
                        if v106 == "PlayerScripts" or (v106 == "PlayerModule" or (v106 == "CameraModule" or v106 == "MouseLockController")) then
                            return
                        end
                    end
                    local v107 = p_u_101.Name
                    if v_u_18[v107] then
                        v_u_39("IY Sabit Nesne Ad\196\177 Yakaland\196\177: " .. v107 .. " (" .. v_u_18[v107] .. ")", "V4 0ms Sabit Nesne \196\176smi Tespiti", "SEC-03-602", p_u_101, "DescendantAdded / GetDescendants Taramas\196\177")
                    elseif p_u_101:IsA("TextLabel") or (p_u_101:IsA("TextBox") or p_u_101:IsA("TextButton")) then
                        local v108 = v_u_12(p_u_101.Text or "")
                        local v109 = v_u_12(p_u_101.PlaceholderText or "")
                        for _, v110 in ipairs(v_u_19) do
                            if v_u_11(v108, v110, 1, true) or v_u_11(v109, v110, 1, true) then
                                v_u_39("UI Metin \196\176\195\167eri\196\159i Yakaland\196\177: \"" .. v110 .. "\"", "V4 UI Metin Tespiti", "SEC-03-604", p_u_101, "TextLabel/TextBox Metin Taramas\196\177")
                                return
                            end
                        end
                    end
                end
            else
                return
            end
        end)
        if p_u_101:IsA("ScreenGui") or p_u_101:IsA("Frame") then
            v_u_45(p_u_101)
            v_u_64(p_u_101)
            pcall(function()
                -- upvalues: (ref) v_u_25, (copy) p_u_101
                v_u_25[p_u_101] = os.clock()
            end)
        end
    end)
    v_u_3.DescendantRemoving:Connect(function(p_u_111)
        -- upvalues: (ref) v_u_25, (ref) v_u_39
        pcall(function()
            -- upvalues: (ref) v_u_25, (copy) p_u_111, (ref) v_u_39
            if v_u_25[p_u_111] then
                local v112 = (os.clock() - v_u_25[p_u_111]) * 10
                local v113 = math.floor(v112) / 10
                local v114 = v_u_39
                local v115 = p_u_111.Name
                v114("CoreGui Exploit GUI Silme Tespiti: " .. tostring(v115) .. " (" .. v113 .. "s sonra silindi)", "V8 CoreGui DescendantRemoving Tespiti", "SEC-03-952", p_u_111, "CoreGui.DescendantRemoving (CoreGui GUI Silme \196\176zleyicisi)")
                v_u_25[p_u_111] = nil
            end
        end)
    end)
    local v_u_116 = {}
    local v117 = gethui
    if type(v117) == "function" then
        local v118 = hookfunction
        if type(v118) == "function" then
            local v_u_119 = nil
            v_u_119 = hookfunction(gethui, newcclosure(function(...)
                -- upvalues: (ref) v_u_119, (copy) v_u_116, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19, (ref) v_u_45, (ref) v_u_64
                local v_u_120 = v_u_119(...)
                if v_u_120 and not v_u_116[v_u_120] then
                    v_u_116[v_u_120] = true
                    pcall(function()
                        -- upvalues: (copy) v_u_120, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19, (ref) v_u_45, (ref) v_u_64
                        v_u_120.DescendantAdded:Connect(function(p_u_121)
                            -- upvalues: (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19, (ref) v_u_45, (ref) v_u_64
                            pcall(function()
                                -- upvalues: (copy) p_u_121, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                                if p_u_121 then
                                    local v122 = p_u_121.Name
                                    if v_u_11(v122, "KLAXXON") or p_u_121.Parent and v_u_11(p_u_121.Parent.Name, "KLAXXON") then
                                        return
                                    else
                                        if p_u_121:IsA("ScreenGui") then
                                            local v123
                                            if p_u_121.Parent == v_u_3 then
                                                v123 = true
                                            else
                                                local v124 = gethui
                                                if typeof(v124) == "function" and p_u_121.Parent == gethui() then
                                                    v123 = true
                                                else
                                                    local v125 = get_hidden_gui
                                                    v123 = typeof(v125) == "function" and p_u_121.Parent == get_hidden_gui() and true or p_u_121:IsDescendantOf(v_u_3)
                                                end
                                            end
                                            if v123 and p_u_121.DisplayOrder >= 2000000000 then
                                                v_u_39("Exploit ScreenGui Max DisplayOrder Yakaland\196\177", "V5 Max DisplayOrder Tespiti", "SEC-03-805", p_u_121, "ScreenGui.DisplayOrder Taramas\196\177 (CoreGui / Hidden GUI)")
                                                return
                                            end
                                            if v_u_11(v122, "_DPP_", 1, true) or v_u_11(v122, "_DPP", 1, true) then
                                                v_u_39("Dark Dex / Dex++ ScreenGui Yakaland\196\177: " .. v122, "V7 Dark Dex Prefix Tespiti", "SEC-03-806", p_u_121, "ScreenGui Name Prefix _DPP_ Scan")
                                                return
                                            end
                                            if v123 and v_u_11(v122, "[^%w_]") then
                                                v_u_39("Exploit RandomString GUI \196\176mi Yakaland\196\177: " .. v122, "V7 Exploit RandomString Name Tespiti", "SEC-03-807", p_u_121, "ScreenGui Special Character Regex Scan (CoreGui / Hidden GUI)")
                                                return
                                            end
                                            if v123 and not v_u_21[v122] then
                                                v_u_39("CoreGui Whitelist D\196\177\197\159\196\177 Exploit GUI Yakaland\196\177: " .. v122, "V7 CoreGui Whitelist Violation", "SEC-03-808", p_u_121, "CoreGui ScreenGui Whitelist Scan")
                                            end
                                        end
                                        if p_u_121:IsDescendantOf(v_u_7) == false and (p_u_121:IsDescendantOf(v_u_3) == false and p_u_121.Parent) then
                                            local v126 = p_u_121.Parent.Name
                                            if v126 == "PlayerScripts" or (v126 == "PlayerModule" or (v126 == "CameraModule" or v126 == "MouseLockController")) then
                                                return
                                            end
                                        end
                                        local v127 = p_u_121.Name
                                        if v_u_18[v127] then
                                            v_u_39("IY Sabit Nesne Ad\196\177 Yakaland\196\177: " .. v127 .. " (" .. v_u_18[v127] .. ")", "V4 0ms Sabit Nesne \196\176smi Tespiti", "SEC-03-602", p_u_121, "DescendantAdded / GetDescendants Taramas\196\177")
                                        elseif p_u_121:IsA("TextLabel") or (p_u_121:IsA("TextBox") or p_u_121:IsA("TextButton")) then
                                            local v128 = v_u_12(p_u_121.Text or "")
                                            local v129 = v_u_12(p_u_121.PlaceholderText or "")
                                            for _, v130 in ipairs(v_u_19) do
                                                if v_u_11(v128, v130, 1, true) or v_u_11(v129, v130, 1, true) then
                                                    v_u_39("UI Metin \196\176\195\167eri\196\159i Yakaland\196\177: \"" .. v130 .. "\"", "V4 UI Metin Tespiti", "SEC-03-604", p_u_121, "TextLabel/TextBox Metin Taramas\196\177")
                                                    return
                                                end
                                            end
                                        end
                                    end
                                else
                                    return
                                end
                            end)
                            if p_u_121:IsA("ScreenGui") or p_u_121:IsA("Frame") then
                                v_u_45(p_u_121)
                                v_u_64(p_u_121)
                            end
                        end)
                    end)
                end
                return v_u_120
            end))
        end
    end
    local v131 = get_hidden_gui
    if type(v131) == "function" then
        local v132 = hookfunction
        if type(v132) == "function" then
            local v_u_133 = nil
            v_u_133 = hookfunction(get_hidden_gui, newcclosure(function(...)
                -- upvalues: (ref) v_u_133, (copy) v_u_116, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19, (ref) v_u_45, (ref) v_u_64
                local v_u_134 = v_u_133(...)
                if v_u_134 and not v_u_116[v_u_134] then
                    v_u_116[v_u_134] = true
                    pcall(function()
                        -- upvalues: (copy) v_u_134, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19, (ref) v_u_45, (ref) v_u_64
                        v_u_134.DescendantAdded:Connect(function(p_u_135)
                            -- upvalues: (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19, (ref) v_u_45, (ref) v_u_64
                            pcall(function()
                                -- upvalues: (copy) p_u_135, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                                if p_u_135 then
                                    local v136 = p_u_135.Name
                                    if v_u_11(v136, "KLAXXON") or p_u_135.Parent and v_u_11(p_u_135.Parent.Name, "KLAXXON") then
                                        return
                                    else
                                        if p_u_135:IsA("ScreenGui") then
                                            local v137
                                            if p_u_135.Parent == v_u_3 then
                                                v137 = true
                                            else
                                                local v138 = gethui
                                                if typeof(v138) == "function" and p_u_135.Parent == gethui() then
                                                    v137 = true
                                                else
                                                    local v139 = get_hidden_gui
                                                    v137 = typeof(v139) == "function" and p_u_135.Parent == get_hidden_gui() and true or p_u_135:IsDescendantOf(v_u_3)
                                                end
                                            end
                                            if v137 and p_u_135.DisplayOrder >= 2000000000 then
                                                v_u_39("Exploit ScreenGui Max DisplayOrder Yakaland\196\177", "V5 Max DisplayOrder Tespiti", "SEC-03-805", p_u_135, "ScreenGui.DisplayOrder Taramas\196\177 (CoreGui / Hidden GUI)")
                                                return
                                            end
                                            if v_u_11(v136, "_DPP_", 1, true) or v_u_11(v136, "_DPP", 1, true) then
                                                v_u_39("Dark Dex / Dex++ ScreenGui Yakaland\196\177: " .. v136, "V7 Dark Dex Prefix Tespiti", "SEC-03-806", p_u_135, "ScreenGui Name Prefix _DPP_ Scan")
                                                return
                                            end
                                            if v137 and v_u_11(v136, "[^%w_]") then
                                                v_u_39("Exploit RandomString GUI \196\176mi Yakaland\196\177: " .. v136, "V7 Exploit RandomString Name Tespiti", "SEC-03-807", p_u_135, "ScreenGui Special Character Regex Scan (CoreGui / Hidden GUI)")
                                                return
                                            end
                                            if v137 and not v_u_21[v136] then
                                                v_u_39("CoreGui Whitelist D\196\177\197\159\196\177 Exploit GUI Yakaland\196\177: " .. v136, "V7 CoreGui Whitelist Violation", "SEC-03-808", p_u_135, "CoreGui ScreenGui Whitelist Scan")
                                            end
                                        end
                                        if p_u_135:IsDescendantOf(v_u_7) == false and (p_u_135:IsDescendantOf(v_u_3) == false and p_u_135.Parent) then
                                            local v140 = p_u_135.Parent.Name
                                            if v140 == "PlayerScripts" or (v140 == "PlayerModule" or (v140 == "CameraModule" or v140 == "MouseLockController")) then
                                                return
                                            end
                                        end
                                        local v141 = p_u_135.Name
                                        if v_u_18[v141] then
                                            v_u_39("IY Sabit Nesne Ad\196\177 Yakaland\196\177: " .. v141 .. " (" .. v_u_18[v141] .. ")", "V4 0ms Sabit Nesne \196\176smi Tespiti", "SEC-03-602", p_u_135, "DescendantAdded / GetDescendants Taramas\196\177")
                                        elseif p_u_135:IsA("TextLabel") or (p_u_135:IsA("TextBox") or p_u_135:IsA("TextButton")) then
                                            local v142 = v_u_12(p_u_135.Text or "")
                                            local v143 = v_u_12(p_u_135.PlaceholderText or "")
                                            for _, v144 in ipairs(v_u_19) do
                                                if v_u_11(v142, v144, 1, true) or v_u_11(v143, v144, 1, true) then
                                                    v_u_39("UI Metin \196\176\195\167eri\196\159i Yakaland\196\177: \"" .. v144 .. "\"", "V4 UI Metin Tespiti", "SEC-03-604", p_u_135, "TextLabel/TextBox Metin Taramas\196\177")
                                                    return
                                                end
                                            end
                                        end
                                    end
                                else
                                    return
                                end
                            end)
                            if p_u_135:IsA("ScreenGui") or p_u_135:IsA("Frame") then
                                v_u_45(p_u_135)
                                v_u_64(p_u_135)
                            end
                        end)
                    end)
                end
                return v_u_134
            end))
        end
    end
    if syn then
        local v145 = syn.protect_gui
        if type(v145) == "function" then
            local v146 = hookfunction
            if type(v146) == "function" then
                local v_u_147 = nil
                v_u_147 = hookfunction(syn.protect_gui, newcclosure(function(p_u_148)
                    -- upvalues: (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19, (ref) v_u_147
                    if p_u_148 and p_u_148:IsA("ScreenGui") then
                        pcall(function()
                            -- upvalues: (copy) p_u_148, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                            p_u_148.DescendantAdded:Connect(function(p_u_149)
                                -- upvalues: (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                                pcall(function()
                                    -- upvalues: (copy) p_u_149, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                                    if p_u_149 then
                                        local v150 = p_u_149.Name
                                        if v_u_11(v150, "KLAXXON") or p_u_149.Parent and v_u_11(p_u_149.Parent.Name, "KLAXXON") then
                                            return
                                        else
                                            if p_u_149:IsA("ScreenGui") then
                                                local v151
                                                if p_u_149.Parent == v_u_3 then
                                                    v151 = true
                                                else
                                                    local v152 = gethui
                                                    if typeof(v152) == "function" and p_u_149.Parent == gethui() then
                                                        v151 = true
                                                    else
                                                        local v153 = get_hidden_gui
                                                        v151 = typeof(v153) == "function" and p_u_149.Parent == get_hidden_gui() and true or p_u_149:IsDescendantOf(v_u_3)
                                                    end
                                                end
                                                if v151 and p_u_149.DisplayOrder >= 2000000000 then
                                                    v_u_39("Exploit ScreenGui Max DisplayOrder Yakaland\196\177", "V5 Max DisplayOrder Tespiti", "SEC-03-805", p_u_149, "ScreenGui.DisplayOrder Taramas\196\177 (CoreGui / Hidden GUI)")
                                                    return
                                                end
                                                if v_u_11(v150, "_DPP_", 1, true) or v_u_11(v150, "_DPP", 1, true) then
                                                    v_u_39("Dark Dex / Dex++ ScreenGui Yakaland\196\177: " .. v150, "V7 Dark Dex Prefix Tespiti", "SEC-03-806", p_u_149, "ScreenGui Name Prefix _DPP_ Scan")
                                                    return
                                                end
                                                if v151 and v_u_11(v150, "[^%w_]") then
                                                    v_u_39("Exploit RandomString GUI \196\176mi Yakaland\196\177: " .. v150, "V7 Exploit RandomString Name Tespiti", "SEC-03-807", p_u_149, "ScreenGui Special Character Regex Scan (CoreGui / Hidden GUI)")
                                                    return
                                                end
                                                if v151 and not v_u_21[v150] then
                                                    v_u_39("CoreGui Whitelist D\196\177\197\159\196\177 Exploit GUI Yakaland\196\177: " .. v150, "V7 CoreGui Whitelist Violation", "SEC-03-808", p_u_149, "CoreGui ScreenGui Whitelist Scan")
                                                end
                                            end
                                            if p_u_149:IsDescendantOf(v_u_7) == false and (p_u_149:IsDescendantOf(v_u_3) == false and p_u_149.Parent) then
                                                local v154 = p_u_149.Parent.Name
                                                if v154 == "PlayerScripts" or (v154 == "PlayerModule" or (v154 == "CameraModule" or v154 == "MouseLockController")) then
                                                    return
                                                end
                                            end
                                            local v155 = p_u_149.Name
                                            if v_u_18[v155] then
                                                v_u_39("IY Sabit Nesne Ad\196\177 Yakaland\196\177: " .. v155 .. " (" .. v_u_18[v155] .. ")", "V4 0ms Sabit Nesne \196\176smi Tespiti", "SEC-03-602", p_u_149, "DescendantAdded / GetDescendants Taramas\196\177")
                                            elseif p_u_149:IsA("TextLabel") or (p_u_149:IsA("TextBox") or p_u_149:IsA("TextButton")) then
                                                local v156 = v_u_12(p_u_149.Text or "")
                                                local v157 = v_u_12(p_u_149.PlaceholderText or "")
                                                for _, v158 in ipairs(v_u_19) do
                                                    if v_u_11(v156, v158, 1, true) or v_u_11(v157, v158, 1, true) then
                                                        v_u_39("UI Metin \196\176\195\167eri\196\159i Yakaland\196\177: \"" .. v158 .. "\"", "V4 UI Metin Tespiti", "SEC-03-604", p_u_149, "TextLabel/TextBox Metin Taramas\196\177")
                                                        return
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        return
                                    end
                                end)
                            end)
                        end)
                    end
                    return v_u_147(p_u_148)
                end))
            end
        end
    end
end)
pcall(function()
    -- upvalues: (copy) v_u_9, (copy) v_u_11, (copy) v_u_39, (copy) v_u_10
    task.spawn(function()
        -- upvalues: (ref) v_u_9, (ref) v_u_11, (ref) v_u_39
        local v159 = v_u_9:WaitForChild("DefaultChatSystemChatEvents", 10)
        local v160 = v159 and v159:WaitForChild("SayMessageRequest", 5)
        if v160 then
            local v161 = hookfunction
            if type(v161) == "function" then
                local v_u_162 = nil
                v_u_162 = hookfunction(v160.FireServer, function(p163, p164, ...)
                    -- upvalues: (ref) v_u_11, (ref) v_u_39, (ref) v_u_162
                    if type(p164) == "string" and (v_u_11(p164, ";") and #p164 > 1) then
                        v_u_39("IY Prefix Komutu Yakaland\196\177: " .. p164, "V6 Chat Hook Tespiti", "SEC-03-905", p164, "SayMessageRequest.FireServer Hook (Prefix \';\')")
                    end
                    return v_u_162(p163, p164, ...)
                end)
            end
        end
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_10, (ref) v_u_11, (ref) v_u_39
        if v_u_10 then
            local v165 = v_u_10:WaitForChild("TextChannels", 10)
            local v166 = v165 and v165:WaitForChild("RBXGeneral", 5)
            if v166 then
                local v167 = hookfunction
                if type(v167) == "function" then
                    local v_u_168 = nil
                    v_u_168 = hookfunction(v166.SendAsync, function(p169, p170)
                        -- upvalues: (ref) v_u_11, (ref) v_u_39, (ref) v_u_168
                        if type(p170) == "string" and (v_u_11(p170, ";") and #p170 > 1) then
                            v_u_39("IY Prefix Komutu Yakaland\196\177: " .. p170, "V6 TextChat Hook Tespiti", "SEC-03-906", p170, "TextChatService.SendAsync Hook (Prefix \';\')")
                        end
                        return v_u_168(p169, p170)
                    end)
                end
            end
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_11, (copy) v_u_12, (copy) v_u_39
    local v171 = hookfunction
    if type(v171) == "function" then
        local v172 = getcustomasset
        if type(v172) == "function" then
            local v_u_173 = nil
            v_u_173 = hookfunction(getcustomasset, newcclosure(function(p174)
                -- upvalues: (ref) v_u_11, (ref) v_u_12, (ref) v_u_39, (ref) v_u_173
                if type(p174) == "string" and v_u_11(v_u_12(p174), "infiniteyield/assets/") then
                    v_u_39("IY Asset Y\195\188kleme Denemesi: " .. p174, "V6 Exploit API Hook Tespiti", "SEC-03-901", p174, "getcustomasset Hook")
                end
                return v_u_173(p174)
            end))
        end
        local v175 = getsynasset
        if type(v175) == "function" then
            local v_u_176 = nil
            v_u_176 = hookfunction(getsynasset, newcclosure(function(p177)
                -- upvalues: (ref) v_u_11, (ref) v_u_12, (ref) v_u_39, (ref) v_u_176
                if type(p177) == "string" and v_u_11(v_u_12(p177), "infiniteyield/assets/") then
                    v_u_39("IY Asset Y\195\188kleme Denemesi: " .. p177, "V6 Exploit API Hook Tespiti", "SEC-03-901", p177, "getsynasset Hook")
                end
                return v_u_176(p177)
            end))
        end
        local v178 = writefile
        if type(v178) == "function" then
            local v_u_179 = nil
            v_u_179 = hookfunction(writefile, newcclosure(function(p180, p181)
                -- upvalues: (ref) v_u_12, (ref) v_u_11, (ref) v_u_39, (ref) v_u_179
                if type(p180) == "string" then
                    local v182 = v_u_12(p180)
                    if v_u_11(v182, "infiniteyield") or (v_u_11(v182, "iy_fe.iy") or v_u_11(v182, "chat logs")) then
                        v_u_39("IY Dosya Yazma Tespiti: " .. p180, "V6 Exploit API Hook Tespiti", "SEC-03-902", p180, "writefile Hook")
                    end
                end
                return v_u_179(p180, p181)
            end))
        end
        local v183 = readfile
        if type(v183) == "function" then
            local v_u_184 = nil
            v_u_184 = hookfunction(readfile, newcclosure(function(p185, ...)
                -- upvalues: (ref) v_u_12, (ref) v_u_11, (ref) v_u_39, (ref) v_u_184
                if type(p185) == "string" then
                    local v186 = v_u_12(p185)
                    if v_u_11(v186, "iy_fe.iy") or v_u_11(v186, "infiniteyield") then
                        v_u_39("IY Ayar Dosyas\196\177 Okuma Tespiti: " .. p185, "V6 Exploit API Hook Tespiti", "SEC-03-907", p185, "readfile Hook")
                    end
                end
                return v_u_184(p185, ...)
            end))
        end
        local v187 = loadstring
        if type(v187) == "function" then
            local v_u_188 = nil
            v_u_188 = hookfunction(loadstring, newcclosure(function(p189, p190)
                -- upvalues: (ref) v_u_12, (ref) v_u_11, (ref) v_u_39, (ref) v_u_188
                if type(p189) == "string" then
                    local v191 = v_u_12(p189)
                    if v_u_11(v191, "infiniteyield") or (v_u_11(v191, "iy_loaded") or (v_u_11(v191, "edgeiy") or v_u_11(v191, "infyiff"))) then
                        v_u_39("IY Loadstring \196\176\195\167eri\196\159i Yakaland\196\177", "V7 Exploit Core Tespiti", "SEC-03-904", "loadstring(IY_SOURCE)", "loadstring Hook (Pre-Execution)")
                    end
                end
                return v_u_188(p189, p190)
            end))
        end
        local v192 = not (queue_on_teleport or syn and syn.queue_on_teleport) and fluxus
        if v192 then
            v192 = fluxus.queue_on_teleport
        end
        if type(v192) == "function" then
            local v_u_193 = nil
            v_u_193 = hookfunction(v192, newcclosure(function(p194)
                -- upvalues: (ref) v_u_11, (ref) v_u_12, (ref) v_u_39, (ref) v_u_193
                if type(p194) == "string" and (v_u_11(v_u_12(p194), "infiniteyield") or v_u_11(v_u_12(p194), "edgeiy")) then
                    v_u_39("IY Teleport S\196\177ralamas\196\177 Yakaland\196\177", "V7 Teleport Queue Hook Tespiti", "SEC-03-908", p194, "queue_on_teleport Hook")
                end
                return v_u_193(p194)
            end))
        end
    end
    local v195 = hookmetamethod
    if type(v195) == "function" then
        local v_u_196 = nil
        v_u_196 = hookmetamethod(game, "__namecall", newcclosure(function(p197, ...)
            -- upvalues: (ref) v_u_12, (ref) v_u_11, (ref) v_u_39, (ref) v_u_196
            local v198 = getnamecallmethod()
            if v198 == "HttpGet" or v198 == "HttpGetAsync" then
                local v199 = ({ ... })[1]
                if type(v199) == "string" then
                    local v200 = v_u_12(v199)
                    if v_u_11(v200, "infyiff") or (v_u_11(v200, "infiniteyield") or v_u_11(v200, "edgeiy")) then
                        v_u_39("IY A\196\159 \196\176ste\196\159i Yakaland\196\177: " .. v199, "V6 Exploit API Hook Tespiti", "SEC-03-903", v199, "game:HttpGet (__namecall) Hook")
                    end
                end
            end
            return v_u_196(p197, ...)
        end))
    end
end)
task.spawn(function()
    -- upvalues: (copy) v_u_20, (copy) v_u_1, (copy) v_u_39
    while true do
        pcall(function()
            -- upvalues: (ref) v_u_20, (ref) v_u_1, (ref) v_u_39
            for v201, v202 in pairs(v_u_20) do
                local v203 = "rbxassetid://" .. v201
                local v204 = v_u_1:GetAssetFetchStatus(v203)
                if v204 == Enum.AssetFetchStatus.Success or v204 == Enum.AssetFetchStatus.Loading then
                    v_u_39("ContentProvider Asset Cache Yakaland\196\177: " .. v201 .. " (" .. v202 .. ")", "V5 Level 2 ContentProvider Asset Cache Tespiti", "SEC-03-801", v203 .. " [Durum: " .. tostring(v204) .. "]", "ContentProvider:GetAssetFetchStatus() (Periyodik Sorgulama)")
                    return
                end
            end
        end)
        task.wait(2)
    end
end)
pcall(function()
    -- upvalues: (copy) v_u_5, (copy) v_u_12, (copy) v_u_39, (copy) v_u_11
    local function v208() -- name: checkFocusedTextBox
        -- upvalues: (ref) v_u_5, (ref) v_u_12, (ref) v_u_39, (ref) v_u_11
        pcall(function()
            -- upvalues: (ref) v_u_5, (ref) v_u_12, (ref) v_u_39, (ref) v_u_11
            local v205 = v_u_5:GetFocusedTextBox()
            if v205 then
                local v206 = v205.Name
                local v207 = v_u_12(v205.PlaceholderText or "")
                if v206 == "Cmdbar" or (v206 == "Cmdbar_2" or (v206 == "Cmdbar_3" or (v206 == "PrefixBox" or v206 == "FileName"))) then
                    v_u_39("FocusedTextBox Yakaland\196\177: " .. v206, "V5 Level 2 CoreGui Cmdbar Odaklanma Tespiti", "SEC-03-802", v205, "UserInputService:GetFocusedTextBox() (gethui S\196\177n\196\177r Bypass Kapan\196\177)")
                    return
                end
                if v_u_11(v207, "command", 1, true) or (v_u_11(v207, "plugin file", 1, true) or (v_u_11(v207, "match string", 1, true) or v_u_11(v207, "add new command", 1, true))) then
                    v_u_39("FocusedTextBox Placeholder Yakaland\196\177: \"" .. v207 .. "\"", "V5 Level 2 CoreGui Placeholder Tespiti", "SEC-03-803", v205, "UserInputService:GetFocusedTextBox() (gethui Placeholder Metin Kapan\196\177)")
                    return
                end
            end
        end)
    end
    v_u_5:GetPropertyChangedSignal("FocusedTextBox"):Connect(v208)
    v_u_5.InputBegan:Connect(v208)
end)
task.spawn(function()
    -- upvalues: (copy) v_u_3, (ref) v_u_14, (copy) v_u_45, (copy) v_u_64, (copy) v_u_11, (copy) v_u_39, (copy) v_u_21, (copy) v_u_7, (copy) v_u_18, (copy) v_u_12, (copy) v_u_19
    while true do
        pcall(function()
            -- upvalues: (ref) v_u_3, (ref) v_u_14, (ref) v_u_45, (ref) v_u_64, (ref) v_u_11, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
            local v_u_209 = {}
            local v210 = v_u_3
            table.insert(v_u_209, v210)
            if v_u_14 then
                local v211 = v_u_14
                table.insert(v_u_209, v211)
            end
            local v212 = gethui
            if typeof(v212) == "function" then
                pcall(function()
                    -- upvalues: (copy) v_u_209
                    local v213 = v_u_209
                    local v214 = gethui
                    table.insert(v213, v214())
                end)
            end
            local v215 = get_hidden_gui
            if typeof(v215) == "function" then
                pcall(function()
                    -- upvalues: (copy) v_u_209
                    local v216 = v_u_209
                    local v217 = get_hidden_gui
                    table.insert(v216, v217())
                end)
            end
            for _, v_u_218 in ipairs(v_u_209) do
                pcall(function()
                    -- upvalues: (ref) v_u_45, (copy) v_u_218, (ref) v_u_64, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                    v_u_45(v_u_218)
                    v_u_64(v_u_218)
                    for _, v_u_219 in ipairs(v_u_218:GetDescendants()) do
                        pcall(function()
                            -- upvalues: (copy) v_u_219, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                            if v_u_219 then
                                local v220 = v_u_219.Name
                                if v_u_11(v220, "KLAXXON") or v_u_219.Parent and v_u_11(v_u_219.Parent.Name, "KLAXXON") then
                                    return
                                else
                                    if v_u_219:IsA("ScreenGui") then
                                        local v221
                                        if v_u_219.Parent == v_u_3 then
                                            v221 = true
                                        else
                                            local v222 = gethui
                                            if typeof(v222) == "function" and v_u_219.Parent == gethui() then
                                                v221 = true
                                            else
                                                local v223 = get_hidden_gui
                                                v221 = typeof(v223) == "function" and v_u_219.Parent == get_hidden_gui() and true or v_u_219:IsDescendantOf(v_u_3)
                                            end
                                        end
                                        if v221 and v_u_219.DisplayOrder >= 2000000000 then
                                            v_u_39("Exploit ScreenGui Max DisplayOrder Yakaland\196\177", "V5 Max DisplayOrder Tespiti", "SEC-03-805", v_u_219, "ScreenGui.DisplayOrder Taramas\196\177 (CoreGui / Hidden GUI)")
                                            return
                                        end
                                        if v_u_11(v220, "_DPP_", 1, true) or v_u_11(v220, "_DPP", 1, true) then
                                            v_u_39("Dark Dex / Dex++ ScreenGui Yakaland\196\177: " .. v220, "V7 Dark Dex Prefix Tespiti", "SEC-03-806", v_u_219, "ScreenGui Name Prefix _DPP_ Scan")
                                            return
                                        end
                                        if v221 and v_u_11(v220, "[^%w_]") then
                                            v_u_39("Exploit RandomString GUI \196\176mi Yakaland\196\177: " .. v220, "V7 Exploit RandomString Name Tespiti", "SEC-03-807", v_u_219, "ScreenGui Special Character Regex Scan (CoreGui / Hidden GUI)")
                                            return
                                        end
                                        if v221 and not v_u_21[v220] then
                                            v_u_39("CoreGui Whitelist D\196\177\197\159\196\177 Exploit GUI Yakaland\196\177: " .. v220, "V7 CoreGui Whitelist Violation", "SEC-03-808", v_u_219, "CoreGui ScreenGui Whitelist Scan")
                                        end
                                    end
                                    if v_u_219:IsDescendantOf(v_u_7) == false and (v_u_219:IsDescendantOf(v_u_3) == false and v_u_219.Parent) then
                                        local v224 = v_u_219.Parent.Name
                                        if v224 == "PlayerScripts" or (v224 == "PlayerModule" or (v224 == "CameraModule" or v224 == "MouseLockController")) then
                                            return
                                        end
                                    end
                                    local v225 = v_u_219.Name
                                    if v_u_18[v225] then
                                        v_u_39("IY Sabit Nesne Ad\196\177 Yakaland\196\177: " .. v225 .. " (" .. v_u_18[v225] .. ")", "V4 0ms Sabit Nesne \196\176smi Tespiti", "SEC-03-602", v_u_219, "DescendantAdded / GetDescendants Taramas\196\177")
                                    elseif v_u_219:IsA("TextLabel") or (v_u_219:IsA("TextBox") or v_u_219:IsA("TextButton")) then
                                        local v226 = v_u_12(v_u_219.Text or "")
                                        local v227 = v_u_12(v_u_219.PlaceholderText or "")
                                        for _, v228 in ipairs(v_u_19) do
                                            if v_u_11(v226, v228, 1, true) or v_u_11(v227, v228, 1, true) then
                                                v_u_39("UI Metin \196\176\195\167eri\196\159i Yakaland\196\177: \"" .. v228 .. "\"", "V4 UI Metin Tespiti", "SEC-03-604", v_u_219, "TextLabel/TextBox Metin Taramas\196\177")
                                                return
                                            end
                                        end
                                    end
                                end
                            else
                                return
                            end
                        end)
                    end
                end)
            end
        end)
        task.wait(1.5)
    end
end)
task.spawn(function()
    -- upvalues: (copy) v_u_22, (copy) v_u_39, (copy) v_u_11
    while true do
        pcall(function()
            -- upvalues: (ref) v_u_22, (ref) v_u_39, (ref) v_u_11
            local v229 = getgenv
            if type(v229) == "function" then
                local v_u_230 = getgenv()
                for v_u_231 in pairs(v_u_22) do
                    local v_u_232 = nil
                    pcall(function()
                        -- upvalues: (ref) v_u_232, (copy) v_u_230, (copy) v_u_231
                        v_u_232 = v_u_230[v_u_231]
                    end)
                    if v_u_232 ~= nil then
                        v_u_39("getgenv()." .. v_u_231 .. " Yakaland\196\177", "Executor Environment Scan", "SEC-03-910", v_u_231, "getgenv() Direct Key Scan (Proxy Bypass)")
                    end
                end
                local v_u_233 = nil
                pcall(function()
                    -- upvalues: (ref) v_u_233, (copy) v_u_230
                    v_u_233 = v_u_230.currentVersion
                end)
                local v234 = v_u_233
                if type(v234) == "string" and v_u_11(v_u_233, "6%.") then
                    v_u_39("getgenv.currentVersion \226\137\136 IY", "Executor Environment Scan", "SEC-03-911", "currentVersion", "getgenv().currentVersion Check")
                end
            end
            local v235 = getgc
            if type(v235) == "function" then
                local v236 = getgc(true)
                for v237 = 1, #v236 do
                    local v_u_238 = v236[v237]
                    if type(v_u_238) == "table" then
                        local v_u_239 = false
                        pcall(function()
                            -- upvalues: (ref) v_u_239, (copy) v_u_238
                            v_u_239 = v_u_238["infiniteyield/assets/logo.png"] ~= nil
                        end)
                        if v_u_239 then
                            v_u_39("getgc iyassets Tablosu Yakaland\196\177", "GC Table Scan", "SEC-03-912", "iyassets", "getgc(true) Table Key Match")
                            return
                        end
                    end
                end
            end
        end)
        task.wait(3)
    end
end)
pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_12, (copy) v_u_20, (copy) v_u_11, (copy) v_u_39
    v_u_2.MessageOut:Connect(function(p_u_240)
        -- upvalues: (ref) v_u_12, (ref) v_u_20, (ref) v_u_11, (ref) v_u_39
        if p_u_240 and type(p_u_240) == "string" then
            local v_u_241 = v_u_12(p_u_240)
            pcall(function()
                -- upvalues: (ref) v_u_20, (ref) v_u_11, (copy) v_u_241, (ref) v_u_39, (copy) p_u_240
                for v242 in pairs(v_u_20) do
                    if v_u_11(v_u_241, v242, 1, true) then
                        v_u_39("LogService Motor Ak\196\177\197\159 S\196\177z\196\177nt\196\177s\196\177: " .. v242, "V4 Engine LogService Asset Tespiti", "SEC-03-601", p_u_240, "LogService.MessageOut (Roblox Engine Log Ak\196\177\197\159 Dinleyicisi)")
                        return
                    end
                end
                if v_u_11(v_u_241, "infyiff/backup", 1, true) or v_u_11(v_u_241, "infiniteyield/assets", 1, true) then
                    v_u_39("HTTP Asset Indirme Log S\196\177z\196\177nt\196\177s\196\177 Yakaland\196\177", "V4 HTTP Asset Download Log Tespiti", "SEC-03-609", p_u_240, "LogService.MessageOut (HTTP Asset Indirme Ak\196\177\197\159 Dinleyicisi)")
                end
            end)
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_2, (ref) v_u_26, (copy) v_u_39
    local v243 = math.random
    local v_u_244 = "__KLAXXON_INTEGRITY_" .. tostring(v243(100000, 999999)) .. "__"
    local v_u_245 = false
    local v_u_246 = nil
    v_u_246 = v_u_2.MessageOut:Connect(function(p247)
        -- upvalues: (copy) v_u_244, (ref) v_u_245, (ref) v_u_246
        if type(p247) == "string" and string.find(p247, v_u_244, 1, true) then
            v_u_245 = true
            if v_u_246 then
                v_u_246:Disconnect()
            end
        end
    end)
    task.spawn(function()
        -- upvalues: (copy) v_u_244, (ref) v_u_245, (ref) v_u_26, (ref) v_u_39, (ref) v_u_246
        pcall(function()
            -- upvalues: (ref) v_u_244
            print(v_u_244)
        end)
        task.wait(1)
        if not v_u_245 then
            v_u_26 = false
            v_u_39("LogService.MessageOut Hook Tespit Edildi! Kendi test mesaj\196\177m\196\177z filtreli d\195\182nd\195\188.", "V9 LogService Integrity Check", "SEC-03-960", "LogService.MessageOut", "LogService B\195\188t\195\188nl\195\188k Testi (Test Mesaj\196\177 Filtreleme Tespiti)")
        end
        if v_u_246 then
            pcall(function()
                -- upvalues: (ref) v_u_246
                v_u_246:Disconnect()
            end)
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_39
    local v_u_248 = 0
    pcall(function()
        -- upvalues: (ref) v_u_2, (ref) v_u_248
        local v249 = v_u_2:GetLogHistory()
        v_u_248 = v249 and #v249 or 0
    end)
    local v_u_250 = v_u_248
    task.spawn(function()
        -- upvalues: (ref) v_u_2, (ref) v_u_250, (ref) v_u_39
        while true do
            task.wait(1)
            pcall(function()
                -- upvalues: (ref) v_u_2, (ref) v_u_250, (ref) v_u_39
                local v_u_251 = 0
                pcall(function()
                    -- upvalues: (ref) v_u_2, (ref) v_u_251
                    local v252 = v_u_2:GetLogHistory()
                    v_u_251 = v252 and #v252 or 0
                end)
                local v253 = v_u_251
                if v_u_250 > 10 and v253 < v_u_250 - 10 then
                    v_u_39("Log Silme Tespiti! \195\150nceki: " .. v_u_250 .. " \226\134\146 \197\158imdiki: " .. v253 .. " (" .. v_u_250 - v253 .. " log silindi)", "V9 Log Deletion Monitor", "SEC-03-961", "LogService:GetLogHistory()", "Periyodik Log Say\196\177s\196\177 Azalma Tespiti (1s)")
                end
                v_u_250 = v253
            end)
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_20, (copy) v_u_1, (copy) v_u_39
    task.spawn(function()
        -- upvalues: (ref) v_u_20, (ref) v_u_1, (ref) v_u_39
        while true do
            pcall(function()
                -- upvalues: (ref) v_u_20, (ref) v_u_1, (ref) v_u_39
                for v254, v255 in pairs(v_u_20) do
                    local v256 = { "rbxassetid://" .. v254, "https://assetdelivery.roblox.com/v1/asset/?id=" .. v254, "rbxhttp://Marketplace/asset?id=" .. v254 }
                    for _, v_u_257 in ipairs(v256) do
                        local v_u_258 = nil
                        pcall(function()
                            -- upvalues: (ref) v_u_258, (ref) v_u_1, (copy) v_u_257
                            v_u_258 = v_u_1:GetAssetFetchStatus(v_u_257)
                        end)
                        if v_u_258 == Enum.AssetFetchStatus.Success or v_u_258 == Enum.AssetFetchStatus.Loading then
                            local v259 = v_u_258
                            v_u_39("[Format Bypass] ContentProvider Asset Yakaland\196\177: " .. v254 .. " (" .. v255 .. ") via " .. v_u_257, "V9 Asset Format Bypass Tespiti", "SEC-03-970", v_u_257 .. " [Durum: " .. tostring(v259) .. "]", "ContentProvider Multi-Format Asset Bypass Taramas\196\177")
                            break
                        end
                    end
                end
            end)
            task.wait(4)
        end
    end)
end)
local v_u_260 = {
    ["fluxus"] = true,
    ["FLUXUS_LOADED"] = true,
    ["fluxus_loaded"] = true,
    ["fluxus_whitelist"] = true,
    ["fluxus_key"] = true,
    ["KRNL_LOADED"] = true,
    ["krnl"] = true,
    ["krnl_loaded"] = true,
    ["IS_KRNL"] = true,
    ["syn"] = true,
    ["SYNAPSE_LOADED"] = true,
    ["synapse_running"] = true,
    ["evon"] = true,
    ["EVON_LOADED"] = true,
    ["hydrogen"] = true,
    ["HYDROGEN_LOADED"] = true,
    ["is_hydrogen"] = true,
    ["arceusx"] = true,
    ["ARCEUSX_LOADED"] = true,
    ["is_arceusx"] = true,
    ["delta"] = true,
    ["DELTA_LOADED"] = true,
    ["is_delta"] = true,
    ["scriptware"] = true,
    ["SW_LOADED"] = true,
    ["solara"] = true,
    ["SOLARA_LOADED"] = true,
    ["wave"] = true,
    ["WAVE_LOADED"] = true,
    ["codex"] = true,
    ["CODEX_LOADED"] = true,
    ["celery"] = true,
    ["CELERY_LOADED"] = true,
    ["executor"] = true,
    ["EXECUTOR_NAME"] = true,
    ["getexecutorname"] = true,
    ["exploit"] = true,
    ["is_exploit"] = true,
    ["exploit_name"] = true
}
pcall(function()
    -- upvalues: (copy) v_u_260, (copy) v_u_39
    task.spawn(function()
        -- upvalues: (ref) v_u_260, (ref) v_u_39
        while true do
            pcall(function()
                -- upvalues: (ref) v_u_260, (ref) v_u_39
                local v261 = getgenv
                if type(v261) == "function" then
                    local v_u_262 = getgenv()
                    for v_u_263 in pairs(v_u_260) do
                        local v_u_264 = nil
                        pcall(function()
                            -- upvalues: (ref) v_u_264, (copy) v_u_262, (copy) v_u_263
                            v_u_264 = v_u_262[v_u_263]
                        end)
                        if v_u_264 ~= nil then
                            local v265 = v_u_264
                            v_u_39("getgenv()." .. v_u_263 .. " Yakaland\196\177 (De\196\159er: " .. tostring(v265):sub(1, 30) .. ")", "V9 Extended Executor Environment Scan", "SEC-03-971", v_u_263, "getgenv() Extended Executor Global Key Scan")
                        end
                    end
                end
                local v266 = _G
                if type(v266) == "table" then
                    for v_u_267 in pairs(v_u_260) do
                        local v_u_268 = nil
                        pcall(function()
                            -- upvalues: (ref) v_u_268, (copy) v_u_267
                            v_u_268 = _G[v_u_267]
                        end)
                        if v_u_268 ~= nil then
                            local v269 = v_u_268
                            v_u_39("_G." .. v_u_267 .. " Yakaland\196\177 (De\196\159er: " .. tostring(v269):sub(1, 30) .. ")", "V9 _G Extended Executor Scan", "SEC-03-972", v_u_267, "_G Global Table Extended Executor Key Scan")
                        end
                    end
                end
            end)
            task.wait(3)
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_39
    local v270 = {}
    local v271 = {
        ["name"] = "identifyexecutor",
        ["fn"] = nil,
        ["fn"] = identifyexecutor
    }
    local v272 = {
        ["name"] = "getexecutorname",
        ["fn"] = nil,
        ["fn"] = getexecutorname
    }
    local v273 = {
        ["name"] = "KRNL_identifyexecutor",
        ["fn"] = nil
    }
    local v274 = KRNL_identifyexecutor
    local v275
    if type(v274) == "function" then
        v275 = KRNL_identifyexecutor or nil
    else
        v275 = nil
    end
    v273.fn = v275
    __set_list(v270, 1, {v271, v272, v273})
    for _, v276 in ipairs(v270) do
        local v277 = v276.fn
        if type(v277) == "function" then
            local v278, v279 = pcall(v276.fn)
            if v278 and v279 then
                v_u_39("Executor Kimlik Fonksiyonu Tespit Edildi: " .. v276.name .. "() \226\134\146 " .. tostring(v279), "V9 Executor Identity Detection", "SEC-03-980", tostring(v279), v276.name .. "() Executor Kimlik API Tespiti")
            end
        end
    end
end)
pcall(function()
    -- upvalues: (copy) v_u_25, (copy) v_u_39
    local v280 = gethui
    if typeof(v280) == "function" then
        pcall(function()
            -- upvalues: (ref) v_u_25, (ref) v_u_39
            local v_u_281 = gethui()
            if v_u_281 then
                pcall(function()
                    -- upvalues: (copy) v_u_281, (ref) v_u_25, (ref) v_u_39
                    v_u_281.DescendantRemoving:Connect(function(p_u_282)
                        -- upvalues: (ref) v_u_25, (ref) v_u_39
                        pcall(function()
                            -- upvalues: (ref) v_u_25, (copy) p_u_282, (ref) v_u_39
                            if v_u_25[p_u_282] then
                                local v283 = (os.clock() - v_u_25[p_u_282]) * 10
                                local v284 = math.floor(v283) / 10
                                local v285 = v_u_39
                                local v286 = p_u_282.Name
                                v285("gethui Gizli GUI Silme Tespiti: " .. tostring(v286) .. " (" .. v284 .. "s)", "V9 gethui DescendantRemoving Tespiti", "SEC-03-953", p_u_282, "gethui.DescendantRemoving (Gizli GUI Silme \196\176zleyicisi)")
                                v_u_25[p_u_282] = nil
                            end
                        end)
                    end)
                end)
            end
        end)
    end
    local v287 = get_hidden_gui
    if typeof(v287) == "function" then
        pcall(function()
            -- upvalues: (ref) v_u_25, (ref) v_u_39
            local v_u_288 = get_hidden_gui()
            if v_u_288 then
                pcall(function()
                    -- upvalues: (copy) v_u_288, (ref) v_u_25, (ref) v_u_39
                    v_u_288.DescendantRemoving:Connect(function(p_u_289)
                        -- upvalues: (ref) v_u_25, (ref) v_u_39
                        pcall(function()
                            -- upvalues: (ref) v_u_25, (copy) p_u_289, (ref) v_u_39
                            if v_u_25[p_u_289] then
                                local v290 = (os.clock() - v_u_25[p_u_289]) * 10
                                local v291 = math.floor(v290) / 10
                                local v292 = v_u_39
                                local v293 = p_u_289.Name
                                v292("gethui Gizli GUI Silme Tespiti: " .. tostring(v293) .. " (" .. v291 .. "s)", "V9 gethui DescendantRemoving Tespiti", "SEC-03-953", p_u_289, "gethui.DescendantRemoving (Gizli GUI Silme \196\176zleyicisi)")
                                v_u_25[p_u_289] = nil
                            end
                        end)
                    end)
                end)
            end
        end)
    end
end)
pcall(function()
    -- upvalues: (copy) v_u_39
    task.spawn(function()
        -- upvalues: (ref) v_u_39
        local v294 = {
            { "print", print },
            { "warn", warn },
            { "pcall", pcall },
            { "xpcall", xpcall },
            { "getmetatable", getmetatable },
            { "setmetatable", setmetatable },
            { "rawget", rawget },
            { "rawset", rawset },
            { "string.find", string.find },
            { "table.find", table.find },
            { "os.clock", os.clock },
            { "task.wait", task.wait }
        }
        for _, v295 in ipairs(v294) do
            local v_u_296 = v295[1]
            local v_u_297 = v295[2]
            if type(v_u_297) == "function" then
                pcall(function()
                    -- upvalues: (copy) v_u_297, (ref) v_u_39, (copy) v_u_296
                    local v298, _ = debug.info(v_u_297, "sl")
                    if v298 ~= "[C]" and (v298 ~= "" and v298 ~= nil) then
                        v_u_39("Native Fonksiyon Kaynak Manip\195\188lasyonu Yakaland\196\177: " .. v_u_296 .. " -> Kaynak: " .. tostring(v298), "V10 CPU C-Stack Hook Tespiti", "SEC-03-990", v_u_296, "debug.info(fn, \'sl\') Native C-Closure B\195\188t\195\188nl\195\188k Kontrol\195\188")
                    end
                end)
            end
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_11, (copy) v_u_20, (copy) v_u_39
    local function v316(p_u_299) -- name: checkInstanceAssetProperties
        -- upvalues: (ref) v_u_11, (ref) v_u_20, (ref) v_u_39
        pcall(function()
            -- upvalues: (copy) p_u_299, (ref) v_u_11, (ref) v_u_20, (ref) v_u_39
            if p_u_299 and not v_u_11(p_u_299.Name, "KLAXXON") then
                local v300 = {}
                if p_u_299:IsA("Sound") then
                    local v301 = p_u_299.SoundId or ""
                    local v302 = tostring(v301)
                    table.insert(v300, v302)
                elseif p_u_299:IsA("Decal") or p_u_299:IsA("Texture") then
                    local v303 = p_u_299.Texture or ""
                    local v304 = tostring(v303)
                    table.insert(v300, v304)
                elseif p_u_299:IsA("SpecialMesh") then
                    local v305 = p_u_299.MeshId or ""
                    local v306 = tostring(v305)
                    table.insert(v300, v306)
                    local v307 = p_u_299.TextureId or ""
                    local v308 = tostring(v307)
                    table.insert(v300, v308)
                elseif p_u_299:IsA("Animation") then
                    local v309 = p_u_299.AnimationId or ""
                    local v310 = tostring(v309)
                    table.insert(v300, v310)
                elseif p_u_299:IsA("ImageLabel") or p_u_299:IsA("ImageButton") then
                    local v311 = p_u_299.Image or ""
                    local v312 = tostring(v311)
                    table.insert(v300, v312)
                end
                for _, v313 in ipairs(v300) do
                    if v313 ~= "" then
                        for v314, v315 in pairs(v_u_20) do
                            if v_u_11(v313, v314, 1, true) then
                                v_u_39("Motor Nesnesi \196\176\195\167inde Exploit Asset Yakaland\196\177: " .. v314 .. " (" .. v315 .. ")", "V10 Engine Instance Asset Injection", "SEC-03-991", p_u_299, "Instance Property Asset ID Match (" .. p_u_299.ClassName .. ")")
                                return
                            end
                        end
                    end
                end
            end
        end)
    end
    game.DescendantAdded:Connect(v316)
    pcall(function()
        -- upvalues: (ref) v_u_11, (ref) v_u_20, (ref) v_u_39
        for _, v_u_317 in ipairs(game:GetDescendants()) do
            pcall(function()
                -- upvalues: (copy) v_u_317, (ref) v_u_11, (ref) v_u_20, (ref) v_u_39
                if v_u_317 and not v_u_11(v_u_317.Name, "KLAXXON") then
                    local v318 = {}
                    if v_u_317:IsA("Sound") then
                        local v319 = v_u_317.SoundId or ""
                        local v320 = tostring(v319)
                        table.insert(v318, v320)
                    elseif v_u_317:IsA("Decal") or v_u_317:IsA("Texture") then
                        local v321 = v_u_317.Texture or ""
                        local v322 = tostring(v321)
                        table.insert(v318, v322)
                    elseif v_u_317:IsA("SpecialMesh") then
                        local v323 = v_u_317.MeshId or ""
                        local v324 = tostring(v323)
                        table.insert(v318, v324)
                        local v325 = v_u_317.TextureId or ""
                        local v326 = tostring(v325)
                        table.insert(v318, v326)
                    elseif v_u_317:IsA("Animation") then
                        local v327 = v_u_317.AnimationId or ""
                        local v328 = tostring(v327)
                        table.insert(v318, v328)
                    elseif v_u_317:IsA("ImageLabel") or v_u_317:IsA("ImageButton") then
                        local v329 = v_u_317.Image or ""
                        local v330 = tostring(v329)
                        table.insert(v318, v330)
                    end
                    for _, v331 in ipairs(v318) do
                        if v331 ~= "" then
                            for v332, v333 in pairs(v_u_20) do
                                if v_u_11(v331, v332, 1, true) then
                                    v_u_39("Motor Nesnesi \196\176\195\167inde Exploit Asset Yakaland\196\177: " .. v332 .. " (" .. v333 .. ")", "V10 Engine Instance Asset Injection", "SEC-03-991", v_u_317, "Instance Property Asset ID Match (" .. v_u_317.ClassName .. ")")
                                    return
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_12, (copy) v_u_20, (copy) v_u_11, (copy) v_u_39
    task.spawn(function()
        -- upvalues: (ref) v_u_2, (ref) v_u_12, (ref) v_u_20, (ref) v_u_11, (ref) v_u_39
        while true do
            pcall(function()
                -- upvalues: (ref) v_u_2, (ref) v_u_12, (ref) v_u_20, (ref) v_u_11, (ref) v_u_39
                local v334 = v_u_2:GetLogHistory()
                if not v334 then
                    return
                end
                for v335 = 1, #v334 do
                    local v336 = v334[v335]
                    if v336 then
                        v336 = v336.message
                    end
                    if v336 and type(v336) == "string" then
                        local v337 = v_u_12(v336)
                        for v338, v339 in pairs(v_u_20) do
                            if v_u_11(v337, v338, 1, true) then
                                v_u_39("Log Ge\195\167mi\197\159inde Exploit Asset \196\176zi: " .. v338 .. " (" .. v339 .. ")", "V10 Log History Deep Scan", "SEC-03-992", v336, "LogService:GetLogHistory() Derin Ge\195\167mi\197\159 Taramas\196\177")
                                break
                            end
                        end
                    end
                end
            end)
            task.wait(5)
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_11, (copy) v_u_45, (copy) v_u_64, (copy) v_u_18, (copy) v_u_39, (copy) v_u_12, (copy) v_u_5
    local function v350(p_u_340) -- name: onTextBoxEvent
        -- upvalues: (ref) v_u_11, (ref) v_u_45, (ref) v_u_64, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12
        if p_u_340 and p_u_340:IsA("TextBox") then
            pcall(function()
                -- upvalues: (copy) p_u_340, (ref) v_u_11, (ref) v_u_45, (ref) v_u_64, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12
                local v_u_341 = p_u_340
                local v342 = 0
                while v_u_341.Parent and (v_u_341.Parent ~= game and v342 < 20) do
                    v_u_341 = v_u_341.Parent
                    v342 = v342 + 1
                end
                if v_u_341 and v_u_341 ~= game then
                    if not v_u_341 then
                        return
                    end
                    if v_u_11(v_u_341.Name, "KLAXXON") then
                        return
                    end
                    pcall(function()
                        -- upvalues: (ref) v_u_45, (copy) v_u_341, (ref) v_u_64, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12, (ref) v_u_11
                        v_u_45(v_u_341)
                        v_u_64(v_u_341)
                        for _, v_u_343 in ipairs(v_u_341:GetDescendants()) do
                            pcall(function()
                                -- upvalues: (copy) v_u_343, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12, (ref) v_u_11
                                local v344 = v_u_343.Name
                                if v_u_18[v344] then
                                    v_u_39("Solara v3 \195\156zerinde IY Bile\197\159eni Yakaland\196\177: " .. v344 .. " (" .. v_u_18[v344] .. ")", "V11 Solara v3 IY Hierarchy Escalation", "SEC-03-993", v_u_343, "UserInputService Focus Escalation -> Tree Traversal")
                                end
                                if v_u_343:IsA("TextBox") or (v_u_343:IsA("TextLabel") or v_u_343:IsA("TextButton")) then
                                    local v345 = v_u_12(v_u_343.Text or "")
                                    local v346 = v_u_12(v_u_343.PlaceholderText or "")
                                    if v_u_11(v345, "edge // zwolf", 1, true) or (v_u_11(v345, "infinite yield", 1, true) or (v_u_11(v345, "f4 > toggle fly", 1, true) or v_u_11(v345, "set keybinds", 1, true))) then
                                        v_u_39("Solara v3 IY UI \196\176mzas\196\177 Yakaland\196\177: \"" .. v345:sub(1, 40) .. "\"", "V11 Solara v3 IY Text Detection", "SEC-03-994", v_u_343, "Escalated UI Text Verification")
                                    end
                                    if v346 == "command" or (v346 == "command 2" or v346 == "match string") then
                                        v_u_39("Solara v3 IY Cmdbar Placeholder Yakaland\196\177: \"" .. v346 .. "\"", "V11 Solara v3 IY Cmdbar Detection", "SEC-03-995", v_u_343, "Cmdbar Placeholder Match")
                                    end
                                end
                                if v_u_343:IsA("ImageLabel") or v_u_343:IsA("ImageButton") then
                                    local v347 = v_u_12
                                    local v348 = v_u_343.Image or ""
                                    local v349 = v347((tostring(v348)))
                                    if v_u_11(v349, "infiniteyield") or (v_u_11(v349, "infyiff") or (v_u_11(v349, "close.png") or (v_u_11(v349, "logo.png") or (v_u_11(v349, "pin.png") or (v_u_11(v349, "edittheme.png") or v_u_11(v349, "bindsandplugins")))))) then
                                        v_u_39("Solara v3 IY Custom Asset Yolu Yakaland\196\177: " .. v349, "V11 Solara v3 Custom Asset Detection", "SEC-03-996", v_u_343, "Image property custom path/blob match")
                                    end
                                end
                            end)
                        end
                    end)
                end
            end)
        end
    end
    v_u_5.TextBoxFocused:Connect(v350)
    v_u_5:GetPropertyChangedSignal("FocusedTextBox"):Connect(function()
        -- upvalues: (ref) v_u_5, (ref) v_u_11, (ref) v_u_45, (ref) v_u_64, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12
        local v_u_351 = v_u_5:GetFocusedTextBox()
        if v_u_351 then
            if not v_u_351:IsA("TextBox") then
                return
            end
            pcall(function()
                -- upvalues: (copy) v_u_351, (ref) v_u_11, (ref) v_u_45, (ref) v_u_64, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12
                local v_u_352 = v_u_351
                local v353 = 0
                while v_u_352.Parent and (v_u_352.Parent ~= game and v353 < 20) do
                    v_u_352 = v_u_352.Parent
                    v353 = v353 + 1
                end
                if v_u_352 and v_u_352 ~= game then
                    if not v_u_352 then
                        return
                    end
                    if v_u_11(v_u_352.Name, "KLAXXON") then
                        return
                    end
                    pcall(function()
                        -- upvalues: (ref) v_u_45, (copy) v_u_352, (ref) v_u_64, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12, (ref) v_u_11
                        v_u_45(v_u_352)
                        v_u_64(v_u_352)
                        for _, v_u_354 in ipairs(v_u_352:GetDescendants()) do
                            pcall(function()
                                -- upvalues: (copy) v_u_354, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12, (ref) v_u_11
                                local v355 = v_u_354.Name
                                if v_u_18[v355] then
                                    v_u_39("Solara v3 \195\156zerinde IY Bile\197\159eni Yakaland\196\177: " .. v355 .. " (" .. v_u_18[v355] .. ")", "V11 Solara v3 IY Hierarchy Escalation", "SEC-03-993", v_u_354, "UserInputService Focus Escalation -> Tree Traversal")
                                end
                                if v_u_354:IsA("TextBox") or (v_u_354:IsA("TextLabel") or v_u_354:IsA("TextButton")) then
                                    local v356 = v_u_12(v_u_354.Text or "")
                                    local v357 = v_u_12(v_u_354.PlaceholderText or "")
                                    if v_u_11(v356, "edge // zwolf", 1, true) or (v_u_11(v356, "infinite yield", 1, true) or (v_u_11(v356, "f4 > toggle fly", 1, true) or v_u_11(v356, "set keybinds", 1, true))) then
                                        v_u_39("Solara v3 IY UI \196\176mzas\196\177 Yakaland\196\177: \"" .. v356:sub(1, 40) .. "\"", "V11 Solara v3 IY Text Detection", "SEC-03-994", v_u_354, "Escalated UI Text Verification")
                                    end
                                    if v357 == "command" or (v357 == "command 2" or v357 == "match string") then
                                        v_u_39("Solara v3 IY Cmdbar Placeholder Yakaland\196\177: \"" .. v357 .. "\"", "V11 Solara v3 IY Cmdbar Detection", "SEC-03-995", v_u_354, "Cmdbar Placeholder Match")
                                    end
                                end
                                if v_u_354:IsA("ImageLabel") or v_u_354:IsA("ImageButton") then
                                    local v358 = v_u_12
                                    local v359 = v_u_354.Image or ""
                                    local v360 = v358((tostring(v359)))
                                    if v_u_11(v360, "infiniteyield") or (v_u_11(v360, "infyiff") or (v_u_11(v360, "close.png") or (v_u_11(v360, "logo.png") or (v_u_11(v360, "pin.png") or (v_u_11(v360, "edittheme.png") or v_u_11(v360, "bindsandplugins")))))) then
                                        v_u_39("Solara v3 IY Custom Asset Yolu Yakaland\196\177: " .. v360, "V11 Solara v3 Custom Asset Detection", "SEC-03-996", v_u_354, "Image property custom path/blob match")
                                    end
                                end
                            end)
                        end
                    end)
                end
            end)
        end
    end)
    v_u_5.InputBegan:Connect(function()
        -- upvalues: (ref) v_u_5, (ref) v_u_11, (ref) v_u_45, (ref) v_u_64, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12
        local v_u_361 = v_u_5:GetFocusedTextBox()
        if v_u_361 then
            if not v_u_361:IsA("TextBox") then
                return
            end
            pcall(function()
                -- upvalues: (copy) v_u_361, (ref) v_u_11, (ref) v_u_45, (ref) v_u_64, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12
                local v_u_362 = v_u_361
                local v363 = 0
                while v_u_362.Parent and (v_u_362.Parent ~= game and v363 < 20) do
                    v_u_362 = v_u_362.Parent
                    v363 = v363 + 1
                end
                if v_u_362 and v_u_362 ~= game then
                    if not v_u_362 then
                        return
                    end
                    if v_u_11(v_u_362.Name, "KLAXXON") then
                        return
                    end
                    pcall(function()
                        -- upvalues: (ref) v_u_45, (copy) v_u_362, (ref) v_u_64, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12, (ref) v_u_11
                        v_u_45(v_u_362)
                        v_u_64(v_u_362)
                        for _, v_u_364 in ipairs(v_u_362:GetDescendants()) do
                            pcall(function()
                                -- upvalues: (copy) v_u_364, (ref) v_u_18, (ref) v_u_39, (ref) v_u_12, (ref) v_u_11
                                local v365 = v_u_364.Name
                                if v_u_18[v365] then
                                    v_u_39("Solara v3 \195\156zerinde IY Bile\197\159eni Yakaland\196\177: " .. v365 .. " (" .. v_u_18[v365] .. ")", "V11 Solara v3 IY Hierarchy Escalation", "SEC-03-993", v_u_364, "UserInputService Focus Escalation -> Tree Traversal")
                                end
                                if v_u_364:IsA("TextBox") or (v_u_364:IsA("TextLabel") or v_u_364:IsA("TextButton")) then
                                    local v366 = v_u_12(v_u_364.Text or "")
                                    local v367 = v_u_12(v_u_364.PlaceholderText or "")
                                    if v_u_11(v366, "edge // zwolf", 1, true) or (v_u_11(v366, "infinite yield", 1, true) or (v_u_11(v366, "f4 > toggle fly", 1, true) or v_u_11(v366, "set keybinds", 1, true))) then
                                        v_u_39("Solara v3 IY UI \196\176mzas\196\177 Yakaland\196\177: \"" .. v366:sub(1, 40) .. "\"", "V11 Solara v3 IY Text Detection", "SEC-03-994", v_u_364, "Escalated UI Text Verification")
                                    end
                                    if v367 == "command" or (v367 == "command 2" or v367 == "match string") then
                                        v_u_39("Solara v3 IY Cmdbar Placeholder Yakaland\196\177: \"" .. v367 .. "\"", "V11 Solara v3 IY Cmdbar Detection", "SEC-03-995", v_u_364, "Cmdbar Placeholder Match")
                                    end
                                end
                                if v_u_364:IsA("ImageLabel") or v_u_364:IsA("ImageButton") then
                                    local v368 = v_u_12
                                    local v369 = v_u_364.Image or ""
                                    local v370 = v368((tostring(v369)))
                                    if v_u_11(v370, "infiniteyield") or (v_u_11(v370, "infyiff") or (v_u_11(v370, "close.png") or (v_u_11(v370, "logo.png") or (v_u_11(v370, "pin.png") or (v_u_11(v370, "edittheme.png") or v_u_11(v370, "bindsandplugins")))))) then
                                        v_u_39("Solara v3 IY Custom Asset Yolu Yakaland\196\177: " .. v370, "V11 Solara v3 Custom Asset Detection", "SEC-03-996", v_u_364, "Image property custom path/blob match")
                                    end
                                end
                            end)
                        end
                    end)
                end
            end)
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_4, (copy) v_u_3, (ref) v_u_14, (copy) v_u_7, (copy) v_u_11, (copy) v_u_45, (copy) v_u_64, (copy) v_u_39, (copy) v_u_21, (copy) v_u_18, (copy) v_u_12, (copy) v_u_19
    local v_u_371 = {
        v_u_4,
        v_u_3,
        v_u_14,
        v_u_7,
        game:GetService("Lighting"),
        game:GetService("TestService"),
        game:GetService("ReplicatedFirst"),
        game:GetService("SoundService")
    }
    pcall(function()
        -- upvalues: (copy) v_u_371
        local v372 = v_u_371
        local v373 = game
        table.insert(v372, v373:GetService("RobloxReplay"))
    end)
    pcall(function()
        -- upvalues: (copy) v_u_371
        local v374 = v_u_371
        local v375 = game
        table.insert(v374, v375:GetService("Stats"))
    end)
    task.spawn(function()
        -- upvalues: (copy) v_u_371, (ref) v_u_11, (ref) v_u_45, (ref) v_u_64, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
        while true do
            pcall(function()
                -- upvalues: (ref) v_u_371, (ref) v_u_11, (ref) v_u_45, (ref) v_u_64, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                for _, v_u_376 in ipairs(v_u_371) do
                    if v_u_376 then
                        pcall(function()
                            -- upvalues: (copy) v_u_376, (ref) v_u_11, (ref) v_u_45, (ref) v_u_64, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                            for _, v377 in ipairs(v_u_376:GetChildren()) do
                                if (v377:IsA("ScreenGui") or (v377:IsA("Folder") or (v377:IsA("Frame") or v377:IsA("CanvasGroup")))) and not v_u_11(v377.Name, "KLAXXON") then
                                    v_u_45(v377)
                                    v_u_64(v377)
                                    for _, v_u_378 in ipairs(v377:GetDescendants()) do
                                        pcall(function()
                                            -- upvalues: (copy) v_u_378, (ref) v_u_11, (ref) v_u_3, (ref) v_u_39, (ref) v_u_21, (ref) v_u_7, (ref) v_u_18, (ref) v_u_12, (ref) v_u_19
                                            if v_u_378 then
                                                local v379 = v_u_378.Name
                                                if v_u_11(v379, "KLAXXON") or v_u_378.Parent and v_u_11(v_u_378.Parent.Name, "KLAXXON") then
                                                    return
                                                else
                                                    if v_u_378:IsA("ScreenGui") then
                                                        local v380
                                                        if v_u_378.Parent == v_u_3 then
                                                            v380 = true
                                                        else
                                                            local v381 = gethui
                                                            if typeof(v381) == "function" and v_u_378.Parent == gethui() then
                                                                v380 = true
                                                            else
                                                                local v382 = get_hidden_gui
                                                                v380 = typeof(v382) == "function" and v_u_378.Parent == get_hidden_gui() and true or v_u_378:IsDescendantOf(v_u_3)
                                                            end
                                                        end
                                                        if v380 and v_u_378.DisplayOrder >= 2000000000 then
                                                            v_u_39("Exploit ScreenGui Max DisplayOrder Yakaland\196\177", "V5 Max DisplayOrder Tespiti", "SEC-03-805", v_u_378, "ScreenGui.DisplayOrder Taramas\196\177 (CoreGui / Hidden GUI)")
                                                            return
                                                        end
                                                        if v_u_11(v379, "_DPP_", 1, true) or v_u_11(v379, "_DPP", 1, true) then
                                                            v_u_39("Dark Dex / Dex++ ScreenGui Yakaland\196\177: " .. v379, "V7 Dark Dex Prefix Tespiti", "SEC-03-806", v_u_378, "ScreenGui Name Prefix _DPP_ Scan")
                                                            return
                                                        end
                                                        if v380 and v_u_11(v379, "[^%w_]") then
                                                            v_u_39("Exploit RandomString GUI \196\176mi Yakaland\196\177: " .. v379, "V7 Exploit RandomString Name Tespiti", "SEC-03-807", v_u_378, "ScreenGui Special Character Regex Scan (CoreGui / Hidden GUI)")
                                                            return
                                                        end
                                                        if v380 and not v_u_21[v379] then
                                                            v_u_39("CoreGui Whitelist D\196\177\197\159\196\177 Exploit GUI Yakaland\196\177: " .. v379, "V7 CoreGui Whitelist Violation", "SEC-03-808", v_u_378, "CoreGui ScreenGui Whitelist Scan")
                                                        end
                                                    end
                                                    if v_u_378:IsDescendantOf(v_u_7) == false and (v_u_378:IsDescendantOf(v_u_3) == false and v_u_378.Parent) then
                                                        local v383 = v_u_378.Parent.Name
                                                        if v383 == "PlayerScripts" or (v383 == "PlayerModule" or (v383 == "CameraModule" or v383 == "MouseLockController")) then
                                                            return
                                                        end
                                                    end
                                                    local v384 = v_u_378.Name
                                                    if v_u_18[v384] then
                                                        v_u_39("IY Sabit Nesne Ad\196\177 Yakaland\196\177: " .. v384 .. " (" .. v_u_18[v384] .. ")", "V4 0ms Sabit Nesne \196\176smi Tespiti", "SEC-03-602", v_u_378, "DescendantAdded / GetDescendants Taramas\196\177")
                                                    elseif v_u_378:IsA("TextLabel") or (v_u_378:IsA("TextBox") or v_u_378:IsA("TextButton")) then
                                                        local v385 = v_u_12(v_u_378.Text or "")
                                                        local v386 = v_u_12(v_u_378.PlaceholderText or "")
                                                        for _, v387 in ipairs(v_u_19) do
                                                            if v_u_11(v385, v387, 1, true) or v_u_11(v386, v387, 1, true) then
                                                                v_u_39("UI Metin \196\176\195\167eri\196\159i Yakaland\196\177: \"" .. v387 .. "\"", "V4 UI Metin Tespiti", "SEC-03-604", v_u_378, "TextLabel/TextBox Metin Taramas\196\177")
                                                                return
                                                            end
                                                        end
                                                    end
                                                end
                                            else
                                                return
                                            end
                                        end)
                                    end
                                end
                            end
                        end)
                    end
                end
            end)
            task.wait(1.5)
        end
    end)
end)
pcall(function()
    -- upvalues: (copy) v_u_11, (copy) v_u_12, (copy) v_u_39
    local v_u_388 = {
        "infiniteyield",
        "infyiff",
        "bindsandplugins",
        "editaliases",
        "editkeybinds",
        "edittheme",
        "editwaypoints",
        "imgstudiopluginlogo",
        "iy_fe.iy",
        "waxgetcustomasset",
        "waxwritefile",
        "edgeiy"
    }
    local function v396(p_u_389) -- name: checkCustomAssetPatterns
        -- upvalues: (ref) v_u_11, (ref) v_u_12, (copy) v_u_388, (ref) v_u_39
        pcall(function()
            -- upvalues: (copy) p_u_389, (ref) v_u_11, (ref) v_u_12, (ref) v_u_388, (ref) v_u_39
            if p_u_389 and not v_u_11(p_u_389.Name, "KLAXXON") then
                local v390 = ""
                if p_u_389:IsA("ImageLabel") or p_u_389:IsA("ImageButton") then
                    local v391 = p_u_389.Image or ""
                    v390 = tostring(v391)
                elseif p_u_389:IsA("Decal") or p_u_389:IsA("Texture") then
                    local v392 = p_u_389.Texture or ""
                    v390 = tostring(v392)
                elseif p_u_389:IsA("Sound") then
                    local v393 = p_u_389.SoundId or ""
                    v390 = tostring(v393)
                end
                if v390 ~= "" then
                    local v394 = v_u_12(v390)
                    for _, v395 in ipairs(v_u_388) do
                        if v_u_11(v394, v395, 1, true) then
                            v_u_39("Solara v3 \195\150zel Dosya/Asset Yolu Yakaland\196\177: " .. v390, "V11 Solara Custom File Asset Pattern", "SEC-03-997", p_u_389, "Image/Texture/Sound Property Keyword Scan (\'" .. v395 .. "\')")
                            return
                        end
                    end
                end
            end
        end)
    end
    game.DescendantAdded:Connect(v396)
    pcall(function()
        -- upvalues: (ref) v_u_11, (ref) v_u_12, (copy) v_u_388, (ref) v_u_39
        for _, v_u_397 in ipairs(game:GetDescendants()) do
            pcall(function()
                -- upvalues: (copy) v_u_397, (ref) v_u_11, (ref) v_u_12, (ref) v_u_388, (ref) v_u_39
                if v_u_397 and not v_u_11(v_u_397.Name, "KLAXXON") then
                    local v398 = ""
                    if v_u_397:IsA("ImageLabel") or v_u_397:IsA("ImageButton") then
                        local v399 = v_u_397.Image or ""
                        v398 = tostring(v399)
                    elseif v_u_397:IsA("Decal") or v_u_397:IsA("Texture") then
                        local v400 = v_u_397.Texture or ""
                        v398 = tostring(v400)
                    elseif v_u_397:IsA("Sound") then
                        local v401 = v_u_397.SoundId or ""
                        v398 = tostring(v401)
                    end
                    if v398 ~= "" then
                        local v402 = v_u_12(v398)
                        for _, v403 in ipairs(v_u_388) do
                            if v_u_11(v402, v403, 1, true) then
                                v_u_39("Solara v3 \195\150zel Dosya/Asset Yolu Yakaland\196\177: " .. v398, "V11 Solara Custom File Asset Pattern", "SEC-03-997", v_u_397, "Image/Texture/Sound Property Keyword Scan (\'" .. v403 .. "\')")
                                return
                            end
                        end
                    end
                end
            end)
        end
    end)
end)
local function v_u_409(p404) -- name: isIYRandomString
    if not p404 or type(p404) ~= "string" then
        return false
    end
    local v405 = #p404
    if v405 < 8 or v405 > 35 then
        return false
    end
    local v406 = 0
    for v407 = 1, v405 do
        local v408 = string.byte(p404, v407)
        if v408 >= 33 and (v408 <= 47 and (v408 ~= 45 and v408 ~= 46)) or (v408 >= 58 and v408 <= 64 or (v408 >= 91 and (v408 <= 96 and v408 ~= 95) or v408 >= 123 and v408 <= 126)) then
            v406 = v406 + 1
        end
    end
    return v406 >= 2
end
pcall(function()
    -- upvalues: (copy) v_u_5, (copy) v_u_12, (copy) v_u_409, (copy) v_u_11, (copy) v_u_39, (copy) v_u_6
    local v_u_410 = nil
    local function v422() -- name: snifferLoop
        -- upvalues: (ref) v_u_5, (ref) v_u_12, (ref) v_u_409, (ref) v_u_11, (ref) v_u_410, (ref) v_u_39
        pcall(function()
            -- upvalues: (ref) v_u_5, (ref) v_u_12, (ref) v_u_409, (ref) v_u_11, (ref) v_u_410, (ref) v_u_39
            local v_u_411 = v_u_5:GetFocusedTextBox()
            if v_u_411 then
                local v412 = v_u_411.Name
                local v413 = v_u_12
                local v414 = v_u_411.PlaceholderText or ""
                local v415 = v413((tostring(v414)))
                local v416 = v_u_12
                local v417 = v_u_411.Text or ""
                v416((tostring(v417)))
                if v_u_409(v412) or ((v415 == "command" or (v415 == "command 2" or (v415 == "match string" or (v_u_11(v415, "plugin", 1, true) ~= nil or (v412 == "Cmdbar" or v412 == "Cmdbar_2"))))) and true or v412 == "Cmdbar_3") then
                    local v418 = 0
                    while v_u_411.Parent and (v_u_411.Parent ~= game and v418 < 25) do
                        v_u_411 = v_u_411.Parent
                        v418 = v418 + 1
                    end
                    if v_u_411 and (v_u_411 ~= v_u_410 and not v_u_11(v_u_411.Name, "KLAXXON")) then
                        v_u_410 = v_u_411
                        local v419 = v_u_39
                        local v420 = v_u_411.Name
                        v419("Solara v3 CoreGui Gizli IY ScreenGui Yakaland\196\177: " .. tostring(v420), "V12 Real-Time C-Focus Sniffer", "SEC-03-998", v_u_411, "RunService.Heartbeat -> UserInputService:GetFocusedTextBox() C-Tree Extraction")
                        pcall(function()
                            -- upvalues: (ref) v_u_411, (ref) v_u_409, (ref) v_u_39
                            for _, v421 in ipairs(v_u_411:GetDescendants()) do
                                if v_u_409(v421.Name) then
                                    v_u_39("IY randomString Alt Nesnesi De\197\159ifre Edildi: " .. v421.Name .. " (" .. v421.ClassName .. ")", "V12 IY RandomString Element Extraction", "SEC-03-999", v421, "De-obfuscated Child Analysis")
                                end
                            end
                        end)
                    end
                end
            end
        end)
    end
    v_u_6.Heartbeat:Connect(v422)
    v_u_5.InputBegan:Connect(v422)
    v_u_5.TextBoxFocused:Connect(v422)
end)
pcall(function()
    -- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_11, (copy) v_u_409, (copy) v_u_39
    local function v435(p_u_423) -- name: checkObjectsAtPointer
        -- upvalues: (ref) v_u_5, (ref) v_u_4, (ref) v_u_11, (ref) v_u_409, (ref) v_u_39
        pcall(function()
            -- upvalues: (copy) p_u_423, (ref) v_u_5, (ref) v_u_4, (ref) v_u_11, (ref) v_u_409, (ref) v_u_39
            if p_u_423.UserInputType == Enum.UserInputType.MouseButton1 or p_u_423.UserInputType == Enum.UserInputType.Touch then
                local v_u_424 = v_u_5:GetMouseLocation()
                local v425, v426 = pcall(function()
                    -- upvalues: (ref) v_u_4, (copy) v_u_424
                    return v_u_4:GetGuiObjectsAtPosition(v_u_424.X, v_u_424.Y)
                end)
                if v425 and (v426 and type(v426) == "table") then
                    for _, v430 in ipairs(v426) do
                        if v430 and (typeof(v430) == "Instance" and (not v_u_11(v430.Name, "KLAXXON") and v_u_409(v430.Name))) then
                            local v428 = v430
                            local v429 = 0
                            while v430.Parent and (v430.Parent ~= game and v429 < 20) do
                                local v430 = v430.Parent
                                v429 = v429 + 1
                            end
                            local v431 = v_u_39
                            local v432 = v428.Name
                            local v433 = tostring(v432)
                            local v434 = v430.Name
                            v431("\196\176mle\195\167 Alt\196\177nda Gizli Exploit GUI Yakaland\196\177: " .. v433 .. " (K\195\182k: " .. tostring(v434) .. ")", "V12 GuiService Pointer Trap", "SEC-03-988", v428, "GuiService:GetGuiObjectsAtPosition() Pointer Intercept")
                            return
                        end
                    end
                end
            end
        end)
    end
    v_u_5.InputBegan:Connect(v435)
end)
pcall(function()
    -- upvalues: (copy) v_u_409, (copy) v_u_39
    local function v437(p_u_436) -- name: inspectSelectionBox
        -- upvalues: (ref) v_u_409, (ref) v_u_39
        pcall(function()
            -- upvalues: (copy) p_u_436, (ref) v_u_409, (ref) v_u_39
            if (p_u_436:IsA("SelectionBox") or (p_u_436:IsA("Highlight") or p_u_436:IsA("BoxHandleAdornment"))) and v_u_409(p_u_436.Name) then
                v_u_39("IY randomString SelectionBox/Highlight Yakaland\196\177: " .. p_u_436.Name, "V12 SelectionBox Adornment Leak", "SEC-03-989", p_u_436, "SelectionBox Adornment Pattern Matching (" .. p_u_436.ClassName .. ")")
            end
        end)
    end
    game.DescendantAdded:Connect(v437)
    pcall(function()
        -- upvalues: (ref) v_u_409, (ref) v_u_39
        for _, v_u_438 in ipairs(game:GetDescendants()) do
            pcall(function()
                -- upvalues: (copy) v_u_438, (ref) v_u_409, (ref) v_u_39
                if (v_u_438:IsA("SelectionBox") or (v_u_438:IsA("Highlight") or v_u_438:IsA("BoxHandleAdornment"))) and v_u_409(v_u_438.Name) then
                    v_u_39("IY randomString SelectionBox/Highlight Yakaland\196\177: " .. v_u_438.Name, "V12 SelectionBox Adornment Leak", "SEC-03-989", v_u_438, "SelectionBox Adornment Pattern Matching (" .. v_u_438.ClassName .. ")")
                end
            end)
        end
    end)
end)
