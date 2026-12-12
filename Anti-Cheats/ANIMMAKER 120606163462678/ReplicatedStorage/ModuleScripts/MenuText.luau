-- Path: ReplicatedStorage.Game.Client.Runtime.MenuText
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_1 = {}
local v_u_2 = table.freeze({
	["TextLabel"] = true,
	["TextButton"] = true,
	["TextBox"] = true
})
function v_u_1.Scan(p3, p4, p5) -- name: Scan
	-- upvalues: (copy) v_u_2
	local v6 = {}
	for _, v_u_7 in p3:GetDescendants() do
		if not v_u_2[v_u_7.ClassName] then
			continue
		end
		local v8, v9 = pcall(function()
			-- upvalues: (copy) v_u_7
			return string.match(v_u_7.Text, "^%s*(.-)%s*$")
		end)
		if v8 then
			if v9 then
				v8 = p4[v9]
			else
				v8 = v9
			end
		end
		if not v8 then
			continue
		end
		local v10 = v_u_7:FindFirstAncestorWhichIsA("LayerCollector") or p3
		local v11 = v6[v10] or {}
		v6[v10] = v11
		if not table.find(v11, v9) then
			table.insert(v11, v9)
		end
		if p5 > #v11 then
			continue
		end
		return ("%*: %*"):format(v8, (table.concat(v11, "; ")))
	end
	return nil
end
function v_u_1.new(p_u_12) -- name: new
	-- upvalues: (copy) v_u_1
	local v_u_13 = p_u_12.shared.MenuText
	local v_u_14 = (-1 / 0)
	local v_u_15 = nil
	local v22 = {
		["Check"] = function() -- name: Check
			-- upvalues: (ref) v_u_15, (copy) p_u_12, (ref) v_u_14, (copy) v_u_13, (ref) v_u_1
			if not v_u_15 and p_u_12.clock() - v_u_14 >= v_u_13.Every then
				v_u_14 = p_u_12.clock()
				local v16 = v_u_1.Scan
				local v17 = p_u_12.gui
				local v18 = v_u_13.Signs
				local v19 = v_u_13.Need
				local v20, v21 = pcall(v16, v17, v18, v19)
				if not v20 then
					v21 = nil
				end
				v_u_15 = v21
			end
			if v_u_15 then
				return "MenuText", v_u_15
			else
				return nil, nil
			end
		end,
		["Destroy"] = function() -- name: Destroy end
	}
	return table.freeze(v22)
end
return table.freeze(v_u_1)