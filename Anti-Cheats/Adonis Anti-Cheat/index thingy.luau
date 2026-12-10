local v_u_1 = "Workspace\226\128\139"
local v_u_2 = game:GetService("RunService"):IsStudio()
local function v_u_10(p3, p4)
	local v5 = 0
	local v6 = 0
	for _ in p3 do
		v5 = v5 + 1
	end
	for _ in p4 do
		v6 = v6 + 1
	end
	if v5 ~= v6 then
		return false
	end
	for v7, _ in p3 do
		local v8 = p3[v7]
		local v9 = p4[v7]
		if not rawequal(v8, v9) then
			return false
		end
	end
	return true
end
local function v_u_11(...)
	return pcall(...)
end
local function v_u_12(...)
	return xpcall(...)
end
local v_u_13 = newproxy(true)
local v14 = getmetatable(v_u_13)
function v14.__index()
	print("kick", "Proxy metaMethod index")
	return task.wait(200)
end
function v14.__newindex()
	print("kick", "Proxy metaMethod newindex")
	return task.wait(200)
end
function v14.__tostring()
	print("kick", "Proxy metaMethod tostring")
	return task.wait(200)
end
function v14.__unm()
	print("kick", "Proxy metaMethod unm")
	return task.wait(200)
end
function v14.__add()
	print("kick", "Proxy metaMethod add")
	return task.wait(200)
end
function v14.__sub()
	print("kick", "Proxy metaMethod sub")
	return task.wait(200)
end
function v14.__mul()
	print("kick", "Proxy metaMethod mul")
	return task.wait(200)
end
function v14.__div()
	print("kick", "Proxy metaMethod div")
	return task.wait(200)
end
function v14.__mod()
	print("kick", "Proxy metaMethod mod")
	return task.wait(200)
end
function v14.__pow()
	print("kick", "Proxy metaMethod pow")
	return task.wait(200)
end
function v14.__len()
	print("kick", "Proxy metaMethod len")
	return task.wait(200)
end
v14.__metatable = "The metatable is locked"
local v_u_15 = table.freeze({
	["index"] = {},
	["newindex"] = {},
	["namecall"] = {}
})
local v_u_16 = {}
local v_u_17 = game
local function v_u_22(p18)
	-- upvalues: (copy) v_u_15
	local v19 = #v_u_15[p18] <= 0
	for v20 = 3, 4 do
		local v21 = debug.info(v20, "f")
		if v19 then
			v_u_15[p18][v20] = v21
		elseif v_u_15[p18][v20] ~= v21 then
			return true
		end
	end
	return false
end
local function v_u_24(p23)
	return p23 and (type(p23) == "function" and (debug.info(p23, "s") == "[C]" and (debug.info(p23, "l") == -1 and (debug.info(p23, "n") == "" and debug.info(p23, "a") == 0)))) and true or false
end
local v50 = table.freeze({
	["index"] = table.freeze({ "kick", function()
			-- upvalues: (copy) v_u_12, (copy) v_u_17, (copy) v_u_1, (copy) v_u_22, (copy) v_u_24, (copy) v_u_11, (copy) v_u_13, (copy) v_u_16, (copy) v_u_10
			local v_u_25 = false
			local v_u_26 = nil
			local v27, v28 = v_u_12(function()
				-- upvalues: (ref) v_u_17, (ref) v_u_1
				local _ = v_u_17[v_u_1]
			end, function()
				-- upvalues: (ref) v_u_26, (ref) v_u_25, (ref) v_u_22
				v_u_26 = debug.info(2, "f")
				if v_u_25 or v_u_22("index") then
					v_u_25 = true
				end
			end)
			if not v_u_24(v_u_26) then
				return true
			end
			local v29, v30 = v_u_11(v_u_26, v_u_17)
			local v31, v32 = v_u_11(v_u_26)
			v_u_11(v_u_26, v_u_13, "GetChildren")
			v_u_11(v_u_26, v_u_13)
			v_u_11(v_u_26, v_u_17, v_u_13)
			if v_u_25 or (v27 or (v31 or v29)) then
				return true
			end
			if not v_u_16.index then
				v_u_16.index = { v28, v32, v30 }
			end
			return not v_u_10(v_u_16.index, { v28, v32, v30 })
		end }),
	["newindex"] = table.freeze({ "kick", function()
			-- upvalues: (copy) v_u_12, (copy) v_u_17, (copy) v_u_1, (copy) v_u_22, (copy) v_u_24, (copy) v_u_11, (copy) v_u_13, (copy) v_u_16, (copy) v_u_10
			local v_u_33 = false
			local v_u_34 = nil
			local v35, v36 = v_u_12(function()
				-- upvalues: (ref) v_u_17, (ref) v_u_1
				v_u_17[v_u_1] = 5
			end, function()
				-- upvalues: (ref) v_u_34, (ref) v_u_33, (ref) v_u_22
				v_u_34 = debug.info(2, "f")
				if v_u_33 or v_u_22("newindex") then
					v_u_33 = true
				end
			end)
			if not v_u_24(v_u_34) then
				return true
			end
			local v37, v38 = v_u_11(v_u_34, v_u_17)
			local v39, v40 = v_u_11(v_u_34)
			v_u_11(v_u_34, v_u_13, "GetChildren")
			v_u_11(v_u_34, v_u_13)
			v_u_11(v_u_34, v_u_17, v_u_13)
			v_u_11(v_u_34, v_u_17, "AllowThirdPartySales", v_u_13)
			if v_u_33 or (v35 or (v39 or v37)) then
				return true
			end
			if not v_u_16.newindex then
				v_u_16.newindex = { v36, v40, v38 }
			end
			return not v_u_10(v_u_16.newindex, { v36, v40, v38 })
		end }),
	["namecall"] = table.freeze({ "kick", function()
			-- upvalues: (copy) v_u_12, (copy) v_u_17, (copy) v_u_22, (copy) v_u_24, (copy) v_u_11, (copy) v_u_13, (copy) v_u_2, (copy) v_u_16, (copy) v_u_10
			local v_u_41 = false
			local v_u_42 = nil
			local v43, v44 = v_u_12(function()
				-- upvalues: (ref) v_u_17
				v_u_17:FindPartOnRayWithIgnoreList()
			end, function()
				-- upvalues: (ref) v_u_42, (ref) v_u_41, (ref) v_u_22
				v_u_42 = debug.info(2, "f")
				if v_u_41 or v_u_22("namecall") then
					v_u_41 = true
				end
			end)
			if not v_u_24(v_u_42) then
				return true
			end
			local v45, v46 = v_u_11(v_u_42, v_u_17)
			local v47, v48 = v_u_11(v_u_42)
			v_u_11(v_u_42, v_u_13)
			v_u_11(v_u_42, v_u_17, v_u_13)
			if v_u_41 or (v43 or (v47 or v45)) then
				return not v_u_2
			end
			if not v_u_16.namecall then
				v_u_16.namecall = { v44, v48, v46 }
			end
			local v49 = not v_u_10(v_u_16.namecall, { v44, v48, v46 })
			if v49 then
				v49 = not v_u_2
			end
			return v49
		end })
})
while true do
	for v51, v52 in v50 do
		local _ = v52[1]
		local v53, v54 = v_u_11(v52[2])
		if v53 and (v54 == false or v54 == true) then
			if v54 then
				print(v51, "detecty")
			end
		else
			print("Tamper Protection 0xDD42F")
			task.wait(1)
		end
	end
	task.wait(2.5)
end
