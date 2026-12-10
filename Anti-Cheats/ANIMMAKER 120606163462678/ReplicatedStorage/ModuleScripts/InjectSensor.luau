-- Path: ReplicatedStorage.Game.Client.Runtime.InjectSensor
-- https://lua.expert

local v1 = require("./ExecGlobals")

require("./FleetPrint")
require("./TableCache")

local v2 = require("./SpoofProbe")

require("./InjectErrors")
require("./InjectMemory")

local v3 = require("./TamperProbes")
local t1 = {
    new = function(p1) -- new | line: 33
        -- upvalues: v1 (copy), v2 (copy), v3 (copy)
        local function collect() -- line: 34
            -- upvalues: p1 (copy), v1 (copy), v2 (copy), v3 (copy)
            local t2 = {}
            local t3 = {}

            local function add(p2, p3) -- line: 36
                -- upvalues: t2 (copy), t3 (copy)
                if p3 then
                    table.insert(t2, p2)
                    t3[p2] = p3
                end
            end

            local v4 = v3.Hooked(p1.hooks, p1.info)
            local v5 = v3.Stacked(p1.calls, p1.info)
            local v6 = v3.Behaves(p1.core)
            local refuses = p1.refuses

            if refuses then
                for _, v7 in v3.Refuses(refuses) do
                    table.insert(v6, (("%* answered"):format(v7)))
                end
            end

            local plain = p1.plain

            if plain then
                for _, v9 in v3.Plain(plain) do
                    table.insert(v6, (("%* not plain"):format(v9)))
                end
            end

            local verbatim = p1.verbatim

            if verbatim then
                for _, v11 in v3.Verbatim(verbatim.calls, verbatim.key) do
                    table.insert(v6, (("%* reworded"):format(v11)))
                end
            end

            for _, v13 in v2.Lies(p1.make) do
                table.insert(v6, v13)
            end

            if #v4 + #v5 + #v6 > 0 then
                local v14 = ("source: %*; stack: %*; acts: %*"):format(table.concat(v4, ","), table.concat(v5, ","), (table.concat(v6, ",")))

                if v14 then
                    table.insert(t2, "Hooked")
                    t3.Hooked = v14
                end
            end

            local v15 = p1.cacheRef.Take()

            if v15 then
                table.insert(t2, "TableCache")
                t3.TableCache = v15
            end

            local v16 = v1.Leaked(p1.env, p1.globals)

            for _, v17 in v1.Members(p1.root, p1.members) do
                table.insert(v16, v17)
            end

            local v18, v19 = v1.Answers(p1.answers)

            for _, v20 in v18 do
                table.insert(v16, v20)
            end

            if #v19 > 0 then
                local v21 = table.concat(v19, ",")

                if v21 then
                    table.insert(t2, "CallOdd")
                    t3.CallOdd = v21
                end
            end

            if #v16 > 0 then
                local v22 = table.concat(v16, ",")

                if v22 then
                    table.insert(t2, "ExecGlobals")
                    t3.ExecGlobals = v22
                end
            end

            local v23, v24 = p1.errors.Take()
            local v25 = if v24 then "ForeignBlank" else "ForeignError"

            if v23 then
                table.insert(t2, v25)
                t3[v25] = v23
            end

            local v26 = p1.memory.Take()

            if v26 then
                table.insert(t2, "Memory")
                t3.Memory = v26
            end

            local fleet = p1.fleet
            local v27 = p1.memory.Record()

            if fleet then
                return t2, t3, v27, (fleet.Take())
            end

            return t2, t3, v27, nil
        end

        return table.freeze({
            Collect = collect,
            Destroy = function() -- Destroy | line: 73
                -- upvalues: p1 (copy)
                p1.cacheRef.Destroy()
                p1.errors.Destroy()
                p1.memory.Destroy()

                local fleet = p1.fleet

                if fleet then
                    fleet.Destroy()
                end
            end
        })
    end
}

return table.freeze(t1)
