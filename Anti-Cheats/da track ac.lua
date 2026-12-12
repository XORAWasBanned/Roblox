return function(originalPrototype278, ROOT_UPVALUES, ...)
    local constructors = {}
    local VM = nil
    local function iterate_values(_, iterator, state, index)
        coroutine.yield()
        for key, value in iterator, state, index do
            coroutine.yield(true, key, value)
        end
    end
    local function uint32(value)
        return value % 4294967296
    end
    local function mul32(left, right)
        local low_left = bit32.band(left, 65535)
        local low_right = bit32.band(right, 65535)
        local high_left = bit32.rshift(left, 16)
        local high_right = bit32.rshift(right, 16)
        return bit32.band(low_left * low_right + bit32.lshift(bit32.band(low_left * high_right + high_left * low_right, 65535), 16), 4294967295)
    end
    local function native_0(p_u_1858)
        return function()
            local v1859 = p_u_1858[1][7]
            local v1860 = p_u_1858[1][6]
            v1859[v1860] = v1859[v1860] + 1
            local _ = game.Name
            p_u_1858[2][7][p_u_1858[2][6]]()
        end
    end
    local function native_3(_)
        return function(...)
            return {"RLocked", ...}
        end
    end
    local function native_6(_)
        return function(...)
            return {"indexInstance", ...}
        end
    end
    local function native_8(p_u_338)
        return function()
            return p_u_338[1](p_u_338[2])
        end
    end
    local function native_11(p_u_1233)
        return function()
            p_u_1233[1]:FireServer(p_u_1233[2][7][p_u_1233[2][6]])
        end
    end
    local function native_12(p_u_2223)
        return function()
            p_u_2223[2][7][p_u_2223[2][6]] = p_u_2223[1]()
        end
    end
    local function native_13(p_u_6187)
        return function()
            p_u_6187[1]:brother_welcome_to_anticheat_bp()
        end
    end
    local function native_17(p_u_4982)
        return function()
            return p_u_4982[1][nil]
        end
    end
    local function native_18(_)
        return function(p_u_741)
            return function(...)
                return p_u_741(...)
            end
        end
    end
    local function native_20()
        return function(p_u_5122)
            return not pcall(function()
                setfenv(p_u_5122, getfenv(p_u_5122))
            end)
        end
    end
    local function native_26(p_u_2025)
        return function()
            return p_u_2025[1][7][p_u_2025[1][6]]:GetAttribute("CHECKER_1")
        end
    end
    local function native_29(p_u_1862)
        return function(p1863, p1864)
            if not p1864 then
                local v1865 = p1863.UserInputType
                local v1866 = Enum.UserInputType.MouseButton1
                if p_u_1862[1](v1865, v1866) then
                    p_u_1862[3][7][p_u_1862[3][6]] = p_u_1862[2]()
                end
            end
        end
    end
    local function native_30(p_u_2002)
        return function()
            local v2003 = p_u_2002[1]()
            local v2004 = p_u_2002[2][7][p_u_2002[2][6]].GetMouseLocation(p_u_2002[2][7][p_u_2002[2][6]])
            if (p_u_2002[3][7][p_u_2002[3][6]] - v2004).Magnitude > 3 then
                p_u_2002[4][7][p_u_2002[4][6]] = v2003
            end
            p_u_2002[3][7][p_u_2002[3][6]] = v2004
            p_u_2002[6][7][p_u_2002[6][6]] = p_u_2002[5][7][p_u_2002[5][6]]
            p_u_2002[5][7][p_u_2002[5][6]] = p_u_2002[2][7][p_u_2002[2][6]].GetMouseDelta(p_u_2002[2][7][p_u_2002[2][6]])
            local v2005 = p_u_2002[2][7][p_u_2002[2][6]].MouseBehavior
            if not p_u_2002[7](v2005, p_u_2002[8][7][p_u_2002[8][6]]) then
                p_u_2002[8][7][p_u_2002[8][6]] = v2005
                p_u_2002[9][7][p_u_2002[9][6]] = table.find({Enum.MouseBehavior.LockCenter, Enum.MouseBehavior.LockCurrentPosition}, p_u_2002[2][7][p_u_2002[2][6]].MouseBehavior) ~= nil
                p_u_2002[10][v2005] = v2003
            end
            local v2006 = p_u_2002[11][7][p_u_2002[11][6]].GetCore(p_u_2002[11][7][p_u_2002[11][6]], "DevConsoleVisible")
            if not p_u_2002[7](v2006, p_u_2002[12][7][p_u_2002[12][6]]) then
                p_u_2002[12][7][p_u_2002[12][6]] = v2006
                if not v2006 then
                    p_u_2002[13][7][p_u_2002[13][6]] = v2003
                end
            end
            p_u_2002[15][7][p_u_2002[15][6]] = p_u_2002[14].Hit.Position
            p_u_2002[16][7][p_u_2002[16][6]] = p_u_2002[14].UnitRay.Origin
            p_u_2002[17][7][p_u_2002[17][6]] = p_u_2002[14].UnitRay.Direction
            p_u_2002[19][7][p_u_2002[19][6]] = p_u_2002[18].ViewportSize
            p_u_2002[20][7][p_u_2002[20][6]] = ""
            local v2007 = p_u_2002[14].Target
            if v2007 then
                local v2008 = v2007.FindFirstAncestorOfClass(v2007, "Model")
                local v2009
                if v2008 then
                    v2009 = v2008.FindFirstChildOfClass(v2008, "Humanoid")
                else
                    v2009 = v2008
                end
                if v2009 then
                    p_u_2002[20][7][p_u_2002[20][6]] = v2008.Name
                end
            end
        end
    end
    local function native_33(p_u_1689)
        return function()
            local v1690 = p_u_1689[1].CFrame.LookVector
            if (v1690 - p_u_1689[2][7][p_u_1689[2][6]]).Magnitude > 0.0001 then
                p_u_1689[4][7][p_u_1689[4][6]] = p_u_1689[3]()
            end
            p_u_1689[2][7][p_u_1689[2][6]] = v1690
        end
    end
    local function native_40(_)
        return function(...)
            return {"tvk", "kick", ...}
        end
    end
    local function native_45(_)
        return function(...)
            return {"namecallInstance", ...}
        end
    end
    local function native_48(_)
        return function()
            game:HttpGetAsync("https://google.com")
        end
    end
    local function native_49(p_u_135)
        return function()
            return p_u_135[1].Detected("crash", "Tamper Protection 0x7D2B")
        end
    end
    local function native_50(p_u_6260)
        return function()
            local v6261 = p_u_6260[1][7]
            local v6262 = p_u_6260[1][6]
            v6261[v6262] = v6261[v6262] + 1
            game:FindFirstChild("")
            p_u_6260[2][7][p_u_6260[2][6]]()
        end
    end
    local function native_52()
        return function(...)
            return {"Kill", ...}
        end
    end
    local function native_54(p_u_5094)
        return function(p5095, p5096)
            if not p5096 then
                local v5097 = p5095.UserInputType
                local v5098 = Enum.UserInputType.MouseButton1
                if p_u_5094[1](v5097, v5098) then
                    p_u_5094[3][7][p_u_5094[3][6]] = p_u_5094[2]()
                end
            end
        end
    end
    local function native_60(p_u_5394)
        return function()
            return p_u_5394[1](p_u_5394[2])
        end
    end
    local function native_63(p_u_1691)
        return function()
            return os.clock() + (p_u_1691[1][7][p_u_1691[1][6]] - p_u_1691[2][7][p_u_1691[2][6]])
        end
    end
    local function native_71(p_u_3159)
        return function()
            p_u_3159[1][nil] = nil
        end
    end
    local function native_73(_)
        return function(p_u_3452)
            return coroutine.wrap(function(...)
                local function v_u_3453(...)
                    return v_u_3453(coroutine.yield(p_u_3452(...)))
                end
                v_u_3453(...)
            end)
        end
    end
    local function native_74(p_u_134)
        return function()
            p_u_134[2][7][p_u_134[2][6]] = p_u_134[1]()
        end
    end
    local function native_78()
        return function()
        end
    end
    local function native_79(p_u_3604)
        return function()
            p_u_3604[1][7][p_u_3604[1][6]]:RequestInternal("https://google.com")
        end
    end
    local function native_85(p_u_3349)
        return function()
            p_u_3349[2][7][p_u_3349[2][6]] = function()
                local v3350 = p_u_3349[1][7]
                local v3351 = p_u_3349[1][6]
                v3350[v3351] = v3350[v3351] + 1
                coroutine.wrap(p_u_3349[2][7][p_u_3349[2][6]])()
            end
            p_u_3349[2][7][p_u_3349[2][6]]()
        end
    end
    local function native_87(p_u_184)
        return function(p185, p186)
            if not p186 then
                if p_u_184[1](p185.UserInputType, Enum.UserInputType.MouseMovement) then
                    if p185.Position.Magnitude > 3 then
                        p_u_184[3][7][p_u_184[3][6]] = p_u_184[2]()
                    end
                    p_u_184[4][7][p_u_184[4][6]] = p_u_184[2]()
                    p_u_184[5][7][p_u_184[5][6]] = p_u_184[2]()
                end
                local v187 = p185.KeyCode
                local v188 = Enum.KeyCode.Thumbstick2
                if p_u_184[1](v187, v188) then
                    p_u_184[5][7][p_u_184[5][6]] = p_u_184[2]()
                end
            end
        end
    end
    local function native_88(p_u_2464)
        return function()
            local v2465 = p_u_2464[1][7][p_u_2464[1][6]].GetMouseLocation(p_u_2464[1][7][p_u_2464[1][6]])
            if (p_u_2464[2][7][p_u_2464[2][6]] - v2465).Magnitude > 3 then
                p_u_2464[4][7][p_u_2464[4][6]] = p_u_2464[3]()
            end
            p_u_2464[2][7][p_u_2464[2][6]] = v2465
            p_u_2464[5][7][p_u_2464[5][6]] = p_u_2464[3]()
            p_u_2464[6][7][p_u_2464[6][6]] = p_u_2464[3]()
        end
    end
    local function native_89(p_u_4825)
        return function()
            p_u_4825[1][7][p_u_4825[1][6]] = false
        end
    end
    local function native_92(p_u_831)
        return function()
            return p_u_831[1].tvk[2]("Tamper Protection 0x7D2C")
        end
    end
    local function native_95(p_u_3728)
        return function()
            local v3729 = p_u_3728[1][7]
            local v3730 = p_u_3728[1][6]
            v3729[v3730] = v3729[v3730] + 1
            game.Parent = nil
            p_u_3728[2][7][p_u_3728[2][6]]()
        end
    end
    local function native_96()
        return function()
            string.reverse("Roblox Internal Input Telemetry Handler")
            string.reverse("Tampering or reverse engineering may result in a DMCA violation and/or cease-and-desist letter")
            string.reverse("This script is protected by DRM virtualisation software. Attempting to deobfuscate this script to get the original source is considered to be misuse of this material.")
        end
    end
    local function native_98(p_u_5244)
        return function()
            p_u_5244[1][7][p_u_5244[1][6]] = true
            p_u_5244[3][7][p_u_5244[3][6]] = p_u_5244[2]()
        end
    end
    local function native_99(p_u_3229)
        return function()
            while true do
                local v3230 = buffer.create(1073741824)
                buffer.fill(v3230, 1000000000, 1 / 0, 10000000)
                local v3231 = p_u_3229[1]
                table.insert(v3231, v3230)
                p_u_3229[2](game, "AddTag", v3230)
            end
        end
    end
    local function native_100(p_u_5245)
        return function()
            p_u_5245[1][7][p_u_5245[1][6]] = true
        end
    end
    local function native_101(p_u_5407)
        return function(p5408)
            if p_u_5407[1][7][p_u_5407[1][6]] == 0 then
                for _, v5409 in pairs((string.split(debug.traceback(), "\n"))) do
                    if v5409 ~= "" and not string.find(v5409, p_u_5407[2]) then
                        p_u_5407[3](p_u_5407[4][7][p_u_5407[4][6]], p_u_5407[5], p_u_5407[6].NextNumber(p_u_5407[6]), 1, v5409)
                        return ""
                    end
                end
                for v5410 = 1, 20 do
                    local v5411, v5412 = pcall(getfenv, v5410)
                    if v5411 and (v5412 and p_u_5407[7](v5412, "getgenv") ~= nil) then
                        p_u_5407[3](p_u_5407[4][7][p_u_5407[4][6]], p_u_5407[5], p_u_5407[6].NextNumber(p_u_5407[6]), 2, v5410)
                        return ""
                    end
                end
            end
            local v5413 = p_u_5407[1][7]
            local v5414 = p_u_5407[1][6]
            v5413[v5414] = v5413[v5414] + 1
            return tostring(p5408)
        end
    end
    local function native_102(p_u_6263)
        return function(p6264, p6265)
            if p_u_6263[1](p6264, p6265) then
                return true
            end
            if not (p_u_6263[1](typeof(p6264), "table") and p_u_6263[1](typeof(p6265), "table")) then
                return false
            end
            for v6266, v6267 in pairs(p6264) do
                if not p_u_6263[2][7][p_u_6263[2][6]](v6267, p6265[v6266]) then
                    return false
                end
            end
            for v6268 in pairs(p6265) do
                if p6264[v6268] == nil then
                    return false
                end
            end
            return true
        end
    end
    local function native_103(p_u_183)
        return function()
            p_u_183[1][7][p_u_183[1][6]]:SetAttribute("CHECKER_1", p_u_183[2])
        end
    end
    local function native_105(_)
        return function(...)
            return {"Detected", ...}
        end
    end
    local function native_107(p_u_473)
        return function()
            local v474 = p_u_473[1]
            local v475 = p_u_473[2][7][p_u_473[2][6]]
            local v476 = {16, "Gotham", Vector2.new(1000, 1000)}
            local v_u_477 = v474(v475, "GetTextSize", "\239\191\191", table.unpack(v476))
            local function v484(p478)
                local v479 = p_u_473[3]
                local v480 = p_u_473[4]
                local v481 = p_u_473[1]
                local v482 = p_u_473[2][7][p_u_473[2][6]]
                local v483 = {16, "Gotham", Vector2.new(1000, 1000)}
                return not v479(v480(v481(v482, "GetTextSize", p478, table.unpack(v483)), "Magnitude"), p_u_473[4](v_u_477, "Magnitude"))
            end
            p_u_473[5][7][p_u_473[5][6]] = version()
            p_u_473[7][7][p_u_473[7][6]] = p_u_473[4](p_u_473[6][7][p_u_473[6][6]], "PreferredInput")
            local v485 = string.lower(p_u_473[1](p_u_473[6][7][p_u_473[6][6]], "GetImageForKeyCode", Enum[p_u_473[8]("KeyCode")][p_u_473[8]("ButtonSelect")]))
            local v486 = string.match(p_u_473[5][7][p_u_473[5][6]], "^0%.") ~= nil
            local v487 = p_u_473[1](p_u_473[9][7][p_u_473[9][6]], "IsTenFootInterface") or string.match(p_u_473[5][7][p_u_473[5][6]], "^1%.") ~= nil
            local v488 = string.match(p_u_473[5][7][p_u_473[5][6]], "^2%.")
            local v489 = p_u_473[4](p_u_473[6][7][p_u_473[6][6]], "VREnabled")
            if v489 then
                v489 = p_u_473[4](p_u_473[10][7][p_u_473[10][6]], "VREnabled")
            end
            local v490 = p_u_473[4](p_u_473[9][7][p_u_473[9][6]], "IsWindows")
            local v491 = v484("\239\163\191")
            local v492 = p_u_473[11][7]
            local v493 = p_u_473[11][6]
            local v494
            if v487 then
                v494 = string.match(v485, "ps4") and "PS4" or (string.match(v485, "ps5") and "PS5" or ((string.match(v485, "xbox") or v490) and "XBoxOne" or "Unknown"))
            elseif v488 then
                v494 = v490 and "UWP" or (v491 and "IOS" or (p_u_473[4](p_u_473[6][7][p_u_473[6][6]], "TouchEnabled") and "Android" or "Linux"))
            elseif v486 then
                v494 = v490 and "Windows" or (v491 and "OSX" or "Unknown")
            else
                v494 = v489 and (v488 and "MetaOS" or "Unknown") or "Unknown"
            end
            v492[v493] = v494
        end
    end
    local function native_110(p_u_5449)
        return function()
            p_u_5449[1](p_u_5449[2][7][p_u_5449[2][6]], "Message", string.format("%s\n`7MM\"\"\"Mq.`7MMF\' .M\"\"\"bgd MMP\"\"MM\"\"YMM `7MMF\' .M\"\"\"bgd\n  MM   `MM. MM  ,MI    \"Y P\'   MM   `7   MM  ,MI    \"Y\n  MM   ,M9  MM  `MMb.          MM        MM  `MMb.\n  MMmmdM9   MM    `YMMNq.      MM        MM    `YMMNq.\n  MM        MM  .     `MM      MM        MM  .     `MM\n  MM        MM  Mb     dM      MM        MM  Mb     dM\n.JMML.    .JMML.P\"Ybmmd\"     .JMML.    .JMML.P\"Ybmmd\"\n\nPistis Version: %s\nRoblox Version: %s\nPlatform: %s\nDebug Mode: %s\nEnvironment: %s\n", string.rep("\n", 50), p_u_5449[3], p_u_5449[4][7][p_u_5449[4][6]], p_u_5449[5][7][p_u_5449[5][6]], p_u_5449[6][7][p_u_5449[6][6]] and "Enabled" or "Disabled", p_u_5449[7] and "Roblox Studio" or "Live Client"))
        end
    end
    local function native_115(p_u_1861)
        return function()
            p_u_1861[1][7][p_u_1861[1][6]] = false
            p_u_1861[3][7][p_u_1861[3][6]] = p_u_1861[2]()
        end
    end
    local function native_122(p_u_3256)
        return function()
            return p_u_3256[1](p_u_3256[2])
        end
    end
    local function native_123(p_u_2568)
        return function()
            if p_u_2568[1](p_u_2568[2], "GetAttribute", "Attacking") then
                p_u_2568[4][7][p_u_2568[4][6]] = p_u_2568[3]()
            end
        end
    end
    constructors[69] = function(UPVALUES)
        local modulus = 4503599627370496.0
        local limb = 67108864
        local increment = 2240464499230605.0
        local function step(state)
            local low = state % limb
            local high = (state - low) / limb
            local cross = (high * 12565381 + low * 13755507) % limb
            local product = (cross * limb + low * 12565381) % modulus
            return (product + increment) % modulus
        end
        return function(key, mode, cipher, destination, index)
            assert(mode == 0, "only the recovered mode0 is supported")
            local state = 4375339660799637.0
            for _ = 1, 4 do
                local word = key % 65536
                key = (key - word) / 65536
                state = step((state + word) % modulus)
            end
            local streamKey = {}
            for position = 1, 32 do
                state = step(state)
                streamKey[position] = (state - state % 17592186044416.0) / 17592186044416.0
            end
            local box = {}
            for i = 0, 255 do
                box[i] = i
            end
            local j = 0
            for i = 0, 255 do
                j = (j + box[i] + streamKey[i % 32 + 1]) % 256
                box[i], box[j] = box[j], box[i]
            end
            local output = {}
            local i = 0
            j = 0
            for position = 1, #cipher do
                i = (i + 1) % 256
                j = (j + box[i]) % 256
                box[i], box[j] = box[j], box[i]
                local byte = box[(box[i] + box[j]) % 256]
                output[position] = string.char(bit32.bxor(string.byte(cipher, position), byte))
            end
            destination[index] = table.concat(output)
        end
    end
    constructors[129] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[37] = ...
            R[1] = {}
            R[36] = {}
            R[3] = UPVALUES[1]
            R[3] = R[3]("kv")
            R[36].__mode = R[3]
            R[3] = UPVALUES[2]
            R[4] = UPVALUES[3]
            R[3] = R[3](R[4])
            R[36].__index = R[3]
            R[3] = UPVALUES[2]
            R[4] = UPVALUES[3]
            R[3] = R[3](R[4])
            R[36].__newindex = R[3]
            R[3] = UPVALUES[2]
            R[4] = UPVALUES[3]
            R[3] = R[3](R[4])
            R[36].__namecall = R[3]
            R[3] = UPVALUES[2]
            R[4] = UPVALUES[3]
            R[3] = R[3](R[4])
            R[36].__call = R[3]
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = UPVALUES[3]
                v_u_3803 = v3870
                local v3878 = constructors[135](v3872)
                setfenv(v3878, ENV)
                R[3] = v3878
            end
            R[36].__tostring = R[3]
            R[3] = UPVALUES[2]
            R[4] = UPVALUES[3]
            R[3] = R[3](R[4])
            R[36].__len = R[3]
            R[34] = ENV.setmetatable
            R[35] = {}
            R[35][false] = R[1]
            R[2] = ENV.newproxy
            R[2] = R[2](true)
            R[3] = UPVALUES[4]
            R[3] = R[3](16)
            R[35][R[2]] = R[3]
            R[2] = ENV.newproxy
            R[2] = R[2](true)
            R[35][R[1]] = R[2]
            R[1] = UPVALUES[4]
            R[1] = R[1](16)
            R[35][R[1]] = R[37]
            R[1] = UPVALUES[3]
            R[35][R[37]] = R[1]
            R[34] = R[34](R[35], R[36])
            R[1] = ENV.table
            R[1] = R[1].freeze
            R[1](R[34])
            R[36].__metatable = false
            R[1] = UPVALUES[5]
            R[37] = R[1](R[34])
            while true do
                R[1] = UPVALUES[5]
                R[36] = R[1](R[34])
                R[35] = UPVALUES[6]
                R[35] = R[35](R[36], R[37])
                if not R[35] then
                    R[1] = ENV.task
                    R[1] = R[1].wait
                    R[35] = UPVALUES[7].NextInteger
                    R[36] = UPVALUES[7]
                    R[38] = 3
                    R[35] = table.pack(R[35](R[36], 1, 3))
                    R[1](unpack(R[35], 1, R[35].n))
                    R[1] = UPVALUES[5]
                    R[36] = R[1](R[34])
                    R[35] = UPVALUES[6]
                    R[37] = 0
                    R[35] = R[35](R[36], 0)
                    R[5] = 102
                    R[1] = not R[35]
                    do
                        local v4290 = v_u_3803
                        if v4290 then
                            for v4291 in next, v4290 do
                                if v4290 then
                                    local v4292 = v4290[v4291]
                                    if v4292 then
                                        v4292[7] = v4292
                                        v4292[3] = R[v4291]
                                        v4292[6] = 3
                                        v4290[v4291] = nil
                                    end
                                end
                            end
                        end
                    end
                    return R[1]
                end
                R[1] = ENV.task
                R[6] = R[1].wait
                R[1] = UPVALUES[7].NextInteger
                R[2] = UPVALUES[7]
                R[3] = 1
                R[4] = 3
                R[1] = table.pack(R[1](R[2], 1, 3))
                R[6](unpack(R[1], 1, R[1].n))
            end
        end
    end
    constructors[130] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[5] = ...
            R[6] = ENV.Enum
            R[6] = R[6].AssetFetchStatus
            R[7] = R[6].None
            R[8] = UPVALUES[1]
            R[5] = R[8](R[5], R[7])
            R[10] = not R[5]
            if R[10] then
                R[5] = UPVALUES[2]
                R[6] = UPVALUES[3]
                R[7] = UPVALUES[4]
                R[5](R[6], R[7], true)
            else
            end
            return
        end
    end
    constructors[135] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[6] = UPVALUES[1]
            R[6]()
            return ""
        end
    end
    constructors[136] = native_11
    constructors[144] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[2] = ENV.unpack
            R[7] = UPVALUES[2]
            R[2] = table.pack(R[2](R[7]))
            R[7] = UPVALUES[1]
            R[2] = R[7](unpack(R[2], 1, R[2].n))
            do
                local v1077 = UPVALUES[3]
                v1077[7][v1077[6]] = R[2]
            end
            return ""
        end
    end
    constructors[148] = native_78
    constructors[150] = native_60
    constructors[155] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[32], R[33], R[34], R[35] = ...
            R[1] = ENV.Random
            R[1] = R[1].new
            R[9] = R[1](R[33])
            R[1] = ENV.math
            R[1] = R[1].floor
            R[2] = ENV.tick
            R[2] = table.pack(R[2]())
            R[1] = R[1](unpack(R[2], 1, R[2].n))
            R[2] = ENV.Random
            R[2] = R[2].new
            R[11] = R[2](R[1])
            R[2] = ENV.math
            R[2] = R[2].randomseed
            R[2](R[1])
            while true do
                R[1] = ENV.task
                R[1] = R[1].wait
                R[33] = UPVALUES[1]
                R[33] = table.pack(R[33](R[34], R[35]))
                R[1](unpack(R[33], 1, R[33].n))
                R[1] = ENV.math
                R[1] = R[1].random
                R[2] = R[1]()
                R[1] = R[11].NextNumber
                R[3] = R[1](R[11])
                R[1] = UPVALUES[2]
                R[1] = R[1](R[2], R[3])
                R[12] = not R[1]
                if R[12] then
                    do
                        local v4286 = UPVALUES[4]
                        R[8] = v4286[7][v4286[6]]
                    end
                    R[1] = R[9].NextNumber
                    R[4] = R[1](R[9])
                    R[1] = UPVALUES[3]
                    R[1](R[8], R[32], R[4], 1, R[2], R[3])
                else
                end
                do
                    local v4286 = UPVALUES[5]
                    R[2] = v4286[7][v4286[6]]
                end
                R[1] = R[9].NextNumber
                R[4] = table.pack(R[1](R[9]))
                R[1] = UPVALUES[3]
                R[3] = R[32]
                do
                    local v4348 = R[4]
                    local v4349 = v4348.n
                    v4348.n = 3 + v4349 - 1
                    table.move(v4348, 1, v4349, 3, v4348)
                    table.move(R, 2, 3, 1, v4348)
                    R[1](unpack(v4348, 1, v4348.n))
                end
            end
        end
    end
    constructors[162] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[33], R[34], R[35], R[36] = ...
            R[1] = ENV.Random
            R[1] = R[1].new
            R[1] = R[1](R[34])
            R[2] = ENV.Instance
            R[2] = R[2].new
            R[2] = R[2]("RemoteEvent")
            R[5] = ENV.string
            R[38] = R[5].rep
            R[5] = UPVALUES[1]
            R[39] = R[5]("RemoteEvent")
            R[38] = R[38](R[39], 3)
            R[5] = ENV.string
            R[39] = R[5].rep
            R[39] = R[39]("\n", 10)
            R[5] = R[38] .. R[39]
            R[4] = "\"'!/)]\\." .. R[5]
            R[2].Name = R[4]
            do
                local v4244 = UPVALUES[2]
                R[4] = v4244[7][v4244[6]]
            end
            R[2].Parent = R[4]
            while true do
                R[3] = ENV.gcinfo
                R[3] = R[3]()
                R[39] = ENV.pcall
                do
                    local v4353 = v_u_3803
                    local v4355 = {}
                    v4355[1] = R[2]
                    v4355[2] = UPVALUES[3]
                    v_u_3803 = v4353
                    local v4361 = constructors[136](v4355)
                    setfenv(v4361, ENV)
                    R[40] = v4361
                end
                R[39], R[40] = R[39](R[40])
                if R[39] then
                    do
                        local v4286 = UPVALUES[5]
                        R[38] = v4286[7][v4286[6]]
                    end
                    R[4] = R[1].NextNumber
                    R[40] = R[4](R[1])
                    R[37] = UPVALUES[4]
                    R[37](R[38], R[33], R[40], 1)
                else
                    R[39] = R[40] ~= "Max lua stack size reached"
                    if R[39] then
                        do
                            local v4286 = UPVALUES[5]
                            R[38] = v4286[7][v4286[6]]
                        end
                        R[4] = R[1].NextNumber
                        R[40] = R[4](R[1])
                        R[37] = UPVALUES[4]
                        R[37](R[38], R[33], R[40], 1)
                    else
                    end
                end
                R[4] = ENV.gcinfo
                R[4] = R[4]()
                R[3] = R[4] - R[3]
                if 70 >= R[3] then
                else
                    do
                        local v4286 = UPVALUES[5]
                        R[38] = v4286[7][v4286[6]]
                    end
                    R[3] = R[1].NextNumber
                    R[40] = R[3](R[1])
                    R[37] = UPVALUES[4]
                    R[37](R[38], R[33], R[40], 2)
                end
                do
                    local v4286 = UPVALUES[6]
                    R[38] = v4286[7][v4286[6]]
                end
                R[3] = R[1].NextNumber
                R[40] = table.pack(R[3](R[1]))
                R[37] = UPVALUES[4]
                R[39] = R[33]
                do
                    local v4348 = R[40]
                    local v4349 = v4348.n
                    v4348.n = 3 + v4349 - 1
                    table.move(v4348, 1, v4349, 3, v4348)
                    table.move(R, 38, 39, 1, v4348)
                    R[37](unpack(v4348, 1, v4348.n))
                end
                R[3] = ENV.task
                R[3] = R[3].wait
                R[34] = UPVALUES[7]
                R[34] = table.pack(R[34](R[35], R[36]))
                R[3](unpack(R[34], 1, R[34].n))
            end
        end
    end
    constructors[164] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[28] = ...
            R[1] = R[28].CharacterAdded
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = R[28]
                v_u_3803 = v3870
                local v3878 = constructors[293](v3872)
                setfenv(v3878, ENV)
                R[3] = v3878
            end
            R[4] = UPVALUES[1]
            R[4](R[1], R[3])
            R[27] = UPVALUES[2]
            R[29] = "GetPropertyChangedSignal"
            R[30] = "Character"
            R[27] = R[27](R[28], "GetPropertyChangedSignal", "Character")
            do
                local v4185 = v_u_3803
                local v4187 = {}
                v4187[1] = R[28]
                v_u_3803 = v4185
                local v4193 = constructors[201](v4187)
                setfenv(v4193, ENV)
                R[1] = v4193
            end
            R[3] = UPVALUES[1]
            R[3](R[27], R[1])
            R[1] = ENV.pcall
            do
                local v4185 = v_u_3803
                local v4187 = {}
                v4187[1] = R[28]
                v_u_3803 = v4185
                local v4193 = constructors[488](v4187)
                setfenv(v4193, ENV)
                R[3] = v4193
            end
            R[1](R[3])
            do
                local v4487 = v_u_3803
                if v4487 then
                    for v4488 in next, v4487 do
                        if v4487 then
                            local v4489 = v4487[v4488]
                            if v4489 then
                                v4489[7] = v4489
                                v4489[3] = R[v4488]
                                v4489[6] = 3
                                v4487[v4488] = nil
                            end
                        end
                    end
                end
            end
            return
        end
    end
    constructors[166] = native_20
    constructors[169] = native_103
    constructors[172] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[2] = UPVALUES[1]
            R[8] = UPVALUES[2]
            R[4] = "Kick" .. R[8]
            R[2] = R[2][R[4]]
            return R[2]
        end
    end
    constructors[173] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[18] = ...
            R[2] = ENV.table
            R[2] = R[2].create
            R[2] = R[2](R[18])
            R[17] = 1
            R[19] = 1
            v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
            v_u_3801 = 1 + 0
            v_u_3802 = R[18] + 0
            v_u_3799 = 1 - v_u_3801
            do
                v_u_3799 = 1
                local v4238
                v4238 = 1 <= v_u_3802
                if v4238 then
                    R[4] = 1
                    while true do
                        R[15] = UPVALUES[1].NextInteger
                        R[16] = UPVALUES[1]
                        R[17] = 1
                        R[18] = 16
                        R[15] = R[15](R[16], 1, 16)
                        R[5] = ENV.string
                        R[13] = R[5].sub
                        R[14] = "0123456789abcdef"
                        R[16] = R[15]
                        R[13] = R[13]("0123456789abcdef", R[15], R[15])
                        R[2][R[4]] = R[13]
                        do
                            v_u_3799 = v_u_3799 + 1
                            local v4238
                            v4238 = v_u_3799 <= v_u_3802
                            if not v4238 then
                                R[9] = 18
                                v_u_3799 = v_u_3800[7]
                                v_u_3802 = v_u_3800[6]
                                v_u_3801 = v_u_3800[9]
                                v_u_3800 = v_u_3800[5]
                                R[4] = ENV.table
                                R[4] = R[4].concat
                                do
                                    local v4655 = v_u_3803
                                    if v4655 then
                                        for v4656 in next, v4655 do
                                            if v4655 then
                                                local v4657 = v4655[v4656]
                                                if v4657 then
                                                    v4657[7] = v4657
                                                    v4657[3] = R[v4656]
                                                    v4657[6] = 3
                                                    v4655[v4656] = nil
                                                end
                                            end
                                        end
                                    end
                                end
                                return R[4](R[2])
                            end
                        end
                        R[4] = v_u_3799
                    end
                end
            end
            R[9] = 18
            v_u_3799 = v_u_3800[7]
            v_u_3802 = v_u_3800[6]
            v_u_3801 = v_u_3800[9]
            v_u_3800 = v_u_3800[5]
            R[4] = ENV.table
            R[4] = R[4].concat
            do
                local v4655 = v_u_3803
                if v4655 then
                    for v4656 in next, v4655 do
                        if v4655 then
                            local v4657 = v4655[v4656]
                            if v4657 then
                                v4657[7] = v4657
                                v4657[3] = R[v4656]
                                v4657[6] = 3
                                v4655[v4656] = nil
                            end
                        end
                    end
                end
            end
            return R[4](R[2])
        end
    end
    constructors[176] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            table.move({...}, 1, 2, 9, R)
            R[2] = ENV.tostring
            R[2] = R[2](R[9])
            R[3] = UPVALUES[1]
            if R[2] ~= R[3] then
                R[2] = UPVALUES[2]
                do
                    local v4370 = v_u_3803
                    if v4370 then
                        for v4371 in next, v4370 do
                            if v4370 then
                                local v4372 = v4370[v4371]
                                if v4372 then
                                    v4372[7] = v4372
                                    v4372[3] = R[v4371]
                                    v4372[6] = 3
                                    v4370[v4371] = nil
                                end
                            end
                        end
                    end
                end
                return R[2]()
            end
            R[14] = 3
            R[2] = UPVALUES[3]
            R[13] = R[2]()
            if R[13] then
                R[2] = UPVALUES[2]
                do
                    local v4370 = v_u_3803
                    if v4370 then
                        for v4371 in next, v4370 do
                            if v4370 then
                                local v4372 = v4370[v4371]
                                if v4372 then
                                    v4372[7] = v4372
                                    v4372[3] = R[v4371]
                                    v4372[6] = 3
                                    v4370[v4371] = nil
                                end
                            end
                        end
                    end
                end
                return R[2]()
            end
            R[2] = ENV.game
            R[2] = R[2].PlaceId
            R[2] = R[2] % 7
            R[3] = ENV.game
            R[3] = R[3].PlaceVersion
            R[3] = R[3] % 7
            R[2] = R[2] * R[3]
            R[3] = UPVALUES[4].UserId
            R[14] = 62
            R[3] = R[3] % 7
            R[4] = UPVALUES[4].AccountAge
            R[4] = R[4] % 7
            R[3] = R[3] * R[4]
            R[2] = R[2] - R[3]
            R[14] = 137
            R[2] = R[2] + R[10]
            R[2] = R[2] + 1
            R[11] = R[2] % 7
            do
                local v3829 = UPVALUES[5]
                R[5] = v3829[7][v3829[6]].JSONEncode
            end
            do
                local v4040 = UPVALUES[5]
                R[6] = v4040[7][v4040[6]]
            end
            R[7] = {}
            do
                local v4244 = UPVALUES[6]
                R[8] = v4244[7][v4244[6]]
            end
            do
                local v4244 = UPVALUES[7]
                R[9] = v4244[7][v4244[6]]
            end
            do
                local v4261 = R[7]
                table.move(R, 8, 9, 1, v4261)
            end
            R[5] = R[5](R[6], R[7])
            R[8] = #R[5]
            R[14] = 69
            R[7] = 1
            R[9] = 1
            R[17] = ""
            v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
            v_u_3801 = R[9] + 0
            v_u_3802 = R[8] + 0
            v_u_3799 = R[7] - v_u_3801
            do
                v_u_3799 = 1
                local v4238
                v4238 = 1 <= v_u_3802
                if v4238 then
                    R[6] = 1
                    while true do
                        R[2] = ENV.bit32
                        R[2] = R[2].bxor
                        R[3] = ENV.string
                        R[4] = R[3].byte
                        R[4] = R[4](R[5], R[6])
                        R[3] = R[4]
                        R[14] = 119
                        R[4] = R[11]
                        R[2] = R[2](R[3], R[4])
                        R[3] = ENV.utf8
                        R[3] = R[3].char
                        R[2] = 917536 + R[2]
                        R[2] = R[3](R[2])
                        R[17] = R[17] .. R[2]
                        R[14] = 133
                        do
                            v_u_3799 = v_u_3799 + 1
                            local v4238
                            v4238 = v_u_3799 <= v_u_3802
                            if not v4238 then
                                break
                            end
                        end
                        R[6] = v_u_3799
                    end
                else
                end
            end
            R[14] = 115
            v_u_3799 = v_u_3800[7]
            v_u_3802 = v_u_3800[6]
            v_u_3801 = v_u_3800[9]
            v_u_3800 = v_u_3800[5]
            R[9] = 0
            R[11] = 1
            v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
            v_u_3801 = R[11] + 0
            v_u_3802 = R[10] + 0
            v_u_3799 = R[9] - v_u_3801
            do
                v_u_3799 = 0
                local v4730
                v4730 = 0 <= v_u_3802
                if v4730 then
                    R[2] = 0
                    while true do
                        R[2] = UPVALUES[8].NextNumber
                        R[3] = UPVALUES[8]
                        R[2] = R[2](R[3])
                        do
                            local v4735 = UPVALUES[7]
                            v4735[7][v4735[6]] = R[2]
                        end
                        R[14] = 104
                        do
                            v_u_3799 = v_u_3799 + 1
                            local v4730
                            v4730 = v_u_3799 <= v_u_3802
                            if not v4730 then
                                break
                            end
                        end
                        R[2] = v_u_3799
                    end
                else
                end
            end
            R[14] = 108
            v_u_3799 = v_u_3800[7]
            v_u_3802 = v_u_3800[6]
            v_u_3801 = v_u_3800[9]
            v_u_3800 = v_u_3800[5]
            R[2] = {}
            do
                local v4735 = UPVALUES[6]
                v4735[7][v4735[6]] = R[2]
            end
            R[2] = ENV.os
            R[2] = R[2].time
            R[14] = 80
            R[2] = R[2]()
            do
                local v4735 = UPVALUES[9]
                v4735[7][v4735[6]] = R[2]
            end
            R[2] = ENV.task
            R[2] = R[2].delay
            do
                local v4621 = v_u_3803
                local v4623 = {}
                v4623[1] = UPVALUES[10]
                v4623[2] = UPVALUES[11]
                v4623[3] = UPVALUES[12]
                v4623[4] = UPVALUES[13]
                v4623[5] = UPVALUES[14]
                v4623[6] = UPVALUES[15]
                v4623[7] = UPVALUES[16]
                v4623[8] = UPVALUES[17]
                v4623[9] = UPVALUES[18]
                v4623[10] = UPVALUES[19]
                v4623[11] = UPVALUES[20]
                v4623[12] = UPVALUES[21]
                v4623[13] = UPVALUES[22]
                v4623[14] = UPVALUES[23]
                v4623[15] = UPVALUES[24]
                v4623[16] = UPVALUES[25]
                v_u_3803 = v4621
                local v4629 = constructors[429](v4623)
                setfenv(v4629, ENV)
                R[3] = v4629
            end
            R[14] = 88
            R[2](0.1, R[3])
            R[8] = "{'detected' = true, 'detection' = 'handshake_rspy_hook', 'punishment' = 'delayed_ban'}"
            R[9] = R
            R[10] = 8
            do
                local v4621 = v_u_3803
                v_u_3803 = v4621
            end
            do
                local v4629 = constructors[69](false)
                setfenv(v4629, ENV)
                R[5] = v4629
            end
            R[14] = 128
            R[6] = 8488990924632386.0
            R[7] = 0
            R[8] = "{'detected' = true, 'detection' = 'handshake_rspy_hook', 'punishment' = 'delayed_ban'}"
            R[2] = R[8] .. R[17]
            do
                local v4727 = v_u_3803
                if v4727 then
                    for v4728 in next, v4727 do
                        if v4727 then
                            local v4729 = v4727[v4728]
                            if v4729 then
                                v4729[7] = v4729
                                v4729[3] = R[v4728]
                                v4729[6] = 3
                                v4727[v4728] = nil
                            end
                        end
                    end
                end
            end
            return R[2]
        end
    end
    constructors[179] = native_95
    constructors[180] = native_50
    constructors[183] = native_8
    constructors[188] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[36] = ...
            R[1] = UPVALUES[2]
            R[42] = R[1](R[36])
            R[41] = UPVALUES[1]
            R[41] = R[41](R[42], "number")
            if R[41] then
                R[36] = R[36] + 1
            else
            end
            R[1] = ENV.debug
            R[35] = R[1].info
            R[35], R[36], R[37], R[38], R[39], R[40] = R[35](R[36], "slnaf")
            R[1] = R[36]
            R[2] = R[37]
            R[4] = R[38]
            R[6] = R[39]
            R[7] = R[40]
            R[8] = ENV.string
            R[42] = R[8].match
            R[8] = ENV.tostring
            R[43] = R[8](R[40])
            R[42] = R[42](R[43], "0x%x+")
            R[33] = {}
            R[8] = UPVALUES[2]
            R[8] = R[8](R[40])
            R[8] = R[8] ~= "nil"
            if R[8] then
                R[9] = UPVALUES[3]
                R[8] = R[9](R[40])
                if R[8] then
                    R[9] = "C"
                else
                    R[9] = "Lua"
                end
            else
                R[9] = "Lua"
            end
            R[8] = UPVALUES[2]
            R[8] = R[8](R[40])
            if R[8] ~= "nil" then
                R[36] = ENV.select
                R[38] = ENV.pcall
                R[39] = ENV.getfenv
                R[40] = R[40]
                R[38] = table.pack(R[38](R[39], R[40]))
                R[37] = 2
                do
                    local v4348 = R[38]
                    local v4349 = v4348.n
                    v4348.n = 2 + v4349 - 1
                    table.move(v4348, 1, v4349, 2, v4348)
                    table.move(R, 37, 37, 1, v4348)
                    R[36] = R[36](unpack(v4348, 1, v4348.n))
                end
                R[8] = R[36]
            else
                R[8] = nil
            end
            R[34] = R[7]
            R[36] = R[1]
            R[37] = R[2]
            R[38] = R[4]
            R[39] = R[6]
            R[40] = R[9]
            R[41] = R[8]
            do
                local v4478 = R[33]
                table.move(R, 34, 42, 1, v4478)
            end
            return R[33]
        end
    end
    constructors[200] = native_6
    constructors[201] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[2] = UPVALUES[1].Character
            R[2] = R[2] == nil
            if R[2] then
                do
                    local v4444 = v_u_3803
                    if v4444 then
                        for v4445 in next, v4444 do
                            if v4444 then
                                local v4446 = v4444[v4445]
                                if v4446 then
                                    v4446[7] = v4446
                                    v4446[3] = R[v4445]
                                    v4446[6] = 3
                                    v4444[v4445] = nil
                                end
                            end
                        end
                    end
                end
            else
                R[2] = ENV.pcall
                do
                    local v4621 = v_u_3803
                    local v4623 = {}
                    v4623[1] = UPVALUES[1]
                    v_u_3803 = v4621
                    local v4629 = constructors[525](v4623)
                    setfenv(v4629, ENV)
                    R[7] = v4629
                end
                R[2](R[7])
                do
                    local v4487 = v_u_3803
                    if v4487 then
                        for v4488 in next, v4487 do
                            if v4487 then
                                local v4489 = v4487[v4488]
                                if v4489 then
                                    v4489[7] = v4489
                                    v4489[3] = R[v4488]
                                    v4489[6] = 3
                                    v4487[v4488] = nil
                                end
                            end
                        end
                    end
                end
            end
            return
        end
    end
    constructors[202] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            while true do
                R[9] = UPVALUES[1]
                if not R[9] then
                    return
                end
                R[2] = ENV.coroutine
                R[2] = R[2].status
                R[3] = UPVALUES[3]
                R[3] = R[2](R[3])
                R[2] = UPVALUES[2]
                R[2] = R[2](R[3], "dead")
                if R[2] then
                    R[2] = UPVALUES[4]
                    R[2]()
                    return
                end
                R[2] = ENV.task
                R[11] = R[2].wait
                R[2] = UPVALUES[5].NextNumber
                R[3] = UPVALUES[5]
                R[2] = table.pack(R[2](R[3], 3, 10))
                R[11](unpack(R[2], 1, R[2].n))
            end
        end
    end
    constructors[203] = function(UPVALUES)
        return function(...)
            getfenv()
            UPVALUES[1].Parent = nil
            return
        end
    end
    constructors[204] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[2] = UPVALUES[1]
            if 0 >= R[2] then
            else
                R[2] = UPVALUES[2]
                R[3] = UPVALUES[3]
                R[4] = UPVALUES[1]
                R[2] = R[2](R[3], R[4])
                if R[2] then
                    R[2] = ENV.task
                    R[2] = R[2].wait
                    R[3] = UPVALUES[3]
                    R[2](R[3])
                else
                    R[3] = ENV.task
                    R[11] = R[3].wait
                    R[3] = UPVALUES[4].NextNumber
                    R[4] = UPVALUES[4]
                    R[5] = UPVALUES[3]
                    R[6] = UPVALUES[1]
                    R[3] = table.pack(R[3](R[4], R[5], R[6]))
                    R[11](unpack(R[3], 1, R[3].n))
                end
            end
            R[2] = UPVALUES[5]
            R[3] = UPVALUES[6]
            R[4] = UPVALUES[7]
            R[5] = UPVALUES[8]
            R[6] = UPVALUES[9]
            R[2](R[3], R[4], R[5], R[6])
            return
        end
    end
    constructors[217] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[5] = UPVALUES[1].kick
            R[7] = UPVALUES[1]
            return R[5](R[7])
        end
    end
    constructors[218] = native_122
    constructors[224] = native_33
    constructors[225] = native_12
    constructors[229] = native_98
    constructors[232] = native_52
    constructors[235] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802
            R[12], R[13], R[14], R[15] = ...
            R[3] = ENV.Random
            R[3] = R[3].new
            R[24] = R[3](R[13])
            while true do
                R[3] = ENV.task
                R[7] = R[3].wait
                R[3] = UPVALUES[1].NextNumber
                R[4] = UPVALUES[1]
                R[3] = table.pack(R[3](R[4], 0.1, 1))
                R[7](unpack(R[3], 1, R[3].n))
                do
                    local v4158 = UPVALUES[2]
                    R[6] = v4158[7][v4158[6]][1]
                end
                do
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    local v4101 = coroutine.wrap(iterate_values)
                    v4101(VM, R[6], nil, nil)
                    v_u_3799 = v4101
                end
                while true do
                    do
                        local v4241, v4242, v4243 = v_u_3799()
                        if not v4241 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            break
                        end
                        R[7] = v4242
                        R[8] = v4243
                    end
                    R[17] = ENV.pcall
                    R[3] = ENV.game
                    R[18] = R[3].GetService
                    R[19] = ENV.game
                    R[17] = R[17](R[18], R[19], R[8])
                    R[3] = not R[17]
                    if R[3] then
                        do
                            local v4244 = UPVALUES[5]
                            R[18] = v4244[7][v4244[6]]
                        end
                        R[4] = R[24].NextNumber
                        R[20] = R[4](R[24])
                        R[17] = UPVALUES[4]
                        R[17](R[18], R[12], R[20], 1, R[8])
                    else
                        R[4] = ENV.game
                        R[17] = R[4].GetService
                        R[18] = ENV.game
                        R[17] = table.pack(R[17](R[18], R[8]))
                        R[4] = UPVALUES[3]
                        R[3] = R[4](unpack(R[17], 1, R[17].n))
                        if R[3] then
                            do
                                local v4244 = UPVALUES[5]
                                R[18] = v4244[7][v4244[6]]
                            end
                            R[4] = R[24].NextNumber
                            R[20] = R[4](R[24])
                            R[17] = UPVALUES[4]
                            R[17](R[18], R[12], R[20], 1, R[8])
                        else
                        end
                    end
                    do
                        local v4244 = UPVALUES[6]
                        R[11] = v4244[7][v4244[6]]
                    end
                    R[3] = R[24].NextNumber
                    R[13] = table.pack(R[3](R[24]))
                    R[10] = UPVALUES[4]
                    do
                        local v4096 = R[13]
                        local v4097 = v4096.n
                        v4096.n = 3 + v4097 - 1
                        table.move(v4096, 1, v4097, 3, v4096)
                        table.move(R, 11, 12, 1, v4096)
                        R[10](unpack(v4096, 1, v4096.n))
                    end
                    R[3] = ENV.task
                    R[3] = R[3].wait
                    R[13] = UPVALUES[7]
                    R[13] = table.pack(R[13](R[14], R[15]))
                    R[3](unpack(R[13], 1, R[13].n))
                end
            end
        end
    end
    constructors[239] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[27], R[28], R[29] = ...
            do
                local v1160 = UPVALUES[2]
                R[1] = v1160[7][v1160[6]]
            end
            R[2] = R[1] % 2
            R[1] = UPVALUES[1]
            R[1] = R[1](R[2], 0)
            if R[1] then
                R[27][R[28]] = R[29]
            else
                R[26] = ENV.rawset
                R[26](R[27], R[28], R[29])
            end
            return
        end
    end
    constructors[244] = native_87
    constructors[248] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[6] = {}
            R[7] = ENV.utf8
            R[7] = R[7].len
            R[8] = UPVALUES[1]
            R[13] = R[7](R[8])
            if R[13] then
                R[12] = 6
                R[14] = 1
                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                v_u_3801 = 1 + 0
                v_u_3802 = R[13] + 0
                v_u_3799 = 6 - v_u_3801
                do
                    v_u_3799 = 6
                    local v4730
                    v4730 = 6 <= v_u_3802
                    if v4730 then
                        R[11] = 6
                        while true do
                            R[7] = ENV.utf8
                            R[7] = R[7].codepoint
                            R[8] = ENV.utf8
                            R[9] = R[8].offset
                            R[10] = UPVALUES[1]
                            R[9] = table.pack(R[9](R[10], R[11]))
                            R[8] = UPVALUES[1]
                            do
                                local v4485 = R[9]
                                local v4486 = v4485.n
                                v4485.n = 2 + v4486 - 1
                                table.move(v4485, 1, v4486, 2, v4485)
                                table.move(R, 8, 8, 1, v4485)
                                R[7] = R[7](unpack(v4485, 1, v4485.n))
                            end
                            R[8] = ENV.table
                            R[8] = R[8].insert
                            R[7] = R[7] - 917536
                            R[8](R[6], R[7])
                            do
                                v_u_3799 = v_u_3799 + 1
                                local v4730
                                v4730 = v_u_3799 <= v_u_3802
                                if not v4730 then
                                    break
                                end
                            end
                            R[11] = v_u_3799
                        end
                    else
                    end
                end
            else
                R[12] = 6
                R[14] = 1
                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                v_u_3801 = 1 + 0
                v_u_3802 = 0 + 0
                v_u_3799 = 6 - v_u_3801
                v_u_3799 = 6
            end
            v_u_3799 = v_u_3800[7]
            v_u_3802 = v_u_3800[6]
            v_u_3801 = v_u_3800[9]
            v_u_3800 = v_u_3800[5]
            R[7] = ENV.Random
            R[7] = R[7].new
            R[8] = UPVALUES[2]
            R[13] = R[7](R[8])
            R[9] = {}
            do
                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                local v4680 = coroutine.wrap(iterate_values)
                v4680(VM, R[6], nil, nil)
                v_u_3799 = v4680
            end
            while true do
                do
                    local v4367, v4368, v4369 = v_u_3799()
                    if not v4367 then
                        R[2] = 27
                        v_u_3799 = v_u_3800[7]
                        v_u_3802 = v_u_3800[6]
                        v_u_3801 = v_u_3800[9]
                        v_u_3800 = v_u_3800[5]
                        do
                            local v4447 = UPVALUES[3]
                            R[6] = v4447[7][v4447[6]].JSONDecode
                        end
                        do
                            local v4286 = UPVALUES[3]
                            R[7] = v4286[7][v4286[6]]
                        end
                        R[8] = ENV.table
                        R[8] = R[8].concat
                        R[8] = table.pack(R[8](R[9]))
                        do
                            local v4362 = v_u_3803
                            if v4362 then
                                for v4363 in next, v4362 do
                                    if v4362 then
                                        local v4364 = v4362[v4363]
                                        if v4364 then
                                            v4364[7] = v4364
                                            v4364[3] = R[v4363]
                                            v4364[6] = 3
                                            v4362[v4363] = nil
                                        end
                                    end
                                end
                            end
                        end
                        return R[6](R[7], unpack(R[8], 1, R[8].n))
                    end
                    R[7] = v4368
                    R[8] = v4369
                end
                R[12] = R[13].NextInteger
                R[15] = 255
                R[12] = R[12](R[13], 0, 255)
                R[10] = ENV.string
                R[14] = R[10].char
                R[10] = ENV.bit32
                R[10] = R[10].bxor
                R[11] = R[8]
                R[10] = table.pack(R[10](R[8], R[12]))
                R[10] = R[14](unpack(R[10], 1, R[10].n))
                R[9][R[7]] = R[10]
            end
        end
    end
    constructors[249] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[6] = UPVALUES[1]
            do
                local v1159 = R[6]
                R[6] = v1159
                R[5] = v1159.KIck
            end
            return R[5](R[6])
        end
    end
    constructors[253] = native_63
    constructors[254] = native_13
    constructors[257] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[30] = ...
            R[29] = UPVALUES[1]
            R[29] = R[29](R[30], "IsA", "ClientReplicator")
            if R[29] then
                do
                    local v4681 = UPVALUES[2]
                    v4681[7][v4681[6]] = false
                end
            else
            end
            return
        end
    end
    constructors[259] = native_48
    constructors[263] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[10], R[11], R[12], R[13] = ...
            R[2] = ENV.Random
            R[2] = R[2].new
            R[30] = R[2](R[11])
            while true do
                R[2] = ENV.select
                R[3] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    v4187[1] = UPVALUES[1]
                    v4187[2] = UPVALUES[2]
                    v_u_3803 = v4185
                    local v4193 = constructors[500](v4187)
                    setfenv(v4193, ENV)
                    R[4] = v4193
                end
                R[4] = table.pack(R[3](R[4]))
                R[3] = 2
                do
                    local v4096 = R[4]
                    local v4097 = v4096.n
                    v4096.n = 2 + v4097 - 1
                    table.move(v4096, 1, v4097, 2, v4096)
                    table.move(R, 3, 3, 1, v4096)
                    R[2] = R[2](unpack(v4096, 1, v4096.n))
                end
                R[3] = ENV.select
                R[4] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    v4187[1] = UPVALUES[1]
                    v4187[2] = UPVALUES[3]
                    v_u_3803 = v4185
                    local v4193 = constructors[172](v4187)
                    setfenv(v4193, ENV)
                    R[5] = v4193
                end
                R[5] = table.pack(R[4](R[5]))
                R[4] = 2
                do
                    local v4096 = R[5]
                    local v4097 = v4096.n
                    v4096.n = 2 + v4097 - 1
                    table.move(v4096, 1, v4097, 2, v4096)
                    table.move(R, 4, 4, 1, v4096)
                    R[3] = R[3](unpack(v4096, 1, v4096.n))
                end
                R[4] = ENV.task
                R[4] = R[4].wait
                R[4]()
                R[4] = ENV.Instance
                R[4] = R[4].new
                R[6] = UPVALUES[1]
                R[4] = R[4]("Part", R[6])
                R[4].Name = "kick"
                R[5] = ENV.select
                R[6] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    v4187[1] = UPVALUES[1]
                    v_u_3803 = v4185
                    local v4193 = constructors[217](v4187)
                    setfenv(v4193, ENV)
                    R[7] = v4193
                end
                R[7] = table.pack(R[6](R[7]))
                R[6] = 2
                do
                    local v4096 = R[7]
                    local v4097 = v4096.n
                    v4096.n = 2 + v4097 - 1
                    table.move(v4096, 1, v4097, 2, v4096)
                    table.move(R, 6, 6, 1, v4096)
                    R[5] = R[5](unpack(v4096, 1, v4096.n))
                end
                R[6] = UPVALUES[4]
                R[6](R[4])
                R[4] = ENV.task
                R[4] = R[4].wait
                R[4]()
                R[6] = ENV.select
                R[4] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    v_u_3803 = v4185
                end
                do
                    local v4193 = constructors[544](false)
                    setfenv(v4193, ENV)
                    R[7] = v4193
                end
                R[8] = table.pack(R[4](R[7]))
                R[7] = 2
                do
                    local v4096 = R[8]
                    local v4097 = v4096.n
                    v4096.n = 2 + v4097 - 1
                    table.move(v4096, 1, v4097, 2, v4096)
                    table.move(R, 7, 7, 1, v4096)
                    R[6] = R[6](unpack(v4096, 1, v4096.n))
                end
                R[7] = ENV.select
                R[4] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    v_u_3803 = v4185
                end
                do
                    local v4193 = constructors[451](false)
                    setfenv(v4193, ENV)
                    R[8] = v4193
                end
                R[9] = table.pack(R[4](R[8]))
                R[8] = 2
                do
                    local v4096 = R[9]
                    local v4097 = v4096.n
                    v4096.n = 2 + v4097 - 1
                    table.move(v4096, 1, v4097, 2, v4096)
                    table.move(R, 8, 8, 1, v4096)
                    R[7] = R[7](unpack(v4096, 1, v4096.n))
                end
                R[17] = ENV.select
                R[4] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    v4187[1] = UPVALUES[1]
                    v_u_3803 = v4185
                    local v4193 = constructors[249](v4187)
                    setfenv(v4193, ENV)
                    R[8] = v4193
                end
                R[19] = table.pack(R[4](R[8]))
                R[18] = 2
                do
                    local v4096 = R[19]
                    local v4097 = v4096.n
                    v4096.n = 2 + v4097 - 1
                    table.move(v4096, 1, v4097, 2, v4096)
                    table.move(R, 18, 18, 1, v4096)
                    R[17] = R[17](unpack(v4096, 1, v4096.n))
                end
                R[18] = ENV.select
                R[4] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    v4187[1] = UPVALUES[1]
                    v_u_3803 = v4185
                    local v4193 = constructors[403](v4187)
                    setfenv(v4193, ENV)
                    R[8] = v4193
                end
                R[20] = table.pack(R[4](R[8]))
                R[19] = 2
                do
                    local v4096 = R[20]
                    local v4097 = v4096.n
                    v4096.n = 2 + v4097 - 1
                    table.move(v4096, 1, v4097, 2, v4096)
                    table.move(R, 19, 19, 1, v4096)
                    R[18] = R[18](unpack(v4096, 1, v4096.n))
                end
                R[19] = ENV.select
                R[4] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    v4187[1] = UPVALUES[1]
                    v_u_3803 = v4185
                    local v4193 = constructors[448](v4187)
                    setfenv(v4193, ENV)
                    R[8] = v4193
                end
                R[21] = table.pack(R[4](R[8]))
                R[20] = 1
                do
                    local v4096 = R[21]
                    local v4097 = v4096.n
                    v4096.n = 2 + v4097 - 1
                    table.move(v4096, 1, v4097, 2, v4096)
                    table.move(R, 20, 20, 1, v4096)
                    R[19] = R[19](unpack(v4096, 1, v4096.n))
                end
                R[20] = UPVALUES[5]
                R[20] = R[20](R[2], "Expected ':' not '.' calling member function Kick")
                R[4] = not R[20]
                if R[4] then
                    do
                        local v4244 = UPVALUES[7]
                        R[21] = v4244[7][v4244[6]]
                    end
                    R[4] = R[30].NextNumber
                    R[23] = R[4](R[30])
                    R[20] = UPVALUES[6]
                    R[20](R[21], R[10], R[23], 1, R[2])
                else
                end
                R[23] = ("Kick is not a valid member of Player \"%*.%*\"").format
                do
                    local v4098 = UPVALUES[8]
                    R[25] = v4098[7][v4098[6]].Name
                end
                R[26] = UPVALUES[1].Name
                R[23] = R[23]("Kick is not a valid member of Player \"%*.%*\"", R[25], R[26])
                R[2] = UPVALUES[5]
                R[2] = R[2](R[3], R[23])
                R[2] = not R[2]
                if R[2] then
                    do
                        local v4244 = UPVALUES[7]
                        R[21] = v4244[7][v4244[6]]
                    end
                    R[4] = R[30].NextNumber
                    R[23] = R[4](R[30])
                    R[20] = UPVALUES[6]
                    R[20](R[21], R[10], R[23], 2, R[3])
                else
                end
                R[2] = ENV.string
                R[23] = R[2].find
                R[23] = R[23](R[5], "attempt to call a Instance value")
                R[2] = not R[23]
                if R[2] then
                    do
                        local v4244 = UPVALUES[7]
                        R[21] = v4244[7][v4244[6]]
                    end
                    R[2] = R[30].NextNumber
                    R[23] = R[2](R[30])
                    R[20] = UPVALUES[6]
                    R[20](R[21], R[10], R[23], 3, R[5])
                else
                end
                R[24] = ("Kick is not a valid member of DataModel \"%*\"").format
                R[2] = ENV.game
                R[26] = R[2].Name
                R[24] = R[24]("Kick is not a valid member of DataModel \"%*\"", R[26])
                R[22] = UPVALUES[5]
                R[22] = R[22](R[6], R[24])
                R[2] = not R[22]
                if R[2] then
                    do
                        local v4244 = UPVALUES[7]
                        R[21] = v4244[7][v4244[6]]
                    end
                    R[2] = R[30].NextNumber
                    R[23] = R[2](R[30])
                    R[20] = UPVALUES[6]
                    R[20](R[21], R[10], R[23], 4, R[6])
                else
                end
                R[24] = ("Kick is not a valid member of DataModel \"%*\"").format
                R[2] = ENV.game
                R[26] = R[2].Name
                R[24] = R[24]("Kick is not a valid member of DataModel \"%*\"", R[26])
                R[6] = UPVALUES[5]
                R[6] = R[6](R[7], R[24])
                R[2] = not R[6]
                if R[2] then
                    do
                        local v4244 = UPVALUES[7]
                        R[3] = v4244[7][v4244[6]]
                    end
                    R[2] = R[30].NextNumber
                    R[5] = R[2](R[30])
                    R[2] = UPVALUES[6]
                    R[2](R[3], R[10], R[5], 5, R[7])
                else
                end
                R[24] = ("KIck is not a valid member of Player \"%*.%*\"").format
                do
                    local v4098 = UPVALUES[8]
                    R[26] = v4098[7][v4098[6]].Name
                end
                R[27] = UPVALUES[1].Name
                R[24] = R[24]("KIck is not a valid member of Player \"%*.%*\"", R[26], R[27])
                R[22] = UPVALUES[5]
                R[22] = R[22](R[17], R[24])
                R[2] = not R[22]
                if R[2] then
                    do
                        local v4244 = UPVALUES[7]
                        R[3] = v4244[7][v4244[6]]
                    end
                    R[2] = R[30].NextNumber
                    R[5] = R[2](R[30])
                    R[2] = UPVALUES[6]
                    R[2](R[3], R[10], R[5], 6, R[17])
                else
                end
                R[25] = ("KIck is not a valid member of Player \"%*.%*\"").format
                do
                    local v4098 = UPVALUES[8]
                    R[27] = v4098[7][v4098[6]].Name
                end
                R[28] = UPVALUES[1].Name
                R[25] = R[25]("KIck is not a valid member of Player \"%*.%*\"", R[27], R[28])
                R[23] = UPVALUES[5]
                R[23] = R[23](R[18], R[25])
                R[2] = not R[23]
                if R[2] then
                    do
                        local v4244 = UPVALUES[7]
                        R[3] = v4244[7][v4244[6]]
                    end
                    R[2] = R[30].NextNumber
                    R[5] = R[2](R[30])
                    R[2] = UPVALUES[6]
                    R[2](R[3], R[10], R[5], 7, R[18])
                else
                end
                R[2] = not R[19]
                if R[2] then
                    do
                        local v4244 = UPVALUES[7]
                        R[3] = v4244[7][v4244[6]]
                    end
                    R[2] = R[30].NextNumber
                    R[5] = R[2](R[30])
                    R[2] = UPVALUES[6]
                    R[2](R[3], R[10], R[5], 8, R[19])
                else
                end
                do
                    local v4244 = UPVALUES[9]
                    R[9] = v4244[7][v4244[6]]
                end
                R[2] = R[30].NextNumber
                R[11] = table.pack(R[2](R[30]))
                R[8] = UPVALUES[6]
                do
                    local v4096 = R[11]
                    local v4097 = v4096.n
                    v4096.n = 3 + v4097 - 1
                    table.move(v4096, 1, v4097, 3, v4096)
                    table.move(R, 9, 10, 1, v4096)
                    R[8](unpack(v4096, 1, v4096.n))
                end
                R[2] = ENV.task
                R[2] = R[2].wait
                R[11] = UPVALUES[10]
                R[11] = table.pack(R[11](R[12], R[13]))
                R[2](unpack(R[11], 1, R[11].n))
            end
        end
    end
    constructors[264] = native_96
    constructors[265] = native_92
    constructors[267] = native_88
    constructors[272] = native_71
    constructors[278] = function(UPVALUES)
        return function(...)
            local P = originalPrototype278
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            table.move({...}, 1, 0, 34, R)
            R[34] = table.pack(select(1, ...))
            R[2] = UPVALUES[1]
            R[5] = UPVALUES[1]
            if R[2] then
            else
                R[5] = ENV.debug_mode
                R[1] = 9
            end
            if R[5] then
                R[2] = ENV.warn
                R[31] = "[pistis] destruct called, traceback: "
                R[32] = R
                R[33] = 31
                do
                    local v4353 = v_u_3803
                    v_u_3803 = v4353
                end
                do
                    local v4361 = constructors[69](false)
                    setfenv(v4361, ENV)
                    R[28] = v4361
                end
                R[1] = 0
                R[29] = -2968227826139569.0
                R[30] = 0
                R[31] = "[pistis] destruct called, traceback: "
                R[3] = ENV.debug
                R[3] = R[3].traceback
                R[1] = 29
                R[3] = R[3]()
                R[3] = R[31] .. R[3]
                R[2](R[3])
                do
                    local v4444 = v_u_3803
                    if v4444 then
                        for v4445 in next, v4444 do
                            if v4444 then
                                local v4446 = v4444[v4445]
                                if v4446 then
                                    v4446[7] = v4446
                                    v4446[3] = R[v4445]
                                    v4446[6] = 3
                                    v4444[v4445] = nil
                                end
                            end
                        end
                    end
                end
                return
            end
            R[3] = ENV.game
            R[2] = UPVALUES[2]
            R[4] = "GetDescendants"
            table.move(table.pack(R[2](unpack(R, 3, 4))), 1, 3, 2, R)
            do
                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                local v3969 = coroutine.wrap(iterate_values)
                v3969(VM, R[2], R[3], R[4])
                v_u_3799 = v3969
            end
            while true do
                do
                    local v4241, v4242, v4243 = v_u_3799()
                    if not v4241 then
                        R[1] = 71
                        v_u_3799 = v_u_3800[7]
                        v_u_3802 = v_u_3800[6]
                        v_u_3801 = v_u_3800[9]
                        v_u_3800 = v_u_3800[5]
                        R[2] = P
                        do
                            local v4185 = v_u_3803
                            v_u_3803 = v4185
                        end
                        do
                            local v4193 = constructors[423](false)
                            setfenv(v4193, ENV)
                            R[3] = v4193
                        end
                        R[3](R[2])
                        for v4157 = 1, 35 do
                            R[v4157] = nil
                        end
                        R[9] = 101567845
                        R[1] = 60
                        R[19] = 492212
                        break
                    end
                    R[3] = v4242
                    R[4] = v4243
                end
                R[6] = UPVALUES[3]
                R[7] = UPVALUES[4]
                R[6](R[7], R[4])
                R[1] = 68
            end
            while true do
                R[9] = R[9] + R[19]
                R[1] = 80
            end
        end
    end
    constructors[280] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[35], R[36], R[37], R[38] = ...
            R[2] = ENV.Random
            R[2] = R[2].new
            R[16] = R[2](R[36])
            while true do
                do
                    local v4158 = UPVALUES[1]
                    R[5] = v4158[7][v4158[6]][2]
                end
                do
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    local v4101 = coroutine.wrap(iterate_values)
                    v4101(VM, R[5], nil, nil)
                    v_u_3799 = v4101
                end
                while true do
                    do
                        local v4241, v4242, v4243 = v_u_3799()
                        if not v4241 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            do
                                local v4244 = UPVALUES[5]
                                R[9] = v4244[7][v4244[6]]
                            end
                            R[2] = R[16].NextNumber
                            R[11] = table.pack(R[2](R[16]))
                            R[8] = UPVALUES[3]
                            R[10] = R[35]
                            do
                                local v4096 = R[11]
                                local v4097 = v4096.n
                                v4096.n = 3 + v4097 - 1
                                table.move(v4096, 1, v4097, 3, v4096)
                                table.move(R, 9, 10, 1, v4096)
                                R[8](unpack(v4096, 1, v4096.n))
                            end
                            R[2] = ENV.task
                            R[2] = R[2].wait
                            R[36] = UPVALUES[6]
                            R[36] = table.pack(R[36](R[37], R[38]))
                            R[2](unpack(R[36], 1, R[36].n))
                            break
                        end
                        R[6] = v4242
                        R[7] = v4243
                    end
                    R[2] = ENV.pcall
                    do
                        local v4185 = v_u_3803
                        local v4187 = {}
                        v4187[1] = R[7]
                        v_u_3803 = v4185
                        local v4193 = constructors[522](v4187)
                        setfenv(v4193, ENV)
                        R[3] = v4193
                    end
                    R[2], R[3] = R[2](R[3])
                    R[8] = UPVALUES[2]
                    R[8] = R[8](R[2], false)
                    if R[8] then
                    else
                        R[2] = UPVALUES[2]
                        R[2] = R[2](R[3], nil)
                        if R[2] then
                        else
                            do
                                local v4244 = UPVALUES[4]
                                R[10] = v4244[7][v4244[6]]
                            end
                            R[2] = R[16].NextNumber
                            R[12] = R[2](R[16])
                            R[9] = UPVALUES[3]
                            R[9](R[10], R[35], R[12], 1, R[7], R[3])
                        end
                    end
                    do
                        local v4089 = v_u_3803
                        local v4091 = v4089 and v4089[7]
                        if v4091 then
                            v4091[7] = v4091
                            v4091[3] = R[7]
                            v4091[6] = 3
                            v4089[7] = nil
                        end
                    end
                end
            end
        end
    end
    constructors[281] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[7] = UPVALUES[1]
            R[2] = ENV.string
            R[2] = R[2].rep
            R[2] = R[2]("\n", 500)
            R[3] = ENV.string
            R[3] = R[3].rep
            R[3] = R[3]("\n", 500)
            R[3] = "nil" .. R[3]
            R[2] = R[2] .. R[3]
            R[7].Name = R[2]
            return
        end
    end
    constructors[283] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[36] = ...
            R[35] = UPVALUES[1]
            R[35] = R[35](R[36], "IsA", "ClientReplicator")
            if R[35] then
                do
                    local v4681 = UPVALUES[2]
                    v4681[7][v4681[6]] = false
                end
            else
            end
            return
        end
    end
    constructors[284] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[16], R[17] = ...
            do
                local v1160 = UPVALUES[2]
                R[1] = v1160[7][v1160[6]]
            end
            R[20] = R[1] % 2
            R[19] = UPVALUES[1]
            R[19] = R[19](R[20], 0)
            if R[19] then
                R[1] = UPVALUES[3]
                R[20] = R[1](R[16])
                R[1] = UPVALUES[1]
                R[19] = R[1](R[20], "table")
            else
            end
            if R[19] then
                R[1] = ENV.rawget
                return R[1](R[16], R[17])
            end
            R[1] = R[16][R[17]]
            return R[1]
        end
    end
    constructors[286] = native_54
    constructors[287] = native_26
    constructors[290] = native_123
    constructors[291] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            table.move({...}, 1, 3, 18, R)
            R[21] = table.pack(select(4, ...))
            R[2] = UPVALUES[1]
            R[2] = R[2]()
            if R[2] then
                R[2] = UPVALUES[2]
                do
                    local v4370 = v_u_3803
                    if v4370 then
                        for v4371 in next, v4370 do
                            if v4370 then
                                local v4372 = v4370[v4371]
                                if v4372 then
                                    v4372[7] = v4372
                                    v4372[3] = R[v4371]
                                    v4372[6] = 3
                                    v4370[v4371] = nil
                                end
                            end
                        end
                    end
                end
                return R[2]()
            end
            R[2] = UPVALUES[3][R[19]]
            R[3] = not R[2]
            if R[3] then
                R[3] = UPVALUES[2]
                do
                    local v4370 = v_u_3803
                    if v4370 then
                        for v4371 in next, v4370 do
                            if v4370 then
                                local v4372 = v4370[v4371]
                                if v4372 then
                                    v4372[7] = v4372
                                    v4372[3] = R[v4371]
                                    v4372[6] = 3
                                    v4370[v4371] = nil
                                end
                            end
                        end
                    end
                end
                return R[3]()
            end
            R[3] = R[2].NextNumber
            R[25] = R[3](R[2])
            R[23] = UPVALUES[4]
            R[24] = R[20]
            R[23] = R[23](R[24], R[25])
            R[2] = not R[23]
            if R[2] then
                R[2] = UPVALUES[2]
                do
                    local v4370 = v_u_3803
                    if v4370 then
                        for v4371 in next, v4370 do
                            if v4370 then
                                local v4372 = v4370[v4371]
                                if v4372 then
                                    v4372[7] = v4372
                                    v4372[3] = R[v4371]
                                    v4372[6] = 3
                                    v4370[v4371] = nil
                                end
                            end
                        end
                    end
                end
                return R[2]()
            end
            R[22] = UPVALUES[5].NextInteger
            R[23] = UPVALUES[5]
            R[24] = 1
            R[25] = 100
            R[22] = R[22](R[23], R[24], R[25])
            do
                local v3836 = UPVALUES[6]
                v3836[7][v3836[6]] = R[22]
            end
            R[22] = UPVALUES[4]
            do
                local v4040 = UPVALUES[7]
                R[24] = v4040[7][v4040[6]]
            end
            R[23] = R[18]
            R[22] = R[22](R[23], R[24])
            if R[22] then
                R[2] = UPVALUES[8]
                R[2] = R[2](16)
                do
                    local v4735 = UPVALUES[7]
                    v4735[7][v4735[6]] = R[2]
                end
                do
                    local v4585 = UPVALUES[9]
                    R[2] = v4585[7][v4585[6]]
                end
                if R[2] then
                    R[8] = ENV.warn
                    R[25] = "[pistis] signal: detection | key: "
                    R[26] = R
                    R[27] = 25
                    do
                        local v4621 = v_u_3803
                        v_u_3803 = v4621
                    end
                    do
                        local v4629 = constructors[69](false)
                        setfenv(v4629, ENV)
                        R[22] = v4629
                    end
                    R[23] = 6019097869008973.0
                    R[24] = 0
                    R[25] = "[pistis] signal: detection | key: "
                    R[5] = " | argument count: "
                    R[6] = R
                    R[14] = 63
                    R[7] = 5
                    do
                        local v4621 = v_u_3803
                        v_u_3803 = v4621
                    end
                    do
                        local v4629 = constructors[69](false)
                        setfenv(v4629, ENV)
                        R[2] = v4629
                    end
                    R[3] = -559585971241306.0
                    R[4] = 0
                    R[5] = " | argument count: "
                    R[26] = {}
                    do
                        local v4723 = R[21]
                        R[27] = table.pack(unpack(v4723, 1, v4723.n))
                    end
                    do
                        local v4720 = R[26]
                        local v4722 = R[27]
                        table.move(R, 27, 26, 1, v4720)
                        table.move(v4722, 1, v4722.n, 1, v4720)
                    end
                    R[14] = 22
                    R[2] = UPVALUES[10]
                    R[2] = R[2](R[26])
                    R[2] = R[5] .. R[2]
                    R[2] = R[19] .. R[2]
                    R[2] = R[25] .. R[2]
                    R[8](R[2])
                    R[14] = 41
                else
                end
                do
                    local v4585 = UPVALUES[12]
                    R[2] = v4585[7][v4585[6]]
                end
                R[3] = UPVALUES[10]
                do
                    local v4585 = UPVALUES[12]
                    R[4] = v4585[7][v4585[6]]
                end
                R[3] = R[3](R[4])
                R[3] = R[3] + 1
                R[14] = 73
                R[22] = {}
                R[23] = UPVALUES[5].NextInteger
                R[24] = UPVALUES[5]
                R[25] = 1
                R[26] = 5
                R[14] = 48
                table.move(table.pack(R[23](unpack(R, 24, 26))), 1, 1, 23, R)
                R[4] = 2 * R[23]
                R[4] = R[4] + 1
                R[5] = UPVALUES[14]
                R[23] = R[5](R[4])
                R[25] = {}
                do
                    local v4365 = R[21]
                    R[26] = table.pack(unpack(v4365, 1, v4365.n))
                end
                do
                    local v4299 = R[25]
                    local v4301 = R[26]
                    table.move(R, 26, 25, 1, v4299)
                    table.move(v4301, 1, v4301.n, 1, v4299)
                end
                R[4] = UPVALUES[15]
                R[26] = table.pack(R[4]())
                R[24] = R[19]
                R[14] = 30
                do
                    local v4299 = R[22]
                    local v4301 = R[26]
                    table.move(R, 23, 25, 1, v4299)
                    table.move(v4301, 1, v4301.n, 4, v4299)
                end
                R[4] = UPVALUES[13]
                R[26] = table.pack(R[4](R[22]))
                R[23] = UPVALUES[11]
                R[24] = R[2]
                R[14] = 37
                R[25] = R[3]
                do
                    local v4348 = R[26]
                    local v4349 = v4348.n
                    v4348.n = 3 + v4349 - 1
                    table.move(v4348, 1, v4349, 3, v4348)
                    table.move(R, 24, 25, 1, v4348)
                    table.move(table.pack(R[23](unpack(v4348, 1, v4348.n))), 1, 0, 23, R)
                end
                R[14] = 191
                do
                    local v4444 = v_u_3803
                    if v4444 then
                        for v4445 in next, v4444 do
                            if v4444 then
                                local v4446 = v4444[v4445]
                                if v4446 then
                                    v4446[7] = v4446
                                    v4446[3] = R[v4445]
                                    v4446[6] = 3
                                    v4444[v4445] = nil
                                end
                            end
                        end
                    end
                end
                return
            end
            R[22] = UPVALUES[4]
            do
                local v4040 = UPVALUES[16]
                R[24] = v4040[7][v4040[6]]
            end
            R[23] = R[18]
            R[22] = R[22](R[23], R[24])
            if R[22] then
                R[2] = UPVALUES[8]
                R[2] = R[2](16)
                do
                    local v4099 = UPVALUES[16]
                    v4099[7][v4099[6]] = R[2]
                end
                do
                    local v4244 = UPVALUES[9]
                    R[2] = v4244[7][v4244[6]]
                end
                if R[2] then
                    R[8] = ENV.print
                    R[25] = "[pistis] signal: heartbeat | Key: "
                    R[26] = R
                    R[27] = 25
                    do
                        local v4185 = v_u_3803
                        v_u_3803 = v4185
                    end
                    do
                        local v4193 = constructors[69](false)
                        setfenv(v4193, ENV)
                        R[22] = v4193
                    end
                    R[23] = 996045287438353.0
                    R[24] = 0
                    R[14] = 137
                    R[25] = "[pistis] signal: heartbeat | Key: "
                    R[5] = " | argument count: "
                    R[6] = R
                    R[7] = 5
                    do
                        local v4185 = v_u_3803
                        v_u_3803 = v4185
                    end
                    do
                        local v4193 = constructors[69](false)
                        setfenv(v4193, ENV)
                        R[2] = v4193
                    end
                    R[3] = -4657004880208565.0
                    R[4] = 0
                    R[5] = " | argument count: "
                    R[14] = 126
                    R[26] = {}
                    do
                        local v4262 = R[21]
                        R[27] = table.pack(unpack(v4262, 1, v4262.n))
                    end
                    do
                        local v4153 = R[26]
                        local v4155 = R[27]
                        table.move(R, 27, 26, 1, v4153)
                        table.move(v4155, 1, v4155.n, 1, v4153)
                    end
                    R[2] = UPVALUES[10]
                    R[2] = R[2](R[26])
                    R[2] = R[5] .. R[2]
                    R[2] = R[19] .. R[2]
                    R[2] = R[25] .. R[2]
                    R[8](R[2])
                    R[14] = 85
                else
                end
                do
                    local v4244 = UPVALUES[12]
                    R[2] = v4244[7][v4244[6]]
                end
                R[3] = UPVALUES[10]
                do
                    local v4244 = UPVALUES[12]
                    R[4] = v4244[7][v4244[6]]
                end
                R[3] = R[3](R[4])
                R[3] = R[3] + 1
                R[22] = {}
                R[23] = UPVALUES[5].NextInteger
                R[24] = UPVALUES[5]
                R[25] = 1
                R[26] = 5
                R[23] = R[23](R[24], R[25], R[26])
                R[4] = 2 * R[23]
                R[14] = 99
                R[5] = UPVALUES[14]
                R[23] = R[5](R[4])
                R[25] = {}
                do
                    local v4262 = R[21]
                    R[26] = table.pack(unpack(v4262, 1, v4262.n))
                end
                do
                    local v4153 = R[25]
                    local v4155 = R[26]
                    table.move(R, 26, 25, 1, v4153)
                    table.move(v4155, 1, v4155.n, 1, v4153)
                end
                R[4] = UPVALUES[15]
                R[26] = table.pack(R[4]())
                R[24] = R[19]
                do
                    local v4153 = R[22]
                    local v4155 = R[26]
                    table.move(R, 23, 25, 1, v4153)
                    table.move(v4155, 1, v4155.n, 4, v4153)
                end
                R[4] = UPVALUES[13]
                R[26] = table.pack(R[4](R[22]))
                R[23] = UPVALUES[11]
                R[24] = R[2]
                R[25] = R[3]
                do
                    local v4485 = R[26]
                    local v4486 = v4485.n
                    v4485.n = 3 + v4486 - 1
                    table.move(v4485, 1, v4486, 3, v4485)
                    table.move(R, 24, 25, 1, v4485)
                    table.move(table.pack(R[23](unpack(v4485, 1, v4485.n))), 1, 0, 23, R)
                end
                do
                    local v4444 = v_u_3803
                    if v4444 then
                        for v4445 in next, v4444 do
                            if v4444 then
                                local v4446 = v4444[v4445]
                                if v4446 then
                                    v4446[7] = v4446
                                    v4446[3] = R[v4445]
                                    v4446[6] = 3
                                    v4444[v4445] = nil
                                end
                            end
                        end
                    end
                end
                return
            end
            R[2] = UPVALUES[2]
            do
                local v3942 = v_u_3803
                if v3942 then
                    for v3943 in next, v3942 do
                        if v3942 then
                            local v3944 = v3942[v3943]
                            if v3944 then
                                v3944[7] = v3944
                                v3944[3] = R[v3943]
                                v3944[6] = 3
                                v3942[v3943] = nil
                            end
                        end
                    end
                end
            end
            return R[2]()
        end
    end
    constructors[293] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[31] = ...
            UPVALUES[1].Character = nil
            return
        end
    end
    constructors[299] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[33], R[34], R[35] = ...
            R[1] = ENV.string
            R[32] = R[1].find
            R[32] = R[32](R[33], "^'%[string \".+\"%]'")
            if R[32] then
                do
                    local v4286 = UPVALUES[2]
                    R[29] = v4286[7][v4286[6]]
                end
                R[2] = UPVALUES[4].NextNumber
                R[4] = UPVALUES[4]
                R[31] = R[2](R[4])
                R[28] = UPVALUES[1]
                R[30] = UPVALUES[3]
                R[28](R[29], R[30], R[31], 1, R[33])
            else
                R[1] = not R[35]
                if R[1] then
                    do
                        local v4286 = UPVALUES[2]
                        R[29] = v4286[7][v4286[6]]
                    end
                    R[2] = UPVALUES[4].NextNumber
                    R[4] = UPVALUES[4]
                    R[31] = R[2](R[4])
                    R[28] = UPVALUES[1]
                    R[30] = UPVALUES[3]
                    R[28](R[29], R[30], R[31], 1, R[33])
                else
                end
            end
            return
        end
    end
    constructors[300] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            while true do
                do
                    local v4040 = UPVALUES[1]
                    R[5] = v4040[7][v4040[6]]
                end
                if not R[5] then
                    return
                end
                R[5] = ENV.task
                R[10] = R[5].wait
                R[5] = UPVALUES[2].NextNumber
                R[6] = UPVALUES[2]
                R[5] = table.pack(R[5](R[6], 1, 60))
                R[10](unpack(R[5], 1, R[5].n))
                do
                    local v4040 = UPVALUES[3]
                    R[5] = v4040[7][v4040[6]]
                end
                R[5] = R[5] + 300
                R[6] = ENV.os
                R[6] = R[6].time
                R[6] = R[6]()
                R[5] = R[5] < R[6]
                if R[5] then
                    do
                        local v4040 = UPVALUES[1]
                        R[5] = v4040[7][v4040[6]]
                    end
                    if R[5] then
                        R[5] = UPVALUES[4]
                        R[5]("Pistis ran into an unexpected error 0x000?.")
                        R[5] = UPVALUES[6]
                        R[6] = UPVALUES[7]
                        R[5] = table.pack(R[5](R[6]))
                        R[6] = UPVALUES[5]
                        R[6](unpack(R[5], 1, R[5].n))
                    else
                    end
                else
                end
            end
        end
    end
    constructors[307] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[14] = table.pack(select(1, ...))
            R[1] = ENV.debug
            R[1] = R[1].setmemorycategory
            R[1]("Pistis")
            do
                local v3870 = v_u_3803
                v_u_3803 = v3870
            end
            do
                local v3878 = constructors[264](false)
                setfenv(v3878, ENV)
                R[1] = v3878
            end
            ENV.InitScript = R[1]
            R[1] = ENV.InitScript
            R[1]()
            R[1] = ENV.os
            R[1] = R[1].clock
            R[42] = R[1]()
            R[1] = ENV.workspace
            R[1] = R[1].GetServerTimeNow
            R[2] = ENV.workspace
            R[43] = R[1](R[2])
            do
                local v3870 = v_u_3803
                local v3872 = {}
                do
                    v3870 = v3870 or {}
                    local v3877 = v3870[43]
                    if not v3877 then
                        v3877 = {[7] = R, [6] = 43}
                        v3870[43] = v3877
                    end
                    v3872[1] = v3877
                end
                do
                    v3870 = v3870 or {}
                    local v3877 = v3870[42]
                    if not v3877 then
                        v3877 = {[7] = R, [6] = 42}
                        v3870[42] = v3877
                    end
                    v3872[2] = v3877
                end
                v_u_3803 = v3870
                local v3878 = constructors[253](v3872)
                setfenv(v3878, ENV)
                R[44] = v3878
            end
            R[45] = "1.0.0"
            R[26] = 0
            while true do
                R[26] = R[26] + 1
                R[1] = ENV.debug
                R[25] = R[1].info
                R[27] = "s"
                R[25] = R[25](R[26], R[27])
                R[1] = not R[25]
                if R[1] then
                    R[26] = R[26] - 1
                    R[1] = ENV.debug
                    R[1] = R[1].info
                    R[27] = "sf"
                    R[25] = R[1]
                    R[25] = R[25](R[26], R[27])
                    R[29] = R[25]
                    R[1] = ENV.getfenv
                    R[46] = R[1]()
                    R[48] = nil
                    R[49] = nil
                    R[50] = nil
                    R[27] = nil
                    R[52] = nil
                    R[53] = nil
                    R[54] = nil
                    R[55] = nil
                    R[56] = nil
                    R[8] = nil
                    R[57] = nil
                    R[58] = nil
                    R[59] = nil
                    R[60] = nil
                    R[61] = nil
                    R[62] = nil
                    R[63] = nil
                    R[1] = 1
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[1]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 1}
                                v3870[1] = v3877
                            end
                            v3872[1] = v3877
                        end
                        v_u_3803 = v3870
                        local v3878 = constructors[482](v3872)
                        setfenv(v3878, ENV)
                        R[2] = v3878
                    end
                    R[48] = R[2]("Players")
                    R[49] = R[2]("RunService")
                    R[2]("LogService")
                    R[50] = R[2]("ScriptContext")
                    R[27] = R[2]("ReplicatedStorage")
                    R[2]("ReplicatedFirst")
                    R[52] = R[2]("HttpService")
                    R[53] = R[2]("TextService")
                    R[54] = R[2]("GuiService")
                    R[55] = R[2]("VRService")
                    R[56] = R[2]("UserInputService")
                    R[8] = R[2]("NetworkClient")
                    R[57] = R[2]("ContentProvider")
                    R[58] = R[2]("StarterGui")
                    R[59] = R[2]("TestService")
                    R[60] = R[2]("Debris")
                    R[61] = R[2]("MaterialService")
                    R[62] = R[2]("TextChatService")
                    R[63] = R[2]("Lighting")
                    R[2] = ENV.Stats
                    R[2]()
                    do
                        local v3837 = v_u_3803
                        local v3839 = v3837 and v3837[1]
                        if v3839 then
                            v3839[7] = v3839
                            v3839[3] = R[1]
                            v3839[6] = 3
                            v3837[1] = nil
                        end
                    end
                    R[1] = ENV.Random
                    R[1] = R[1].new
                    R[19] = R[1](R[42])
                    R[64] = true
                    R[65] = true
                    R[1] = ENV.game
                    R[1] = R[1].Name
                    R[66] = R[1] ~= "Ugc"
                    R[18] = R[19].NextInteger
                    R[20] = 1
                    R[21] = 100
                    R[18] = R[18](R[19], 1, 100)
                    R[6] = R[18]
                    do
                        local v3870 = v_u_3803
                        v_u_3803 = v3870
                    end
                    do
                        local v3878 = constructors[420](false)
                        setfenv(v3878, ENV)
                        R[67] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        v_u_3803 = v3870
                    end
                    do
                        local v3878 = constructors[364](false)
                        setfenv(v3878, ENV)
                        R[68] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        v_u_3803 = v3870
                    end
                    do
                        local v3878 = constructors[166](false)
                        setfenv(v3878, ENV)
                        R[69] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[6]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 6}
                                v3870[6] = v3877
                            end
                            v3872[1] = v3877
                        end
                        v_u_3803 = v3870
                        local v3878 = constructors[319](v3872)
                        setfenv(v3878, ENV)
                        R[32] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[32]
                        v_u_3803 = v3870
                        local v3878 = constructors[591](v3872)
                        setfenv(v3878, ENV)
                        R[70] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[32]
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[6]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 6}
                                v3870[6] = v3877
                            end
                            v3872[2] = v3877
                        end
                        v3872[3] = R[70]
                        v_u_3803 = v3870
                        local v3878 = constructors[284](v3872)
                        setfenv(v3878, ENV)
                        R[34] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[32]
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[6]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 6}
                                v3870[6] = v3877
                            end
                            v3872[2] = v3877
                        end
                        v3872[3] = R[34]
                        v_u_3803 = v3870
                        local v3878 = constructors[505](v3872)
                        setfenv(v3878, ENV)
                        R[7] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[32]
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[6]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 6}
                                v3870[6] = v3877
                            end
                            v3872[2] = v3877
                        end
                        v_u_3803 = v3870
                        local v3878 = constructors[239](v3872)
                        setfenv(v3878, ENV)
                        R[28] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[32]
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[6]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 6}
                                v3870[6] = v3877
                            end
                            v3872[2] = v3877
                        end
                        v_u_3803 = v3870
                        local v3878 = constructors[356](v3872)
                        setfenv(v3878, ENV)
                        R[71] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        v_u_3803 = v3870
                    end
                    do
                        local v3878 = constructors[485](false)
                        setfenv(v3878, ENV)
                        R[72] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[7]
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[60]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 60}
                                v3870[60] = v3877
                            end
                            v3872[2] = v3877
                        end
                        v_u_3803 = v3870
                        local v3878 = constructors[467](v3872)
                        setfenv(v3878, ENV)
                        R[73] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[66]
                        v3872[2] = R[7]
                        v3872[3] = R[72]
                        v3872[4] = R[73]
                        v_u_3803 = v3870
                        local v3878 = constructors[278](v3872)
                        setfenv(v3878, ENV)
                        R[74] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[66]
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[49]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 49}
                                v3870[49] = v3877
                            end
                            v3872[2] = v3877
                        end
                        v3872[3] = R[7]
                        v3872[4] = R[74]
                        v_u_3803 = v3870
                        local v3878 = constructors[385](v3872)
                        setfenv(v3878, ENV)
                        R[75] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[68]
                        v3872[2] = true
                        v3872[3] = R[32]
                        v3872[4] = R[75]
                        v3872[5] = R[19]
                        v_u_3803 = v3870
                        local v3878 = constructors[366](v3872)
                        setfenv(v3878, ENV)
                        R[76] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[76]
                        v3872[2] = true
                        v3872[3] = R[67]
                        v3872[4] = R[7]
                        v3872[5] = R[19]
                        v3872[6] = R[32]
                        v3872[7] = R[34]
                        v3872[8] = R[75]
                        v_u_3803 = v3870
                        local v3878 = constructors[456](v3872)
                        setfenv(v3878, ENV)
                        R[77] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[32]
                        v3872[2] = R[70]
                        v3872[3] = R[69]
                        v_u_3803 = v3870
                        local v3878 = constructors[188](v3872)
                        setfenv(v3878, ENV)
                        R[78] = v3878
                    end
                    R[79] = nil
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[32]
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[79]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 79}
                                v3870[79] = v3877
                            end
                            v3872[2] = v3877
                        end
                        v_u_3803 = v3870
                        local v3878 = constructors[386](v3872)
                        setfenv(v3878, ENV)
                        R[79] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[78]
                        v3872[2] = R[34]
                        v3872[3] = R[28]
                        do
                            v3870 = v3870 or {}
                            local v3877 = v3870[79]
                            if not v3877 then
                                v3877 = {[7] = R, [6] = 79}
                                v3870[79] = v3877
                            end
                            v3872[4] = v3877
                        end
                        v3872[5] = R[32]
                        v3872[6] = R[46]
                        v_u_3803 = v3870
                        local v3878 = constructors[474](v3872)
                        setfenv(v3878, ENV)
                        R[80] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[19]
                        v_u_3803 = v3870
                        local v3878 = constructors[599](v3872)
                        setfenv(v3878, ENV)
                        R[81] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[19]
                        v_u_3803 = v3870
                        local v3878 = constructors[173](v3872)
                        setfenv(v3878, ENV)
                        R[82] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[81]
                        v3872[2] = R[19]
                        v_u_3803 = v3870
                        local v3878 = constructors[507](v3872)
                        setfenv(v3878, ENV)
                        R[83] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[83]
                        v3872[2] = R[67]
                        v3872[3] = R[75]
                        v3872[4] = R[81]
                        v3872[5] = R[71]
                        v3872[6] = R[32]
                        v3872[7] = R[19]
                        v_u_3803 = v3870
                        local v3878 = constructors[129](v3872)
                        setfenv(v3878, ENV)
                        R[84] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[67]
                        v3872[2] = R[75]
                        v_u_3803 = v3870
                        local v3878 = constructors[562](v3872)
                        setfenv(v3878, ENV)
                        R[85] = v3878
                    end
                    do
                        local v3870 = v_u_3803
                        local v3872 = {}
                        v3872[1] = R[78]
                        v_u_3803 = v3870
                        local v3878 = constructors[537](v3872)
                        setfenv(v3878, ENV)
                        R[86] = v3878
                    end
                    R[30] = {}
                    R[1] = 1
                    R[2] = 299
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    v_u_3801 = 1 + 0
                    v_u_3802 = 299 + 0
                    v_u_3799 = R[1] - v_u_3801
                    v_u_3799 = 1
                    R[1] = 1
                    break
                end
            end
            while true do
                R[2] = R[30]
                R[30] = {}
                R[1] = R[30]
                do
                    local v3882 = R[30]
                    table.move(R, 2, 2, 1, v3882)
                end
                do
                    v_u_3799 = v_u_3799 + 1
                    local v4018
                    v4018 = v_u_3799 <= 299
                    if not v4018 then
                        v_u_3799 = v_u_3800[7]
                        v_u_3802 = v_u_3800[6]
                        v_u_3801 = v_u_3800[9]
                        v_u_3800 = v_u_3800[5]
                        R[1] = ENV.newproxy
                        R[87] = R[1](true)
                        R[1] = ENV.getmetatable
                        R[1] = R[1](R[87])
                        R[3] = R[67](R[75])
                        R[1].__index = R[3]
                        R[3] = R[67](R[75])
                        R[1].__newindex = R[3]
                        R[3] = R[67](R[75])
                        R[1].__namecall = R[3]
                        R[3] = R[67](R[75])
                        R[1].__call = R[3]
                        R[3] = R[67](R[75])
                        R[1].__len = R[3]
                        R[3] = R[67](R[75])
                        R[1].__tostring = R[3]
                        R[1].__metatable = false
                        R[2] = R[6] % 2
                        R[1] = R[32]
                        R[1] = R[1](R[2], 0)
                        if R[1] then
                            R[2] = R[48].LocalPlayer
                        else
                            R[24] = "WaitForChild"
                            R[23] = R[8]
                            R[22] = R[7](R[23], R[24], "ClientReplicator")
                            R[1] = R[22]
                            R[24] = "GetPlayer"
                            R[22] = R[7](R[22], R[24])
                            R[2] = R[22]
                        end
                        break
                    end
                end
                R[1] = v_u_3799
            end
            R[10] = R[2]
            R[24] = "GetMouse"
            R[22] = R[7](R[2], R[24])
            R[9] = R[22]
            R[2] = ENV.workspace
            R[1] = R[34]
            R[1] = R[1](R[2], "CurrentCamera")
            R[33] = R[1]
            R[2] = ENV.game
            R[2] = R[2].PlaceId
            R[1] = 8 * R[2]
            R[89] = R[1] + 3
            R[37] = false
            R[38] = false
            R[39] = false
            R[40] = false
            R[90] = nil
            R[1] = ENV.Random
            R[1] = R[1].new
            R[2] = ENV.game
            R[2] = R[2].PlaceId
            R[3] = ENV.game
            R[3] = R[3].PlaceVersion
            R[2] = R[2] + R[3]
            R[91] = R[1](R[2])
            R[1] = ENV.Random
            R[1] = R[1].new
            R[2] = ENV.game
            R[2] = R[2].PlaceId
            R[3] = ENV.game
            R[3] = R[3].PlaceVersion
            R[2] = R[2] + R[3]
            R[92] = R[1](R[2])
            R[1] = R[92].NextNumber
            R[93] = R[1](R[92])
            R[1] = ENV.Random
            R[1] = R[1].new
            R[2] = ENV.game
            R[2] = R[2].PlaceId
            R[3] = ENV.game
            R[3] = R[3].PlaceVersion
            R[2] = R[2] + R[3]
            R[94] = R[1](R[2])
            R[1] = R[8].ChildRemoved
            do
                local v4185 = v_u_3803
                local v4187 = {}
                v4187[1] = R[7]
                do
                    v4185 = v4185 or {}
                    local v4192 = v4185[64]
                    if not v4192 then
                        v4192 = {[7] = R, [6] = 64}
                        v4185[64] = v4192
                    end
                    v4187[2] = v4192
                end
                v_u_3803 = v4185
                local v4193 = constructors[283](v4187)
                setfenv(v4193, ENV)
                R[2] = v4193
            end
            R[77](R[1], R[2])
            R[95] = {}
            R[12] = {}
            R[5] = {}
            R[1] = ENV.string
            R[4] = R[1].rep
            R[2] = "\000"
            R[3] = 255
            R[1] = R[4]
            R[1] = R[1]("\000", 255)
            R[35] = R[1]
            R[24] = "WaitForChild"
            R[25] = "Pistis"
            R[26] = 5
            R[23] = R[27]
            R[22] = R[7](R[23], R[24], "Pistis", R[26])
            R[36] = 244
            R[11] = R[22]
            R[1] = not R[22]
            if R[1] then
                R[75]()
            else
                R[24] = "GetDescendants"
                R[22], R[23], R[24] = R[7](R[22], R[24])
                R[4] = R[24]
                do
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    local v4101 = coroutine.wrap(iterate_values)
                    v4101(VM, R[22], R[23], R[4])
                    v_u_3799 = v4101
                end
                while true do
                    do
                        local v4241, v4242, v4243 = v_u_3799()
                        if not v4241 then
                            R[36] = 318
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            R[2] = #R[12]
                            R[3] = 0
                            R[1] = R[32]
                            R[1] = R[1](R[2], 0)
                            if R[1] then
                                R[75]()
                                do
                                    local v4444 = v_u_3803
                                    if v4444 then
                                        for v4445 in next, v4444 do
                                            if v4444 then
                                                local v4446 = v4444[v4445]
                                                if v4446 then
                                                    v4446[7] = v4446
                                                    v4446[3] = R[v4445]
                                                    v4446[6] = 3
                                                    v4444[v4445] = nil
                                                end
                                            end
                                        end
                                    end
                                end
                                return
                            end
                            R[3] = #R[5]
                            R[4] = 0
                            R[2] = R[32](R[3], 0)
                            R[1] = R[2]
                            R[36] = 840
                            if R[2] then
                                R[75]()
                                do
                                    local v4444 = v_u_3803
                                    if v4444 then
                                        for v4445 in next, v4444 do
                                            if v4444 then
                                                local v4446 = v4444[v4445]
                                                if v4446 then
                                                    v4446[7] = v4446
                                                    v4446[3] = R[v4445]
                                                    v4446[6] = 3
                                                    v4444[v4445] = nil
                                                end
                                            end
                                        end
                                    end
                                end
                                return
                            end
                            R[26] = nil
                            R[24] = nil
                            R[96] = nil
                            do
                                local v4185 = v_u_3803
                                local v4187 = {}
                                v4187[1] = R[7]
                                do
                                    v4185 = v4185 or {}
                                    local v4192 = v4185[53]
                                    if not v4192 then
                                        v4192 = {[7] = R, [6] = 53}
                                        v4185[53] = v4192
                                    end
                                    v4187[2] = v4192
                                end
                                v4187[3] = R[32]
                                v4187[4] = R[34]
                                do
                                    v4185 = v4185 or {}
                                    local v4192 = v4185[24]
                                    if not v4192 then
                                        v4192 = {[7] = R, [6] = 24}
                                        v4185[24] = v4192
                                    end
                                    v4187[5] = v4192
                                end
                                do
                                    v4185 = v4185 or {}
                                    local v4192 = v4185[56]
                                    if not v4192 then
                                        v4192 = {[7] = R, [6] = 56}
                                        v4185[56] = v4192
                                    end
                                    v4187[6] = v4192
                                end
                                do
                                    v4185 = v4185 or {}
                                    local v4192 = v4185[96]
                                    if not v4192 then
                                        v4192 = {[7] = R, [6] = 96}
                                        v4185[96] = v4192
                                    end
                                    v4187[7] = v4192
                                end
                                v4187[8] = R[83]
                                do
                                    v4185 = v4185 or {}
                                    local v4192 = v4185[54]
                                    if not v4192 then
                                        v4192 = {[7] = R, [6] = 54}
                                        v4185[54] = v4192
                                    end
                                    v4187[9] = v4192
                                end
                                do
                                    v4185 = v4185 or {}
                                    local v4192 = v4185[55]
                                    if not v4192 then
                                        v4192 = {[7] = R, [6] = 55}
                                        v4185[55] = v4192
                                    end
                                    v4187[10] = v4192
                                end
                                do
                                    v4185 = v4185 or {}
                                    local v4192 = v4185[26]
                                    if not v4192 then
                                        v4192 = {[7] = R, [6] = 26}
                                        v4185[26] = v4192
                                    end
                                    v4187[11] = v4192
                                end
                                v_u_3803 = v4185
                                local v4193 = constructors[473](v4187)
                                setfenv(v4193, ENV)
                                R[1] = v4193
                            end
                            R[1]()
                            R[53] = nil
                            break
                        end
                        R[3] = v4242
                        R[4] = v4243
                    end
                    R[24] = "IsA"
                    R[25] = "RemoteFunction"
                    R[22] = R[7](R[4], R[24], "RemoteFunction")
                    R[1] = R[22]
                    if R[22] then
                        R[13] = R[71](R[5])
                        R[22] = R[13] + 1
                        R[20] = R[28]
                        R[21] = R[5]
                        R[23] = R[4]
                        R[28](R[5], R[22], R[4])
                    else
                        R[24] = "IsA"
                        R[25] = "BaseRemoteEvent"
                        R[23] = R[4]
                        R[22] = R[7](R[4], R[24], "BaseRemoteEvent")
                        if R[22] then
                            R[1] = R[71](R[12])
                            R[22] = R[1] + 1
                            R[20] = R[28]
                            R[21] = R[12]
                            R[23] = R[4]
                            R[28](R[12], R[22], R[4])
                        else
                        end
                    end
                end
                while true do
                    R[12] = #R[24]
                    R[1] = ENV.buffer
                    R[1] = R[1].create
                    R[2] = 4 + R[12]
                    R[2] = R[1](R[2])
                    R[1] = ENV.buffer
                    R[1] = R[1].writeu8
                    R[3] = ENV.Enum
                    R[3] = R[3].Platform
                    R[4] = R[83](R[26])
                    R[3] = R[3][R[4]]
                    R[4] = R[3].Value
                    R[1](R[2], 0, R[4])
                    R[1] = ENV.buffer
                    R[1] = R[1].writeu8
                    R[1](R[2], 1, R[12])
                    R[1] = ENV.buffer
                    R[1] = R[1].writestring
                    R[4] = R[24]
                    R[1](R[2], 2, R[4])
                    R[1] = ENV.buffer
                    R[1] = R[1].writeu8
                    R[3] = 2 + R[12]
                    if R[96] then
                        R[4] = R[96].Value
                    else
                        R[4] = 255
                    end
                    R[1](R[2], R[3], R[4])
                    R[1] = ENV.buffer
                    R[1] = R[1].writeu8
                    R[3] = 3 + R[12]
                    if R[66] then
                        R[4] = 1
                    else
                        R[4] = 0
                    end
                    R[1](R[2], R[3], R[4])
                    R[18] = R[19].NextInteger
                    R[21] = #R[5]
                    R[20] = 1
                    R[18] = R[18](R[19], 1, R[21])
                    R[3] = R[5][R[18]]
                    R[1] = ENV.pcall
                    R[12] = R[3].InvokeServer
                    R[4] = R[2]
                    R[1], R[2] = R[1](R[12], R[3], R[2])
                    R[25] = R[2]
                    if R[1] then
                        break
                    end
                    R[2] = R[1]
                    R[36] = 821
                    if R[1] then
                        do
                            local v4444 = v_u_3803
                            if v4444 then
                                for v4445 in next, v4444 do
                                    if v4444 then
                                        local v4446 = v4444[v4445]
                                        if v4446 then
                                            v4446[7] = v4446
                                            v4446[3] = R[v4445]
                                            v4446[6] = 3
                                            v4444[v4445] = nil
                                        end
                                    end
                                end
                            end
                        end
                        return
                    end
                    R[2] = ENV.task
                    R[2] = R[2].wait
                    R[2](1)
                    do
                        local v4089 = v_u_3803
                        local v4091 = v4089 and v4089[25]
                        if v4091 then
                            v4091[7] = v4091
                            v4091[3] = R[25]
                            v4091[6] = 3
                            v4089[25] = nil
                        end
                    end
                end
                local __flow_exit_5 = false
                while true do
                    R[4] = "Pure Turkish Intellect"
                    R[3] = R[25]
                    R[2] = R[32](R[25], "Pure Turkish Intellect")
                    while true do
                        R[36] = 821
                        if R[2] then
                            do
                                local v4444 = v_u_3803
                                if v4444 then
                                    for v4445 in next, v4444 do
                                        if v4444 then
                                            local v4446 = v4444[v4445]
                                            if v4446 then
                                                v4446[7] = v4446
                                                v4446[3] = R[v4445]
                                                v4446[6] = 3
                                                v4444[v4445] = nil
                                            end
                                        end
                                    end
                                end
                            end
                            return
                        end
                        if R[1] then
                            R[3] = R[70](R[25])
                            R[2] = R[32](R[3], "string")
                            R[1] = R[2]
                            if R[2] then
                                R[1] = ENV.utf8
                                R[4] = R[1].codepoint
                                R[1] = ENV.utf8
                                R[1] = R[1].offset
                                R[1] = table.pack(R[1](R[25], 1))
                                R[2] = R[25]
                                R[3] = R[1]
                                R[1] = R[4]
                                do
                                    local v4485 = R[3]
                                    local v4486 = v4485.n
                                    v4485.n = 2 + v4486 - 1
                                    table.move(v4485, 1, v4486, 2, v4485)
                                    table.move(R, 2, 2, 1, v4485)
                                    R[1] = R[1](unpack(v4485, 1, v4485.n))
                                end
                                R[2] = R[1]
                                R[1] = R[32]
                                R[1] = R[1](R[2], 917537)
                                R[37] = R[1]
                                R[1] = ENV.utf8
                                R[4] = R[1].codepoint
                                R[1] = ENV.utf8
                                R[1] = R[1].offset
                                R[1] = table.pack(R[1](R[25], 2))
                                R[2] = R[25]
                                R[3] = R[1]
                                R[1] = R[4]
                                do
                                    local v4485 = R[3]
                                    local v4486 = v4485.n
                                    v4485.n = 2 + v4486 - 1
                                    table.move(v4485, 1, v4486, 2, v4485)
                                    table.move(R, 2, 2, 1, v4485)
                                    R[1] = R[1](unpack(v4485, 1, v4485.n))
                                end
                                R[2] = R[1]
                                R[1] = R[32]
                                R[1] = R[1](R[2], 917537)
                                R[38] = R[1]
                                R[1] = ENV.utf8
                                R[4] = R[1].codepoint
                                R[1] = ENV.utf8
                                R[1] = R[1].offset
                                R[1] = table.pack(R[1](R[25], 3))
                                R[2] = R[25]
                                R[3] = R[1]
                                R[1] = R[4]
                                do
                                    local v4485 = R[3]
                                    local v4486 = v4485.n
                                    v4485.n = 2 + v4486 - 1
                                    table.move(v4485, 1, v4486, 2, v4485)
                                    table.move(R, 2, 2, 1, v4485)
                                    R[1] = R[1](unpack(v4485, 1, v4485.n))
                                end
                                R[2] = R[1]
                                R[1] = R[32]
                                R[1] = R[1](R[2], 917537)
                                R[39] = R[1]
                                R[1] = ENV.utf8
                                R[4] = R[1].codepoint
                                R[1] = ENV.utf8
                                R[1] = R[1].offset
                                R[1] = table.pack(R[1](R[25], 4))
                                R[2] = R[25]
                                R[3] = R[1]
                                R[1] = R[4]
                                do
                                    local v4485 = R[3]
                                    local v4486 = v4485.n
                                    v4485.n = 2 + v4486 - 1
                                    table.move(v4485, 1, v4486, 2, v4485)
                                    table.move(R, 2, 2, 1, v4485)
                                    R[1] = R[1](unpack(v4485, 1, v4485.n))
                                end
                                R[2] = R[1]
                                R[1] = R[32]
                                R[1] = R[1](R[2], 917537)
                                R[40] = R[1]
                                R[1] = ENV.utf8
                                R[4] = R[1].codepoint
                                R[1] = ENV.utf8
                                R[1] = R[1].offset
                                R[1] = table.pack(R[1](R[25], 5))
                                R[2] = R[25]
                                R[3] = R[1]
                                R[1] = R[4]
                                do
                                    local v4485 = R[3]
                                    local v4486 = v4485.n
                                    v4485.n = 2 + v4486 - 1
                                    table.move(v4485, 1, v4486, 2, v4485)
                                    table.move(R, 2, 2, 1, v4485)
                                    R[1] = R[1](unpack(v4485, 1, v4485.n))
                                end
                                R[2] = R[1]
                                R[1] = R[32]
                                R[1] = R[1](R[2], 917537)
                                R[41] = R[1]
                                do
                                    local v4621 = v_u_3803
                                    local v4623 = {}
                                    v4623[1] = R[25]
                                    v4623[2] = R[89]
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[52]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 52}
                                            v4621[52] = v4628
                                        end
                                        v4623[3] = v4628
                                    end
                                    v_u_3803 = v4621
                                    local v4629 = constructors[248](v4623)
                                    setfenv(v4629, ENV)
                                    R[1] = v4629
                                end
                                R[1] = table.pack(R[1]())
                                R[90] = R[85](unpack(R[1], 1, R[1].n))
                                R[1] = ENV.os
                                R[1] = R[1].clock
                                R[42] = R[1]()
                                R[1] = ENV.workspace
                                R[1] = R[1].GetServerTimeNow
                                R[2] = ENV.workspace
                                R[43] = R[1](R[2])
                                do
                                    local v4586 = v_u_3803
                                    local v4588 = v4586 and v4586[25]
                                    if v4588 then
                                        v4588[7] = v4588
                                        v4588[3] = R[25]
                                        v4588[6] = 3
                                        v4586[25] = nil
                                    end
                                end
                                do
                                    local v4621 = v_u_3803
                                    local v4623 = {}
                                    v4623[1] = R[72]
                                    v4623[2] = R[7]
                                    v4623[3] = R[10]
                                    v4623[4] = R[32]
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[48]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 48}
                                            v4621[48] = v4628
                                        end
                                        v4623[5] = v4628
                                    end
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[60]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 60}
                                            v4621[60] = v4628
                                        end
                                        v4623[6] = v4628
                                    end
                                    v_u_3803 = v4621
                                    local v4629 = constructors[547](v4623)
                                    setfenv(v4629, ENV)
                                    R[97] = v4629
                                end
                                R[98] = R[81](16)
                                R[99] = R[81](16)
                                R[100] = {}
                                do
                                    local v4621 = v_u_3803
                                    local v4623 = {}
                                    v4623[1] = R[80]
                                    v4623[2] = R[75]
                                    v4623[3] = R[100]
                                    v4623[4] = R[32]
                                    v4623[5] = R[19]
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[6]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 6}
                                            v4621[6] = v4628
                                        end
                                        v4623[6] = v4628
                                    end
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[99]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 99}
                                            v4621[99] = v4628
                                        end
                                        v4623[7] = v4628
                                    end
                                    v4623[8] = R[81]
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[37]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 37}
                                            v4621[37] = v4628
                                        end
                                        v4623[9] = v4628
                                    end
                                    v4623[10] = R[71]
                                    v4623[11] = R[28]
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[95]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 95}
                                            v4621[95] = v4628
                                        end
                                        v4623[12] = v4628
                                    end
                                    v4623[13] = R[85]
                                    v4623[14] = R[82]
                                    v4623[15] = R[44]
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[98]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 98}
                                            v4621[98] = v4628
                                        end
                                        v4623[16] = v4628
                                    end
                                    v_u_3803 = v4621
                                    local v4629 = constructors[291](v4623)
                                    setfenv(v4629, ENV)
                                    R[101] = v4629
                                end
                                R[102] = 0
                                do
                                    local v4621 = v_u_3803
                                    local v4623 = {}
                                    v4623[1] = R[32]
                                    v4623[2] = R[19]
                                    v_u_3803 = v4621
                                    local v4629 = constructors[454](v4623)
                                    setfenv(v4629, ENV)
                                    R[103] = v4629
                                end
                                do
                                    local v4621 = v_u_3803
                                    local v4623 = {}
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[102]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 102}
                                            v4621[102] = v4628
                                        end
                                        v4623[1] = v4628
                                    end
                                    v4623[2] = R[94]
                                    v4623[3] = R[91]
                                    v4623[4] = R[70]
                                    do
                                        v4621 = v4621 or {}
                                        local v4628 = v4621[90]
                                        if not v4628 then
                                            v4628 = {[7] = R, [6] = 90}
                                            v4621[90] = v4628
                                        end
                                        v4623[5] = v4628
                                    end
                                    v4623[6] = R[19]
                                    v4623[7] = R[100]
                                    v4623[8] = R[32]
                                    v_u_3803 = v4621
                                    local v4629 = constructors[587](v4623)
                                    setfenv(v4629, ENV)
                                    R[104] = v4629
                                end
                                R[1] = {}
                                R[2] = ENV.script
                                do
                                    local v4739 = R[1]
                                    table.move(R, 2, 2, 1, v4739)
                                end
                                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                                v_u_3801 = 1 + 0
                                v_u_3802 = 10 + 0
                                v_u_3799 = 0 - v_u_3801
                                v_u_3799 = 0
                                __flow_exit_5 = true
                                break
                            end
                        else
                        end
                        R[2] = ENV.task
                        R[2] = R[2].wait
                        R[2](1)
                        do
                            local v4089 = v_u_3803
                            local v4091 = v4089 and v4089[25]
                            if v4091 then
                                v4091[7] = v4091
                                v4091[3] = R[25]
                                v4091[6] = 3
                                v4089[25] = nil
                            end
                        end
                        R[12] = #R[24]
                        R[1] = ENV.buffer
                        R[1] = R[1].create
                        R[2] = 4 + R[12]
                        R[2] = R[1](R[2])
                        R[1] = ENV.buffer
                        R[1] = R[1].writeu8
                        R[3] = ENV.Enum
                        R[3] = R[3].Platform
                        R[4] = R[83](R[26])
                        R[3] = R[3][R[4]]
                        R[4] = R[3].Value
                        R[1](R[2], 0, R[4])
                        R[1] = ENV.buffer
                        R[1] = R[1].writeu8
                        R[1](R[2], 1, R[12])
                        R[1] = ENV.buffer
                        R[1] = R[1].writestring
                        R[4] = R[24]
                        R[1](R[2], 2, R[4])
                        R[1] = ENV.buffer
                        R[1] = R[1].writeu8
                        R[3] = 2 + R[12]
                        if R[96] then
                            R[4] = R[96].Value
                        else
                            R[4] = 255
                        end
                        R[1](R[2], R[3], R[4])
                        R[1] = ENV.buffer
                        R[1] = R[1].writeu8
                        R[3] = 3 + R[12]
                        if R[66] then
                            R[4] = 1
                        else
                            R[4] = 0
                        end
                        R[1](R[2], R[3], R[4])
                        R[18] = R[19].NextInteger
                        R[21] = #R[5]
                        R[20] = 1
                        R[18] = R[18](R[19], 1, R[21])
                        R[3] = R[5][R[18]]
                        R[1] = ENV.pcall
                        R[12] = R[3].InvokeServer
                        R[4] = R[2]
                        R[1], R[2] = R[1](R[12], R[3], R[2])
                        R[25] = R[2]
                        if R[1] then
                            break
                        end
                        R[2] = R[1]
                    end
                    if __flow_exit_5 then
                        break
                    end
                end
                while true do
                    R[2] = ENV.table
                    R[2] = R[2].insert
                    R[3] = ENV.Instance
                    R[21] = R[3].new
                    R[22] = "LocalScript"
                    R[23] = R[27]
                    R[21] = table.pack(R[21]("LocalScript", R[23]))
                    R[2](R[1], unpack(R[21], 1, R[21].n))
                    do
                        v_u_3799 = v_u_3799 + 1
                        local v4730
                        v4730 = v_u_3799 <= 10
                        if not v4730 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            R[2] = R[71](R[1])
                            v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                            v_u_3801 = -1.0 + 0
                            v_u_3802 = 2 + 0
                            v_u_3799 = R[2] - v_u_3801
                            break
                        end
                    end
                    R[2] = v_u_3799
                end
                while true do
                    do
                        v_u_3799 = v_u_3799 + -1.0
                        local v4730
                        v4730 = 2 <= v_u_3799
                        if not v4730 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            R[13] = nil
                            R[14] = nil
                            R[12] = R[1]
                            do
                                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                                local v4680 = coroutine.wrap(iterate_values)
                                v4680(VM, R[12], nil, R[14])
                                v_u_3799 = v4680
                            end
                            break
                        end
                    end
                    R[3] = v_u_3799
                    R[4] = R[19].NextInteger
                    R[18] = R[19].NextInteger
                    R[18] = table.pack(R[18](R[19], 1, R[3]))
                    R[20] = 1
                    R[21] = R[18]
                    do
                        local v4485 = R[18]
                        local v4486 = v4485.n
                        v4485.n = 3 + v4486 - 1
                        table.move(v4485, 1, v4486, 3, v4485)
                        table.move(R, 19, 20, 1, v4485)
                        R[18] = R[4](unpack(v4485, 1, v4485.n))
                    end
                    R[2] = R[1][R[18]]
                    R[4] = R[1][R[3]]
                    R[1][R[3]] = R[2]
                    R[1][R[18]] = R[4]
                end
                while true do
                    do
                        local v4705, v4706, v4707 = v_u_3799()
                        if not v4705 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            R[2] = ENV.newproxy
                            R[12] = R[2](true)
                            R[2] = ENV.getmetatable
                            R[2] = R[2](R[12])
                            R[3] = ENV.tostring
                            R[13] = R[3](R[12])
                            R[3] = ENV.os
                            R[3] = R[3].time
                            R[14] = R[3]()
                            R[4] = R[67](R[75])
                            R[2].__eq = R[4]
                            R[2].__metatable = false
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[13]
                                v4355[2] = R[75]
                                v4355[3] = R[80]
                                v4355[4] = R[10]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[52]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 52}
                                        v4353[52] = v4360
                                    end
                                    v4355[5] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[95]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 95}
                                        v4353[95] = v4360
                                    end
                                    v4355[6] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[93]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 93}
                                        v4353[93] = v4360
                                    end
                                    v4355[7] = v4360
                                end
                                v4355[8] = R[92]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[14]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 14}
                                        v4353[14] = v4360
                                    end
                                    v4355[9] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[27]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 27}
                                        v4353[27] = v4360
                                    end
                                    v4355[10] = v4360
                                end
                                v4355[11] = R[11]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[55]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 55}
                                        v4353[55] = v4360
                                    end
                                    v4355[12] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[62]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 62}
                                        v4353[62] = v4360
                                    end
                                    v4355[13] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[63]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 63}
                                        v4353[63] = v4360
                                    end
                                    v4355[14] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[8]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 8}
                                        v4353[8] = v4360
                                    end
                                    v4355[15] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[61]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 61}
                                        v4353[61] = v4360
                                    end
                                    v4355[16] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[54]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 54}
                                        v4353[54] = v4360
                                    end
                                    v4355[17] = v4360
                                end
                                v4355[18] = R[34]
                                v4355[19] = R[19]
                                v4355[20] = R[71]
                                v4355[21] = R[32]
                                v4355[22] = R[82]
                                v4355[23] = R[1]
                                v4355[24] = R[5]
                                v4355[25] = R[12]
                                v_u_3803 = v4353
                                local v4361 = constructors[176](v4355)
                                setfenv(v4361, ENV)
                                R[4] = v4361
                            end
                            R[2].__call = R[4]
                            R[16] = nil
                            R[17] = nil
                            do
                                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                                local v4288 = coroutine.wrap(iterate_values)
                                v4288(VM, R[5], nil, nil)
                                v_u_3799 = v4288
                            end
                            break
                        end
                        R[13] = v4706
                        R[14] = v4707
                    end
                    R[14].Parent = R[27]
                    R[14].Name = "nil"
                    R[14].Archivable = true
                end
                while true do
                    do
                        local v4367, v4368, v4369 = v_u_3799()
                        if not v4367 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[72]
                                v4355[2] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[3] = v4360
                                end
                                v4355[4] = R[32]
                                v4355[5] = R[29]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[6] = v4360
                                end
                                v4355[7] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[514](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[103]
                                v4355[2] = R[32]
                                v4355[3] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[4] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[5] = v4360
                                end
                                v_u_3803 = v4353
                                local v4361 = constructors[155](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[2] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[52]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 52}
                                        v4353[52] = v4360
                                    end
                                    v4355[3] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[4] = v4360
                                end
                                v4355[5] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[443](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[90]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 90}
                                        v4353[90] = v4360
                                    end
                                    v4355[1] = v4360
                                end
                                v4355[2] = R[77]
                                v4355[3] = R[7]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[57]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 57}
                                        v4353[57] = v4360
                                    end
                                    v4355[4] = v4360
                                end
                                v4355[5] = R[32]
                                v4355[6] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[7] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[8] = v4360
                                end
                                v4355[9] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[484](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[90]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 90}
                                        v4353[90] = v4360
                                    end
                                    v4355[1] = v4360
                                end
                                v4355[2] = R[83]
                                v4355[3] = R[77]
                                v4355[4] = R[7]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[57]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 57}
                                        v4353[57] = v4360
                                    end
                                    v4355[5] = v4360
                                end
                                v4355[6] = R[32]
                                v4355[7] = R[28]
                                v4355[8] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[9] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[10] = v4360
                                end
                                v4355[11] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[416](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[39]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 39}
                                        v4353[39] = v4360
                                    end
                                    v4355[1] = v4360
                                end
                                v4355[2] = R[77]
                                v4355[3] = R[7]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[48]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 48}
                                        v4353[48] = v4360
                                    end
                                    v4355[4] = v4360
                                end
                                v4355[5] = R[10]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[40]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 40}
                                        v4353[40] = v4360
                                    end
                                    v4355[6] = v4360
                                end
                                v4355[7] = R[83]
                                v4355[8] = R[67]
                                v4355[9] = R[32]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[38]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 38}
                                        v4353[38] = v4360
                                    end
                                    v4355[10] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[50]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 50}
                                        v4353[50] = v4360
                                    end
                                    v4355[11] = v4360
                                end
                                v4355[12] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[13] = v4360
                                end
                                v4355[14] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[578](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[19]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[90]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 90}
                                        v4353[90] = v4360
                                    end
                                    v4355[2] = v4360
                                end
                                v4355[3] = R[84]
                                v4355[4] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[5] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[6] = v4360
                                end
                                v4355[7] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[235](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[90]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 90}
                                        v4353[90] = v4360
                                    end
                                    v4355[1] = v4360
                                end
                                v4355[2] = R[32]
                                v4355[3] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[4] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[5] = v4360
                                end
                                v4355[6] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[280](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[58]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 58}
                                        v4353[58] = v4360
                                    end
                                    v4355[1] = v4360
                                end
                                v4355[2] = R[44]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[56]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 56}
                                        v4353[56] = v4360
                                    end
                                    v4355[3] = v4360
                                end
                                v4355[4] = R[33]
                                v4355[5] = R[9]
                                v4355[6] = R[77]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[54]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 54}
                                        v4353[54] = v4360
                                    end
                                    v4355[7] = v4360
                                end
                                v4355[8] = R[32]
                                v4355[9] = R[7]
                                v4355[10] = R[10]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[49]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 49}
                                        v4353[49] = v4360
                                    end
                                    v4355[11] = v4360
                                end
                                v4355[12] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[13] = v4360
                                end
                                v4355[14] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[573](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[10]
                                v4355[2] = R[87]
                                v4355[3] = R[35]
                                v4355[4] = R[73]
                                v4355[5] = R[32]
                                v4355[6] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[7] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[48]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 48}
                                        v4353[48] = v4360
                                    end
                                    v4355[8] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[9] = v4360
                                end
                                v4355[10] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[263](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[77]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[50]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 50}
                                        v4353[50] = v4360
                                    end
                                    v4355[2] = v4360
                                end
                                v4355[3] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[4] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[5] = v4360
                                end
                                v4355[6] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[441](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[86]
                                v4355[2] = R[34]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[90]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 90}
                                        v4353[90] = v4360
                                    end
                                    v4355[3] = v4360
                                end
                                v4355[4] = R[32]
                                v4355[5] = R[70]
                                v4355[6] = R[75]
                                v4355[7] = R[29]
                                v4355[8] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[9] = v4360
                                end
                                v4355[10] = R[19]
                                v4355[11] = R[82]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[6]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 6}
                                        v4353[6] = v4360
                                    end
                                    v4355[12] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[79]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 79}
                                        v4353[79] = v4360
                                    end
                                    v4355[13] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[14] = v4360
                                end
                                v4355[15] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[449](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[7]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[27]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 27}
                                        v4353[27] = v4360
                                    end
                                    v4355[2] = v4360
                                end
                                v4355[3] = R[32]
                                v4355[4] = R[82]
                                v4355[5] = R[72]
                                v4355[6] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[7] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[79]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 79}
                                        v4353[79] = v4360
                                    end
                                    v4355[8] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[9] = v4360
                                end
                                v4355[10] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[497](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[83]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[27]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 27}
                                        v4353[27] = v4360
                                    end
                                    v4355[2] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[30]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 30}
                                        v4353[30] = v4360
                                    end
                                    v4355[3] = v4360
                                end
                                v4355[4] = R[101]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[99]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 99}
                                        v4353[99] = v4360
                                    end
                                    v4355[5] = v4360
                                end
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[98]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 98}
                                        v4353[98] = v4360
                                    end
                                    v4355[6] = v4360
                                end
                                v4355[7] = R[103]
                                v_u_3803 = v4353
                                local v4361 = constructors[162](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[104](R[2])
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[64]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 64}
                                        v4353[64] = v4360
                                    end
                                    v4355[1] = v4360
                                end
                                v4355[2] = R[19]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[14]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 14}
                                        v4353[14] = v4360
                                    end
                                    v4355[3] = v4360
                                end
                                v4355[4] = R[97]
                                v4355[5] = R[72]
                                v4355[6] = R[67]
                                v4355[7] = R[74]
                                v_u_3803 = v4353
                                local v4361 = constructors[300](v4355)
                                setfenv(v4361, ENV)
                                R[2] = v4361
                            end
                            R[76](R[2])
                            R[2] = R[8].ChildRemoved
                            do
                                local v4353 = v_u_3803
                                local v4355 = {}
                                v4355[1] = R[7]
                                do
                                    v4353 = v4353 or {}
                                    local v4360 = v4353[64]
                                    if not v4360 then
                                        v4360 = {[7] = R, [6] = 64}
                                        v4353[64] = v4360
                                    end
                                    v4355[2] = v4360
                                end
                                v_u_3803 = v4353
                                local v4361 = constructors[257](v4355)
                                setfenv(v4361, ENV)
                                R[3] = v4361
                            end
                            R[77](R[2], R[3])
                            if R[41] then
                                do
                                    local v4353 = v_u_3803
                                    local v4355 = {}
                                    v4355[1] = R[7]
                                    do
                                        v4353 = v4353 or {}
                                        local v4360 = v4353[59]
                                        if not v4360 then
                                            v4360 = {[7] = R, [6] = 59}
                                            v4353[59] = v4360
                                        end
                                        v4355[2] = v4360
                                    end
                                    v4355[3] = "1.0.0"
                                    do
                                        v4353 = v4353 or {}
                                        local v4360 = v4353[24]
                                        if not v4360 then
                                            v4360 = {[7] = R, [6] = 24}
                                            v4353[24] = v4360
                                        end
                                        v4355[4] = v4360
                                    end
                                    do
                                        v4353 = v4353 or {}
                                        local v4360 = v4353[26]
                                        if not v4360 then
                                            v4360 = {[7] = R, [6] = 26}
                                            v4353[26] = v4360
                                        end
                                        v4355[5] = v4360
                                    end
                                    do
                                        v4353 = v4353 or {}
                                        local v4360 = v4353[37]
                                        if not v4360 then
                                            v4360 = {[7] = R, [6] = 37}
                                            v4353[37] = v4360
                                        end
                                        v4355[6] = v4360
                                    end
                                    v4355[7] = R[66]
                                    v_u_3803 = v4353
                                    local v4361 = constructors[567](v4355)
                                    setfenv(v4361, ENV)
                                    R[2] = v4361
                                end
                                R[2]()
                            else
                            end
                            break
                        end
                        R[16] = v4368
                        R[17] = v4369
                    end
                    R[17].OnClientInvoke = R[12]
                end
                R[4] = {}
                R[3] = R[67](R[75])
                R[4].__index = R[3]
                R[3] = R[67](R[75])
                R[4].__newindex = R[3]
                R[3] = R[67](R[75])
                R[4].__call = R[3]
                R[3] = R[67](R[75])
                R[4].__len = R[3]
                R[3] = R[67](R[75])
                R[4].__iter = R[3]
                do
                    local v4353 = v_u_3803
                    local v4355 = {}
                    v4355[1] = R[75]
                    v_u_3803 = v4353
                    local v4361 = constructors[579](v4355)
                    setfenv(v4361, ENV)
                    R[3] = v4361
                end
                R[4].__tostring = R[3]
                R[3] = R[67](R[75])
                R[4].__concat = R[3]
                R[3] = R[67](R[75])
                R[4].__eq = R[3]
                R[3] = R[67](R[75])
                R[4].__lt = R[3]
                R[3] = R[67](R[75])
                R[4].__le = R[3]
                R[3] = R[67](R[75])
                R[4].__unm = R[3]
                R[3] = R[67](R[75])
                R[4].__add = R[3]
                R[3] = R[67](R[75])
                R[4].__sub = R[3]
                R[3] = R[67](R[75])
                R[4].__mul = R[3]
                R[3] = R[67](R[75])
                R[4].__div = R[3]
                R[3] = R[67](R[75])
                R[4].__mod = R[3]
                R[3] = R[67](R[75])
                R[4].__pow = R[3]
                R[2] = ENV.table
                R[2] = R[2].clear
                R[3] = ENV.getfenv
                R[3] = table.pack(R[3]())
                R[2](unpack(R[3], 1, R[3].n))
                R[2] = ENV.table
                R[2] = R[2].clear
                R[3] = ENV.getfenv
                R[3] = table.pack(R[3](0))
                R[2](unpack(R[3], 1, R[3].n))
                R[2] = ENV.table
                R[2] = R[2].clear
                R[3] = ENV.getfenv
                R[3] = table.pack(R[3](1))
                R[2](unpack(R[3], 1, R[3].n))
                R[2] = ENV.getfenv
                R[15] = R[2]()
                R[2] = ENV.setmetatable
                R[3] = {}
                R[106] = R[81](16)
                R[3].Name = R[106]
                R[3].Parent = nil
                R[3].ClassName = "CoreScript"
                R[2] = R[2](R[3], R[4])
                R[15].script = R[2]
                R[2] = ENV.table
                R[2] = R[2].freeze
                R[36] = 575
                R[3] = ENV.getfenv
                R[3] = R[3]()
                R[3] = R[3].script
                R[2](R[3])
                R[4].__metatable = false
            end
            do
                local v4444 = v_u_3803
                if v4444 then
                    for v4445 in next, v4444 do
                        if v4444 then
                            local v4446 = v4444[v4445]
                            if v4446 then
                                v4446[7] = v4446
                                v4446[3] = R[v4445]
                                v4446[6] = 3
                                v4444[v4445] = nil
                            end
                        end
                    end
                end
            end
            return
        end
    end
    constructors[313] = native_0
    constructors[319] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[20], R[21] = ...
            do
                local v1070 = UPVALUES[1]
                R[1] = v1070[7][v1070[6]]
            end
            R[1] = R[1] % 2
            if R[1] == 0 then
                R[1] = R[20] == R[21]
                return R[1]
            end
            R[1] = ENV.rawequal
            return R[1](R[20], R[21])
        end
    end
    constructors[320] = native_74
    constructors[345] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[7] = {}
            R[8] = "false"
            R[9] = "cannot resume dead coroutine"
            R[10] = "pistis"
            R[11] = "CoreScript"
            R[12] = "LocalScript"
            R[13] = "Script"
            R[14] = "ModuleScript"
            R[15] = "nil"
            R[16] = " "
            R[17] = ""
            R[18] = "C stack overflow"
            R[19] = "The metatable is locked"
            R[20] = "Core.Anti"
            R[21] = "Plugins.Anti_Cheat"
            R[22] = "\239\183\189"
            do
                local v3882 = R[7]
                table.move(R, 8, 22, 1, v3882)
            end
            R[8] = UPVALUES[2].NextInteger
            R[6] = UPVALUES[3]
            R[11] = table.pack(R[6](R[7]))
            R[9] = UPVALUES[2]
            R[10] = 1
            do
                local v3844 = R[11]
                local v3845 = v3844.n
                v3844.n = 3 + v3845 - 1
                table.move(v3844, 1, v3845, 3, v3844)
                table.move(R, 9, 10, 1, v3844)
                R[8] = table.pack(R[8](unpack(v3844, 1, v3844.n)))
            end
            R[6] = UPVALUES[1]
            do
                local v3887 = R[8]
                local v3888 = v3887.n
                v3887.n = 2 + v3888 - 1
                table.move(v3887, 1, v3888, 2, v3887)
                table.move(R, 7, 7, 1, v3887)
                R[6] = R[6](unpack(v3887, 1, v3887.n))
            end
            R[19] = UPVALUES[2].NextInteger
            R[20] = UPVALUES[2]
            R[19] = R[19](R[20], 1, 2)
            R[18] = UPVALUES[4]
            R[18] = R[18](R[19], 1)
            R[19] = UPVALUES[2].NextInteger
            R[20] = UPVALUES[2]
            R[19] = R[19](R[20], 1, 10)
            R[23] = UPVALUES[2].NextInteger
            R[24] = UPVALUES[2]
            R[23] = R[23](R[24], 1, 1000)
            if R[18] then
                R[7] = ENV.string
                R[7] = R[7].reverse
                R[7] = R[7](R[6])
                R[8] = ENV.utf8
                R[8] = R[8].char
                R[8] = R[8](8238)
                R[9] = ENV.utf8
                R[9] = R[9].char
                R[9] = R[9](8238)
                R[7] = R[7] .. R[9]
                R[6] = R[8] .. R[7]
            else
            end
            R[7] = ENV.string
            R[21] = R[7].rep
            R[21] = R[21]("\n", R[23])
            R[6] = R[6] .. R[21]
            R[7] = ENV.string
            R[17] = R[7].rep
            R[17] = R[17]("\000", R[19])
            R[6] = R[6] .. R[17]
            R[7] = UPVALUES[5]
            R[7] = R[7](16)
            R[6] = R[6] .. R[7]
            return R[6]
        end
    end
    constructors[356] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[30] = ...
            do
                local v1160 = UPVALUES[2]
                R[1] = v1160[7][v1160[6]]
            end
            R[28] = R[1] % 2
            R[27] = UPVALUES[1]
            R[27] = R[27](R[28], 0)
            if R[27] then
                R[1] = ENV.rawlen
                return R[1](R[30])
            end
            R[1] = #R[30]
            return R[1]
        end
    end
    constructors[364] = native_73
    constructors[366] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[36] = ...
            R[1] = ENV.task
            R[1] = R[1].spawn
            R[1] = R[1](R[36])
            R[2] = ENV.task
            R[2] = R[2].spawn
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = UPVALUES[2]
                v3872[2] = UPVALUES[3]
                v3872[3] = R[1]
                v3872[4] = UPVALUES[4]
                v3872[5] = UPVALUES[5]
                v_u_3803 = v3870
                local v3878 = constructors[202](v3872)
                setfenv(v3878, ENV)
                R[3] = v3878
            end
            R[4] = UPVALUES[1]
            R[3] = table.pack(R[4](R[3]))
            R[2](unpack(R[3], 1, R[3].n))
            do
                local v4255 = v_u_3803
                if v4255 then
                    for v4256 in next, v4255 do
                        if v4255 then
                            local v4257 = v4255[v4256]
                            if v4257 then
                                v4257[7] = v4257
                                v4257[3] = R[v4256]
                                v4257[6] = 3
                                v4255[v4256] = nil
                            end
                        end
                    end
                end
            end
            return
        end
    end
    constructors[368] = native_101
    constructors[369] = native_100
    constructors[376] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            do
                local v1070 = UPVALUES[1]
                R[13] = v1070[7][v1070[6]]
            end
            R[2] = ENV.coroutine
            R[2] = R[2].wrap
            do
                local v1078 = UPVALUES[1]
                R[3] = v1078[7][v1078[6]]
            end
            R[2] = R[2](R[3])
            do
                local v1077 = UPVALUES[1]
                v1077[7][v1077[6]] = R[2]
            end
            R[2] = ENV.typeof
            do
                local v1078 = UPVALUES[1]
                R[3] = v1078[7][v1078[6]]
            end
            R[2] = R[2](R[3])
            R[2] = R[2] ~= "function"
            if R[2] then
            else
                R[3] = ENV.type
                do
                    local v1078 = UPVALUES[1]
                    R[4] = v1078[7][v1078[6]]
                end
                R[3] = R[3](R[4])
                R[2] = R[3] ~= "function"
            end
            if R[2] then
                do
                    local v1070 = UPVALUES[3]
                    R[3] = v1070[7][v1070[6]]
                end
                R[2] = UPVALUES[5].NextNumber
                R[4] = UPVALUES[5]
                R[5] = R[2](R[4])
                R[2] = ENV.typeof
                do
                    local v1078 = UPVALUES[1]
                    R[4] = v1078[7][v1078[6]]
                end
                R[7] = R[2](R[4])
                R[2] = ENV.type
                do
                    local v1070 = UPVALUES[1]
                    R[4] = v1070[7][v1070[6]]
                end
                R[8] = table.pack(R[2](R[4]))
                R[2] = UPVALUES[2]
                R[4] = UPVALUES[4]
                R[6] = 1
                do
                    local v1075 = R[8]
                    local v1076 = v1075.n
                    v1075.n = 6 + v1076 - 1
                    table.move(v1075, 1, v1076, 6, v1075)
                    table.move(R, 3, 7, 1, v1075)
                    R[2](unpack(v1075, 1, v1075.n))
                end
            else
            end
            do
                R[5] = UPVALUES[6]
                local v1161 = UPVALUES[1]
                R[6] = v1161[7][v1161[6]]
            end
            R[5] = R[5](R[6], R[13])
            if R[5] then
            else
                R[2] = ENV.type
                do
                    local v1022 = UPVALUES[1]
                    R[3] = v1022[7][v1022[6]]
                end
                R[2] = R[2](R[3])
                R[3] = ENV.type
                R[3] = R[3](R[13])
                R[5] = R[2] ~= R[3]
            end
            if R[5] then
                do
                    local v929 = UPVALUES[3]
                    R[3] = v929[7][v929[6]]
                end
                R[2] = UPVALUES[5].NextNumber
                R[4] = UPVALUES[5]
                R[5] = R[2](R[4])
                R[2] = ENV.type
                do
                    local v1022 = UPVALUES[1]
                    R[4] = v1022[7][v1022[6]]
                end
                R[7] = R[2](R[4])
                R[2] = ENV.type
                R[8] = table.pack(R[2](R[13]))
                R[2] = UPVALUES[2]
                R[4] = UPVALUES[4]
                R[6] = 2
                do
                    local v1000 = R[8]
                    local v1001 = v1000.n
                    v1000.n = 6 + v1001 - 1
                    table.move(v1000, 1, v1001, 6, v1000)
                    table.move(R, 3, 7, 1, v1000)
                    R[2](unpack(v1000, 1, v1000.n))
                end
            else
            end
            return
        end
    end
    constructors[385] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            table.move({...}, 1, 0, 7, R)
            R[7] = table.pack(select(1, ...))
            R[2] = UPVALUES[1]
            R[3] = UPVALUES[1]
            if R[2] then
            else
                R[3] = ENV.debug_mode
                R[1] = 21
            end
            if R[3] then
                R[13] = ENV.warn
                R[5] = "[pistis] crash called, traceback: "
                R[6] = R
                R[7] = 5
                do
                    local v4621 = v_u_3803
                    v_u_3803 = v4621
                end
                do
                    local v4629 = constructors[69](false)
                    setfenv(v4629, ENV)
                    R[2] = v4629
                end
                R[3] = -3205134887748971.0
                R[4] = 0
                R[5] = "[pistis] crash called, traceback: "
                R[2] = ENV.debug
                R[2] = R[2].traceback
                R[2] = R[2]()
                R[2] = R[5] .. R[2]
                R[13](R[2])
                R[1] = 10
                do
                    local v4444 = v_u_3803
                    if v4444 then
                        for v4445 in next, v4444 do
                            if v4444 then
                                local v4446 = v4444[v4445]
                                if v4446 then
                                    v4446[7] = v4446
                                    v4446[3] = R[v4445]
                                    v4446[6] = 3
                                    v4444[v4445] = nil
                                end
                            end
                        end
                    end
                end
            else
                R[9] = {}
                do
                    local v4098 = UPVALUES[2]
                    R[2] = v4098[7][v4098[6]].Heartbeat
                end
                R[2] = R[2].connect
                do
                    local v4098 = UPVALUES[2]
                    R[4] = v4098[7][v4098[6]].Heartbeat
                end
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    v4187[1] = R[9]
                    v4187[2] = UPVALUES[3]
                    v_u_3803 = v4185
                    local v4193 = constructors[584](v4187)
                    setfenv(v4193, ENV)
                    R[5] = v4193
                end
                R[1] = 22
                R[2](R[4], R[5])
                R[2] = UPVALUES[4]
                R[2]()
                do
                    local v4255 = v_u_3803
                    if v4255 then
                        for v4256 in next, v4255 do
                            if v4255 then
                                local v4257 = v4255[v4256]
                                if v4257 then
                                    v4257[7] = v4257
                                    v4257[3] = R[v4256]
                                    v4257[6] = 3
                                    v4255[v4256] = nil
                                end
                            end
                        end
                    end
                end
            end
            return
        end
    end
    constructors[386] = native_102
    constructors[389] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[3] = UPVALUES[1]
            do
                local v4015 = R[3]
                R[3] = v4015
                R[2] = v4015.FireServer
            end
            R[4] = ENV.newproxy
            R[4] = R[4](true)
            R[5] = UPVALUES[2].NextInteger
            R[6] = UPVALUES[2]
            R[5] = R[5](R[6], 1, 1000)
            R[6] = UPVALUES[3]
            R[6] = R[6](16)
            R[7] = {}
            R[15] = UPVALUES[4]
            do
                local v4585 = UPVALUES[6]
                R[8] = v4585[7][v4585[6]]
            end
            R[9] = R[8] % 2
            R[8] = UPVALUES[5]
            R[8] = R[8](R[9], 0)
            R[7][R[15]] = R[8]
            R[2](R[3], R[4], R[5], R[6], R[7])
            return
        end
    end
    constructors[390] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            local v_u_897, v_u_898, v_u_900, v_u_901, v_u_903
            R[8] = {}
            R[4] = UPVALUES[1]
            R[5] = nil
            R[6] = nil
            do
                v_u_898 = {[9] = v_u_900, [5] = v_u_898, [7] = v_u_901, [6] = v_u_903}
                local v1121 = coroutine.wrap(iterate_values)
                v1121(VM, R[4], nil, nil)
                v_u_901 = v1121
            end
            while true do
                do
                    local v1124, v1125, v1126 = v_u_901()
                    if not v1124 then
                        v_u_901 = v_u_898[7]
                        v_u_903 = v_u_898[6]
                        v_u_900 = v_u_898[9]
                        v_u_898 = v_u_898[5]
                        do
                            local v971 = v_u_897
                            if v971 then
                                for v972 in next, v971 do
                                    if v971 then
                                        local v973 = v971[v972]
                                        if v973 then
                                            v973[7] = v973
                                            v973[3] = R[v972]
                                            v973[6] = 3
                                            v971[v972] = nil
                                        end
                                    end
                                end
                            end
                        end
                        return R[8]
                    end
                    R[5] = v1125
                    R[6] = v1126
                end
                R[8][R[6]] = false
            end
        end
    end
    constructors[402] = native_105
    constructors[403] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[5] = UPVALUES[1].KIck
            R[7] = UPVALUES[1]
            return R[5](R[7])
        end
    end
    constructors[414] = native_17
    constructors[416] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[30], R[31], R[32], R[33] = ...
            R[2] = ENV.Random
            R[2] = R[2].new
            R[11] = R[2](R[31])
            do
                local v3830 = UPVALUES[1]
                R[2] = v3830[7][v3830[6]][4]
            end
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = R[2]
                v_u_3803 = v3870
                local v3878 = constructors[390](v3872)
                setfenv(v3878, ENV)
                R[3] = v3878
            end
            R[6] = R[3]()
            do
                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                local v4101 = coroutine.wrap(iterate_values)
                v4101(VM, R[2], nil, nil)
                v_u_3799 = v4101
            end
            while true do
                do
                    local v4705, v4706, v4707 = v_u_3799()
                    if not v4705 then
                        v_u_3799 = v_u_3800[7]
                        v_u_3802 = v_u_3800[6]
                        v_u_3801 = v_u_3800[9]
                        v_u_3800 = v_u_3800[5]
                        break
                    end
                    R[35] = v4706
                    R[36] = v4707
                end
                R[3] = ENV.pcall
                do
                    local v4621 = v_u_3803
                    local v4623 = {}
                    v4623[1] = UPVALUES[2]
                    v4623[2] = R[36]
                    v4623[3] = UPVALUES[3]
                    v4623[4] = UPVALUES[4]
                    v4623[5] = UPVALUES[5]
                    v4623[6] = UPVALUES[6]
                    v4623[7] = UPVALUES[7]
                    v4623[8] = R[6]
                    v_u_3803 = v4621
                    local v4629 = constructors[593](v4623)
                    setfenv(v4629, ENV)
                    R[4] = v4629
                end
                R[3](R[4])
                do
                    local v4586 = v_u_3803
                    local v4588 = v4586 and v4586[36]
                    if v4588 then
                        v4588[7] = v4588
                        v4588[3] = R[36]
                        v4588[6] = 3
                        v4586[36] = nil
                    end
                end
            end
            while true do
                do
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    local v4288 = coroutine.wrap(iterate_values)
                    v4288(VM, R[2], nil, nil)
                    v_u_3799 = v4288
                end
                while true do
                    do
                        local v4367, v4368, v4369 = v_u_3799()
                        if not v4367 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            do
                                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                                local v4288 = coroutine.wrap(iterate_values)
                                v4288(VM, R[6], nil, nil)
                                v_u_3799 = v4288
                            end
                            break
                        end
                        R[4] = v4368
                        R[5] = v4369
                    end
                    R[7] = "rbxassetid://" .. R[5]
                    R[8] = UPVALUES[2]
                    R[38] = R[8](R[7])
                    R[35] = UPVALUES[4]
                    do
                        local v4286 = UPVALUES[5]
                        R[36] = v4286[7][v4286[6]]
                    end
                    R[35] = R[35](R[36], "GetAssetFetchStatus", R[38])
                    R[7] = ENV.Enum
                    R[7] = R[7].AssetFetchStatus
                    R[36] = R[7].None
                    R[34] = UPVALUES[6]
                    R[34] = R[34](R[35], R[36])
                    R[7] = not R[34]
                    if R[7] then
                        R[7] = UPVALUES[7]
                        R[7](R[6], R[5], true)
                    else
                    end
                end
                while true do
                    do
                        local v4367, v4368, v4369 = v_u_3799()
                        if not v4367 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            do
                                local v4286 = UPVALUES[10]
                                R[35] = v4286[7][v4286[6]]
                            end
                            R[3] = R[11].NextNumber
                            R[37] = table.pack(R[3](R[11]))
                            R[34] = UPVALUES[8]
                            R[36] = R[30]
                            do
                                local v4348 = R[37]
                                local v4349 = v4348.n
                                v4348.n = 3 + v4349 - 1
                                table.move(v4348, 1, v4349, 3, v4348)
                                table.move(R, 35, 36, 1, v4348)
                                R[34](unpack(v4348, 1, v4348.n))
                            end
                            R[3] = ENV.task
                            R[3] = R[3].wait
                            R[31] = UPVALUES[11]
                            R[31] = table.pack(R[31](R[32], R[33]))
                            R[3](unpack(R[31], 1, R[31].n))
                            break
                        end
                        R[8] = v4368
                        R[9] = v4369
                    end
                    R[3] = not R[9]
                    if R[3] then
                    else
                        do
                            local v4286 = UPVALUES[9]
                            R[35] = v4286[7][v4286[6]]
                        end
                        R[3] = R[11].NextNumber
                        R[37] = R[3](R[11])
                        R[34] = UPVALUES[8]
                        R[34](R[35], R[30], R[37], 1, R[8])
                    end
                end
            end
        end
    end
    constructors[420] = native_18
    constructors[423] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[4] = ...
            R[18] = nil
            R[1] = nil
            R[6] = nil
            R[11] = {}
            R[3] = R[4][11]
            R[12] = R[4][R[3]]
            R[3] = R[4][14]
            R[13] = R[4][R[3]]
            R[3] = R[4][16]
            R[14] = R[4][R[3]]
            R[3] = R[4][15]
            R[15] = R[4][R[3]]
            do
                local v4739 = R[11]
                table.move(R, 12, 15, 1, v4739)
            end
            R[3] = R[11][4]
            R[23] = #R[3]
            R[20] = 7
            R[21] = 1
            R[22] = 659965060
            while true do
                R[3] = R[20] <= 6
                R[20] = R[21] <= R[23]
                if not R[20] then
                    R[3] = R[4][1]
                    R[3] = R[4][R[3]]
                    R[6] = R[3][4]
                    R[3] = buffer.len
                    R[3] = R[3](R[6])
                    R[3] = R[3] - 16
                    R[21] = R[3] - 20
                    R[3] = 949918509 % R[21]
                    R[1] = 16 + R[3]
                    R[20] = 17
                    R[4] = 16
                    break
                end
                R[27] = R[22] % 4294967296
                R[28] = R[21] % 4294967296
                R[5] = bit32.band(R[27], R[28])
                R[5] = bit32.lshift(R[5], 1)
                R[29] = R[5] % 4294967296
                do
                    local v4492 = R[27]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[7] = bit32.band(61967 * v4497 + bit32.lshift(bit32.band(61967 * v4498 + 12608 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[5] = 4294967294 + R[7]
                do
                    local v4492 = R[29]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[7] = bit32.band(7133 * v4497 + bit32.lshift(bit32.band(7133 * v4498 + 40318 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[31] = bit32.bor(R[28], R[27])
                R[33] = bit32.band(R[31], R[29])
                do
                    local v4709 = R[28]
                    local v4710 = R[33]
                    local v4711 = bit32.band(v4709, 4294967295)
                    local v4712 = bit32.band(v4710, 4294967295)
                    local v4713 = bit32.band(v4711, 65535)
                    local v4714 = bit32.rshift(v4711, 16)
                    local v4715 = bit32.band(v4712, 65535)
                    local v4716 = bit32.rshift(v4712, 16)
                    R[12] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                end
                do
                    local v4492 = R[12]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[8] = bit32.band(31627 * v4497 + bit32.lshift(bit32.band(31627 * v4498 + 28127 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                do
                    local v4492 = R[28]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[12] = bit32.band(65535 * v4497 + bit32.lshift(bit32.band(65535 * v4498 + 65535 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[8] = R[8] + R[12]
                R[7] = R[7] + R[8]
                R[34] = R[5] + R[7]
                R[36] = bit32.bor(R[29], R[28])
                R[3] = bit32.bnot(R[36])
                do
                    local v4710 = R[3]
                    local v4711 = bit32.band(4294967294, 4294967295)
                    local v4712 = bit32.band(v4710, 4294967295)
                    local v4713 = bit32.band(v4711, 65535)
                    local v4714 = bit32.rshift(v4711, 16)
                    local v4715 = bit32.band(v4712, 65535)
                    local v4716 = bit32.rshift(v4712, 16)
                    R[3] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                end
                R[7] = bit32.bor(R[27], R[29])
                R[7] = bit32.bxor(R[27], R[7])
                do
                    local v4492 = R[7]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[5] = bit32.band(58400 * v4497 + bit32.lshift(bit32.band(58400 * v4498 + 25217 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[8] = bit32.bnot(R[28])
                do
                    local v4709 = R[8]
                    local v4710 = R[33]
                    local v4711 = bit32.band(v4709, 4294967295)
                    local v4712 = bit32.band(v4710, 4294967295)
                    local v4713 = bit32.band(v4711, 65535)
                    local v4714 = bit32.rshift(v4711, 16)
                    local v4715 = bit32.band(v4712, 65535)
                    local v4716 = bit32.rshift(v4712, 16)
                    R[12] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                end
                do
                    local v4492 = R[12]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[7] = bit32.band(31627 * v4497 + bit32.lshift(bit32.band(31627 * v4498 + 28127 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[5] = R[5] + R[7]
                R[3] = R[3] + R[5]
                do
                    local v4492 = R[33]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[5] = bit32.band(28063 * v4497 + bit32.lshift(bit32.band(28063 * v4498 + 40736 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[12] = bit32.bxor(R[27], R[29])
                R[8] = bit32.band(R[8], R[12])
                do
                    local v4592 = R[8]
                    local v4594 = bit32.band(v4592, 4294967295)
                    local v4597 = bit32.band(v4594, 65535)
                    local v4598 = bit32.rshift(v4594, 16)
                    R[7] = bit32.band(2 * v4597 + bit32.lshift(bit32.band(2 * v4598 + 0 * v4597, 65535), 16), 4294967295) % 4294967296
                end
                R[12] = bit32.bxor(R[29], R[27])
                R[12] = bit32.band(R[12], R[31])
                do
                    local v4492 = R[12]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[8] = bit32.band(3568 * v4497 + bit32.lshift(bit32.band(3568 * v4498 + 52927 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[7] = R[7] + R[8]
                R[5] = R[5] + R[7]
                R[3] = R[3] + R[5]
                R[3] = R[34] + R[3]
                R[27] = R[3] % 4294967296
                R[5] = bit32.bxor(R[27], 433066891)
                R[5] = bit32.band(R[5], 2147483647)
                R[5] = R[5] + 1684354937
                R[28] = bit32.bnot(R[27])
                R[8] = bit32.band(2147483647, R[28])
                do
                    local v4492 = R[8]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[7] = bit32.band(14201 * v4497 + bit32.lshift(bit32.band(14201 * v4498 + 58469 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[12] = bit32.band(2147483647, R[27])
                do
                    local v4492 = R[12]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[8] = bit32.band(14201 * v4497 + bit32.lshift(bit32.band(14201 * v4498 + 58469 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[7] = R[7] + R[8]
                R[5] = R[5] + R[7]
                R[29] = R[5] % 4294967296
                R[5] = bit32.bxor(R[27], 433066891)
                R[5] = bit32.band(R[5], 2147483647)
                do
                    local v4492 = R[27]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[7] = bit32.band(14196 * v4497 + bit32.lshift(bit32.band(14196 * v4498 + 8265 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[31] = R[5] + R[7]
                R[3] = bit32.bor(433066891, 2147483647)
                R[3] = bit32.band(R[3], R[28])
                do
                    local v4710 = R[3]
                    local v4711 = bit32.band(541669236, 4294967295)
                    local v4712 = bit32.band(v4710, 4294967295)
                    local v4713 = bit32.band(v4711, 65535)
                    local v4714 = bit32.rshift(v4711, 16)
                    local v4715 = bit32.band(v4712, 65535)
                    local v4716 = bit32.rshift(v4712, 16)
                    R[3] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                end
                R[7] = bit32.bor(433066891, R[27])
                R[7] = bit32.bor(R[7], 2147483647)
                do
                    local v4492 = R[7]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[5] = bit32.band(51340 * v4497 + bit32.lshift(bit32.band(51340 * v4498 + 57270 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[3] = R[3] + R[5]
                R[3] = R[31] + R[3]
                R[3] = R[3] % 4294967296
                R[3] = R[29] - R[3]
                do
                    local v4492 = R[3]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[28] = bit32.band(44546 * v4497 + bit32.lshift(bit32.band(44546 * v4498 + 55975 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[3] = bit32.bxor(R[27], 433066891)
                R[29] = bit32.band(R[3], 2147483647)
                R[7] = bit32.band(433066891, R[27])
                R[7] = bit32.bxor(R[7], 433066891)
                do
                    local v4492 = R[7]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[5] = bit32.band(65535 * v4497 + bit32.lshift(bit32.band(65535 * v4498 + 32767 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                do
                    local v4492 = R[5]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[31] = bit32.band(55134 * v4497 + bit32.lshift(bit32.band(55134 * v4498 + 28846 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[5] = bit32.band(433066891, R[27])
                R[5] = bit32.bxor(R[5], 433066891)
                do
                    local v4492 = R[5]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[3] = bit32.band(55134 * v4497 + bit32.lshift(bit32.band(55134 * v4498 + 28846 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[3] = R[31] + R[3]
                R[29] = R[29] + R[3]
                R[8] = bit32.bxor(433066891, R[27])
                R[7] = bit32.band(433066891, R[8])
                do
                    local v4492 = R[7]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[5] = bit32.band(65535 * v4497 + bit32.lshift(bit32.band(65535 * v4498 + 32767 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                do
                    local v4492 = R[5]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[3] = bit32.band(10402 * v4497 + bit32.lshift(bit32.band(10402 * v4498 + 36689 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[8] = bit32.bxor(433066891, R[27])
                R[7] = bit32.band(433066891, R[8])
                do
                    local v4492 = R[7]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[5] = bit32.band(10402 * v4497 + bit32.lshift(bit32.band(10402 * v4498 + 36689 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[31] = R[3] + R[5]
                R[35] = bit32.bxor(433066891, R[27])
                R[3] = bit32.band(433066891, R[35])
                R[5] = bit32.bxor(R[27], 433066891)
                R[5] = bit32.band(R[5], 2147483647)
                do
                    local v4709 = R[3]
                    local v4710 = R[5]
                    local v4711 = bit32.band(v4709, 4294967295)
                    local v4712 = bit32.band(v4710, 4294967295)
                    local v4713 = bit32.band(v4711, 65535)
                    local v4714 = bit32.rshift(v4711, 16)
                    local v4715 = bit32.band(v4712, 65535)
                    local v4716 = bit32.rshift(v4712, 16)
                    R[3] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                end
                do
                    local v4710 = R[3]
                    local v4711 = bit32.band(1890506590, 4294967295)
                    local v4712 = bit32.band(v4710, 4294967295)
                    local v4713 = bit32.band(v4711, 65535)
                    local v4714 = bit32.rshift(v4711, 16)
                    local v4715 = bit32.band(v4712, 65535)
                    local v4716 = bit32.rshift(v4712, 16)
                    R[3] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                end
                R[7] = bit32.bxor(R[27], 433066891)
                R[7] = bit32.band(R[7], 2147483647)
                R[8] = bit32.band(433066891, R[27])
                R[8] = bit32.bxor(R[8], 433066891)
                do
                    local v4709 = R[7]
                    local v4710 = R[8]
                    local v4711 = bit32.band(v4709, 4294967295)
                    local v4712 = bit32.band(v4710, 4294967295)
                    local v4713 = bit32.band(v4711, 65535)
                    local v4714 = bit32.rshift(v4711, 16)
                    local v4715 = bit32.band(v4712, 65535)
                    local v4716 = bit32.rshift(v4712, 16)
                    R[7] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                end
                do
                    local v4492 = R[7]
                    local v4494 = bit32.band(v4492, 4294967295)
                    local v4497 = bit32.band(v4494, 65535)
                    local v4498 = bit32.rshift(v4494, 16)
                    R[5] = bit32.band(10402 * v4497 + bit32.lshift(bit32.band(10402 * v4498 + 36689 * v4497, 65535), 16), 4294967295) % 4294967296
                end
                R[3] = R[3] + R[5]
                R[3] = R[31] + R[3]
                R[3] = R[29] + R[3]
                R[3] = R[28] + R[3]
                R[24] = R[3] % 4294967296
                R[16] = 1
                R[15] = 1 - 1
                R[17] = 4 + 0
                R[12] = table.create(5)
                R[13] = nil
                R[14] = R[18]
                do
                    local v4739 = R[12]
                    table.move(R, 13, 17, 1, v4739)
                end
                R[20] = 6
                R[18] = R[12]
                while true do
                    R[5] = R[18][3]
                    R[7] = R[18][4]
                    R[8] = R[18][5]
                    R[5] = R[5] + R[7]
                    R[7] = R[7] <= 0
                    R[12] = not R[7]
                    R[13] = R[5] >= R[8]
                    R[8] = R[5] <= R[8]
                    if R[7] then
                    else
                        R[13] = R[7]
                    end
                    if R[12] then
                    else
                        R[8] = R[12]
                    end
                    if R[13] then
                        R[8] = R[13]
                    else
                    end
                    R[18][3] = R[5]
                    if not R[8] then
                        R[18] = R[18][2]
                        R[27] = R[22] % 4294967296
                        R[28] = R[21] % 4294967296
                        R[29] = R[24] % 4294967296
                        do
                            local v4631 = R[28]
                            local v4633 = bit32.band(v4631, 4294967295)
                            local v4635 = bit32.band(v4633, 65535)
                            local v4636 = bit32.rshift(v4633, 16)
                            R[5] = bit32.band(v4635 * 54739 + bit32.lshift(bit32.band(v4635 * 9671 + v4636 * 54739, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[5]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[3] = bit32.band(7783 * v4497 + bit32.lshift(bit32.band(7783 * v4498 + 59577 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[7] = R[27] + 583407507
                        do
                            local v4492 = R[7]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[5] = bit32.band(37228 * v4497 + bit32.lshift(bit32.band(37228 * v4498 + 62486 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[8] = R[27] + 583407507
                        R[12] = bit32.band(R[29], 433066891)
                        do
                            local v4709 = R[8]
                            local v4710 = R[12]
                            local v4711 = bit32.band(v4709, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[8] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[8]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[7] = bit32.band(45011 * v4497 + bit32.lshift(bit32.band(45011 * v4498 + 56527 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[5] = R[5] + R[7]
                        R[31] = R[3] + R[5]
                        R[33] = bit32.band(R[29], 433066891)
                        R[35] = R[27] + 583407507
                        do
                            local v4631 = R[28]
                            local v4633 = bit32.band(v4631, 4294967295)
                            local v4635 = bit32.band(v4633, 65535)
                            local v4636 = bit32.rshift(v4633, 16)
                            R[36] = bit32.band(v4635 * 54739 + bit32.lshift(bit32.band(v4635 * 9671 + v4636 * 54739, 65535), 16), 4294967295) % 4294967296
                        end
                        R[3] = bit32.bxor(R[35], R[36])
                        do
                            local v4710 = R[3]
                            local v4711 = bit32.band(390521242, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[3] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        R[3] = R[33] + R[3]
                        R[7] = R[27] + 583407507
                        R[8] = bit32.band(R[29], 433066891)
                        R[8] = bit32.bnot(R[8])
                        do
                            local v4709 = R[7]
                            local v4710 = R[8]
                            local v4711 = bit32.band(v4709, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[7] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[7]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[5] = bit32.band(45011 * v4497 + bit32.lshift(bit32.band(45011 * v4498 + 56527 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[8] = R[27] + 583407507
                        do
                            local v4631 = R[28]
                            local v4633 = bit32.band(v4631, 4294967295)
                            local v4635 = bit32.band(v4633, 65535)
                            local v4636 = bit32.rshift(v4633, 16)
                            R[12] = bit32.band(v4635 * 54739 + bit32.lshift(bit32.band(v4635 * 9671 + v4636 * 54739, 65535), 16), 4294967295) % 4294967296
                        end
                        R[12] = bit32.bnot(R[12])
                        R[8] = bit32.band(R[8], R[12])
                        do
                            local v4492 = R[8]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[7] = bit32.band(15566 * v4497 + bit32.lshift(bit32.band(15566 * v4498 + 53618 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[5] = R[5] + R[7]
                        R[3] = R[3] + R[5]
                        R[3] = R[31] + R[3]
                        R[31] = R[3] % 4294967296
                        R[5] = bit32.band(R[31], 2147483647)
                        R[5] = bit32.bnot(R[5])
                        do
                            local v4492 = R[5]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[34] = bit32.band(36365 * v4497 + bit32.lshift(bit32.band(36365 * v4498 + 41541 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[3] = 2722467341 + R[34]
                        do
                            local v4492 = R[31]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[5] = bit32.band(36366 * v4497 + bit32.lshift(bit32.band(36366 * v4498 + 41541 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[8] = bit32.bnot(2147483647)
                        R[8] = bit32.band(R[31], R[8])
                        do
                            local v4492 = R[8]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[7] = bit32.band(29170 * v4497 + bit32.lshift(bit32.band(29170 * v4498 + 23994 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[5] = R[5] + R[7]
                        R[3] = R[3] + R[5]
                        R[33] = R[3] % 4294967296
                        do
                            local v4631 = R[28]
                            local v4633 = bit32.band(v4631, 4294967295)
                            local v4635 = bit32.band(v4633, 65535)
                            local v4636 = bit32.rshift(v4633, 16)
                            R[5] = bit32.band(v4635 * 54739 + bit32.lshift(bit32.band(v4635 * 9671 + v4636 * 54739, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[5]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[36] = bit32.band(7783 * v4497 + bit32.lshift(bit32.band(7783 * v4498 + 59577 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[5] = R[27] + 583407507
                        do
                            local v4492 = R[5]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[3] = bit32.band(37228 * v4497 + bit32.lshift(bit32.band(37228 * v4498 + 62486 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[7] = R[27] + 583407507
                        R[8] = bit32.band(R[29], 433066891)
                        do
                            local v4709 = R[7]
                            local v4710 = R[8]
                            local v4711 = bit32.band(v4709, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[7] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[7]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[5] = bit32.band(45011 * v4497 + bit32.lshift(bit32.band(45011 * v4498 + 56527 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[37] = R[3] + R[5]
                        R[5] = R[36] + R[37]
                        R[7] = bit32.band(R[29], 433066891)
                        R[12] = R[27] + 583407507
                        do
                            local v4631 = R[28]
                            local v4633 = bit32.band(v4631, 4294967295)
                            local v4635 = bit32.band(v4633, 65535)
                            local v4636 = bit32.rshift(v4633, 16)
                            R[13] = bit32.band(v4635 * 54739 + bit32.lshift(bit32.band(v4635 * 9671 + v4636 * 54739, 65535), 16), 4294967295) % 4294967296
                        end
                        R[12] = bit32.bxor(R[12], R[13])
                        do
                            local v4592 = R[12]
                            local v4594 = bit32.band(v4592, 4294967295)
                            local v4597 = bit32.band(v4594, 65535)
                            local v4598 = bit32.rshift(v4594, 16)
                            R[8] = bit32.band(57754 * v4597 + bit32.lshift(bit32.band(57754 * v4598 + 5958 * v4597, 65535), 16), 4294967295) % 4294967296
                        end
                        R[7] = R[7] + R[8]
                        R[12] = R[27] + 583407507
                        R[13] = bit32.band(R[29], 433066891)
                        R[13] = bit32.bnot(R[13])
                        do
                            local v4709 = R[12]
                            local v4710 = R[13]
                            local v4711 = bit32.band(v4709, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[12] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[12]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[8] = bit32.band(45011 * v4497 + bit32.lshift(bit32.band(45011 * v4498 + 56527 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[13] = R[27] + 583407507
                        do
                            local v4631 = R[28]
                            local v4633 = bit32.band(v4631, 4294967295)
                            local v4635 = bit32.band(v4633, 65535)
                            local v4636 = bit32.rshift(v4633, 16)
                            R[38] = bit32.band(v4635 * 54739 + bit32.lshift(bit32.band(v4635 * 9671 + v4636 * 54739, 65535), 16), 4294967295) % 4294967296
                        end
                        R[38] = bit32.bnot(R[38])
                        R[13] = bit32.band(R[13], R[38])
                        do
                            local v4492 = R[13]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[12] = bit32.band(15566 * v4497 + bit32.lshift(bit32.band(15566 * v4498 + 53618 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[8] = R[8] + R[12]
                        R[7] = R[7] + R[8]
                        R[27] = R[5] + R[7]
                        R[5] = bit32.band(R[27], 2147483647)
                        R[5] = bit32.bnot(R[5])
                        do
                            local v4710 = R[5]
                            local v4711 = bit32.band(4294967295, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[5] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        R[5] = 4275734640 + R[5]
                        R[12] = bit32.bnot(2147483647)
                        do
                            local v4492 = R[12]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[8] = bit32.band(34929 * v4497 + bit32.lshift(bit32.band(34929 * v4498 + 65242 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[7] = 2166716303 + R[8]
                        R[5] = R[5] + R[7]
                        R[5] = R[5] % 4294967296
                        R[5] = R[33] - R[5]
                        do
                            local v4492 = R[5]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[27] = bit32.band(41059 * v4497 + bit32.lshift(bit32.band(41059 * v4498 + 18042 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[8] = bit32.band(R[31], 2147483647)
                        R[8] = bit32.bnot(R[8])
                        do
                            local v4709 = R[31]
                            local v4710 = R[8]
                            local v4711 = bit32.band(v4709, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[8] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[8]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[7] = bit32.band(38894 * v4497 + bit32.lshift(bit32.band(38894 * v4498 + 48096 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[28] = 4134034950 + R[7]
                        do
                            local v4492 = R[31]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[29] = bit32.band(24071 * v4497 + bit32.lshift(bit32.band(24071 * v4498 + 63080 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[7] = bit32.bnot(2147483647)
                        R[8] = bit32.bxor(R[31], 2147483647)
                        R[7] = bit32.band(R[7], R[8])
                        do
                            local v4492 = R[7]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[5] = bit32.band(65535 * v4497 + bit32.lshift(bit32.band(65535 * v4498 + 32767 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[5]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[3] = bit32.band(38894 * v4497 + bit32.lshift(bit32.band(38894 * v4498 + 48096 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[3] = R[29] + R[3]
                        R[28] = R[28] + R[3]
                        R[5] = bit32.band(R[31], 2147483647)
                        R[5] = bit32.bnot(R[5])
                        do
                            local v4492 = R[5]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[3] = bit32.band(62964 * v4497 + bit32.lshift(bit32.band(62964 * v4498 + 45640 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[7] = bit32.band(R[31], 2147483647)
                        R[7] = bit32.bnot(R[7])
                        R[8] = bit32.band(R[31], 2147483647)
                        R[8] = bit32.bnot(R[8])
                        do
                            local v4709 = R[7]
                            local v4710 = R[8]
                            local v4711 = bit32.band(v4709, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[7] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[7]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[5] = bit32.band(38894 * v4497 + bit32.lshift(bit32.band(38894 * v4498 + 48096 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[29] = R[3] + R[5]
                        R[34] = bit32.bnot(2147483647)
                        R[3] = bit32.bxor(R[31], 2147483647)
                        R[3] = bit32.band(R[34], R[3])
                        do
                            local v4710 = R[3]
                            local v4711 = bit32.band(3312990695, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[3] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        R[7] = bit32.bnot(2147483647)
                        R[8] = bit32.bxor(R[31], 2147483647)
                        R[7] = bit32.band(R[7], R[8])
                        do
                            local v4709 = R[31]
                            local v4710 = R[7]
                            local v4711 = bit32.band(v4709, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[7] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[7]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[5] = bit32.band(38894 * v4497 + bit32.lshift(bit32.band(38894 * v4498 + 48096 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[8] = bit32.bnot(2147483647)
                        R[12] = bit32.bxor(R[31], 2147483647)
                        R[8] = bit32.band(R[8], R[12])
                        R[12] = bit32.bor(R[31], 2147483647)
                        do
                            local v4709 = R[8]
                            local v4710 = R[12]
                            local v4711 = bit32.band(v4709, 4294967295)
                            local v4712 = bit32.band(v4710, 4294967295)
                            local v4713 = bit32.band(v4711, 65535)
                            local v4714 = bit32.rshift(v4711, 16)
                            local v4715 = bit32.band(v4712, 65535)
                            local v4716 = bit32.rshift(v4712, 16)
                            R[8] = bit32.band(v4713 * v4715 + bit32.lshift(bit32.band(v4713 * v4716 + v4714 * v4715, 65535), 16), 4294967295) % 4294967296
                        end
                        do
                            local v4492 = R[8]
                            local v4494 = bit32.band(v4492, 4294967295)
                            local v4497 = bit32.band(v4494, 65535)
                            local v4498 = bit32.rshift(v4494, 16)
                            R[7] = bit32.band(26642 * v4497 + bit32.lshift(bit32.band(26642 * v4498 + 17439 * v4497, 65535), 16), 4294967295) % 4294967296
                        end
                        R[5] = R[5] + R[7]
                        R[3] = R[3] + R[5]
                        R[3] = R[29] + R[3]
                        R[3] = R[28] + R[3]
                        R[3] = R[27] + R[3]
                        R[1] = R[3] % 4294967296
                        R[6] = R[21] + 1
                        R[20] = 7
                        R[21] = R[6]
                        R[22] = R[1]
                        break
                    end
                    R[3] = R[11][R[5]]
                    R[5] = R[3][R[21]]
                    R[5] = bit32.bxor(R[5], R[24])
                    R[3][R[21]] = R[5]
                    R[20] = 6
                end
            end
            while true do
                R[8] = R[20] <= 16
                R[3] = bit32.band(R[22], 255)
                R[3] = R[1] + R[3]
                R[3] = R[3] + 1
                R[3] = R[3] % R[21]
                R[2] = R[4] + R[3]
                R[5] = buffer.readi8
                R[5] = R[5](R[6], R[1])
                R[3] = R[5]
                R[5] = buffer.readi16
                R[5] = R[5](R[6], R[2])
                R[10] = R[5]
                R[5] = bit32.bxor(R[22], R[3])
                R[7] = bit32.band(R[10], 255)
                R[7] = bit32.lshift(R[7], 3)
                R[5] = R[5] + R[7]
                R[5] = R[5] + 583407507
                R[5] = bit32.bxor(R[5], R[1])
                R[11] = bit32.band(R[5], 2147483647)
                R[5] = buffer.writeu16
                R[3] = bit32.bxor(R[3], R[10])
                R[3] = bit32.bxor(R[3], R[11])
                R[8] = bit32.band(R[3], 255)
                R[5](R[6], R[1], R[8])
                R[5] = buffer.writei8
                R[3] = bit32.rshift(R[11], 8)
                R[3] = bit32.bxor(R[10], R[3])
                R[3] = bit32.bxor(R[3], R[1])
                R[8] = bit32.band(R[3], 255)
                R[5](R[6], R[2], R[8])
                R[3] = bit32.band(R[11], 63)
                R[3] = R[1] + R[3]
                R[3] = R[3] + 1
                R[3] = R[3] % R[21]
                R[1] = R[4] + R[3]
                R[20] = 17
                R[22] = R[11]
            end
        end
    end
    constructors[429] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[12] = {}
            do
                local v4040 = UPVALUES[1]
                R[3] = v4040[7][v4040[6]]
            end
            R[4] = UPVALUES[2]
            do
                local v4040 = UPVALUES[3]
                R[5] = v4040[7][v4040[6]]
            end
            do
                local v4040 = UPVALUES[4]
                R[6] = v4040[7][v4040[6]]
            end
            do
                local v4040 = UPVALUES[5]
                R[7] = v4040[7][v4040[6]]
            end
            do
                local v4040 = UPVALUES[6]
                R[8] = v4040[7][v4040[6]]
            end
            do
                local v4040 = UPVALUES[7]
                R[9] = v4040[7][v4040[6]]
            end
            do
                local v4040 = UPVALUES[8]
                R[10] = v4040[7][v4040[6]]
            end
            do
                local v3882 = R[12]
                table.move(R, 3, 10, 1, v3882)
            end
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = UPVALUES[9]
                v3872[2] = UPVALUES[10]
                v3872[3] = UPVALUES[11]
                v3872[4] = UPVALUES[12]
                v3872[5] = UPVALUES[13]
                v_u_3803 = v3870
                local v3878 = constructors[345](v3872)
                setfenv(v3878, ENV)
                R[14] = v3878
            end
            R[2] = UPVALUES[14]
            R[3] = nil
            R[4] = nil
            do
                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                local v4101 = coroutine.wrap(iterate_values)
                v4101(VM, R[2], nil, nil)
                v_u_3799 = v4101
            end
            while true do
                do
                    local v4241, v4242, v4243 = v_u_3799()
                    if not v4241 then
                        v_u_3799 = v_u_3800[7]
                        v_u_3802 = v_u_3800[6]
                        v_u_3801 = v_u_3800[9]
                        v_u_3800 = v_u_3800[5]
                        R[2] = UPVALUES[15]
                        R[3] = nil
                        R[4] = nil
                        do
                            v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                            local v4680 = coroutine.wrap(iterate_values)
                            v4680(VM, R[2], nil, nil)
                            v_u_3799 = v4680
                        end
                        break
                    end
                    R[3] = v4242
                    R[4] = v4243
                end
                R[6] = R[14]()
                R[4].Name = R[6]
                R[4].Archivable = true
                R[7] = UPVALUES[10].NextInteger
                R[5] = UPVALUES[11]
                R[10] = table.pack(R[5](R[12]))
                R[8] = UPVALUES[10]
                R[9] = 1
                do
                    local v4105 = R[10]
                    local v4106 = v4105.n
                    v4105.n = 3 + v4106 - 1
                    table.move(v4105, 1, v4106, 3, v4105)
                    table.move(R, 8, 9, 1, v4105)
                    R[7] = table.pack(R[7](unpack(v4105, 1, v4105.n)))
                end
                R[5] = UPVALUES[9]
                R[6] = R[12]
                do
                    local v4096 = R[7]
                    local v4097 = v4096.n
                    v4096.n = 2 + v4097 - 1
                    table.move(v4096, 1, v4097, 2, v4096)
                    table.move(R, 6, 6, 1, v4096)
                    R[5] = R[5](unpack(v4096, 1, v4096.n))
                end
                R[4].Parent = R[5]
            end
            while true do
                do
                    local v4705, v4706, v4707 = v_u_3799()
                    if not v4705 then
                        R[1] = 63
                        v_u_3799 = v_u_3800[7]
                        v_u_3802 = v_u_3800[6]
                        v_u_3801 = v_u_3800[9]
                        v_u_3800 = v_u_3800[5]
                        do
                            local v4444 = v_u_3803
                            if v4444 then
                                for v4445 in next, v4444 do
                                    if v4444 then
                                        local v4446 = v4444[v4445]
                                        if v4446 then
                                            v4446[7] = v4446
                                            v4446[3] = R[v4445]
                                            v4446[6] = 3
                                            v4444[v4445] = nil
                                        end
                                    end
                                end
                            end
                        end
                        return
                    end
                    R[3] = v4706
                    R[4] = v4707
                end
                R[6] = UPVALUES[16]
                R[4].OnClientInvoke = R[6]
            end
        end
    end
    constructors[430] = native_3
    constructors[438] = native_29
    constructors[441] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[34], R[35], R[36], R[37] = ...
            R[2] = ENV.Random
            R[2] = R[2].new
            R[2] = R[2](R[35])
            do
                local v3829 = UPVALUES[2]
                R[3] = v3829[7][v3829[6]].Error
            end
            do
                local v4185 = v_u_3803
                local v4187 = {}
                v4187[1] = UPVALUES[3]
                v4187[2] = UPVALUES[4]
                v4187[3] = R[34]
                v4187[4] = R[2]
                v_u_3803 = v4185
                local v4193 = constructors[299](v4187)
                setfenv(v4193, ENV)
                R[4] = v4193
            end
            R[5] = UPVALUES[1]
            R[5](R[3], R[4])
            while true do
                do
                    local v4585 = UPVALUES[5]
                    R[33] = v4585[7][v4585[6]]
                end
                R[3] = R[2].NextNumber
                R[35] = table.pack(R[3](R[2]))
                R[32] = UPVALUES[3]
                do
                    local v4485 = R[35]
                    local v4486 = v4485.n
                    v4485.n = 3 + v4486 - 1
                    table.move(v4485, 1, v4486, 3, v4485)
                    table.move(R, 33, 34, 1, v4485)
                    R[32](unpack(v4485, 1, v4485.n))
                end
                R[3] = ENV.task
                R[3] = R[3].wait
                R[35] = UPVALUES[6]
                R[35] = table.pack(R[35](R[36], R[37]))
                R[3](unpack(R[35], 1, R[35].n))
            end
        end
    end
    constructors[443] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[20], R[21], R[22], R[23] = ...
            R[1] = ENV.Random
            R[1] = R[1].new
            R[1] = R[1](R[21])
            while true do
                ENV.shared = nil
                R[2] = ENV.shared
                if R[2] then
                    do
                        local v4244 = UPVALUES[2]
                        R[25] = v4244[7][v4244[6]]
                    end
                    R[2] = R[1].NextNumber
                    R[27] = R[2](R[1])
                    R[29] = ENV.shared
                    R[24] = UPVALUES[1]
                    R[24](R[25], R[20], R[27], 1, R[29])
                else
                end
                R[28] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    v_u_3803 = v4185
                end
                do
                    local v4193 = constructors[259](false)
                    setfenv(v4193, ENV)
                    R[29] = v4193
                end
                R[28], R[29] = R[28](R[29])
                if R[28] then
                    do
                        local v4244 = UPVALUES[2]
                        R[25] = v4244[7][v4244[6]]
                    end
                    R[2] = R[1].NextNumber
                    R[27] = R[2](R[1])
                    R[24] = UPVALUES[1]
                    R[24](R[25], R[20], R[27], 2, R[29])
                else
                    R[28] = R[29] ~= "The current thread cannot call 'HttpGetAsync' (lacking capability RobloxScript)"
                    if R[28] then
                        do
                            local v4244 = UPVALUES[2]
                            R[25] = v4244[7][v4244[6]]
                        end
                        R[2] = R[1].NextNumber
                        R[27] = R[2](R[1])
                        R[24] = UPVALUES[1]
                        R[24](R[25], R[20], R[27], 2, R[29])
                    else
                    end
                end
                R[28] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    v4187[1] = UPVALUES[3]
                    v_u_3803 = v4185
                    local v4193 = constructors[568](v4187)
                    setfenv(v4193, ENV)
                    R[29] = v4193
                end
                R[28], R[29] = R[28](R[29])
                if R[28] then
                    do
                        local v4244 = UPVALUES[2]
                        R[25] = v4244[7][v4244[6]]
                    end
                    R[2] = R[1].NextNumber
                    R[27] = R[2](R[1])
                    R[24] = UPVALUES[1]
                    R[24](R[25], R[20], R[27], 3, R[29])
                else
                    R[28] = R[29] ~= "The current thread cannot call 'RequestInternal' (lacking capability RobloxScript)"
                    if R[28] then
                        do
                            local v4244 = UPVALUES[2]
                            R[25] = v4244[7][v4244[6]]
                        end
                        R[2] = R[1].NextNumber
                        R[27] = R[2](R[1])
                        R[24] = UPVALUES[1]
                        R[24](R[25], R[20], R[27], 3, R[29])
                    else
                    end
                end
                do
                    local v4244 = UPVALUES[4]
                    R[25] = v4244[7][v4244[6]]
                end
                R[2] = R[1].NextNumber
                R[27] = table.pack(R[2](R[1]))
                R[24] = UPVALUES[1]
                R[26] = R[20]
                do
                    local v4096 = R[27]
                    local v4097 = v4096.n
                    v4096.n = 3 + v4097 - 1
                    table.move(v4096, 1, v4097, 3, v4096)
                    table.move(R, 25, 26, 1, v4096)
                    R[24](unpack(v4096, 1, v4096.n))
                end
                R[2] = ENV.task
                R[2] = R[2].wait
                R[21] = UPVALUES[5]
                R[21] = table.pack(R[21](R[22], R[23]))
                R[2](unpack(R[21], 1, R[21].n))
            end
        end
    end
    constructors[448] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[2] = UPVALUES[1].Kick
            return R[2]
        end
    end
    constructors[449] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[23], R[24], R[25], R[26] = ...
            R[2] = ENV.Random
            R[2] = R[2].new
            R[19] = R[2](R[24])
            R[10] = 0
            R[2] = ENV.table
            R[4] = R[2].freeze
            R[2] = ENV.game
            R[29] = UPVALUES[2]
            do
                local v4040 = UPVALUES[3]
                R[30] = v4040[7][v4040[6]]
            end
            R[29] = table.pack(R[29](R[30], 6))
            R[28] = UPVALUES[1]
            R[30] = R[29]
            R[29] = R[2]
            do
                local v3844 = R[30]
                local v3845 = v3844.n
                v3844.n = 2 + v3845 - 1
                table.move(v3844, 1, v3845, 2, v3844)
                table.move(R, 29, 29, 1, v3844)
                R[28] = table.pack(R[28](unpack(v3844, 1, v3844.n)))
            end
            R[20] = 489
            R[2] = R[4](unpack(R[28], 1, R[28].n))
            R[28] = UPVALUES[2]
            R[28] = table.pack(R[28](R[2], "__namecall"))
            R[4] = UPVALUES[5]
            R[30] = R[4](unpack(R[28], 1, R[28].n))
            R[29] = UPVALUES[4]
            R[31] = "table"
            R[29] = R[29](R[30], "table")
            R[4] = not R[29]
            if R[4] then
                R[4] = UPVALUES[6]
                do
                    local v4370 = v_u_3803
                    if v4370 then
                        for v4371 in next, v4370 do
                            if v4370 then
                                local v4372 = v4370[v4371]
                                if v4372 then
                                    v4372[7] = v4372
                                    v4372[3] = R[v4371]
                                    v4372[6] = 3
                                    v4370[v4371] = nil
                                end
                            end
                        end
                    end
                end
                return R[4]()
            end
            R[28] = UPVALUES[2]
            R[28] = table.pack(R[28](R[2], "__index"))
            R[5] = UPVALUES[5]
            R[30] = R[5](unpack(R[28], 1, R[28].n))
            R[29] = UPVALUES[4]
            R[20] = 0
            R[31] = "table"
            R[29] = R[29](R[30], "table")
            R[4] = not R[29]
            if R[4] then
                R[4] = UPVALUES[6]
                do
                    local v4370 = v_u_3803
                    if v4370 then
                        for v4371 in next, v4370 do
                            if v4370 then
                                local v4372 = v4370[v4371]
                                if v4372 then
                                    v4372[7] = v4372
                                    v4372[3] = R[v4371]
                                    v4372[6] = 3
                                    v4370[v4371] = nil
                                end
                            end
                        end
                    end
                end
                return R[4]()
            end
            R[28] = UPVALUES[2]
            R[28] = table.pack(R[28](R[2], "__newindex"))
            R[5] = UPVALUES[5]
            R[30] = R[5](unpack(R[28], 1, R[28].n))
            R[29] = UPVALUES[4]
            R[31] = "table"
            R[20] = 468
            R[29] = R[29](R[30], "table")
            R[4] = not R[29]
            if R[4] then
                R[4] = UPVALUES[6]
                do
                    local v4370 = v_u_3803
                    if v4370 then
                        for v4371 in next, v4370 do
                            if v4370 then
                                local v4372 = v4370[v4371]
                                if v4372 then
                                    v4372[7] = v4372
                                    v4372[3] = R[v4371]
                                    v4372[6] = 3
                                    v4370[v4371] = nil
                                end
                            end
                        end
                    end
                end
                return R[4]()
            end
            while true do
                R[10] = 0
                R[4] = ENV.Instance
                R[4] = R[4].new
                R[11] = R[4]("RemoteEvent")
                R[29] = ENV.setmetatable
                R[30] = {}
                R[31] = {}
                do
                    local v4353 = v_u_3803
                    local v4355 = {}
                    do
                        v4353 = v4353 or {}
                        local v4360 = v4353[10]
                        if not v4360 then
                            v4360 = {[7] = R, [6] = 10}
                            v4353[10] = v4360
                        end
                        v4355[1] = v4360
                    end
                    v4355[2] = UPVALUES[7]
                    v4355[3] = UPVALUES[8]
                    v4355[4] = UPVALUES[9]
                    v4355[5] = R[23]
                    v4355[6] = R[19]
                    v4355[7] = UPVALUES[2]
                    v_u_3803 = v4353
                    local v4361 = constructors[368](v4355)
                    setfenv(v4361, ENV)
                    R[5] = v4361
                end
                R[31].__tostring = R[5]
                R[29] = R[29](R[30], R[31])
                R[30] = ENV.pcall
                do
                    local v4353 = v_u_3803
                    local v4355 = {}
                    v4355[1] = R[11]
                    v4355[2] = UPVALUES[10]
                    v4355[3] = UPVALUES[11]
                    v4355[4] = R[29]
                    v4355[5] = UPVALUES[4]
                    v4355[6] = UPVALUES[12]
                    v_u_3803 = v4353
                    local v4361 = constructors[389](v4355)
                    setfenv(v4361, ENV)
                    R[31] = v4361
                end
                R[30], R[31] = R[30](R[31])
                if R[30] then
                else
                    R[30] = R[31] ~= "C stack overflow"
                    if R[30] then
                    else
                        R[30] = R[10] ~= 197
                    end
                end
                do
                    local v4286 = UPVALUES[9]
                    R[5] = v4286[7][v4286[6]]
                end
                R[4] = R[19].NextNumber
                R[7] = R[4](R[19])
                R[4] = UPVALUES[8]
                R[9] = R[10]
                R[4](R[5], R[23], R[7], 3, R[9])
                do
                    local v4293 = v_u_3803
                    local v4295 = v4293 and v4293[11]
                    if v4295 then
                        v4295[7] = v4295
                        v4295[3] = R[11]
                        v4295[6] = 3
                        v4293[11] = nil
                    end
                end
                do
                    local v4293 = v_u_3803
                    local v4295 = v4293 and v4293[29]
                    if v4295 then
                        v4295[7] = v4295
                        v4295[3] = R[29]
                        v4295[6] = 3
                        v4293[29] = nil
                    end
                end
                R[4] = nil
                do
                    local v4353 = v_u_3803
                    local v4355 = {}
                    do
                        v4353 = v4353 or {}
                        local v4360 = v4353[10]
                        if not v4360 then
                            v4360 = {[7] = R, [6] = 10}
                            v4353[10] = v4360
                        end
                        v4355[1] = v4360
                    end
                    do
                        v4353 = v4353 or {}
                        local v4360 = v4353[4]
                        if not v4360 then
                            v4360 = {[7] = R, [6] = 4}
                            v4353[4] = v4360
                        end
                        v4355[2] = v4360
                    end
                    v_u_3803 = v4353
                    local v4361 = constructors[313](v4355)
                    setfenv(v4361, ENV)
                    R[4] = v4361
                end
                R[12] = nil
                do
                    local v4353 = v_u_3803
                    local v4355 = {}
                    do
                        v4353 = v4353 or {}
                        local v4360 = v4353[10]
                        if not v4360 then
                            v4360 = {[7] = R, [6] = 10}
                            v4353[10] = v4360
                        end
                        v4355[1] = v4360
                    end
                    do
                        v4353 = v4353 or {}
                        local v4360 = v4353[12]
                        if not v4360 then
                            v4360 = {[7] = R, [6] = 12}
                            v4353[12] = v4360
                        end
                        v4355[2] = v4360
                    end
                    v_u_3803 = v4353
                    local v4361 = constructors[179](v4355)
                    setfenv(v4361, ENV)
                    R[12] = v4361
                end
                do
                    local v4353 = v_u_3803
                    local v4355 = {}
                    do
                        v4353 = v4353 or {}
                        local v4360 = v4353[10]
                        if not v4360 then
                            v4360 = {[7] = R, [6] = 10}
                            v4353[10] = v4360
                        end
                        v4355[1] = v4360
                    end
                    do
                        v4353 = v4353 or {}
                        local v4360 = v4353[12]
                        if not v4360 then
                            v4360 = {[7] = R, [6] = 12}
                            v4353[12] = v4360
                        end
                        v4355[2] = v4360
                    end
                    v_u_3803 = v4353
                    local v4361 = constructors[180](v4355)
                    setfenv(v4361, ENV)
                    R[13] = v4361
                end
                R[10] = 0
                R[5] = ENV.pcall
                R[5](R[4])
                R[9] = UPVALUES[4]
                R[9] = R[9](R[10], 19992)
                R[5] = not R[9]
                if R[5] then
                    do
                        local v4286 = UPVALUES[9]
                        R[6] = v4286[7][v4286[6]]
                    end
                    R[5] = R[19].NextNumber
                    R[8] = R[5](R[19])
                    R[5] = UPVALUES[8]
                    R[5](R[6], R[23], R[8], 4, R[10])
                else
                end
                R[10] = 0
                R[5] = ENV.pcall
                R[5](R[12])
                R[9] = UPVALUES[4]
                R[9] = R[9](R[10], 19992)
                R[5] = not R[9]
                if R[5] then
                    do
                        local v4286 = UPVALUES[9]
                        R[6] = v4286[7][v4286[6]]
                    end
                    R[5] = R[19].NextNumber
                    R[8] = R[5](R[19])
                    R[5] = UPVALUES[8]
                    R[5](R[6], R[23], R[8], 5, R[10])
                else
                end
                R[10] = 0
                R[5] = ENV.pcall
                R[5](R[13])
                R[9] = UPVALUES[4]
                R[9] = R[9](R[10], 19992)
                R[5] = not R[9]
                if R[5] then
                    do
                        local v4286 = UPVALUES[9]
                        R[6] = v4286[7][v4286[6]]
                    end
                    R[5] = R[19].NextNumber
                    R[8] = R[5](R[19])
                    R[5] = UPVALUES[8]
                    R[5](R[6], R[23], R[8], 6, R[10])
                else
                end
                do
                    local v4293 = v_u_3803
                    local v4295 = v4293 and v4293[4]
                    if v4295 then
                        v4295[7] = v4295
                        v4295[3] = R[4]
                        v4295[6] = 3
                        v4293[4] = nil
                    end
                end
                do
                    local v4293 = v_u_3803
                    local v4295 = v4293 and v4293[12]
                    if v4295 then
                        v4295[7] = v4295
                        v4295[3] = R[12]
                        v4295[6] = 3
                        v4293[12] = nil
                    end
                end
                R[4] = ENV.getmetatable
                R[5] = ENV.game
                R[4] = R[4](R[5])
                if R[4] == "The metatable is locked" then
                else
                    do
                        local v4286 = UPVALUES[9]
                        R[5] = v4286[7][v4286[6]]
                    end
                    R[4] = R[19].NextNumber
                    R[7] = R[4](R[19])
                    R[4] = ENV.tostring
                    R[6] = ENV.getmetatable
                    R[8] = ENV.game
                    R[6] = table.pack(R[6](R[8]))
                    R[9] = table.pack(R[4](unpack(R[6], 1, R[6].n)))
                    R[4] = UPVALUES[8]
                    R[8] = 7
                    R[6] = R[23]
                    do
                        local v4348 = R[9]
                        local v4349 = v4348.n
                        v4348.n = 5 + v4349 - 1
                        table.move(v4348, 1, v4349, 5, v4348)
                        table.move(R, 5, 8, 1, v4348)
                        R[4](unpack(v4348, 1, v4348.n))
                    end
                end
                do
                    local v4286 = UPVALUES[13]
                    R[28] = v4286[7][v4286[6]]
                end
                R[31] = ENV.game
                do
                    local v4373 = UPVALUES[3]
                    R[32] = v4373[7][v4373[6]][6]
                end
                R[30] = UPVALUES[1]
                R[30] = table.pack(R[30](R[31], R[32]))
                R[29] = R[2]
                do
                    local v4348 = R[30]
                    local v4349 = v4348.n
                    v4348.n = 2 + v4349 - 1
                    table.move(v4348, 1, v4349, 2, v4348)
                    table.move(R, 29, 29, 1, v4348)
                    R[28] = R[28](unpack(v4348, 1, v4348.n))
                end
                R[4] = not R[28]
                if R[4] then
                    do
                        local v4286 = UPVALUES[9]
                        R[5] = v4286[7][v4286[6]]
                    end
                    R[4] = R[19].NextNumber
                    R[7] = R[4](R[19])
                    R[4] = UPVALUES[8]
                    R[4](R[5], R[23], R[7], 8)
                else
                end
                do
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    local v4288 = coroutine.wrap(iterate_values)
                    v4288(VM, R[2], nil, nil)
                    v_u_3799 = v4288
                end
                while true do
                    do
                        local v4367, v4368, v4369 = v_u_3799()
                        if not v4367 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            do
                                local v4286 = UPVALUES[14]
                                R[22] = v4286[7][v4286[6]]
                            end
                            R[4] = R[19].NextNumber
                            R[24] = table.pack(R[4](R[19]))
                            R[21] = UPVALUES[8]
                            do
                                local v4348 = R[24]
                                local v4349 = v4348.n
                                v4348.n = 3 + v4349 - 1
                                table.move(v4348, 1, v4349, 3, v4348)
                                table.move(R, 22, 23, 1, v4348)
                                R[21](unpack(v4348, 1, v4348.n))
                            end
                            R[4] = ENV.task
                            R[4] = R[4].wait
                            R[24] = UPVALUES[15]
                            R[24] = table.pack(R[24](R[25], R[26]))
                            R[4](unpack(R[24], 1, R[24].n))
                            break
                        end
                        R[8] = v4368
                        R[9] = v4369
                    end
                    R[29] = UPVALUES[2]
                    R[29] = R[29](R[9], 2)
                    R[28] = UPVALUES[4]
                    R[28] = R[28](R[29], "[C]")
                    R[4] = not R[28]
                    if R[4] then
                        do
                            local v4286 = UPVALUES[9]
                            R[12] = v4286[7][v4286[6]]
                        end
                        R[4] = R[19].NextNumber
                        R[14] = R[4](R[19])
                        R[28] = UPVALUES[2]
                        R[28] = table.pack(R[28](R[9], 2))
                        R[11] = UPVALUES[8]
                        R[15] = 9
                        R[13] = R[23]
                        R[16] = R[8]
                        do
                            local v4348 = R[28]
                            local v4349 = v4348.n
                            v4348.n = 6 + v4349 - 1
                            table.move(v4348, 1, v4349, 6, v4348)
                            table.move(R, 12, 16, 1, v4348)
                            R[11](unpack(v4348, 1, v4348.n))
                        end
                    else
                    end
                    R[28] = UPVALUES[2]
                    R[28] = R[28](R[9], 3)
                    R[4] = UPVALUES[4]
                    R[29] = R[28]
                    R[28] = R[4]
                    R[28] = R[28](R[29], -1.0)
                    R[4] = not R[28]
                    if R[4] then
                        do
                            local v4286 = UPVALUES[9]
                            R[12] = v4286[7][v4286[6]]
                        end
                        R[5] = R[19].NextNumber
                        R[14] = R[5](R[19])
                        R[28] = UPVALUES[2]
                        R[28] = table.pack(R[28](R[9], 3))
                        R[11] = UPVALUES[8]
                        R[15] = 10
                        R[13] = R[23]
                        R[16] = R[8]
                        do
                            local v4348 = R[28]
                            local v4349 = v4348.n
                            v4348.n = 6 + v4349 - 1
                            table.move(v4348, 1, v4349, 6, v4348)
                            table.move(R, 12, 16, 1, v4348)
                            R[11](unpack(v4348, 1, v4348.n))
                        end
                    else
                    end
                    R[28] = UPVALUES[2]
                    R[28] = R[28](R[9], 4)
                    R[4] = UPVALUES[4]
                    R[29] = R[28]
                    R[28] = R[4]
                    R[28] = R[28](R[29], "")
                    R[4] = not R[28]
                    if R[4] then
                        do
                            local v4286 = UPVALUES[9]
                            R[12] = v4286[7][v4286[6]]
                        end
                        R[4] = R[19].NextNumber
                        R[14] = R[4](R[19])
                        R[28] = UPVALUES[2]
                        R[28] = table.pack(R[28](R[9], 4))
                        R[11] = UPVALUES[8]
                        R[15] = 11
                        R[13] = R[23]
                        R[16] = R[8]
                        do
                            local v4348 = R[28]
                            local v4349 = v4348.n
                            v4348.n = 6 + v4349 - 1
                            table.move(v4348, 1, v4349, 6, v4348)
                            table.move(R, 12, 16, 1, v4348)
                            R[11](unpack(v4348, 1, v4348.n))
                        end
                    else
                    end
                    R[28] = UPVALUES[2]
                    R[28] = R[28](R[9], 5)
                    R[4] = UPVALUES[4]
                    R[29] = R[28]
                    R[28] = R[4]
                    R[28] = R[28](R[29], 0)
                    R[4] = not R[28]
                    if R[4] then
                        do
                            local v4286 = UPVALUES[9]
                            R[12] = v4286[7][v4286[6]]
                        end
                        R[4] = R[19].NextNumber
                        R[14] = R[4](R[19])
                        R[28] = UPVALUES[2]
                        R[28] = table.pack(R[28](R[9], 5))
                        R[11] = UPVALUES[8]
                        R[15] = 12
                        R[13] = R[23]
                        R[16] = R[8]
                        do
                            local v4348 = R[28]
                            local v4349 = v4348.n
                            v4348.n = 6 + v4349 - 1
                            table.move(v4348, 1, v4349, 6, v4348)
                            table.move(R, 12, 16, 1, v4348)
                            R[11](unpack(v4348, 1, v4348.n))
                        end
                    else
                    end
                    R[28] = UPVALUES[2]
                    R[28] = R[28](R[9], 6)
                    R[4] = UPVALUES[4]
                    R[29] = R[28]
                    R[28] = R[4]
                    R[28] = R[28](R[29], true)
                    R[4] = not R[28]
                    if R[4] then
                        do
                            local v4286 = UPVALUES[9]
                            R[12] = v4286[7][v4286[6]]
                        end
                        R[4] = R[19].NextNumber
                        R[14] = R[4](R[19])
                        R[28] = UPVALUES[2]
                        R[28] = table.pack(R[28](R[9], 6))
                        R[11] = UPVALUES[8]
                        R[15] = 13
                        R[13] = R[23]
                        R[16] = R[8]
                        do
                            local v4348 = R[28]
                            local v4349 = v4348.n
                            v4348.n = 6 + v4349 - 1
                            table.move(v4348, 1, v4349, 6, v4348)
                            table.move(R, 12, 16, 1, v4348)
                            R[11](unpack(v4348, 1, v4348.n))
                        end
                    else
                    end
                    R[28] = UPVALUES[2]
                    R[28] = R[28](R[9], 7)
                    R[4] = UPVALUES[4]
                    R[29] = R[28]
                    R[28] = R[4]
                    R[28] = R[28](R[29], "C")
                    R[4] = not R[28]
                    if R[4] then
                        do
                            local v4286 = UPVALUES[9]
                            R[12] = v4286[7][v4286[6]]
                        end
                        R[4] = R[19].NextNumber
                        R[14] = R[4](R[19])
                        R[28] = UPVALUES[2]
                        R[28] = table.pack(R[28](R[9], 7))
                        R[11] = UPVALUES[8]
                        R[15] = 14
                        R[13] = R[23]
                        R[16] = R[8]
                        do
                            local v4348 = R[28]
                            local v4349 = v4348.n
                            v4348.n = 6 + v4349 - 1
                            table.move(v4348, 1, v4349, 6, v4348)
                            table.move(R, 12, 16, 1, v4348)
                            R[11](unpack(v4348, 1, v4348.n))
                        end
                    else
                    end
                    R[4] = ENV.string
                    R[4] = R[4].match
                    R[28] = UPVALUES[2]
                    R[28] = R[28](R[9], 9)
                    R[29] = R[28]
                    R[28] = R[4]
                    R[28] = R[28](R[29], "^0x[0-9a-f]+$")
                    R[4] = UPVALUES[4]
                    R[29] = R[28]
                    R[28] = R[4]
                    R[28] = R[28](R[29], nil)
                    if R[28] then
                        do
                            local v4286 = UPVALUES[9]
                            R[12] = v4286[7][v4286[6]]
                        end
                        R[4] = R[19].NextNumber
                        R[14] = R[4](R[19])
                        R[28] = UPVALUES[2]
                        R[28] = table.pack(R[28](R[9], 9))
                        R[11] = UPVALUES[8]
                        R[15] = 15
                        R[13] = R[23]
                        R[16] = R[8]
                        do
                            local v4348 = R[28]
                            local v4349 = v4348.n
                            v4348.n = 6 + v4349 - 1
                            table.move(v4348, 1, v4349, 6, v4348)
                            table.move(R, 12, 16, 1, v4348)
                            R[11](unpack(v4348, 1, v4348.n))
                        end
                    else
                    end
                end
            end
        end
    end
    constructors[450] = native_85
    constructors[451] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[5] = ENV.game
            R[5] = R[5].Kick
            R[7] = ENV.game
            return R[5](R[7])
        end
    end
    constructors[454] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[36], R[37] = ...
            R[35] = UPVALUES[1]
            R[35] = R[35](R[36], R[37])
            R[1] = R[35]
            if R[35] then
                return R[36]
            end
            R[34] = UPVALUES[2].NextNumber
            R[35] = UPVALUES[2]
            return R[34](unpack(R, 34 + 1, 37))
        end
    end
    constructors[455] = native_115
    constructors[456] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[32], R[33] = ...
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = UPVALUES[2]
                v3872[2] = UPVALUES[3]
                v3872[3] = R[33]
                v3872[4] = UPVALUES[4]
                v3872[5] = R[32]
                v3872[6] = UPVALUES[5]
                v3872[7] = UPVALUES[6]
                v3872[8] = UPVALUES[7]
                v3872[9] = UPVALUES[8]
                v_u_3803 = v3870
                local v3878 = constructors[580](v3872)
                setfenv(v3878, ENV)
                R[1] = v3878
            end
            R[2] = UPVALUES[1]
            R[2](R[1])
            do
                local v3991 = v_u_3803
                if v3991 then
                    for v3992 in next, v3991 do
                        if v3991 then
                            local v3993 = v3991[v3992]
                            if v3993 then
                                v3993[7] = v3993
                                v3993[3] = R[v3992]
                                v3993[6] = 3
                                v3991[v3992] = nil
                            end
                        end
                    end
                end
            end
            return
        end
    end
    constructors[464] = native_45
    constructors[467] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_897
            R[21] = ...
            R[17] = ENV.pcall
            do
                R[18] = UPVALUES[1]
                local v1161 = UPVALUES[2]
                R[19] = v1161[7][v1161[6]]
            end
            R[17](R[18], R[19], "AddItem", R[21], 0)
            R[19] = ENV.pcall
            R[20] = UPVALUES[1]
            R[19](R[20], R[21], "Destroy")
            R[19] = ENV.pcall
            R[20] = UPVALUES[1]
            R[22] = "Remove"
            R[19](R[20], R[21], "Remove")
            R[1] = ENV.pcall
            do
                local v1008 = v_u_897
                local v1010 = {}
                v1010[1] = R[21]
                v_u_897 = v1008
                local v1016 = constructors[203](v1010)
                setfenv(v1016, ENV)
                R[3] = v1016
            end
            R[1](R[3])
            do
                local v974 = v_u_897
                if v974 then
                    for v975 in next, v974 do
                        if v974 then
                            local v976 = v974[v975]
                            if v976 then
                                v976[7] = v976
                                v976[3] = R[v975]
                                v976[6] = 3
                                v974[v975] = nil
                            end
                        end
                    end
                end
            end
            return
        end
    end
    constructors[473] = native_107
    constructors[474] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[13] = 2
            while true do
                R[2] = UPVALUES[1]
                R[6] = R[2](R[13])
                R[5] = UPVALUES[2]
                R[5] = R[5](R[6], 1)
                R[9] = R[5]
                R[2] = not R[5]
                if R[2] then
                    return false
                end
                R[2] = UPVALUES[1]
                R[3] = R[2](R[5])
                R[5] = UPVALUES[2]
                R[5] = table.pack(R[5](R[6], 3))
                R[2] = UPVALUES[3]
                R[4] = 3
                do
                    local v3887 = R[5]
                    local v3888 = v3887.n
                    v3887.n = 3 + v3888 - 1
                    table.move(v3887, 1, v3888, 3, v3887)
                    table.move(R, 3, 4, 1, v3887)
                    R[2](unpack(v3887, 1, v3887.n))
                end
                do
                    local v4040 = UPVALUES[4]
                    R[4] = v4040[7][v4040[6]]
                end
                R[4] = R[4](R[3], R[6])
                R[2] = not R[4]
                if R[2] then
                    return true
                end
                R[5] = UPVALUES[2]
                R[5] = table.pack(R[5](R[6], 8))
                R[3] = UPVALUES[5]
                R[4] = UPVALUES[6]
                do
                    local v3887 = R[5]
                    local v3888 = v3887.n
                    v3887.n = 2 + v3888 - 1
                    table.move(v3887, 1, v3888, 2, v3887)
                    table.move(R, 4, 4, 1, v3887)
                    R[3] = R[3](unpack(v3887, 1, v3887.n))
                end
                R[2] = not R[3]
                if R[2] then
                    return true
                end
                R[13] = R[13] + 1
                if not R[9] then
                    return false
                end
            end
        end
    end
    constructors[482] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[34] = ...
            do
                local v4040 = UPVALUES[1]
                R[1] = v4040[7][v4040[6]]
            end
            R[1] = R[1] + 1
            do
                local v3836 = UPVALUES[1]
                v3836[7][v3836[6]] = R[1]
            end
            do
                local v4040 = UPVALUES[1]
                R[1] = v4040[7][v4040[6]]
            end
            R[1] = R[1] % 3
            R[1] = R[1] == 0
            if R[1] then
                R[2] = ENV.game
                R[2] = R[2].FindFirstChildWhichIsA
                R[4] = ENV.game
                return R[2](R[4], R[34])
            end
            do
                local v4244 = UPVALUES[1]
                R[1] = v4244[7][v4244[6]]
            end
            R[1] = R[1] % 4
            if R[1] == 0 then
                R[1] = ENV.game
                R[1] = R[1].FindFirstChildOfClass
            else
                do
                    local v4244 = UPVALUES[1]
                    R[1] = v4244[7][v4244[6]]
                end
                R[1] = R[1] % 2
                if R[1] == 0 then
                    R[1] = ENV.game
                    R[1] = R[1].service
                else
                    R[1] = ENV.game
                    R[1] = R[1].GetService
                end
            end
            R[2] = ENV.game
            return R[1](R[2], R[34])
        end
    end
    constructors[484] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[23], R[24], R[25], R[26] = ...
            R[1] = ENV.Random
            R[1] = R[1].new
            R[6] = R[1](R[24])
            do
                local v3830 = UPVALUES[1]
                R[1] = v3830[7][v3830[6]][3]
            end
            do
                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                local v3969 = coroutine.wrap(iterate_values)
                v3969(VM, R[1], nil, nil)
                v_u_3799 = v3969
            end
            while true do
                do
                    local v4241, v4242, v4243 = v_u_3799()
                    if not v4241 then
                        v_u_3799 = v_u_3800[7]
                        v_u_3802 = v_u_3800[6]
                        v_u_3801 = v_u_3800[9]
                        v_u_3800 = v_u_3800[5]
                        break
                    end
                    R[3] = v4242
                    R[4] = v4243
                end
                R[27] = UPVALUES[3]
                do
                    local v4244 = UPVALUES[4]
                    R[28] = v4244[7][v4244[6]]
                end
                R[27] = R[27](R[28], "GetAssetFetchStatusChangedSignal", R[4])
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    v4187[1] = UPVALUES[5]
                    v4187[2] = UPVALUES[6]
                    v4187[3] = UPVALUES[7]
                    v4187[4] = R[23]
                    v4187[5] = R[6]
                    v4187[6] = R[4]
                    v_u_3803 = v4185
                    local v4193 = constructors[526](v4187)
                    setfenv(v4193, ENV)
                    R[5] = v4193
                end
                R[7] = UPVALUES[2]
                R[7](R[27], R[5])
                do
                    local v4089 = v_u_3803
                    local v4091 = v4089 and v4089[4]
                    if v4091 then
                        v4091[7] = v4091
                        v4091[3] = R[4]
                        v4091[6] = 3
                        v4089[4] = nil
                    end
                end
            end
            while true do
                do
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    local v4288 = coroutine.wrap(iterate_values)
                    v4288(VM, R[1], nil, nil)
                    v_u_3799 = v4288
                end
                while true do
                    do
                        local v4367, v4368, v4369 = v_u_3799()
                        if not v4367 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            do
                                local v4286 = UPVALUES[8]
                                R[22] = v4286[7][v4286[6]]
                            end
                            R[2] = R[6].NextNumber
                            R[24] = table.pack(R[2](R[6]))
                            R[21] = UPVALUES[6]
                            do
                                local v4348 = R[24]
                                local v4349 = v4348.n
                                v4348.n = 3 + v4349 - 1
                                table.move(v4348, 1, v4349, 3, v4348)
                                table.move(R, 22, 23, 1, v4348)
                                R[21](unpack(v4348, 1, v4348.n))
                            end
                            R[2] = ENV.task
                            R[2] = R[2].wait
                            R[24] = UPVALUES[9]
                            R[24] = table.pack(R[24](R[25], R[26]))
                            R[2](unpack(R[24], 1, R[24].n))
                            break
                        end
                        R[28] = v4368
                        R[29] = v4369
                    end
                    R[2] = UPVALUES[3]
                    do
                        local v4286 = UPVALUES[4]
                        R[3] = v4286[7][v4286[6]]
                    end
                    R[2](R[3], "Preload", R[29])
                end
            end
        end
    end
    constructors[485] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_897
            R[13] = ...
            R[14] = table.pack(select(2, ...))
            R[2] = {}
            do
                local v1165 = R[2]
                local v1167 = R[14]
                table.move(R, 15, 14, 1, v1165)
                table.move(v1167, 1, v1167.n, 1, v1165)
            end
            R[5] = nil
            R[14] = ENV.setmetatable
            R[15] = {}
            R[16] = {}
            do
                local v1082 = v_u_897
                local v1084 = {}
                v1084[1] = R[13]
                v1084[2] = R[2]
                do
                    v1082 = v1082 or {}
                    local v1089 = v1082[5]
                    if not v1089 then
                        v1089 = {[7] = R, [6] = 5}
                        v1082[5] = v1089
                    end
                    v1084[3] = v1089
                end
                v_u_897 = v1082
                local v1090 = constructors[144](v1084)
                setfenv(v1090, ENV)
                R[6] = v1090
            end
            R[16].__tostring = R[6]
            R[16].__metatable = false
            R[14] = R[14](R[15], R[16])
            R[4] = ENV.pcall
            R[15] = ENV.tostring
            R[16] = R[14]
            R[14], R[15] = R[4](R[15], R[14])
            if R[14] then
                R[15] = R[5]
            else
            end
            do
                local v1002 = v_u_897
                if v1002 then
                    for v1003 in next, v1002 do
                        if v1002 then
                            local v1004 = v1002[v1003]
                            if v1004 then
                                v1004[7] = v1004
                                v1004[3] = R[v1003]
                                v1004[6] = 3
                                v1002[v1003] = nil
                            end
                        end
                    end
                end
            end
            return R[14], R[15]
        end
    end
    constructors[488] = function(UPVALUES)
        return function(...)
            getfenv()
            UPVALUES[1].Character = nil
            return
        end
    end
    constructors[497] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[14], R[15], R[16], R[17] = ...
            R[2] = ENV.Random
            R[2] = R[2].new
            R[6] = R[2](R[15])
            R[2] = ENV.table
            R[2] = R[2].freeze
            R[4] = {}
            do
                local v3870 = v_u_3803
                v_u_3803 = v3870
            end
            do
                local v3878 = constructors[402](false)
                setfenv(v3878, ENV)
                R[8] = v3878
            end
            R[4].Detected = R[8]
            do
                local v3870 = v_u_3803
                v_u_3803 = v3870
            end
            do
                local v3878 = constructors[232](false)
                setfenv(v3878, ENV)
                R[8] = v3878
            end
            R[4].Kill = R[8]
            do
                local v3870 = v_u_3803
                v_u_3803 = v3870
            end
            do
                local v3878 = constructors[430](false)
                setfenv(v3878, ENV)
                R[8] = v3878
            end
            R[4].RLocked = R[8]
            R[20] = {}
            do
                local v3870 = v_u_3803
                v_u_3803 = v3870
            end
            do
                local v3878 = constructors[200](false)
                setfenv(v3878, ENV)
                R[22] = v3878
            end
            R[21] = "kick"
            do
                local v3882 = R[20]
                table.move(R, 21, 22, 1, v3882)
            end
            R[4].indexInstance = R[20]
            R[20] = {}
            do
                local v3870 = v_u_3803
                v_u_3803 = v3870
            end
            do
                local v3878 = constructors[464](false)
                setfenv(v3878, ENV)
                R[22] = v3878
            end
            R[21] = "kick"
            do
                local v4261 = R[20]
                table.move(R, 21, 22, 1, v4261)
            end
            R[4].namecallInstance = R[20]
            R[20] = {}
            do
                local v4185 = v_u_3803
                v_u_3803 = v4185
            end
            do
                local v4193 = constructors[549](false)
                setfenv(v4193, ENV)
                R[22] = v4193
            end
            R[21] = "kick"
            do
                local v4261 = R[20]
                table.move(R, 21, 22, 1, v4261)
            end
            R[4].tvk = R[20]
            R[7] = R[2](R[4])
            R[2] = UPVALUES[1]
            do
                local v4244 = UPVALUES[2]
                R[20] = v4244[7][v4244[6]]
            end
            R[19] = R[2]
            R[19] = R[19](R[20], "FindFirstChild", "MainEvent")
            R[2] = R[19]
            R[18] = UPVALUES[3]
            R[19] = R[2]
            R[18] = R[18](R[19], nil)
            if R[18] then
                R[4] = ENV.Instance
                R[4] = R[4].new
                R[2] = R[4]("RemoteEvent")
                R[2].Name = "MainEvent"
                do
                    local v4585 = UPVALUES[2]
                    R[8] = v4585[7][v4585[6]]
                end
                R[2].Parent = R[8]
            else
            end
            R[4] = UPVALUES[4]
            R[4] = R[4](16)
            do
                local v4353 = v_u_3803
                local v4355 = {}
                do
                    v4353 = v4353 or {}
                    local v4360 = v4353[2]
                    if not v4360 then
                        v4360 = {[7] = R, [6] = 2}
                        v4353[2] = v4360
                    end
                    v4355[1] = v4360
                end
                v4355[2] = R[4]
                v_u_3803 = v4353
                local v4361 = constructors[169](v4355)
                setfenv(v4361, ENV)
                R[8] = v4361
            end
            R[10] = UPVALUES[5]
            R[10](R[8])
            while true do
                R[20] = ENV.select
                do
                    local v4353 = v_u_3803
                    local v4355 = {}
                    do
                        v4353 = v4353 or {}
                        local v4360 = v4353[2]
                        if not v4360 then
                            v4360 = {[7] = R, [6] = 2}
                            v4353[2] = v4360
                        end
                        v4355[1] = v4360
                    end
                    v_u_3803 = v4353
                    local v4361 = constructors[287](v4355)
                    setfenv(v4361, ENV)
                    R[8] = v4361
                end
                R[10] = UPVALUES[5]
                R[22] = table.pack(R[10](R[8]))
                R[21] = 2
                do
                    local v4348 = R[22]
                    local v4349 = v4348.n
                    v4348.n = 2 + v4349 - 1
                    table.move(v4348, 1, v4349, 2, v4348)
                    table.move(R, 21, 21, 1, v4348)
                    R[20] = R[20](unpack(v4348, 1, v4348.n))
                end
                R[19] = UPVALUES[3]
                R[19] = R[19](R[20], R[4])
                R[8] = not R[19]
                if R[8] then
                    do
                        local v4286 = UPVALUES[7]
                        R[19] = v4286[7][v4286[6]]
                    end
                    R[8] = R[6].NextNumber
                    R[21] = R[8](R[6])
                    R[18] = UPVALUES[6]
                    R[18](R[19], R[14], R[21], 1)
                else
                end
                do
                    local v4286 = UPVALUES[8]
                    R[18] = v4286[7][v4286[6]]
                end
                R[19] = ENV.select
                do
                    local v4353 = v_u_3803
                    local v4355 = {}
                    v4355[1] = R[7]
                    v_u_3803 = v4353
                    local v4361 = constructors[519](v4355)
                    setfenv(v4361, ENV)
                    R[8] = v4361
                end
                R[10] = UPVALUES[5]
                R[21] = table.pack(R[10](R[8]))
                R[20] = 2
                do
                    local v4348 = R[21]
                    local v4349 = v4348.n
                    v4348.n = 2 + v4349 - 1
                    table.move(v4348, 1, v4349, 2, v4348)
                    table.move(R, 20, 20, 1, v4348)
                    R[19] = R[19](unpack(v4348, 1, v4348.n))
                end
                R[20] = {}
                R[21] = "Detected"
                R[22] = "crash"
                R[23] = "Tamper Protection 0x7D2B"
                do
                    local v4478 = R[20]
                    table.move(R, 21, 23, 1, v4478)
                end
                R[18] = R[18](R[19], R[20])
                R[8] = not R[18]
                if R[8] then
                    do
                        local v4286 = UPVALUES[7]
                        R[19] = v4286[7][v4286[6]]
                    end
                    R[8] = R[6].NextNumber
                    R[21] = R[8](R[6])
                    R[18] = UPVALUES[6]
                    R[18](R[19], R[14], R[21], 2)
                else
                    do
                        local v4286 = UPVALUES[8]
                        R[18] = v4286[7][v4286[6]]
                    end
                    R[19] = ENV.select
                    do
                        local v4353 = v_u_3803
                        local v4355 = {}
                        v4355[1] = R[7]
                        v_u_3803 = v4353
                        local v4361 = constructors[265](v4355)
                        setfenv(v4361, ENV)
                        R[10] = v4361
                    end
                    R[11] = UPVALUES[5]
                    R[21] = table.pack(R[11](R[10]))
                    R[20] = 2
                    do
                        local v4348 = R[21]
                        local v4349 = v4348.n
                        v4348.n = 2 + v4349 - 1
                        table.move(v4348, 1, v4349, 2, v4348)
                        table.move(R, 20, 20, 1, v4348)
                        R[19] = R[19](unpack(v4348, 1, v4348.n))
                    end
                    R[20] = {}
                    R[21] = "tvk"
                    R[22] = "kick"
                    R[23] = "Tamper Protection 0x7D2C"
                    do
                        local v4478 = R[20]
                        table.move(R, 21, 23, 1, v4478)
                    end
                    R[18] = R[18](R[19], R[20])
                    R[8] = not R[18]
                    if R[8] then
                        do
                            local v4286 = UPVALUES[7]
                            R[19] = v4286[7][v4286[6]]
                        end
                        R[8] = R[6].NextNumber
                        R[21] = R[8](R[6])
                        R[18] = UPVALUES[6]
                        R[18](R[19], R[14], R[21], 2)
                    else
                    end
                end
                do
                    local v4286 = UPVALUES[9]
                    R[19] = v4286[7][v4286[6]]
                end
                R[8] = R[6].NextNumber
                R[21] = table.pack(R[8](R[6]))
                R[18] = UPVALUES[6]
                R[20] = R[14]
                do
                    local v4348 = R[21]
                    local v4349 = v4348.n
                    v4348.n = 3 + v4349 - 1
                    table.move(v4348, 1, v4349, 3, v4348)
                    table.move(R, 19, 20, 1, v4348)
                    R[18](unpack(v4348, 1, v4348.n))
                end
                R[8] = ENV.task
                R[8] = R[8].wait
                R[15] = UPVALUES[10]
                R[15] = table.pack(R[15](R[16], R[17]))
                R[8](unpack(R[15], 1, R[15].n))
            end
        end
    end
    constructors[500] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[2] = UPVALUES[1].Kick
            R[7] = UPVALUES[2]
            return R[2](R[7])
        end
    end
    constructors[503] = native_89
    constructors[505] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[17], R[18] = ...
            R[19] = table.pack(select(3, ...))
            R[2] = not R[17]
            if R[2] then
                return
            end
            do
                local v1160 = UPVALUES[2]
                R[2] = v1160[7][v1160[6]]
            end
            R[3] = R[2] % 2
            R[2] = UPVALUES[1]
            R[2] = R[2](R[3], 0)
            if R[2] then
            else
                R[2] = ENV.string
                R[6] = R[2].lower
                R[2] = ENV.string
                R[2] = R[2].sub
                R[2] = table.pack(R[2](R[18], 1, 1))
                R[5] = R[6](unpack(R[2], 1, R[2].n))
                R[2] = ENV.string
                R[2] = R[2].sub
                R[2] = R[2](R[18], 2)
                R[18] = R[5] .. R[2]
            end
            R[16] = UPVALUES[3]
            R[16] = R[16](R[17], R[18])
            R[2] = not R[16]
            if R[2] then
                return
            end
            do
                local v1021 = R[19]
                R[18] = table.pack(unpack(v1021, 1, v1021.n))
            end
            do
                local v1000 = R[18]
                local v1001 = v1000.n
                v1000.n = 2 + v1001 - 1
                table.move(v1000, 1, v1001, 2, v1000)
                table.move(R, 17, 17, 1, v1000)
                R[16] = R[16](unpack(v1000, 1, v1000.n))
            end
            return R[16]
        end
    end
    constructors[507] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[8] = ...
            R[6] = ENV.string
            R[6] = R[6].format
            R[7] = UPVALUES[1]
            R[9] = R[7](3)
            R[7] = UPVALUES[1]
            R[10] = R[7](8)
            R[11] = UPVALUES[2].NextInteger
            R[12] = UPVALUES[2]
            R[11] = table.pack(R[11](R[12], 1, 10000))
            R[7] = "%s\000Pistis\000%snil%s\n\nCoreScript:%s\n\n\n\nc stack overflow"
            do
                local v4250 = R[11]
                local v4251 = v4250.n
                v4250.n = 5 + v4251 - 1
                table.move(v4250, 1, v4251, 5, v4250)
                table.move(R, 7, 10, 1, v4250)
                return R[6](unpack(v4250, 1, v4250.n))
            end
        end
    end
    constructors[514] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[28], R[29], R[30], R[31] = ...
            R[2] = ENV.Random
            R[2] = R[2].new
            R[13] = R[2](R[29])
            while true do
                do
                    local v4185 = v_u_3803
                    v_u_3803 = v4185
                end
                do
                    local v4193 = constructors[148](false)
                    setfenv(v4193, ENV)
                    R[5] = v4193
                end
                v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                v_u_3801 = 1 + 0
                v_u_3802 = 197 + 0
                v_u_3799 = 1 - v_u_3801
                v_u_3799 = 1
                while true do
                    R[2] = ENV.coroutine
                    R[2] = R[2].wrap
                    R[5] = R[2](R[5])
                    do
                        v_u_3799 = v_u_3799 + 1
                        local v4238
                        v4238 = v_u_3799 <= 197
                        if not v4238 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                            v_u_3801 = 1 + 0
                            v_u_3802 = 199 + 0
                            v_u_3799 = 1 - v_u_3801
                            v_u_3799 = 1
                            break
                        end
                    end
                    R[2] = v_u_3799
                end
                while true do
                    do
                        local v4185 = v_u_3803
                        local v4187 = {}
                        do
                            v4185 = v4185 or {}
                            local v4192 = v4185[5]
                            if not v4192 then
                                v4192 = {[7] = R, [6] = 5}
                                v4185[5] = v4192
                            end
                            v4187[1] = v4192
                        end
                        v4187[2] = UPVALUES[2]
                        v4187[3] = UPVALUES[3]
                        v4187[4] = R[28]
                        v4187[5] = R[13]
                        v4187[6] = UPVALUES[4]
                        v_u_3803 = v4185
                        local v4193 = constructors[376](v4187)
                        setfenv(v4193, ENV)
                        R[2] = v4193
                    end
                    R[3] = UPVALUES[1]
                    R[3](R[2])
                    R[2] = ENV.task
                    R[2] = R[2].wait
                    R[2]()
                    do
                        v_u_3799 = v_u_3799 + 1
                        local v4238
                        v4238 = v_u_3799 <= 199
                        if not v4238 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            R[2] = ENV.pcall
                            R[3] = R[5]
                            R[2], R[3] = R[2](R[3])
                            if R[2] then
                                do
                                    local v4244 = UPVALUES[3]
                                    R[7] = v4244[7][v4244[6]]
                                end
                                R[4] = R[13].NextNumber
                                R[9] = R[4](R[13])
                                R[6] = UPVALUES[2]
                                R[6](R[7], R[28], R[9], 3, R[3])
                            else
                                R[2] = R[3] ~= "C stack overflow"
                                if R[2] then
                                    do
                                        local v4244 = UPVALUES[3]
                                        R[7] = v4244[7][v4244[6]]
                                    end
                                    R[4] = R[13].NextNumber
                                    R[9] = R[4](R[13])
                                    R[6] = UPVALUES[2]
                                    R[6](R[7], R[28], R[9], 3, R[3])
                                else
                                end
                            end
                            break
                        end
                    end
                    R[2] = v_u_3799
                end
                R[12] = 0
                R[14] = nil
                R[2] = ENV.pcall
                do
                    local v4185 = v_u_3803
                    local v4187 = {}
                    do
                        v4185 = v4185 or {}
                        local v4192 = v4185[12]
                        if not v4192 then
                            v4192 = {[7] = R, [6] = 12}
                            v4185[12] = v4192
                        end
                        v4187[1] = v4192
                    end
                    do
                        v4185 = v4185 or {}
                        local v4192 = v4185[14]
                        if not v4192 then
                            v4192 = {[7] = R, [6] = 14}
                            v4185[14] = v4192
                        end
                        v4187[2] = v4192
                    end
                    v_u_3803 = v4185
                    local v4193 = constructors[450](v4187)
                    setfenv(v4193, ENV)
                    R[3] = v4193
                end
                R[2], R[3] = R[2](R[3])
                if R[2] then
                    do
                        local v4244 = UPVALUES[3]
                        R[7] = v4244[7][v4244[6]]
                    end
                    R[2] = R[13].NextNumber
                    R[9] = R[2](R[13])
                    R[6] = UPVALUES[2]
                    R[6](R[7], R[28], R[9], 4, R[3])
                else
                    R[4] = ENV.type
                    R[4] = R[4](R[3])
                    R[2] = R[4] ~= "string"
                    if R[2] then
                        do
                            local v4244 = UPVALUES[3]
                            R[7] = v4244[7][v4244[6]]
                        end
                        R[2] = R[13].NextNumber
                        R[9] = R[2](R[13])
                        R[6] = UPVALUES[2]
                        R[6](R[7], R[28], R[9], 4, R[3])
                    else
                        R[4] = ENV.string
                        R[6] = R[4].find
                        R[8] = UPVALUES[5]
                        R[6] = R[6](R[3], R[8])
                        R[2] = not R[6]
                        if R[2] then
                            do
                                local v4244 = UPVALUES[3]
                                R[7] = v4244[7][v4244[6]]
                            end
                            R[2] = R[13].NextNumber
                            R[9] = R[2](R[13])
                            R[6] = UPVALUES[2]
                            R[6](R[7], R[28], R[9], 4, R[3])
                        else
                            R[4] = ENV.string
                            R[6] = R[4].find
                            R[6] = R[6](R[3], "C stack overflow")
                            R[2] = not R[6]
                            if R[2] then
                                do
                                    local v4244 = UPVALUES[3]
                                    R[7] = v4244[7][v4244[6]]
                                end
                                R[2] = R[13].NextNumber
                                R[9] = R[2](R[13])
                                R[6] = UPVALUES[2]
                                R[6](R[7], R[28], R[9], 4, R[3])
                            else
                            end
                        end
                    end
                end
                R[2] = UPVALUES[4]
                R[3] = R[12]
                R[2] = R[2](R[3], 200)
                R[2] = not R[2]
                if R[2] then
                    do
                        local v4244 = UPVALUES[3]
                        R[8] = v4244[7][v4244[6]]
                    end
                    R[2] = R[13].NextNumber
                    R[10] = R[2](R[13])
                    R[7] = UPVALUES[2]
                    R[7](R[8], R[28], R[10], 5, R[12])
                else
                end
                do
                    local v4244 = UPVALUES[6]
                    R[7] = v4244[7][v4244[6]]
                end
                R[2] = R[13].NextNumber
                R[9] = table.pack(R[2](R[13]))
                R[6] = UPVALUES[2]
                R[8] = R[28]
                do
                    local v4096 = R[9]
                    local v4097 = v4096.n
                    v4096.n = 3 + v4097 - 1
                    table.move(v4096, 1, v4097, 3, v4096)
                    table.move(R, 7, 8, 1, v4096)
                    R[6](unpack(v4096, 1, v4096.n))
                end
                R[2] = ENV.task
                R[2] = R[2].wait
                R[29] = UPVALUES[7]
                R[29] = table.pack(R[29](R[30], R[31]))
                R[2](unpack(R[29], 1, R[29].n))
                do
                    local v4089 = v_u_3803
                    local v4091 = v4089 and v4089[5]
                    if v4091 then
                        v4091[7] = v4091
                        v4091[3] = R[5]
                        v4091[6] = 3
                        v4089[5] = nil
                    end
                end
                do
                    local v4089 = v_u_3803
                    local v4091 = v4089 and v4089[12]
                    if v4091 then
                        v4091[7] = v4091
                        v4091[3] = R[12]
                        v4091[6] = 3
                        v4089[12] = nil
                    end
                end
                do
                    local v4089 = v_u_3803
                    local v4091 = v4089 and v4089[14]
                    if v4091 then
                        v4091[7] = v4091
                        v4091[3] = R[14]
                        v4091[6] = 3
                        v4089[14] = nil
                    end
                end
            end
        end
    end
    constructors[518] = native_30
    constructors[519] = native_49
    constructors[520] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[4] = ENV.workspace
            R[2] = UPVALUES[1]
            R[3] = UPVALUES[2]
            R[2] = R[2](R[3], R[4])
            if R[2] then
                UPVALUES[2].Name = "VeryOldCokeCan"
            else
                R[9] = UPVALUES[2]
                R[3] = ENV.string
                R[3] = R[3].rep
                R[3] = R[3]("\n", 500)
                R[4] = ENV.string
                R[4] = R[4].rep
                R[4] = R[4]("\n", 500)
                R[4] = "nil" .. R[4]
                R[3] = R[3] .. R[4]
                R[9].Name = R[3]
            end
            return
        end
    end
    constructors[522] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[2] = ENV.game
            R[2] = R[2].FindService
            R[6] = ENV.game
            R[8] = UPVALUES[1]
            return R[2](R[6], R[8])
        end
    end
    constructors[525] = function(UPVALUES)
        return function(...)
            getfenv()
            UPVALUES[1].Character = nil
            return
        end
    end
    constructors[526] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[31] = ...
            R[2] = ENV.Enum
            R[2] = R[2].AssetFetchStatus
            R[32] = R[2].Success
            R[30] = UPVALUES[1]
            R[30] = R[30](R[31], R[32])
            if R[30] then
                do
                    local v4585 = UPVALUES[3]
                    R[26] = v4585[7][v4585[6]]
                end
                R[2] = UPVALUES[5].NextNumber
                R[4] = UPVALUES[5]
                R[28] = R[2](R[4])
                R[25] = UPVALUES[2]
                R[27] = UPVALUES[4]
                R[30] = UPVALUES[6]
                R[25](R[26], R[27], R[28], 1, R[30], R[31])
            else
            end
            return
        end
    end
    constructors[537] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[27], R[28] = ...
            R[4] = ENV.select
            R[1] = ENV.xpcall
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = R[27]
                v_u_3803 = v3870
                local v3878 = constructors[254](v3872)
                setfenv(v3878, ENV)
                R[2] = v3878
            end
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = UPVALUES[1]
                v3872[2] = R[28]
                v_u_3803 = v3870
                local v3878 = constructors[183](v3872)
                setfenv(v3878, ENV)
                R[3] = v3878
            end
            R[1] = table.pack(R[1](R[2], R[3]))
            R[2] = 2
            do
                local v3887 = R[1]
                local v3888 = v3887.n
                v3887.n = 2 + v3888 - 1
                table.move(v3887, 1, v3888, 2, v3887)
                table.move(R, 2, 2, 1, v3887)
                R[1] = R[4](unpack(v3887, 1, v3887.n))
            end
            R[5] = ENV.select
            R[23] = 24
            R[2] = ENV.xpcall
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = R[27]
                v_u_3803 = v3870
                local v3878 = constructors[272](v3872)
                setfenv(v3878, ENV)
                R[3] = v3878
            end
            do
                local v3870 = v_u_3803
                local v3872 = {}
                v3872[1] = UPVALUES[1]
                v3872[2] = R[28]
                v_u_3803 = v3870
                local v3878 = constructors[218](v3872)
                setfenv(v3878, ENV)
                R[4] = v3878
            end
            R[2] = table.pack(R[2](R[3], R[4]))
            R[3] = 2
            do
                local v4096 = R[2]
                local v4097 = v4096.n
                v4096.n = 2 + v4097 - 1
                table.move(v4096, 1, v4097, 2, v4096)
                table.move(R, 3, 3, 1, v4096)
                R[2] = R[5](unpack(v4096, 1, v4096.n))
            end
            R[6] = ENV.select
            R[3] = ENV.xpcall
            do
                local v4185 = v_u_3803
                local v4187 = {}
                v4187[1] = R[27]
                v_u_3803 = v4185
                local v4193 = constructors[414](v4187)
                setfenv(v4193, ENV)
                R[4] = v4193
            end
            do
                local v4185 = v_u_3803
                local v4187 = {}
                v4187[1] = UPVALUES[1]
                v4187[2] = R[28]
                v_u_3803 = v4185
                local v4193 = constructors[150](v4187)
                setfenv(v4193, ENV)
                R[5] = v4193
            end
            R[3] = table.pack(R[3](R[4], R[5]))
            R[4] = 2
            R[5] = R[3]
            do
                local v4485 = R[3]
                local v4486 = v4485.n
                v4485.n = 2 + v4486 - 1
                table.move(v4485, 1, v4486, 2, v4485)
                table.move(R, 4, 4, 1, v4485)
                R[3] = R[6](unpack(v4485, 1, v4485.n))
            end
            R[4] = {}
            R[4].__namecall = R[1]
            R[4].__newindex = R[2]
            R[4].__index = R[3]
            do
                local v4290 = v_u_3803
                if v4290 then
                    for v4291 in next, v4290 do
                        if v4290 then
                            local v4292 = v4290[v4291]
                            if v4292 then
                                v4292[7] = v4292
                                v4292[3] = R[v4291]
                                v4292[6] = 3
                                v4290[v4291] = nil
                            end
                        end
                    end
                end
            end
            return R[4]
        end
    end
    constructors[540] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[6] = UPVALUES[1]
            R[6]()
            return ""
        end
    end
    constructors[544] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[6] = ENV.game
            do
                local v1159 = R[6]
                R[6] = v1159
                R[5] = v1159.Kick
            end
            return R[5](R[6])
        end
    end
    constructors[547] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            R[16] = ...
            R[12] = UPVALUES[1]
            R[13] = UPVALUES[2]
            R[14] = UPVALUES[3]
            R[12](R[13], R[14], "Kick", R[16])
            R[14] = UPVALUES[3].Parent
            R[13] = UPVALUES[4]
            do
                local v4040 = UPVALUES[5]
                R[15] = v4040[7][v4040[6]]
            end
            R[13] = R[13](R[14], R[15])
            if R[13] then
            else
                R[12] = UPVALUES[1]
                R[13] = UPVALUES[2]
                R[14] = UPVALUES[3]
                R[12](R[13], R[14], "kick", R[16])
                R[14] = UPVALUES[3].Parent
                R[13] = UPVALUES[4]
                do
                    local v4040 = UPVALUES[5]
                    R[15] = v4040[7][v4040[6]]
                end
                R[13] = R[13](R[14], R[15])
                if R[13] then
                else
                    R[12] = UPVALUES[1]
                    R[13] = UPVALUES[2]
                    R[14] = UPVALUES[3]
                    R[12](R[13], R[14], "Remove", R[16])
                    R[14] = UPVALUES[3].Parent
                    R[13] = UPVALUES[4]
                    do
                        local v4040 = UPVALUES[5]
                        R[15] = v4040[7][v4040[6]]
                    end
                    R[13] = R[13](R[14], R[15])
                    if R[13] then
                    else
                        R[12] = UPVALUES[1]
                        R[13] = UPVALUES[2]
                        R[14] = UPVALUES[3]
                        R[12](R[13], R[14], "remove", R[16])
                        R[14] = UPVALUES[3].Parent
                        R[13] = UPVALUES[4]
                        do
                            local v4244 = UPVALUES[5]
                            R[15] = v4244[7][v4244[6]]
                        end
                        R[13] = R[13](R[14], R[15])
                        if R[13] then
                        else
                            R[12] = UPVALUES[1]
                            R[13] = UPVALUES[2]
                            R[14] = UPVALUES[3]
                            R[12](R[13], R[14], "Destroy", R[16])
                            R[14] = UPVALUES[3].Parent
                            R[2] = UPVALUES[4]
                            do
                                local v4244 = UPVALUES[5]
                                R[15] = v4244[7][v4244[6]]
                            end
                            R[13] = R[2](R[14], R[15])
                            if R[13] then
                            else
                                R[12] = UPVALUES[1]
                                R[13] = UPVALUES[2]
                                R[14] = UPVALUES[3]
                                R[12](R[13], R[14], "destroy", R[16])
                                R[14] = UPVALUES[3].Parent
                                R[13] = UPVALUES[4]
                                do
                                    local v4244 = UPVALUES[5]
                                    R[15] = v4244[7][v4244[6]]
                                end
                                R[13] = R[13](R[14], R[15])
                                if R[13] then
                                else
                                    R[11] = UPVALUES[2]
                                    do
                                        local v4244 = UPVALUES[6]
                                        R[12] = v4244[7][v4244[6]]
                                    end
                                    R[14] = UPVALUES[3]
                                    R[11] = table.pack(R[11](R[12], "AddItem", R[14], 0))
                                    R[4] = UPVALUES[1]
                                    R[4](unpack(R[11], 1, R[11].n))
                                    R[4] = ENV.task
                                    R[4] = R[4].wait
                                    R[4]()
                                    R[14] = UPVALUES[3].Parent
                                    R[13] = UPVALUES[4]
                                    do
                                        local v4244 = UPVALUES[5]
                                        R[15] = v4244[7][v4244[6]]
                                    end
                                    R[13] = R[13](R[14], R[15])
                                    if R[13] then
                                    else
                                        R[11] = UPVALUES[2]
                                        do
                                            local v4585 = UPVALUES[6]
                                            R[12] = v4585[7][v4585[6]]
                                        end
                                        R[14] = UPVALUES[3]
                                        R[11] = table.pack(R[11](R[12], "addItem", R[14], 0))
                                        R[4] = UPVALUES[1]
                                        R[4](unpack(R[11], 1, R[11].n))
                                        R[4] = ENV.task
                                        R[4] = R[4].wait
                                        R[4]()
                                        R[14] = UPVALUES[3].Parent
                                        R[13] = UPVALUES[4]
                                        do
                                            local v4585 = UPVALUES[5]
                                            R[15] = v4585[7][v4585[6]]
                                        end
                                        R[13] = R[13](R[14], R[15])
                                        if R[13] then
                                        else
                                            UPVALUES[3].Parent = nil
                                            R[15] = UPVALUES[3].Parent
                                            R[14] = UPVALUES[4]
                                            do
                                                local v4585 = UPVALUES[5]
                                                R[16] = v4585[7][v4585[6]]
                                            end
                                            R[14] = R[14](R[15], R[16])
                                            if R[14] then
                                            else
                                                UPVALUES[3].parent = nil
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
            return
        end
    end
    constructors[549] = native_40
    constructors[562] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[25] = ...
            R[1] = {}
            R[4] = UPVALUES[1]
            R[6] = UPVALUES[2]
            R[4] = R[4](R[6])
            R[17] = 0
            R[1].__newindex = R[4]
            R[4] = UPVALUES[1]
            R[6] = UPVALUES[2]
            R[4] = R[4](R[6])
            R[1].__namecall = R[4]
            R[4] = UPVALUES[1]
            R[6] = UPVALUES[2]
            R[4] = R[4](R[6])
            R[1].__call = R[4]
            R[4] = UPVALUES[1]
            R[6] = UPVALUES[2]
            R[4] = R[4](R[6])
            R[1].__len = R[4]
            do
                local v4621 = v_u_3803
                local v4623 = {}
                v4623[1] = UPVALUES[2]
                v_u_3803 = v4621
                local v4629 = constructors[540](v4623)
                setfenv(v4629, ENV)
                R[4] = v4629
            end
            R[1].__tostring = R[4]
            R[3] = ENV.setmetatable
            R[3](R[25], R[1])
            R[3] = ENV.table
            R[3] = R[3].freeze
            R[3](R[25])
            R[1].__metatable = false
            do
                local v4290 = v_u_3803
                if v4290 then
                    for v4291 in next, v4290 do
                        if v4290 then
                            local v4292 = v4290[v4291]
                            if v4292 then
                                v4292[7] = v4292
                                v4292[3] = R[v4291]
                                v4292[6] = 3
                                v4290[v4291] = nil
                            end
                        end
                    end
                end
            end
            return R[25]
        end
    end
    constructors[567] = native_110
    constructors[568] = native_79
    constructors[573] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[10], R[11], R[12], R[13] = ...
            R[2] = ENV.Random
            R[2] = R[2].new
            R[57] = R[2](R[11])
            while true do
                R[2] = ENV.task
                R[2] = R[2].wait
                R[2](1)
                R[2] = ENV.pcall
                do
                    local v3829 = UPVALUES[1]
                    R[3] = v3829[7][v3829[6]].GetCore
                end
                do
                    local v4040 = UPVALUES[1]
                    R[4] = v4040[7][v4040[6]]
                end
                R[2] = R[2](R[3], R[4], "DevConsoleVisible")
                if R[2] then
                    R[18] = true
                    R[3] = UPVALUES[2]
                    R[19] = R[3]()
                    R[3] = UPVALUES[2]
                    R[20] = R[3]()
                    R[3] = UPVALUES[2]
                    R[21] = R[3]()
                    R[22] = false
                    R[3] = UPVALUES[2]
                    R[23] = R[3]()
                    do
                        local v3829 = UPVALUES[1]
                        R[3] = v3829[7][v3829[6]].GetCore
                    end
                    do
                        local v4040 = UPVALUES[1]
                        R[4] = v4040[7][v4040[6]]
                    end
                    R[3] = R[3](R[4], "DevConsoleVisible")
                    R[4] = UPVALUES[2]
                    R[25] = R[4]()
                    do
                        local v3829 = UPVALUES[3]
                        R[8] = v3829[7][v3829[6]].MouseBehavior
                    end
                    R[4] = ENV.table
                    R[7] = R[4].find
                    R[4] = {}
                    R[5] = ENV.Enum
                    R[5] = R[5].MouseBehavior
                    R[5] = R[5].LockCenter
                    R[6] = ENV.Enum
                    R[6] = R[6].MouseBehavior
                    R[6] = R[6].LockCurrentPosition
                    do
                        local v3882 = R[4]
                        table.move(R, 5, 6, 1, v3882)
                    end
                    do
                        local v3829 = UPVALUES[3]
                        R[6] = v3829[7][v3829[6]].MouseBehavior
                    end
                    R[4] = R[7](R[4], R[6])
                    R[27] = R[4] ~= nil
                    R[58] = {}
                    R[4] = ENV.Enum
                    R[4] = R[4].MouseBehavior
                    R[4] = R[4].Default
                    R[5] = UPVALUES[2]
                    R[5] = R[5]()
                    R[58][R[4]] = R[5]
                    R[4] = ENV.Enum
                    R[4] = R[4].MouseBehavior
                    R[4] = R[4].LockCenter
                    R[5] = UPVALUES[2]
                    R[5] = R[5]()
                    R[58][R[4]] = R[5]
                    R[4] = ENV.Enum
                    R[4] = R[4].MouseBehavior
                    R[4] = R[4].LockCurrentPosition
                    R[5] = UPVALUES[2]
                    R[5] = R[5]()
                    R[58][R[4]] = R[5]
                    R[4] = ENV.Vector2
                    R[4] = R[4].new
                    R[59] = Vector2.new(0.0, 0.0)
                    R[4] = ENV.os
                    R[4] = R[4].clock
                    R[32] = R[4]()
                    R[4] = ENV.os
                    R[4] = R[4].clock
                    R[33] = R[4]()
                    R[4] = ENV.os
                    R[4] = R[4].clock
                    R[34] = R[4]()
                    R[4] = ENV.os
                    R[4] = R[4].clock
                    R[35] = R[4]()
                    R[4] = ENV.Vector2
                    R[4] = R[4].new
                    R[60] = Vector2.new(0.0, 0.0)
                    R[4] = ENV.os
                    R[4] = R[4].clock
                    R[31] = R[4]()
                    R[4] = ENV.Vector2
                    R[4] = R[4].new
                    R[62] = Vector2.new(0.0, 0.0)
                    R[4] = ENV.Vector2
                    R[4] = R[4].new
                    R[64] = Vector2.new(0.0, 0.0)
                    R[4] = UPVALUES[4].CFrame
                    R[65] = R[4].LookVector
                    R[4] = ENV.os
                    R[4] = R[4].clock
                    R[44] = R[4]()
                    R[4] = ENV.os
                    R[4] = R[4].clock
                    R[45] = R[4]()
                    R[4] = ENV.os
                    R[4] = R[4].clock
                    R[46] = R[4]()
                    R[4] = UPVALUES[5].Hit
                    R[66] = R[4].Position
                    R[4] = UPVALUES[5].UnitRay
                    R[67] = R[4].Origin
                    R[4] = UPVALUES[5].UnitRay
                    R[69] = R[4].Direction
                    R[70] = UPVALUES[4].ViewportSize
                    R[56] = ""
                    do
                        local v4734 = UPVALUES[3]
                        R[4] = v4734[7][v4734[6]].WindowFocused
                    end
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[18]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 18}
                                v4621[18] = v4628
                            end
                            v4623[1] = v4628
                        end
                        v4623[2] = UPVALUES[2]
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[19]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 19}
                                v4621[19] = v4628
                            end
                            v4623[3] = v4628
                        end
                        v_u_3803 = v4621
                        local v4629 = constructors[229](v4623)
                        setfenv(v4629, ENV)
                        R[5] = v4629
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    do
                        local v4734 = UPVALUES[3]
                        R[4] = v4734[7][v4734[6]].WindowFocusReleased
                    end
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[18]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 18}
                                v4621[18] = v4628
                            end
                            v4623[1] = v4628
                        end
                        v_u_3803 = v4621
                        local v4629 = constructors[503](v4623)
                        setfenv(v4629, ENV)
                        R[5] = v4629
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    do
                        local v4734 = UPVALUES[7]
                        R[4] = v4734[7][v4734[6]].MenuOpened
                    end
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[22]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 22}
                                v4621[22] = v4628
                            end
                            v4623[1] = v4628
                        end
                        v_u_3803 = v4621
                        local v4629 = constructors[369](v4623)
                        setfenv(v4629, ENV)
                        R[5] = v4629
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    do
                        local v4734 = UPVALUES[7]
                        R[4] = v4734[7][v4734[6]].MenuClosed
                    end
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[22]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 22}
                                v4621[22] = v4628
                            end
                            v4623[1] = v4628
                        end
                        v4623[2] = UPVALUES[2]
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[23]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 23}
                                v4621[23] = v4628
                            end
                            v4623[3] = v4628
                        end
                        v_u_3803 = v4621
                        local v4629 = constructors[455](v4623)
                        setfenv(v4629, ENV)
                        R[5] = v4629
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    do
                        local v4734 = UPVALUES[3]
                        R[4] = v4734[7][v4734[6]].InputBegan
                    end
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        v4623[1] = UPVALUES[8]
                        v4623[2] = UPVALUES[2]
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[20]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 20}
                                v4621[20] = v4628
                            end
                            v4623[3] = v4628
                        end
                        v_u_3803 = v4621
                        local v4629 = constructors[286](v4623)
                        setfenv(v4629, ENV)
                        R[5] = v4629
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    do
                        local v4734 = UPVALUES[3]
                        R[4] = v4734[7][v4734[6]].InputEnded
                    end
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        v4623[1] = UPVALUES[8]
                        v4623[2] = UPVALUES[2]
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[21]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 21}
                                v4621[21] = v4628
                            end
                            v4623[3] = v4628
                        end
                        v_u_3803 = v4621
                        local v4629 = constructors[438](v4623)
                        setfenv(v4629, ENV)
                        R[5] = v4629
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    R[4] = UPVALUES[5].Move
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        v4623[1] = UPVALUES[3]
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[59]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 59}
                                v4621[59] = v4628
                            end
                            v4623[2] = v4628
                        end
                        v4623[3] = UPVALUES[2]
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[32]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 32}
                                v4621[32] = v4628
                            end
                            v4623[4] = v4628
                        end
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[33]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 33}
                                v4621[33] = v4628
                            end
                            v4623[5] = v4628
                        end
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[46]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 46}
                                v4621[46] = v4628
                            end
                            v4623[6] = v4628
                        end
                        v_u_3803 = v4621
                        local v4629 = constructors[267](v4623)
                        setfenv(v4629, ENV)
                        R[5] = v4629
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    do
                        local v4734 = UPVALUES[3]
                        R[4] = v4734[7][v4734[6]].InputChanged
                    end
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        v4623[1] = UPVALUES[8]
                        v4623[2] = UPVALUES[2]
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[34]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 34}
                                v4621[34] = v4628
                            end
                            v4623[3] = v4628
                        end
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[35]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 35}
                                v4621[35] = v4628
                            end
                            v4623[4] = v4628
                        end
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[46]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 46}
                                v4621[46] = v4628
                            end
                            v4623[5] = v4628
                        end
                        v_u_3803 = v4621
                        local v4629 = constructors[244](v4623)
                        setfenv(v4629, ENV)
                        R[5] = v4629
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    do
                        local v4734 = UPVALUES[3]
                        R[4] = v4734[7][v4734[6]].TouchMoved
                    end
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        v4623[1] = UPVALUES[2]
                        do
                            v4621 = v4621 or {}
                            local v4628 = v4621[46]
                            if not v4628 then
                                v4628 = {[7] = R, [6] = 46}
                                v4621[46] = v4628
                            end
                            v4623[2] = v4628
                        end
                        v_u_3803 = v4621
                        local v4629 = constructors[320](v4623)
                        setfenv(v4629, ENV)
                        R[5] = v4629
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    R[4] = UPVALUES[9]
                    R[5] = UPVALUES[4]
                    R[4] = R[4](R[5], "GetPropertyChangedSignal", "CFrame")
                    do
                        local v4353 = v_u_3803
                        local v4355 = {}
                        v4355[1] = UPVALUES[4]
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[65]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 65}
                                v4353[65] = v4360
                            end
                            v4355[2] = v4360
                        end
                        v4355[3] = UPVALUES[2]
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[44]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 44}
                                v4353[44] = v4360
                            end
                            v4355[4] = v4360
                        end
                        v_u_3803 = v4353
                        local v4361 = constructors[224](v4355)
                        setfenv(v4361, ENV)
                        R[5] = v4361
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    R[4] = UPVALUES[9]
                    R[5] = UPVALUES[4]
                    R[4] = R[4](R[5], "GetPropertyChangedSignal", "CameraSubject")
                    do
                        local v4353 = v_u_3803
                        local v4355 = {}
                        v4355[1] = UPVALUES[2]
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[45]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 45}
                                v4353[45] = v4360
                            end
                            v4355[2] = v4360
                        end
                        v_u_3803 = v4353
                        local v4361 = constructors[225](v4355)
                        setfenv(v4361, ENV)
                        R[5] = v4361
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    R[4] = UPVALUES[9]
                    R[5] = UPVALUES[10]
                    R[4] = R[4](R[5], "GetAttributeChangedSignal", "Attacking")
                    do
                        local v4353 = v_u_3803
                        local v4355 = {}
                        v4355[1] = UPVALUES[9]
                        v4355[2] = UPVALUES[10]
                        v4355[3] = UPVALUES[2]
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[45]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 45}
                                v4353[45] = v4360
                            end
                            v4355[4] = v4360
                        end
                        v_u_3803 = v4353
                        local v4361 = constructors[290](v4355)
                        setfenv(v4361, ENV)
                        R[5] = v4361
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    do
                        local v4447 = UPVALUES[11]
                        R[4] = v4447[7][v4447[6]].RenderStepped
                    end
                    do
                        local v4353 = v_u_3803
                        local v4355 = {}
                        v4355[1] = UPVALUES[2]
                        v4355[2] = UPVALUES[3]
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[60]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 60}
                                v4353[60] = v4360
                            end
                            v4355[3] = v4360
                        end
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[31]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 31}
                                v4353[31] = v4360
                            end
                            v4355[4] = v4360
                        end
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[62]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 62}
                                v4353[62] = v4360
                            end
                            v4355[5] = v4360
                        end
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[64]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 64}
                                v4353[64] = v4360
                            end
                            v4355[6] = v4360
                        end
                        v4355[7] = UPVALUES[8]
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[8]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 8}
                                v4353[8] = v4360
                            end
                            v4355[8] = v4360
                        end
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[27]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 27}
                                v4353[27] = v4360
                            end
                            v4355[9] = v4360
                        end
                        v4355[10] = R[58]
                        v4355[11] = UPVALUES[1]
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[3]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 3}
                                v4353[3] = v4360
                            end
                            v4355[12] = v4360
                        end
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[25]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 25}
                                v4353[25] = v4360
                            end
                            v4355[13] = v4360
                        end
                        v4355[14] = UPVALUES[5]
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[66]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 66}
                                v4353[66] = v4360
                            end
                            v4355[15] = v4360
                        end
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[67]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 67}
                                v4353[67] = v4360
                            end
                            v4355[16] = v4360
                        end
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[69]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 69}
                                v4353[69] = v4360
                            end
                            v4355[17] = v4360
                        end
                        v4355[18] = UPVALUES[4]
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[70]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 70}
                                v4353[70] = v4360
                            end
                            v4355[19] = v4360
                        end
                        do
                            v4353 = v4353 or {}
                            local v4360 = v4353[56]
                            if not v4360 then
                                v4360 = {[7] = R, [6] = 56}
                                v4353[56] = v4360
                            end
                            v4355[20] = v4360
                        end
                        v_u_3803 = v4353
                        local v4361 = constructors[518](v4355)
                        setfenv(v4361, ENV)
                        R[5] = v4361
                    end
                    R[6] = UPVALUES[6]
                    R[6](R[4], R[5])
                    break
                end
            end
            while true do
                do
                    local v4286 = UPVALUES[13]
                    R[15] = v4286[7][v4286[6]]
                end
                R[4] = R[57].NextNumber
                R[17] = R[4](R[57])
                R[4] = ENV.Enum
                R[4] = R[4].MouseBehavior
                R[6] = R[4].LockCenter
                R[4] = UPVALUES[8]
                R[5] = R[8]
                R[4] = R[4](R[5], R[6])
                R[5] = ENV.Enum
                R[5] = R[5].MouseBehavior
                R[5] = R[5].Default
                R[28] = R[58][R[5]]
                R[5] = ENV.Enum
                R[5] = R[5].MouseBehavior
                R[5] = R[5].LockCenter
                R[29] = R[58][R[5]]
                R[5] = ENV.Enum
                R[5] = R[5].MouseBehavior
                R[5] = R[5].LockCurrentPosition
                R[30] = R[58][R[5]]
                R[36] = R[60].X
                R[37] = R[60].Y
                R[38] = R[70].X
                R[39] = R[70].Y
                R[40] = R[62].X
                R[41] = R[62].Y
                R[42] = R[64].X
                R[43] = R[64].Y
                R[47] = R[66].X
                R[48] = R[66].Y
                R[49] = R[66].Z
                R[50] = R[67].X
                R[51] = R[67].Y
                R[52] = R[67].Z
                R[53] = R[69].X
                R[54] = R[69].Y
                R[55] = R[69].Z
                R[14] = UPVALUES[12]
                R[24] = R[3]
                R[14](R[15], R[10], R[17], R[18], R[19], R[20], R[21], R[22], R[23], R[24], R[25], R[4], R[27], R[28], R[29], R[30], R[31], R[32], R[33], R[34], R[35], R[36], R[37], R[38], R[39], R[40], R[41], R[42], R[43], R[44], R[45], R[46], R[47], R[48], R[49], R[50], R[51], R[52], R[53], R[54], R[55], R[56])
                R[4] = ENV.task
                R[4] = R[4].wait
                R[11] = UPVALUES[14]
                R[11] = table.pack(R[11](R[12], R[13]))
                R[4](unpack(R[11], 1, R[11].n))
            end
        end
    end
    constructors[578] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[35], R[36], R[37], R[38] = ...
            R[1] = ENV.Random
            R[1] = R[1].new
            R[11] = R[1](R[36])
            do
                local v4040 = UPVALUES[1]
                R[1] = v4040[7][v4040[6]]
            end
            if R[1] then
                do
                    local v3870 = v_u_3803
                    local v3872 = {}
                    v3872[1] = UPVALUES[2]
                    v3872[2] = UPVALUES[3]
                    v_u_3803 = v3870
                    local v3878 = constructors[164](v3872)
                    setfenv(v3878, ENV)
                    R[6] = v3878
                end
                do
                    local v4040 = UPVALUES[4]
                    R[2] = v4040[7][v4040[6]]
                end
                do
                    local v4015 = R[2]
                    R[2] = v4015
                    R[1] = v4015.GetPlayers
                end
                R[1] = R[1]
                R[2] = R[2]
                R[1], R[2], R[3] = R[1](R[2])
                do
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    local v3969 = coroutine.wrap(iterate_values)
                    v3969(VM, R[1], R[2], R[3])
                    v_u_3799 = v3969
                end
                while true do
                    do
                        local v3894, v3895, v3896 = v_u_3799()
                        if not v3894 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            do
                                local v3829 = UPVALUES[4]
                                R[1] = v3829[7][v3829[6]].PlayerAdded
                            end
                            R[2] = UPVALUES[2]
                            R[2](R[1], R[6])
                            break
                        end
                        R[2] = v3895
                        R[3] = v3896
                    end
                    R[4] = UPVALUES[5]
                    if R[3] == R[4] then
                    else
                        R[6](R[3])
                    end
                end
            else
            end
            do
                local v4244 = UPVALUES[6]
                R[12] = v4244[7][v4244[6]]
            end
            if R[12] then
                R[5] = ENV.game
                R[4] = UPVALUES[3]
                R[4], R[5], R[6] = R[4](R[5], "GetChildren")
                do
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    local v4101 = coroutine.wrap(iterate_values)
                    v4101(VM, R[4], R[5], R[6])
                    v_u_3799 = v4101
                end
                while true do
                    do
                        local v4705, v4706, v4707 = v_u_3799()
                        if not v4705 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            R[1] = ENV.workspace
                            R[1].Name = "VeryOldCokeCan"
                            break
                        end
                        R[5] = v4706
                        R[6] = v4707
                    end
                    R[1] = ENV.string
                    R[1] = R[1].rep
                    R[1] = R[1]("\n", 500)
                    R[3] = ENV.string
                    R[7] = R[3].rep
                    R[7] = R[7]("\n", 500)
                    R[2] = "nil" .. R[7]
                    R[1] = R[1] .. R[2]
                    R[6].Name = R[1]
                    R[1] = UPVALUES[7]
                    R[10] = table.pack(R[1]("Name"))
                    R[7] = UPVALUES[3]
                    R[9] = "GetPropertyChangedSignal"
                    R[8] = R[6]
                    do
                        local v4485 = R[10]
                        local v4486 = v4485.n
                        v4485.n = 3 + v4486 - 1
                        table.move(v4485, 1, v4486, 3, v4485)
                        table.move(R, 8, 9, 1, v4485)
                        R[7] = R[7](unpack(v4485, 1, v4485.n))
                    end
                    do
                        local v4621 = v_u_3803
                        local v4623 = {}
                        v4623[1] = UPVALUES[9]
                        v4623[2] = R[6]
                        v_u_3803 = v4621
                        local v4629 = constructors[520](v4623)
                        setfenv(v4629, ENV)
                        R[1] = v4629
                    end
                    R[2] = UPVALUES[8]
                    R[1] = table.pack(R[2](R[1]))
                    R[2] = UPVALUES[2]
                    R[2](R[7], unpack(R[1], 1, R[1].n))
                    do
                        local v4586 = v_u_3803
                        local v4588 = v4586 and v4586[6]
                        if v4588 then
                            v4588[7] = v4588
                            v4588[3] = R[6]
                            v4588[6] = 3
                            v4586[6] = nil
                        end
                    end
                end
            else
            end
            do
                local v4585 = UPVALUES[10]
                R[1] = v4585[7][v4585[6]]
            end
            if R[1] then
                R[7] = UPVALUES[3]
                do
                    local v4585 = UPVALUES[11]
                    R[8] = v4585[7][v4585[6]]
                end
                R[7], R[8], R[9] = R[7](R[8], "GetChildren")
                do
                    v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
                    local v4680 = coroutine.wrap(iterate_values)
                    v4680(VM, R[7], R[8], R[9])
                    v_u_3799 = v4680
                end
                while true do
                    do
                        local v4367, v4368, v4369 = v_u_3799()
                        if not v4367 then
                            v_u_3799 = v_u_3800[7]
                            v_u_3802 = v_u_3800[6]
                            v_u_3801 = v_u_3800[9]
                            v_u_3800 = v_u_3800[5]
                            break
                        end
                        R[8] = v4368
                        R[9] = v4369
                    end
                    R[1] = ENV.string
                    R[1] = R[1].rep
                    R[1] = R[1]("\n", 500)
                    R[2] = ENV.string
                    R[2] = R[2].rep
                    R[2] = R[2]("\n", 500)
                    R[2] = "nil" .. R[2]
                    R[1] = R[1] .. R[2]
                    R[9].Name = R[1]
                    R[1] = UPVALUES[7]
                    R[4] = table.pack(R[1]("Name"))
                    R[1] = UPVALUES[3]
                    R[3] = "GetPropertyChangedSignal"
                    R[2] = R[9]
                    do
                        local v4348 = R[4]
                        local v4349 = v4348.n
                        v4348.n = 3 + v4349 - 1
                        table.move(v4348, 1, v4349, 3, v4348)
                        table.move(R, 2, 3, 1, v4348)
                        R[1] = R[1](unpack(v4348, 1, v4348.n))
                    end
                    do
                        local v4353 = v_u_3803
                        local v4355 = {}
                        v4355[1] = R[9]
                        v_u_3803 = v4353
                        local v4361 = constructors[281](v4355)
                        setfenv(v4361, ENV)
                        R[2] = v4361
                    end
                    R[3] = UPVALUES[8]
                    R[2] = table.pack(R[3](R[2]))
                    R[3] = UPVALUES[2]
                    R[3](R[1], unpack(R[2], 1, R[2].n))
                    do
                        local v4293 = v_u_3803
                        local v4295 = v4293 and v4293[9]
                        if v4295 then
                            v4295[7] = v4295
                            v4295[3] = R[9]
                            v4295[6] = 3
                            v4293[9] = nil
                        end
                    end
                end
            else
            end
            while true do
                do
                    local v4286 = UPVALUES[13]
                    R[34] = v4286[7][v4286[6]]
                end
                R[1] = R[11].NextNumber
                R[36] = table.pack(R[1](R[11]))
                R[33] = UPVALUES[12]
                do
                    local v4348 = R[36]
                    local v4349 = v4348.n
                    v4348.n = 3 + v4349 - 1
                    table.move(v4348, 1, v4349, 3, v4348)
                    table.move(R, 34, 35, 1, v4348)
                    R[33](unpack(v4348, 1, v4348.n))
                end
                R[1] = ENV.task
                R[1] = R[1].wait
                R[36] = UPVALUES[14]
                R[36] = table.pack(R[36](R[37], R[38]))
                R[1](unpack(R[36], 1, R[36].n))
            end
        end
    end
    constructors[579] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[6] = UPVALUES[1]
            R[6]()
            return "nil"
        end
    end
    constructors[580] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            while true do
                R[5] = UPVALUES[1]
                if not R[5] then
                    return
                end
                R[5] = UPVALUES[2]
                R[6] = UPVALUES[3]
                R[10] = R[5](R[6])
                R[7] = UPVALUES[4]
                R[8] = UPVALUES[5]
                R[7] = R[7](R[8], "Connect", R[10])
                R[12] = R[7]
                R[5] = ENV.task
                R[5] = R[5].wait
                R[7] = UPVALUES[6].NextNumber
                R[8] = UPVALUES[6]
                R[7] = table.pack(R[7](R[8], 3, 10))
                R[5](unpack(R[7], 1, R[7].n))
                R[6] = UPVALUES[8]
                R[6] = R[6](R[12], "Connected")
                R[5] = UPVALUES[7]
                R[5] = R[5](R[6], false)
                if R[5] then
                    R[5] = UPVALUES[9]
                    R[5]()
                    return
                end
                R[5] = UPVALUES[4]
                R[5](R[12], "Disconnect")
                R[6] = UPVALUES[8]
                R[6] = R[6](R[12], "Connected")
                R[5] = UPVALUES[7]
                R[5] = R[5](R[6], true)
                if R[5] then
                    R[5] = UPVALUES[9]
                    R[5]()
                    return
                end
            end
        end
    end
    constructors[581] = function(UPVALUES)
        return function(...)
            local R = {}
            getfenv()
            R[5] = UPVALUES[1]
            R[5] = R[5] + 0
            return R[5]
        end
    end
    constructors[584] = native_99
    constructors[587] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[13] = ...
            do
                local v4040 = UPVALUES[1]
                R[1] = v4040[7][v4040[6]]
            end
            R[1] = R[1] + 1
            do
                local v3836 = UPVALUES[1]
                v3836[7][v3836[6]] = R[1]
            end
            do
                local v4040 = UPVALUES[1]
                R[1] = v4040[7][v4040[6]]
            end
            R[2] = UPVALUES[2].NextNumber
            R[4] = UPVALUES[2]
            R[11] = R[2](R[4])
            R[2] = UPVALUES[3].NextNumber
            R[4] = UPVALUES[3]
            R[2] = R[2](R[4])
            do
                local v3830 = UPVALUES[5]
                R[4] = v3830[7][v3830[6]][5]
            end
            R[5] = UPVALUES[4]
            R[4] = R[5](R[4])
            R[12] = 45
            R[4] = R[4] ~= "table"
            if R[4] then
                do
                    local v4290 = v_u_3803
                    if v4290 then
                        for v4291 in next, v4290 do
                            if v4290 then
                                local v4292 = v4290[v4291]
                                if v4292 then
                                    v4292[7] = v4292
                                    v4292[3] = R[v4291]
                                    v4292[6] = 3
                                    v4290[v4291] = nil
                                end
                            end
                        end
                    end
                end
                return nil
            end
            R[5] = ENV.table
            R[9] = R[5].find
            do
                local v3830 = UPVALUES[5]
                R[10] = v3830[7][v3830[6]][5]
            end
            R[9] = R[9](R[10], R[11])
            R[4] = not R[9]
            R[12] = 36
            if R[4] then
                do
                    local v4290 = v_u_3803
                    if v4290 then
                        for v4291 in next, v4290 do
                            if v4290 then
                                local v4292 = v4290[v4291]
                                if v4292 then
                                    v4292[7] = v4292
                                    v4292[3] = R[v4291]
                                    v4292[6] = 3
                                    v4290[v4291] = nil
                                end
                            end
                        end
                    end
                end
                return nil
            end
            R[4] = UPVALUES[6].NextNumber
            R[5] = UPVALUES[6]
            R[4] = R[4](R[5])
            R[5] = UPVALUES[7]
            R[7] = ENV.Random
            R[7] = R[7].new
            R[7] = R[7](R[4])
            R[5][R[2]] = R[7]
            do
                local v3830 = UPVALUES[5]
                R[5] = v3830[7][v3830[6]][7]
            end
            R[7] = UPVALUES[4]
            R[7] = R[7](R[5])
            if R[7] == "table" then
                R[5] = R[5][R[1]]
            else
                R[5] = nil
            end
            R[7] = UPVALUES[4]
            R[7] = R[7](R[5])
            if R[7] == "table" then
                R[7] = R[5][1]
            else
                R[7] = 0
            end
            R[9] = UPVALUES[4]
            R[9] = R[9](R[5])
            R[9] = R[9] == "table"
            if R[9] then
                R[5] = R[5][2]
            else
                R[5] = 0
            end
            do
                local v4589 = UPVALUES[5]
                R[9] = v4589[7][v4589[6]][8]
            end
            R[10] = UPVALUES[4]
            R[10] = R[10](R[9])
            if R[10] == "table" then
                R[1] = R[9][R[1]]
            else
                R[1] = nil
            end
            R[9] = UPVALUES[4]
            R[9] = R[9](R[1])
            R[9] = R[9] == "table"
            if R[9] then
                R[10] = R[1][1]
            else
                R[10] = 10
            end
            R[9] = R[10]
            R[10] = UPVALUES[4]
            R[10] = R[10](R[1])
            if R[10] == "table" then
                R[1] = R[1][2]
            else
                R[1] = 30
            end
            R[12] = 105
            R[10] = ENV.task
            R[10] = R[10].spawn
            do
                local v4353 = v_u_3803
                local v4355 = {}
                v4355[1] = R[5]
                v4355[2] = UPVALUES[8]
                v4355[3] = R[7]
                v4355[4] = UPVALUES[6]
                v4355[5] = R[13]
                v4355[6] = R[2]
                v4355[7] = R[4]
                v4355[8] = R[9]
                v4355[9] = R[1]
                v_u_3803 = v4353
                local v4361 = constructors[204](v4355)
                setfenv(v4361, ENV)
                R[11] = v4361
            end
            R[10](R[11])
            do
                local v4290 = v_u_3803
                if v4290 then
                    for v4291 in next, v4290 do
                        if v4290 then
                            local v4292 = v4290[v4291]
                            if v4292 then
                                v4292[7] = v4292
                                v4292[3] = R[v4291]
                                v4292[6] = 3
                                v4290[v4291] = nil
                            end
                        end
                    end
                end
            end
            return R[2]
        end
    end
    constructors[591] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_897
            R[19] = ...
            if R[19] == nil then
                do
                    local v977 = v_u_897
                    if v977 then
                        for v978 in next, v977 do
                            if v977 then
                                local v979 = v977[v978]
                                if v979 then
                                    v979[7] = v979
                                    v979[3] = R[v978]
                                    v979[6] = 3
                                    v977[v978] = nil
                                end
                            end
                        end
                    end
                end
                return "nil"
            end
            R[15] = ENV.pcall
            R[1] = ENV.table
            R[16] = R[1].clone
            R[17] = R[19]
            R[15], R[16] = R[15](R[16], R[19])
            R[1] = ENV.pcall
            do
                local v1082 = v_u_897
                local v1084 = {}
                v1084[1] = R[19]
                v_u_897 = v1082
                local v1090 = constructors[581](v1084)
                setfenv(v1090, ENV)
                R[3] = v1090
            end
            R[13] = R[1](R[3])
            if R[15] then
                do
                    local v977 = v_u_897
                    if v977 then
                        for v978 in next, v977 do
                            if v977 then
                                local v979 = v977[v978]
                                if v979 then
                                    v979[7] = v979
                                    v979[3] = R[v978]
                                    v979[6] = 3
                                    v977[v978] = nil
                                end
                            end
                        end
                    end
                end
                return "table"
            end
            R[15] = not R[16]
            if R[15] then
                do
                    local v977 = v_u_897
                    if v977 then
                        for v978 in next, v977 do
                            if v977 then
                                local v979 = v977[v978]
                                if v979 then
                                    v979[7] = v979
                                    v979[3] = R[v978]
                                    v979[6] = 3
                                    v977[v978] = nil
                                end
                            end
                        end
                    end
                end
                return "table"
            end
            R[1] = ENV.string
            R[15] = R[1].match
            R[17] = "got %w+"
            R[15] = R[15](R[16], "got %w+")
            if R[15] == nil then
                R[1] = ENV.typeof
                do
                    local v926 = v_u_897
                    if v926 then
                        for v927 in next, v926 do
                            if v926 then
                                local v928 = v926[v927]
                                if v928 then
                                    v928[7] = v928
                                    v928[3] = R[v927]
                                    v928[6] = 3
                                    v926[v927] = nil
                                end
                            end
                        end
                    end
                end
                return R[1](R[19])
            end
            R[1] = ENV.string
            R[14] = R[1].sub
            R[16] = 5
            R[14] = R[14](R[15], 5)
            if R[13] then
                R[1] = UPVALUES[1]
                R[15] = "number"
                R[13] = R[1](R[14], "number")
            else
            end
            if R[13] then
                do
                    local v977 = v_u_897
                    if v977 then
                        for v978 in next, v977 do
                            if v977 then
                                local v979 = v977[v978]
                                if v979 then
                                    v979[7] = v979
                                    v979[3] = R[v978]
                                    v979[6] = 3
                                    v977[v978] = nil
                                end
                            end
                        end
                    end
                end
                return "number"
            end
            do
                local v971 = v_u_897
                if v971 then
                    for v972 in next, v971 do
                        if v971 then
                            local v973 = v971[v972]
                            if v973 then
                                v973[7] = v973
                                v973[3] = R[v972]
                                v973[6] = 3
                                v971[v972] = nil
                            end
                        end
                    end
                end
            end
            return R[14]
        end
    end
    constructors[593] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3803
            R[7] = UPVALUES[2]
            R[6] = "rbxassetid://" .. R[7]
            R[7] = UPVALUES[1]
            R[9] = R[7](R[6])
            R[6] = UPVALUES[4]
            do
                local v4244 = UPVALUES[5]
                R[7] = v4244[7][v4244[6]]
            end
            R[6] = R[6](R[7], "GetAssetFetchStatusChangedSignal", R[9])
            do
                local v4185 = v_u_3803
                local v4187 = {}
                v4187[1] = UPVALUES[6]
                v4187[2] = UPVALUES[7]
                v4187[3] = UPVALUES[8]
                v4187[4] = UPVALUES[2]
                v_u_3803 = v4185
                local v4193 = constructors[130](v4187)
                setfenv(v4193, ENV)
                R[7] = v4193
            end
            R[8] = UPVALUES[3]
            R[8](R[6], R[7])
            do
                local v4487 = v_u_3803
                if v4487 then
                    for v4488 in next, v4487 do
                        if v4487 then
                            local v4489 = v4487[v4488]
                            if v4489 then
                                v4489[7] = v4489
                                v4489[3] = R[v4488]
                                v4489[6] = 3
                                v4487[v4488] = nil
                            end
                        end
                    end
                end
            end
            return
        end
    end
    constructors[599] = function(UPVALUES)
        return function(...)
            local R = {}
            local ENV = getfenv()
            local v_u_3799, v_u_3800, v_u_3801, v_u_3802, v_u_3803
            R[18] = ...
            R[2] = ENV.buffer
            R[2] = R[2].create
            R[13] = R[2](R[18])
            R[16] = R[18] - 4
            R[15] = 0
            R[17] = 1
            v_u_3800 = {[9] = v_u_3801, [5] = v_u_3800, [7] = v_u_3799, [6] = v_u_3802}
            v_u_3801 = 1 + 0
            v_u_3802 = R[16] + 0
            v_u_3799 = 0 - v_u_3801
            do
                v_u_3799 = 0
                local v4238
                v4238 = 0 <= v_u_3802
                if v4238 then
                    R[14] = 0
                    while true do
                        R[15] = UPVALUES[1].NextInteger
                        R[16] = UPVALUES[1]
                        R[17] = 1
                        R[18] = 1114111
                        R[15] = R[15](R[16], 1, 1114111)
                        R[2] = ENV.buffer
                        R[12] = R[2].writeu32
                        R[12](R[13], R[14], R[15])
                        do
                            v_u_3799 = v_u_3799 + 1
                            local v4238
                            v4238 = v_u_3799 <= v_u_3802
                            if not v4238 then
                                R[1] = 16
                                v_u_3799 = v_u_3800[7]
                                v_u_3802 = v_u_3800[6]
                                v_u_3801 = v_u_3800[9]
                                v_u_3800 = v_u_3800[5]
                                R[2] = ENV.buffer
                                R[2] = R[2].tostring
                                do
                                    local v4655 = v_u_3803
                                    if v4655 then
                                        for v4656 in next, v4655 do
                                            if v4655 then
                                                local v4657 = v4655[v4656]
                                                if v4657 then
                                                    v4657[7] = v4657
                                                    v4657[3] = R[v4656]
                                                    v4657[6] = 3
                                                    v4655[v4656] = nil
                                                end
                                            end
                                        end
                                    end
                                end
                                return R[2](R[13])
                            end
                        end
                        R[14] = v_u_3799
                    end
                end
            end
            R[1] = 16
            v_u_3799 = v_u_3800[7]
            v_u_3802 = v_u_3800[6]
            v_u_3801 = v_u_3800[9]
            v_u_3800 = v_u_3800[5]
            R[2] = ENV.buffer
            R[2] = R[2].tostring
            do
                local v4655 = v_u_3803
                if v4655 then
                    for v4656 in next, v4655 do
                        if v4655 then
                            local v4657 = v4655[v4656]
                            if v4657 then
                                v4657[7] = v4657
                                v4657[3] = R[v4656]
                                v4657[6] = 3
                                v4655[v4656] = nil
                            end
                        end
                    end
                end
            end
            return R[2](R[13])
        end
    end
    return constructors[307](ROOT_UPVALUES or {})(...)
end
