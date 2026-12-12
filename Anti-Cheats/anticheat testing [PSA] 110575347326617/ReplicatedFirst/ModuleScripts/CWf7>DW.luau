-- Path: ���늗𕑹𑿺𗮔𔾰.PritiotAC.static_content_8092009.CWf7>DW
-- https://lua.expert

local t1 = {}

for _, v1 in next, script.Parent:GetChildren() do
    if v1 ~= script then
        local v2 = require(v1)

        t1[v1.Name] = v2

        if v2 and v2.__make_set then
            local __make_set = v2.__make_set

            pcall(__make_set)
            v2.__make_set = nil
        end

        v1.Name = "static_content_" .. tostring(math.random(0, 9)) .. tostring(math.random(0, 9)) .. tostring(math.random(0, 9)) .. tostring(math.random(0, 9)) .. tostring(math.random(0, 9)) .. tostring(math.random(0, 9)) .. tostring(math.random(0, 9))
    end
end

return t1
