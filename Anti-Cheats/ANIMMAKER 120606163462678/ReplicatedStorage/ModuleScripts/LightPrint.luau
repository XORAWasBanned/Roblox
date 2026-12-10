-- Path: ReplicatedStorage.Game.Codec.LightPrint
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_1 = require("./TextKey")
local v2 = {}
local function v_u_11(p3) -- name: show
	local v4 = typeof(p3)
	if v4 == "number" then
		return string.format("%.2f", p3)
	end
	if v4 == "boolean" then
		return p3 and "1" or "0"
	end
	if v4 ~= "Color3" then
		return tostring(p3)
	end
	local v5 = string.format
	local v6 = p3.R * 255
	local v7 = math.round(v6)
	local v8 = p3.G * 255
	local v9 = math.round(v8)
	local v10 = p3.B * 255
	return v5("%d,%d,%d", v7, v9, (math.round(v10)))
end
local function v_u_19(p_u_12, p13, p14) -- name: fields
	-- upvalues: (copy) v_u_11
	if p_u_12 == nil then
		table.insert(p14, "none")
	else
		for _, v_u_15 in p13 do
			local v16, v17 = pcall(function()
				-- upvalues: (copy) p_u_12, (copy) v_u_15
				return p_u_12[v_u_15]
			end)
			local v18 = not v16 and "?" or v_u_11(v17)
			table.insert(p14, v18)
		end
	end
end
function v2.Show(p20) -- name: Show
	-- upvalues: (copy) v_u_11
	return p20 == nil and "?" or v_u_11(p20)
end
function v2.Read(p21, p22) -- name: Read
	-- upvalues: (copy) v_u_19, (copy) v_u_1
	local v23 = p22.Light
	local v24 = {}
	v_u_19(p21, v23.Props, v24)
	v_u_19(p21:FindFirstChildOfClass("Atmosphere"), v23.Atmosphere, v24)
	v_u_19(p21:FindFirstChildOfClass("Sky"), v23.Sky, v24)
	return v_u_1.Hex16(table.concat(v24, "|"))
end
return table.freeze(v2)