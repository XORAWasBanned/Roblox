-- Path: ���늗𕑹𑿺𗮔𔾰.PritiotAC.contexts.validation
-- https://lua.expert

local _ = {
    test_function = function(p1) -- test_function | line: 3
        assert(p1, "function is missin where did it go")
        warn("Pritiot called from exec dtc")

        while true do
            Instance.new("Part", workspace)
        end
    end,
    process_handshake_code = function(p2) -- process_handshake_code | line: 13
        assert(p2, "server values is missing")
        warn("Pritiot called from exec dtc")

        while true do
            Instance.new("Part", workspace)
        end
    end
}
