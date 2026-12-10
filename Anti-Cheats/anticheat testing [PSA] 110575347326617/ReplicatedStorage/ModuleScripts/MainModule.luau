-- Path: 数空행𗉩算和쮂玤.Modules.MainModule
-- https://lua.expert

local _bit32 = bit32

local function rightRotate(p1, p2) -- line: 6
    -- upvalues: _bit32 (copy)
    local v1 = _bit32.rshift(p1, p2)
    local v2 = 32 - p2
    local v3 = _bit32.lshift(p1, v2)

    return (_bit32.bor(v1, v3))
end

local function sha256(p3) -- line: 10
    -- upvalues: _bit32 (copy)
    local t1 = { p3:byte(1, #p3) }
    local v4 = #p3 * 8

    table.insert(t1, 128)

    while (#t1 + 8) % 64 ~= 0 do
        table.insert(t1, 0)
    end

    for i = 7, 0, -1 do
        local v5 = _bit32.rshift(v4, i * 8)

        table.insert(t1, (_bit32.band(v5, 255)))
    end

    local t2 = {
        1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225
    }
    local t3 = {
        1116352408, 1899447441, 3049323471, 3921009573, 961987163, 1508970993, 2453635748, 2870763221,
        3624381080, 310598401, 607225278, 1426881987, 1925078388, 2162078206, 2614888103, 3248222580,
        3835390401, 4022224774, 264347078, 604807628, 770255983, 1249150122, 1555081692, 1996064986,
        2554220882, 2821834349, 2952996808, 3210313671, 3336571891, 3584528711, 113926993, 338241895,
        666307205, 773529912, 1294757372, 1396182291, 1695183700, 1986661051, 2177026350, 2456956037,
        2730485921, 2820302411, 3259730800, 3345764771, 3516065817, 3600352804, 4094571909, 275423344,
        430227734, 506948616, 659060556, 883997877, 958139571, 1322822218, 1537002063, 1747873779,
        1955562222, 2024104815, 2227730452, 2361852424, 2428436474, 2756734187, 3204031479, 3329325298
    }

    for i = 1, #t1, 64 do
        local t4 = {}

        for j = 0, 15 do
            local v7 = t1[i + j * 4]
            local v8 = t1[i + j * 4 + 1]
            local v9 = t1[i + j * 4 + 2]
            local v10 = t1[i + j * 4 + 3]
            local v11 = _bit32.lshift(v7, 24)
            local v12 = _bit32.lshift(v8, 16)
            local v13 = _bit32.lshift(v9, 8)

            t4[j] = _bit32.bor(v11, v12, v13, v10)
        end

        for k = 16, 63 do
            local v14 = t4[k - 15]
            local v15 = _bit32.rshift(v14, 7)
            local v16 = _bit32.lshift(v14, 25)
            local v17 = _bit32.bor(v15, v16)
            local v18 = t4[k - 15]
            local v19 = _bit32.rshift(v18, 18)
            local v20 = _bit32.lshift(v18, 14)
            local v21 = _bit32.bor(v19, v20)
            local v22 = t4[k - 15]
            local v23 = _bit32.rshift(v22, 3)
            local v24 = _bit32.bxor(v17, v21, v23)
            local v25 = t4[k - 2]
            local v26 = _bit32.rshift(v25, 17)
            local v27 = _bit32.lshift(v25, 15)
            local v28 = _bit32.bor(v26, v27)
            local v29 = t4[k - 2]
            local v30 = _bit32.rshift(v29, 19)
            local v31 = _bit32.lshift(v29, 13)
            local v32 = _bit32.bor(v30, v31)
            local v33 = t4[k - 2]
            local v34 = _bit32.rshift(v33, 10)
            local v35 = _bit32.bxor(v28, v32, v34)

            t4[k] = (t4[k - 16] + v24 + t4[k - 7] + v35) % 4294967296
        end

        local v36, v37, v38, v39, v40, v41, v42, v43 = table.unpack(t2)

        for n = 0, 63 do
            local v44 = _bit32.rshift(v40, 6)
            local v45 = _bit32.lshift(v40, 26)
            local v46 = _bit32.bor(v44, v45)
            local v47 = _bit32.rshift(v40, 11)
            local v48 = _bit32.lshift(v40, 21)
            local v49 = _bit32.bor(v47, v48)
            local v50 = _bit32.rshift(v40, 25)
            local v51 = _bit32.lshift(v40, 7)
            local v52 = _bit32.bor(v50, v51)
            local v53 = _bit32.bxor(v46, v49, v52)
            local v54 = _bit32.band(v40, v41)
            local v55 = _bit32.bnot(v40)
            local v56 = _bit32.band(v55, v42)
            local v57 = _bit32.bxor(v54, v56)
            local v58 = (v43 + v53 + v57 + t3[n + 1] + t4[n]) % 4294967296
            local v59 = _bit32.rshift(v36, 2)
            local v60 = _bit32.lshift(v36, 30)
            local v61 = _bit32.bor(v59, v60)
            local v62 = _bit32.rshift(v36, 13)
            local v63 = _bit32.lshift(v36, 19)
            local v64 = _bit32.bor(v62, v63)
            local v65 = _bit32.rshift(v36, 22)
            local v66 = _bit32.lshift(v36, 10)
            local v67 = _bit32.bor(v65, v66)
            local v68 = _bit32.bxor(v61, v64, v67)
            local v69 = _bit32.band(v36, v37)
            local v70 = _bit32.band(v36, v38)
            local v71 = _bit32.band(v37, v38)
            local v72 = (v68 + _bit32.bxor(v69, v70, v71)) % 4294967296
            local v73 = (v39 + v58) % 4294967296

            v36, v37, v38, v39, v40, v41, v42, v43 = (v58 + v72) % 4294967296, v36, v37, v38, v73, v40, v41, v42
        end

        t2[1] = (t2[1] + v36) % 4294967296
        t2[2] = (t2[2] + v37) % 4294967296
        t2[3] = (t2[3] + v38) % 4294967296
        t2[4] = (t2[4] + v39) % 4294967296
        t2[5] = (t2[5] + v40) % 4294967296
        t2[6] = (t2[6] + v41) % 4294967296
        t2[7] = (t2[7] + v42) % 4294967296
        t2[8] = (t2[8] + v43) % 4294967296
    end

    return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", t2[1], t2[2], t2[3], t2[4], t2[5], t2[6], t2[7], t2[8])
end

return sha256
