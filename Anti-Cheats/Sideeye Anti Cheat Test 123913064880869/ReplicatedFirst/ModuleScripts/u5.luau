-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Shared.u5
-- https://lua.expert

local t1 = {
    FOLDER = "Sideeye_ReplicatedStorage",
    REMOTE = "kv24",
    HANDSHAKE = 65535,
    PROBE = 65534,
    READY = 65533,
    DONE = 255,
    CODES = {
        HB = 0,
        SVC = 1,
        ASSET = 2,
        EXEC = 3,
        TRAP = 4,
        FOCUS = 5,
        ENV = 6,
        CON = 7,
        HOOK = 8,
        THREAD = 9,
        SPY = 10,
        LOG = 11,
        CORE = 12,
        STR = 13,
        CTX = 14,
        DBG = 15,
        PRE = 16,
        SPIKE = 17,
        GUI = 18,
        POISON = 19,
        SELTRAP = 20,
        CASSET = 21,
        FPRINT = 22,
        MOVER = 23,
        HITBOX = 24,
        INTEG = 25,
        GUARD = 26,
        META = 27,
        AIMBOT = 28,
        VOTE = 29
    },
    EXTRA_MAX = 480,
    SALT = {
        HB = 10911,
        DONE = 27957,
        SEAL = 31803,
        PROOF = 1064420057
    },
    HS = {
        SKEW = 30,
        PACKET_SKEW = 45,
        INBOUND_SKEW = 120,
        SEQ_WINDOW = 4096,
        NONCE_TTL = 15,
        ZERO_GRACE = 10,
        MAX_STRIKES = 3
    },
    OVERHEAD = 16,
    GLOBALS = {
        "pcall",
        "xpcall",
        "error",
        "assert",
        "rawget",
        "rawset",
        "rawequal",
        "tostring",
        "tonumber",
        "type",
        "typeof",
        "select",
        "setmetatable",
        "getmetatable",
        "next",
        "pairs",
        "ipairs",
        "require",
        "getfenv",
        "setfenv",
        "newproxy",
        "gcinfo",
        "collectgarbage",
        "unpack",
        "print",
        "warn"
    },
    NATIVES = {
        "game.GetService",
        "game.FindService",
        "game.FindFirstChild",
        "game.IsA",
        "Instance.new",
        "RemoteEvent.FireServer",
        "RemoteFunction.InvokeServer",
        "task.spawn",
        "task.defer",
        "task.wait",
        "task.delay",
        "coroutine.wrap",
        "coroutine.create",
        "game.Destroy",
        "game.GetChildren",
        "game.GetDescendants",
        "game.FindFirstChildOfClass",
        "game.WaitForChild",
        "game.GetPropertyChangedSignal",
        "debug.traceback",
        "LogService.GetLogHistory",
        "Players.GetPlayers",
        "Stats.GetTotalMemoryUsageMb",
        "StarterGui.GetCore",
        "StarterGui.SetCore"
    }
}
local elapsed = os.clock()
local t2 = {
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed,
    elapsed
}

function t1.beat(p1) -- line: 55
    -- upvalues: t2 (copy)
    if type(p1) == "number" and p1 == p1 and p1 >= 1 and p1 <= 16 then
        t2[p1] = os.clock()
    end
end

function t1.staleMask(p2) -- line: 61
    -- upvalues: t2 (copy)
    local v2 = math.max(if type(p2) == "number" and p2 == p2 and p2 > 0 and p2 then p2 else 120, 90)
    local elapsed = os.clock()
    local n1 = 0

    for i = 1, 7 do
        local v3 = t2[i]

        if not v3 or v2 < elapsed - v3 then
            n1 = bit32.bor(n1, (bit32.lshift(1, i)))
        end
    end

    return n1
end

t1.PROBES = { "__index", "__namecall", "__newindex" }

function t1.mix(p3, p4, p5) -- line: 76
    local v5, v6

    if type(p3) ~= "number" or p3 ~= p3 or math.abs(p3) == 1e999 then
        v6 = false
    else
        local v7 = math.floor(p3)

        if v7 then
            v5 = v7
            v6 = true
        else
            v6 = false
        end
    end

    if not v6 then
        v5 = 0
    end

    local v8, v9

    if type(p4) ~= "number" or p4 ~= p4 or math.abs(p4) == 1e999 then
        v9 = false
    else
        local v10 = math.floor(p4)

        if v10 then
            v8 = v10
            v9 = true
        else
            v9 = false
        end
    end

    if not v9 then
        v8 = 0
    end

    local v11, v12

    if type(p5) ~= "number" or p5 ~= p5 or math.abs(p5) == 1e999 then
        v12 = false
    else
        local v13 = math.floor(p5)

        if v13 then
            v11 = v13
            v12 = true
        else
            v12 = false
        end
    end

    if not v12 then
        v11 = 0
    end

    local v15 = bit32.bxor(v11 % 4294967296, 3332679571)

    for _, v16 in ipairs({ v5, v8 }) do
        v15 = bit32.lrotate(bit32.bxor(v15, v16 % 4294967296) * 194229 % 4294967296, 17)
    end

    return (bit32.bxor(v15, (bit32.rshift(v15, 15))))
end

function t1.hash(p6) -- line: 89
    local n2 = 758484428

    for i = 1, #p6 do
        n2 = bit32.lrotate(bit32.bxor(n2, string.byte(p6, i)) * 127957 % 4294967296, 11)
    end

    return n2
end

local band, bxor, bor, lrotate = bit32.band, bit32.bxor, bit32.bor, bit32.lrotate
local lshift, rshift = bit32.lshift, bit32.rshift
local t3 = {
    2050789861, 527107282, 3361614487, 886567264, 2601413690, 1386338548, 3863575324, 230925702
}
local Workspace = game:GetService("Workspace")

function t1.now() -- line: 105
    -- upvalues: Workspace (copy)
    local GetServerTimeNow = Workspace.GetServerTimeNow
    local ok, result = pcall(GetServerTimeNow, Workspace)

    if ok and type(result) == "number" and result == result and math.abs(result) ~= 1e999 then
        return result
    end

    return os.time()
end

function t1.isNonce(p7) -- line: 113
    if type(p7) == "number" and p7 == p7 and p7 >= 1 and p7 <= 4294967295 then
        return p7 == math.floor(p7)
    end

    return false
end

function t1.nonce(p8) -- line: 117
    return (p8 or Random.new()):NextInteger(1, 4294967295)
end

function t1.isFresh(p9, p10) -- line: 121
    -- upvalues: t1 (copy)
    if type(p9) ~= "number" or p9 ~= p9 then
        return false
    end

    return math.abs(t1.now() - p9) <= p10
end

local t4 = {
    "Assets",
    "Cache",
    "Shared",
    "Packages",
    "Bundles",
    "Content",
    "Runtime",
    "Locale",
    "Storage",
    "Library"
}

function t1.camoName(p11) -- line: 128
    -- upvalues: t4 (copy)
    p11 = p11 or Random.new()

    local v24 = table.create(8)

    for i = 1, 8 do
        local v25 = p11:NextInteger(1, 16)

        v24[i] = string.sub("0123456789abcdef", v25, v25)
    end

    return t4[p11:NextInteger(1, #t4)] .. "_" .. table.concat(v24)
end

function t1.isValidDhPub(p12) -- line: 138
    if type(p12) == "number" and p12 == p12 and math.abs(p12) ~= 1e999 and p12 > 0 then
        return p12 < 9E+15
    end

    return false
end

function t1.dhKeypair() -- line: 142
    local v26 = Random.new()
    local v27 = v26:NextInteger(1E+07, 89999999)
    local v28 = v26:NextInteger(1E+07, 99999999)
    local v29 = v27 * 1E+08 + v28

    return v29, v29
end

function t1.dhShared(p13, p14) -- line: 150
    -- upvalues: t1 (copy), bxor (copy), t3 (copy)
    if not (t1.isValidDhPub(p13) and t1.isValidDhPub(p14)) then
        return nil
    end

    local v30 = math.min(p13, p14)
    local v31 = math.max(p13, p14)
    local v32 = v30 % 4294967296
    local v34 = math.floor(v30 / 4294967296) % 4294967296
    local v35 = v31 % 4294967296
    local v37 = math.floor(v31 / 4294967296) % 4294967296
    local v39 = bxor(v32, t3[3])
    local v41 = bxor(v35, t3[7])
    local v43 = bxor(v34, t3[1])
    local v45 = bxor(v37, t3[5])
    local v46 = t1.mix(v39, v41, t3[8])

    return t1.mix(v43, v45, t3[2]) % 2097152 * 4294967296 + v46
end

local function qr(p15, p16, p17, p18, p19) -- line: 169
    -- upvalues: bxor (copy), lrotate (copy)
    p15[p16] = (p15[p16] + p15[p17]) % 4294967296
    p15[p19] = lrotate(bxor(p15[p19], p15[p16]), 16)
    p15[p18] = (p15[p18] + p15[p19]) % 4294967296
    p15[p17] = lrotate(bxor(p15[p17], p15[p18]), 12)
    p15[p16] = (p15[p16] + p15[p17]) % 4294967296
    p15[p19] = lrotate(bxor(p15[p19], p15[p16]), 8)
    p15[p18] = (p15[p18] + p15[p19]) % 4294967296
    p15[p17] = lrotate(bxor(p15[p17], p15[p18]), 7)
end

local function chachaBlock(p20, p21, p22, p23, p24) -- line: 176
    -- upvalues: qr (copy)
    local t5 = {
        2652589095, 1391502297, 1015898549, 3833204499,
        p20[3],
        p20[7],
        p20[1],
        p20[5],
        p20[8],
        p20[2],
        p20[6],
        p20[4],
        p21,
        p22,
        p23,
        p24
    }
    local v59 = table.clone(t5)

    for _ = 1, 10 do
        qr(v59, 1, 5, 9, 13)
        qr(v59, 2, 6, 10, 14)
        qr(v59, 3, 7, 11, 15)
        qr(v59, 4, 8, 12, 16)
        qr(v59, 1, 6, 11, 16)
        qr(v59, 2, 7, 12, 13)
        qr(v59, 3, 8, 9, 14)
        qr(v59, 4, 5, 10, 15)
    end

    for i = 1, 16 do
        v59[i] = (v59[i] + t5[i]) % 4294967296
    end

    return v59
end

t1.chachaBlock = chachaBlock

local function xorStream(p25, p26, p27, p28) -- line: 194
    -- upvalues: band (copy), bxor (copy), rshift (copy), chachaBlock (copy)
    local v60 = #p28
    local v61 = buffer.fromstring(p28)
    local n3 = 0
    local n4 = 1

    while n3 < v60 do
        local v62 = chachaBlock(p25, n4, p26, p27, 10886971)

        for i = 1, 16 do
            if not (n3 + 4 <= v60) then
                local v63 = v62[i]

                while n3 < v60 do
                    buffer.writeu8(v61, n3, (bxor(buffer.readu8(v61, n3), (band(v63, 255)))))
                    v63 = rshift(v63, 8)
                    n3 += 1
                end

                break
            end

            buffer.writeu32(v61, n3, (bxor(buffer.readu32(v61, n3), v62[i])))
            n3 += 4
        end

        n4 += 1
    end

    return buffer.tostring(v61)
end

local function sipRound(p29) -- line: 219
    -- upvalues: bxor (copy), lrotate (copy)
    p29[1] = (p29[1] + p29[2]) % 4294967296
    p29[2] = bxor(lrotate(p29[2], 5), p29[1])
    p29[1] = lrotate(p29[1], 16)
    p29[3] = (p29[3] + p29[4]) % 4294967296
    p29[4] = bxor(lrotate(p29[4], 8), p29[3])
    p29[1] = (p29[1] + p29[4]) % 4294967296
    p29[4] = bxor(lrotate(p29[4], 7), p29[1])
    p29[3] = (p29[3] + p29[2]) % 4294967296
    p29[2] = bxor(lrotate(p29[2], 13), p29[3])
    p29[3] = lrotate(p29[3], 16)
end

local function mac(p30, p31, p32) -- line: 226
    -- upvalues: bxor (copy), bor (copy), lshift (copy), sipRound (copy)
    local t6 = {
        p30,
        p31,
        bxor(1000235713, p30),
        (bxor(3557130152, p31))
    }
    local v84 = #p32
    local v85 = buffer.fromstring(p32)
    local n5 = 0

    while n5 + 4 <= v84 do
        local v86 = buffer.readu32(v85, n5)

        t6[4] = bxor(t6[4], v86)
        sipRound(t6)
        sipRound(t6)
        t6[1] = bxor(t6[1], v86)
        n5 += 4
    end

    local v90 = lshift(v84 % 256, 24)
    local n6 = 0

    while n5 < v84 do
        v90 = bor(v90, (lshift(buffer.readu8(v85, n5), n6)))
        n6 += 8
        n5 += 1
    end

    t6[4] = bxor(t6[4], v90)
    sipRound(t6)
    sipRound(t6)
    t6[1] = bxor(t6[1], v90)
    t6[3] = bxor(t6[3], 165)
    sipRound(t6)
    sipRound(t6)
    sipRound(t6)
    sipRound(t6)

    return (bxor(t6[2], t6[4]))
end

function t1.session(p33, p34, p35, p36, p37) -- line: 252
    -- upvalues: bxor (copy), chachaBlock (copy)
    local function split(p38) -- line: 253
        local v98 = if type(p38) ~= "number" or not p38 then 0 else p38

        return v98 % 4294967296, math.floor(v98 / 4294967296) % 4294967296
    end

    local v101 = if type(p33) ~= "number" or not p33 then 0 else p33
    local v102 = v101 % 4294967296
    local v104 = math.floor(v101 / 4294967296) % 4294967296
    local v105 = if type(p34) ~= "number" or not p34 then 0 else p34
    local v106 = v105 % 4294967296
    local v108 = math.floor(v105 / 4294967296) % 4294967296
    local v109 = if type(p35) ~= "number" or not p35 then 0 else p35
    local v110 = v109 % 4294967296
    local v112 = math.floor(v109 / 4294967296) % 4294967296
    local v113, v114

    if type(p36) == "number" and p36 == p36 then
        local v115 = p36 % 4294967296

        if v115 then
            v113 = v115
            v114 = true
        else
            v114 = false
        end
    else
        v114 = false
    end

    if not v114 then
        v113 = 0
    end

    local v116, v117

    if type(p37) == "number" and p37 == p37 then
        local v118 = p37 % 4294967296

        if v118 then
            v116 = v118
            v117 = true
        else
            v117 = false
        end
    else
        v117 = false
    end

    if not v117 then
        v116 = 0
    end

    local t7 = {
        v112,
        v102,
        v108,
        v113,
        v104,
        v110,
        v106,
        v116
    }

    t7[4] = bxor(t7[4], (bxor(v102, 1849332165)))
    t7[8] = bxor(t7[8], (bxor(v104, 3000244079)))

    local v123 = chachaBlock(t7, 0, 1585261201, v102, v113)
    local v124 = chachaBlock(t7, 1, 2445534795, v104, v116)

    return {
        enc = {
            v123[2],
            v123[5],
            v123[8],
            v123[11],
            v123[14],
            v123[3],
            v123[6],
            v123[9]
        },
        mac = {
            v124[4],
            v124[7]
        },
        chal = v124[10],
        hsk = v124[13]
    }
end

function t1.proof(p39, p40, p41) -- line: 277
    -- upvalues: t1 (copy)
    if type(p39) == "table" then
        return t1.mix(t1.mix(p40, p41, p39.hsk), p39.chal, t1.SALT.PROOF)
    end

    return nil
end

function t1.seal(p42, p43, p44, p45) -- line: 284
    -- upvalues: t1 (copy), bxor (copy), xorStream (copy), mac (copy)
    local v125 = xorStream(p42.enc, p43, p44, p45)
    local v126 = string.pack("<I4d", p44, t1.now())

    return v126 .. v125 .. string.pack("<I4", (mac(bxor(p42.mac[1], p43), p42.mac[2], v126 .. v125)))
end

function t1.open(p46, p47, p48) -- line: 290
    -- upvalues: t1 (copy), bxor (copy), xorStream (copy), mac (copy)
    if type(p46) ~= "table" or type(p48) ~= "string" or #p48 < t1.OVERHEAD then
        return nil
    end

    local v128 = string.sub(p48, 1, 12)
    local v129 = string.sub(p48, 13, -5)

    if string.unpack("<I4", p48, #p48 - 3) ~= mac(bxor(p46.mac[1], p47), p46.mac[2], v128 .. v129) then
        return nil
    end

    local v132, v133 = string.unpack("<I4d", v128)

    return v132, xorStream(p46.enc, p47, v132, v129), v133
end

local function enc(p49, p50) -- line: 304
    -- upvalues: enc (copy)
    local v134 = type(p49)

    if v134 == "boolean" then
        p50[#p50 + 1] = p49 and "T" or "F"
    elseif v134 == "number" then
        p50[#p50 + 1] = "N" .. string.pack("<d", p49)
    elseif v134 == "string" then
        p50[#p50 + 1] = "S" .. string.pack("<s4", p49)
    elseif v134 == "table" then
        local n7 = 0

        for _ in pairs(p49) do
            n7 += 1
        end

        p50[#p50 + 1] = "M" .. string.pack("<I4", n7)

        for v135, v136 in pairs(p49) do
            enc(v135, p50)
            enc(v136, p50)
        end
    else
        p50[#p50 + 1] = "Z"
    end
end

function t1.encode(p51) -- line: 327
    -- upvalues: enc (copy)
    local t8 = {}

    enc(p51, t8)

    return table.concat(t8)
end

local function dec(p52, p53, p54) -- line: 335
    -- upvalues: dec (copy)
    local v137 = (p54 or 0) + 1

    if v137 > 32 or #p52 < p53 then
        return nil, #p52 + 1
    end

    local v138 = string.sub(p52, p53, p53)
    local v139 = p53 + 1

    if v138 == "T" then
        return true, v139
    end

    if v138 == "F" then
        return false, v139
    end

    if v138 == "N" then
        if v139 + 7 > #p52 then
            return nil, #p52 + 1
        end

        return string.unpack("<d", p52, v139)
    end

    if v138 == "S" then
        if v139 + 3 > #p52 then
            return nil, #p52 + 1
        end

        local v140 = string.unpack("<I4", p52, v139)

        if v139 + 3 + v140 > #p52 then
            return nil, #p52 + 1
        end

        return string.unpack("<s4", p52, v139)
    end

    if v138 ~= "M" then
        return nil, v139
    end

    if v139 + 3 > #p52 then
        return nil, #p52 + 1
    end

    local v141, v142 = string.unpack("<I4", p52, v139)

    if v141 > 8192 then
        return nil, #p52 + 1
    end

    local t9 = {}

    for _ = 1, v141 do
        if #p52 < v142 then
            break
        end

        local v143, v144 = dec(p52, v142, v137)
        local v145

        v145, v142 = dec(p52, v144, v137)

        if v143 ~= nil and v143 == v143 then
            t9[v143] = v145
        end
    end

    return t9, v142
end

function t1.decode(p55) -- line: 386
    -- upvalues: dec (copy)
    if type(p55) == "string" and p55 ~= "" then
        local ok, result = pcall(dec, p55, 1, 0)
        local v146 = ok and result or nil

        return v146
    end

    return nil
end

t1.MSG = table.freeze({
    CHALLENGE = 1,
    SCREEN = 2,
    TRAP = 3,
    TOAST = 4,
    FREECAM = 5,
    NOTICE = 6
})
t1.CODES = table.freeze(t1.CODES)
t1.SALT = table.freeze(t1.SALT)
t1.HS = table.freeze(t1.HS)
t1.GLOBALS = table.freeze(t1.GLOBALS)
t1.NATIVES = table.freeze(t1.NATIVES)
t1.PROBES = table.freeze(t1.PROBES)

return table.freeze(t1)
