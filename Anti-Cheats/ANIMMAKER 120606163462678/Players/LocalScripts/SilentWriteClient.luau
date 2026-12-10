-- Path: Players.TheRealX_ORA.PlayerScripts.SilentWriteClient
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = game:GetService("RunService")
local v4 = game:GetService("Lighting")
local v_u_5 = v1.LocalPlayer
local v_u_6 = v2:WaitForChild("ExecGuardReport", 30)
local v_u_7 = v2:FindFirstChild("ExecGuardTrace")
local v_u_8 = {}
local v_u_9 = {}
local v_u_10 = false
local function v_u_12(p11) -- name: fmt
	if typeof(p11) == "Vector3" then
		return string.format("%.2f,%.2f,%.2f", p11.X, p11.Y, p11.Z)
	elseif typeof(p11) == "number" then
		return string.format("%.3f", p11)
	elseif typeof(p11) == "Color3" then
		return string.format("%.2f,%.2f,%.2f", p11.R, p11.G, p11.B)
	else
		return tostring(p11)
	end
end
local function v_u_20(p_u_13, p_u_14, p15) -- name: watch
	-- upvalues: (copy) v_u_8
	local v16, v17 = pcall(function()
		-- upvalues: (copy) p_u_13, (copy) p_u_14
		return p_u_13[p_u_14]
	end)
	if v16 then
		local v_u_18 = {
			["inst"] = nil,
			["prop"] = nil,
			["label"] = nil,
			["known"] = nil,
			["signaled"] = false,
			["wait"] = 0,
			["conn"] = nil,
			["inst"] = p_u_13,
			["prop"] = p_u_14,
			["label"] = p15,
			["known"] = v17
		}
		v_u_18.conn = p_u_13:GetPropertyChangedSignal(p_u_14):Connect(function()
			-- upvalues: (copy) v_u_18
			v_u_18.signaled = true
		end)
		local v19 = v_u_8
		table.insert(v19, v_u_18)
	end
end
local function v_u_24(p21) -- name: unwatch
	-- upvalues: (copy) v_u_8
	for v22 = #v_u_8, 1, -1 do
		local v23 = v_u_8[v22]
		if v23.inst ~= p21 and not v23.inst:IsDescendantOf(p21) then
			continue
		end
		v23.conn:Disconnect()
		table.remove(v_u_8, v22)
	end
end
local function v_u_33() -- name: kick
	-- upvalues: (ref) v_u_10, (ref) v_u_9, (copy) v_u_7, (copy) v_u_6
	v_u_10 = true
	local v25 = {}
	for _, v26 in v_u_9 do
		local v27 = v26.text
		table.insert(v25, v27)
	end
	local v28 = table.concat(v25, " | ")
	local v_u_29 = "v2 SilentWrite: " .. string.sub(v28, 1, 300)
	local function v30()
		-- upvalues: (ref) v_u_7, (copy) v_u_29
		if v_u_7 then
			v_u_7:FireServer(v_u_29)
		end
	end
	pcall(v30)
	task.spawn(function()
		-- upvalues: (ref) v_u_6, (copy) v_u_29
		for v_u_31 = 1, 10 do
			local function v32()
				-- upvalues: (ref) v_u_6, (ref) v_u_29, (copy) v_u_31
				if v_u_6 then
					v_u_6:FireServer(v_u_29 .. (" (send %*)"):format(v_u_31))
				end
			end
			pcall(v32)
			task.wait(2)
		end
	end)
end
local function v_u_39(p34, p35) -- name: silent
	-- upvalues: (ref) v_u_9, (copy) v_u_12, (ref) v_u_10, (copy) v_u_33
	local v36 = os.clock()
	local v37 = v_u_9
	local v38 = {
		["at"] = v36,
		["text"] = ("%* %*>%*"):format(p34.label, v_u_12(p34.known), (v_u_12(p35)))
	}
	table.insert(v37, v38)
	while v_u_9[1] and v36 - v_u_9[1].at > 30 do
		table.remove(v_u_9, 1)
	end
	if #v_u_9 >= 2 and not v_u_10 then
		v_u_33()
	end
end
local v_u_40 = {
	"Head",
	"HumanoidRootPart",
	"Torso",
	"UpperTorso",
	"LowerTorso"
}
local function v_u_47(p41, p42) -- name: body
	-- upvalues: (copy) v_u_5, (copy) v_u_20, (copy) v_u_40
	if p41 == v_u_5 then
		local v43 = p42:WaitForChild("Humanoid", 10)
		if v43 then
			for _, v44 in {
				"WalkSpeed",
				"JumpPower",
				"JumpHeight",
				"HipHeight"
			} do
				v_u_20(v43, v44, "my." .. v44)
			end
			return
		end
	else
		for _, v45 in v_u_40 do
			local v46 = p42:WaitForChild(v45, 3)
			if not (v46 and v46:IsA("BasePart")) then
				continue
			end
			v_u_20(v46, "Size", p41.Name .. "." .. v45 .. ".Size")
		end
	end
end
local function v50(p_u_48) -- name: join
	-- upvalues: (copy) v_u_47, (copy) v_u_24
	if p_u_48.Character then
		task.spawn(v_u_47, p_u_48, p_u_48.Character)
	end
	p_u_48.CharacterAdded:Connect(function(p49)
		-- upvalues: (ref) v_u_47, (copy) p_u_48
		task.spawn(v_u_47, p_u_48, p49)
	end)
	p_u_48.CharacterRemoving:Connect(v_u_24)
end
for _, v51 in v1:GetPlayers() do
	v50(v51)
end
v1.PlayerAdded:Connect(v50)
v_u_20(workspace, "Gravity", "ws.Gravity")
for _, v52 in {
	"Brightness",
	"ClockTime",
	"FogEnd",
	"FogStart",
	"Ambient",
	"OutdoorAmbient",
	"GlobalShadows",
	"ExposureCompensation"
} do
	v_u_20(v4, v52, "light." .. v52)
end
local function v54() -- name: camera
	-- upvalues: (copy) v_u_20
	local v53 = workspace.CurrentCamera
	if v53 then
		v_u_20(v53, "FieldOfView", "cam.FieldOfView")
	end
end
local v55 = workspace.CurrentCamera
if v55 then
	v_u_20(v55, "FieldOfView", "cam.FieldOfView")
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(v54)
v3.Heartbeat:Connect(function()
	-- upvalues: (copy) v_u_8, (copy) v_u_39
	for _, v_u_56 in v_u_8 do
		local v57, v58 = pcall(function()
			-- upvalues: (copy) v_u_56
			return v_u_56.inst[v_u_56.prop]
		end)
		if v57 and v58 ~= v_u_56.known then
			if v_u_56.signaled then
				v_u_56.known = v58
				v_u_56.signaled = false
				v_u_56.wait = 0
			else
				v_u_56.wait = v_u_56.wait + 1
				if v_u_56.wait < 3 then
					continue
				end
				v_u_39(v_u_56, v58)
				v_u_56.known = v58
				v_u_56.wait = 0
			end
		else
			if not v57 then
				continue
			end
			v_u_56.signaled = false
			v_u_56.wait = 0
		end
	end
end)