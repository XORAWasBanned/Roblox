-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Actors._zK3.t9
-- https://lua.expert

local v1 = game:GetService("ReplicatedFirst"):WaitForChild("Sideeye_ReplicatedFirst", 30)

if not v1 then
    return
end

local v2 = v1:WaitForChild("Modules", 30)
local v3 = v1:WaitForChild("Shared", 30)
local v4 = v1:WaitForChild("_zB1", 30)
local Actor = script:GetActor()

if not (v2 and v3 and v4 and Actor) then
    return
end

local u5 = require(v3:WaitForChild("u5", 30))
local k8 = require(v2:WaitForChild("k8", 30))
local l2 = require(v2:WaitForChild("l2", 30))
local a6 = require(v2:WaitForChild("a6", 30))
local v5 = false

Actor:BindToMessageParallel("scan", function(p1, p2, p3, p4, p5) -- line: 20
    -- upvalues: v4 (copy), u5 (copy), k8 (copy), l2 (copy), a6 (copy), v5 (ref)
    if type(p3) ~= "table" then
        return
    end

    if v5 then
        task.synchronize()
        v4:Fire(u5.DONE, p1, u5.mix(tonumber(p5) or 0, p1, u5.SALT.DONE), "busy")
    else
        v5 = true

        local t1 = {}

        local function v6() -- line: 32
            -- upvalues: p1 (copy), p2 (copy), p3 (copy), p4 (copy), t1 (copy), k8 (copy), l2 (copy), a6 (copy)
            if p1 == 1 then
                k8.scan(t1, p3)
            elseif p1 == 2 then
                local v7 = l2.scanGui(t1, p3)

                task.synchronize()
                l2.scanCache(t1, p3)

                local unified = l2.unified
                local v8 = if p2 then l2.deepRoots() else nil

                if p2 and v8 then
                    v7 = v8
                end

                unified(v7, t1, p3, p4)
            elseif p1 == 3 then
                a6.scan(t1, p3)
            end
        end

        pcall(v6)
        task.synchronize()

        for _, v9 in ipairs(t1) do
            v4:Fire(v9[1], v9[2], v9[3], v9[4])
        end

        v4:Fire(u5.DONE, p1, u5.mix(tonumber(p5) or 0, p1, u5.SALT.DONE))
        v5 = false
    end
end)
