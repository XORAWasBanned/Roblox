-- Path: ReplicatedStorage.Game.Client.Runtime.HitboxWatch
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_11 = {
	["Off"] = function(p1, p2, p3) -- name: Off
		local v4 = p1 - p2
		local v5 = v4.X
		local v6 = math.abs(v5)
		local v7 = v4.Y
		local v8 = math.abs(v7)
		local v9 = v4.Z
		local v10 = math.abs(v9)
		return p3 < math.max(v6, v8, v10)
	end
}
local function v_u_43() -- name: physics
	local v_u_12 = Instance.new("Part")
	v_u_12.Anchored = true
	v_u_12.CanCollide = false
	v_u_12.CanTouch = false
	local v_u_13 = OverlapParams.new()
	v_u_13.FilterType = Enum.RaycastFilterType.Include
	return function(p14, p15, p16)
		-- upvalues: (copy) v_u_13, (copy) v_u_12
		v_u_13.FilterDescendantsInstances = { p14 }
		local v17 = p15 / 2 + Vector3.new(1, 1, 1) * (p16 + 0.2)
		local v18 = p15.Y
		local v19 = p15.Z
		local v20 = Vector3.new(0.4, v18, v19)
		local v21 = v17.X
		local v22 = Vector3.new(v21, 0, 0)
		local v23 = v_u_12
		local v24 = v_u_12
		local v25 = p14.CFrame * CFrame.new(v22)
		v23.Size = v20
		v24.CFrame = v25
		local v26 = #workspace:GetPartsInPart(v_u_12, v_u_13) > 0
		if not v26 then
			local v27 = p15.X
			local v28 = p15.Z
			local v29 = Vector3.new(v27, 0.4, v28)
			local v30 = v17.Y
			local v31 = Vector3.new(0, v30, 0)
			local v32 = v_u_12
			local v33 = v_u_12
			local v34 = p14.CFrame * CFrame.new(v31)
			v32.Size = v29
			v33.CFrame = v34
			v26 = #workspace:GetPartsInPart(v_u_12, v_u_13) > 0
			if not v26 then
				local v35 = p15.X
				local v36 = p15.Y
				local v37 = Vector3.new(v35, v36, 0.4)
				local v38 = v17.Z
				local v39 = Vector3.new(0, 0, v38)
				local v40 = v_u_12
				local v41 = v_u_12
				local v42 = p14.CFrame * CFrame.new(v39)
				v40.Size = v37
				v41.CFrame = v42
				v26 = #workspace:GetPartsInPart(v_u_12, v_u_13) > 0
			end
		end
		return v26
	end, function()
		-- upvalues: (copy) v_u_12
		v_u_12:Destroy()
	end
end
function v_u_11.new(p_u_44) -- name: new
	-- upvalues: (copy) v_u_43, (copy) v_u_11
	local v_u_45 = p_u_44.shared.Hitbox
	local v_u_46 = p_u_44.reach
	local v_u_47
	if v_u_46 then
		v_u_47 = function() end
	else
		v_u_46, v_u_47 = v_u_43()
	end
	local v_u_48 = {}
	local v60 = {
		["Check"] = function() -- name: Check
			-- upvalues: (copy) p_u_44, (copy) v_u_45, (ref) v_u_11, (ref) v_u_46, (ref) v_u_48
			local v49 = {}
			local v50 = {}
			for _, v51 in p_u_44.bodies() do
				for _, v52 in v_u_45.Parts do
					local v53 = v51:FindFirstChild(v52)
					local v54
					if v53 and v53:IsA("BasePart") then
						v54 = v53:GetAttribute(v_u_45.Attribute)
					else
						v54 = nil
					end
					if not v53 or typeof(v54) ~= "Vector3" or not (v_u_11.Off(v53.Size, v54, v_u_45.Slack) or v_u_46(v53, v54, v_u_45.Reach)) then
						continue
					end
					local v55 = (v_u_48[v53] or 0) + 1
					v49[v53] = v55
					local v56 = v53.Size
					if v_u_45.Hold > v55 or #v50 >= v_u_45.Max then
						continue
					end
					local v57 = not v_u_11.Off(v56, v54, v_u_45.Slack) and "probe (Size hidden)" or string.format("%.1fx%.1fx%.1f", v56.X, v56.Y, v56.Z)
					local v58 = ("%* %* %*>%*"):format(v51.Name, v52, string.format("%.1fx%.1fx%.1f", v54.X, v54.Y, v54.Z), v57)
					table.insert(v50, v58)
				end
			end
			v_u_48 = v49
			if #v50 == 0 then
				return nil, nil
			else
				return "HitboxSize", table.concat(v50, ", ")
			end
		end,
		["Destroy"] = function() -- name: Destroy
			-- upvalues: (ref) v_u_48, (ref) v_u_47
			local v59 = v_u_48
			table.clear(v59)
			v_u_47()
		end
	}
	return table.freeze(v60)
end
return table.freeze(v_u_11)