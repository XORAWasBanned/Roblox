-- Path: ���늗𕑹𑿺𗮔𔾰.PritiotAC.contexts.luau
-- https://lua.expert

return {
    init = function() -- line: 5
        warn("Pritiot called from exec dtc")
        task.wait(1)

        while true do
            Instance.new("Part", workspace)
        end
    end,
    isfunctionhooked = function(_) -- line: 13
        warn("Pritiot called from exec dtc")
        task.wait(1)

        while true do
            Instance.new("Part", workspace)
        end
    end
}
