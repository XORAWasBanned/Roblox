-- Path: ReplicatedStorage.Game.Client.Runtime.ServiceWatch
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v2 = {}
local function v_u_8(p_u_3) -- name: className
	local v4, v5 = pcall(function()
		-- upvalues: (copy) p_u_3
		return p_u_3.ClassName
	end)
	if v4 then
		return v5
	else
		local v6, v7 = pcall(function()
			-- upvalues: (copy) p_u_3
			return p_u_3.Name
		end)
		if v6 then
			return v7
		else
			return nil
		end
	end
end
function v2.new(p_u_9) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_8
	local v10 = v_u_1.new()
	local v_u_11 = p_u_9.shared.Services
	local v_u_12 = {}
	for _, v13 in v_u_11.Ours do
		v_u_12[v13] = true
	end
	for _, v14 in p_u_9.root:GetChildren() do
		local v15 = v_u_8(v14)
		if not v15 then
			continue
		end
		v_u_12[v15] = true
	end
	local v_u_16 = {}
	local function v20(p17) -- name: note
		-- upvalues: (ref) v_u_8, (copy) v_u_12, (copy) v_u_16
		local v18 = v_u_8(p17)
		if v18 and not v_u_12[v18] then
			v_u_12[v18] = true
			local v19 = v_u_16
			table.insert(v19, v18)
		end
	end
	v10.Add(p_u_9.root.ChildAdded:Connect(v20))
	return table.freeze({
		["Check"] = function() -- name: Check
			-- upvalues: (copy) p_u_9, (ref) v_u_8, (copy) v_u_12, (copy) v_u_16, (copy) v_u_11
			for _, v21 in p_u_9.root:GetChildren() do
				local v22 = v_u_8(v21)
				if not v22 or v_u_12[v22] then
					continue
				end
				v_u_12[v22] = true
				local v23 = v_u_16
				table.insert(v23, v22)
			end
			if #v_u_16 == 0 then
				return nil, nil
			end
			local v24 = table.clone(v_u_16)
			table.sort(v24)
			local v25 = table.concat
			local v26 = #v24
			local v27 = v_u_11.Max
			return "NewService", v25(v24, ", ", 1, (math.min(v26, v27)))
		end,
		["Destroy"] = v10.Destroy
	})
end
return table.freeze(v2)