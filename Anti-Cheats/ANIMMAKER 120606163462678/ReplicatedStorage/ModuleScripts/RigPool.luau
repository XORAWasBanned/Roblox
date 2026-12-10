-- Path: ReplicatedStorage.Game.Client.Runtime.RigPool
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_1 = {
	{
		["name"] = "HumanoidRootPart",
		["size"] = Vector3.new(2, 2, 1),
		["at"] = Vector3.new(0, 0, 0)
	},
	{
		["name"] = "Torso",
		["size"] = Vector3.new(2, 2, 1),
		["at"] = Vector3.new(0, 0, 0)
	},
	{
		["name"] = "Head",
		["size"] = Vector3.new(2, 1, 1),
		["at"] = Vector3.new(0, 1.5, 0)
	},
	{
		["name"] = "Left Arm",
		["size"] = Vector3.new(1, 2, 1),
		["at"] = Vector3.new(-1.5, 0, 0)
	},
	{
		["name"] = "Right Arm",
		["size"] = Vector3.new(1, 2, 1),
		["at"] = Vector3.new(1.5, 0, 0)
	},
	{
		["name"] = "Left Leg",
		["size"] = Vector3.new(1, 2, 1),
		["at"] = Vector3.new(-0.5, -2, 0)
	},
	{
		["name"] = "Right Leg",
		["size"] = Vector3.new(1, 2, 1),
		["at"] = Vector3.new(0.5, -2, 0)
	}
}
return table.freeze({
	["new"] = function(p_u_2) -- name: new
		-- upvalues: (copy) v_u_1
		local v_u_3 = p_u_2.shared.RigPool
		local v_u_4 = p_u_2.make("Folder")
		v_u_4.Name = p_u_2.name(0)
		local v_u_5 = {}
		local v_u_6 = {}
		local v_u_7 = {}
		local v_u_8 = nil
		for v9 = 1, v_u_3.Count do
			local v10 = p_u_2.make("Model")
			v10.Name = p_u_2.name(v9)
			local v11 = p_u_2.at()
			local v12 = (v9 - 1) * v_u_3.Spread
			local v13 = v11 + Vector3.new(v12, 0, 0)
			for _, v14 in v_u_1 do
				local v15 = p_u_2.make("Part")
				local v16 = v14.name
				local v17 = v14.size
				v15.Name = v16
				v15.Size = v17
				v15.Anchored = true
				v15.CanCollide = false
				v15.CanQuery = true
				v15.CanTouch = false
				v15.CastShadow = false
				v15:SetAttribute(p_u_2.shared.Hitbox.Attribute, v14.size)
				v15.Transparency = v14.name == "HumanoidRootPart" and 1 or 0
				v15.CFrame = CFrame.new(v13 + v14.at)
				v15.Parent = v10
				local v18 = {
					["part"] = v15,
					["size"] = v15.Size,
					["clear"] = v15.Transparency
				}
				table.insert(v_u_5, v18)
			end
			local v19 = p_u_2.make("Humanoid")
			v19.RequiresNeck = false
			v19.BreakJointsOnDeath = false
			v19.EvaluateStateMachine = false
			v19.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
			v19.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
			v19.Parent = v10
			table.insert(v_u_6, v19)
			v10.Parent = v_u_4
			table.insert(v_u_7, v10)
		end
		v_u_4.Parent = p_u_2.parent
		local function v_u_31() -- name: scan
			-- upvalues: (copy) v_u_4, (copy) p_u_2, (copy) v_u_5, (copy) v_u_6, (copy) v_u_3
			if v_u_4.Parent ~= p_u_2.parent then
				return "bodies removed"
			end
			for _, v_u_20 in v_u_5 do
				local v23, v24, v25 = pcall(function()
					-- upvalues: (copy) v_u_20
					local v21 = v_u_20.part.Parent ~= nil
					local v22
					if v_u_20.part.Size == v_u_20.size then
						v22 = v_u_20.part.Transparency == v_u_20.clear
					else
						v22 = false
					end
					return v21, v22
				end)
				if not (v23 and v24) then
					return "part removed"
				end
				if v25 then
					continue
				end
				return ("%* changed"):format(v_u_20.part.Name)
			end
			for _, v_u_26 in v_u_6 do
				local v27, v28 = pcall(function()
					-- upvalues: (copy) v_u_26
					return v_u_26.Parent ~= nil
				end)
				if v27 and v28 then
					continue
				end
				return "Humanoid removed"
			end
			for _, v29 in v_u_4:GetDescendants() do
				for _, v30 in v_u_3.Marks do
					if not v29:IsA(v30) then
						continue
					end
					return v29.ClassName
				end
			end
			return nil
		end
		return table.freeze({
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_8, (copy) v_u_31
				v_u_8 = v_u_8 or v_u_31()
				if v_u_8 then
					return "RigCheck", v_u_8
				else
					return nil, nil
				end
			end,
			["Rigs"] = function() -- name: Rigs
				-- upvalues: (copy) v_u_7
				return table.clone(v_u_7)
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (copy) v_u_4
				v_u_4:Destroy()
			end
		})
	end
})