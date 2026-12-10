-- Path: ReplicatedStorage.Arsenal.RealBody
local v1 = {
	["Version"] = 1
}
local v_u_2 = {}
local v_u_3 = {}
local v_u_4 = false
local v_u_5 = 0
local function v_u_8(p6) -- name: of
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v7 = p6.Character
	if v7 and v_u_3[v7] ~= nil then
		return v_u_2[p6]
	else
		return v7
	end
end
local v_u_27 = table.freeze({
	["Of"] = v_u_8,
	["PlayerOf"] = function(p9, p10) -- name: PlayerOf
		-- upvalues: (copy) v_u_3, (copy) v_u_2
		if v_u_3[p9] ~= nil then
			return nil
		end
		for v11, v12 in v_u_2 do
			if v12 ~= p9 then
				continue
			end
			return v11
		end
		return p10:GetPlayerFromCharacter(p9)
	end,
	["IsAlt"] = function(p13) -- name: isAltBody
		-- upvalues: (copy) v_u_3
		return v_u_3[p13] ~= nil
	end,
	["Swap"] = function(p_u_14, p_u_15) -- name: Swap
		-- upvalues: (copy) v_u_3, (copy) v_u_2
		local v16 = p_u_14.Character
		if v16 ~= p_u_15 then
			if v16 and v_u_3[v16] == nil then
				v_u_2[p_u_14] = v16
			end
			v_u_3[p_u_15] = p_u_14
			pcall(function()
				-- upvalues: (copy) p_u_14, (copy) p_u_15
				p_u_14.Character = p_u_15
			end)
		end
	end,
	["Restore"] = function(p_u_17) -- name: Restore
		-- upvalues: (copy) v_u_3, (copy) v_u_2
		for v18, v19 in table.clone(v_u_3) do
			if v19 ~= p_u_17 then
				continue
			end
			v_u_3[v18] = nil
		end
		local v_u_20 = v_u_2[p_u_17]
		v_u_2[p_u_17] = nil
		if v_u_20 and (v_u_20.Parent and p_u_17.Parent) then
			pcall(function()
				-- upvalues: (copy) p_u_17, (copy) v_u_20
				p_u_17.Character = v_u_20
			end)
		end
	end,
	["Watch"] = function(p_u_21, p_u_22)
		-- upvalues: (copy) v_u_8
		local v_u_23 = v_u_8(p_u_21)
		p_u_22(v_u_23, nil)
		local v_u_26 = p_u_21:GetPropertyChangedSignal("Character"):Connect(function()
			-- upvalues: (ref) v_u_8, (copy) p_u_21, (ref) v_u_23, (copy) p_u_22
			local v24 = v_u_8(p_u_21)
			if v24 ~= v_u_23 then
				local v25 = v_u_23
				v_u_23 = v24
				p_u_22(v24, v25)
			end
		end)
		return function()
			-- upvalues: (copy) v_u_26
			v_u_26:Disconnect()
		end
	end
})
local v28 = table.freeze
local v32 = {
	["Of"] = function(p29) -- name: Of
		return p29.Character
	end,
	["PlayerOf"] = function(p30, p31) -- name: PlayerOf
		return p31:GetPlayerFromCharacter(p30)
	end,
	["IsAlt"] = function(_) -- name: IsAlt
		return false
	end,
	["Swap"] = function(_, _) -- name: Swap end,
	["Restore"] = function(_) -- name: Restore end
}
local function v_u_34(p33)
	return p33.Character
end
function v32.Watch(p_u_35, p_u_36)
	-- upvalues: (copy) v_u_34
	local v_u_37 = v_u_34(p_u_35)
	p_u_36(v_u_37, nil)
	local v_u_40 = p_u_35:GetPropertyChangedSignal("Character"):Connect(function()
		-- upvalues: (ref) v_u_34, (copy) p_u_35, (ref) v_u_37, (copy) p_u_36
		local v38 = v_u_34(p_u_35)
		if v38 ~= v_u_37 then
			local v39 = v_u_37
			v_u_37 = v38
			p_u_36(v38, v39)
		end
	end)
	return function()
		-- upvalues: (copy) v_u_40
		v_u_40:Disconnect()
	end
end
local v_u_41 = v28(v32)
function v1.Claim() -- name: Claim
	-- upvalues: (ref) v_u_4, (ref) v_u_5, (copy) v_u_41, (copy) v_u_27
	if v_u_4 then
		v_u_5 = v_u_5 + 1
	end
	if v_u_4 then
		return v_u_41
	else
		return v_u_27
	end
end
function v1.LateClaims() -- name: LateClaims
	-- upvalues: (ref) v_u_5
	return v_u_5
end
function v1.Seal() -- name: Seal
	-- upvalues: (ref) v_u_4
	v_u_4 = true
end
return table.freeze(v1)