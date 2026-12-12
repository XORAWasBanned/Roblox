-- Path: ReplicatedStorage.Game.Codec.TamperRules
local v_u_1 = require("./BeatSeal")
local v_u_2 = require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_18 = {
	["Breaks"] = function(p3, p4) -- name: Breaks
		local v5 = p4.Limits
		local v6 = {}
		if p3.alive then
			local v7
			if p3.walkSettled then
				v7 = v5.WalkSpeed
			else
				local v8 = v5.WalkSpeed
				local v9 = v5.Spawn.WalkSpeed
				v7 = math.max(v8, v9)
			end
			if p3.walkSpeed > v7 + v5.Slack then
				table.insert(v6, "WalkSpeed")
			end
			local v10 = p3.jumpZeroed and 0 or v5.Spawn.Power
			local v11 = p3.jumpZeroed and 0 or v5.Spawn.Height
			if p3.jumpPower > v10 + v5.Slack or p3.jumpHeight > v11 + v5.Slack then
				table.insert(v6, "Jump")
			end
			if p3.hip > p3.spawnHip + v5.HipSlack then
				table.insert(v6, "HipHeight")
			end
		end
		if p3.worldGravity then
			local v12 = p3.gravity - p3.worldGravity
			if math.abs(v12) > v5.GravitySlack then
				table.insert(v6, "Gravity")
			end
		end
		return v6
	end,
	["GuiName"] = function(p13, p14) -- name: GuiName
		local v15 = p13:lower():gsub("[%s_%-]", "")
		return table.find(p14.ExecutorGuis, v15) ~= nil
	end,
	["Clean"] = function(p16, p17) -- name: Clean
		return p16:gsub("[@`\r\n]", " "):sub(1, p17.Evidence)
	end
}
local function v_u_23(p19) -- name: numbers
	local v20 = {}
	for v21 = 1, #p19 do
		local v22 = p19[v21]
		v20[v21] = (type(v22) ~= "number" or (v22 ~= v22 or math.abs(v22) >= 1000000000)) and "0" or string.format("%.3f", v22)
	end
	return table.concat(v20, ",")
end
function v_u_18.Body(p24, p25, p26, p27) -- name: Body
	-- upvalues: (copy) v_u_2, (copy) v_u_23
	local v28 = {}
	for _, v29 in p24 do
		if type(v29) ~= "string" then
			continue
		end
		table.insert(v28, v29)
	end
	local v30 = { "k:" .. table.concat(v28, ",") }
	for v31, v32 in p25 or {} do
		if type(v32) ~= "string" then
			continue
		end
		local v33 = string.gsub(v32, "[\r\n]", " ")
		local v34 = v_u_2.Evidence
		local v35 = ("e:%*=%*"):format(v31, (string.sub(v33, 1, v34)))
		table.insert(v30, v35)
	end
	if p26 then
		local v36 = "m:" .. v_u_23(p26)
		table.insert(v30, v36)
	end
	if p27 then
		local v37 = "f:" .. v_u_23(p27)
		table.insert(v30, v37)
	end
	return table.concat(v30, "\n")
end
local function v_u_50(p38) -- name: parse
	local v39 = {
		["e"] = {}
	}
	for v40 in string.gmatch(p38, "[^\n]+") do
		local v41 = string.sub(v40, 1, 2)
		local v42 = string.sub(v40, 3)
		if v41 == "k:" and v39.k == nil then
			v39.k = {}
			for v43 in string.gmatch(v42, "[^,]+") do
				local v44 = v39.k
				table.insert(v44, v43)
			end
		elseif v41 == "e:" then
			local v45, v46 = string.match(v42, "^(%w+)=(.*)$")
			if v45 == nil then
				return nil
			end
			v39.e[v45] = v46
		else
			if v41 ~= "m:" and v41 ~= "f:" or v39[string.sub(v41, 1, 1)] ~= nil then
				return nil
			end
			local v47 = {}
			v39[string.sub(v41, 1, 1)] = v47
			for v48 in string.gmatch(v42, "[^,]+") do
				local v49 = tonumber(v48)
				if v49 == nil then
					return nil
				end
				table.insert(v47, v49)
			end
		end
	end
	if v39.k then
		return v39
	else
		return nil
	end
end
function v_u_18.Pack(p51, p52, p53, p54, p55, p56) -- name: Pack
	-- upvalues: (copy) v_u_1, (copy) v_u_18
	return {
		["s"] = p51,
		["t"] = p52,
		["x"] = v_u_1.Seal(p51, p52, v_u_18.Body(p53, p54, p55, p56))
	}
end
local function v_u_60(p57) -- name: record
	if type(p57) ~= "table" or #p57 ~= 5 and #p57 ~= 7 then
		return nil
	end
	for v58 = 1, #p57 do
		local v59 = p57[v58]
		if type(v59) == "number" and (v59 == v59 and (v59 >= 0 and v59 <= 1000000)) then
			continue
		end
		return nil
	end
	return {
		p57[1],
		p57[2],
		p57[3],
		p57[4],
		p57[5],
		p57[6] or 0,
		p57[7] or 0
	}
end
local function v_u_64(p61) -- name: fleetOf
	if type(p61) ~= "table" or #p61 ~= 4 then
		return nil
	end
	for v62 = 1, 4 do
		local v63 = p61[v62]
		if type(v63) == "number" and (v63 == v63 and (v63 >= 0 and v63 <= 10000000)) then
			continue
		end
		return nil
	end
	return {
		p61[1],
		p61[2],
		p61[3],
		p61[4]
	}
end
function v_u_18.Check(p65, p66) -- name: Check
	-- upvalues: (copy) v_u_1, (copy) v_u_50, (copy) v_u_18
	if type(p65) == "table" then
		local v67 = p65.s
		local v68 = p65.t
		if type(v67) == "number" and (v67 == v67 and (v67 >= 0 and (v67 % 1 == 0 and v67 <= 2147483648))) then
			if type(v68) == "string" and #v68 <= p66.TokenLength then
				local v69 = v_u_1.Open(v67, v68, p65.x, p66.SealMax)
				if v69 then
					v69 = v_u_50(v69)
				end
				if v69 == nil then
					return nil, true
				else
					return v_u_18.Inner(v67, v68, v69, p66), false
				end
			else
				return nil, false
			end
		else
			return nil, false
		end
	else
		return nil, false
	end
end
function v_u_18.Inner(p70, p71, p72, p73) -- name: Inner
	-- upvalues: (copy) v_u_18, (copy) v_u_60, (copy) v_u_64
	local v74 = p72.k
	if type(v74) ~= "table" or #v74 > #p73.Kinds * 2 then
		return nil
	end
	local v75 = {}
	for _, v76 in v74 do
		if type(v76) ~= "string" or table.find(p73.Kinds, v76) == nil then
			return nil
		end
		if table.find(v75, v76) ~= nil then
			continue
		end
		table.insert(v75, v76)
	end
	local v77 = {}
	if p72.e ~= nil then
		local v78 = p72.e
		if type(v78) ~= "table" then
			return nil
		end
		for v79, v80 in p72.e do
			if type(v80) ~= "string" or table.find(v75, v79) == nil then
				return nil
			end
			v77[v79] = v_u_18.Clean(v80, p73)
		end
	end
	return {
		["seq"] = p70,
		["token"] = p71,
		["kinds"] = v75,
		["evidence"] = v77,
		["record"] = v_u_60(p72.m),
		["fleet"] = v_u_64(p72.f)
	}
end
return table.freeze(v_u_18)