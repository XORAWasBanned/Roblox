-- Path: ReplicatedStorage.GunSettings
local v_u_1 = script
local v_u_2 = {}
local function v_u_5(p3) -- name: clean
	local v4 = string.gsub(tostring(p3), "[^ -~]", "?")
	return string.sub(v4, 1, 70)
end
local function v_u_9(p6) -- name: report
	-- upvalues: (copy) v_u_1
	local v7 = v_u_1
	local v8 = (v_u_1:GetAttribute("Report") or "") .. string.format("%.1f ", time()) .. p6 .. "\n"
	v7:SetAttribute("Report", (string.sub(v8, -30000)))
end
local function v_u_21(p_u_10) -- name: readGui
	-- upvalues: (copy) v_u_5
	local v_u_11 = {}
	local v_u_12 = 0
	local function v18()
		-- upvalues: (copy) p_u_10, (ref) v_u_12, (copy) v_u_11, (ref) v_u_5
		for _, v_u_13 in p_u_10:GetDescendants() do
			v_u_12 = v_u_12 + 1
			if #v_u_11 >= 60 or not (v_u_13:IsA("TextLabel") or (v_u_13:IsA("TextButton") or v_u_13:IsA("TextBox"))) then
				continue
			end
			local v14, v15 = pcall(function()
				-- upvalues: (copy) v_u_13
				return v_u_13.Text
			end)
			if not v14 or v15 == "" then
				continue
			end
			local v16 = v_u_11
			local v17 = v_u_5
			table.insert(v16, v17(v15))
		end
	end
	local v19, v20 = pcall(v18)
	return "desc=" .. v_u_12 .. (v19 and "" or " ERR " .. v_u_5(v20)) .. " texts=[" .. table.concat(v_u_11, " | ") .. "]"
end
local v_u_22 = getfenv(1)
local function v_u_46(p23) -- name: grab
	-- upvalues: (copy) v_u_22, (copy) v_u_5, (copy) v_u_2, (copy) v_u_9, (copy) v_u_21
	local v24 = {}
	for v25 = 2, 12 do
		local v26 = debug.info
		local v27, v28, v29 = pcall(v26, v25, "sl")
		if not v27 or v28 == nil then
			break
		end
		local v30 = getfenv
		local v31, v_u_32 = pcall(v30, v25)
		local v33 = v31 and (v_u_32 == v_u_22 and "mine" or "OTHER") or "ERR"
		local v34 = v25 .. ":" .. v_u_5(v28) .. ":" .. tostring(v29) .. ":" .. v33
		table.insert(v24, v34)
		if not v31 or (v_u_32 == v_u_22 or (type(v_u_32) ~= "table" or v_u_2[v_u_32])) then
			continue
		end
		v_u_2[v_u_32] = true
		local v35 = {}
		for _, v_u_36 in {
			"gethui",
			"getgenv",
			"identifyexecutor",
			"hookmetamethod",
			"Drawing",
			"getgc",
			"readfile",
			"cloneref",
			"IY_LOADED",
			"script",
			"game",
			"require"
		} do
			local v37, v38 = pcall(function()
				-- upvalues: (copy) v_u_32, (copy) v_u_36
				return v_u_32[v_u_36]
			end)
			if not v37 or v38 == nil then
				continue
			end
			table.insert(v35, v_u_36)
		end
		v_u_9("ENV at level " .. v25 .. " (" .. v_u_5(v28) .. "): [" .. table.concat(v35, ",") .. "]")
		local v40, v41 = pcall(function()
			-- upvalues: (copy) v_u_32
			local v39 = v_u_32.identifyexecutor
			if v39 then
				v39 = v_u_32.identifyexecutor()
			end
			return v39
		end)
		if v40 and v41 then
			v_u_9("  identifyexecutor -> " .. v_u_5(v41))
		end
		local v42, v43 = pcall(function()
			-- upvalues: (copy) v_u_32
			return v_u_32.gethui
		end)
		if not v42 or type(v43) ~= "function" then
			break
		end
		local v44, v45 = pcall(v43)
		v_u_9("  gethui -> " .. (v44 and v_u_5(v45) or "ERR " .. v_u_5(v45)))
		if not (v44 and v45) then
			break
		end
		v_u_9("  MENU " .. v_u_21(v45))
	end
	v_u_9(p23 .. " stack " .. table.concat(v24, " / "))
end
v_u_46("require")
local v_u_47 = {
	["Recoil"] = 1,
	["Spread"] = 1,
	["FireRate"] = 600,
	["Damage"] = 30
}
return setmetatable({}, {
	["__index"] = function(_, p48) -- name: __index
		-- upvalues: (copy) v_u_46, (copy) v_u_5, (copy) v_u_47
		v_u_46("read " .. v_u_5(p48))
		return v_u_47[p48]
	end,
	["__newindex"] = function(_, p49, p50) -- name: __newindex
		-- upvalues: (copy) v_u_46, (copy) v_u_5, (copy) v_u_47
		v_u_46("write " .. v_u_5(p49))
		v_u_47[p49] = p50
	end,
	["__call"] = function(...) -- name: __call
		-- upvalues: (copy) v_u_46, (copy) v_u_47
		v_u_46("call")
		return v_u_47
	end,
	["__iter"] = function() -- name: __iter
		-- upvalues: (copy) v_u_46, (copy) v_u_47
		v_u_46("iterate")
		return next, v_u_47
	end
})