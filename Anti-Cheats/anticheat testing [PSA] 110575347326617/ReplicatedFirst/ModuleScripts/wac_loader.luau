-- Path: ���늗𕑹𑿺𗮔𔾰.PritiotAC.wac_loader
-- https://lua.expert

return function(p1, ...) -- line: 9
    print("pritiot anticheat")

    local v1 = _G["\001\001\001\001_" .. game.JobId]

    if v1 and _G["\001\000pritiot"] then
        return v1(p1 + 8 + 24752, {
            v = _G["\001\000pritiot"]
        }, ...)
    end

    warn("pritiot failed to load")
end
