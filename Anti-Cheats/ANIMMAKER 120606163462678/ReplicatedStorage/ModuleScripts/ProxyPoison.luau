-- Path: ReplicatedStorage.Game.Client.Runtime.ProxyPoison
local v_u_1 = {}
local v_u_2 = {
	"__index",
	"__newindex",
	"__tostring",
	"__eq",
	"__len",
	"__concat",
	"__call",
	"__unm",
	"__add",
	"__sub",
	"__mul",
	"__div",
	"__lt",
	"__le"
}
function v_u_1.Grab(p3, p_u_4) -- name: Grab
	local v_u_5 = nil
	local function v6()
		-- upvalues: (ref) v_u_5, (copy) p_u_4
		v_u_5 = p_u_4(2, "f")
	end
	xpcall(p3, v6)
	return v_u_5
end
function v_u_1.Round(p7) -- name: Round
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v_u_8 = {}
	local v_u_9 = p7.make(true)
	local v10 = p7.meta(v_u_9)
	if type(v10) ~= "table" then
		return "newproxy gave no metatable"
	end
	for _, v_u_11 in v_u_2 do
		v10[v_u_11] = function()
			-- upvalues: (copy) v_u_8, (copy) v_u_11
			local v12 = v_u_8
			local v13 = v_u_11
			table.insert(v12, v13)
			return nil
		end
	end
	pcall(function()
		-- upvalues: (copy) v_u_9
		local _ = v_u_9.x
	end)
	if #v_u_8 ~= 1 then
		return "the trap\'s metatable is dead (newproxy hooked)"
	end
	table.clear(v_u_8)
	local v14 = {}
	for v15, v16 in p7.calls do
		local v17 = #v_u_8
		pcall(v16, v_u_9)
		if v17 >= #v_u_8 then
			continue
		end
		table.insert(v14, v15)
	end
	for v18, v19 in p7.grab do
		local v20 = v_u_1.Grab(v19, p7.info)
		if not v20 then
			continue
		end
		if p7.info(v20, "s") ~= "[C]" then
			return ("%* is a Lua function"):format(v18)
		end
		local v21 = #v_u_8
		pcall(v20, v_u_9, v_u_9)
		if v21 >= #v_u_8 then
			continue
		end
		table.insert(v14, v18)
	end
	if #v14 == 0 then
		return nil
	end
	table.sort(v14)
	return ("%* touched the trap (%*)"):format(table.concat(v14, ", "), v_u_8[1])
end
function v_u_1.new(p_u_22) -- name: new
	-- upvalues: (copy) v_u_1
	local v_u_23 = p_u_22.shared.ProxyPoison
	local v_u_24 = nil
	local v_u_25 = (-1 / 0)
	local v30 = {
		["Check"] = function() -- name: Check
			-- upvalues: (ref) v_u_24, (copy) p_u_22, (ref) v_u_25, (copy) v_u_23, (ref) v_u_1
			if v_u_24 == nil and p_u_22.clock() - v_u_25 >= v_u_23.Every then
				v_u_25 = p_u_22.clock()
				local v26 = v_u_1.Round
				local v27 = p_u_22
				local v28, v29 = pcall(v26, v27)
				if v28 and v29 then
					v_u_24 = v29
				end
			end
			if v_u_24 then
				return "ProxyPoison", v_u_24
			else
				return nil, nil
			end
		end,
		["Destroy"] = function() -- name: Destroy end
	}
	return table.freeze(v30)
end
return table.freeze(v_u_1)