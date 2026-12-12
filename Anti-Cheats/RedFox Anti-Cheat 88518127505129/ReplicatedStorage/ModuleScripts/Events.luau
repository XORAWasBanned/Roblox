-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.Events
-- https://lua.expert

local _ = _G.HDAdminMain
local t1 = {
    DoubleJumped = function(p1, p2, ...) -- line: 10
        local n1 = 0
        local v1 = true

        p2:GetPropertyChangedSignal("Jump"):Connect(function() -- line: 14
            -- upvalues: p1 (copy), n1 (ref), v1 (ref)
            if not v1 then
                return
            end

            v1 = false
            n1 += 1

            if n1 == 4 then
                p1:Fire()
            end

            wait()
            v1 = true
            wait(0.2)
            n1 -= 1
        end)
    end,
    EventName = function(_, _, ...) -- line: 33
    end
}

function t1.New(_, p6, p7, ...) -- line: 47
    -- upvalues: t1 (copy)
    local BindableEvent = Instance.new("BindableEvent")

    t1[p6](BindableEvent, p7, ...)
    BindableEvent.Parent = p7

    return BindableEvent
end

return t1
