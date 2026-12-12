 

local t1 = {
    function(_, p2) -- line: 1
        return function(p3, p4) -- line: 1
            -- upvalues: p2 (copy)
            local v1, v2
            local n1 = 58
            local v3, v4, v5

            while true do
                if n1 < 70 then
                    if n1 < 58 then
                        if n1 > 2 then
                            n1 = 54 / n1
                            v3 = 0
                        else
                            p2[3][2][p2[3][3]] = v3
                            n1 = if p4 then 246 else 70
                            v3 = p4
                        end
                    elseif n1 > 58 then
                        n1 = 241
                        v5 = p2[3][2][p2[3][3]]
                    else
                        local v6 = buffer.create(7)
                        local writeu8 = buffer.writeu8
                        local v7 = if p3 then 241 else 61

                        v1 = v6
                        v2 = 0
                        n1 = v7
                        v3 = writeu8
                        v4 = v6
                        v5 = p3
                    end

                    continue
                end

                if n1 <= 120 then
                    if n1 >= 80 then
                        if n1 <= 80 then
                            n1 = 9600 / n1
                            v5 = p2[2][2][p2[2][3]]
                        else
                            local v8 = p2[1][2][p2[1][3]]

                            v3(v4, v2, v5 + v8)
                            buffer.writeu8(v1, 5, v8)

                            local _buffer = buffer
                            local v9 = p2[4][2][p2[4][3]]
                            local writeu8 = _buffer.writeu8
                            local Value = v9.PreferredInput.Value

                            writeu8(v1, 6, Value)
                            v2 = 6
                            n1 = p3 and n1 + -118 or n1 + -93
                            v3 = p3
                            v4 = v1
                            v5 = Value
                        end
                    else
                        n1 = 246
                        v3 = 0
                    end

                    continue
                end

                if n1 > 241 then
                    break
                end

                v3(v4, v2, v5)

                local writeu32 = buffer.writeu32
                local v10 = if p4 then 120 else 19280 / n1

                v2 = 1
                n1 = v10
                v3 = writeu32
                v4 = v1
                v5 = p4
            end

            local v11 = p2[2][2]
            local v12 = p2[2][3]
            local v13 = p2[1][2][p2[1][3]]

            v11[v12] = v3

            local v14 = v13 + 1

            p2[1][2][p2[1][3]] = v14

            local v15 = p2[1][2][p2[1][3]] % 256

            p2[1][2][p2[1][3]] = v15

            return v1
        end
    end,
    function(_, p6) -- line: 1
        return function() -- line: 1
            -- upvalues: p6 (copy)
            local v16 = p6[1][2][p6[1][3]]
            local t2 = {}

            t2[p6[2][2][p6[2][3]]] = {}
            v16.Fire(v16, t2)
        end
    end,
    function(_, p8) -- line: 1
        return function() -- line: 1
            -- upvalues: p8 (copy)
            local v17 = debug.info(2, "f")

            p8[1][2][p8[1][3]] = v17
        end
    end,
    function(p9) -- line: 1
        return function(p10) -- line: 1
            -- upvalues: p9 (copy)
            local t3 = {
                [3] = 1,
                [1] = nil
            }

            t3[2] = t3

            local v18 = p9:x({ t3 })

            xpcall(p10, v18)

            return t3[2][t3[3]]
        end
    end,
    function(p11, p12) -- line: 1
        return function(p13, ...) -- line: 1
            -- upvalues: p11 (copy), p12 (copy)
            local v19 = p12[2][2][p12[2][3]]
            local v20 = p12[1][2][p12[1][3]]

            v20.Parent = v19

            local FireServer = v20.FireServer
            local v21 = p11.h(...)

            FireServer(v20, p13, p11.i(v21))
            p12[1][2][p12[1][3]].Parent = nil
        end
    end,
    function(p14, p15) -- line: 1
        return function() -- line: 1
            -- upvalues: p14 (copy), p15 (copy)
            local n2 = 28
            local v22

            while true do
                if n2 < 123 then
                    if n2 <= 28 then
                        local v23 = p15[3][2][p15[3][3]] + 1
                        local v24 = p15[3][2]
                        local v25 = p15[3][3]
                        local _debug = debug

                        v24[v25] = v23
                        v22 = _debug.info(6, "f")
                        n2 = if v22 then 228 else 123
                    else
                        local v27 = p15[1][2][p15[1][3]]

                        v22 = p15[2][2][p15[2][3]]

                        local v28 = v27()
                        local _PSA_ID = PSA_ID

                        n2 += 185

                        local v29 = p14.h(_PSA_ID(18))

                        v22(v28, p14.i(v29))
                    end

                    continue
                end

                if n2 <= 228 then
                    if n2 <= 123 then
                        n2 = 228
                        v22 = not debug.info(5, "f")
                    else
                        n2 = v22 and n2 + -158 or n2 + 27
                    end

                    continue
                end

                break
            end

            return ""
        end
    end
}

local function F(p16, p17, p18, ...) -- line: 1
    local v30, v31, v32, v33
    local n3 = 6
    local v34

    while true do
        if not (n3 >= 69) then
            if n3 > 31 then
                n3 = if n3 < 37 then v33 < v32 and 59 - n3 or 115
                    elseif n3 <= 37 then if v31 <= 0 then 66 else 285 - n3
                    elseif v32 < v33 then 23
                    else 248
            elseif n3 <= 23 then
                if n3 < 11 then
                    local v35 = #p17
                    local v36 = v35 - 1
                    local v37 = if v36 == v36 then 205 else 23

                    v30 = v35
                    v31 = 1
                    v32 = 0
                    v33 = v36
                    n3 = v37
                    v34 = p16
                elseif n3 <= 11 then
                    if v31 == v31 then
                        n3 += 237
                    else
                        n3 = 23
                    end
                else
                    v32 = v34[p18]
                    v31 = p16.h(...)
                    v33 = v34
                    n3 = 121
                end
            else
                n3 = v32 < v33 and 713 / n3 or 42 - n3
            end

            continue
        end

        if not (n3 <= 140) then
            if n3 > 205 then
                local v38 = (100129 * v32 + 20969) % v30

                n3 = 17112 / n3
                v34[p17[v38 + 1]] = v34[v32 + 1]
            elseif n3 <= 170 then
                if v31 <= 0 then
                    n3 = 31
                else
                    n3 += -159
                end
            else
                local v39 = v31 > 0
                local v40 = if v39 then 241 - n3 else nil

                if not v39 or not v40 then
                    n3 += -90
                else
                    n3 = v40
                end
            end

            continue
        end

        if not (n3 >= 121) then
            if n3 > 69 then
                n3 = v31 ~= v31 and 7590 / n3 or 152 - n3
            else
                v32 += v31
                n3 = if v31 > 0 then 140 else 11730 / n3
            end

            continue
        end

        if n3 <= 121 then
            break
        end

        n3 = if v33 < v32 then 23 else 23800 / n3
    end

    local v41 = p16.h(v32(v33, p16.i(v31)))

    return p16.i(v41)
end

t1.F = F

local function v42(p19, p20) -- line: 1
    return function() -- line: 1
        -- upvalues: p19 (copy), p20 (copy)
        local v43, v44, v45, Connected, t4, v46, v47, v48, v49, v50
        local n4 = 138

        while true do
            if not (n4 >= 166) then
                if n4 < 98 then
                    if n4 >= 46 then
                        if n4 < 84 then
                            if n4 <= 46 then
                                local v51 = #v47
                                local v52 = t4[2]
                                local v53 = t4[3]
                                local v54 = t4[2][t4[3]] + v51
                                local v55 = p20[2][2][p20[2][3]]

                                v52[v53] = v54

                                local v56 = v55.GetAssetFetchStatus(v55, v47)
                                local _Enum = Enum
                                local AssetFetchStatus = _Enum.AssetFetchStatus
                                local Success = AssetFetchStatus.Success

                                n4 = if v56 == Success then 230 else 2
                                v44 = v56
                                v45 = _Enum
                                Connected = Success
                                v49 = AssetFetchStatus
                            else
                                v48, v47 = v43(v46, v48)
                                v50 = v48
                                n4 = if v48 ~= nil then 248 else 176
                            end
                        elseif n4 <= 84 then
                            local _debug = debug

                            v49 = v44[2]

                            local v57 = p20[6][2][p20[6][3]]
                            local t5 = {}
                            local info = _debug.info
                            local v58 = p19.h(info(v47, "slna"))

                            p19.j(t5, 1, p19.i(v58))
                            n4 = 18732 / n4
                            v45 = v57.JSONEncode(v57, t5)
                            Connected = v49 ~= v45
                        else
                            n4 = if v43 then 232 else 21526 / n4
                        end
                    elseif n4 <= 39 then
                        if n4 < 9 then
                            local v59, v60 = v43(v46, v48)

                            n4 = if v59 == nil then 152 else 46
                            v47 = v60
                            v48 = v59
                            v50 = v59
                        elseif n4 <= 9 then
                            local v61 = p20[10][2][p20[10][3]]
                            local v62, v63, v64 = p19.g(v61, nil, nil)
                            local v65, v66 = v62(v63, v64)

                            v43 = v62
                            v46 = v63
                            v47 = v66
                            v48 = v65
                            v50 = v65
                            n4 = v65 == nil and 185 - n4 or 248
                        else
                            v44 = p20[5][2][p20[5][3]]
                            Connected = p20[4][2][p20[4][3]]()

                            local _PSA_ID = PSA_ID

                            v49 = p19.h(_PSA_ID(17))
                            n4 += 30
                            v45 = 17
                            v44(Connected, p19.i(v49))
                        end
                    else
                        local v67 = p20[3][2][p20[3][3]]
                        local v68, v69, v70 = p19.g(v67, nil, nil)
                        local v71, v72 = v68(v69, v70)

                        n4 = if v71 == nil then 166 else 9135 / n4
                        v43 = v68
                        v46 = v69
                        v47 = v72
                        v48 = v71
                        v50 = v71
                    end
                elseif n4 < 138 then
                    if n4 <= 124 then
                        if n4 <= 110 then
                            if n4 <= 98 then
                                Connected = p20[5][2][p20[5][3]]
                                v49 = p20[4][2][p20[4][3]]()

                                local _PSA_ID = PSA_ID

                                n4 += 153
                                v45 = p19.h(_PSA_ID(15))
                                Connected(v49, p19.i(v45))
                            else
                                local v73 = #v44[2]
                                local v74 = t4[2]
                                local v75 = t4[3]

                                v49 = v44[2]

                                local v77 = t4[2][t4[3]] + v73
                                local v78 = v43[v47]

                                v74[v75] = v77

                                local v79 = v49 ~= v78

                                n4 = if v79 then 223 else 9240 / n4
                                v45 = v78
                                Connected = v79
                            end
                        else
                            local t6 = {
                                [3] = 1,
                                [1] = 0
                            }

                            t6[2] = t6

                            local v80 = p20[11][2][p20[11][3]]
                            local v81, v82, v83 = p19.g(v80, nil, nil)
                            local v84, v85 = v81(v82, v83)

                            v43 = v81
                            t4 = t6
                            v46 = v82
                            v47 = v85
                            v48 = v84
                            v50 = v84
                            n4 = v84 == nil and 276 - n4 or 5704 / n4
                        end
                    else
                        n4 += 124
                        v45 = v49.find(v49, "stack overflow", 1, true)
                    end
                elseif n4 >= 155 then
                    if n4 <= 155 then
                        local v86, v87 = v46(v48, v50)

                        n4 = if v86 == nil then 9 else n4 + -45
                        v44 = v87
                        v47 = v86
                        v50 = v86
                    else
                        n4 = 14852 / n4
                        v43 = shared
                    end
                elseif n4 > 138 then
                    local v88 = p20[7][2][p20[7][3]]
                    local v89, v90, v91 = p19.g(v88, nil, nil)
                    local v92, v93 = v89(v90, v91)

                    n4 = if v92 == nil then 45 else 221
                    v43 = v89
                    v46 = v90
                    v47 = v93
                    v48 = v92
                    v50 = v92
                else
                    n4 = 124
                end

                continue
            end

            if n4 >= 229 then
                if n4 > 236 then
                    if n4 > 251 then
                        n4 = if v45 then 189 else 155
                    elseif n4 > 248 then
                        local ok, result = pcall(v44[1])
                        local v96 = not ok

                        n4 = if v96 then 128 else 252
                        v45 = v96
                        Connected = ok
                        v49 = result
                    else
                        local v97 = t4[2]
                        local v98 = t4[3]
                        local v99 = t4[2][t4[3]] + 1

                        Connected = v47.Connected
                        v97[v98] = v99
                        v44 = not Connected
                        n4 = if v44 then 39 else 69
                    end
                elseif n4 <= 231 then
                    if n4 <= 230 then
                        if n4 > 229 then
                            local v100 = p20[4][2][p20[4][3]]

                            v44 = p20[5][2][p20[5][3]]
                            Connected = v100()

                            local _PSA_ID = PSA_ID

                            n4 += -228
                            v49 = p19.h(_PSA_ID(2))
                            v45 = 2
                            v44(Connected, p19.i(v49))
                        else
                            local v101 = p20[1][2][p20[1][3]]()
                            local v102 = p20[8][2][p20[8][3]]
                            local v103, v104, v105 = p19.g(v102, nil, nil)
                            local v106, v107 = v103(v104, v105)

                            n4 = if v106 == nil then 9 else 110
                            v43 = v101
                            v44 = v107
                            v46 = v103
                            v47 = v106
                            v48 = v104
                            v50 = v106
                        end
                    else
                        v44 = p20[5][2][p20[5][3]]
                        Connected = p20[4][2][p20[4][3]]()

                        local _PSA_ID = PSA_ID

                        v49 = p19.h(_PSA_ID(3))
                        v45 = 3
                        n4 = 174
                        v44(Connected, p19.i(v49))
                    end
                elseif n4 > 232 then
                    local v108, v109 = v43(v46, v48)

                    v47 = v109
                    v48 = v108
                    v50 = v108
                    n4 = v108 == nil and 402 - n4 or 47908 / n4
                else
                    local v110 = p20[4][2][p20[4][3]]

                    v43 = p20[5][2][p20[5][3]]
                    v46 = v110()

                    local _PSA_ID = PSA_ID

                    n4 += -3
                    v48 = p19.h(_PSA_ID(14))
                    v50 = 14
                    v43(v46, p19.i(v48))
                end

                continue
            end

            if not (n4 <= 189) then
                if n4 >= 221 then
                    if n4 <= 221 then
                        local v111 = #v47
                        local v112 = t4[2]
                        local v113 = t4[3]
                        local _game = game

                        v112[v113] = t4[2][t4[3]] + v111

                        local v114 = _game.FindService(_game, v47)

                        n4 = if v114 then 231 else 395 - n4
                        v44 = v114
                        Connected = _game
                        v49 = v47
                    else
                        n4 = if Connected then 98 else 55973 / n4
                    end
                else
                    local v115 = t4[2]
                    local v116 = t4[3]
                    local v117 = t4[2][t4[3]] + 1
                    local _coroutine = coroutine

                    v115[v116] = v117
                    v44 = _coroutine.status(v47)
                    Connected = "suspended"
                    n4 = v44 ~= "suspended" and n4 + -16 or n4 + 33
                end

                continue
            end

            if n4 < 176 then
                if n4 > 166 then
                    local v119, v120 = v43(v46, v48)

                    v47 = v120
                    v48 = v119
                    v50 = v119
                    n4 = v119 == nil and 7830 / n4 or 395 - n4
                else
                    v43 = _G

                    local v121 = if v43 then 15604 / n4 else nil

                    n4 = if not v43 or not v121 then 158 else v121
                end
            elseif n4 > 187 then
                local v122 = p20[4][2][p20[4][3]]

                v45 = p20[5][2][p20[5][3]]

                local v123 = v122()

                n4 += -34

                local _PSA_ID = PSA_ID
                local v124 = p19.h(_PSA_ID(16))

                v45(v123, p19.i(v124))
            elseif n4 <= 176 then
                local t7 = {
                    [3] = 1,
                    [1] = newproxy(true)
                }

                t7[2] = t7

                local v125 = getmetatable(t7[2][t7[3]])

                v125.__tostring = p19:D({
                    p20[4],
                    p20[5],
                    t4
                })
                v125.metatable = false
                p19:E({
                    p20[9],
                    t7
                })()

                local v126 = p20[4][2][p20[4][3]]
                local v127 = t4[2][t4[3]]
                local v128 = p20[5][2][p20[5][3]]
                local v129 = v126(0, v127)
                local _PSA_ID = PSA_ID

                v48 = p19.h(_PSA_ID(1))
                v128(v129, p19.i(v48))
                v43 = task.wait
                v46 = 1
                v50 = 1
                n4 = 124
                v43(1)
            else
                n4 += 49

                local v130 = p20[4][2][p20[4][3]]

                v44 = p20[5][2][p20[5][3]]
                Connected = v130()

                local _PSA_ID = PSA_ID

                v49 = p19.h(_PSA_ID(13))
                v45 = 13
                v44(Connected, p19.i(v49))
            end
        end
    end
end

local function v131(_) -- line: 1
    return function() -- line: 1
        return game._
    end
end

local function v132(p22, p23) -- line: 1
    return function(p24, p25) -- line: 1
        -- upvalues: p22 (copy), p23 (copy)
        local t8 = {
            [3] = 1,
            [1] = p24
        }

        t8[2] = t8

        local t9 = {
            [3] = 1,
            [1] = p25
        }

        t9[2] = t9

        local _table = table
        local v133 = p23[1][2][p23[1][3]]
        local insert = _table.insert
        local spawn = task.spawn
        local v134 = p22:w({ t9, t8 })
        local v135 = p22.h(spawn(v134))

        insert(v133, p22.i(v135))
    end
end

local function v136(_, p27) -- line: 1
    return function() -- line: 1
        -- upvalues: p27 (copy)
        local n5 = 112
        local v137

        while true do
            if not (n5 < 137) then
                if n5 < 158 then
                    n5 = 213
                    task.wait()
                elseif n5 <= 158 then
                    n5 = 7900 / n5

                    local v138 = p27[4][2][p27[4][3]] + 1

                    p27[4][2][p27[4][3]] = v138
                elseif not v137[1] then
                    n5 = 74
                else
                    n5 += -76
                end

                continue
            end

            if not (n5 <= 74) then
                local v139 = p27[3][2][p27[3][3]] + 1
                local v140 = p27[3][2]
                local v141 = p27[3][3]
                local v142 = p27[1][2][p27[1][3]]
                local _setmetatable = setmetatable
                local t10 = {}
                local v143 = p27[2][2][p27[2][3]]

                v140[v141] = v139
                t10[1] = v143
                t10[2] = v142
                v137 = _setmetatable(t10, {
                    __mode = "v",
                    __metatable = false
                })
                n5 = 137
                p27[1][2][p27[1][3]] = nil
                continue
            end

            if not (n5 > 50) then
                break
            end

            task.wait(0.5)
            n5 = #v137 ~= 0 and 11692 / n5 or 50
        end

        local v144 = p27[3][2][p27[3][3]] - 1

        p27[3][2][p27[3][3]] = v144
    end
end

local function v145(p28, p29) -- line: 1
    return function() -- line: 1
        -- upvalues: p28 (copy), p29 (copy)
        local v146 = p29[1][2][p29[1][3]]((p28:y()))
        local v147 = p28:A()
        local v148 = p29[1][2][p29[1][3]](v147)
        local v149 = p28:z()
        local v150 = p29[1][2][p29[1][3]](v149)
        local t12 = {}

        t12[buffer.create] = "[\"[C]\",-1,\"create\",0,true]"
        t12[CFrame.new] = "[\"[C]\",-1,\"new\",0,true]"
        t12[coroutine.status] = "[\"[C]\",-1,\"status\",0,true]"
        t12[coroutine.wrap] = "[\"[C]\",-1,\"wrap\",0,true]"
        t12[debug.info] = "[\"[C]\",-1,\"info\",0,true]"
        t12[debug.traceback] = "[\"[C]\",-1,\"traceback\",0,true]"
        t12[v146] = "[\"[C]\",-1,\"\",0,true]"
        t12[v148] = "[\"[C]\",-1,\"\",0,true]"
        t12[v150] = "[\"[C]\",-1,\"\",0,true]"
        t12[getfenv] = "[\"[C]\",-1,\"getfenv\",0,true]"
        t12[Instance.new] = "[\"[C]\",-1,\"new\",0,true]"
        t12[os.clock] = "[\"[C]\",-1,\"clock\",0,true]"
        t12[pcall] = "[\"[C]\",-1,\"pcall\",0,true]"

        return t12
    end
end

local function v151(p30, p31) -- line: 1
    return function() -- line: 1
        -- upvalues: p30 (copy), p31 (copy)
        local n6 = 45

        while true do
            if n6 > 45 then
                local _task = task
                local v152 = p31[1][2][p31[1][3]]
                local v153 = p31[2][2][p31[2][3]]
                local spawn = _task.spawn
                local Wait = v153.Wait
                local v154 = p30.h(Wait(v153))

                spawn(v152, p30.i(v154))
            end

            n6 = 175
        end
    end
end

local function v155(_) -- line: 1
    return function() -- line: 1
        local _game = game

        _game._(_game)
    end
end

local function v156(p33, p34) -- line: 1
    return function() -- line: 1
        -- upvalues: p33 (copy), p34 (copy)
        local n7 = 60
        local v157, t14, t15
        local t13

        while true do
            if not (n7 <= 126) then
                if n7 >= 150 then
                    if n7 > 150 then
                        local v158 = p34[4][2][p34[4][3]]
                        local v159 = p34[1][2][p34[1][3]]()
                        local _PSA_ID = PSA_ID
                        local v160 = p33.h(_PSA_ID(8))

                        n7 = 58
                        v158(v159, p33.i(v160))
                    else
                        local wait = task.wait

                        n7 += -24
                        wait()
                    end
                elseif n7 <= 134 then
                    if t15[2][t15[3]] == 0 then
                        n7 += -47
                    else
                        n7 = 72
                    end
                else
                    t14 = {
                        [3] = 1,
                        [1] = 0
                    }
                    t14[2] = t14
                    t13 = {
                        [3] = 1,
                        [1] = 0
                    }
                    t13[2] = t13
                    n7 += 7
                    t15 = {
                        [3] = 1,
                        [1] = 0
                    }
                    t15[2] = t15
                    p33:B({
                        t13,
                        p34[3],
                        t15,
                        p34[2],
                        t14,
                        p34[5]
                    })()
                end

                continue
            end

            if n7 > 72 then
                if n7 > 87 then
                    n7 = if t13[2][t13[3]] == 0 then 134 else 276 - n7
                else
                    n7 = 145 - n7
                    v157 = 0
                end

                continue
            end

            if n7 <= 60 then
                if n7 > 58 then
                    v157 = 0
                else
                    local v161 = p34[4][2][p34[4][3]]
                    local v162 = p34[1][2][p34[1][3]](1, t14[2][t14[3]])
                    local _PSA_ID = PSA_ID
                    local v163 = p33.h(_PSA_ID(1))

                    v161(v162, p33.i(v163))

                    local LocalScript = game.LocalScript

                    LocalScript.Destroy(LocalScript)

                    local LocalScript2 = p34[5][2][p34[5][3]].LocalScript

                    LocalScript2.Destroy(LocalScript2)
                    task.wait(1)
                end

                n7 = 143
            else
                v157 += 1
                n7 = if v157 == 3 then 152 else 58
            end
        end
    end
end

local function v165(p35, p36) -- line: 1
    return function(p37) -- line: 1
        -- upvalues: p35 (copy), p36 (copy)
        local n8 = 179

        while n8 <= 179 do
            if n8 > 175 then
                n8 = if p37 == Enum.AssetFetchStatus.Success then 175 else 215
            else
                local v166 = p36[1][2][p36[1][3]]
                local v167 = p36[2][2][p36[2][3]]()
                local _PSA_ID = PSA_ID
                local v168 = p35.h(_PSA_ID(2))

                n8 = 215
                v166(v167, p35.i(v168))
            end
        end
    end
end

local function v169(_) -- line: 1
    return function() -- line: 1
        game._ = nil
    end
end

local function v170(p39, p40) -- line: 1
    return function(...) -- line: 1
        -- upvalues: p39 (copy), p40 (copy)
        local v171 = p40[1][2][p40[1][3]]
        local v172 = p39.h(...)
        local v173 = p39.h(v171(p39.i(v172)))

        return p39.i(v173)
    end
end

local function v174(p41, p42) -- line: 1
    return function(p43) -- line: 1
        -- upvalues: p41 (copy), p42 (copy)
        local n9 = 221

        while true do
            if n9 > 57 then
                local _table = table
                local Name = p43.Name
                local v175 = p42[3][2][p42[3][3]]

                n9 = if _table.find(v175, Name) then 57 else 20
                continue
            end

            if n9 <= 20 then
                break
            end

            local v176 = p42[1][2][p42[1][3]]
            local v177 = p42[2][2][p42[2][3]]
            local v178 = v176()
            local _PSA_ID = PSA_ID
            local v179 = p41.h(_PSA_ID(3))

            n9 = 20
            v177(v178, p41.i(v179))
        end
    end
end

local function v180(p44, ...) -- line: 1
    return p44:k()(...)
end

local v183 = (function() -- line: 1
    local _type = type
    local _getmetatable = getmetatable
    local _pairs = pairs

    return function(p45, p46, p47) -- line: 1
        -- upvalues: _type (copy), _getmetatable (copy), _pairs (copy)
        if _type(p45) == "function" then
            return p45, p46, p47
        end

        local v182 = _getmetatable(p45)

        if v182 ~= nil and v182.__iter ~= nil then
            return v182.__iter(p45)
        end

        if (v182 and v182.__call) == nil and _type(p45) == "table" then
            return _pairs(p45)
        end

        return p45, p46, p47
    end
end)()

t1 = {
    F = F,
    t1[1],
    t1[2],
    t1[3],
    t1[4],
    t1[5],
    t1[6],
    v42,
    v131,
    v132,
    v136,
    v145,
    v151,
    v155,
    v156,
    v165,
    v169,
    v170,
    v174,
    v180,
    v183
}

local v185 = (function() -- line: 1
    local function m(p48, p49, p50) -- line: 1
        -- upvalues: m (copy)
        if p50 < p49 then
            return
        end

        return p48[p49], m(p48, p49 + 1, p50)
    end

    return function(p51) -- line: 1
        -- upvalues: m (copy)
        return m(p51[1], 1, p51[2])
    end
end)()

t1.i = v185

local function v186(_) -- line: 1
    return function() -- line: 1
    end
end

local function v187(p53, p54) -- line: 1
    return function() -- line: 1
        -- upvalues: p53 (copy), p54 (copy)
        local v188, v189, v190
        local n10 = 96
        local v191, t16, insert, v192

        while true do
            if n10 > 96 then
                if n10 >= 160 then
                    if n10 > 177 then
                        local _table = table
                        local v193 = t16[2][t16[3]]

                        n10 = 17390 / n10
                        _table.insert(v193, v191)
                    elseif n10 > 160 then
                        local v194 = t16[2][t16[3]]
                        local v195, v196, v197 = p53.g(v194, nil, nil)
                        local v198, v199 = v195(v196, v197)

                        v188 = v195
                        v189 = v199
                        v190 = v198
                        n10 = v198 == nil and 268 - n10 or 80
                        v192 = v196
                    else
                        local v200 = p54[6][2][p54[6][3]]
                        local v201, v202, v203 = v200.GetPlayers(v200)
                        local v204

                        v188, v192, v204 = p53.g(v201, v202, v203)
                        v190, v189 = v188(v192, v204)

                        if v190 ~= nil then
                            n10 += -135
                        else
                            n10 = 177
                        end
                    end
                elseif n10 >= 126 then
                    if n10 > 126 then
                        local Character = v189.Character

                        insert = Character
                        n10 = if Character then 122 else 13912 / n10
                    else
                        v190, v189 = v188(v192, v190)

                        local v205 = v190 == nil
                        local v206 = if v205 then n10 + -35 else nil

                        n10 = if not v205 or not v206 then 206 - n10 else v206
                    end
                else
                    v191 = insert.FindFirstChild(insert, "Humanoid")
                    n10 = v191 and 307 - n10 or n10 + -28
                end

                continue
            end

            if n10 <= 80 then
                if n10 <= 62 then
                    if n10 < 32 then
                        insert = p54[4][2][p54[4][3]]
                        n10 = if v189 == insert then 2350 / n10 else 148
                    elseif n10 > 32 then
                        local v209 = p54[5][2][p54[5][3]] + #v189
                        local v210 = p54[5][2]
                        local v211 = p54[5][3]
                        local _table = table

                        v210[v211] = v209

                        local _game = game

                        v191 = t16[2][t16[3]]
                        insert = _table.insert

                        local GetService = _game.GetService
                        local v212 = p53.h(GetService(_game, v189))

                        n10 = 32
                        insert(v191, p53.i(v212))
                    else
                        local v213, v214 = v188(v192, v190)

                        v189 = v214
                        v190 = v213
                        n10 = v213 == nil and n10 + 128 or 62
                    end
                else
                    v189 = {
                        [3] = 1,
                        [1] = v189
                    }
                    n10 = 10080 / n10
                    v189[2] = v189

                    local _task = task

                    v191 = p53:C({
                        v189,
                        t16,
                        p54[1],
                        p54[3]
                    })
                    insert = _task.spawn
                    insert(v191)
                end

                continue
            end

            if n10 >= 94 then
                if n10 > 94 then
                    local v215 = UserSettings()
                    local LocalScript = Instance.new("LocalScript", game)
                    local new = Instance.new
                    local v216 = p54[6][2][p54[6][3]]
                    local v217 = p53.h(new("LocalScript", v216))
                    local t17 = {}

                    t17[1] = v215
                    t17[2] = LocalScript
                    p53.j(t17, 3, p53.i(v217))

                    local t18 = {
                        [3] = 1,
                        [1] = t17
                    }

                    t18[2] = t18

                    local v218 = p54[2][2][p54[2][3]]
                    local v219, v220, v221 = p53.g(v218, nil, nil)

                    v192 = v220

                    local v222, v223 = v219(v220, v221)
                    local v224 = if v222 == nil then 160 else 62

                    v188 = v219
                    v189 = v223
                    v190 = v222
                    n10 = v224
                    t16 = t18
                    insert = v216
                else
                    v190, v189 = v188(v192, v190)

                    local v225 = v190 == nil
                    local v226 = if v225 then 271 - n10 else nil

                    if not v225 or not v226 then
                        n10 += -69
                    else
                        n10 = v226
                    end
                end

                continue
            end

            break
        end

        table.clear(t16[2][t16[3]])
        t16[2][t16[3]] = nil
    end
end

t1 = {
    F = t1.F,
    i = v185,
    t1[1],
    t1[2],
    t1[3],
    t1[4],
    t1[5],
    t1[6],
    t1[7],
    t1[8],
    t1[9],
    t1[10],
    t1[11],
    t1[12],
    t1[13],
    t1[14],
    t1[15],
    t1[16],
    t1[17],
    t1[18],
    t1[19],
    t1[20],
    v186,
    v187
}

local function h(...) -- line: 1
    return {
        { ... },
        (select("#", ...))
    }
end

t1.h = h

local function v227(p55) -- line: 1
    return function(...) -- line: 1
        -- upvalues: p55 (copy)
        local t19, v228, v229, t20, v230, t21, t22, v231
        local n11 = 230
        local t23, v232, t24, t25, v233, t26, v234, t27, v235, t28, v236, t29, t30, t31, t32, v237

        while true do
            if n11 > 209 then
                if n11 > 225 then
                    local _game = game
                    local t33 = {
                        [3] = 1,
                        [1] = _game.GetService(_game, "ContentProvider")
                    }

                    t33[2] = t33

                    local _game2 = game
                    local t34 = {
                        [3] = 1,
                        [1] = _game2.GetService(_game2, "HttpService")
                    }

                    t34[2] = t34

                    local _game3 = game
                    local t35 = {
                        [3] = 1,
                        [1] = _game3.GetService(_game3, "Players")
                    }

                    t35[2] = t35

                    local _game4 = game
                    local v238 = _game4.GetService(_game4, "ReplicatedStorage")
                    local _game5 = game
                    local t36 = {
                        [3] = 1,
                        [1] = _game5.GetService(_game5, "UserInputService")
                    }

                    t36[2] = t36

                    local t37 = {
                        [3] = 1,
                        [1] = {}
                    }

                    t37[2] = t37

                    local LocalPlayer = t35[2][t35[3]].LocalPlayer
                    local v239 = p55:l({ t37 })
                    local t38 = {
                        [3] = 1,
                        [1] = LocalPlayer
                    }

                    t38[2] = t38

                    local v240 = v238.WaitForChild(v238, "RemoteEvents")
                    local t39 = {
                        [3] = 1,
                        [1] = v240.WaitForChild(v240, "RemoteEvent")
                    }

                    t39[2] = t39
                    t39[2][t39[3]].Parent = nil

                    local t40 = {
                        [3] = 1,
                        [1] = 0
                    }

                    t40[2] = t40

                    local t41 = {}

                    t41["rbxassetid://5034718129"] = true
                    t41["rbxassetid://5642310344"] = true
                    t41["rbxassetid://5642383285"] = true
                    t41["rbxassetid://5034718180"] = true
                    t41["rbxassetid://5054663650"] = true
                    t41["rbxassetid://5034768003"] = true
                    t41["rbxassetid://1427967925"] = true
                    t41["rbxassetid://5060023708"] = true
                    t41["rbxassetid://5448127505"] = true
                    t41["rbxassetid://6234266378"] = true
                    t41["rbxassetid://6401617475"] = true
                    t41["rbxassetid://6425281788"] = true
                    t41["rbxassetid://1281023007"] = true
                    t41["rbxassetid://1072518406"] = true
                    t41["rbxassetid://1072518502"] = true
                    t41["rbxassetid://2764171053"] = true
                    t41["rbxassetid://6578871732"] = true
                    t41["rbxassetid://6578933307"] = true
                    t41["rbxassetid://6579106223"] = true

                    local t42 = {
                        [3] = 1,
                        [1] = t41
                    }

                    t42[2] = t42

                    local t43 = {}

                    t43[1] = "VirtualUser"
                    t43[2] = "UGCValidationService"
                    t43[3] = "VirtualInputManager"
                    t43[4] = "EncodingService"

                    local t44 = {
                        [3] = 1,
                        [1] = t43
                    }

                    t44[2] = t44

                    local t45 = {
                        [3] = 1,
                        [1] = {}
                    }

                    t45[2] = t45

                    local t46 = {
                        [3] = 1,
                        [1] = Instance.new("BindableEvent")
                    }

                    t46[2] = t46

                    local t47 = {
                        [3] = 1,
                        [1] = "BindableEvent"
                    }

                    t47[2] = t47
                    t47[2][t47[3]] = p55:n()

                    local t48 = {
                        [3] = 1,
                        [1] = "VirtualInputManager"
                    }

                    t48[2] = t48

                    local v241 = t48[2]
                    local t49 = {}

                    v241[t48[3]] = p55:o({ t47 })

                    local t50 = {
                        [3] = 1,
                        [1] = t49
                    }

                    t50[2] = t50

                    local v242, v243, v244 = t48[2][t48[3]]()
                    local v245, v246, v247 = p55.g(v242, v243, v244)

                    v237 = v246

                    local v248, v249 = v245(v246, v247)
                    local v250 = if v248 == nil then 214 else 212

                    t19 = t42
                    v228 = v239
                    v229 = v248
                    t20 = t39
                    t21 = t34
                    t22 = t35
                    v231 = v248
                    n11 = v250
                    t23 = t40
                    t24 = t38
                    t25 = t46
                    v233 = v245
                    t26 = t37
                    v234 = v249
                    t27 = t44
                    t28 = t45
                    t29 = t50
                    t30 = t33
                    t31 = t48
                    t32 = t36
                elseif n11 > 214 then
                    local v251, v252 = v233(v237, v229)

                    v229 = v251
                    v231 = v251
                    n11 = v251 == nil and 439 - n11 or 437 - n11
                    v234 = v252
                elseif n11 <= 212 then
                    local v253 = if 0 < 1 and 19995 < 1 or 1 <= 0 and 1 < 19995 then 11 else 55

                    v230 = v231
                    n11 = v253
                    v232 = 19995
                    v235 = 1
                    v236 = 1
                else
                    v233 = {
                        [3] = 1,
                        [1] = 0
                    }
                    v233[2] = v233
                    v237 = {
                        [3] = 1,
                        [1] = 0
                    }
                    v237[2] = v237
                    v229 = {
                        [3] = 1,
                        [1] = v229
                    }
                    v229[2] = v229
                    v229[2][v229[3]] = p55:s({ t23, v237, v233, t32 })
                    v231 = {
                        [3] = 1,
                        [1] = v231
                    }
                    v231[2] = v231

                    local v254 = v231[2]
                    local v255 = v231[3]
                    local v256 = p55:t({ t20, t22 })
                    local v257 = t19[2][t19[3]]

                    v254[v255] = v256

                    local v258

                    v234, v230, v258 = p55.g(v257, nil, nil)
                    v232, v235 = v234(v230, v258)
                    v236 = v232

                    local v259 = v232 == nil
                    local v260 = if v259 then n11 + -17 else nil

                    n11 = if not v259 or not v260 then 17976 / n11 else v260
                end

                continue
            end

            if not (n11 > 188) then
                if n11 < 84 then
                    if n11 > 11 then
                        local t51 = {
                            [3] = 1,
                            [1] = v230
                        }

                        t51[2] = t51
                        v230 = p55:v({ t51 })
                        n11 = 188
                    else
                        v236 = {}
                        n11 = 2475 / n11
                        v236[1] = v230
                        v236[2] = v234
                        t29[2][t29[3]][v231] = v236
                        v235 = v230
                    end
                elseif n11 > 84 then
                    v236 += v235
                    n11 = if v235 > 0 and v232 < v236 or v235 <= 0 and v236 < v232 then n11 + -177 or 243 - n11 else v235 ~= v235 and n11 + -177 or 243 - n11
                else
                    local v262 = t30[2][t30[3]]
                    local GetAssetFetchStatusChangedSignal = t30[2][t30[3]].GetAssetFetchStatusChangedSignal

                    n11 = 17556 / n11
                    v228(GetAssetFetchStatusChangedSignal(v262, v235), (p55:m({ v231, v229 })))
                end

                continue
            end

            if n11 <= 197 then
                break
            end

            local v263, v264 = v234(v230, v236)

            v236 = v263
            n11 = v263 == nil and 41173 / n11 or n11 + -125
            v232 = v263
            v235 = v264
        end

        local _game = game
        local v265 = p55:p({ v229, v231, t27 })

        v228(_game.ServiceAdded, v265)

        local Idled = t24[2][t24[3]].Idled
        local t53 = {}
        local v266 = p55:r()
        local Connect = Idled.Connect
        local v267 = p55.h(Connect(Idled, v266))

        p55.j(t53, 1, p55.i(v267))

        local t54 = {
            [3] = 1,
            [1] = t53
        }

        t54[2] = t54

        local _task = task
        local v268 = p55:q({ v229, t24, t28, v231, t22 })

        _task.spawn(v268)
        task.spawn((p55:u({
            t31,
            t30,
            t26,
            v229,
            v231,
            t21,
            t27,
            t29,
            t25,
            t54,
            t19
        })))
    end
end

local function v269(p56, p57, ...) -- line: 1
    local t55 = { ... }

    for i = 1, select("#", ...) do
        p56[p57 + i - 1] = t55[i]
    end
end

return ({
    F = t1.F,
    i = t1.i,
    h = h,
    t1[1],
    t1[2],
    t1[3],
    t1[4],
    t1[5],
    t1[6],
    t1[7],
    t1[8],
    t1[9],
    t1[10],
    t1[11],
    t1[12],
    t1[13],
    t1[14],
    t1[15],
    t1[16],
    t1[17],
    t1[18],
    t1[19],
    t1[20],
    t1[21],
    t1[22],
    v227,
    v269
}):F({
    "y",
    "l",
    "C",
    "o",
    "w",
    "A",
    "q",
    "m",
    "z",
    "v",
    "p",
    "_a",
    "g",
    "r",
    "B",
    "k",
    "j",
    "s",
    "E",
    "x",
    "n",
    "t",
    "D",
    "u"
}, "_a", ...)
