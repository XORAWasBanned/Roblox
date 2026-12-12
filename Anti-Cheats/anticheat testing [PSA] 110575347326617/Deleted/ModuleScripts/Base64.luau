-- Path: Base64
-- https://lua.expert

local t1 = {}
local t2 = {}

for i = 65, 90 do
    table.insert(t1, i)
end

for i = 97, 122 do
    table.insert(t1, i)
end

table.insert(t1, 48)
table.insert(t1, 49)
table.insert(t1, 50)
table.insert(t1, 51)
table.insert(t1, 52)
table.insert(t1, 53)
table.insert(t1, 54)
table.insert(t1, 55)
table.insert(t1, 56)
table.insert(t1, 57)
table.insert(t1, 43)
table.insert(t1, 47)

for v1, v2 in ipairs(t1) do
    t2[v2] = v1
end

local rshift, lshift, band = bit32.rshift, bit32.lshift, bit32.band

return {
    Encode = function(p1) -- Encode | line: 38
        -- upvalues: t1 (copy), rshift (copy), lshift (copy), band (copy)
        local t4 = {}
        local n1 = 0

        for i = 1, #p1, 3 do
            local v4, v5, v6 = string.byte(p1, i, i + 2)
            local v7 = rshift(v4, 2)
            local v11 = lshift(band(v4, 3), 4) + rshift(v5 or 0, 4)
            local v16 = lshift(band(v5 or 0, 15), 2) + rshift(v6 or 0, 6)
            local v18 = band(v6 or 0, 63)
            local v19 = n1 + 1

            t4[v19] = t1[v7 + 1]

            local v20 = v19 + 1

            t4[v20] = t1[v11 + 1]

            local v21 = v20 + 1
            local v22 = if v5 then t1[v16 + 1] else nil

            if not v5 or not v22 then
                t4[v21] = 61
            else
                t4[v21] = v22
            end

            n1 = v21 + 1

            local v23 = if v6 then t1[v18 + 1] else nil

            if not v6 or not v23 then
                t4[n1] = 61
            else
                t4[n1] = v23
            end
        end

        local t5 = {}
        local n2 = 0

        for i = 1, n1, 4096 do
            n2 += 1

            local v24 = i + 4096 - 1

            if n1 < v24 and n1 then
                v24 = n1
            end

            t5[n2] = string.char(table.unpack(t4, i, v24))
        end

        return table.concat(t5)
    end,
    Decode = function(p2) -- Decode | line: 86
        -- upvalues: t2 (copy), rshift (copy), lshift (copy), band (copy)
        local t6 = {}
        local n3 = 0

        for i = 1, #p2, 4 do
            local v26, v27, v28, v29 = string.byte(p2, i, i + 3)
            local v30 = t2[v26] - 1
            local v31 = t2[v27] - 1
            local v32 = (t2[v28] or 1) - 1
            local v33 = (t2[v29] or 1) - 1
            local v34 = lshift(v30, 2) + rshift(v31, 4)
            local v36 = lshift(band(v31, 15), 4) + rshift(v32, 2)
            local v38 = lshift(band(v32, 3), 6) + v33

            n3 += 1
            t6[n3] = v34

            if v28 ~= 61 then
                n3 += 1
                t6[n3] = v36
            end

            if v29 ~= 61 then
                n3 += 1
                t6[n3] = v38
            end
        end

        local t7 = {}
        local n4 = 0

        for i = 1, n3, 4096 do
            n4 += 1

            local v39 = i + 4096 - 1

            if n3 < v39 and n3 then
                v39 = n3
            end

            t7[n4] = string.char(table.unpack(t6, i, v39))
        end

        return table.concat(t7)
    end
}
