-- Path: 𒲡𖫽𖲪𗴯���𐨵넖𑔑.Jeep.CarScript.RaycastModule
-- https://lua.expert

return {
    new = function(p1, p2) -- new | line: 3
        local magnitude, unit = p2.magnitude, p2.unit
        local t1 = {}
        local v1 = p1
        local n1 = 0
        local v2, v3

        repeat
            local v4 = Ray.new(v1, unit * (magnitude - n1))

            v2, v1, v3 = game.Workspace:FindPartOnRayWithIgnoreList(v4, t1, false, true)

            if v2 and not v2.CanCollide then
                table.insert(t1, v2)
            end

            n1 = (p1 - v1).magnitude
        until magnitude - 0.1 <= n1 or v2 and v2.CanCollide

        return v2, v1, v3
    end
}
