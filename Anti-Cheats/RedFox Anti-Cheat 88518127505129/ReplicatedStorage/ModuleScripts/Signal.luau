-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.Signal
-- https://lua.expert

local v1

local function callFunction(p1, _, ...) -- line: 47
    p1(...)
end

local function acquireRunnerThreadAndCallEventHandler(p3, p4, ...) -- line: 83
    -- upvalues: v1 (ref), callFunction (copy)
    local v2 = v1

    v1 = nil
    callFunction(p3, p4, ...)
    v1 = v2
end

local function runEventHandlerInFreeThread(...) -- line: 94
    -- upvalues: acquireRunnerThreadAndCallEventHandler (copy)
    acquireRunnerThreadAndCallEventHandler(...)

    while true do
        acquireRunnerThreadAndCallEventHandler(coroutine.yield())
    end
end

local t1 = {}

t1.__index = t1

function t1.new(p5, p6) -- line: 105
    -- upvalues: t1 (copy)
    return (setmetatable({
        _connected = true,
        _next = false,
        _signal = p5,
        _fn = p6
    }, t1))
end

function t1.Disconnect(p7) -- line: 114
    if p7._connected then
        p7._connected = false

        if p7._signal._handlerListHead == p7 then
            p7._signal._handlerListHead = p7._next
        else
            local v3 = p7._signal._handlerListHead

            while v3 and v3._next ~= p7 do
                v3 = v3._next
            end

            if v3 then
                v3._next = p7._next
            end
        end
    end
end

t1.Destroy = t1.Disconnect
setmetatable(t1, {
    __index = function(_, p9) -- __index | line: 140
        error(("Attempt to get Connection::%s (not a valid member)"):format((tostring(p9))), 2)
    end,
    __newindex = function(_, p11, _) -- __newindex | line: 143
        error(("Attempt to set Connection::%s (not a valid member)"):format((tostring(p11))), 2)
    end
})

local t4 = {}

t4.__index = t4

function t4.new() -- line: 152
    -- upvalues: t4 (copy)
    return (setmetatable({
        _handlerListHead = false
    }, t4))
end

function t4.Connect(p13, p14) -- line: 158
    -- upvalues: t1 (copy)
    local v4 = t1.new(p13, p14)

    if p13._handlerListHead then
        v4._next = p13._handlerListHead
    end

    p13._handlerListHead = v4

    return v4
end

function t4.ConnectOnce(p15, p16) -- line: 169
    local connection

    connection = p15:Connect(function(...) -- line: 171
        -- upvalues: p16 (copy), connection (ref)
        connection:Disconnect()
        p16(...)
    end)

    return connection
end

t4.Once = t4.ConnectOnce

function t4.DisconnectAll(p17) -- line: 182
    p17._handlerListHead = false
end

t4.Destroy = t4.DisconnectAll
t4.destroy = t4.DisconnectAll

function t4._FireBehaviour(p18, p19, ...) -- line: 192
    -- upvalues: v1 (ref), callFunction (copy), runEventHandlerInFreeThread (copy), t4 (copy)
    local v5 = table.concat({ debug.info(3, "sl") }, " ")
    local _handlerListHead = p18._handlerListHead
    local v6 = _handlerListHead
    local v7 = p19 and t4.new()
    local n1 = 0
    local n2 = 0

    if p19 then
        local n3 = 0
        local v8 = _handlerListHead

        while v8 do
            if v8._connected then
                n3 += 1
                n1 = n3
            end

            v8 = v8._next
        end
    end

    while v6 do
        if v6._connected then
            v1 = v1 or coroutine.create(runEventHandlerInFreeThread)

            local function v10(...) -- line: 212
                -- upvalues: p19 (copy), v5 (copy), v6 (ref), v7 (ref), n1 (ref), n2 (ref), callFunction (copy)
                callFunction(v6._fn, v5, ...)

                if p19 then
                    n2 += 1

                    if n2 == n1 then
                        v7:Fire()
                        v7:Destroy()
                        v7 = false
                    end
                end
            end

            task.spawn(v1, v10, v5, ...)
        end

        v6 = v6._next
    end

    if p19 then
        return v7
    end
end

function t4.Fire(p20, ...) -- line: 232
    p20:_FireBehaviour(false, ...)
end

function t4.SpecialFire(p21, ...) -- line: 236
    return p21:_FireBehaviour(true, ...)
end

function t4.Wait(p22) -- line: 245
    local thread = coroutine.running()
    local connection

    connection = p22:Connect(function(...) -- line: 248
        -- upvalues: thread (copy), connection (ref)
        connection:Disconnect()
        task.spawn(thread, ...)
    end)

    return coroutine.yield()
end

return t4
